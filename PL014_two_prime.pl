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
?- swipl -q -f PL014_two_prime.pl
myeval(
    let(x,
        const(9),
        let(y,
            const(3),
            sub(
                div(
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
*/


lookup(Var, [bind(Var, Value)| _ ], Value).
lookup(Var, [ _ |Rest], Value) :-
    lookup(Var, Rest, Value).

myeval(const(X), _, Value) :-
    Value is X.

myeval(var(Name), Scope, Value) :-
    lookup(Name, Scope, Value).

myeval(let(Name, Exp1, Exp2), Scope, Value) :-
    myeval(Exp1, Scope, XValue),
    myeval(Exp2, [bind(Name, XValue) | Scope], Value).

myeval(plus(X, Y), Scope, Value) :-
    myeval(X, Scope, XValue),
    myeval(Y, Scope, YValue),
    Value is XValue + YValue.

myeval(times(X, Y), Scope, Value) :-
    myeval(X, Scope, XValue),
    myeval(Y, Scope, YValue),
    Value is XValue * YValue.

% quotient
myeval(div(X, Y), Scope, Value) :-
    myeval(X, Scope, XValue),
    myeval(Y, Scope, YValue),
    Value is XValue / YValue.
% difference
myeval(sub(X, Y), Scope, Value) :-
    myeval(X, Scope, XValue),
    myeval(Y, Scope, YValue),
    Value is XValue - YValue.

