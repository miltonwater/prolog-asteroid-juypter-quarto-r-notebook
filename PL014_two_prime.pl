/**
author: miltonwater
run: swipl -q -f PL014_two_prime.pl
date: 20261210
client: CSC301 (Fall2026)
subject: Fundamentals of Program Languages
title: Semantics - Assignment 9
hashtag: grammar, semantics,  expressionn, variable
description: add more grammar and test operations
libs:
section: declarative logic
group: class or function or module or script or test or main or snip
topics: snytax, semantics, Backus-Naur Form
version: 0.0.1 (v001)
url: https://www.geeksforgeeks.org/compiler-design/bnf-notation-in-compiler-design/
BACKLOG:

shortcuts:
%dcg generates ${1:clause} --> ${0:body}.
clause --&gt; body.
%rule generates ${1:functor_name}(${2:argument}) :-\n\t${0:%% body}
rule --&gt; body.
%face generates ${1:functor_name}(${2:argument}).
face --&gt; body.
*/

/** <examples>
?-is_digesting(stork,mosquito).
myeval(plus(const(1), times(const(2), const(3))), X). 
X=7.
*/

% plus(A,B) :- A + B.
% times(A,B) :- A * B.
% const(C) :- C.

myeval(plus(X,Y),Value) :-
myeval(X,XValue),
myeval(Y,YValue),
Value is XValue + YValue.

myeval(times(X,Y),Value) :-
myeval(X,XValue),
myeval(Y,YValue),
Value is XValue * YValue.

myeval(const(X),Value) :- Value is X.

myeval(quotient(X,Y),Accumalator,Value) :-
myeval(X,Accumalator,XValue),
myeval(Y,Accumalator,YValue),
Value is XValue / YValue.
myeval(difference(X,Y),Accumalator,Value) :-
myeval(X,Accumalator,XValue),
myeval(Y,Accumalator,YValue),
Value is XValue - YValu

myeval(
    let(x,
        const(9),
        let(y,
            const(3),
            difference(
                quotient(
                    var(x),
                    var(y)
                ),
                const(1)
            )
        )
    ),
    []
  , Value
).