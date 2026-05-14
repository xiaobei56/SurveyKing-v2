package main

import (
	"log"
	"os"
	"os/exec"
	"path/filepath"
	"strings"
)

// Version information
const (
	Version   = "0.1.0"
	BuildTime = "2026-05-15"
	GoVersion = "1.21+"
)

func main() {
	log.Printf("SurveyKing v%s\n", Version)

	// Get current working directory
	cwd, err := os.Getwd()
	if err != nil {
		log.Fatal(err)
	}
	log.Printf("Working directory: %s\n", cwd)

	// Run based on command
	if len(os.Args) > 1 {
		cmd := os.Args[1]
		switch cmd {
		case "build":
			build()
		case "test":
			runTests()
		case "migrate":
			runMigrations()
		default:
			log.Printf("Unknown command: %s\n", cmd)
		}
	} else {
		log.Printf("Usage: make [build|test|migrate]\n")
	}
}

func build() {
	log.Println("Building server...")
	exec.Command("go", "build", "-o", "surveyking", ".").Run()

	log.Println("Building client...")
	clientDir := filepath.Join("..", "client")
	if _, err := os.Stat(clientDir); err == nil {
		exec.Command("npm", "run", "build").Run()
	}
}

func runTests() {
	log.Println("Running tests...")
	cmd := exec.Command("go", "test", "./...")
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr
	cmd.Run()
}

func runMigrations() {
	log.Println("Running migrations...")
	// Run database migrations
	cmd := exec.Command("go", "run", ".", "migrate")
	cmd.Stdout = os.Stdout
	cmd.Stderr = os.Stderr
	cmd.Run()
}

func getGitCommit() string {
	cmd := exec.Command("git", "rev-parse", "--short", "HEAD")
	output, _ := cmd.Output()
	return strings.TrimSpace(string(output))
}