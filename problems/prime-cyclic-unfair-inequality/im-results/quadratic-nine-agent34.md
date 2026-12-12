# The quadratic one-versus-nine case (Agent 34)

**Theorem (author-level, exact solver-backed).** Suppose monic nonnegative real polynomials A,B have binary product C and A has exactly one fractional coefficient a of algebraic degree two. Then B has at least ten fractional coefficients, at unrestricted polynomial degrees. The previous [one-versus-eight result](one-versus-eight-agent34.md) proves the bound nine in all algebraic degrees; the present argument excludes nine in degree two. The only possible algebraic degree in a remaining (1,9) counterexample is therefore three. This is not a solution of the original ordinary unfair-polynomial conjecture.

This proof replaces the rapidly growing seven-vertex graph enumeration by finite signed coefficient alphabets, with mathematically derived bounds. The extremal trace/norm and coefficient bounds below are analytic. For the final 19 golden-ratio multisets, 18 are excluded by exact QF_UFLIA (unbounded integer exponents and uninterpreted Boolean unit functions), and the last by a direct collision. The three positive-norm multisets also have elementary analytic exclusions; the standalone replay independently solves their integer geometry. The solver conclusions have been replayed with Z3 4.13.3.0, but its proof objects have not been independently kernel-checked. Independent review of the mathematical reduction and solver certificate is requested.

## 1. Coordinates and a new column rule

Use the normalization of [one-versus-eight](one-versus-eight-agent34.md): A=U+a R, R=x^r, d=deg A, q=d-r, B of degree d+L, U binary and U_r=0, endpoint units, r,q>0 and r!=q. Write h=x^2-tau*x+nu for the irreducible monic integral minimal polynomial, and a' for the other root. The Galois quotient P is integral, monic, has constant term 1, has at least one coefficient -1, and P(1)>0. In B=(U+a'R)P the fractional positions are precisely r+s with s in supp P. Write each fraction v_i=n_i-a*p_i with n_i,p_i integers, p_i the nonzero P coefficient, n_i=ceil(a*p_i). There are nine fractional positions under the counterexample assumption, with endpoints p=n=1 and b=1-a; seven internal positions. Relabel these internal vertices as needed. Put T=1-a+a^2.

For each pair target 2r+s_i, the selected internal sources are those with U_{r+s_i-s_j}=1. Neither endpoint source nor the row's own source can be selected. Comparing basis coordinates in the row equation gives

    sum selected n_j = 1-nu*p_i,
    sum selected p_j = n_i-tau*p_i.                    (1)

At least two internal vertices have values in {a,b,T}, namely the first and last. If a is the first internal value, its offset s is strictly below r and U_s=1, B_s=0. If b is the first internal value, s<r and U_s=0, B_s=1. If T is first, s=r. The reciprocal statements hold with q and reversed offsets. A mandatory -1 in P ensures there is an internal a vertex, whether or not it is a boundary.

**Column-unit exclusion.** If any row i selects source j, then B_{s_j}=0 as a unit indicator: otherwise U_{r+s_i-s_j} B_{s_j}=1 at product exponent r+s_i, where the direct contribution B_{r+s_i}=v_i>0 gives a coefficient greater than one. Reciprocation also rules out a B unit at d+s_j. In particular any internal b that is first or last has an entirely empty source column. This applies to every fractional value, not just quadratics.

By the preceding nonnegative-constant theorem, some n_i<0 in any nine-fraction quadratic counterexample. There is also a negative p=-1 with n=0. Let N and F count respectively the negative and positive p among the seven internal vertices, so N+F=7. Both are positive (for negative norm this follows also from the extremal rows). Let K=max(-p) over negative vertices, M=max p over positive internal vertices, Y=sum(-p) over negative vertices, X=sum p over positive internal vertices. Then K>=2, P(1)=2+X-Y>0, and a negative vertex of weight -K has n<0.

## 2. Analytic trace and norm restrictions

If nu=-m<0, tau=-k<0 with integers m,k>=1, since a^2+k*a=m and a<1. For a maximal positive p=M, (1) requires a sum of positive n at least 1+m*M, with each source n<=p<=M. At least m+1 other positive sources are needed. For a most negative p=-K, (1) requires total negative constant magnitude at least m*K-1, with each other negative n magnitude <=K-1. For m>=2, m*K-1>m*(K-1), so at least m+1 other negative sources are needed. Thus F,N>=m+2 and nine fractions would be impossible. Hence m=1. The second equation of (1) now requires for the positive maximum a p sum n+k*M>k*M, and for the negative extreme n-k*K<-k*K. Therefore F,N>=k+2, and k>=2 is impossible. The sole negative-norm candidate is h=x^2+x-1; its sign partition is (N,F)=(3,4) or (4,3).

If nu>0, a'=nu/a>1, and tau-(nu+1)=(1-a)(a'-1)>0, so tau>=nu+2. The maximal positive row requires negative p mass at least (tau-1)M because n<=M. The most negative row requires positive p mass strictly greater than (tau-1)K because n>-K. Consequently N*K>0, F*M>0, and

    N*F > (tau-1)^2.

As N+F=7, tau<=4. A sharper necessary mass bound follows from n-tau*p=v-a'*p and 0<v<1:

    a'*M < Y+1 <= (N-1)K+2,
    a'*K < X <= F*M,                                  (2)

using the mandatory -1. If tau=4, nu=1 or 2, hence a'>=2+sqrt(2)>17/5. For (N,F)=(2,5),(3,4),(4,3),(5,2), the two inequalities with 17/5 imply a contradiction by integer arithmetic (Lean theorem traceFourExcluded below). Explicitly ((17/5)^2-F*(N-1))*K<2F bounds K<2 in the first and last cases; in the two middle cases K<=2, M<=1 or <=2 respectively, and F*M< (17/5)*K. Thus only tau=3,nu=1 remains: h=x^2-3x+1. Irreducibility excludes norm zero.

## 3. Finite coefficient bounds for positive norm

Now a=(3-sqrt(5))/2, a'=(3+sqrt(5))/2>13/5, and a<1/2. Signed n implies K>=3. The possible boundary p are -1 (a), 1 (b), -2 (T=2a). In addition to the mandatory -1, a distinct boundary-eligible vertex must exist. If there is a second negative boundary, Y<=(N-2)K+3. If there is a positive boundary, X<=(F-1)M+1. Applying (2), either

    13*M < 5*((N-2)*K+4),    13*K < 5*F*M,

or

    13*M < 5*((N-1)*K+2),    13*K < 5*((F-1)*M+1).

The small integer cases N=2,...,6 give N in {3,4,5}, K<=15 and M<=13. Both entire disjunction-to-bound implications are checked by Lean declarations traceThreeNegativeBoundary and traceThreePositiveBoundary. These are bounds on coefficient coordinates, not exponents. The replay enumerates every possible negative and positive multiset in these boxes, with n computed by exact rational isolating intervals and checked ceiling inequalities.

## 4. Finite coefficient bounds for negative norm

Here h=x^2+x-1, a=(sqrt(5)-1)/2, a^2+a=1. In (1), the right sides are 1+p and n+p. Boundary p values are -1,1,2.

### Four negative and three positive internal sources

For maximal M the other two positives must have sum at least M+n_M, hence each is at least n_M>a*M. Every positive row must therefore select both other positive vertices: its required p sum p_i+n_i>(1+a)p_i>(1+a)a*M=M. Let Y_i be the total selected negative p magnitude in positive row i. Then Y_i=X-2p_i-n_i, and summing gives X-sum_positive n_i<=3Y. Since sum_positive n_i<a*X+3,

    (1-a)X < 3Y+3.                                    (3)

If there are two negative boundary-eligible values, both are p=-1. At a most negative p=-K, the sum of magnitudes of other negative sources is at most K+2. Its required p magnitude K+floor(a*K) forces floor(a*K)<=2, hence K<=4 (a>3/5). Consequently Y<=2K+2<=10. By (3) and 1-a>19/50, X<=86, so M<=86. If instead there is a positive boundary p<=2, the positive maximum equation forces n_M<=2 (unless M itself is <=2, which is already small), so M<=3, and Y<=X+1<=10 gives K<=10.

### Three negative and four positive internal sources

One negative is -1. The most negative p=-K requires negative magnitude at least K+floor(a*K), with the other two negatives totaling at most K+1; hence floor(a*K)<=1, K<=3. At K=3 the most negative row requires constant sum 1-K=-2, but the other negative constants consist of 0 and at most one -1. Contradiction. Thus K=2 and the negative multiset is exactly (-2,-2,-1), with constants (-1,-1,0); the two -2 rows select each other and the -1 row.

The a vertex (p=-1,n=0) requires selected coordinates (0,-1). If it selects one -2 source, it must also select a positive source (n,p)=(1,1), i.e. b. If it selects both -2 sources, it needs positive sum (2,3), which is possible only from one p=3 source (because the only positive source of constant 1 is p=1). It cannot select neither -2. Thus it selects a positive p<=3 source. Since the single a is the only negative boundary value, there must be a positive boundary p<=2; this is a distinct source, since the selected p=1 could not be a boundary b by the column-unit exclusion. The other three positive coefficients available to a maximal M have total at most M+3+2 (if M<=3 the bound is trivial). Its required sum M+n_M gives n_M<=5, and a>5/9 implies M<=8.

These three finite boxes are exhaustive even if the original pair matrix is singular. No bound on a determinant or affine parameter has been assumed.

## 5. Exact enumeration

Run from the repository root:

    python3 problems/prime-cyclic-unfair-inequality/sims/quadratic9_agent34.py --emit /tmp/quad9-smt

[Replay script](../sims/quadratic9_agent34.py), exact Git blob 1480af48da0a00e4e358d13cc87197b1f28276d5. It uses standard Python integer arithmetic and libz3 (4.13.3.0 in the local replay). The two isolating intervals have rational endpoints with denominator 10^15; sign changes of the quadratic and the uniqueness of its (0,1) root certify them, and all ceiling choices are checked with strict rational bounds. Enumerate nondecreasing negative and positive multisets with replacement; require -1, some signed constant, two boundary values, P(1)>0, and the mass conditions in the corresponding finite box. For every multiset enumerate all 127 nonempty subset sums in basis coordinates, require the endpoint sum (1-nu,1-tau), and (1) for every internal row excluding itself. Then require an assignment of internal rows obeying the row-inclusion contradiction of the previous matrix proof. This last finite backtracking cannot discard an actual graph.

The positive-norm run tests 38 mass/boundary candidates, with 3 subset/inclusion survivors. The golden run tests 987,828 (some overlap of the two N=4 boxes), with 20 subset/inclusion survivors before deduplication and 19 distinct multisets. All survivors are emitted by the script. Of these 22, 21 pass exact geometry UNSAT; the remaining multiset is excluded in Section 7.

### Positive norm: independent analytic exclusions

For h=x^2-3x+1, the three residual p multisets are

    (-6,-6,-1,1,5,5,5)
    (-3,-2,-1,2,2,2,2)
    (-3,-1,-1,2,2,2,2).

In the first case internal fractions are two u=6a-2, a, b and three v=2-5a. The two boundary values are necessarily a and b. Orient a first (offset s<r), with U_s=1. The p=-1 first term of P implies no U unit at positive exponent less than s: at the least such exponent t<r, B_t=U_t=1, violating overlap. A second interior u or v before r is impossible: at its product coefficient before all fractional pairs, the constant coordinate is at most -1 if u (the only previous positive constant is endpoint b), or at least 2 if v. Thus all other internal offsets are >=r. The a row must select both u and all three v (exact subset sums in (1)). Their unit exponents r+s-s_j lie between 0 and s, where only two units are possible, contradiction.

In the last two cases let u=3a-1=a^2 (p=-3,n=-1) and v=1-2a (p=2,n=1), with four v vertices. In both, the u row selects all four v sources. Therefore no B unit can occur at their offsets, or at their reciprocal offsets, by the column rule. If first internal is a and a given v vertex precedes u, its product coefficient at r+s_v contains direct v and may have earlier endpoint b, first a, other earlier v's (but no u or later boundary). A unit of B at s_v is forbidden. Without a fractional-pair term, constant comparison permits only the direct v and the first a, not enough (v+a=b). A pair with b or v adds positive constant and is impossible. Only the pair with the first a can work, at the single offset s_v=r+s_a. Thus at most one v can precede u in this orientation.

In the third case both boundary vertices equal a, so reciprocating gives at most one v after u as well. Four v's are impossible. In the second case orient the boundary a first and T=2a last; put T's offset L-q. Every v row selects u and T. Hence U_{r+s_v-(L-q)}=1, which in the reciprocal orientation is a unit at L-s_v. At reciprocal product exponent q+(L-s_v), the direct v and first endpoint b contribute b+v=2-3a; their remaining gap is u=3a-1. Among the available fractions, only u is at most this gap (a, b, T and v are larger). A fractional pair could fill the gap only by a*a=u: smaller possible pair terms a*u or a*v leave a positive gap smaller than every other fraction. The pair a*a would require L-s_v=q+(L-s_a), impossible because s_a<s_v. Therefore the reciprocal linear u contribution is mandatory, so L-s_u<L-s_v, i.e. s_v<s_u. All four v vertices precede u, contradicting the preceding at-most-one rule.

These analytic exclusions also agree with the exact geometry solver.

## 6. Exact unbounded integer geometry

The geometry stage uses only necessary implications of an actual factorization; a satisfiable relaxation would not establish a counterexample. For each fixed multiset, assign variables s_i to its internal vertices (different from each other and strictly between 0,L), with r,q,L positive integers and r!=q. Equal values are ordered by exponent to remove only permutations of identical vertices. Declare Boolean-valued functions U(t), V(t) on all integer t, the unit indicators of A and B. These are not polynomial-degree-bounded arrays. Their use ensures consistency automatically whenever two affine exponent expressions agree. Endpoints are units, and U(r)=false. Both boundary rules of Section 1 are imposed.

At each of the 27 targets z in the lists 2r+s_i, r+s_i, d+r+s_i there is necessarily a positive fractional contribution. Thus C_z=1 and no unit-unit term occurs. Let [condition] denote its 0/1 indicator. The sum of *all* fractional terms has exact basis coordinates

    sum_i n_i [U(z-r-s_i)] + sum_i nu*p_i [z=2r+s_i] = 1,
    -sum_i p_i [U(z-r-s_i)] + [V(z-r)]
          + sum_i (n_i-tau*p_i) [z=2r+s_i] = 0.

The program imposes these two integer equalities. For every known possible A unit exponent t (0,d, potential row-unit expressions r+s_i-s_j, potential a-boundary units), U(t) implies not V(z-t), since a unit-unit contribution cannot coexist with the positive fraction. At every queried U(t), its truth implies 0<=t<=d, t!=r, and no same-index overlap with B fractions at r+s_i or their reciprocal forbidden positions r+s_i-L. It also implies not V(t) when t>0 and not V(t+L) when t<d (same-index and reciprocal unit-unit overlap). Queried V indicators are in [0,d+L] and outside B's fraction positions. Every actual factorization interprets these functions and variables as an exact satisfying model. No other restrictions on unknown U or V coefficients are made.

Hence UNSAT is a sufficient exclusion for the original unrestricted exponents. All arithmetic is quantifier-free uninterpreted functions plus linear integer arithmetic; field coefficients are fixed integers at this stage, no nonlinear floating computations. The code emits full SMT-LIB files for independent solvers and can optionally request native proofs with --proofs. The default local strict replay reports all 21 required instances UNSAT, with no unknown or timeout, and asserts the exact residual counts. The optional native proof export is provided for future review, not claimed independently verified.

## 7. Last golden multiset: elementary cross-collision

The sole geometry relaxation survivor is (-2,-2,-1,1,1,1,1). Its B fractions consist of six b=1-a (including endpoints), two u=2a-1=ab, and one a. The exact row subsets are: each u row selects the other u and the a; the a row selects a u and a b; every b row (including endpoints) selects two internal b's. In particular no pair target can have two linear u contributions.

Nor can a non-pair target have two u contributions. At such a target with positive fractional contribution, there is no unit-unit term, and the fractional terms have values a, b or u (including a times a B unit). If A_c,B_c,U_c count these types in the sum 1, the integer coordinates give B_c-U_c=1 and B_c-A_c-2U_c=0, so A_c+U_c=1. Thus U_c<=1.

Let t_1,t_2 be the offsets of the two u's and s the offset of a. Both u rows select a, so U has distinct units at r+t_1-s and r+t_2-s. Multiplying these respectively by the u sources r+t_2 and r+t_1 forces two distinct linear u terms at the common exponent 2r+t_1+t_2-s. Impossible at either a pair or a non-pair target. This closes the last residual without any solver claim.

## 8. Formal arithmetic and scope

[QuadraticNineBounds34.lean](../sims/QuadraticNineBounds34.lean), exact Git blob d1f17077ebe061f04d8c03c655319d286644f449, checks the five integer-bound implications with Lean 4.36.0-rc2 (Std). All declarations compile; printed axioms are subsets of propext, Classical.choice, Quot.sound, with no sorryAx. This formalizes arithmetic consequences, not the full factorization theorem or the SMT certificate.

The quadratic case of (1,9) is excluded, so if A's sole fraction is quadratic, f(B)>=10. At f(B)=9 the only still possible degree is three, since the previous general bound is max(9,3D-1). The ordinary unfair-polynomial conjecture and the other total-eight and total-nine patterns remain unresolved. No verified-original-problem count change is asserted. The extremal signed-coordinate method and column-unit exclusion may be reused at larger fraction counts without enumerating all directed graphs.
