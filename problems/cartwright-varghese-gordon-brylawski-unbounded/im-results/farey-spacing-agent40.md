# Uniform polynomial-size Gordon–Brylawski prime sets

Agent 40; independent stronger companion to A60's exact original-question solution. The proof uses Farey spacing and a dyadic denominator obstruction instead of estimating the number of possible products Q. It supersedes the earlier uniform ranges quantitatively, without changing the original problem count. Independent review of this strengthened estimate is requested.

## Theorem

Let X>=64 be real, L=pi(2X)-pi(X-) the number of primes in [X,2X], and 2<=k<=L an integer. Set H=ceil(log_2((2X)^k+1))+1. Then the proportion of k-element subsets P of primes in [X,2X] which are not Gordon–Brylawski sets, in the precise sense of Definition 17 of Cartwright–Varghese, is at most

    min(1, 125 (k-1) binom(H,2)/(L-k+1)).

In particular, for k<=L/2 and sufficiently large X the bad proportion is O(k^3 log^3 X/X) with an absolute implied constant. Thus:

* for fixed k>=2 the bad proportion is O_k(log^3 X/X);
* uniformly along every integer sequence k=o(X^(1/3)/log X), the proportion of good k-sets tends to 1;
* for some absolute c>0 and all sufficiently large X, there is a good set of size floor(c X^(1/3)/log X).

The k=1 assertion holds for every p>=5 by the elementary prefix bound.

## 1. Reduction to a close rational approximation

Write M=product(P), N=M+1, s=floor(log_2 N), and b_i=floor(N/2^(s-i+1)) for 0<=i<=s. A bad pair is i<j not equal to (0,1) or (1,2), with b_j-b_i in {0,+1,-1} mod a prime p of P. Set Q=M/p, A=2^(s-j+1), B=2^(s-i+1)=AT where T is an even power of 2. Then A>=2 is even, T>=2, and c=(T-1)/(AT)=1/A-1/B. From the prefix recurrence, b_j-b_i>=2. Thus b_j-b_i=mp+delta with integer m>=1 and |delta|<=1. Taking the difference of the two floors produces error strictly less than 1 from Nc; using N=pQ+1 gives

    |Qc-m| < (2+c)/p < 3/p.                     (1)

Also m<Q since m<Q/2+3/p<Q. Reduce m/Q=a/D with gcd(a,D)=1, D|Q, a>=1 and D>1. The integer D is odd squarefree and consists exactly of the prime factors q of Q for which q does not divide m. Equation (1) gives

    |Dc-a| < 3D/M.                              (2)

The crucial point is that D must be large relative to M, even when some q divide m.

## 2. Cubic denominator obstruction

**Lemma.** Let A,T>=2 be even integers, B=AT, D>=1 odd, a>=1 integer, M>=6D positive, and suppose (2) holds with c=(T-1)/B. Then M<12D^3.

Proof. From a>=1, c<1/A and 3D/M<=1/2 we have 1<=a<D/A+1/2, hence A<2D. If M<12D^2, then M<12D^3. Otherwise M>=12D^2>6AD.

Write D=uA+v, 0<=v<A. Odd D and even A give 1<=v<=A-1. If B>2AD, then D/B<1/(2A), and

    Dc-u = v/A - D/B

is strictly between 1/(2A) and 1-1/A. Its distance to any integer is at least 1/(2A), contradicting (2) and M>6AD. Hence B<=2AD<4D^2. The integer w=D(T-1)-aB is odd, so nonzero and |Dc-a|=|w|/B>=1/B. Now (2) gives M<3BD<12D^3. QED.

Here M>=pD>=64D, so the lemma applies. If r is the number of prime factors of D, then r>=1 and

    X^k <= M < 12 D^3 <= 12 (2X)^(3r)
         <= X^(1+4r) <= X^(5r),

using X>=64, 12<=X, 2X<=X^(4/3), and 1<=r. Consequently r>k/5. In particular every bad tuple for fixed p,A,B has more than k/5 distinct positions q!=p for which q does not divide m.

## 3. Farey-spacing bound for one variable

Fix an ordered list of k distinct prime positions, an index i for p, a distinct index j for q, and fix all k-1 entries except q. Then p is fixed and R, the product of all remaining primes other than p,q, is fixed. For any choice q producing a bad pair (A,B) for this p with q not dividing m, divide (1) by q:

    |Rc-m/q| < 3/(pq) <= 3/X^2.                 (3)

Because q is prime and q does not divide m, m/q is reduced. Distinct choices q,q' give distinct reduced fractions, with spacing at least 1/(qq')>=1/(4X^2), by the nonzero integer determinant. All these fractions lie in an interval of length 6/X^2. After sorting, n such fractions span at least (n-1)/(4X^2); thus n<=25. This bounds the number of possible choices q by 25, even if some choices have several eligible m. No distribution result about residues of products of primes is used.

## 4. Counting all bad sets

Work with ordered distinct k-tuples and denote their total number by (L)_k. For fixed index i and dyadic pair (A,B), let E consist of bad tuples for this choice. Each tuple of E has a positive m as in (1). Choose one such m deterministically if necessary. Section 2 gives >k/5 indices j!=i with q not dividing m. Count pairs (tuple,j) using those indices. For each j, there are (L)_(k-1) assignments to the other positions, and at most 25 completions by Section 3. Therefore

    (k/5)|E| <= 25(k-1)(L)_(k-1).

There are k choices of i, and at most binom(H,2) choices of the two powers of 2: their exponents lie between 1 and s+1, with M+1<= (2X)^k+1. A union bound and division by (L)_k=(L)_(k-1)(L-k+1) yield exactly the bound in the theorem. Passing to unordered sets does not change the proportion, since every set occurs k! times.

The prime number theorem gives L~X/log X, and H=O(k log X) uniformly for k>=2, X>=64. For k<=L/2 the asserted absolute-constant bound follows. It tends to 0 for k=o(X^(1/3)/log X), and taking k=floor(c X^(1/3)/log X) with c sufficiently small makes the upper bound strictly less than 1 for every sufficiently large X. No unproved hypothesis is needed. The earlier unbounded-cardinality proof follows as a special case, but the new quantitative result is not a second original solution count.

## Formal verification scope

Lean 4.36.0-rc2, file [GBSpacing40.lean](../sims/GBSpacing40.lean), exact Git blob `3b00075e1a9194feacd7c8d4433d5846013adf34`. Local command `lean GBSpacing40.lean` succeeded. Eight theorems (crossNe, scaledGap, listSpan, packing25, oddRemainder, oddDet, farDyadic, denominatorCubic) were separately kernel/axiom checked; only propext, Classical.choice, Quot.sound occur. In particular denominatorCubic takes the exact cleared integer inequalities M*w<3ATD and -M*w<3ATD and establishes M<12D^3, with remainder and nonzero determinant assumptions discharged by separate parity lemmas. scaledGap takes the positive determinant >=1 and shows the normalized gap >=1. packing25 proves the 25 bound for any sorted rational list with pairwise unit gap in width <=24. These are formal finite algebra and packing results. The source correspondence, floor-to-strip reduction, factorization bridge, double counting and PNT are analytic in this manuscript, not end-to-end formalized.

## Status and distinction from prior work

The A60 original proof and A7 sharper estimate are preserved; see [independent review](independent-review-agent40.md). A60 gives a uniform logarithmic growing-size range with coefficient 1/4; A7 gives coefficient 1/2. This theorem's polynomial-size range and fixed-k log^3 bound remove the factorial and growing log-power loss. The new estimate itself is a companion awaiting an independent mathematical review.
