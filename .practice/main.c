#include <stdio.h>

int sampleFunction(int a, int b);


int main()
{
	printf ("\n\n\n");

	printf ("This is my sample program.");

	printf ("This is the output of sampleFunction : %d", sampleFunction(5,4) );
	printf ("\n\n\n");
	return 0;

}

int sampleFunction(int a, int b)
{
	return a+b;
}
