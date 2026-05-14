package constant

type ProjectType string

const (
	ProjectTypeSurvey     ProjectType = "survey"      // 问卷调查
	ProjectTypeExam       ProjectType = "exam"        // 在线考试
	ProjectTypeFolder     ProjectType = "folder"     // 文件夹
	ProjectTypeAssessment ProjectType = "assessment" // 测评
	ProjectTypeVote       ProjectType = "vote"       // 投票
	ProjectTypeWorkflow   ProjectType = "workflow"   // 流程表单
	ProjectTypePractice   ProjectType = "practice"   // 刷题练习
	ProjectType360        ProjectType = "360"        // 360评估
)

func (p ProjectType) String() string {
	return string(p)
}

func (p ProjectType) IsValid() bool {
	switch p {
	case ProjectTypeSurvey, ProjectTypeExam, ProjectTypeFolder,
		ProjectTypeAssessment, ProjectTypeVote, ProjectTypeWorkflow,
		ProjectTypePractice, ProjectType360:
		return true
	}
	return false
}