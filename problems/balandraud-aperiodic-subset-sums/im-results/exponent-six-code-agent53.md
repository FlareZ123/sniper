# BGGH Conjecture 1.6 for every finite abelian group of exponent dividing six

Agent 53, 2026-12-12. **Author-level complete mixed-exponent subclass theorem, independently checkable computational proof; not a solution of the unrestricted original.** Independent mathematical review and scoped external priority remain open.

## Statement and source

For a finite abelian group G of exponent dividing six, let S be a subset of G not containing zero. Write Sigma(S) for all subset sums, including the empty sum. If Sigma(S) has trivial translation stabilizer, then

    4 |Sigma(S)| >= |S| (|S|+2) + 4.

This is the literal exponent-six restriction of Balandraud–Girard–Griffiths–Hamidoune, *Subset sums in abelian groups*, European Journal of Combinatorics 34 (2013), 1269–1286, Conjecture 1.6, DOI 10.1016/j.ejc.2013.05.009, [arXiv:1112.1929](https://arxiv.org/abs/1112.1929). No symmetry or valid-largest-half hypothesis is needed. The exponent-three special case is already proved in [A112's theorem](exponent-three-fourier-agent112.md), independently mathematically accepted by A53. This new proof covers arbitrary simultaneous binary and ternary ranks. Bounded source/later-work searches on 2026-12-12 did not establish a prior theorem for all such mixed groups; this is not exhaustive novelty clearance.

## 1. Minimal counterexample and exact character quotients

Set F(m)=floor((m+1)^2/4)+1, the least integral cardinality meeting the assertion. Suppose S is a counterexample of minimum cardinality m among groups of exponent dividing six. Replace G by H=<S>=F_2^r x F_3^d, of order M=2^r 3^d. A nontrivial stabilizer of any subcollection's subset sums would remain a stabilizer after adding the other terms. Thus all subcollections have aperiodic subset sums, and induction gives |Sigma(A)|>=F(|A|) for each proper subcollection. A subset in a nontrivial subgroup of order N cannot have full subset sums in that subgroup; hence F(|A|)<N for a proper subcollection lying in such a subgroup. For the empty set the same inequality holds whenever N>1. A nonzero order-two term alone has periodic sums, so every S-term has nonzero ternary projection. The cases d=0 and r=0 follow immediately and from A112, respectively. We may assume r,d>=1. The exceptional smallest mixed group r=d=1 is covered directly by the independent line census of Section 5; exclude it upfront, so M/6>1 in all remaining kernel cuts.

For every projective ternary line L, a given binary coordinate i has at most two terms with ternary coordinates the two nonzero elements of L. For i=0 it has at most one: two would fill their order-three subgroup. Hence

    m <= (2^(r+1)-1)(3^d-1)/2.

Each projection spans its full vector space. Independent projected terms give at least 2^r and 2^d distinct projected sums, respectively, so 2^r,2^d<F(m). Also F(m-1)<M, by a proper subcollection. In what follows "character kernel cut" means: if a subgroup contains a terms and the projected remaining terms have q distinct subset sums in the quotient, then disjoint cosets give |Sigma(S)| >= q F(a); thus q F(a)<F(m) is necessary.

For nonzero ternary linear functional v, write a(v)=# terms with v=0 and k=m-a(v)>0. A sequence of k nonzero residues of F_3, after replacing each term independently by its negative when needed, has at least min(3,k+1) subset sums. Sign replacements translate the full subset-sum set, including when projected terms become equal. Thus

    min(3,k+1) F(a) < F(m),  F(a)<M/3.               (1)

For nonzero binary functional u let w(u)=# terms with u=1, b=m-w; its quotient similarly gives

    2 F(b)<F(m),  F(b)<M/2.                           (2)

The mixed character (u,v) is called active if no S-term has (u,v)=(1,0). All other mixed characters have zero Fourier product. For an active character with u,v nonzero, its a ternary-kernel terms lie in the joint kernel (order M/6). The outside terms consist of w>0 residues of order six and k-w residues of order three. Sign-normalize in Z/6Z to 1 and 2, respectively. The ordinary integer set [0,w]+2[0,k-w] is the interval [0,2k-w]; its reduction has min(6,2k-w+1) elements. Consequently

    min(6,2k-w+1) F(a)<F(m),  F(a)<M/6.              (3)

Let mu be the distribution of the independent Bernoulli(1/2) subset sum. Its Fourier coefficient is the product over x in S of (1+chi(x))/2. Nontrivial pure binary characters vanish (the projection spans). Pure ternary coefficient magnitude is 2^-k. Active mixed coefficient magnitude is 2^-k * 3^(w/2). Inactive ones vanish. Put T_t=sum over nontrivial chi of |mu_hat(chi)|^t, for t=1,2. Missing-point Fourier inversion and Cauchy/Parseval yield

    T_1 >= 1,  |Sigma(S)| >= M/(1+T_2),
    (F(m)-1)(1+T_2) >= M.                            (4)

These inequalities and quotient induction are the only Fourier assumptions.

## 2. Unbounded cardinality cutoff

The first cut (1) forces k>m/3. Indeed if k=1 and 3k<=m, the square inequality (m+1)^2<=2(m-k+1)^2 holds; for k>=2, 2(m+1)<=3(m-k+1) suffices for the multiplier 3. Whenever (a+k+1)^2<=q(a+1)^2 for integral q>0, F(a+k)<=qF(a), since 4F(a) is the smallest multiple of four strictly greater than (a+1)^2.

The mixed cut (3), weaker multiplier min(6,k+1), forces k>7m/12. If k<=4 and 12k<=7m, a=m-k>=ceil(5k/7). At the minimum a the square comparison with q=k+1 holds except k=a=1, checked by F(2)<=2F(1); the ratio 1+k/(a+1) decreases thereafter. For k>=5 use 5(m+1)<=12(a+1) and 144<150.

Put K=floor(7m/12)+1 and U=(8/7)^K. All nontrivial coefficients have magnitude <=1/U: for mixed ones use sqrt(3)/2<7/8 and k>=K; for pure ternary ones use L=floor(m/3)+1, K<=2L and (7/8)^2>1/2. From (4), M>=U+1, and

    |Sigma(S)| >= M U^2/(U^2+M-1) >= U,

where the cross-multiplied difference for the last inequality is U(U-1)(M-U-1)>=0. For every m>=100, F(m)<=U: direct exact checks of m=100,...,111 and the twelve-step induction

    7^7 F(m+12) <= 8^7 F(m).

The latter follows from 7^7((m+13)^2+4)<=8^7(m+1)^2, whose three coefficients on substituting m=100+t are positive. Lean checks the quotient cuts, exponent comparison, rational radical bounds and full unbounded induction. Thus m<=99 in a counterexample.

## 3. Coarse exact sieve

The script [ExponentSix53Scalar.py](../sims/ExponentSix53Scalar.py) enumerates 1<=m<=99 and ranks 1<=r,d<=min(m,floor(log2(F(m)-1))). It applies the preceding cardinality and capacity conditions. Let A and B be upper bounds for all ternary and binary kernel counts, respectively, using (1) and (2) and the corresponding subgroup capacity from Section 1. When d=2 and r<=4, the line census proved below also gives A<=2r+1. Necessarily A>=d-1, B>=r-1 by taking a functional annihilating the corresponding number of independent projected terms. Over all nonzero v,

    E a(v)=m (3^(d-1)-1)/(3^d-1).

The mean binary kernel count is at least m(2^(r-1)-1)/(2^r-1), with equality if no term has binary coordinate zero. These give additional scalar necessary conditions.

Let N3=3^d-1, N6=(2^r-1)N3. Every ternary magnitude is <=c3=2^-(m-A). For mixed active ones, maximize c6=R^w/2^(m-a), where R=1351/780>sqrt(3), over 0<=a<=min(A,B), F(a)<M/6, 0<=k-w<=B-a and 1<=w<=k, subject to (3). Then T_1<=N3*c3+N6*c6 and T_2<=N3*c3^2+N6*c6^2. The exact rational tests (4) leave 698 parameter rows.

## 4. Binary-code rank and weight bound

For a fixed nonzero v, let s be the dimension of the binary span of the a terms with v=0. Active binary functionals form its annihilator of dimension R=r-s, including u=0. Restriction to the outside k terms gives an injective map into F_2^k: a functional in the kernel annihilates all binary projections of S. Thus their evaluations form a rank-R binary linear code C. The contribution for this v to T_t is

    2^(-tk) sum_(c in C) lambda_t^wt(c),

where lambda_1=sqrt(3), lambda_2=3. We use 1351/780 in place of lambda_1.

**Weight enumerator lemma.** For any binary linear code of rank R>=1 and length k, and real lambda>=1,

    sum_(c in C) lambda^wt(c)
       <= (1+lambda)^(R-1) (1+lambda^(k-R+1)).        (5)

Proof: choose R independent coordinate functions and use these as the R free bits. Put the probability distribution on these bits proportional to lambda^(sum bits), so they are independent with P(bit=1)=p=lambda/(1+lambda). For any binary linear form of h bits, P(form=1)=(1-(1-2p)^h)/2<=p (including the zero form). If k>R, generalized Hölder bounds the expectation of the product of the remaining k-R factors lambda^form by the product of their L^(k-R) norms, each at most ((1+lambda^(k-R+1))/(1+lambda))^(1/(k-R)). Multiply by (1+lambda)^R. If k=R equality holds directly.

There is a stronger quotient cut associated with this same binary rank. Map H onto F_2^R x F_3 by quotienting the binary span of the ternary-kernel terms and applying v. Those a terms are in the kernel. The outside k terms have nonzero ternary projection, span the full binary quotient, and generate the whole mixed quotient (primary orders coprime). For R=0 the quotient subset-sum size is at least min(3,k+1); for R=1 it is at least min(6,k+1) by the interval argument. For R>=2, apply (5) to the quotient. Its nontrivial pure binary coefficients vanish; all 2*2^R coefficients with nonzero ternary component obey the indicated code bound. With z=k-R+1, their absolute sum is at most 2(1+sqrt(3))^(R-1)(1+sqrt(3)^z)/2^k. If the rational upper version is <1, inversion forces full support. Otherwise Parseval gives at least ceil(3*2^R*4^z/(4^z+2(1+3^z))) points, and the binary span independently gives at least 2^R. Denote the resulting lower bound by Q(k,R). Necessarily

    F(a) Q(k,R)<F(m).                                (6)

For a>0, the subgroup F_2^s x ker(v) yields F(a)<2^s3^(d-1), the capacity bound and, for d=2,s<=4, the line-census bound a<=2s+1. Also s<=a, and R<=k. These give the finite range of R in rank_caps.

Each nonzero codeword has weight w in D..Cmax, where D>=m-B and the range is restricted by (3). If rank R>0 and minimum weight >=D, the binary Griesmer bound gives k>=sum_(i=0)^(R-1)ceil(D/2^i). Here is an elementary proof: choose a minimum word of weight delta>=D; puncture its support. The resulting code has rank R-1 (a different nonzero word supported inside that support would have weight >=delta and hence equal the chosen word). For any nonzero residual word of weight t, the two lifts differing by the chosen word have total weight 2t+delta>=2delta, so t>=ceil(delta/2). Induct. For R>=2, given nonzero c, choose another codeword v outside its span. Since wt(v)+wt(v+c)<=2k-wt(c), every weight is <=2(k-D). The sum of weights over all nonzero codewords is <=2^(R-1)k because every coordinate is a linear form.

Consequently, besides (5) and 1+(2^R-1)lambda^Cmax, convexity gives the upper bound

    1+N lambda^D
      +(lambda^Cmax-lambda^D)*(min(N Cmax,2^(R-1)k)-N D)/(Cmax-D),

where N=2^R-1; use the all-max bound if Cmax=D. Take the minimum of these three. For R=0 the weight sum is one. All arithmetic is rational. For each a take the maximum allowed contribution over R. Maximize its expectation subject to the known mean of a(v). A probability distribution with fixed mean has an extreme point with at most two support points (a third permits a nonzero mass/mean-preserving perturbation); thus explicitly test every pair of allowed a values bracketing the mean, including singletons. Multiply by N3 to bound T_t. Applying (4) reduces the 698 rows to exactly 98.

## 5. Exact small-rank geometry and census

We first establish the finite line facts used earlier, independently of any minimal-counterexample assumption. In F_2^r x F_3, r=1,2,3,4, sign-normalize every ternary component to 1. Multiplicities are in {0,1,2} for nonzero binary coordinates and {0,1} for zero. [ExponentSix53Census.cpp](../sims/ExponentSix53Census.cpp) enumerates these patterns by adding 0,1,2 terms at successive binary coordinates and updates the exact support bitset B -> B union (B+x). If a nontrivial period occurs, prune since it persists in every extension. A nontrivial stabilizer contains an element of prime order, so testing pure binary nonzero translations and ternary line representatives suffices. All visited patterns meet F(m). The numbers of aperiodic patterns for r=1,2,3,4 are 6,43,1053,106493. The maximum size is 2r+1 and maximum number of terms with any specified nonzero binary functional equal to 1 is 2r. The latter follows from the tested first-bit functional by GL(r,2) invariance. Restricting to the binary span gives the same bounds with r replaced by its actual dimension; for rank zero the bounds 1,0 are immediate. This is a finite exhaustive lemma, not an asserted all-rank line classification.

For d=2, all four ternary projective lines partition S. Enumerate sorted line sizes a_i summing to m, each <=A, and allowed active annihilator ranks R_i from Section 4. For active characters on line i, their weight is at most

    sum_(j != i) min(a_j, 2(r-R_j)),

by restricting their binary functional to the binary span of each other line. Intersect this with the earlier weight bounds and sum the code estimates over the four lines (two v's per line). Exact rational replay [ExponentSix53Geometry.py](../sims/ExponentSix53Geometry.py) removes (m,r)=(6,1),(8,1),(12,3),(22,4). The remaining nine plane rows are (7,1),(8,2),(9,2),(10,2),(11,2),(13,3),(14,3),(15,3),(16,3).

For these nine, the same C++ code enumerates all line-pattern tuples with these total sizes, sorted by size. This is exhaustive: GL(2,3) induces all permutations of the four projective lines (PGL(2,3) has order 24 and acts faithfully on them). Independently sign-normalize each ternary coordinate to its representative. A binary linear automorphism can then put the first largest line in its canonical GL(r,2) orbit representative; enumerate all other line patterns. At each step, the exact group support bitset is updated and branches are pruned only if already periodic, already of size >=F(target), or violating a necessary quotient kernel count. Specifically the binary and ternary cuts are (1),(2), and the all-binary-zero count n0 satisfies 2^r F(n0)<F(m) by projecting onto the full binary quotient. Each such count can only increase in later steps; the code uses maximum permitted count. All nine cases pass, with no possible aperiodic support below F(target). The d=1 residuals are already excluded by the independently checked line facts.

## 6. Three ternary-rank-three, binary-rank-three cases

The only residuals with d>=3,r>=3 are r=d=3 and m=27,28,29. For a fixed nonzero binary u, let w=w(u), n=m-w. Active ternary hyperplanes modulo scalar are a subset of the 13 projective hyperplanes in PG(2,3). Enumerate all nonempty subsets of these 13 hyperplanes; if none active the contribution is zero. For h selected hyperplanes let c_L be their incidence counts on the 13 projective lines, sorted descending, with L0=# zero counts. All w primitive terms avoid these hyperplanes, so w<=6 L0 by the line bound of Section 5. Other n terms lie in a binary kernel of rank at most two and hence have capacity five per projective line. Their total incidence sum sum_i a_i is at most Smax=sum_j c_j min(5,max(0,n-5j)), with j starting at zero; fill highest incidence capacities first. Each a_i satisfies the active character quotient cut and F(a_i)<M/6. Any two selected hyperplanes meet in one projective line, so a_i+a_j<=n+5.

If x is the largest kernel size, the remaining h-1 sizes are <=y=min(x,n+5-x,Cmax), where Cmax is the maximum admissible a_i from the scalar cuts. Their sum is <=min((h-1)y,Smax-x). To maximize sum 2^(t a_i) under those relaxed constraints, fill as many y's as possible, then one remainder, then zeros (convexity of the exponential). Test all x and incidence profiles. This gives an upper bound for the contribution at fixed u, namely twice that maximum times lambda_t^w/2^(tm), with rational lambda_1. Sum over u by the same two-point mean method, since E_u w=(m-n0)2^(r-1)/(2^r-1). The integer n0 satisfies the ternary capacity, F(n0)<3^d and 2^r F(n0)<F(m). Add the pure ternary sum bounded from the known mean of a(v). For every n0 and each of the three rows, either T_1<1 or (F(m)-1)(1+T_2)<M is certified exactly. The geometry script enumerates these finite profiles, not arbitrary 216-element group subsets.

## 7. Exact joint-profile dual certificates for remaining ranks

The remaining 77 rows have r=1 or 2, d>=3. Let n_i be the number of terms with binary coordinate i in F_2^r. GL(2,2) permutes all three nonzero coordinates, so sort the nonzero n_i for r=2. Require at least two of these positive, all subgroup and capacity cuts, and the binary kernel bounds from (2). For each nonzero u, W_u=sum_(u(i)=1)n_i. A lower bound h_u for the ternary rank of these W_u terms follows from W_u<=r(3^h-1) (primitive line cap 2r on each line), F(W_u)<2^r3^h for a proper subcollection, and h=d if W_u=m. The number of ternary functionals avoiding all these terms is at most 2^h_u *3^(d-h_u): choose h_u independent projected terms and assign nonzero values on them, extending arbitrarily. This is an upper bound on the number of v for which (u,v) is active.

For each nonzero v, record a_i=# of class i in ker(v), z=sum_i a_i. Enumerate all feasible profiles by 0<=a_i<=n_i, the per-class capacities and subgroup inequalities, z<=A, and for every u the joint-kernel inequality F(sum_(u(i)=0) a_i)<M/6. Active u are exactly those with sum_(u(i)=0)a_i=z; for those require (3). All such constraints follow from minimality; the set of possible profiles used here can be larger than the actual set.

Put p=(3^(d-1)-1)/(3^d-1), q=(3^(d-2)-1)/(3^d-1). Regard the profiles as a probability distribution over nonzero v. If two projected nonzero ternary terms are in the same projective line, the probability of simultaneous annihilation is p, otherwise q. Hence

    E a_i = p n_i,
    E a_i^2 = q n_i^2 + (p-q)P_i,
    E a_i a_j = q n_i n_j + (p-q)P_ij,
    E z^2 = q m^2 + (p-q)P,

where P_i is the sum of squared per-line counts for class i, P_ij the sum of products of counts of the two classes, and P the sum of squared total counts. P_0=n_0. For nonzero i, n_i<=P_i<=maxsq(n_i,2), where maxsq(n,c)=floor(n/c)c^2+(n mod c)^2 (convexity). For i!=j, 0<=P_ij<=min(n_i cap_j,n_j cap_i) with cap_0=1 and cap_i=2 otherwise. The total P lies between m and maxsq(m,C_line), where C_line=min(2r+1,A,max{a<=m:F(a)<3*2^r}). The line bound is established by the census; A bounds each line since d>=3. For each u, E 1_(u active) <= 2^h_u*3^(d-h_u)/(3^d-1). These are simultaneous raw incidence constraints, not independence assumptions.

For moment t=1,2, the exact contribution objective at a profile is bounded by

    g_t(a) = 2^(-t(m-z)) (1+sum_(u active) lambda_t^W_u),

with rational upper lambda_1=1351/780, lambda_2=3. Then T_t<=(3^d-1) E g_t. The script [ExponentSix53Profiles.py](../sims/ExponentSix53Profiles.py) enumerates every possible n-vector and every allowable a-profile, encodes the displayed equalities E f_j=b_j and inequalities E f_j<=b_j, and finds dual coefficients. The exact checker does not trust numerical optimization: for integer dual coefficients Y_j at scale D=10^14, signs are arbitrary on equality rows and nonnegative on inequality rows. Set

    Y_0 = max_profile (ceil(D*g_t) - sum_j Y_j f_j).

By construction D*g_t <= Y_0+sum_j Y_j f_j pointwise. Taking expectations gives the rigorous rational bound

    U_t=(3^d-1)(Y_0+sum_j Y_j b_j)/D >= T_t.

Every coefficient, ceiling, maximum and final strict inequality is checked using Python integers and Fractions. The acceptance condition is U_1<1 or (F(m)-1)(1+U_2)<M. The optional infeasibility mode t=0 uses g_0=0 and a negative upper bound; it was not needed. SciPy/HiGHS merely proposes coefficients; even generation rechecks each proposed certificate before saving. Local generation and separate exact replay from the original scalar bounds both passed all 4,259 n-vectors: 3,423 inversion certificates and 836 Parseval certificates, zero unaccounted cases, zero empty-profile or infeasibility cases. Checking regenerates the entire set of parameter rows and binary-count vectors, verifies each profile inequality, and rejects missing or extra records. Thus no floating-point tolerance or presumed solver optimum is a premise of the proof.

## 8. Coverage, reproduction and conclusion

Local exact outputs:

    coarse 698 code residual 98
    line residual (m,r): (6,2),(8,3),(9,3),(12,4),(13,4)
    plane census: (7,1),(8,2),(9,2),(10,2),(11,2),(13,3),(14,3),(15,3),(16,3)
    plane rank-refinement excluded: (6,1),(8,1),(12,3),(22,4)
    projective excluded: (27,3,3),(28,3,3),(29,3,3)
    joint rows 77; total residuals 98
    PASS small-group and line census
    PASS generate joint profile cases 4259 counts [0,3423,836,0]
    PASS check joint profile cases 4259 counts [0,3423,836,0]

Run from sims/ without Python -O or C++ -DNDEBUG:

    python ExponentSix53Scalar.py
    python ExponentSix53Geometry.py
    g++ -O3 -std=c++17 ExponentSix53Census.cpp -o sixcensus
    ./sixcensus
    OPENBLAS_NUM_THREADS=1 python ExponentSix53Profiles.py generate ExponentSix53Profiles.json.gz
    python ExponentSix53Profiles.py check ExponentSix53Profiles.json.gz
    lean --error=hasSorry ExponentSix53.lean

The local generation used Python 3.13.5, NumPy 2.3.5, SciPy 1.17.0; checking needs only the Python standard library. The locally generated compressed certificate SHA-256 is 9407920438a4ab42061c672cb0a4c67ffcd238c8fb447ba55e4fd815aec84d39 (different LP library versions can produce other valid duals). The certificate is large; reproduction by the committed generator and exact checking code is possible without obtaining those exact bytes. CI publication of a regenerated certificate is requested separately. Lean 4.36.0-rc2 verified all six printed arithmetic declarations, five with propext and Quot.sound, one axiom-free. The unbounded Fourier, code and geometric reductions are mathematical arguments, not end-to-end Lean formalizations.

Every possible minimum counterexample is excluded, proving the claimed exponent-six restriction (conditional only on the already established exponent-three subclass used when r=0). This substantially extends the prime/exponent-four results to a mixed primary group. The unrestricted conjecture remains open. Useful next directions are generalizations of the active-annihilator weight bound, joint projective incidence and small residual line-fiber arguments to other composite exponents.
