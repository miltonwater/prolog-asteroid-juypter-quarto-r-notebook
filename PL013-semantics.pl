/**
author: miltonwater
run: swipl -q -f PL013-semantics.pl
date: 20261108
client: CSC301 (Fall2026)
subject: Fundamentals of Program Languages
title: unit tests
hashtag: member, feature
description: defines relationship rules
libs:
section: declarative logic
group: class or function or module or script or test or main or snip
topics: structures, methods, print, math
version: 0.0.1 (v001)
url: https://www.swi-prolog.org/pldoc/doc_for?object=section%28%27packages%2Fplunit.html%27%29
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