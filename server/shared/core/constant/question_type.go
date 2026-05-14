package constant

type QuestionType string

const (
	// Fill types (填空类)
	FillBlank      QuestionType = "FillBlank"      // 单行文本
	Textarea       QuestionType = "Textarea"       // 多行文本
	MultipleBlank  QuestionType = "MultipleBlank"   // 多项填空
	HorzBlank      QuestionType = "HorzBlank"       // 横向填空
	Signature      QuestionType = "Signature"       // 电子签名
	Barcode        QuestionType = "Barcode"        // 条形码

	// Choice types (选择类)
	Radio          QuestionType = "Radio"          // 单选题
	Checkbox       QuestionType = "Checkbox"       // 多选题
	Select         QuestionType = "Select"         // 下拉题
	Cascader       QuestionType = "Cascader"       // 级联题
	ImageRadio     QuestionType = "ImageRadio"    // 图片单选
	ImageCheckbox  QuestionType = "ImageCheckbox"  // 图片多选
	ImageCarousel  QuestionType = "ImageCarousel"   // 图片轮播

	// Upload types (上传类)
	Upload         QuestionType = "Upload"         // 文件上传

	// Matrix types (矩阵类)
	MatrixAuto     QuestionType = "MatrixAuto"     // 矩阵自增
	MatrixRadio    QuestionType = "MatrixRadio"    // 矩阵单选
	MatrixCheckbox QuestionType = "MatrixCheckbox" // 矩阵多选
	MatrixFillBlank QuestionType = "MatrixFillBlank" // 矩阵填空
	MatrixScore    QuestionType = "MatrixScore"    // 矩阵打分
	MatrixNps      QuestionType = "MatrixNps"       // 矩阵NPS

	// Score types (评分类)
	Score          QuestionType = "Score"          // 打分题
	Nps            QuestionType = "Nps"            // NPS评分
	Judge          QuestionType = "Judge"          // 判断题

	// User info types (用户信息类)
	User           QuestionType = "User"           // 用户题
	Dept           QuestionType = "Dept"          // 部门题
	Address        QuestionType = "Address"       // 地址题
	Phone          QuestionType = "Phone"         // 手机号验证

	// Rich content types (富媒体类)
	RichText       QuestionType = "RichText"      // 富文本
	Video          QuestionType = "Video"         // 视频题
	Audio          QuestionType = "Audio"         // 音频题

	// Special types (特殊类)
	Product        QuestionType = "Product"       // 商品题
	AppointmentDate QuestionType = "AppointmentDate" // 预约日期
	AppointmentTime QuestionType = "AppointmentTime" // 预约时间段
	Ocr            QuestionType = "Ocr"           // OCR识别
	Weighing       QuestionType = "Weighing"     // 比重题

	// Structure types (结构类)
	Pagination     QuestionType = "Pagination"    // 分页题
	QuestionSet    QuestionType = "QuestionSet"    // 问题组
	Remark         QuestionType = "Remark"        // 文本描述
	SplitLine      QuestionType = "SplitLine"     // 分隔线
	Option         QuestionType = "Option"        // 选项组
	RandomSurvey   QuestionType = "RandomSurvey"  // 随机问卷
	Survey         QuestionType = "Survey"        // 问卷嵌套

	// Exam specific types (考试专用)
	Subjective     QuestionType = "Subjective"    // 主观题
)

func (q QuestionType) String() string {
	return string(q)
}

func (q QuestionType) IsFillType() bool {
	switch q {
	case FillBlank, Textarea, MultipleBlank, HorzBlank, Signature, Barcode:
		return true
	}
	return false
}

func (q QuestionType) IsChoiceType() bool {
	switch q {
	case Radio, Checkbox, Select, Cascader, ImageRadio, ImageCheckbox, ImageCarousel:
		return true
	}
	return false
}

func (q QuestionType) IsMatrixType() bool {
	switch q {
	case MatrixAuto, MatrixRadio, MatrixCheckbox, MatrixFillBlank, MatrixScore, MatrixNps:
		return true
	}
	return false
}

func (q QuestionType) IsScoreType() bool {
	switch q {
	case Score, Nps, MatrixScore, MatrixNps, Judge:
		return true
	}
	return false
}

func (q QuestionType) IsExamType() bool {
	switch q {
	case FillBlank, Textarea, MultipleBlank, HorzBlank, Radio, Checkbox, Select, Judge, Subjective:
		return true
	}
	return false
}

func (q QuestionType) IsStructureType() bool {
	switch q {
	case Pagination, QuestionSet, Remark, SplitLine, Option, RandomSurvey, Survey:
		return true
	}
	return false
}