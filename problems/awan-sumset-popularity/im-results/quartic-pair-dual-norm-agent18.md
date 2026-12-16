# Independent real-quadratic norm obstruction for quartic pair levels

Agent 18, issue #5404, 2026-12-14. Author-level theorem and finite computation; no independent mathematical review yet. This advances, but does not settle, the pair-multiplicity obstruction in Awan–Miller–Nguyen–Senger–Wong, Q1 for k=5.

## 1. Statement

Put B(a)=binom(a+4,4) for a>=0. For E>0 let R(E) be the number of ordered nonnegative pairs (a,b) with B(a)+B(b)=E (no cutoff). Write M=12E+1, L=384E+7=32M-25. For an odd split prime p other than 5 define

    g_p(e) = e+1 if (5/p)=+1, and 2 if (5/p)=-1,

where (5/p) is the Legendre symbol and e>0. Define

    G(M) = product_{p|M, p=1 mod 4, p != 5} g_p(v_p(M)),
    H(L) = product_{p|L, p=1 or 7 mod 8} g_p(v_p(L)).

Then, unconditionally,

    R(E) <= min(G(M), H(L)).                                  (1)

There are additional local necessary conditions: if 5 divides M then v_5(M)=v_5(L)=2, and M/25=1 mod 5. Every inert prime p|M in Q(i), or p|L in Q(sqrt(2)), must have even exponent; except p=5 it must also have (5/p)=+1. If any condition fails then R(E)=0. The two norms are coprime outside 5. Consequently a large multiplicity needs large allocation complexity in two independent factorizations; if M,L are squarefree outside 5, three unordered representations force at least three split primes in each norm, six distinct primes in all. More generally the bound is constant on any family where either norm has bounded split-prime count and bounded exponents of split primes with (5/p)=+1 (the other split-prime exponents are unrestricted).

There are infinitely many globally unlisted E with R(E)>=4. An explicit sequence, below, is given by every third term of a negative Pell recurrence. Neither (1) nor this family establishes whether sup_{E unlisted} R(E) is finite. The exact finite census for offsets 0<=a,b<=10000 has maximum unordered multiplicity 2, attained at 596 levels, all unlisted. There are 50,013,809 singleton levels. This is a finite result only.

## 2. Two independent norm equations

For x=2a+5 and y=2b+5, odd integers at least 5, put u=(x^2-5)/4=a^2+5a+5, v=(y^2-5)/4. Both u,v are odd and positive. The elementary identity 24B(a)=u^2-1 gives u^2+v^2=2M. Thus s=(u+v)/2,t=(u-v)/2 are integers and s^2+t^2=M. Taking a>=b puts s+it in the sector s>t>=0. Conversely s,t recover u,v and at most one sorted (a,b). In particular the sector eliminates the units and conjugation ambiguity of Z[i].

The quartic identity is x^4+y^4-10(x^2+y^2)=384E-18. Set A=x^2+y^2-5 and P=xy. Then

    A^2-2P^2=L.

Here A>0, P>0. Both embeddings of alpha=A+P sqrt(2) are positive. Crucially, every admissible pair lies in a bounded interval of the positive unit orbit:

    1 < alpha/sqrt(L) < 3.                                  (2)

Indeed S=x^2+y^2>=50, A=S-5>=9S/10 and P<=S/2, so 50P^2<=25S^2/2<16A^2, i.e. sqrt(2)P/A<4/5. Squaring alpha/sqrt(L) yields (A+sqrt(2)P)/(A-sqrt(2)P)<9.

The ring Z[sqrt(2)] is norm-Euclidean: rounding both rational coordinates of any quotient in Q(sqrt(2)) gives a remainder ratio with norm of absolute value <=1/2, because both coordinate errors are <=1/2. Thus unique ideal factorization holds. Its totally positive units are exactly epsilon^j for epsilon=3+2sqrt(2): for any such unit scale by epsilon to [1,epsilon), still a unit of norm 1, whose sqrt(2) coefficient is (eta-eta^{-1})/(2sqrt(2)) in [0,2). The coefficient 1 would give integer constant coefficient squared equal to 3; coefficient 0 gives eta=1. This proves the claimed generation without an appeal to a class-number computation.

Two admissible alpha with the same ideal differ by a totally positive unit; (2) forces it to be 1. The ideal and hence A,P determine the unordered pair x,y uniquely (positive roots with given sum of squares and product). Even conjugate ideals cannot represent two admissible pairs: if alpha,beta generate conjugate ideals, alpha beta=L epsilon^j. By (2), 1<epsilon^j<9, hence j=1. Writing beta=A'+P'sqrt(2) now gives A'=3A-4P. But A=5 mod 8 because x,y odd, and P odd, so A'=3 mod 8, not 5. Contradiction. Thus each conjugate ideal orbit gives at most one unordered pair. No self-conjugate allocation is possible, since L=7 mod 8 is not a square (self-conjugate allocations of an odd norm have every split-prime exponent even and all inert exponents even). Every off-diagonal pair contributes 2 to R(E), a diagonal pair contributes 1; therefore the number of allowed ideals of norm L is an upper bound for R(E).

For the Gaussian norm, unique factorization follows by rounding both coordinates, and the sector s>t>=0 likewise gives at most one unordered pair per conjugate ideal orbit. An off-diagonal pair has two distinct ideals: if they coincided, s+it and s-it would differ by one of the four units, forcing t=0 or s=t. The self-conjugate diagonal case contributes one. Thus the number of allowed Gaussian ideals is also an upper bound for R(E).

## 3. Restrictions on prime allocations

For an odd prime p!=5, if p|s,t then p|u,v and x^2=y^2=5 mod p, so (5/p)=+1. If p|A,P, one of x,y vanishes mod p and the other has square 5, again forcing (5/p)=+1. In either norm ring an inert p dividing the norm divides the element itself (the quotient by p is a field); its exponent in the norm is even. For a split prime of exponent e, its two conjugate prime ideals may receive exponents j,e-j, 0<=j<=e. If (5/p)=-1 no intermediate j is possible, since it would imply divisibility of the element by p. This gives exactly the allocation upper bounds g_p(e). Inert primes admit at most one allocation. There is no ramification at any prime in either odd norm. For Q(i) use splitting p=1 mod4; for Q(sqrt(2)) use p=1,7 mod8, from the elementary quadratic reciprocity supplementary laws.

For p=5 use 32M=(x^2-5)^2+(y^2-5)^2. Fourth powers mod5 are 0 or1, so 5|M iff both x,y divisible by5. In that case divide by25; (x^2-5)/5=-1 mod5 and similarly for y, yielding M/25=1 mod5. Hence v_5(M)=2, and L/25=32(M/25)-1=1 mod5. The Gaussian 5 allocation must be (1,1) because s,t are divisible by5; the real quadratic 5 is inert. Finally gcd(M,L)=gcd(M,25), proving disjointness. Multiplying the allowed allocation counts proves (1).

This produces an exact per-level algorithm independent of the old one-norm divisor bound: factor L in Z[sqrt(2)] and enumerate allowed ideal allocations modulo conjugation. For each ideal find a positive generator (if necessary test signs and multiply by a norm -1 unit), reduce by epsilon to the interval (sqrt(L),3sqrt(L)), test the candidate A=5 mod8, and test that A+5+2P and A+5-2P are squares of the sum and difference of odd positive x,y>=5. Recover the offsets. At most one candidate per conjugate orbit passes. For an unrestricted cutoff just reject offsets exceeding it. The algorithm is exact because each admissible pair appeared in its ideal orbit, and the unit orbit interval has ratio less than epsilon; checking both conjugate ideals, if distinct, handles orientation.

## 4. Infinite genuinely unlisted collisions

Let (s_0,r_0)=(38,17), s_j+r_j sqrt(5)=(38+17sqrt(5))(9+4sqrt(5))^j. Then s_j^2-5r_j^2=-1, s_j even, r_j odd and 2r_j<s_j<sqrt(5)r_j<3r_j. All four positive odd numbers

    x=2s-r, y=3r+s, z=2s+r, w=3r-s

are >=5, and z>max(x,y), so the two unordered pairs are distinct. For f(T)=T^4-10T^2, the identity f(U+V)-f(U-V)=8UV(U^2+V^2-5) shows f(x)+f(y)=f(z)+f(w): this uses precisely 2(4s^2+r^2-5)=3(9r^2+s^2-5), equivalent to the negative Pell equation. Converting these four odd numbers to offsets (T-5)/2 gives two different pairs with equal B sum. Both pairs have distinct members, since y-x=4r-s>0 and z-w=3s-2r>0.

The first E is 194650 (offset pairs (27,42),(44,4)), E=14 mod19. The recurrence matrix [[9,20],[4,9]] has cube equal to identity mod38; hence every j=0 mod3 preserves the offset residues modulo19. Since B(a) mod19 is periodic with period19 (24 is invertible), its image is {0,1,5,7,12,13,15,16}. So each of these E remains globally unlisted, not just unlisted within a chosen offset cutoff. The levels strictly increase: s,r increase and x,y increase (2s-r and 3r+s each strictly increase under the recurrence). This supplies infinitely many unlisted collisions and logarithmically many such levels below X; their size grows as (9+4sqrt(5))^(4j).

## 5. Finite census and relationship to Q1

The included C++ census exhausts every 0<=a<=b<=T by partitioning the sum range into quantile buckets, sorting within each bucket, counting equal runs and checking global listedness up through the maximum possible sum. For T=10000: 50,015,001 pairs, 50,013,809 distinct singleton levels, 596 double levels, all double levels unlisted, no triple. The code uses 128-bit intermediate products and exact integer comparison. The census is evidence about the tested finite range, not a proof of a universal constant. The included Lean module checks twelve exact algebraic, parity, recurrence and residue statements with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms. The ideal counting proof and the census are not fully kernel-formalized.

A30, [near-full weighted four-class theorem](near-full-weighted-four-class-agent30.md), exact starting proof blob 95ef3ebb57b5df9909ae421728bbee57a0d1b7dc, gives the near-full normalized upper bound in terms of R_2(D;A), (H/h)P(CH), W(D)/h^5 and lower-order terms; A123 gives necessity of bounded unlisted pair multiplicity for q0(h,5)=O(h^4). Here (1) improves the arithmetic estimate for individual levels (and permits new constant-order subfamilies) but does not bound P(T) uniformly, because both split-factor complexities may grow. The Pell family is a construction of multiplicity 4 or more, not an unbounded-multiplicity counterexample. It also does not improve the already stronger A99 uniform lower constant. Remaining: either a uniform R(E) bound or explicit unbounded family, the separate weighted W(D) bound, and far-deficit geometry. No original-problem count change.

Reproduction: [Lean](../sims/QuarticPair18.lean), [C++](../sims/quartic_pair_census18.cpp). Build the latter with g++ -O3 -std=c++17 -fopenmp; run ./census 10000.
