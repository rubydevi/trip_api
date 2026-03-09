<div align="center">
 <img src="app-logo.png" alt="logo" width="140"  height="auto" />
  <br/>
  <h1><b>Trip API</b></h1>

<div align="center">
<h2>ER Diagrma</h2>
<img width="741" alt="Screenshot 2023-09-25 at 12 07 22" src="./public/jetlogix-db-schema.png">

</div>

</div>

<a name="readme-top"></a>

<!-- TABLE OF CONTENTS -->

# 📗 Table of Contents

- [📖 About the Project](#about-project)
  - [🛠 Built With](#built-with)
    - [Tech Stack](#tech-stack)
    - [Key Features](#key-features)
- [💻 Getting Started](#getting-started)
  - [Setup](#setup)
  - [Install](#install)
  - [Setup .ENV](#setup-env)
  - [Usage](#usage)
  - [Run tests](#run-tests)
  - [Run API Endpoints](#api-endpoints)
- [👥 Authors](#authors)
- [🔭 Future Features](#future-features)
- [📝 License](#license)

<!-- PROJECT DESCRIPTION -->

# 📖 Trip API <a name="about-project"></a>

A small Ruby on Rails API that serves trip/destination data. The API supports listing, filtering, sorting, and retrieving detailed information for individual trips. This project is designed to build clean, well-structured backend services.

## 🛠 Built With <a name="built-with"></a>

### Tech Stack <a name="tech-stack"></a>

  <ul>
    <li><a href="https://rubyonrails.org/">Rails</a></li>
  </ul>

  <ul>
    <li><a href="https://www.ruby-lang.org/en/">Ruby</a></li>
  </ul>

  <ul>
    <li><a href="https://www.mysql.com/">PSQL</a></li>
  </ul>

  <ul>
    <li><a href="https://github.com/rspec/rspec-rails">RSpec-Rails</a></li>
  </ul>

  <ul>
    <li><a href="https://github.com/ged/ruby-pg">Ruby Pg</a></li>
  </ul>

<!-- Features -->

## Key Features <a name="key-features"></a>

### Service Object for Query Logic

Search, filtering, and sorting logic is handled in a dedicated service:

```
app/services/trips_query_service.rb
```

---

### Serializer Pattern

The project uses serializers to control API output rather than rendering directly from models.

---

### Pagination

Pagination is implemented using **Kaminari** to avoid returning large datasets in a single request.

---

### Validations

Model validations ensure data integrity:
* presence validations for required fields
* rating constrained to values between **1–5**

---

<p align="right">(<a href="#readme-top">back to top</a>)</p>



<!-- GETTING STARTED -->

## 💻 Getting Started <a name="getting-started"></a>

To get a local copy up and running, follow these steps.

### Setup

Clone this repository to your desired folder:

```sh
  cd my-folder
  git clone https://github.com/rubydevi/trip_api.git
```

### Install

Install this project with:

```sh
  cd trip_api

  bundle install
```

### Setup .ENV

1. create an env file by running the following command

```sh
  touch .env
```

Or create the .env file manually at the root of the application.

2. open databse.yml file and Find the default: &default section in the file and copy the credentials into your .env file:

```sh
  DATABASE_USERNAME=your_username
  DATABASE_PASSWORD=your_password
```

### Usage

To run the project, you will need to execute:

```sh
  rails db:create

  rails db:migrate

  rails db:seed

  rails s
```
The run the GET requests, you can simply run the following two endpoints below:

```sh
  GET /api/v1/trips
  GET /api/v1/trips/:id
```
For POST requests, pass the body of the request like below:

```json
	{
		"trip": {
			"name": "Yosemite National Park",
			"image_url": "https://example.com/yosemite.jpg",
			"short_description": "A stunning national park known for granite cliffs and waterfalls.",
			"long_description": "Yosemite National Park in California’s Sierra Nevada mountains is famed for its giant sequoia trees and iconic vistas.",
			"rating": 5
		}
	}
```

and use the endpoint below:
```sh
	POST /api/v1/trips
```

### Run tests

To run tests, run the following command:

```sh
  rails db:migrate RAILS_ENV=test
  bundle exec rspec spec/requests/trips_spec.rb
  bundle exec rspec spec/models/trip_spec.rb
```


<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- AUTHORS -->

## 👥 Author <a name="authors"></a>

👤 Chongtham Ruby Devi

- GitHub: [@rubydevi](https://github.com/rubydevi)
- LinkedIn: [@Chongtham Ruby Devi](https://www.linkedin.com/in/chongtham-bhoomika/)

<p align="right">(<a href="#readme-top">back to top</a>)</p>

<!-- Trade Offs -->
## Trade-offs <a name="trade-offs"></a>

### Simplicity vs Over-engineering

Given the project time estimate (3–4 hours), the implementation focuses on **clarity and maintainability** rather than introducing complex architecture.

For example:

* Service objects were used for query logic
* Additional layers (repositories, policies, etc.) were avoided to keep the code straightforward.

---

### Indexing

Basic indexes can be added for fields frequently queried (such as `rating` or `name`) to improve performance, but since the dataset is small this was kept minimal.

---


<!-- FUTURE FEATURES -->

## 🔭 Future Features <a name="future-features"></a>

### API Documentation
Add Swagger/OpenAPI documentation so developers can easily explore the API.

### Caching
Add caching on the index endpoint to improve performance for frequently accessed queries.

### Background Jobs
Introduce a background job (e.g., Sidekiq) for tasks like generating analytics or nightly summaries of trip ratings.

### Docker Support
Add a `Dockerfile` and `docker-compose.yml` to simplify local setup and ensure consistent environments.

<p align="right">(<a href="#readme-top">back to top</a>)</p>


<!-- LICENSE -->

## 📝 License <a name="license"></a>

[![MIT License](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
