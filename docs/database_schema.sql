-- SurveyKing Database Schema
-- PostgreSQL 15+

-- Users and Authentication
CREATE TABLE t_account (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    username        VARCHAR(100) NOT NULL UNIQUE,
    password        VARCHAR(255) NOT NULL,
    email           VARCHAR(255),
    phone           VARCHAR(20),
    status          INTEGER DEFAULT 1,  -- 1:active, 0:inactive
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_user (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    account_id      VARCHAR(36) REFERENCES t_account(id),
    name            VARCHAR(100),
    avatar          VARCHAR(500),
    dept_id         VARCHAR(36),
    position_id     VARCHAR(36),
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_dept (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    parent_id       VARCHAR(36),
    name            VARCHAR(100) NOT NULL,
    code            VARCHAR(50),
    sort            INTEGER DEFAULT 0,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_position (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(100) NOT NULL,
    code            VARCHAR(50),
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_role (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    code            VARCHAR(50) NOT NULL UNIQUE,
    name            VARCHAR(100) NOT NULL,
    description     VARCHAR(500),
    status          INTEGER DEFAULT 1,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_user_role (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    user_id         VARCHAR(36) NOT NULL,
    role_id         VARCHAR(36) NOT NULL,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(user_id, role_id)
);

CREATE TABLE t_permission (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    code            VARCHAR(100) NOT NULL UNIQUE,
    name            VARCHAR(100) NOT NULL,
    type            VARCHAR(20),  -- menu, button, field
    parent_id       VARCHAR(36),
    path            VARCHAR(200),
    sort            INTEGER DEFAULT 0
);

CREATE TABLE t_role_permission (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    role_id         VARCHAR(36) NOT NULL,
    permission_id   VARCHAR(36) NOT NULL,
    UNIQUE(role_id, permission_id)
);

-- Project (Survey/Exam/Folder)
CREATE TABLE t_project (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(200) NOT NULL,
    description     TEXT,
    type            VARCHAR(20) NOT NULL,  -- survey, exam, folder, assessment, vote, workflow
    mode            VARCHAR(20),  -- survey, exam
    parent_id       VARCHAR(36),  -- for folder type
    cover_image     VARCHAR(500),
    status          INTEGER DEFAULT 0,  -- 0:draft, 1:published, 2:closed
    settings        JSONB,  -- project settings
    skin_id         VARCHAR(36),
    owner_id        VARCHAR(36) NOT NULL,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    published_at    TIMESTAMP,
    deleted_at      TIMESTAMP
);

-- Survey Schema (问卷结构)
CREATE TABLE t_survey_schema (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    project_id      VARCHAR(36) NOT NULL REFERENCES t_project(id),
    schema_data     JSONB NOT NULL,  -- 问卷结构JSON
    version         INTEGER DEFAULT 1,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Questions (题目)
CREATE TABLE t_question (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    project_id      VARCHAR(36) NOT NULL,
    repo_id         VARCHAR(36),  -- if from question bank
    type            VARCHAR(50) NOT NULL,  -- question type
    title           TEXT NOT NULL,
    description     TEXT,
    attribute       JSONB,  -- 题目属性设置
    data_source     JSONB,  -- 数据源配置
    row_definition  JSONB,  -- 矩阵题行定义
    options         JSONB,  -- 选项配置
    score           DECIMAL(5,2),  -- 分值
    exam_settings   JSONB,  -- 考试相关设置
    sort            INTEGER DEFAULT 0,
    parent_id       VARCHAR(36),  -- for question groups
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Question Bank (题库)
CREATE TABLE t_repo (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(200) NOT NULL,
    description     TEXT,
    cover_image     VARCHAR(500),
    type            VARCHAR(20),  -- survey, exam
    owner_id        VARCHAR(36) NOT NULL,
    is_public       INTEGER DEFAULT 0,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    update_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_repo_item (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    repo_id         VARCHAR(36) NOT NULL,
    question_id     VARCHAR(36) NOT NULL,
    chapter         VARCHAR(100),
    difficulty      VARCHAR(20),  -- easy, normal, hard
    knowledge_points JSONB,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Answers (答卷)
CREATE TABLE t_answer (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    project_id      VARCHAR(36) NOT NULL,
    user_id         VARCHAR(36),
    status          INTEGER DEFAULT 0,  -- 0:pending, 1:submitted, 2:graded
    ip              VARCHAR(50),
    user_agent      VARCHAR(500),
    source          VARCHAR(50),  -- channel source
    score           DECIMAL(10,2),
    time_spent      INTEGER,  -- seconds
    submit_time     TIMESTAMP,
    answer_data     JSONB,  -- 答案数据
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Answer Index (答案索引 for performance)
CREATE TABLE t_answer_index (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    answer_id       VARCHAR(36) NOT NULL,
    project_id      VARCHAR(36) NOT NULL,
    user_id         VARCHAR(36),
    question_id     VARCHAR(36) NOT NULL,
    value           TEXT,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_answer_index_project ON t_answer_index(project_id);
CREATE INDEX idx_answer_index_question ON t_answer_index(question_id);

-- Logic Rules (逻辑规则)
CREATE TABLE t_logic_rule (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    project_id      VARCHAR(36) NOT NULL,
    type            VARCHAR(30) NOT NULL,  -- visible, required, jump, finish, calculate, validate
    condition       JSONB,  -- 条件表达式
    action          JSONB,  -- 执行动作
    target_id       VARCHAR(36),  -- 目标题目ID
    priority        INTEGER DEFAULT 0,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Templates (模板)
CREATE TABLE t_template (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(200) NOT NULL,
    description     TEXT,
    type            VARCHAR(20) NOT NULL,  -- survey, exam, assessment
    preview_image   VARCHAR(500),
    content         JSONB,  -- 模板内容
    is_public       INTEGER DEFAULT 0,
    owner_id        VARCHAR(36),
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Files (文件)
CREATE TABLE t_file (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    filename        VARCHAR(255) NOT NULL,
    original_name   VARCHAR(255),
    path            VARCHAR(500) NOT NULL,
    size            BIGINT,
    mime_type       VARCHAR(100),
    upload_type     VARCHAR(20),  -- local, oss, s3
    uploader_id     VARCHAR(36),
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Certificate (证书)
CREATE TABLE t_certificate (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(200) NOT NULL,
    template_id     VARCHAR(36),
    content         JSONB,  -- 证书内容
    issue_count     INTEGER DEFAULT 0,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_certificate_grant (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    certificate_id  VARCHAR(36) NOT NULL,
    answer_id       VARCHAR(36) NOT NULL,
    user_id         VARCHAR(36),
    score           DECIMAL(10,2),
    grant_time      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Exam Records (考试记录)
CREATE TABLE t_exam_record (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    project_id      VARCHAR(36) NOT NULL,
    user_id         VARCHAR(36) NOT NULL,
    status          VARCHAR(20),  -- ongoing, submitted, graded
    start_time      TIMESTAMP,
    end_time        TIMESTAMP,
    score           DECIMAL(10,2),
    total_score     DECIMAL(10,2),
    pass_score      DECIMAL(10,2),
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Exam Score Detail (考试评分明细 v2.24)
CREATE TABLE t_exam_score_detail (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    record_id       VARCHAR(36) NOT NULL,
    question_id     VARCHAR(36) NOT NULL,
    score           DECIMAL(10,2),
    max_score       DECIMAL(10,2),
    status          VARCHAR(20),  -- pending, graded
    graded_by       VARCHAR(36),
    graded_time     TIMESTAMP,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Project Skin (问卷皮肤)
CREATE TABLE t_project_skin (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(100) NOT NULL,
    content         JSONB,
    is_public       INTEGER DEFAULT 0,
    owner_id        VARCHAR(36),
    priority        INTEGER DEFAULT -1,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Dictionary (字典)
CREATE TABLE t_comm_dict (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(100) NOT NULL,
    code            VARCHAR(50) NOT NULL UNIQUE,
    description     VARCHAR(500),
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_comm_dict_item (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    dict_id         VARCHAR(36) NOT NULL,
    label           VARCHAR(100) NOT NULL,
    value           VARCHAR(100) NOT NULL,
    parent_value    VARCHAR(100),
    sort            INTEGER DEFAULT 0,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- System Config (系统配置)
CREATE TABLE t_system_config (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    category        VARCHAR(50) NOT NULL,
    key             VARCHAR(100) NOT NULL,
    value           TEXT,
    description     VARCHAR(500),
    update_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Automation (自动化任务 v2.24)
CREATE TABLE t_automation_batch (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    name            VARCHAR(200) NOT NULL,
    type            VARCHAR(30) NOT NULL,  -- sms, email, webhook, wechat
    trigger_type    VARCHAR(30),  -- submit, schedule
    config          JSONB,
    status          INTEGER DEFAULT 0,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_automation_task_log (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    batch_id        VARCHAR(36) NOT NULL,
    answer_id       VARCHAR(36),
    status          INTEGER,  -- 0:pending, 1:success, 2:failed
    error_message   TEXT,
    retry_count     INTEGER DEFAULT 0,
    execute_time    TIMESTAMP,
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Operation Logs (操作日志)
CREATE TABLE t_operation_log (
    id              VARCHAR(36) PRIMARY KEY DEFAULT gen_random_uuid()::text,
    user_id         VARCHAR(36),
    action          VARCHAR(50) NOT NULL,
    resource_type   VARCHAR(50),
    resource_id     VARCHAR(36),
    detail          JSONB,
    ip              VARCHAR(50),
    user_agent      VARCHAR(500),
    create_time     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX idx_project_owner ON t_project(owner_id);
CREATE INDEX idx_project_status ON t_project(status);
CREATE INDEX idx_answer_project ON t_answer(project_id);
CREATE INDEX idx_answer_user ON t_answer(user_id);
CREATE INDEX idx_question_project ON t_question(project_id);
CREATE INDEX idx_logic_project ON t_logic_rule(project_id);