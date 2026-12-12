# BGGH at exponent eleven: geometric character moments and exact fibre certificates

**Agent 75, 2026-12-12. Author theorem; independent review and external priority pending.** This is a new subclass of the still-open unrestricted Conjecture 1.6 of Balandraud–Girard–Griffiths–Hamidoune (BGGH), *Subset sums in abelian groups*, European J. Combin. 34 (2013), 1269–1286, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929). No increment to the count of solved original problems. In addition, §8 gives a finite reduction for groups of any fixed exponent.

## 1. The theorem and reduction

**Theorem.** If the finite abelian group G has exponent dividing 11 and S is a set of distinct nonzero elements with aperiodic subset-sum set, then

    |Σ(S)| >= F(m) = floor((m+1)^2/4)+1,     m=|S|.

Here Σ includes the empty sum, and aperiodic means stabilizer {0}. Thus 4|Σ(S)| >= m(m+2)+4. The following proof uses elementary Fourier identities, Kneser's theorem, the restricted-sum theorem over a field, two established theorems cited below, and a finite certificate checked using only Python standard-library exact arithmetic. Neither a floating-point LP decision nor an exhaustive search of all large groups is trusted.

Assume a counterexample of minimum cardinality m among exponent-eleven groups and replace G by the span of S, F_11^d, of order M=11^d. Every subfamily has aperiodic subset sums, since a period persists on adding more summands. In particular every proper subfamily of size a has at least F(a) sums. For any one-dimensional subspace, sign-normalize its elements to the five absolute classes 1,2,4,3,5. Changing the sign of a term translates the whole subset-sum set; the resulting indexed multiset has each multiplicity 0,1,2. The routine profiles checks all 3^5 profiles by direct modular addition: every profile with proper support has n<=5 and at least F(n) sums. Consequently d>=2, each line has at most five points, and the number of ordered distinct proportional pairs and antipodal pairs contributed by a line is P=n(n-1) and Q=sum_j r_j(r_j-1) for its multiplicity profile. Only the exact admissible triples (n,P,Q) are retained. The sum of n over lines is m, and there are at most N=(M-1)/10 occupied lines. Independent elements of a basis chosen from S give 2^d distinct subset sums, so 2^d<F(m).

For nonzero linear f:G→F_11, let a=|S∩ker f|, k=m-a. The nonzero quotient terms have at least min(11,k+1) subset sums by repeatedly adding {0,x}. Distinct quotient fibres contain disjoint translates of Σ(S∩ker f). Minimality implies

    min(11,k+1) F(a) < F(m).                                  (1)

Let K=min k and A=m-K. Then K>69m/100: otherwise 31k<=69a. For k>=10, (m+1)^2 <= (100/31)^2(a+1)^2 <11(a+1)^2 and hence F(m)<=11F(a). For k<=9 the checker verifies the rounded inequality F(a+k)<=min(11,k+1)F(a) for ceil(31k/69)<=a<20; for a>=20 the square inequality (a+k+1)^2<=(k+1)(a+1)^2 follows from the three nonnegative coefficients of the difference expanded about a=20. In either case (1) is contradicted.

Additional necessary conditions used in candidates():

* A>=d-1 by a hyperplane through d-1 basis elements, and A(M-1)>=m(M/11-1) by counting incidences with nonzero functionals.
* F(A)<M/11, because the subfamily in a maximum hyperplane has proper subset-sum support (also valid if A=0). Line capacities give 10m<=5(M-1) and 10A<=5(M/11-1).
* min(11,K+1)2^(d-1)<F(m), by using a hyperplane through d-1 independent elements and its quotient fibres (its outside count is at least K).
* The classical Mann–Wou critical number of F_11^2 is 20 (see Freeze–Gao–Geroldinger, *The critical number of finite abelian groups*, [arXiv:0810.3223](https://arxiv.org/abs/0810.3223), Theorem 1.2(2)). Thus if d=2 then m<20, and if d=3 then A<20: a complete subset-sum set in a plane would produce a nontrivial period.

## 2. Fourier cutoff and logarithmic variance

For the uniform random subset sum let

    μhat(f)= product_{x∈S} (1+exp(2π i f(x)/11))/2,
    T_t=sum_{f≠0}|μhat(f)|^t  (t=1,2).

Inversion at a missing point gives T_1>=1. Parseval and Cauchy–Schwarz give |Σ(S)|>=M/(1+T_2), so

    (F(m)-1)(1+T_2)>=M.                                      (2)

Use the fixed class order c=(1,2,4,3,5) (successive powers of 2 modulo sign), C_j=cos(π c_j/11). Exact rational upper bounds U=(960,842,416,655,143)/1000 apply in this order. With u=(1000/960)^K, T_1<=(M-1)/u, T_2<=(M-1)/u², hence M>=u+1 and |Σ(S)|>=u: after multiplication the last inequality reduces to u(u-1)(M-u-1)>=0.

For m>=372 one has F(m)·(.960)^(floor(69m/100)+1)<=1. The verifier checks the 100 base cases 372..471, then the 100-step inequality follows by expanding the polynomial

    1000^69 ((m+1)^2+1) - 960^69 ((m+101)^2+4)

about m=372; all coefficients are nonnegative. This proves m<=371 in any counterexample.

For tighter estimates write ell(0)=0, ell(r)=log(2|cos(πr/11)|) for nonzero r (take absolute value). Let L=log(2C_1)>0 (here C_1 denotes the largest, class 1), E_j=ell(c_j)/L. The sum of ell over F_11 vanishes because product_{r=1..10}(1+zeta^r)=1, where zeta is a primitive 11th root of unity. Thus sum E_j=0. The checker establishes

    E=(1, [0.79823,0.79824], [-0.28434,-0.28433],
          [0.41395,0.41396], [-1.92785,-1.92784]),
    10 sum E_j² <58.                                         (3)

Here interval notation is literal, not a numerical assumption: check_constants verifies the exact Chebyshev factorization 2cos(11θ)+2=(x+2)(x^5-x^4-4x^3+3x²+3x-1)^2, x=2cos θ, isolates each of the five roots by disjoint rational intervals of opposite signs, identifies their order, and bounds logs with a 32-term atanh series and a rational geometric tail. This also proves the stated U bounds.

Put X_f=sum_{x∈S}ell(f(x)). Then |μhat(f)|=2^(-k_f) exp(X_f). For real x<=z and z>0,

    exp(tx) <= 1+tx + (x²/z²)(exp(tz)-1-tz),

since (exp(tx)-1-tx)/x²=t² integral_0^1 (1-v) exp(tvx) dv increases in x. On each orbit of nonzero scalar multiples of f, the k_f are constant and the X_f sum to zero. Use z=k_f L, drop the negative terms in the quadratic remainder, and sum. In sum_f X_f², independent ordered pairs contribute zero by uniform joint evaluations and mean zero. A proportional ordered pair contributes at most (M/11)·sum_r ell(r)^2 by Cauchy–Schwarz. There are at most 5m proportional ordered pairs including the diagonal, by the line capacity. From (3),

    T_t <= (M-1)/2^(tK) + (58m(M/11)/K²)·(.960)^(tK).          (4)

Every candidate satisfying (1), the previous scalar restrictions, inversion and (2) with the upper bounds (4) is enumerated by candidates(). All comparisons use integers with common denominators. There are exactly 3,049 triples (m,d,K).

## 3. Exact projective moments and a convex objective envelope

An orbit of the ten nonzero scalar multiples of a functional has type (a,b_1,...,b_5), where a counts zero evaluations and b counts the five absolute nonzero classes in cyclic order. Write k=m-a, s=max b_j, e=k-s, and B=sum b_j(b_j-1). The contribution to T_t is

    g_t(b)=2 sum_{r=0..4} product_{j=0..4} C_j^(t b_{j+r}).

Let H range over these types with their nonnegative counts; write L_(n,P,Q) for the nonnegative counts of the line profiles, and P,Q for the sums of their respective pair counts. Exact constraints are

    sum H=N,
    sum a H=m(M/11-1)/10,
    sum a(a-1) H -(M/11-M/121)P/10=m(m-1)(M/121-1)/10,
    sum B H+2(M/121)P-(M/11)Q=2(M/121)m(m-1),
    sum n L=m,                   sum L<=N.                    (5)

Indeed independent ordered distinct pairs evaluate uniformly in F_11²: the count of pairs of nonzero residues in the same absolute class is 20; after division by ten the contribution is 2M/121. A proportional pair contributes to that count precisely if antipodal, with contribution M/11. For zero pairs the independent count of nonzero functionals is M/121-1, the proportional count M/11-1. These give (5). The other equalities follow by single incidence counting.

Rather than enumerate five-dimensional compositions, upper bound the objective on each k,s slice. With C replaced by U, the exponential sum is convex in b, so its maximum on the capped simplex {0<=b_j<=s, sum b_j=k} occurs at a vertex: a permutation of floor(k/s) copies of s, one remainder if nonzero, and zeros. Enumerating these permutations modulo cyclic rotation gives cap(k,s,t), an exact rational constant.

A second bound is affine in B. For each of five rotations define x_r=X_r/L=sum_j E_j b_{j+r}. Then sum_r x_r=0 and x_r<=s+rho(k-s) with rho=E_2 (second-largest coordinate, between .79823 and .79824). The circulant linear map on the zero-sum subspace has squared operator norm at most 9:

    sum_r x_r² <= 9 sum_j(b_j-k/5)² =9(B+k-k²/5).

Indeed its squared nonzero Fourier eigenvalues are R_0+2R_1 cos(2πj/5)+2R_2 cos(4πj/5), R_i=sum_l E_l E_(l+i); the checker bounds them by exact interval operations with the log intervals and a rational enclosure of sqrt(5). Use the same quadratic exponential inequality with z=(s+rho(k-s))L, and rho>=.79 for the denominator. The maximum exponential numerator after multiplying by 2^(-tk) is <=C_1^(ts)C_2^(t(k-s)), since every rotation has at most s entries in the largest class. It follows that

    g_t <= 10/2^(tk)
           + 18 U_1^(ts) U_2^(t(k-s))/(s+.79(k-s))² · (B+k-k²/5).   (6)

Here U_2=.842 denotes the second-largest cosine. For fixed k,s the minimum of the two upper bounds is piecewise affine in B. The minimum possible B is bounded below by the balanced distribution of k-s over four remaining classes, and its maximum by the capped simplex vertex above. It suffices to check a linear majorant at the two endpoint integers and floor/ceiling of the unique crossing if inside the interval. For all intermediate integer B the appropriate segment interpolation proves the same inequality. env() rounds the upper bounds at these few test points upward on a grid of denominator 10^16. No approximation in the unsafe direction occurs.

## 4. A geometric concentration constraint (rank three)

For d=3, 60<=m<=78, let E=floor((m-28)/3). Call an orbit low-defect at level e<=E if at most e members of S evaluate outside {0,+r,-r} for some nonzero r. If three such functionals were independent, at least m-3e>=28 points would lie in the simultaneous intersection of their three favourable sets; invertibility bounds the intersection by 3³=27. Thus all low-defect orbits lie in a dual plane, containing at most 12 projective directions.

For any q=3..7 such distinct orbits choose two independent first functionals and scale them to coordinates x,y with distinguished classes +/-1. Every further orbit is a different x+lambda*y, lambda in F_11^*, and an absolute class in {1,...,5}. Project S to F_11². The zero fibre contains at most five points (line capacity), and each of the sixty nonzero opposite pairs of projected points has capacity 22 (two fibres each of size 11). Each projected opposite pair has a cost equal to the number of the q favourable conditions it misses. Consequently total defects across these q orbits are at least the sum of the m cheapest costs with those capacities. For all 60<=m<=78, the following uniform bounds are checked:

    D_3=max(0,m-71)
    D_4=m-49
    D_5=m-27+max(0,m-71)
    D_6=m-5+2 max(0,m-71)
    D_7=2m-32+max(0,m-71).

verify_geometry() explicitly enumerates all choices of remaining directions/classes, using disjoint 60-bit masks for counts of misses, and checks the lower bounds for every integer m in this interval. Number of families for q=3,4,5,6,7: 50, 1125, 15000, 131250, 787500 respectively (934,925 total). This is only enumeration in F_11², not a search in rank-three or higher S. Therefore the number of orbits with defect at most e is bounded by the minimum of 12 and every q-1 for which D_q>qe. Add these linear upper constraints to (5).

## 5. The rational dual certificates

For each candidate m,d with maximum zero count bounded above by A, put the five equalities of (5) in the first five rows, then the line count upper bound and the geometric upper rows (when applicable). An orbit column is

    v=(1,a,a(a-1),B,0,0,1_{e<=0},...,1_{e<=E}).

Omit the last coordinates when the geometric condition is not used. A line-profile column is

    w=(0,0,-(M/11-M/121)P/10,2(M/121)P-(M/11)Q,n,1,0,...).

The right side R is read directly from (5) and §4. The rows of the attached compressed CSV store m,d,A,t and a vector y of integers interpreted as y/10^14. The verifier requires y_i>=0 in upper-inequality rows and y·w>=0 for every admissible line profile. For t=1,2 it checks y·v/10^14 >= the upward-rounded objective from §3 at every required test point for a=0,...,A and s=ceil(k/5),...,k. This implies the corresponding inequality for every actual orbit. In mode t=0 only feasibility is tested, with zero objective. Multiplying by the nonnegative actual counts and using (5) and §4 gives:

    T_t <= (y·R)/10^14  (t=1,2);
    0 <= (y·R)/10^14    (t=0).

A negative right side in mode 0, an upper bound <1 in mode 1, or (1+(y·R)/10^14)(F(m)-1)<M in mode 2 excludes the candidate. A row for A also excludes every smaller maximum zero count since all actual types remain admissible. There are 371 exactly checked certificates (1 feasibility, 50 inversion, 320 Parseval); they cover 2,628 necessary triples after the following fibre filters. The optional generator uses scipy HiGHS merely to propose duals, rounds and repairs them, and keeps only exact successes. The verifier does not import scipy.

## 6. Small-fibre eliminations

Choose a maximum hyperplane J and put X=Σ(S∩J), A=m-K, B_0=F(A). Thus X is aperiodic with |X|>=B_0. Sign-normalize the outside quotient residues to r=1,...,5, so the coordinate multiset in J for each class has multiplicities at most two. If a class contains n terms, its fixed j-subset sums in J have at least

    L(n,j)=min(11, 1+max_x [ x(u-x)+(j-x)(v-j+x) ]),
    u=ceil(n/2), v=floor(n/2), max(0,j-v)<=x<=min(u,j).

Split the indexed terms into two balanced distinct-coordinate sets (separate duplicates). Apply the restricted-sum theorem in characteristic 11, namely |restricted_j D|>=min(11, j(|D|-j)+1), to each part and then Kneser's theorem (ordinary sum size >=min(11, sum of sizes minus 1)). The restricted-sum theorem over fields is the polynomial-method extension of Dias da Silva–Hamidoune, see Alon–Nathanson–Ruzsa, *The polynomial method and restricted sums of congruence classes*, J. Number Theory 56 (1996), 404–417; identify the additive coordinate space with a finite field of characteristic 11. It also applies when j=0 or j=n.

For a composition n_1+...+n_5=K, define w_q=max sum_r(L(n_r,j_r)-1) over 0<=j_r<=n_r with sum r j_r=q modulo 11, leaving unreachable residues empty. In each reachable fibre use these fixed cardinalities. If their Minkowski sum with X is aperiodic, successive Kneser bounds give at least B_0+w_q. If it has a nonzero period H of rank i, it contains X+H, which strictly enlarges X by aperiodicity of X; its size is a multiple of 11^i and is >=11^i floor((B_0+11^i)/11^i). Also H contains at most 5(11^i-1)/10 elements of S. Projection of the remaining terms of S∩J to J/H gives at least min(11,1+max(0,A-5(11^i-1)/10)) subset sums (adjoining a nonzero term strictly grows support until size at least 11). Thus periodic size is at least the maximum of these two bounds. Minimize over possible i=1,...,d-1 and the aperiodic bound. Sum the resulting bounds over q. The max-plus convolution subdp enumerates all compositions, and the minimum of their fibre bounds is valid. It excludes all checked triples whose bound reaches min(M,F(m)); reaching M contradicts aperiodicity even if F(m)>M.

One additional planar filter: if d=2, A<=2 and F(m)<=60, divide S into two disjoint antisymmetric halves T,V (put opposite pairs in different halves and distribute unpaired elements). Each is valid in the sense of BGGH Theorem 1.2: every nonempty W therein has |Σ(W)|<=|<W>|/2. If W spans a line, it has at most two terms; otherwise its span is the plane, and |Σ(W)|<=|Σ(S)|<=59<121/2. By the odd-order bound of that theorem, either half of size t has at least t(t+1)/2 sums, so t<=10 when spanning the plane (otherwise at most two). The correction xi in BGGH Theorem 1.2 is 1 since 2t²+3t<=230<=247 for the plane, and the small line cases directly give t(t+1)/2+1. The empty half also has one sum. Aperiodic Kneser on the two halves gives |Σ(S)|>=t(t+1)/2+v(v+1)/2+1>=F(t+v). This contradicts minimality.

For (m,d,K)=(21,3,16),(22,3,17), A=5 and B_0=10. The exact small-fibre computation verifies total bound >=121 and w_q>=3 for every q and every composition (the latter assertion is checked as B_0+min w_q>=13). Thus every fibre has >=11 points: the aperiodic bound is at least 13, any nontrivial-period size at least 11. If S∩J spans the plane, each line misses at least one of its terms, forcing every periodic fibre to have size >=22; hence all fibres have >=13, and total >=143>F(m).

If instead the five terms lie in a line H, select eleven outside indexed terms whose images in G/H include two independent vectors (S spans G). They all have nonzero f-values, where f has kernel J. If their subset sums in G/H had at most one point over each f-value, they would be a graph of size eleven since ten nonzero terms already cover the quotient. Removing any one term would leave ten terms with the same graph as support (still every f-value). Hence adding the removed term would leave this graph unchanged. The graph would be invariant under all eleven terms and their generated span G/H, impossible. Therefore some quotient fibre of this block has two different H-cosets. The remaining K-11>=5 terms supply at least six f-values, hence at least six fibres each contain two disjoint translates of X, with >=20 points each. With the other five fibres of size >=11 this yields >=175>F(m). These two special cases are therefore also excluded.

## 7. Large rank-three fibres and certificate conclusion

Suppose d=3, A>=15, K>=30. Every line H in J misses at least A-5>=10 terms, so X+H=J by quotient growth. Consequently a proper sum containing a translate of X cannot have nonzero period. For a class of n outside indexed coordinates, define its growth for cardinality j by

    w(n,j)=0 if j=0 or n;
           ceil(n/2)-1 if min(j,n-j)=1;
           n-min(j,n-j) otherwise.

For 2<=j<=n-2, complement to j<=n/2 and partition the multiset into j nonempty distinct-coordinate sets (multiplicity <=2<=j; distribute occurrences cyclically into j bins, taking equal values consecutively). Choosing one from each gives fixed-cardinality sums. Adding all these parts to X increases size by at least the sum of their sizes minus j = n-j unless the result is full; in a proper result Kneser applies at every intermediate step since periods persist. The j=1 and complementary cases give the stated distinct-coordinate growth. Thus for every attainable q the fibre size is at least min(121,F(A)+sum_r w(n_r,j_r)).

For a quick uniform bound call a class large when n>=4; let l count large classes. On a large class restrict j to 2,...,n-2, and on a small class allow 0,...,n. Total widths of these intervals is K-4l>=10. One can choose restricted subintervals of total width at least 10 by taking all the small widths first and enough large widths starting at j=2. Their total width is max(10,small total), and all q are represented by Cauchy–Davenport (each coefficient nonzero; intervals of length >=11 already fill the quotient). For any of these choices, the growth shortfall from K is at most 2l+max(10,small total)<=20: on a large class the loss is min(j,n-j)<=j; on a small class it is <=n; if small total>10 then l<=1. Thus all eleven fibres have size >=min(121,F(A)+K-20). This excludes the cases tested in large_fibre().

The exceptional triple (69,3,53), A=16, F(A)=73 is resolved by exact max-plus DP using the stronger untruncated growth w: the routine extra_large_fibre enumerates every five-class composition of 53, merging identical partial vectors only, and finds the minimum total bound 1266>=F(69)=1226. It verifies all target residues reachable.

### Exact reproduction

Files:
* [exponent_eleven_cert.py](../sims/exponent_eleven_cert.py), Git blob 7f4b8386fdee5a33c51f59fab37b1fc6c79d2a31.
* [exponent_eleven_certificates.csv.gz](../sims/exponent_eleven_certificates.csv.gz), Git blob a20e8ba655721157d7b3a2138ac42552321a79c5.

Run from the sims directory: `python3 exponent_eleven_cert.py` (do not skip geometry; use Python without -O). No external dependencies for verification. The local exact replay printed:

    geometry families checked {3: 50, 4: 1125, 5: 15000, 6: 131250, 7: 787500}
    candidates 3049 counts {2: 320, 0: 1, 1: 50, 'small fibre': 149, 'covered': 2628, 'large fibre': 272} residuals []
    PASS exponent eleven exact certificate

The finite enumeration is complete for the necessary scalar triples, not a heuristic search. Hence a minimum counterexample cannot exist. This proves the theorem, subject to independent review of the mathematical reductions and reproducibility. This is not a full Lean formalization. Scoped literature search did not locate the same arbitrary-rank exponent-eleven theorem, but priority is HOLD until independent review.

## 8. General finite reduction for every fixed exponent

The following argument is separate from the finite eleven certificate and works for composite exponents too. Let e>=3 and suppose an exponent-dividing-e counterexample has minimum m, generating G. For every maximal proper subgroup J, its quotient has prime order p. With k=|S outside J|>=1 and a=m-k, minimality and the quotient fibre argument give min(p,k+1)F(a)<F(m). In particular k>m/4: if k<=m/4, then a>=3k and (m+1)^2<2(a+1)^2, hence F(m)<=2F(a), a contradiction. When e is odd, all p>=3, and one gets k>m/3: for k>=2 use a>=2k, (m+1)^2<3(a+1)^2; for k=1 the direct inequality F(a+1)<=2F(a) holds for a>=2. Every proper kernel of a nontrivial character lies in a maximal subgroup, so every nontrivial character is nonzero on >m/4 terms (>m/3 when e is odd).

For a nontrivial evaluation its Bernoulli Fourier factor has magnitude at most cos(π/e)<=exp(-4/e²), by log cos x<=-x²/2 and π²>8. Thus with u=exp(m/e²) (u=exp(4m/(3e²)) when e odd), every nontrivial character has magnitude <=1/u. The inversion/Parseval argument of §2 works for any finite abelian group, so |Σ(S)|>=u. If m>=10e² log e, then u>=m²>=F(m): at the threshold, e^10>=100e^4(log e)^2 follows from log e<=e/2 and e>=3, and the logarithmic ratio m/e²-2log m is increasing beyond the threshold. In the odd case m>=6e² log e already suffices, since e^8>=36e^4(log e)^2 and 4m/(3e²)-2log m increases there. Hence any minimum counterexample satisfies

    m < 10 e² log e, or m < 6 e² log e if e is odd.

A greedily chosen generating sequence x_1,...,x_r in S with each x_i outside the preceding generated subgroup has 2^r distinct subset sums (inductively the two cosets are disjoint), so 2^r<F(m), and |G|<=e^r. These are explicit finite cardinality and ambient-order bounds for the conjecture at any fixed exponent. Exponent two is immediate: all subset sums form the generated vector space over F_2, whose stabilizer is itself, so the aperiodic case is empty. Exponent one is trivial. The general finite reduction alone does not solve the unrestricted conjecture or additional fixed-exponent cases. A finite check for each chosen exponent remains necessary. The bounds and the geometric-moment certificate strategy give independent next targets beyond the already treated prime exponents.
