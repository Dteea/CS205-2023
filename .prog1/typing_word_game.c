/* 
Doney Tran
CS205
Typing Game
*/

/* This is a game that tests a user's typing speed using arrays and a shuffle algorithm to simulate randomness */

/* Preprocessors */
#define _DEFAULT_SOURCE
#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <sys/time.h>

int main()
{
	/* Variables */
	char userInput[6];	
	char sentence[9][6];
	int loopCount = 0;	
	int totalWords = 8;	
	int randomNumber;
	int totalWordsOffset = 9;

	/* Initialize time and generate a value use as a seed for random numbers */
	struct timeval currentTime;
	struct timeval endTime;
	struct timeval elapsedTime;
	gettimeofday(&currentTime, NULL);
	srand(currentTime.tv_usec);

	/* Add words to 2 dimensional array */
	strcpy(sentence[0], "the");	
	strcpy(sentence[1], "quick");	
	strcpy(sentence[2], "brown");	
	strcpy(sentence[3], "fox");	
	strcpy(sentence[4], "jumps");	
	strcpy(sentence[5], "over");	
	strcpy(sentence[6], "the");	
	strcpy(sentence[7], "lazy");	
	strcpy(sentence[8], "dog");	
	
	
	/* Introduce user to game */		
	printf("This is a game that tests typing speed. Please type in lowercase.\n");
	randomNumber = rand() % totalWordsOffset;
	--totalWordsOffset;
	char temp[100];
	/* Using Durstenfield's version of Fisher Yates shuffle algorithm*/
	do
	{
			
		printf("Word #%d is %s: ", loopCount + 1, sentence[randomNumber]);

		fgets(temp, 100, stdin);
		sscanf(temp, "%s", userInput);
		/* User input + validation */
		if (strncmp(userInput, sentence[randomNumber], 6) == 0)
		{
			if (loopCount == 0)
			{
				gettimeofday(&currentTime, NULL);
			}

			++loopCount;

			/* Using Durstenfield's version of Fisher Yates shuffle algorithm by copying string to the last array and decreasing the range of what the random value can be */
			strncpy(sentence[randomNumber], sentence[totalWords], 6);
			randomNumber = rand() % totalWordsOffset;
			
			/* Uhhh rand make a word repeat itself, not good bad rand :'( */
			if (totalWordsOffset != 1)
			{
				--totalWordsOffset;
			}
			
			--totalWords;
		}
	
		else
		{
			printf("Incorrect, Please try again\n");
		}	



	} while (loopCount < 9);
	
	/* Find how long in seconds for the user to finish typing all the words */
	gettimeofday(&endTime, NULL);
	timersub(&endTime, &currentTime, &elapsedTime);	

	/* Show user how long it took them */	
	printf("Your time is: %ld seconds!\n",elapsedTime.tv_sec);

	return 0;
}


