docker run --rm -it \
	-v $HOME/work:/home/br-user/work \
	-v $HOME/work/dot-nerves:/home/br-user/.nerves \
	-v $HOME/work/dot-mix:/home/br-user/.mix \
	-e USER_ID=$(id -u) \
	-e GROUP_ID=$(id -g) \
	-w /home/br-user/work/ br-dev bash
