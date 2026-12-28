# sql-stuff

-- Docker commands for local system
-- Setting up
-- docker run -d --name sql-mastery -e POSTGRES_PASSWORD=mysecretpassword -p 5432:5432 -d postgres:latest
-- For running specific container
-- docker exec -it sql-mastery psql -U postgres