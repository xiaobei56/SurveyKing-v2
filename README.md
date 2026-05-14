# SurveyKing - AI-Powered Survey & Exam Platform

<div align="center">

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Go Version](https://img.shields.io/badge/Go-1.21+-00ADD8.svg)](https://golang.org/)
[![React](https://img.shields.io/badge/React-18+-61DAFB.svg)](https://reactjs.org/)
[![TypeScript](https://img.shields.io/badge/TypeScript-5.0+-3178C6.svg)](https://www.typescriptlang.org/)

**SurveyKing** is an AI-powered, enterprise-grade survey and online exam system.
Create professional surveys from natural language, run exams with item banks and auto-grading.

[English](./README.md) | [简体中文](./README.zh-CN.md)

</div>

## Features

- 🤖 **AI Survey Generation** - Create surveys from natural language prompts
- 📝 **20+ Question Types** - Text, choice, matrix, cascader, file upload, signature, and more
- 🔗 **Powerful Logic Engine** - Show/hide logic, required rules, skip/branching, calculations
- 📊 **Exam & Assessment** - Item bank, question picker, randomized papers, auto-grading
- 📈 **Real-time Analytics** - Exportable reports (CSV/Excel/SPSS)
- 👥 **Collaboration** - Multi-user management, role-based permissions
- 🌐 **Multi-language** - English, Simplified Chinese (more coming)
- 🚀 **One-click Deploy** - Docker support, PostgreSQL/MySQL

## Tech Stack

| Layer | Technology |
|-------|------------|
| Backend | Go 1.21+ (Gin Framework) |
| Frontend | React 18 + TypeScript + Ant Design |
| Database | PostgreSQL 15+ |
| Cache | Redis |
| AI | OpenAI / DeepSeek / Siliconflow |

## Quick Start

```bash
# Clone the repository
git clone https://github.com/your-username/SurveyKing.git
cd SurveyKing

# Start with Docker
docker-compose up -d

# Or run locally
cd server && go run main.go
cd client && npm install && npm run dev
```

## Documentation

- [User Guide](https://surveyking.cn/help/quickstart)
- [Deployment Docs](./docs/deploy.md)
- [API Reference](./docs/api.md)

## License

MIT License - see [LICENSE](LICENSE) for details.

## Star History

[![Star History](https://api.star-history.com/svg?repos=your-username/SurveyKing)](https://star-history.com/#your-username/SurveyKing)