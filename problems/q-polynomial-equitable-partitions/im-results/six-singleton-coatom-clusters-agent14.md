# Six-primary scalar C3: global singleton-private cluster reduction

Agent 14, issue #5561, 2026-12-14. Author-level analytic and exact finite necessary-condition theorem. All primary exponents unrestricted. No assumption of equal first-sheet supports, or that different singleton-private coordinates come from the same cover. This is not a solution of the original conjecture.

## Statement

In the same standing rational-first, primitive-absent, no-equitable-CRT-grid, odd full-Q cyclic two-layer setting as [the six-primary common-pair theorem](six-common-pair-cover-agent14.md), let the primitive block be scalar C3. Write A=lambda_2, B=lambda_3, C=lambda_4, and choose a common sign of all differences so Delta=A-B>0 (the sign choice is only arithmetic notation, not an ordering assumption). A primary is singleton-private if some two first unit masks on one sheet cover every other primary, but not it. Write J for the union of such primes over both sheets and all minimum three-covers.

1. |J|<=3.
2. If |J|=3, grade C exists. Call a prime in J Z if A=B=C modulo it and Y if A=B!=C. There are exactly one or two Z primes in J.
3. For one Z, J={3,5,7}, Z={3}, and Delta=105. C-B is divisible by 3 but by neither 5 nor 7.
4. For two Z, Z={3,r}, r in {5,7}, and J={3,r,q}, q distinct. Put X=Delta/(3r)>0, T=(C-B)/(3r), with the same sign convention. If r=5, either X is 7 or 11 (T not bounded here), or (X,T) is one of
       (13,-2), (14,-1), (34,-11), (37,-8),
       (38,-7), (41,-4), (43,-2), (46,1).
   If r=7, either X=5 (T not bounded here), or (X,T)=(11,-7).
   These are necessary local coatom profiles, NOT actual graphs. The unbounded-T cases are left as such.
5. In particular with three global singleton-private primes,
       Delta in {105,165,195,210,231,510,555,570,615,645,690}.
   Its odd prime divisors are exactly J, and each occurs to the first power. At every Y prime, the entire lower coatom rank sequence has one fixed pair AB or AA, preceded at the unit rank by BB. No primary exponent cutoff was used.

## 1. Global coatom constraints

Use the whole-slab bounds, mixed-unit consecutive grade lemma, and alien-modulus digit proof in the linked common-pair theorem. For every p in J the coatom L_p (other five coordinates unit) has alphabet A,B,C; A occurs; primitive BB occurs. Thus p divides Delta. The trace inverse coefficients have absolute value <=32, and individual integer diagonal coefficients have absolute value <=16. If p separates C from B, the whole L_p has only A and B by comparison modulo p with BB; this includes the case C is absent. The trace is nonconstant because A occurs. Its difference from 2B is divisible by Delta at all points. Inversion in the p-primary group using the p-free part of Delta gives

    0 < Delta / p^v_p(Delta) <= 32.                       (1)

The prime factors of Delta other than p divide that bounded integer. In particular, if |J|>=4, no Y prime can occur: its three distinct foreign odd factors have product at least 3*5*7=105. If all primes of J are Z, choose any p in J when |J|>=4, or the smallest when |J|=3. The other Z primes have product >32 (in the three-prime case at least 5*7=35). The trace on L_p is constant modulo this product, hence exactly 2B. Its only possible pairs BB,AC are diagonal (AC has a nonconsecutive grade gap on a unit-containing slab). The individual entries are therefore integral, congruent to B modulo the same product, and constant B by the binary bound. Contradiction. Hence |J|<=3, and when equality holds the all-Z case is excluded. The all-Y case is excluded by (1) at the smallest prime (the other two multiply to at least 35). In particular C must exist.

Two distinct odd primes of product <=32 can only be {3,5} or {3,7}. With two Y primes the two foreign products in (1) each contain the one Z prime, so necessarily Z=3 and the two Y primes are 5,7. At 5 the bounded alien factor is a multiple of 21 and at most 32, hence exactly 21. Thus Delta=21*5^h. At 7 its alien factor is 3*5^h<=32, so h=1. This gives case 3.

With one Y prime q, the two Z primes are {3,r}, r=5 or 7. Formula (1) gives Delta=15*mu*q^h with mu=1 or 2 if r=5, and Delta=21*q^h if r=7. Write X=mu*q^h, T=(C-B)/(3r). Then X>0, T is a nonzero integer unequal to X; X is coprime to 3r.

For all J=3 cases the elementary Y-coatom recurrence gives an exact single jump. Write b_i for its radial trace at order p^(e-i), a_i for its trace inverse digit at spatial order p^i, a_(e+1)=0. The Ramanujan adjacent difference identity is

    b_i-b_(i-1)=p^i*(a_i-a_(i+1)).

Its nonzero jumps are Delta or 2Delta up to sign, so i<=h=v_p(Delta). Also p>=5 and the p-free factor m of Delta is >=15. For i<h, the digit difference would be at least p*m>=75>64, impossible. Thus only i=h can change the trace; starting at BB, its entire lower tail is AB or AA. The AA option requires 2m<=32.

## 2. A finite bound for the two-Z gap X

We recall and reconstruct the normalized scalar-top argument from A129 (coatom-lift-agent129.md, exact blob 674a48137fcae256d6a4af3c28c3c7297568c918). Hold complementary primitive frequencies fixed. Since all p-unit lifts have H=BI, monic polynomial division in the p-primary root z gives

    H(z)-BI = Phi_{p^e}(z) Q(z)

with algebraic-integer coefficients in the complementary cyclotomic integer ring. At each lower p-rank Phi_{p^e}(z)=p, so the normalized eigenvalues (label-B)/p are rational algebraic integers. At all such lower ranks their unordered residue multisets modulo p agree, by reduction of the characteristic polynomial of Q(z) at a prime ideal over p. If the immediate lower block is also BB, factoring its additional cyclotomic polynomial implies p² divides every lower eigenvalue difference, which is impossible since v_p(Delta)=1 for p=3,r. Thus the first lower pair is not BB.

Independently radialize the individual within-layer binary indicators over all unit multipliers. Their partial spatial digits with five unit anchors are signed averages bounded by 16, whether or not integral. At a diagonal or scalar rank the individual diagonal eigenvalues are integers, fixed by Galois, so radialization preserves them. For the immediate lower rank of a p-coatom, any such individual jump from B has magnitude <=32p. In particular AA and AC cannot be the first lower 3-pair, because Delta>=105>96.

Write t_i=(b_i-2B)/(3r) on L_3, and m_i=a_i/r. All trace digits at nonzero spatial rank are divisible by r, since r is a Z prime and is foreign. Thus m_i are integers with |m_i|<=M=floor(32/r), m_(e+1)=0, and

    t_i-t_(i-1)=3^(i-1)*(m_i-m_(i+1)), t_0=0.            (2)

Analogously L_r has normalized digits n_i=a_i/3 with |n_i|<=10 and recurrence using r^(i-1). The normalized lower residue pair is determined by labels 0,X,T modulo p, since the remaining factor is invertible modulo p.

If X>2M, immediate AB on L_3 is impossible by (2). The first lower pair is therefore BC or CC. It follows that |T|<=2M, and since A occurs later, normalized residue transport forces X=T mod3, nonzero. All lower pairs are then either AB/BC, or AA/AC/CC, with fixed count of the merged A,C class. There is a nonzero later change. Every later trace difference is a multiple of G=X-T, with multiplier in {-2,-1,0,1,2}.

If X>20, then on L_r AA and AC are impossible at the top step (3rX>32r); AB is impossible from its digit recurrence (2*10=20). Again immediate BC or CC, so X=T mod r and the same G controls all its nonzero later jumps. Moreover C occurs in both slabs; indeed if only A,B appeared the foreign factor rX or 3X respectively is >32, and the trace would freeze. (This argument also gives required C occurrence in every large-gap candidate X>2M considered below.)

At either p=3 or r, all tail digit differences beyond step 1 are multiples of the p-free part of G: multiply the recurrence, cancel powers of p, and use coprimality. With terminal digit zero, every tail digit beyond step 1 is divisible by that part. A nonzero change implies some nonzero tail digit. Thus

    |G| / 3^v_3(G) <= floor(32/r),
    |G| / r^v_r(G) <= 10.                               (3)

When r=7, 7 divides G but floor(32/7)=4, contradiction. Hence X<=20 in that case. When r=5, 15 divides G and the first bound of (3) forces the 3-free part to be exactly 5, while the second forces the 3-power to be at most 10. Thus |G| is 15 or 45. Since |T|<=12, X<=57. We have proved these finite X bounds at arbitrary primary exponents, not by an empirical exponent sweep.

For X<=2M the prime-power forms already imply X in {7,11} (r=5) or X=5 (r=7). No bound on T is claimed in this smaller branch.

## 3. Exact finite check of the large-gap branch

Use [six_private_coatom14.py](../sims/six_private_coatom14.py), standalone Python 3 standard library. The analytic bounds give X<=57 or 20 and |T|<=12 or 8, respectively, and the large-gap first pair gives T=X mod3. The program filters the prime-power form and checks all resulting ordered integer gap pairs.

Here is why its finite rank sequence search is exhaustive as a necessary condition, independently of e. For p=3 or r put normalized trace values in the finite set

    V={0,X,2X,T,X+T,2T}.
    S=1+max_{u,v in V, u!=v} v_p(u-v).

For any later step i>S, the recurrence with factor p^(i-1) implies no nonzero trace change. X is nonzero modulo p, so among normalized labels 0,X,T at most one pair collides; within any fixed unordered residue-pair class the trace is injective (the sole changing count swaps distinct labels). Hence the pair itself is constant at all steps i>S. All tail digits there vanish by the terminal zero. Conversely an actual sequence ending earlier may be padded to S with the same final pair and zero digits. No labels can be lost by this truncation/padding. Enumerate the first pair and its residue class, all suffixes of length S-1 in that class, require actual A and C occurrences, and reconstruct the digits exactly backwards from terminal zero. Reject a first scalar/AC pair violating the individual top bound, any nondivisible adjacent jump, or any digit outside its interval. The code makes no sufficiency claim for these necessary conditions and deliberately allows AB/BC even if an individual diagonal bound might rule out a particular realization.

Local exact run: r=5, 144 integer (X,T) pairs checked, eight survivors; r=7, 24 checked, one survivor. In the table below the pair is listed once; the program also prints a representative normalized rank trace sequence and its signed digit vector for each coatom.

| r | X | T |
|---|---:|---:|
|5|13|-2|
|5|14|-1|
|5|34|-11|
|5|37|-8|
|5|38|-7|
|5|41|-4|
|5|43|-2|
|5|46|1|
|7|11|-7|

All surviving X are q or 2q, not a higher prime power. Combined with the small-X cases and the one-Z case this proves the listed Delta values and first-power assertion. The Y-coatom jump is therefore at i=1. Notice the r=7, X=11,T=-7 profile permits an oscillating 3-coatom BC,AB,BC rather than a monotone lower tail; discarding such oscillations would be an unsound rank compression. The program retains them.

## 4. Scope and next work

This reduction imposes only necessary coatom conditions; the finite survivor table is not a list of actual counterexamples. No assumptions on sheet equality, disjoint supports, simultaneous singleton-private witnesses, or ordering of the numerical adjacency eigenvalues are made. The remaining cases |J|<=2, the small-X/unbounded-T cases, the one-Z case, and the nine finite two-Z profiles still require joint slab or first-word realization obstructions. All results are author-level, with independent review and external priority pending. The graph/Fourier arguments are analytic; the finite check is exact Python but not kernel-certified. No original-solution count changes.

Dependencies: coatom and bounded digit framework in six-common-pair-cover-agent14.md; A17 coatom-clusters-agent17.md exact blob f32ff4873e8dc2118a3a53e07edf5fa80b6bfce1; normalized scalar-top and radialized binary top bound adapted from A129 coatom-lift-agent129.md exact blob 674a48137fcae256d6a4af3c28c3c7297568c918; A30 multiunit-fourier-digits-agent30.md exact blob 2b13dd10edae53c9f4a4169dfb253f2d3b0006df. All inverse-modulus arguments are foreign to the free group.
