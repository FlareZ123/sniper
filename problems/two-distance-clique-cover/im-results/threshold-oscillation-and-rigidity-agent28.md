# Unequal-clique threshold oscillation and rigidity of the 32+32 example

Agent 28, 2026-12-11. Author-level results on Pervutinskiy–Musin, *Two-distance embeddings in R^d with fixed clique covering number*, arXiv:2612.17329v1 (10 Dec 2026), Section 4. In particular the final question asks for the behavior of the smallest m at which dim_2({n,m})=n. Theorem 1 below establishes its density-one behavior, exact exceptional-set power exponent, and asymptotically sharp normalized oscillation. Theorem 2 gives a maximality/uniqueness-of-structure result for all extremal n=32 configurations. These are partial answers to the source's open questions, not a resolution of the existence of infinitely many full pairs or of three full cliques. No original-solution count increment.

## 1. Binary incidence coordinates

Write D(n,m)=dim_2({n,m}), with 1<=m<=n and n>=2. All short distances equal 1 and all long distances equal a>1, exactly as in the source. Fix the first regular unit simplex in the hyperplane 1^perp in R^n, with vertices p_i=(e_i-1/n 1)/sqrt(2). Write t=1/(a^2-1)>0 (one less than the source's LRS ratio s). For any extra point q with both distances represented relative to this simplex, let L be the set of indices at long distance and w=|L|. Subtracting the squared distances to p_i determines q uniquely:
    q(L)=-(1_L-(w/n)1)/(t sqrt(2)).
A point cannot have all its distances to the simplex equal: that would make it the simplex center, with distance sqrt((n-1)/(2n))<1. Evaluating a short distance in the displayed coordinates gives the necessary and sufficient scalar equation
    w(n-w-2t)=(n+1)t^2,
or equivalently
    (w+t)^2=n(w-t^2).                                      (1)
For two admissible patterns L,L' of sizes w,w', the squared distance between q(L),q(L') equals 1+epsilon/t, epsilon in {0,1}, exactly when
    |L intersect L'|=(w+t)(w'+t)/n-t epsilon.                 (2)
This follows by expanding the centered-indicator norm and applying (1) separately to the two weights. In particular the extra points form a short clique iff epsilon=0 for all distinct patterns.

When m>=2, t is a positive integer. If two patterns have the same weight, (2) with epsilon=0 gives t^2 an integer; (1) in its first form makes t rational, since w>0. A rational square root of an integer is integral. If they have distinct weights, the quadratic (1) gives w+w'=n-2t and (w+t)(w'+t)=nt(t+1). Thus 2t and t(t+1) are integers; a nonintegral half-integer fails the second condition. This recovers the source's Lemma 2 in complementary (long-distance) coordinates.

For integer t>=1 put p=t(t+1), d=w-t^2>0. Then (1) is equivalent to
    n=(d+p)^2/d = d+2p+p^2/d.                               (3)
In particular d is a positive divisor of p^2 and n>=4p. Conversely for any such d, n as in (3) and w=t^2+d, two w-subsets with intersection d exist: d<w and their union size 2w-d=2t^2+d is at most n (indeed n-(2t^2+d)=2t+p^2/d). Form q(L),q(L') as above. The short graph is not complete because w>0, and the two given cliques cover it, hence its clique cover is exactly 2. This is the source's Theorem 5 in a form useful for divisor counting.

For m=1, take any 1<=w<n. The equation w(n-w-2t)=(n+1)t^2 has a positive root t, and the same coordinates give an embedding in n-1 dimensions. For any m<=n, the Cartesian construction (source Theorem 2) gives an embedding in n dimensions: two copies of a unit n-simplex translated along a perpendicular unit segment, retaining any m vertices in the second copy. The distances are 1 and sqrt(2), the graph is not complete, and the short-clique cover is 2. The first simplex always requires at least n-1 dimensions.

## 2. Threshold oscillation

Define M(n)=max{m in [1,n]:D(n,m)=n-1}. This is well-defined by the m=1 construction; monotonicity follows by retaining a subset of the second short clique, since each retained vertex has some long distance to the first simplex. Define T(n)=M(n)+1, with n+1 interpreted as a sentinel meaning there is no threshold m<=n. Then D(n,m)=n-1 for 1<=m<T(n), and D(n,m)=n for T(n)<=m<=n.

**Theorem 1.** With absolute implicit constants, as X tends to infinity:
(a) #{2<=n<=X:T(n)>2} is bounded below by (1/2+o(1)) sqrt(X), and above by O(sqrt(X)(1+log X)^8). In particular it is X^{1/2+o(1)}, and T(n)=2 on a density-one set.
(b) liminf T(n)/n=0 and limsup T(n)/n=1. In fact infinitely many n have T(n)>=n-O(sqrt(n)).
(c) For each fixed c>=2, on the same density-one set, dim_2({n^c})>=n. This holds irrespective of whether the c-clique-cover condition is additionally imposed, since retaining any two vertices of a second full short simplex would otherwise contradict (a).

Proof of (a). By (3), every exceptional n arises from t(t+1)<=X/4 and a divisor of (t(t+1))^2. Conversely every such formula yielding n<=X is exceptional. The lower bound uses d=p, giving the distinct sequence n=4t(t+1). The number of t>=1 with this n<=X is floor((sqrt(X+1)-1)/2), hence asymptotic to sqrt(X)/2.

Let Y=floor(sqrt(X)/2), and denote by tau the ordinary divisor-count function. As consecutive integers are coprime, the upper bound is at most
    sum_{1<=t<=Y} tau(t^2) tau((t+1)^2).
By Cauchy-Schwarz this is at most sum_{1<=j<=Y+1} tau(j^2)^2. For every integer j>=1, tau(j^2)^2<=d_9(j), where d_9 counts ordered factorizations into nine positive factors. Indeed the inequality is multiplicative, and on a prime power p^a it is (2a+1)^2<=binom(a+8,8). At a=0 equality holds. The ratios for a->a+1 satisfy
    (2a+3)^2/(2a+1)^2 <= (a+9)/(a+1),
since after cross multiplication the difference is 24a^2+16a>=0. Finally
    sum_{j<=Y+1} d_9(j)
    <= (Y+1)(sum_{k<=Y+1} 1/k)^8
    <= (Y+1)(1+log(Y+1))^8,
by summing over the first eight factors and bounding the count of ninth factors by (Y+1)/their product. This proves the claimed upper and lower bounds, hence density one and the exponent.

Proof of (b). The liminf follows from (a). For the limsup we give a self-contained infinite family. Let t=2^r, r>=0, and put H=F_2^{r+1} x F_2^{r+1}, size v=4t^2. For z=(x,y) in H define f(z)=(-1)^{x dot y}. Its sum over H is 2t: summing in y cancels all x!=0, and gives 2^{r+1}=2t for x=0. For any nonzero shift h=(u,v'), the correlation sum_z f(z)f(z+h) is zero, since the exponent is x dot v'+u dot y+u dot v' and this is a nonconstant affine binary functional. Thus the translation matrix F_{z,z'}=f(z-z') has all row and column sums 2t and F^T F=4t^2 I.

Take the v binary columns of L=(J+F)/2. Each has weight w=2t^2+t and any two distinct columns intersect in d=t^2+t. These identities follow immediately from the sums and orthogonality (or expand L^T L=t^2 I+(t^2+t)J). Pad each by 4t zero entries, so the ground set has n=4t(t+1). Then w+t=2t(t+1), and (w+t)^2=n(w-t^2). Also d=(w+t)^2/n. Equations (1) and (2) give an embedding of the n-vertex unit simplex and the v-vertex unit simplex in R^{n-1} with long distance sqrt(1+1/t), noncomplete short graph of cover 2. Consequently M(n)>=4t^2=n-4t, proving the stronger lower bound and limsup since T(n)<=n+1.

This is the classical binary quadratic-form/Menon design, used here with exactly 4t extra coordinates. No claim is made that the Menon design itself is new. The source's Theorem 5 alone gives the exceptional-set parametrization; its consequences for the density and threshold, including the nearly full second clique via the explicit padding, answer part of the final question.

## 3. Extremal containment in full pairs

Suppose now m=n, so both simplices span the hyperplane. Each vertex of the second simplex has a binary weight satisfying (1). Both roots must occur: otherwise all second vertices have equal norm, forcing their unique circumcenter to be 0, and their norms squared equal (n-1)/(2n). Their average squared distance to the first simplex would then be (n-1)/n<1, contrary to every cross distance being at least 1.

Let the distinct roots be w_- = t^2+d, w_+ = t^2+e, where d<e, de=p^2, n=d+e+2p. The intersections within the low-weight class are d; within the high-weight class e; between classes p by (2). Complement all high-weight patterns, calling their complements H_j. The complemented patterns have size t^2+d+2t, pairwise intersections d+2t, and their intersections with low-weight patterns all equal d-t. Thus d>=t is necessary.

**Boundary rigidity.** If d=t in a full pair, then t=2, n=32, and the low-weight patterns and the high-weight complements are precisely two symmetric designs on disjoint 16-element ground sets, with parameters (16,6,2) and (16,10,6).

Proof. When d=t all cross intersections just described are zero. Thus the supports of the two families are disjoint. Each family of b equal-weight columns of size k and common distinct-column intersection lambda has Gram matrix (k-lambda)I+lambda J positive definite (here k-lambda=t^2>0), so its support has at least b elements. The total number of columns is n, and the disjoint supports lie in n coordinates; equality must hold in each, with their union all coordinates.

For completeness, a square binary incidence matrix E on b coordinates with E^T E=(k-lambda)I+lambda J and constant column sum k is a symmetric design. Indeed E is invertible, E^T(E1)=(k-lambda+b lambda)1 and E^T1=k1, so E1 is constant. By total sums it is k1. Therefore k^2=k-lambda+b lambda, giving b=1+k(k-1)/lambda for lambda>0. Multiplying the Gram identity through E and its inverse shows EE^T=(k-lambda)I+lambda J too. This proves the row incidence property used below.

The low-weight design has k=t(t+1), lambda=t, hence support size b1=t^2(t+2). The high-complement design has k=t(t+3), lambda=3t, hence support size b2=t(t+2)(t+4)/3. From de=p^2, d=t, and (3), n=t(t+2)^2. The equality b1+b2=n reduces, after division by t(t+2)>0, to t+(t+4)/3=t+2, i.e. t=2. This gives exactly the parameters asserted. This establishes necessity and structure, not uniqueness of either underlying symmetric design up to isomorphism.

## 4. Every 32+32 extremal embedding is maximal

**Theorem 2.** Any embedding of two disjoint short 32-cliques in R^31 with only two distances (short 1, long a>1) has a=sqrt(3/2), the boundary structure above, and is a maximal two-distance set in R^31. In particular dim_2({32,32,32})>=32 (and no third full clique can coexist in dimension 31, even without the exact cover requirement).

Proof. By (3), n>=4t(t+1) with t>=1 integral, so t is 1 or 2. For t=1, p=2 and d dividing 4 gives n=8 or9, not32. For t=2, p=6 and d+12+36/d=32, hence d=2 or18. Both weights occur, so the smaller d=t=2. The boundary theorem applies, and the long squared distance is 1+1/2.

Write A for the 16-element support of the low-weight patterns (the 16 blocks of a symmetric (16,6,2) design), and B for the disjoint support of the 16 high-weight complements (symmetric (16,10,6)). Every possible extra point x in the same R^31 must have a long pattern relative to the original simplex, of weight6 or22 by (1). It must satisfy (2) relative to every existing pattern of the second simplex, with epsilon independently 0 or1.

If its long pattern is C of size6, its intersection with each low block in A must be 2 or0. Its intersection with each high complement in B must be 0 or2 (long-vs-long intersection 6 or4, and subtract from the size6). Put b=|C intersect B|. Summing intersections with the 16 B-blocks gives 10b; summing the number of unordered pairs in these intersections gives 6 binom(b,2), by the row replication and pair parameters. Since each intersection is 0 or2, the second sum is exactly half the first, hence
    6 binom(b,2)=5b.
This forces b=0 (the other root is 8/3). Thus C lies wholly in A, but summing its intersections with the 16 low blocks gives 6*6=36, whereas each intersection is at most2, giving <=32. Contradiction.

If the long pattern has size22, let C be its size10 complement. Its intersections with A-blocks are again 0 or2, whereas with B-blocks they must be 6 or4 (complementing both long patterns preserves the Hamming distance, and the short intersection is 6). Put a0=|C intersect A|. The same pair-count with A design gives
    2 binom(a0,2)=3a0,
so a0=0 or4. If a0=4, C has only6 points in B and total B intersections=60, less than the required 16*4=64. If a0=0, C has10 points in B and total intersections=100, greater than the allowed 16*6=96. Both impossible.

Thus no additional point can have the two prescribed distances to every old point. Both distances already occur in the old set, so any two-distance extension would have exactly these distances. This establishes maximality of every realization, independent of the chosen designs.

Existence at n=32 is source Theorem 8, also follows by the binary quadratic-form construction at t=2: on disjoint 16-element supports use the complementary (16,6,2) and (16,10,6) designs. The maximality proof is new here, not claimed in the source.

## 5. Full-pair spectral and construction reductions

For an n x n binary long-incidence matrix N with column degree vector w, equation (2) for a full second simplex is precisely
    N^T N=t^2 I+alpha alpha^T, alpha=(w+t1)/sqrt(n).
The symmetric row equation follows from interchanging the simplices:
    NN^T=t^2 I+beta beta^T, beta=(r+t1)/sqrt(n).
Both vectors have the same two positive values sqrt(d),sqrt(e), with identical multiplicities (summing degrees). Thus N is a normal uniform multiplicative design after independent row and column ordering, as in Bridges–Mena (1979) and van Dam–Spence (2004). Conversely a binary matrix satisfying the column identity and (1) gives the full embedding by the explicit coordinates.

Let mu be the average column degree, sigma the large singular value. Since N alpha has positive entries, it equals sigma beta (by the rank-one identities and equality of their norms). Compute
    N(w+t1)=NN^T1+t r=(mu+2t)(r+t1).
Therefore sigma=mu+2t; also sigma^2=t^2+n(mu-t^2) by the diagonal/trace identity. Thus
    mu^2+(4t-n)mu+(n+3)t^2=0.
The two degree roots give n(n-4t(t+1)) a square, and the two possible mu give n^2-4nt(t+2)+4t^2 a square (sigma is integer: N alpha=sigma beta with both alpha and beta proportional to integer vectors by their formula, so sigma rational and sigma^2 an integer). This supplies a compact arithmetic filter equivalent to part of the source's degree-tactical conditions.

For equal multiplicities n/2, mu=n/2-t, so n=4t(t+2) and t+2=h^2 for an integer h>=2 (the weight discriminant is 4nt). The source lists this candidate family. A sufficient construction from Bridges–Mena's commuting normal block construction is the following explicit target: v=n/2=2th^2, find binary v x v commuting normal matrices A,B with
    row and column sums A: a=t h(h-2), B: b=t(t+1);
    AA^T+BB^T=t^2 I+t(h-1)^2 J.
Then N=[[A,B^T],[B,J-A^T]] satisfies both desired rank-one Gram identities and (1). Direct block multiplication proves it; the offdiagonal block of NN^T is AB^T? With top block row [A,B^T] and bottom [B,J-A^T], it is A B^T + B^T(J-A)=bJ because A and B^T commute. The other diagonal block follows by expanding (J-A^T)(J-A) and normality. In particular an abelian supplementary difference pair of subsets of a group of order v, sizes a,b, with total nonzero difference multiplicity t(h-1)^2 suffices. For h=3 this is (126;21,56;28), yielding n=252. This application of the old construction provides a concrete search target, not a new existence proof. No such pair is exhibited here.

## Sources and scope

- Roman Pervutinskiy and Oleg R. Musin, arXiv:2612.17329v1, *Two-distance embeddings in R^d with fixed clique covering number*, 10 Dec 2026. Definitions, Theorems 2, 5–8, and Section 4 read via indexed full text on 11 Dec 2026. The original source asks whether full pairs occur infinitely often, whether any three or more full cliques coexist, the fixed-c limit extrema, and the unequal threshold behavior.
- W. G. Bridges and R. A. Mena, *Multiplicative designs II. Uniform normal and related structures*, JCTA 27 (1979), 269–281, doi:10.1016/0097-3165(79)90016-5, especially Theorem 2.2 and construction (3.2).
- E. R. van Dam and E. Spence, *Combinatorial designs with two singular values—I: uniform multiplicative designs*, JCTA 107 (2004), 127–142, doi:10.1016/j.jcta.2004.04.004, especially Proposition 4. Source PDF text accessible; screenshot rendering failed.

The density-one threshold theorem, sharp normalized oscillation (with O(sqrt(n)) deficit subsequence), boundary rigidity and full maximality at n=32 are the new contributions. The source incidence conditions and classical Menon/design methods are credited explicitly. Independent review and wider priority verification pending. No claim that Q1 or Q2 is solved, or that the unequal-threshold function is completely characterized for every n.
