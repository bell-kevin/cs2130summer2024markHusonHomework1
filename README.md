<a name="readme-top"></a>

# 

01 - Homework - First Prolog Program
Due: Wed May 8, 2024 11:59pmDue: Wed May 8, 2024 11:59pm
ungraded
Attempt
Submitted on May 6, 2024 2:51pmSubmitted on May 6, 2024 2:51pm
NEXT UP: Review Feedback
Attempt 1 Score:N/A
Unlimited Attempts Allowed
Objective: 

Become familiar with editing a program file and using that file in Prolog.  
NOTE:

The rest of this assignment, discusses downloading, installing, and running SWI Prolog to your system.  This is not so straight forward on Mac or Linux, though most Linux distributions have a package for installing SWI Prolog.  I searched for a solution and found a site that allows you to edit and run SWI Prolog programs, if you do not want to install it, or if you have a Mac.  Once your program is complete, you can copy the program into a text editor and save it on your local machine before uploading it for turn-in.
The site is:  https://swish.swi-prolog.org/
Links to an external site.
You can create and test your programs there.  The program itself will be exactly the same, but you will run it a little differently.  There is a text box for entering queries.  Once you type in the query, press the blue "RUN" button in the lower right corner.  The answers will appear in a box above the query box, with a line at the bottom if there are multiple answers.  Press the "NEXT" button in that output box to get the next answer, or press "STOP" to stop.

First Steps: 

Install SWI-Prolog from the SWI-Prolog website

Links to an external site..  The windows version includes a "GUI" interface, which allows you to edit program files.  For other platforms you  may need to use a text editor.  You may use any text editor, just save your files with a ".pl" extension.  When you first start SWI-Prolog in Windows, it looks like:

The startup screen for SWI-Prolog in Windows.

To start editing your program, click on File->New and navigate to the directory you plan to save your program in, then type in the name.  For example, my homework file will be in 2022 spring\cs2130\homework\01-a-first-prolog-program\   with the name, hw1

The file browser that opens when the File->New button is pressed, with the file name hw1 typed in.

Once I click on Save, it creates the file and opens the file in the built-in editor.

The editor screen that opens in Windows when creating a new file.

Just to make sure we don't forget, lets add a few comments to our code.  In Prolog, an end-of-line comment begins with a percent sign.  We ALWAYS add comments.  As a minimum, the header comments for our file contain our name, the file name, and a brief description of the program

% Waldo Wildcat
% Homework 1
% File:  hw1.pl
% This is a practice Prolog program that creates a family tree

Easy peasy... comments will be part of grade for all programming assignments!!
Okay, take a deep breath.

Prolog is different, really different, from Java, C++, or any other language you have probably used.  It is based on two concepts:

    Build a data base of facts (statements that are defined as true)
    Provide rules that combine facts and variables to find new things that are true

Facts:

A fact in Prolog defines either characteristics of nouns or relationships between nouns.  As an example, let's build a family tree.  We'll use the characteristics male and female, and the relation parentof to talk about the people in our tree.  Now we need to worry about syntax.  There are a few basic concepts:

    Only variables start with capital letters.  This means Jack is a variable, while jack is the person Jack.
    Each fact (and all lines of code) must end with a period. 
    Each fact has the form: 

characteristic(noun). 
OR 
relationship(noun1, noun2, ... , nounn).

Let's take a look at our family.

Females:   Ann, Beth, Liz, Sue, Jill, Mary, and Carol

Males:  Bob, Ted, Bill, Sam, Harry, John, and Matt

Our facts for the characteristic female would start as:

female(ann).
female(beth).
. . .

In your program write the facts for the females and males.  Remember all the names and "female" and "male" must begin with a lower-case letter, and the fact ends with a period.  A characteristic is something that applies to a single noun.  In this case "female" is applied one at a time to each female in our list.  The form of the fact is important and is used by the inference engine to answer questions.

You should end up  with something that looks like:

A screen shot of the editor contents with the header comments and facts for male and female.

Given all the people, how are they related?  People use pictures, but that's hard to represent in the computer.  Here is our picture:

The family tree

Next let's look at a relationship facts.  We could have  a relationship between multiple nouns, but our facts are only going to relate two nouns to say:  noun1 is the parent of noun2  we would have:

parentof(beth, bill).

Here we are saying that Beth is the parent of Bill.  Once again, all of the words start with lower-case letters and each time we apply the fact "parentof" we need to have two things inside parenthesis and separated by a comma with the whole thing ending with a period. Add the "parentof" relationships using the diagram above.  Once again, make sure everything starts with a lower-case letter and that each line ends with a period.

It should look something like:

A sreenshot of the parentof facts.

Note the "[modified]" flag next to the file name.  To save our file, choose File ->Save buffer and it will update the contents of the file

 

Before we go further, let's try "running" our Prolog program.  To run a program, we need to return to the SWI-Prolog window.  Select File-> Consult and select the file.  This will load the database with any facts and rules that we have created in our file.   If any errors are indicated, check for periods, Capital letters, and other syntax errors in the file.

When "running" a program, we use the inference engine with the facts and rules to determine what is true.  Try the following "queries" in your program:

female(matt).   which should return false

parentof(bill, beth).  which should also return false

parentof(beth, bill).  which should return true

Impressive???

An image of the results discussed above.

All facts are entered the same way and are defined as true.  Querying facts is kind of... boring.  We know they are true and should be able to find the answer just by reading the facts.  We can use some variables to get multiple answers...

For example, to find out the parents of  Liz, we could add a query with a variable in it:

parentof(Parent, liz).

"Parent" is a variable.  When we type this, we get one answer (a value for Parent that makes parentof true):

Output of the second query, waiting for a semicolon to be typed.

But there are TWO answers... since the prompt "?-" has not appeared, the inference engine is telling us it isn't done.  We need to use use a semicolon to get any additional answers:

The screen after entering a semicolon shows the second answer and the prompt.

Because we see the prompt, we know the query finished listing all the true answers.

We can also get all the children of a person listed, by using a variable for the child (remember capital letter).

For example, all the children of Ann could be found with:  parentof(ann, Child).

Result of query parentof(ann, Child). Showing Jill, Liz, and Ted as Ann's children.
Rules rule!!

The power of Prolog comes from the inference engine and the rules.  Rules tell us how to combine facts and other rules to determine new things that are true.  A rule uses variables combined with facts and maybe other rules to determine something new.
Example 1:

Family relationships are not limited to "parentof."  We have parents, children, grandparents, aunts, uncles, cousins, etc.  Let's start with defining a relationship "childof" to go with "parentof."  We could try typing everything in, but we already did that for parentof... so let's use that.  If Parent is the parent of Child, then Child is the child of Parent, right?

When writing this in Prolog, we kind of write it backwards... think of it as: Child is the child of Parent when Parent is the parent of Child

We add some variables (here I've used Child and Parent, but they can be anything that starts with a capital letter), and a special two character operator....   ":-", a colon followed by a minus.  Read this as " is true when                                     is/are true", where the underlined part is what goes on the right hand side of the :-

What we want our rule to say is something like:  Child is a child of Parent is true when Parent is a parent of Child is/are true.

Let's give it a try:  

childof(Child, Parent) :- parentof(Parent,Child).

NOTE:  we still need the period at the end and the only variables are the Child and the Parent, so they are the ONLY things that start with capital letters.  It would look like this in the editor:

An image of the program line in the editor. childof(Child, Parent) :- parentof(Parent,Child).

Try some queries now with childof to see if it works.

Example 2:

Now let's try something else... let's make a rule for siblings.  Two people are siblings if they have a parent in common... Looking at our rule structure we have                               is true when                                   is/are true.

Sib 1 is a sibling of Sib 2  is true when Parent is a parent of Sib1 AND Parent is a parent of Sib2 is/are true.

To do this we use the comma, ','  operator, which means AND. (the semicolon means OR and parenthesis can be used to group things, just like other programming languages).  Because we have more than one thing on the right, I'll put them on separate lines to make them easier to read.  Our resulting rule is:

siblings(Sib1, Sib2) :- parentof(Parent, Sib1),
                        parentof(Parent, Sib2).

Let's try it out.  Try typing: 

siblings(ted, jill).  the result is true

Let's try all of Ted's siblings... 

siblings(ted, Asib).    the result should list Jill and Liz

What we see is:

This shows Ted and Liz are siblings from the first query and Jill, Liz, and Ted are Ted's siblings in the second query.

Wait... Can Ted be his own sibling?  Only if his name is George Foreman... We can stop Ted from appearing by adding a check for names that are not equal... in Prolog that is \==  for Not ==

The new rule is:

siblings(Sib1, Sib2) :- parentof(Parent, Sib1),
                        parentof(Parent, Sib2),
                        Sib1 \== Sib2.

And our query for the siblings of Ted results in:

This lists Jill and Liz as Ted's siblings then shows false, indicating that all other answers are false.

The false is the result of the first two conditions being true, but the last being false, which ends our search.
Example 3:

Now let's try something more complex, like sisterof.   Here we need to put our Prolog hats on and think:
                                    is true when                                         is/are true.

Sister is the sister of Sibling  is true when Sister and Sibling are siblings AND Sister is female.  This is our first time using a rule inside another rule.

Again we use the ','  operator, for AND.  The rule is:

sisterof(Sis, Sib) :- siblings(Sis, Sib),
                      female(Sis).

Try all the sisters of Ted and all the sisters of Jill.

sisterof(Sister, ted).

and

sisterof(Sister, jill).

You should see something like:

These results list Jill and Liz as Ted's sister and list Liz twice as Jill's sister.

Now you may be asking yourself, "Why is Liz listed twice?"  The inference engine searches for all possible conditions that result in truth.  Because Liz and Jill share two parents, then the "sister" relationship is gained through both parents.  The output is the result of the the inference engine trying Bill as a parent and getting "true" and then trying Ann as a parent and getting "true."
Turn in:

Turn in your Prolog file (.pl) to Canvas.  Next week we'll look at more complex rules and recursion in the rules.


== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

<p align="right">(<a href="#readme-top">back to top</a>)</p>
