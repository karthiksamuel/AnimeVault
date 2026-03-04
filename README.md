AnimeVault – Anime Management Web Application
Overview

AnimeVault is a full-stack web application developed using Java (JSP, Servlets), JDBC, Oracle Database, and Apache Tomcat. The application allows users to manage their anime collection through a simple and interactive web interface.

Users can register, log in, and perform CRUD operations (Create, Read, Update, Delete) on anime records. Each anime entry includes details such as title, genre, episodes, rating, and image.

This project demonstrates core concepts of full-stack web development, including database integration, session management, dynamic web pages, and file handling.

Features

User Registration and Login

Session-based Authentication

Add Anime with Image Upload

View Anime Dashboard

Edit Anime Details

Delete Anime Records

Display Anime Images

Responsive UI using HTML and CSS

Home Page with Featured Anime

Technologies Used
Frontend

HTML

CSS

JSP

Backend

Java (JSP & Servlets)

JDBC

Database

Oracle Database

Server

Apache Tomcat

Tools

Eclipse IDE

Git

GitHub

Project Structure
AnimeVault
│
├── src/main/webapp
│   ├── home.jsp
│   ├── login.jsp
│   ├── register.jsp
│   ├── index.jsp
│   ├── addAnime.jsp
│   ├── editAnime.jsp
│   ├── deleteAnime.jsp
│   ├── logout.jsp
│   │
│   ├── css
│   │   └── style.css
│   │
│   ├── images
│   │
│   └── WEB-INF
│       └── web.xml
│
└── README.md
Database Setup

Create database user:

CREATE USER anime_db IDENTIFIED BY anime123;
GRANT CONNECT, RESOURCE TO anime_db;

Create tables:

CREATE TABLE users (
id NUMBER PRIMARY KEY,
username VARCHAR2(50),
email VARCHAR2(100),
password VARCHAR2(50)
);

CREATE TABLE anime (
id NUMBER PRIMARY KEY,
title VARCHAR2(100),
genre VARCHAR2(50),
episodes NUMBER,
rating NUMBER,
image VARCHAR2(100)
);
How to Run the Project

Install Oracle Database and Apache Tomcat

Clone the repository

git clone https://github.com/yourusername/AnimeVault.git

Import the project into Eclipse IDE

Configure Apache Tomcat Server

Run the project on server

Open browser

http://localhost:8096/AnimeVault/
Screenshots

Add screenshots of the following pages:

Home Page

Login Page

Dashboard

Add Anime Page

Edit Anime Page

Learning Outcomes

Full-stack web application development

Database connectivity using JDBC

Session management and authentication

File upload and image display

JSP dynamic page rendering

Deploying applications on Apache Tomcat

Future Improvements

Anime search functionality

Genre-based filtering

User profile system

Admin dashboard

REST API integration

Author

Karthik Davuluri
Student Full-Stack Developer
