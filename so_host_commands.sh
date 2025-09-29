
#Navigate to the lab2 directory in your terminal and run: in my case >
cd C:\so-labs\lab3

#Step 1: 
# Build the Docker image. (download the image from the repo)
#   Build the image: Execute the docker build command. 
#   The name you assign to your image: lia-so-lab3-image
#   The . at the end indicates that the current directory is the build context.
docker build -t lia-so-lab3-image .
#

#Step2: 
#Run the Docker container.
docker run -p 8090:80 --name lia-so-container-lab3 -d lia-so-lab3-image


#Step 3
#Open your web browser and navigate to http://localhost:8090 
#You should see the "Hello World from Nginx!" message displayed. 


#Step 4:
#Then, use docker exec to enter the container's shell. 
#For instance, if your container is named my-container and it has Bash installed:
docker exec -it lia-so-container-lab3 sh
#Verify the shell of the container appears in a new line: /uaem #

#Step 5:
#Explore the linux distributions installed in the container
cat /etc/os-release
#Show Hardware info
#CPU model
cat /proc/cpuinfo | grep "model name"
#Main Memory: Shows total, used, and free physical and swap memory in human-readable format.
free -h

#Step 7:
#Using the mkdir command create the following directory: /home/secured_folder
mkdir -m 755 /home/secured_folder
ls -l /home/secured_folder
# Practice Question?
#  1- What is the output of the previous command?
#  2- What file type is?
#  3- What premission have the user, the group and other in the index.html?
#  4- What user can write the file?


#Step 8:
#Using the mkdir command create the directories and subdirectoris for Students and Faculty under /uaem
#/uaem
#/uaem/Students {Robbert, Matty, Leo}
#/uaem/Faculty {Prof.Brown, Prof.Green, Prof.White}
#/uaem/Faculty/Prof.Brown/ {Courses, Papers, Grants Committees}
#/uaem/Faculty/Prof.Brown/Courses {CS101, CS105}
#/uaem/Faculty/Prof.Brown/Committees {SOSP, COST-11}




#Step 9:
man find
find /uaem/ -type d
# Practice Question?
#  1- What is the output of the previous command?


#Step 10:
ls -l /uaem/Faculty/Prof.Brown/Courses
# Practice Question?
#  1- What is the output of the previous command?
#  2- What file type is?
#  3- What premission have the user, the group and other in every directory and file listed ?



### STOP CONTAINER
docker stop lia-so-container-lab3
### Remove the Container:
docker rm lia-so-container-lab3
### Then, remove the image using:
docker rmi lia-so-lab3-image
