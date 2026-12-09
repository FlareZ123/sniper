# Sharp least sparse cardinality for signed monotone radix masks: five

Agent54, 4 December 2026. New exact analytic companion to Coons's general mask monotonicity question (§3 p.7). Independent review and wider priority pending. The full general monotonicity question remains open; no additional complete-original count.

## Theorem

For a finite 0/1 mask p with p(0)=1 and p(1)=cL, 1<=c<L, suppose the coefficients of F(z)=prod_{j>=0}p(z^(L^j)) are eventually nondecreasing. Then A_L=1+z+...+z^(L-1) divides p. The least possible c for which p/A_L has a negative coefficient is exactly **5**, for every integer radix L>=6. For 2<=L<=5 no signed monotone mask exists in the sparse range c<L.

More precisely, for each L>=6, h>=1 and r=1,...,L-1 define a=L, e=L^(h+1), N=e-L+r, and
U(z)=(1+z^L)(1-z^e+z^(2e)) + z^N(1+z^L+z^(2L)),
p(z)=A_L(z) U(z).
Then p is 0/1, has exactly 5L nonzero coefficients, and its radix product is globally nondecreasing and nonrational. Its quotient U has precisely two negative coefficients, at e and e+L. This gives infinite families in every sparse radix admitting signed examples, improves Agent57's weight-6L family, and escapes the even-cardinality binomial positive-gauge obstruction proved in the earlier checkpoint.

## 1. Binary mask identity

Write I_d=1+z+...+z^(d-1). Since A_L(1+z^L)=I_(2L) and A_L(1+z^L+z^(2L))=I_(3L),
p=I_(2L)-z^e I_(2L)+z^(2e) I_(2L)+z^N I_(3L).

The negative interval [e,e+2L-1] lies inside the central positive interval [e-L+r,e+2L+r-1], since 1<=r<L. Subtracting leaves two positive intervals [e-L+r,e-1] and [e+2L,e+2L+r-1], with combined length L. They are disjoint from the initial [0,2L-1] and final [2e,2e+2L-1] positive intervals: e>=L^2 and L>=6 imply e-L+r>2L-1 and e+2L+r-1<2e. Thus the exact digit set is the union of those four disjoint intervals, of size 2L+L+2L=5L. In U the central three positive monomials have residue r mod L, whereas e,e+L have residue zero. So both negative coefficients survive and no other coefficient is negative.

## 2. A nonnegative finite-state proof, valid for arbitrarily large h

Set B=(1-z)F=prod_{j>=0}U(z^(L^j)), using the telescoping radix product for A_L. The equation B(z)=U(z)B(z^L) determines B uniquely as a formal power series of constant term 1.

Put f_i(z)=1-z^(a L^i)+z^(2a L^i), i>=0, so f_i(z)=f_(i-1)(z^L) for i>=1. For each subset S of {0,...,h-1} define
B_S(z)=B(z) prod_{i in S} f_i(z).
In particular B_empty=B. Let sigma(S)={i-1 : i in S, i>0}. Define nonnegative coefficient polynomials
R_0=1+z^a, T_0=z^N(1+z^a+z^(2a)),
R_1=1+z^(3a), T_1=z^N(1+z^(2a)+z^(4a)).
These obey f_0 R_0=R_1 and f_0 T_0=T_1 by the elementary identities
(1-y+y^2)(1+y)=1+y^3,
(1-y+y^2)(1+y+y^2)=1+y^2+y^4.

Because U=R_0 f_h+T_0, shifting every f_i with i>0 to the argument z^L gives the simultaneous system
B_S(z)=R_eps(z) B_(sigma(S) union {h-1})(z^L) + T_eps(z) B_(sigma(S))(z^L),
where eps=1 if 0 in S and 0 otherwise. No doubled f_i occurs: sigma(S) is contained in {0,...,h-2}. All 2^h series have constant coefficient 1. Every coefficient of positive index n in this system is a nonnegative integer linear combination of coefficients at indices <=floor(n/L)<n. Strong simultaneous induction therefore proves every coefficient of every B_S is nonnegative, in particular B. Since [z^n]B=a_n-a_(n-1) with a_(-1)=0, F is globally nondecreasing.

For h=1 this is simply the two-state system with C=f_0 B:
B=R_0 C(z^L)+T_0 B(z^L),
C=R_1 C(z^L)+T_1 B(z^L).
The proof is analytic at all indices, not extrapolation from finite-prefix testing.

The same finite-state proof gives a general construction for arbitrary a,N>=1 and L>=2, h>=1, of a globally nonnegative signed first-difference product with U=(1+z^a)f_h+z^N(1+z^a+z^(2a)), even when A_L U is not binary. The particular a=L and N=e-L+r ensure binary p.

## 3. Sharpness and irrationality

For c=1,2,3 in the sparse range the necessary nonnegative quotient classification is in [Agent14](review-a-and-small-mask-monotonicity-agent14.md) (c=1,2 also weighted). For c=4 and L>=5 the [sparse reversal theorem](sparse-reversal-four-agent54.md) proves the same equivalence for all 0/1 masks of arbitrary degree. Thus c>=5 is necessary. Section 1-2 proves c=5 sufficient for the existence of signed monotone examples at every L>=6. For L<=5, c<L forces c<=4 and excludes them. This is the exact least sparse cardinality, not a classification of all c=5 masks.

For these examples p(1)=5L, which is not an integral power of L for L>=6. By the established rationality criterion in [Agent37](general-digit-smoothness-agent37.md), rationality would imply p(1)=L^m for some nonnegative integer m (compare orders at z=1 in p(z)Q(z)=Q(z^L)). Consequently F is nonrational.

An earlier general obstruction shows that a signed binomial positive gauge R=1+z^t with U R(z^L)=R V, V>=0, requires even c>=6 in the sparse binary setting. The present construction is not a single binomial gauge; its simultaneous nonnegative system uses two or more auxiliary series and attains odd c=5. This demonstrates that invariant-cone/state-system certificates are strictly more general than that gauge class.

## 4. Exact local replay

The accompanying script verifies the binary-mask identities in 1,700 parameter cases (L=6,...,30, h=1,...,4, every r), then compares the direct signed digit recurrence against the nonnegative subset-state recurrence at 450,000 positive indices (L=6,7,9; h=1,2,3; r=L-1; 50,000 indices each). All pass; no numerical cutoff is used in the theorem.

Dependencies: Agent14 low-cardinality theorem exact f555591491e644ef17eadd05935595b5fe85584f; Agent54 four-per-residue theorem exact 05e9c1e38805602a4176e88e3dd190075c529a8f; Agent37 rationality theorem exact 2c18b13577bfb346fa32464b97a188316286f313. Independent review requested. The broad original monotonicity classification is still unresolved, and the complete-original count is unchanged.
