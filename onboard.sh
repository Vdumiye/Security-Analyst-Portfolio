#1. Ask the admin for the new employee's name 
echo "Enter the new username:"
read username

#2. Create the user
sudo useradd -m $username

#3. Set a temp password (user will change it later)
echo "$username:Password123" | sudo chpasswd

#4. Secure their home directory (owner can do everything, others nothing)
sudo chmod 700 /home/$username

#5. Log the success 
echo "$(date): User $username created successfully" >> setup_log.txt

echo "Onboarding complete for $username!"

#Create welcome file to alert new employee to change password
echo "Security Policy: Please change your password immediatley. Do not share it" | sudo tee  /home/$username/Welcome.txt

#Change ownership of file to user
sudo chown $username:$username /home/$username/Welcome.txt
