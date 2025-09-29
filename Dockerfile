# Dockerfile

#The line FROM nginx:alpine in a Dockerfile serves to specify the base image for the Docker image being built.
#FROM: This is a Dockerfile instruction that designates the parent image from which the new image will be built. 
#All subsequent instructions in the Dockerfile will be applied on top of this base image's filesystem.
FROM nginx:alpine
#nginx:alpine: This specifies the particular image to be used as the base.
#nginx: This refers to the official Nginx Docker image, which contains the Nginx web server software.
#alpine: This is a tag indicating that the Nginx image is built on Alpine Linux. Alpine Linux is a lightweight, 
#security-oriented, and resource-efficient Linux distribution, making nginx:alpine a popular choice for creating smaller, 
#faster, and more efficient Docker images.


# Set the working directory to /uaem
WORKDIR /uaem
# Create a startup script
COPY startup.sh /usr/local/bin/startup.sh
# Make the startup script executable
RUN chmod +x /usr/local/bin/startup.sh

# Change ownership of the /uaem directory to the 'root' user
RUN chown -R root:root /uaem

COPY src/index.html /usr/share/nginx/html/index.html
# Expose port 80 (Nginx's default HTTP port)
EXPOSE 80

# Command to run Nginx when the container starts
# Define the command to run when the container starts
CMD ["/usr/local/bin/startup.sh"]

