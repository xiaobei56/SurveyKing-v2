package main

import (
	"log"
	"os"

	"github.com/gin-gonic/gin"
	"github.com/surveyking/surveyking/server/api"
	"github.com/surveyking/surveyking/server/rdbms/impl"
	"github.com/surveyking/surveyking/server/shared/core/utils"
)

func main() {
	// Initialize configuration
	utils.InitConfig()

	// Initialize database
	db := utils.InitDB()
	if db == nil {
		log.Fatal("Failed to initialize database")
	}

	// Auto migrate
	utils.AutoMigrate(db)

	// Initialize Redis
	utils.InitRedis()

	// Setup Gin
	gin.SetMode(gin.ReleaseMode)
	r := gin.Default()

	// CORS middleware
	r.Use(utils.CORSMiddleware())

	// Static files
	r.Static("/uploads", "./uploads")

	// Initialize services
	impl.InitServices(db)

	// Register routes
	api.RegisterRoutes(r)

	// Health check
	r.GET("/health", func(c *gin.Context) {
		c.JSON(200, gin.H{"status": "ok"})
	})

	// Get port
	port := os.Getenv("PORT")
	if port == "" {
		port = "1991"
	}

	log.Printf("Server starting on port %s", port)
	if err := r.Run(":" + port); err != nil {
		log.Fatal("Failed to start server:", err)
	}
}