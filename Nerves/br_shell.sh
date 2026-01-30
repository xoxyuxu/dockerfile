docker run --rm -it \
	-v $HOME/work/HOMEDIR:/home/br-user/ \
	-v $HOME/work:/home/br-user/work \
	-e USER_ID=$(id -u) \
	-e GROUP_ID=$(id -g) \
	-w /home/br-user/work/ br-dev bash
