name_drive=""
name_mnt=""
uuid_drive=""

# Partiion New Drive
sudo fdisk $drive

# Format New Drive
sudo mkfs.ext3 $drive

# Create Mount Point
sudo mkdir -p /mnt/$name_mnt

# Mount New Drive
sudo mount $name_drive $name_mnt

# Edit fstab, Add new drive's UUID to fstab
# Note: You still need to add the following line to fstab file
UUID=$uuid_drive $mnt_name ext4 defaults 0 2

# Test
sudo unmount $name_mnt
sudo mount -a
