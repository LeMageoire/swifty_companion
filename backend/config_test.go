package main

import (
	"strings"
	"testing"
)

var configKeys = []string{
	"FT_CLIENT_ID",
	"FT_CLIENT_SECRET",
	"FT_REDIRECT_URI",
	"FT_BASE_URL",
	"LISTEN_ADDR",
}

func validEnv() map[string]string {
	return map[string]string{
		"FT_CLIENT_ID":     "your_client_id",
		"FT_CLIENT_SECRET": "your_client_secret",
		"FT_REDIRECT_URI":  "your_redirect_uri",
		"FT_BASE_URL":      "your_base_url",
		"LISTEN_ADDR":      "your_listen_addr",
	}
}

func TestLoadConfigMissingKeys(t *testing.T) {

	// Iterate over the config keys
	for _, key := range configKeys {
		t.Run(key, func(t *testing.T) {
			env := validEnv() // Get a valid environment map
			delete(env, key)  // Remove the current key to simulate a missing key

			_, err := loadConfig(func(key string) string {
				return env[key]
			})

			if err == nil {
				t.Fatalf("Expected error for missing key %s, but got nil", key)
			}
			if !strings.Contains(err.Error(), key) {
				t.Errorf("Expected error message to contain key %s, but got: %v", key, err)
			}
		})
	}
}

func TestLoadConfigMissingMultipleKeys(t *testing.T) {
	// Remove multiple keys to simulate missing keys
	env := validEnv()
	delete(env, "FT_CLIENT_ID")
	delete(env, "FT_CLIENT_SECRET")

	_, err := loadConfig(func(key string) string {
		return env[key]
	})

	if err == nil {
		t.Fatal("Expected error for missing keys, but got nil")
	}
	if !strings.Contains(err.Error(), "FT_CLIENT_ID") || !strings.Contains(err.Error(), "FT_CLIENT_SECRET") {
		t.Errorf("Expected error message to contain missing keys, but got: %v", err)
	}
}

func TestLoadConfigAllKeysPresent(t *testing.T) {
	env := validEnv() // Get a valid environment map

	config, err := loadConfig(func(key string) string {
		return env[key]
	})

	if err != nil {
		t.Fatalf("Expected no error, but got: %v", err)
	}
	want := Config{
		FTClientID:     "your_client_id",
		FTClientSecret: "your_client_secret",
		FTRedirectURI:  "your_redirect_uri",
		FTBaseURL:      "your_base_url",
		ListenAddr:     "your_listen_addr",
	}
	if config != want {
		t.Errorf("Expected config %v, but got %v", want, config)
	}
}
