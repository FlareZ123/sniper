# Explicit threshold for the exact bisection formula; ordinary almost-square equivalence

Agent 144, 14 December 2026. Companion to [the exact formula and original Problem 6 review](../results/exact-bisection-formula-agent144.md), pinned blob 1b8031957fab127148a893b88b9aa22edd2dd01c. This strengthens the author-level result by eliminating its unspecified threshold. It also relates the remaining worst-order exponent to ordinary (not parity-restricted) almost-square approximation.

## 1. Explicit theorem

For every odd n=2k+1>=20001, the formula in the pinned proof holds exactly:

    B(n)=(k^2+F(n))/2,
    F(n)=min_{p,q positive odd} (p+q-2+|n-pq|)/2.

No claim is made here for smaller n. The numerical threshold is deliberately conservative.

Write x=floor(sqrt(k)), so x>=100, x^2<=k<(x+1)^2, and k>=100x.

### Upper witness and realizability of minimizers

Let m=floor(sqrt(n))+1, w=m^2-n>0, b=floor(sqrt(w)). Select z in {b,b+1} with parity opposite m. Then 0<=z<=b+1, and |w-z^2|<=2z+1. Since 49n<=100x^2 (use k<(x+1)^2 and x>=100), 7(m-1)<=10x. Also w<2m and 50m<=x^2, so 5b<=x. We have m>x and z<=x/5+1, hence p=m-z and q=m+z are positive odd. Let s=(p-1)/2, v=(q-1)/2, r=(n-pq)/2. These are integers, s,v>=0, s+v=m-1, and 2|r|=|w-z^2|<=2z+1 implies |r|<=z. Therefore

    3(s+v+|r|) <= 3(10x/7+x/5+1) <= 5x.

In particular F(n)<=5x/3. For any minimizing pair p=2s+1,q=2v+1 the same cost inequality holds. It implies 3(p+q)<=10x+6 and 3pq>=6x^2-10x+3. Then

    100p>=57x,  100q>=57x,  5(p+q)>=14x.

For example, if 100p<57x, then 300pq<=57x(3q)<=570x^2+342x, contradicting 300pq>=600x^2-1000x+300 for x>=100. The q bound is symmetric. If 5(p+q)<14x, the identity (p+q)^2>=4pq gives 300pq<=588x^2, another contradiction. Consequently s,v>=1, 200s,200v>=57x-100, and 15|r|<=4x+15, by the cost bound and the lower bound on p+q. These inequalities imply |r|<=s,v for x>=100. Thus the explicit cyclic construction in Section 2 of the pinned manuscript attains F(n), giving L<=F(n)<=5x/3 for a minimizing tournament.

### Explicit band, parity, and selection estimates

Use Sections 3–5 of the pinned manuscript, with R=L+1<=2x, D=k-L>=k-2x>18x. The extreme bands each have size at most 2R+1, so at most 8x+2 extreme vertices in total. Both witness-cut sides meet the middle band, and the same two-vertex removal argument bounds middle degree width by R. The middle mean deviation has absolute value at most

    k(8x+2)/(2k-8x-1) <= 5x,

where the last inequality is equivalent to (2x-2)k>=40x^2+5x and follows from k>=x^2, x>=100. Thus every middle deviation has magnitude <=7x. Every within-band swap changes the sum by <=2x, and every exchange of one low plus one high vertex for two middle vertices changes it by <=18x<D. The opposite averages in the odd-middle parity contradiction have magnitude <=(7x+2x)/2<D/2, since low plus high deviation is between -R and R. Therefore the parity argument applies without any asymptotic exception.

In the resulting sizes 2s+1,2c,2h we have s,h<=R<=2x, c=k-s-h>=k-4x. The median argument gives alpha+S<=L<=2x. There are at most S nonzero integer errors. All middle selection sizes in the endpoint profiles of Section 5, and their complements, are at least c-2max(s,h)-1>=k-8x-1>S. Thus the endpoint sign choices are valid. The two cuts used to derive gamma+S+|J|<=L for h>0 are negative: their doubled sums are bounded above by -k+2x+14x and -k+2x+4x+14x respectively. The sign connectivity and both endpoint residual inequalities are therefore justified for x>=100, with no unspecified large-order condition.

### Exact integer forcing, avoiding asymptotic estimates

Use the notation of Section 6 of the pinned manuscript. For s>=h set t=s-h, delta=beta-t, r=2hJ+e. We know 0<=t<=2x, alpha+|r|<=L, 0<=S<=L<=2x, and (2s+1)(s-alpha)<=S. Hence

    -S <= 2t(alpha-t) <= alpha^2/2 <= 2k.

The lower bound follows if t>alpha by comparing 2t(t-alpha) with (2s+1)(s-alpha), and is immediate otherwise. The total identity, rearranged exactly, is

    k-2(k-t)delta = A := alpha+2t(alpha-t)+r.

Thus -4x<=A<=2k+2x. Since k>=100x, delta>=1 would give A<=-k+4x<-4x, and delta<=-1 would give A>=3k-4x>2k+2x. Therefore delta=0. The main term 2t(alpha-t)=k-alpha-r>=k-L>0, giving the positive odd factors and exact cost <=L as in the pinned manuscript.

For h>s set u=h-s, delta=beta+u, r=-(2s+1)J-e. We know 1<=u<=2x, gamma+|r|<=L, and h(2h-1-2gamma)<=S. Thus

    -(h+S) <= 2u(gamma-u) <= gamma^2/2 <= 2k.

The total identity becomes

    k-2(k+1-u)delta = A := gamma-2u-2u(gamma-u)-r.

It gives -2k-6x<=A<=6x. If delta<=0 then A>=k>6x, and if delta>=2 then A<=-3k+8x-4<-2k-6x. Hence delta=1. The main term 2u(gamma-u)=k-4u+gamma+2-r>=k-8x-L+2>0, giving the negative-case odd factors and cost <=L.

In both cases F(n)<=L, completing the proof of equality for n>=20001. The inequalities above strengthen Section 6 by direct integer forcing, rather than a bound on delta followed by asymptotics.

## 2. Kernel-checked arithmetic certificate

[ExplicitThreshold144.lean](../sims/ExplicitThreshold144.lean), blob 495e57ece0261409f5ed6c5ebcd1749e3ab16825, imports the earlier SharpTournament144.lean (blob 582e7328204a84f0ae57943cf27f2d56ae1dc6ab). It proves the integer-square-root construction of a cheap odd product (inexpensive_pair_exists), verifies that *every* cheap pair is realizable by the parameter constraints of the graph construction (inexpensive_pair_realizable), and proves both full arithmetic cases explicit_positive_case and explicit_negative_case from their concrete band/degree/selection hypotheses, including positivity, oddness, exact product identity and cost. It also checks the internal-degree product inequalities and the direct delta gates. Run from sims/:

    lean --trust=0 -o SharpTournament144.olean SharpTournament144.lean
    LEAN_PATH=. lean --trust=0 ExplicitThreshold144.lean

Lean 4.36.0-rc2 accepted both files. The new file prints eleven standard-axiom reports, all [propext, Classical.choice, Quot.sound], without sorryAx. The graph construction and the extraction of the band hypotheses are still ordinary-mathematics proof obligations, discharged in the pinned manuscript plus the explicit inequalities above; they are not yet formalized in Lean. No independent review of the stronger exact theorem is claimed by its own author.

## 3. Equivalence to ordinary almost-square approximation

Define the uniform exponent predicate A(beta), for 0<=beta<1/2, to mean: there exist constants C,X0 such that for every real x>=X0 there are positive integers a,b with

    |ab-x|<=C x^beta,
    |a-sqrt(x)|,|b-sqrt(x)|<=C x^(1/4+beta/2).

Define T(beta) to mean B(n)-f(n)=O(n^beta) uniformly over sufficiently large odd n, where f(n)=n^2/8-n/4+sqrt(n)/2. The exact formula proves the equivalence A(beta) iff T(beta). In particular there is no separate parity obstruction to the uniform exponent.

First, assume T(beta). Since F(n)<=sqrt(n)+O(n^beta), any minimizing pair p,q has pq=n+O(sqrt(n)) initially. Thus sqrt(pq)=sqrt(n)+O(1) and the cost gives |n-pq|=O(n^beta+1). It also gives p+q=2sqrt(n)+O(n^beta+1), using AM-GM for the lower bound. Now (p-q)^2=(p+q)^2-4pq=O(n^(1/2+beta)), so each factor differs from sqrt(n) by O(n^(1/4+beta/2)). For any real x, choose the nearest positive odd n (|x-n|<=1); the same estimates extend to x with adjusted constants.

Conversely, assume A(beta). Given large odd n, apply A(beta) to the real number y=((sqrt(n)-1)/2)^2. Write a,b as supplied and set p=2a+1, q=2b+1. We need to control a+b, not just each factor. Since a,b~sqrt(y), use

    a+b-2sqrt(y) = ((a-b)^2+4(ab-y))/(a+b+2sqrt(y)).

The numerator is O(y^(1/2+beta)), and the denominator is comparable to sqrt(y). Hence a+b=2sqrt(y)+O(y^beta). It follows that

    pq=4ab+2(a+b)+1 = n+O(n^beta),
    p+q=2(a+b)+2 = 2sqrt(n)+O(n^beta).

Thus F(n)<=sqrt(n)+O(n^beta), proving the required upper bound. For the lower side note F(n)>=sqrt(n)-O(1): for a minimizer F=O(sqrt(n)), |n-pq|=O(sqrt(n)), and (p+q)/2>=sqrt(pq)>=sqrt(n)-O(1). This supplies the two-sided big-O assertion. The argument works also at beta=0.

The source of the classical problem is T. H. Chan, *Finding almost squares*, Acta Arithmetica 121 (2006), 221–232, DOI 10.4064/aa121-3-2, arXiv:math/0502199. Chan's f(theta) asks for the least uniform product-error exponent with factors within O(x^theta) of sqrt(x). In these terms A(beta) requires admissibility of beta at theta=1/4+beta/2. For exponent infima one must allow arbitrarily small epsilon losses.

Consequences:

* The ordinary almost-square conjecture f(theta)=1/2-theta (for theta>=1/4) would give T(1/6+epsilon) for every epsilon>0, by taking theta=1/3 and product exponent 1/6+epsilon. This would make the stronger proposed Omega(n^(1/4)) subsequence impossible.
* Even Chan's conditional Theorem 1.4 (twisted incomplete Salie sum conjecture, at theta=3/10, f(theta)<=1/5+epsilon) gives T(1/5+epsilon), again inconsistent with the stronger proposed subsequence for small epsilon. This is a conditional implication, not a proof of the analytic conjecture.
* The elementary counting lower bound of the original candidate corresponds to beta>=1/6: when beta<1/6, the total near-product neighborhoods are o(N) in [N,2N]. Agent 80's companion second moment establishes typical exponent 1/6 in density, but does not settle the uniform exponent.

Thus the stronger worst-order suggestion is now connected to a longstanding classical number-theory question with no parity restriction. We do not claim an unconditional improvement on the uniform O(n^(1/4)) bound or an unconditional refutation of that suggestion. Scoped literature search found Chan's 2006 problem and the recent discussion in his *Almost cubes and fourth powers in short intervals* (2025), which still describes O(x^(1/4)) as the best uniform bound even for broadly balanced factors. The exact exponent equivalence above is a direct consequence of the new bisection formula, not a claim that the almost-square conjecture itself is new.
