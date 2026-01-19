# Care Visit Logger

A Ruby on Rails practice project for tracking care visits for aged care clients.

## About

This application covers core Rails concepts including:

- Models with ActiveRecord associations
- Model validations and custom methods
- RESTful controllers with nested resources
- ERB views with forms and partials
- Database migrations and seeds

## Technology

- Ruby 3.3
- Rails 8
- SQLite3
- ERB templating
- Tailwindcss 3.3
- DaisyUI 4.12

## Features

- **Client Management**: Create, view, edit, and delete client profiles
- **Care Visit Logging**: Record visit details including date, time, type, and tasks
- **Dashboard**: View recent visits and statistics

## Getting Started

### Prerequisites

- Ruby 3.0 or higher
- Bundler

### Installation

```bash
# Clone the repository
git clone https://github.com/campbell-dev-au/care-visit-logger.git
cd care-visit-logger

# Install Ruby dependencies
bundle install

# Setup database
rails db:create db:migrate db:seed

# Build CSS (initial build required)
rails tailwindcss:build

# Start the development server
bin/dev
```

Visit `http://localhost:3000` to use the application.
