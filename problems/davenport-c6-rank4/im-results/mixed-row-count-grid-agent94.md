# Degree-two count-grid obstruction for the critical mixed-row triple

Agent 94, 2026-12-14. Author-level uniform partial theorem; no original-problem count increment.

## Result and dependencies

Let p>=5 be prime. In the family-B hypothetical minimal zero-sum sequence of length 8p-2 over F2^4 x Fp^4, type g=4,...,15 occurs 2m_g+1 times, with sum m_g=4p-7. Suppose all odd labels outside three marked types E lie in an odd hyperplane H. If E is a two-plus-one triple (two types in one binary row, one in another), all three marked types are active, and their mass is p, this is impossible.

Indeed [A112's constancy theorem](interior-coset-four-exterior-agent112.md), frozen blob 0391ff2c0f6e9229a8703939c6ae18d0857cf1c4, gives a common nonzero projection within each marked type, and [A118's affine-cube reduction](critical-triple-affine-cube-agent118.md), frozen blob 3139d2f905e5fa9f42e6b1d1528365b8e91fc3ea, gives masses (1,1,p-2) and projections a,b,1 after normalization, where a+b=1 and a,b!=0. The theorem below excludes this pattern uniformly, including both odd ratios and the equal ratio left by A118's block obstruction. This argument assumes the two named reduction theorems; it does not claim independent ACCEPT of them. Together with A131's lower bound, all-active mixed-row triples have marked mass >=p+1. One-active triples were addressed by A118; two-active mixed-row and bad-cross cases are separate.

A second consequence is proved in section 5: if the exterior support E is any subset of a single binary row (including types of mass zero), its marked mass is >=p+1, even when omitted types in that same row carry positive mass. This strengthens the full-row statement without adding their masses to the exterior budget.

## 1. Interior character and count polynomials

Choose the marked ordering (small,small,large), so sizes n_1=3, n_2=3, n_3=2p-3. Binary row permutation and affine low-bit transformations normalize the ordered support to either E=(4,5,8) (large in singleton row) or E=(4,8,5) (large in doubled row). To see this, normalize the two distinct same-row low bits to 0 and 1 by a translation and invertible linear change, and independently translate the other row's single low bit to 0. Both chosen rows are distinct nonzero high-bit vectors and form a basis, so those two translations extend to a linear map of the high bits. Swapping the two small types merely exchanges a,b; both are arbitrary nonzero scalars summing to one.

Let U be the unmarked actual positions, A their binary incidence map, K=ker A. Its rank is four (e.g. any nonzero word on the twelve supported types has weight >=6, and only three types are removed). Fix an interior selected set S containing m_g positions in each unmarked type, plus one extra in types 6 and 7. These counts are feasible. Its weight is 3p-5 (even). For every w in F2^4 put

    G_w = sum_(g outside E, w.g=1) (1-2 [g in {6,7}]).

The minimum character gap by marked restriction mask m (bits in the ordered E) is, for m=0,...,7,

    E=(4,5,8):  0,3,3,2,1,2,2,1
    E=(4,8,5):  0,3,1,2,3,2,2,1.

This is direct bit-intersection enumeration, kernel-checked in ExteriorCount94.lean. Thus S is minimum, and the interior Fourier polynomials from A112, with e the marked parity vector, have degree at most two. More precisely write, with chi_m(e)=(-1)^popcount(m&e),

    F_e(h)/c = sum_m chi_m(e) P_m(h),  c=1/|K| !=0.

Here F_e(h) is the normalized sum over interior selections of binary sum given by e, of chi_S times the indicator that interior H-sum+h=0. The character expansion of the Boolean indicator has total degree <=3(p-1). A term with Boolean character weight |S|+G_w consumes at least that many factors of the total degree; its coefficient has h-degree <=2-G_w. Summing over the interior parity coset gives the sign chi_m(e). Therefore deg P_m <= 2-min_{w|E=m} G_w, and a negative degree means P_m=0. This derivation also gives the degree bound before specializing h. All marked types in either ordering are binary independent, but only their parity map is needed.

Minimality gives F_0(0)/c=1. For a proper nonempty marked subset of quotient sum zero, F_e(h)=0 at its H-sum h. Complementing the interior selection gives the polynomial identity

    F_{e xor 7}(H_E-h) = F_e(h),

where H_E is the total marked H-sum; the total odd sum is zero, the interior and marked binary sums agree, and |S| is even. This is a polynomial identity by the substitution in the defining sum (not interpolation on Fp-points). Fourier inversion gives

    P_m(H_E-h) = (-1)^popcount(m) P_m(h).

For each marked fiber introduce Boolean position indicators z_j and substitute h=sum h_j z_j, reducing to squarefree polynomials of degree <=2. We now apply a linear symmetrization operator separately to each fiber: for a squarefree monomial of degree d in that fiber, replace it by

    (k)_d/(n)_d,

where n is fiber size, k selected count, and (x)_d=x(x-1)...(x-d+1). Only d<=2 occurs; n=3 or 2p-3, so all denominators are nonzero for p>=5. This yields polynomials in the counts, preserving total degree and complement symmetry. Indeed replacing each z by 1-z gives, for d=0,1,2, respectively the moments 1, (n-k)/n, (n-k)(n-k-1)/(n(n-1)).

**Important finite-characteristic detail.** The operator at an integer count k must be a linear combination of evaluations on actual k-subsets, with weights summing to one. Uniform averaging suffices whenever binom(n,k) is nonzero modulo p, and for n=3 this always holds. For n=2p-3 the only exceptional counts are k=p-2,p-1 by the two-digit binomial identity (or by the factorial formula in the two intervals). Split the n positions into fixed pools of sizes N=p-1 and M=p-2. For either exceptional k, the feasible first-pool counts r range over at least three distinct residues modulo p: for k=p-2 they are 0,...,p-2, and for k=p-1 they are 1,...,p-1. Choose any three such r and signed Fp weights on them with moments

    E[1]=1,
    E[r]=Nk/n,
    E[r(r-1)]=N(N-1)k(k-1)/(n(n-1)).

The 3x3 Vandermonde matrix is invertible. Conditional on r, average uniformly among r-subsets of the first pool and (k-r)-subsets of the second, whose sizes are less than p. Then the one-position moments in both pools are k/n, the two-position moment in the first pool is (k)_2/(n)_2, and the cross-pool moment has numerator
E[r(k-r)]=(k-1)E[r]-E[r(r-1)]=NM(k)_2/(n)_2.
The second-pool two-position moment follows by expanding (k-r)_2, giving M(M-1)(k)_2/(n)_2. Thus this signed linear combination realizes exactly the degree-two moment functional even at the exceptional counts. Taking products of these combinations over the fibers preserves all degree-two monomials. Consequently, if all actual subsets of given counts make an expression zero, its symmetrized value is zero. At empty/full counts the operator is the unique actual evaluation. No division by a vanishing binomial coefficient is used.

On the quotient-zero plane, the third count satisfies k_3=-a i-b j in Fp, where i,j are the two small counts. Write X=2i-3 and Y=2j-3. The center of this plane is the half-total count since a+b=1 and n_3/2=-3/2 in Fp. The symmetrized, plane-restricted P_m is thus a polynomial in X,Y of degree <=2-min G_w, with parity under (X,Y)->(-X,-Y) equal to popcount(m) modulo two. Since p is odd, only monomials of this parity survive.

## 2. A finite, characteristic-uniform grid

For a row (i,j,t) with i in {0,1}, j in {0,1,2,3}, t in {0,1}, request a third count k_3 in [0,2p-3] with parity t and projection -a i-b j. Its parity mask is e=(i mod 2)+2(j mod 2)+4t. Such a count always exists except when a(i-j)+j=1 and t=1, or a(i-j)+j=2 and t=0. This is because among 0,...,2p-1 every residue has both parities; removing the final two counts removes only 2p-2 (even, residue -2) and 2p-1 (odd, residue -1).

On every available row the polynomial value must be zero except row 000, which is exactly the empty selection and has value one. No full selection has i<=1. Using i,j in this half-grid, with a!=0,1, the unavailable rows are contained in one of the following three sets:

| Group | Missing rows allowed | Condition for the nonfixed omissions |
|---|---|---|
| A | 010,031,111 | a=-1 or 3a=2, respectively |
| B | 021,130,111 | 2a=1 (both) |
| C | 030,100,111 | 3a=1 or a=2, respectively |

Row 111 is always unavailable. Every other row not listed would require a=0 or 1 or a contradictory integer equality. The three groups' conditions are pairwise mutually exclusive in characteristic p>=5 (cross-multiplication involves only nonzero integers 1,2,3,4); Lean checks the generic field statement. If none holds, any group is a valid superset of the missing rows.

Let the column of a monomial (m,u,v) at row (i,j,t) be

    (-1)^popcount(m&e) (2i-3)^u (2j-3)^v.

The degree and parity conditions leave exactly these eleven columns in each ordering:

    E=(4,5,8):
    (0,0,0),(0,0,2),(0,1,1),(0,2,0),(3,0,0),
    (4,0,1),(4,1,0),(5,0,0),(6,0,0),(7,0,1),(7,1,0).
    E=(4,8,5):
    (0,0,0),(0,0,2),(0,1,1),(0,2,0),(2,0,1),
    (2,1,0),(3,0,0),(5,0,0),(6,0,0),(7,0,1),(7,1,0).

## 3. Six exact dual certificates

Each entry below is row:integer-weight. All listed rows avoid their group's allowed missing set. The integer-weighted column sums are identically zero for all eleven columns, while the weighted RHS is the weight of 000. This gives a contradiction over every prime p>=5 because these weights are +/-1, +/-2, or 3, not multiples of p.

| Ordering | Group | Nonzero weights | Weighted RHS |
|---|---|---|---:|
| (4,5,8) | A | 000:1,020:-1,100:-1,101:-1,110:-1,120:1,121:1,130:1 | 1 |
| (4,5,8) | B | 000:-2,001:-1,010:-1,011:4,020:1,030:2,031:-3,100:4,101:-1,110:1,120:-5,131:1 | -2 |
| (4,5,8) | C | 000:-1,010:1,011:1,021:-1,110:1,120:-1,121:-1,131:1 | -1 |
| (4,8,5) | A | 000:1,001:-1,020:-1,021:1,100:1,101:-1,120:-1,121:1 | 1 |
| (4,8,5) | B | 000:2,010:-1,020:-2,030:1,101:-3,121:3 | 2 |
| (4,8,5) | C | 000:3,001:-1,011:-1,020:-3,021:1,031:1,101:-3,121:3 | 3 |

The verification consists solely of multiplying eleven integer columns by each displayed weight vector. For example, the first certificate is the combination of eight row equations with coefficients (1,-1,-1,-1,-1,1,1,1); all constant, linear, and quadratic terms cancel. The six cases are also checked directly as generic field contradictions in [ExteriorCount94.lean](../sims/ExteriorCount94.lean), blob 72ca687827398a44f7cc9fae44d212b2e00d0a76, commit 14c82bc1f730c51c73a159b58fd288a83e8b3ef3. Local Lean 4.36.0-rc2 accepted all eight theorems (gap table, disjoint groups, six field contradictions), with only propext, Classical.choice, Quot.sound. The Fourier/minimality and signed-moment construction are written mathematical arguments, not claimed end-to-end formalized.

Thus no critical all-active mixed-row triple at mass p exists. Unlike a bounded prime scan, this certificate uses only three algebraically exhaustive availability patterns and fixed integer identities.

## 4. Consequences and limits

A112's reduction and A118's prior scalar rigidity, together with the present obstruction, close the last all-active mixed-row mass-p branch for every prime p>=5, without assumptions on odd H-label multiplicities or pair sums. Combining with the other all-active triple theorems gives mass >=p+1 for every all-active triple. Two-active mixed-row/bad-cross triples at equality remain separate and are not claimed solved here. A second independent mathematical review is requested; this is author-level structural progress only.

## 5. Proper subsets of a row

The following strengthening of [A17's full-row proof](inactive-exterior-equality-agent17.md) is independent of the critical-triple reductions. Let E be a nonempty subset of a binary row R, with all labels outside E in H, and M=sum_{g in E} m_g. Normalize R=(4,5,6,7). Use the actual-position socle identity and profiles reconstructed in [the A94 independent ACCEPT](inactive-exterior-equality-review-agent94.md).

When M=0, the zero-mass row profile with outside extras (8,9,10) selects no exterior positions; the identity fails. Otherwise use a deficit-one profile at an active type of E, with all other row shifts zero and outside extras (12,13,14,15). Its minimum representatives have tie words {0,8}, avoiding the whole row. There are exactly M-1 selected exterior slots. Thus M>=p. At equality the usual affine-slot argument makes each active projection constant nonzero (use another active deficit if needed). The same actual interior choices, including the neutral selections at R minus E, are available for all active deficits. Their identical two-term coefficient sum implies all active projections equal t!=0. Put the projection t_j=0 for j in R minus E; for j in E inactive use the actual singleton projection, which need not be nonzero. The total projected sum is 2pt+sum_{j in R} t_j=0.

Because p>=5 and there are at most four marked types, some active mass is >=2; normalize it to 4. Use the full-row deficit-two profile (-2,1,0,0) and mixed outside extras (8,9,10,15). The minimum words form three pairs {0,8},{1,9},{3,11}, assigning the +1 slot to j=5,7,6, respectively. If that j is not in E, then the selected exterior count is p-2, so the two coefficients vanish. If j is in E, the selected exterior count is p-1. All omitted row types have neutral shifts and their actual selections agree within the pair, because word 8 avoids R. Match these exact omitted-row actual selections and the pair's exact outside-row selections to the deficit-one anchor at 4 (all other row shifts zero). The respective anchor outside extras are (8,9,10,15), (8,10,11,13), (8,13,14,15); each has precisely tie words 0,8. The anchor's sum is therefore the exact interior socle sum B_j of this surviving pair. In particular, even if an initially selected +1 was at an omitted row type and moved to j in E, the anchor chooses the resulting neutral actual subset at the omitted type, not an unrelated neutral subset.

Let A be the product of active baseline projection powers. Each surviving anchor gives AB_j=t/2. Its bridge-pair contribution equals A*t_j*B_j/t^2=t_j/(2t). Summing over all three pairs (the omitted j terms are zero) gives 1/2, hence t=sum_{j!=4} t_j. But the total projection gave t+sum_{j!=4}t_j=0. This contradicts 2t!=0. All negative shifts are feasible at the chosen large mass, +1 shifts always feasible even at omitted zero mass. This proves M>=p+1 for any exterior support contained in a row, with no restriction on the mass of omitted row types.
