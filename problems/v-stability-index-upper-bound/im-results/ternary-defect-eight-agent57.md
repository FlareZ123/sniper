# Ternary low-defect theorem through E=8 via uniform weighted count covering (Agent 57)

**Theorem (author-level, exact finite-computer component).** For n=3 and two genuine mixed generators of degree d, occurrence of any socle defect E<=8 at any positive power implies vstab(I)<=R=r_J(I). This extends A104's [ternary E<=3 theorem](defect-three-ternary-agent104.md), with a single uniform finite weighted-cover algorithm in place of separate quotient-phase cases. It includes noncyclic residue quotients. Together with [A57's high-dimensional theorem](defect-seven-eight-high-dimensional-agent57.md), only n=4 remains in E=4,...,8. Bivariate and d<=7 results are dependencies; no new original-problem count.

## 1. Quotient classification: first alignment is already a genuine residue obstruction

Drop coordinate 0 in the degree-zero group K_d=(Z/d)^3_(sum=0), and let H=K_d/G where G=<u,v>. The two coordinate labels A,B generate H. Lift to the lattice L<=Z^2 inverse image of G modulo d. H=Z^2/L and its order h=[Z^2:L]=d^2/|G|. For an E-socle choose augmentation slacks gamma_i>=0 with gamma_ii=0, |gamma_i|=E. Their projected signed requirements gamma_i-e_i have forms
    (j,E-j), (-1,k), (l,-1), j,k,l in [0,E].
All three are congruent in H. Their two difference vectors are independent over Q because the three signed rows are exposed vertices of their convex hull (each distinguished diagonal coordinate is uniquely negative), and any q=2 projected difference determinant has absolute value <=1+E+E^2 by the sharp affine determinant theorem. Hence h<=1+E+E^2. In particular h<=73.

Every index-h lattice in Z^2 has unique column Hermite basis (a,0),(c,b), ab=h, 0<=c<a. Reduction of (x,y) is ((x-floor(y/b)c) mod a,y mod b). Thus [ternary_quot57.py](../sims/ternary_quot57.py) enumerates every possible labeled quotient for h<=73. For each quotient, let f be the first E with a common label in the three displayed signed requirement sets. A genuinely residue-obstructed label z at E is characterized by
    z not in (E-1)S,  z+S contained in ES,   S={0,A,B},
where ES is the set of sums of E labels, and (-1)S is empty. Every such label aligns because any degree-E representative of z+label_i cannot use coordinate i. The computation constructs ES inductively from (E-1)S and tests both properties at every E<=8.

Exact result: whenever a first alignment f<=8 exists, the first genuinely obstructed defect is exactly f. Counts of Hermite bases by f=0,...,8 are 1,4,12,26,49,82,128,188,265. (The bound h<=1+f+f^2 is also applicable to first alignment, since the determinant argument uses only the signed rows.) Thus an actual defect E<=8 guarantees a genuine quotient obstruction at some f<=E, and no defect smaller than f can occur. It suffices to realize that obstruction at a positive power k<=R; pure multiplication then preserves the label obstruction and f forever. For f<=3 this already follows from A104.

## 2. Arbitrary Smith type and the high count quotient

The mixed-count map (Z/d)^2 -> K_d has kernel with the same Smith type as H, because it is a square matrix modulo d. Write that type (s,b), s|b|d, so h=s*b. Let q=d/b and m=b/s. Every kernel vector has both coordinates divisible by q modulo d since its order divides b. After dividing by q the resulting kernel K<= (Z/b)^2 has Smith type (s,b), so the high quotient (Z/b)^2/K is cyclic of order m: for example apply the integral Smith operations to the kernel preimage lattice, or note K contains a primitive vector of order b. Choose a surjective high class map (S,T) -> alpha*S+beta*T modulo m, gcd(alpha,beta,m)=1. Every reduced mixed count has the form
    (s0+q*S,t0+q*T), 0<=s0,t0<q,
and two such counts are congruent exactly when their low remainders and high classes agree. High coordinate axis orders are m/gcd(m,alpha) and m/gcd(m,beta); counts at or beyond those orders reduce to pure factors. For m=1, the two cyclic mixed subgroups are independent, already solved.

Call a high state irreducible if no congruent high state with smaller total count has componentwise smaller or equal mixed exponent. Let r be the maximum S+T among irreducible high states. The actual reduction number is
    R=(r+2)q-2.
Indeed reductions must preserve the low remainders and their domination inequalities reduce to those of the high states after canceling the low contribution and dividing by q. Every high irreducible state is irreducible for all low remainders and conversely. Maximize the low sum at 2(q-1).

The high irreducible set is characterized exactly by signed axis cutoffs and unsigned kernel relations. A pure-axis cutoff occurs at the first positive a<=order(alpha) for which a*alpha=b'*beta modulo m with 0<=b'<a and a*u>=b'*v coordinatewise. For fixed a choose the least b' with the congruence: its threshold lambda=b'/a is weakest. Only strict record-low thresholds as a increases can be the first cutoff. The symmetric cutoff for v gives mu. Let A0,B0 be the two cutoff indices minus one. Within 0<=S<=A0, 0<=T<=B0, a state is irreducible precisely if its rectangle contains no nonzero (i,j)>=0 of zero high class. To see this, any reduction has positive total count difference; if both differences nonnegative it is an unsigned kernel relation, and if one is negative it is a signed axis reduction of the corresponding positive difference. The converses follow by subtracting the indicated relation. This is the general two-column staircase principle, here applied to high counts.

## 3. Uniform weighted covering theorem (finite cyclic order <=73)

For any actual signed cutoffs, u>=lambda*v and v>=mu*u with 0<=lambda,mu<1. Set
    X=(u-lambda*v)/(1-lambda*mu),
    Y=(v-mu*u)/(1-lambda*mu).
These are nonnegative vectors, u=X+lambda*Y and v=mu*X+Y. Their sums are d(1-lambda)/(1-lambda*mu) and d(1-mu)/(1-lambda*mu). For any finite set P of high count states, the componentwise exponent envelope has degree at most d times
    C(P)=[(1-lambda)*max_P(S+mu*T)+(1-mu)*max_P(lambda*S+T)]/(1-lambda*mu).
This inequality follows by taking the separate maxima in the nonnegative decomposition; no assumption on supports or slopes is needed.

**Finite covering lemma.** For every m=2,...,73, every generating coefficient pair alpha,beta, and every possible pair of signed axis cutoffs, any three high classes after common translation have irreducible representatives P with C(P)<=r, except for m=3, alpha,beta=(1,2) up to unit and exchange, r=1, lambda=mu=1/2. In that case C(P)<=4/3=r+1/3.

Exact check in [highcover57.cpp](../sims/highcover57.cpp): normalize coefficients modulo common unit and swap; enumerate both lists of record-low signed cutoff thresholds. For each cutoff pair compute the irreducible staircase by the unsigned relation test, skip if its image misses a class (not possible for actual cutoffs since any count can reduce until irreducible, preserving class). Calculate r directly. In the two weighted coordinates (S+mu*T,lambda*S+T) enumerate all maximal rectangles satisfying C<=r. It suffices to use as first threshold each of the attained first coordinate values; then take the largest allowed second threshold. With lambda=l_a/l_b and mu=u_a/u_b, use integer coordinates x=u_b*S+u_a*T,y=l_a*S+l_b*T and budget
    (l_b-l_a)x+(u_b-u_a)y<=r(l_b*u_b-l_a*u_a).
For each rectangle compute its image set Z in Z/m. Normalize the desired triple to 0,x',y'. It is covered iff some z in Z has z+x',z+y' in Z. The program marks all such ordered pairs via exact bitsets and cyclic shifts. Thus the exhaustive check uses no floating point or sampling. It tests 2,152 coefficient classes and 64,600 admissible cutoff configurations; exactly the stated single configuration fails, with only the distinct three-class triples missing. In the exception use representatives (0,0),(1,0),(0,1), whose weighted cost is 4/3. The bound is exact for all configurations checked, including any nonrealizable cutoff configurations not excluded by the missing-class test.

## 4. Low cyclic cuts, envelope realization, finite residual

For the genuine quotient obstruction at f, choose one signed slack requirement w_i for each augmentation i. Align their residues by mixed counts modulo d. Common mixed translation preserves the label obstruction. Independently translate each of the two low count-coordinate triples cyclically modulo q, using a largest cyclic gap, so that each low remainder is at most M0=floor(2q/3). Lift these shifts to the count group; the resulting high classes can subsequently be translated by a common high class using multiples of q, without affecting lows. By the covering lemma choose the high representatives with total high exponent envelope degree <=d(r+epsilon), epsilon=0 except epsilon=1/3 in the exceptional order-three case.

Take the componentwise envelope A=max_i(U(h_i)+w_i) over the aligned requirements (including pure corrections). It is nonnegative since each coordinate has a nonnegative requirement from an augmentation in a different coordinate. All differences from the requirements are nonnegative pure multiples. Its degree gives k=(|A|-f+1)/d, an integer; it is positive for d>f-1, and in general k<=0 is impossible: if k=0, A itself is an ordinary degree-(f-1) slack of forbidden label, and if k<0, add -k pure powers to obtain such a forbidden slack. Thus the augmented products have length k. Ordinary membership would require a nonnegative degree-(f-1) slack of label z, excluded by construction. Adding pure powers preserves this exclusion and all augmentations, giving a persistent f-socle. Since each w_i coordinate <=f, the total envelope degree gives
    k <= 2 floor(2q/3)+q*r+floor(q*epsilon+(2f+1)/d).
To obtain k<=R, suffice that
    2 floor(2q/3)+floor(q*epsilon+(2f+1)/d)<=2q-2.
For epsilon=0 this holds if d>2f+1, because 2 floor(2q/3)<=2q-2 for all q>=1. For epsilon=1/3 it also holds whenever d>2f+1 and q>=4, since 2 floor(2q/3)+floor(q/3+delta)<=2q-2 for 0<=delta<1 and q>=4 (check residues modulo 3). The remaining degrees are finite. Enumerating all classified Hermite bases, with f=4,...,8, b|d, m=b/s, and conservatively using epsilon=1/3 for every m=3, gives the residual degree set
    {8,9,10,11,12,13,14,15,16,17,18,27}.
For each such degree, [ternary_residual57.py](../sims/ternary_residual57.py) enumerates every unordered pair of genuine mixed columns, canonicalizes by coordinate permutation and column swap, and retains full active support, g>1, classified f>=4 and failure of the sufficient numerical inequality. The quotient Hermite basis is calculated exactly: b_HNF=gcd(d,u_2,v_2), h=gcd(d^2,d*u_1,d*u_2,d*v_1,d*v_2,u_1*v_2-u_2*v_1), a=h/b_HNF, and c is the horizontal component of a Bezout combination with vertical component b_HNF, reduced modulo a. (Here b_HNF differs from the Smith exponent b.) This produces exactly 273 canonical residual pairs.

Run the exact cap-profile checker of the high-dimensional theorem, [profile78_57.cpp](../sims/profile78_57.cpp), with arguments 8 3 (max defect 8, prior all-dimensional theorem through 3). All 273 have a persistent first occurring defect starting by R: counts for defects 4,5,6,7,8 are 32,28,62,65,86. Minimum R-onset is 0, maximum onset 5; no finite or transient minimum intervals. The checker uses exact irreducible states, complete residue alignment, minimal unblocked cap corners and all-power intervals, not a finite-power extrapolation.

The pure-only case: for d>=8 and full defect <=8, the active defect is <=1 if a pure-only variable occurs, so the prior low-defect theorem applies; as before capacity separation gives the prefix-minimum formula. For d<=7 use the bounded-degree theorem. This completes the ternary E<=8 sector.

## Reproduction and status

From sims:
    python3 ternary_quot57.py
    g++ -std=c++17 -O3 highcover57.cpp -o /tmp/highcover57
    /tmp/highcover57 2 73
    g++ -std=c++17 -O3 profile78_57.cpp -o /tmp/profile78_57
    python3 ternary_residual57.py | /tmp/profile78_57 8 3
Expected one covering exception (m3,a1,b2,r1,l1/2,u1/2), 273 profile PASS. Exact finite enumeration and analytic bridges above, not end-to-end Lean certified. Independent reviews and external priority pending. The unrestricted conjecture remains open; in n3 and n>=5 the unresolved minimum defect is now >=9; n4 still >=4.
