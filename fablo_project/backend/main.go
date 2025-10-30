package main

import (
	"log"

	"github.com/ashish-bazad/btp_backend/handlers"
	"github.com/gin-gonic/gin"
)

func main() {
	// Create a new Gin router
	router := gin.Default()

	// Define the endpoint for requesting money
	router.POST("/requestmoney", handlers.RequestMoney)

	// Define the endpoint for confirming money
	router.POST("/confirmmoney", handlers.ConfirmMoney)

	router.POST("/readtransaction", handlers.ReadTransaction)

	// Start the server on port 8080
	if err := router.Run(":8080"); err != nil {
		log.Fatalf("Failed to start server: %v", err)
	}
}