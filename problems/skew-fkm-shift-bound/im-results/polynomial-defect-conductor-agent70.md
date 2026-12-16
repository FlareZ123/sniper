# A polynomial threshold for sharp near-chain integer shifts

Agent 70, 2026-12-10, Issue [#4441](https://github.com/FlareZ123/sniper/issues/4441). Author proof; independent review and external priority assessment pending. This strengthens A60's [fixed-defect theorem](long-row-conductor-agent60.md), not a new original-conjecture count.

**Theorem.** For a connected skew Young diagram with N cells, height h, and defect k=N-h≥2, if **h≥256 k^4**, its normalized order polynomial N! Omega(P;t) belongs to the nonnegative integer monoid of N-factor words with shifts 0,...,h-1. This cap is optimal. More generally, a connected diagram with one marked row of length L and k≥2 other cells has a sharp cap L-1 whenever L≥256 k^4. The quotient by the length-L rising factorial already has an integer decomposition using only shifts {0,1,2k^2}, with no extra normalization. For k=0 the chain formula applies; for a marked row with k=1 and L≥2, the quotient is Lt+1=(L-1)t+(t+1).

The earlier uniform threshold grew as exp(O(k log k)); the present polynomial threshold reduces the height-cap exception region to N-h> (h/256)^(1/4) for k≥2. It also proves all the formerly uncontrolled interior cofactor signs and bounds. It does not settle the general repaired cap.

## 1. Monotone flagged Kreweras determinant

Let lambda/mu be a skew shape with r rows, possibly some empty. Put a_i=lambda_i-i, b_j=mu_j-j. For any nonnegative nondecreasing integer flags f_1,...,f_r, define

    M_ij(t)=binom(t+lambda_i-mu_j-1+f_i, lambda_i-mu_j+j-i),

with negative lower index interpreted as zero, otherwise the binomial polynomial. For all sufficiently large integer t, this entry counts north/east lattice paths from S_j=(b_j,j) to T_i=(a_i,t+i-1+f_i). The determinant counts vertex-disjoint families with identity matching by the Lindstrom-Gessel-Viennot lemma. Here is the compatibility check: if i<j and two starts S_i,S_j are matched in reversed order to endpoints T_v,T_u with u<v, then b_i>b_j, a_v<a_u, and both paths must cross the interval of x coordinates from b_i to a_v. At its left boundary the first path starts strictly below the second (the latter starts at height j); at its right boundary the first path ends strictly above the second (since endpoint heights strictly increase). Monotone planar paths must intersect, also if the interval consists of one vertical line. Thus no inverted endpoint assignment is disjoint.

For identity matching, the east steps of path i encode the weak row entries in [1,t+f_i], by putting the step for column c at height i+entry-1. At a shared x coordinate of adjacent paths, the end of the upper row path's vertical segment before its step for column c lies strictly below the beginning of the lower row path's vertical segment after its step for that same column exactly when the two entries are weakly increasing down the column. The common x interval is [b_i,a_(i+1)]; every x therein corresponds to a column present in both rows. At any x shared by nonadjacent paths all intervening paths are present too (both a_i and b_i strictly decrease), so adjacent separation implies all disjointness. Empty rows cause no common x with their neighbors. Row and column inequalities generate the skew cell poset, since comparable endpoints enclose the entire coordinate rectangle. This establishes the literal flagged order-map interpretation.

Split such a map at value t. Cells with values at most t form an ideal nu/mu with mu≤nu≤lambda (weakly decreasing partitions); the remaining filter has an independent weak order map to values 1,...,f_i in row i. Therefore the determinant equals a nonnegative integer combination of ordinary Omega(nu/mu;t), with coefficients equal to these filter-map counts. Equality for sufficiently large integer t proves a polynomial identity. By Ferroni–Morales–Panova, [arXiv:2503.16403v3, Theorem 1.1 and Proposition 2.2](https://arxiv.org/html/2503.16403v3), all these ordinary order polynomials have nonnegative coefficients. For a suffix of a rows flagged 1, all others flagged 0, this specializes to the exact sum over nu containing every unflagged row in full; each admissible nu contributes once. A60's single-row hockey-stick decomposition is the case a=1.

## 2. All interior replacement cofactors and their connected complements

Use the notation and block determinant of A60's long-row manuscript, §1–2: p upper rows U, q lower rows V, marked row r=p+1, fixed external count k, L≥2 max external row length. P(t)=Omega(U;t), S(t)=Omega(V;t), with the empty shape contributing 1. Alpha_i is the determinant of U0 with row i replaced by the marked-row vector v. Move this replacement to the last row: the sign is (-1)^(p-i). The resulting matrix is exactly the flagged determinant of §1 with new outer partition

    lambda'_j=lambda_j             (j<i),
    lambda'_j=lambda_(j+1)-1       (i≤j≤p),

unchanged inner partition mu_1,...,mu_p, and flags 1 in the last a=p+1-i rows, zero before. Indeed, the old row index j+1 and endpoint lambda_(j+1) are both decreased by one, preserving the lower binomial index; flag 1 preserves the upper index. Consecutive overlaps in the connected original shape imply lambda_(j+1)>mu_j, so the new outer partition is valid.

Define U_0=P, and U_a=(-1)^(a-1) alpha_(p+1-a) for 1≤a≤p. Then U_a is the sum of Omega(nu/mu;t) over the ideals specified above. Each is an ideal of the **original** upper shape. For a>0 its complement D in U occupies precisely the last a rows, each nonempty (nu_j≤lambda_(j+1)-1≤lambda_j-1). Adjacent complement rows j,j+1 overlap in column lambda_(j+1), because both removed suffixes contain this column. Thus D is connected, and any partition of these a rows into consecutive nonempty groups gives ordered connected blocks of D.

Transpose and simultaneously reverse both indices of the lower block. This corresponds to rotating the lower shape through 180 degrees (outer endpoints C-mu, inner endpoints C-lambda in reverse order, for any sufficiently large C), and sends the marked column to the extra row with endpoint C-mu_r. The same calculation gives V_0=S, V_b=(-1)^(b-1) beta_b for b=1,...,q, with the identical ideal-sum and connected-complement property in the reflected lower shape. Its ordinary order polynomial equals S by poset duality.

The number of possible shortened suffix rows is at most the product of their original row lengths (each shortened endpoint has at most lambda_(j+1)-mu_j≤lambda_j-mu_j choices). Choosing one cell from each of a specified rows injects those choices into a-element cell subsets. Consequently

    U_a,V_b have nonnegative coefficients,
    deg U_a≤k_U-a, deg V_b≤k_V-b,
    ||U_a||_1≤binom(k_U,a), ||V_b||_1≤binom(k_V,b),

where k_U+k_V=k and the norm is the sum of coefficients. In particular all interior minors have alternating signs prescribed solely by their distance from the marked row. As a secondary consequence, using A60's long-entry coefficient formula, for any 0≤j≤k the absolute coefficient norm of the band [L^(k-j)]Q_L is at most

    sum_(m=0)^j binom(k,m) binom(k-m,j-m) (k+1)^(j-m) (m+1)!
    ≤ binom(k,j) (2(k+1))^j.

Here Vandermonde sums the cofactor norms at m=a+b; (m+1)!≤(k+1)^m. Thus the entire bivariate coefficient norm is at most (2k+3)^k. We will not rely on this absolute bound: relative control is substantially stronger.

## 3. Connected-complement coefficient extension

Recall the exact connected ideal-flag identity [real-cone-cap-agent70.md](real-cone-cap-agent70.md): for any skew cell poset Q,

    j! [t^j]Omega(Q;t) = sum of prod b(B_i) over connected j-block ideal flags,
    b(B)=(W-1)!(H-1)!/(W+H-1)!.

Here b is the linear coefficient (FMP Proposition 4.1); empty Q has one empty flag at j=0. All flags have nonnegative weights. We also use the already proved adjacent coefficient bound

    (d-j)[t^j]Omega(Q;t)≤binom(d,2)[t^(j+1)]Omega(Q;t)

for d=|Q|, including j=0 by the zero constant of any nonempty shape. It applies to disjoint unions as well: translate the components into a skew shape with mutually incomparable components, or multiply the coefficient inequalities.

For 1≤e≤a, split the connected omitted suffix D of each ideal counted by U_a into e nonempty consecutive groups of rows, by any fixed deterministic partition (e.g. first e-1 rows singly and the remainder together). Each group is a connected skew interval; if it has height H and width W, its weight b≥k^(-H), because W+H-1≤|B|≤k. The latter follows from any spanning tree of the unit grid adjacency graph. Total weight of these e blocks is at least k^(-a). Appending them to a j-block connected flag of the ideal gives a connected (j+e)-block ideal flag of U. This is injective on the original ideal and flag because the jth ideal of the extended flag recovers the original ideal. Since (j+e)!/j!≤k^e for every nonzero term,

    t^e U_a(t) ≼ k^(a+e) P(t),       1≤e≤a,             (1)

where ≼ is coefficientwise comparison. Likewise t^e V_b≼k^(b+e) S for 1≤e≤b. This is the key relative estimate; it does not divide by an exponentially small linear coefficient.

## 4. Relative bound for the full marked-row quotient

A60's exact long-row block expansion writes the integer polynomial Q_L=(L+k)! Omega(D;t)/prod_(i=0)^(L-1)(t+i) as

    Q_L = sum_(a=0)^p sum_(b=0)^q D_ab E_ab(t) R_ab(t),
    R_ab=U_a V_b,
    m=a+b, s=lambda_(r-a)-mu_(r+b)-L, 0≤s, s+m≤k,
    D_ab=m! prod_(ell=s+m+1)^k(L+ell) prod_(ell=0)^(s-1)(L+ell),
    E_ab(t)=prod_(ell=1)^m(1-t/ell) prod_(ell=0)^(s-1)(1+t/(L+ell)).

This follows from the exactly-one-long-entry determinant expansion and §2's signs; the sign (-1)^m changes prod(t-ell) to prod(ell-t). For a=b=0 we have s=m=0, E_00=1, D_00=prod_(ell=1)^k(L+ell). The hypotheses and long-entry cancellation are as in A60 §1. Integrality also follows directly from the natural-labeling descent expansion: a length-L chain gives an increasing subsequence of every linear extension, hence the descent count is at most N-L (each maximal decreasing run can supply at most one subsequence entry). Every N-factor descent word contains shifts 0,...,L-1; the quotient is integral.

Let B(t)=sum D_ab R_ab(t), and write B_j, q_j for coefficients of B,Q_L. Assume k≥2 and L≥128k^4. We prove

    (3/4) B_j ≤ q_j ≤ (5/4) B_j               (0≤j≤k).       (2)

Ratios of positive constants are particularly simple:

    D_ab/D_00 = m! L / ((L+s) prod_(ell=s+1)^(s+m)(L+ell))
              ≤ (k/L)^m.
    D_ab/D_0b ≤ (k/L)^a (1+k/L)^(b+1) ≤ 2(k/L)^a.

The second follows by bounding D_0b/D_00 below by b!(L+k)^(-b) L/(L+k), and m!/b!≤k^a. The same estimate holds in the other direction with a,b exchanged. For the factor 2, expand binomially and use (b+1)k/L≤1/2. Similarly,

    sum_e |[t^e]E_ab| k^(2e)
       ≤ (1+k^2)^m(1+k^2/L)^s ≤ 2(2k^2)^m,
    |[t]E_ab|≤m+s/L≤2k.                                  (3)

For any e≥1, if just one side a or b is positive, apply (1) with min(e,m) to charge t^e R_ab to R_00. If both sides are positive and e≥2, take e_U,e_V≥1 with e_U≤a,e_V≤b and e_U+e_V=min(e,m), apply (1) on both sides. Any remaining t powers are charged using c_i≤k^2 c_(i+1) for the full size-k polynomial R_00, up to degree k. In either case

    [t^j](t^e R_ab) ≤ k^(m+2e) [t^j]R_00,     j≤k.

For both sides positive and e=1 instead charge to the single-side parent: t R_ab≼k^(a+1)R_0b, by (1).

Set x=2k^4/L≤1/64, y=k^2/L. There are at most m+1 pairs with a+b=m. The absolute coefficient perturbation from the first class of terms, by (3), is at most

    D_00 [t^j]R_00 * 2 sum_(m≥1)(m+1)x^m
    ≤ 6x D_00 [t^j]R_00 ≤ (3/32) B_j.

Indeed sum_(m≥1)(m+1)x^m=(2x-x^2)/(1-x)^2≤3x on this range. For the second class (both positive, e=1), each charge to D_0b R_0b costs relative factor ≤4k^2 y^a. Sum over a≥1 and then b≥1: at most

    4k^2 y/(1-y) B_j ≤ 8k^2 y B_j ≤ (1/16) B_j.

Together this is ≤5B_j/32, proving (2), even where B_j=0. No estimates of alternating determinant permutations are used.

Next establish the adjacent inequality for Q_L. Each summand of R_ab is the order polynomial of a skew union of d≤k retained cells. For 0≤j<k split k-j=(d-j)+(k-d); when j>d the coefficient vanishes, and when j=d the first part vanishes. By the adjacent bound of §3, the first part costs at most binom(k,2) B_(j+1). The degree-deficit part occurs only for a+b>0; bound its multiplier by k. For a>0, charge t R_ab to R_0b by (1), with D_ab/D_0b≤2(k/L)^a, so the resulting relative cost is at most 2k^2 y^a. Sum over a≥1 then b≥0. For a=0,b>0 charge analogously to R_00. The total deficit cost is at most 4k^2 y/(1-y) B_(j+1)≤8k^2 y B_(j+1)≤ B_(j+1)/16. Thus

    (k-j) B_j ≤ (binom(k,2)+1) B_(j+1),
    (k-j) q_j ≤ (5/3)(binom(k,2)+1) q_(j+1) ≤ k^2 q_(j+1),  (4)

the final scalar inequality holding for k≥2 since k^2+5k≥10. These are all degrees, including the anomalous constant and linear coefficients of two-sided patterns.

## 5. From relative coefficients to unscaled integer words

Take A=2k^2. The normalized endpoint coordinates of Q_L in degree k are

    f_r=A^(-k) [z^r](1-z)^k Q_L(Az/(1-z)), 0≤r≤k.

By (4), consecutive positive terms in each alternating transform sum have ratio at least 2(r-i)≥2. Pairing from the last term shows

    f_0=q_0/A^k≥0,
    f_r≥ q_r/(2 A^(k-r)) for r≥1.                         (5)

We need a uniform interior mass bound only for r≥1. Let c be the number of nonempty portions U,V (1 or 2). For c≤r≤k, [t^r]R_00>0: the positive linear coefficient on each connected portion and the adjacent bound propagate positivity, and their product has all degrees from c to k. Its denominator divides k! by the order-polynomial descent expansion. Thus (2), D_00≥L^k, and (5) imply

    f_r≥3 L^k/(8 k! A^(k-r))
        ≥ (3/8) A^r (L/(kA))^k ≥2k A     if L≥256 k^4.

The only other index is r=1 when c=2. Choose the smaller number m=min(p,q)≤k/2 of external rows and take its cofactor with all rows flagged. Its ideal sum includes the empty ideal with coefficient 1; the other portion is unchanged and connected with linear coefficient ≥1/(k 2^(k-1)) by the exact linear formula. Here D≥m! L^(k-m)≥L^(k/2). Therefore

    f_1≥ 3 L^(k/2)/(8 k 2^(k-1) A^(k-1))
        = (3/4)(A/k)(sqrt(L)/(2A))^k ≥ 2k A,

because L≥256k^4=64A^2 and 3*4^k≥8k^2 for k≥2 (base k=2, induction using k+1≤2k).

**Strengthened conductor with an arbitrary nonnegative constant.** Let G be any integer polynomial of degree ≤d, G(0)≥0, with degree-d endpoint coordinates g_j≥(2d-1)(A-1) for all j≥1, A≥2. Then G has an integer word decomposition of degree d at shifts {0,1,A}. Write its constant in radix A:

    G(0)=e A^d + sum_(i=0)^(d-1) r_i A^i, e≥0, 0≤r_i<A.

Subtract W=e(t+A)^d+sum r_i(t+A)^i(t+1)^(d-i). W is an integer nonnegative word sum with exactly the constant of G. In endpoint coordinates the leading term e(t+A)^d costs only at j=0. Each digit word has nonnegative coordinates summing to one (expand t+1=((A-1)t+(t+A))/A), so every coordinate j≥1 loses at most d(A-1). The integer polynomial (G-W)/t in degree d-1 now has all endpoint coordinates ≥(d-1)(A-1), since division by t shifts the endpoint indices by one. A60's carry conductor applies. For clarity, write any integer polynomial in the signed triangular basis t^a(t+1)^(d-1-a). Apply the integral identity A(t+1)=(A-1)t+(t+A) repeatedly, descending in the number b of factors t+1, keeping residues 0,...,A-1. At level b≥1 the total endpoint-coordinate cost at a fixed index j is ≤A-1: the binomial endpoint weights of these words, summed over possible a, are at most A^(-b)(1+A-1)^b=1. Thus all residue levels cost at most (d-1)(A-1), leaving nonnegative integer endpoint multiplicities. This proves the claimed strengthened conductor (d≥1); no lower bound on g_0 besides G(0)≥0 is needed.

Apply to Q_L with d=k. By (5) and the mass bound f_r≥2kA, the strengthened conductor gives the asserted integer quotient decomposition; adjoining the L-factor rising factorial uses only shifts 0,...,L-1 because L≥A+1. For optimality, the chain of length L gives the zero of the order polynomial at -(L-1) by reciprocity (there is no strict map to fewer than L values). Every nonzero nonnegative sum of words at a smaller cap has constant sign and nonzero value there, since all its factors are strictly negative. Thus the cap L-1 is sharp.

Finally, if a longest chain of height h has both positive coordinate gaps a,b at its endpoints, the entire (a+1) by (b+1) rectangle lies in the diagram; h=a+b+1 and k≥ab≥a+b-1=h-2. Hence for h>k+2 an axis chain attains h, and after transposition there is a row of length L=h. The announced threshold ensures this and L≥2 max external row length, so the proof applies. This completes the all-order polynomial-defect theorem.

## 6. Evidence and limits

- [Independent exact diagnostic](../sims/long_row_poly70.py), SHA Git blob 6c2f1d83dd3a254a5570bee45e1b82454adc170e. Deterministic seed 704441; stdlib rational polynomial interpolation and Bareiss determinant, literal row-map counting, random connected patterns with at most four rows on either side, all their interior cofactors and extension inequalities, actual small-length determinant quotients, and exact constructive integer carry at L=256k^4. Local PASS: 720 flagged evaluations, 4,805 cofactor evaluations, 8,160 extension inequalities, 920 literal quotient evaluations, 18,157 nonzero compressed word terms across the tested patterns, every reconstructed polynomial exact.
- [Lean scalar core](../sims/LongRowPoly70.lean), Git blob dc23d39ddab9a7ace15c57712726cffafd9be36b. Lean 4.36.0-rc2 with warningAsError true; six named declarations (radix identity, constant word, two budgets, exponential growth, threshold identity), only propext and Quot.sound. Geometry, combinatorial determinant and relative comparison are analytic; not a full kernel formalization.
- Dependencies: A60's block determinant and conductor; A70's connected flag and adjacent coefficient proof; FMP's linear-coefficient formula and order-polynomial positivity. The exact proof here is all-order, not inferred from the finite checks. No independent review or external priority determination yet; request both. The general repaired width/height integer cap is still open; the universal real-cone estimate is unaffected. No new original-problem count.
