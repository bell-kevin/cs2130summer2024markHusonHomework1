% Kevin Bell
% Homework 1
% File: cs2130kevinBellHomework1.pl
% This is a practice Prolog program that creates a family tree

% Facts for females
female(ann).
female(beth).
female(liz).
female(sue).
female(jill).
female(mary).
female(carol).

% Facts for males
male(bob).
male(ted).
male(bill).
male(sam).
male(harry).
male(john).
male(matt).

% parentof facts based on the family tree diagram
parentof(beth,bill).
parentof(bill,jill).
parentof(bill,liz).
parentof(ann,jill).
parentof(ann,liz).
parentof(ann,ted).
parentof(liz,matt).
parentof(matt,john).
parentof(bob,carol).
parentof(harry,sue).
parentof(harry,sam).
parentof(carol,sue).
parentof(carol,sam).
parentof(sue,mary).
parentof(mary,john).

% Rule for childof
childof(Child, Parent) :- parentof(Parent, Child).

% Rule for siblings
siblings(Sib1, Sib2) :- parentof(Parent, Sib1), parentof(Parent, Sib2), Sib1 \== Sib2.

% Rule for sisterof
sisterof(Sis, Sib) :- siblings(Sis, Sib), female(Sis).
