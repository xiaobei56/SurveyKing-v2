package model

import (
	"time"
)

type BaseModel struct {
	ID        string    `json:"id" gorm:"primaryKey;type:varchar(36)"`
	CreatedAt time.Time `json:"createTime" gorm:"autoCreateTime"`
	UpdatedAt time.Time `json:"updateTime" gorm:"autoUpdateTime"`
}

type Account struct {
	ID           string    `json:"id" gorm:"primaryKey;type:varchar(36)"`
	Username     string    `json:"username" gorm:"type:varchar(100);uniqueIndex;not null"`
	Password     string    `json:"-" gorm:"type:varchar(255);not null"`
	Email        string    `json:"email" gorm:"type:varchar(255)"`
	Phone        string    `json:"phone" gorm:"type:varchar(20)"`
	Status       int       `json:"status" gorm:"default:1"` // 1:active, 0:inactive
	PasswordSalt string    `json:"-" gorm:"type:varchar(50)"`
	LastLoginAt  time.Time  `json:"lastLoginAt"`
	LastLoginIP  string     `json:"lastLoginIp" gorm:"type:varchar(50)"`
	DeletedAt    time.Time `json:"deletedAt,omitempty" gorm:"index"`
}

func (Account) TableName() string {
	return "t_account"
}

type User struct {
	ID        string    `json:"id" gorm:"primaryKey;type:varchar(36)"`
	AccountID string    `json:"accountId" gorm:"type:varchar(36)"`
	Name      string    `json:"name" gorm:"type:varchar(100)"`
	Avatar    string    `json:"avatar" gorm:"type:varchar(500)"`
	DeptID    string    `json:"deptId" gorm:"type:varchar(36)"`
	PositionID string   `json:"positionId" gorm:"type:varchar(36)"`
	Account   *Account  `json:"account,omitempty" gorm:"foreignKey:AccountID"`
	DeletedAt time.Time `json:"deletedAt,omitempty" gorm:"index"`
}

func (User) TableName() string {
	return "t_user"
}

type Role struct {
	ID          string   `json:"id" gorm:"primaryKey;type:varchar(36)"`
	Code        string   `json:"code" gorm:"type:varchar(50);uniqueIndex;not null"`
	Name        string   `json:"name" gorm:"type:varchar(100);not null"`
	Description string   `json:"description" gorm:"type:varchar(500)"`
	Status      int      `json:"status" gorm:"default:1"`
}

func (Role) TableName() string {
	return "t_role"
}

type Permission struct {
	ID         string        `json:"id" gorm:"primaryKey;type:varchar(36)"`
	Code       string        `json:"code" gorm:"type:varchar(100);uniqueIndex;not null"`
	Name       string        `json:"name" gorm:"type:varchar(100);not null"`
	Type       string        `json:"type" gorm:"type:varchar(20)"` // menu, button, field
	ParentID   string        `json:"parentId" gorm:"type:varchar(36)"`
	Path       string        `json:"path" gorm:"type:varchar(200)"`
	Sort       int           `json:"sort" gorm:"default:0"`
	Children   []Permission  `json:"children,omitempty" gorm:"-"`
}

func (Permission) TableName() string {
	return "t_permission"
}

type Dept struct {
	ID        string   `json:"id" gorm:"primaryKey;type:varchar(36)"`
	ParentID  string   `json:"parentId" gorm:"type:varchar(36)"`
	Name      string   `json:"name" gorm:"type:varchar(100);not null"`
	Code      string   `json:"code" gorm:"type:varchar(50)"`
	Sort      int      `json:"sort" gorm:"default:0"`
	Children  []Dept   `json:"children,omitempty" gorm:"-"`
}

func (Dept) TableName() string {
	return "t_dept"
}

type Position struct {
	ID        string `json:"id" gorm:"primaryKey;type:varchar(36)"`
	Name      string `json:"name" gorm:"type:varchar(100);not null"`
	Code      string `json:"code" gorm:"type:varchar(50)"`
}

func (Position) TableName() string {
	return "t_position"
}