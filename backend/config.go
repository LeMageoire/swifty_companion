package main

import "fmt"

type Config struct {
	FTClientID     string
	FTClientSecret string
	FTRedirectURI  string
	FTBaseURL      string
	ListenAddr     string
}

func loadConfig(getenv func(string) string) (Config, error) {
	var missing []string
	read := func(key string) string {
		value := getenv(key)
		if value == "" {
			missing = append(missing, key)
		}
		return value
	}
	config := Config{
		FTClientID:     read("FT_CLIENT_ID"),
		FTClientSecret: read("FT_CLIENT_SECRET"),
		FTRedirectURI:  read("FT_REDIRECT_URI"),
		FTBaseURL:      read("FT_BASE_URL"),
		ListenAddr:     read("LISTEN_ADDR"),
	}
	if len(missing) > 0 {
		return Config{}, fmt.Errorf("missing environment variables: %v", missing)
	}
	return config, nil
}
