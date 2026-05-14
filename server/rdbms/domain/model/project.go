package model

import (
	"database/sql/driver"
	"encoding/json"
	"errors"
	"time"
)

type JSONB map[string]interface{}

func (j JSONB) Value() (driver.Value, error) {
	if j == nil {
		return nil, nil
	}
	return json.Marshal(j)
}

func (j *JSONB) Scan(value interface{}) error {
	if value == nil {
		*j = nil
		return nil
	}
	bytes, ok := value.([]byte)
	if !ok {
		return errors.New("type assertion to []byte failed")
	}
	return json.Unmarshal(bytes, j)
}

type Project struct {
	ID           string     `json:"id" gorm:"primaryKey;type:varchar(36)"`
	Name         string     `json:"name" gorm:"type:varchar(200);not null"`
	Description  string     `json:"description" gorm:"type:text"`
	Type         string     `json:"type" gorm:"type:varchar(20);not null"` // survey, exam, folder, etc.
	Mode         string     `json:"mode" gorm:"type:varchar(20)"`           // survey, exam
	ParentID     *string    `json:"parentId" gorm:"type:varchar(36)"`
	CoverImage   string     `json:"coverImage" gorm:"type:varchar(500)"`
	Status       int        `json:"status" gorm:"default:0"` // 0:draft, 1:published, 2:closed
	Settings     JSONB      `json:"settings" gorm:"type:jsonb"`
	SkinID       *string    `json:"skinId" gorm:"type:varchar(36)"`
	OwnerID      string     `json:"ownerId" gorm:"type:varchar(36);not null"`
	PublishedAt  *time.Time `json:"publishedAt"`
	DeletedAt    *time.Time `json:"deletedAt,omitempty" gorm:"index"`
}

func (Project) TableName() string {
	return "t_project"
}

type SurveySchema struct {
	ID          string    `json:"id" gorm:"primaryKey;type:varchar(36)"`
	ProjectID   string    `json:"projectId" gorm:"type:varchar(36);not null;index"`
	SchemaData  JSONB     `json:"schemaData" gorm:"type:jsonb;not null"`
	Version     int       `json:"version" gorm:"default:1"`
}

func (SurveySchema) TableName() string {
	return "t_survey_schema"
}

type Question struct {
	ID           string    `json:"id" gorm:"primaryKey;type:varchar(36)"`
	ProjectID    string    `json:"projectId" gorm:"type:varchar(36);not null;index"`
	RepoID       *string   `json:"repoId" gorm:"type:varchar(36)"`
	Type         string    `json:"type" gorm:"type:varchar(50);not null"`
	Title        string    `json:"title" gorm:"type:text;not null"`
	Description  string    `json:"description" gorm:"type:text"`
	Attribute    JSONB     `json:"attribute" gorm:"type:jsonb"`
	DataSource   JSONB     `json:"dataSource" gorm:"type:jsonb"`
	RowDefinition JSONB     `json:"rowDefinition" gorm:"type:jsonb"`
	Options      JSONB     `json:"options" gorm:"type:jsonb"`
	Score        float64   `json:"score" gorm:"type:decimal(5,2)"`
	ExamSettings JSONB     `json:"examSettings" gorm:"type:jsonb"`
	Sort         int       `json:"sort" gorm:"default:0"`
	ParentID     *string   `json:"parentId" gorm:"type:varchar(36)"`
}

func (Question) TableName() string {
	return "t_question"
}

type Answer struct {
	ID         string     `json:"id" gorm:"primaryKey;type:varchar(36)"`
	ProjectID  string     `json:"projectId" gorm:"type:varchar(36);not null;index"`
	UserID     *string    `json:"userId" gorm:"type:varchar(36);index"`
	Status     int        `json:"status" gorm:"default:0"` // 0:pending, 1:submitted, 2:graded
	IP         string     `json:"ip" gorm:"type:varchar(50)"`
	UserAgent  string     `json:"userAgent" gorm:"type:varchar(500)"`
	Source     string     `json:"source" gorm:"type:varchar(50)"`
	Score      float64    `json:"score" gorm:"type:decimal(10,2)"`
	TimeSpent  int        `json:"timeSpent"` // seconds
	SubmitTime *time.Time `json:"submitTime"`
	AnswerData JSONB      `json:"answerData" gorm:"type:jsonb"`
}

func (Answer) TableName() string {
	return "t_answer"
}

type Repo struct {
	ID          string    `json:"id" gorm:"primaryKey;type:varchar(36)"`
	Name        string    `json:"name" gorm:"type:varchar(200);not null"`
	Description string    `json:"description" gorm:"type:text"`
	CoverImage  string    `json:"coverImage" gorm:"type:varchar(500)"`
	Type        string    `json:"type" gorm:"type:varchar(20)"` // survey, exam
	OwnerID     string    `json:"ownerId" gorm:"type:varchar(36);not null"`
	IsPublic    int       `json:"isPublic" gorm:"default:0"`
}

func (Repo) TableName() string {
	return "t_repo"
}

type LogicRule struct {
	ID         string    `json:"id" gorm:"primaryKey;type:varchar(36)"`
	ProjectID  string    `json:"projectId" gorm:"type:varchar(36);not null;index"`
	Type       string    `json:"type" gorm:"type:varchar(30);not null"` // visible, required, jump, finish, calculate
	Condition  JSONB     `json:"condition" gorm:"type:jsonb"`
	Action     JSONB      `json:"action" gorm:"type:jsonb"`
	TargetID   *string    `json:"targetId" gorm:"type:varchar(36)"`
	Priority   int       `json:"priority" gorm:"default:0"`
}

func (LogicRule) TableName() string {
	return "t_logic_rule"
}