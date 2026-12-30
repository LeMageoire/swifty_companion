/*
 * information about the Go programming language
 * https://learnxinyminutes.com/go/
 *
 */
package main

import (
	"log"
	"os"
)

func main() {
	_, err := loadConfig(os.Getenv)
	if err != nil {
		log.Fatal(err)
	}
	// Use the loaded config
}
