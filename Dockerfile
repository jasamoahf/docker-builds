#get python version from Dockerhub
FROM python:3.9-slim

# Set a working directory for the container
WORKDIR /app

# Copy the contents from the repo into the container
COPY ./app

#run this command to install requirements in the container
RUN pip install -r requirements.txt

#make port 5000 publically available 
EXPOSE 5000

# define environment variables
ENV FLASK_APP=main.py
ENV FLASK_RUN_HOST=0.0.0.0

#run the app when the container launches
CMD ["flask", "run"]

