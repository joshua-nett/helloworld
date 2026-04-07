#define SBRK_FAIL ((void *)-1)
#define NULL ((void *)0)

extern void exit(signed char status);
extern void print(char * message, unsigned long int length);
extern void *brk(); // Return CURRENT break
extern void *sbrk(unsigned char amount); // Increment break and return PREVIOUS break
extern void *s_sbrk(unsigned char amount); // Decrement break and return NEW break
void _start()
{
	void *str_mem = sbrk(14);
	if(str_mem == SBRK_FAIL){
		print("Failed to allocate memory\n", 27);
		exit(1);
	}
	((char *)str_mem)[0] = 'H';
	((char *)str_mem)[1] = 'e';
	((char *)str_mem)[2] = 'l';
	((char *)str_mem)[3] = 'l';
	((char *)str_mem)[4] = 'o';
	((char *)str_mem)[5] = ',';
	((char *)str_mem)[6] = ' ';
	((char *)str_mem)[7] = 'W';
	((char *)str_mem)[8] = 'o';
	((char *)str_mem)[9] = 'r';
	((char *)str_mem)[10] = 'l';
	((char *)str_mem)[11] = 'd';
	((char *)str_mem)[12] = '!';
	((char *)str_mem)[13] = '\n';
	((char *)str_mem)[14] = '\0';
	print(str_mem, 14);
	s_sbrk(14);
	str_mem = NULL;
	exit(0);
}
