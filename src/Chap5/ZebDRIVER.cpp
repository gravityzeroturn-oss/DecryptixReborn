#include "Zebdef0514.h"
#include "Zebgame0514.h"

int main()
{
  cout<<"Original version - Decryptix. (c)Copyright 1999 Liberty ";
  cout<<"Associates, Inc. Version 0.3\n\n" << endl;
  cout<<"Re-engineered and refactored entirely on new code for MIT and similiar"<< endl;
  cout<<"license by grace and through the work of Zebbediah Winston Beck"<<endl;
  cout<<"for Zero Gravity Engineering (Pty) Ltd."<<endl;
  bool playAgain = true;
  
  while(playAgain)
  {
 	 char choice = ' ';
 	 Game theGame;
 	 theGame.Play();
 	  
 	 cout<<"\nThe answer: ";
 	 theGame.Display(theGame.GetSolution());
 	 cout<<"\n\n"<<endl;
 	  
 	 while(choice != 'y' && choice != 'n')
      {
 	  cout<<"\nPlay again (y/n)";
 	  cin>>choice;
 	 }  
 	 playAgain=choice=='y'?true:false;
  }  
}

/*
MIT License

Copyright (c) 2026 Zero Gravity Engineering (Pty) Ltd

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

Chief Designer and Architect of Engineering Infrastructure:
Zebbediah Winston Beck
*/