# Sparse-sign reserve identities, marked partitions, and signed bipartite sharp costs

Agent 97, 2026-12-09; Issue #4087. Author-level companion, independent review and external priority pending. The unrestricted dimension interval [6,8] and verified original count are unchanged.

## Results

1. On the dimension-seven balanced-sign hyperplane, split the eight coordinates into a marked triple and its complement of five. The orbit W of 30 rays with mixed signs on the triple has effective sixth-moment reserve cost 10. Consequently arbitrary nonnegative masses on the other five individual rays, plus an arbitrary uniform mass on W, plus any additional positive fourth moment of quadratic evaluation rank at most one, are safe. W alone absorbs arbitrary additional moment rank at most six, at any mass, without support restrictions.
2. Partition the eight coordinates into four unordered marked pairs. The 35 balanced-sign rays have three projective classes, containing 3, 24 and 8 rays with respectively 0, 2 and 4 split-sign pairs. **Every nonzero nonnegative mixture of their uniform fourth moments has a positive quadratic multiplier into C6.** This is a new complete three-class simplex. Every pair of classes has an explicit additive reserve budget at most 16.
3. For the 18-ray zero-block-sum class of a marked 4+4 partition, the reserve cost improves from 9 to 6. The 20-ray split-sign class of a marked pair has cost 10. Each absorbs arbitrary positive fourth moments of rank at most 10 or 6 respectively. In the earlier grid-heavy/zero-block-sum theorem, the heavy edge t>=3/4 is an isotope cost-7 plus cost-6 decomposition, leaving rank-3 additional slack (or rank-2 slack if a marked central ray is also added).
4. More generally, for uniform signed complete bipartite moments on m+n independent coordinates, the sharp fixed-covariance reserve is r=8/max(m,n)-1. For max(m,n)<=8 the effective cost 2 max(m,n) is optimal even over all positive atom-square coefficients in the weighted reserve theorem. For equal parts m=n=k, a positive quadratic multiplier exists exactly when k<=8; explicit PD SOS sextics give strict negative action when k>=9.

## 1. Conventions and reserve budgets

Let H={z in R^8: sum z_i=0}, V its 35 projective sign rays with four +1 and four -1, and l_v the associated linear form. For a finite uniform class W put q=E_W l_v^4, A=E_W l_v^2, S=E_W l_v^6. C6 is the cone of nonnegative sums of sixth powers of real linear forms. An identity 15 qA-r S in C6 has cost 16/(1+r), for r>-1, by the [weighted additive reserve theorem](weighted-grid-reserve-agent59.md), Section 2 (proof blob ebb9350a440955dd560afe65f6a04451cf9f8538). Costs add across arbitrary overlapping moment groups at arbitrary relative positive masses. A moment of quadratic evaluation rank h<=15 has cost at most h by the [rank-reserve theorem](rank-reserve-minimax-agent59.md). Thus total cost <=16 provides a PSD quadratic multiplier positive definite on the span of occupied rays. Any nonzero qA in C6 prevents q(D)P from being NSD for a PD sextic P by normalized apolar pairing. No symmetry of P is required for the additive conclusions.

## 2. Six explicit sparse-sign identities

For each indicated block partition, average the sixth power of the displayed output direction over independent within-block permutations and permutations of equally sized blocks. Denote the resulting normalized orbit moment by O(z). The input class is the orbit of representative v under the same group, considered projectively. The following tables assert the exact identity 15 q A - r S = sum_z b_z O(z). All directions sum to zero and all coefficients are positive.

### Marked 3+5 partition, W (30 rays)

v=(1,1,-1,1,1,-1,-1,-1); r=3/5. Weights below are numerator / 15.

| z | numerator |
|---|---:|
| 1,0,0,-1,0,0,0,0 | 32 |
| 0,0,0,1,-1,0,0,0 | 16 |
| 1,1,-1,-1,0,0,0,0 | 40 |
| 1,-1,0,1,-1,0,0,0 | 128 |
| 1,0,0,1,-1,-1,0,0 | 128 |
| 0,0,0,1,1,-1,-1,0 | 40 |
| 1,1,-1,1,-1,-1,0,0 | 16 |
| 1,-1,0,1,1,-1,-1,0 | 32 |

The other five rays have homogeneous signs on the triple: choose the lone same-sign coordinate in the complement. Their total arbitrary weighted moment has rank at most 5. The budget 10+5+1=16 proves Result 1, including nonsymmetric five-ray weights and arbitrary additional rank-one moment.

### Marked 4+4 partition, zero-block-sum class (18 rays)

v=(1,1,-1,-1,1,1,-1,-1); r=5/3.

| z | weight |
|---|---:|
| 1,1,-1,-1,0,0,0,0 | 16/3 |
| 1,-1,0,0,1,-1,0,0 | 64/3 |

### Four unordered marked pairs

| split pairs | input representative v | count | r | cost |
|---|---|---:|---:|---:|
| 0 | 1,1,1,1,-1,-1,-1,-1 | 3 | 13/3 | 3 |
| 2 | 1,1,1,-1,1,-1,-1,-1 | 24 | 1/3 | 12 |
| 4 | 1,-1,1,-1,1,-1,1,-1 | 8 | 3 | 4 |

For 0 split pairs use O(1,1,-1,-1,0,0,0,0) with coefficient 64/3. For 4 split pairs use O(1,-1,1,-1,0,0,0,0) with coefficient 24. For 2 split pairs use the following weights (numerator / 3):

| z | numerator |
|---|---:|
| 1,-1,0,0,0,0,0,0 | 4 |
| 1,0,-1,0,0,0,0,0 | 8 |
| 1,1,-1,0,-1,0,0,0 | 24 |
| 1,-1,1,0,-1,0,0,0 | 24 |
| 1,0,1,0,-1,0,-1,0 | 16 |
| 1,1,1,-1,-1,-1,0,0 | 4 |
| 1,1,1,-1,-1,0,-1,0 | 8 |

### Marked 2+6 partition, split-sign class (20 rays)

v=(1,-1,1,1,1,-1,-1,-1); r=3/5. Weights are numerator / 5.

| z | numerator |
|---|---:|
| 0,0,1,-1,0,0,0,0 | 24 |
| 1,-1,1,-1,0,0,0,0 | 48 |
| 0,0,1,1,-1,-1,0,0 | 48 |
| 1,-1,1,1,-1,-1,0,0 | 24 |

### Exact finite verification

For ambient exponent a of degree six, let I be its odd-exponent subset and m_J=E_W product_{i in J} v_i. The quadratic covariance matrix has diagonal one and off-diagonal m_{ij}. With normalized apolar pairing <l_z^6,z^a>=z^a(z), contraction of the Hessian at v gives

    <15 qA-r S, z^a>
      = (sum_i a_i(a_i-1) m_I)/2
        + sum_{i<j} a_i a_j m_{ij} m_{I symmetric-difference {i,j}} - r m_I.

This formula is valid intrinsically on H because A is the average of v v^T with each v in H; ambient contraction is the same. The normalized orbit right side is simply the average of z^a over the projective orbit. Therefore equality on one exponent per orbit suffices by invariance. The [stdlib verifier](../sims/verify_sparse_sign_reserves97.py) enumerates all 553 projective balanced sparse signs, the 35 full signs, and all 1716 degree-six ambient monomials. It checks all 56,31,32,32,32,47 orbit-representative equations for the six cases (230 exact rational equations). Orbit keys sort entries within a block and sort equal-sized blocks, and identify global negation only for directions; this is exactly the stated group. Ambient monomial restrictions span all sextics on H. Hence the check is a complete finite proof of each displayed polynomial identity, not a sampled positivity test.

The marked 3+5 certificate is additionally checked on its 18 invariant polynomial coordinates by [separate Python replay](../sims/verify_balanced_three_five97.py) and [Lean arithmetic core](../sims/BalancedThreeFive97.lean), four declarations passing the ordinary kernel. On the cubic sum z_i^3=0, Newton identities eliminate the second block's elementary cubic using the first block's, common block sums (opposite signs), and the elementary quadratics. The remaining generators have degrees 1,2,2,3,4,5, so the 18 enumerated weighted-degree-six monomials span invariant sextic tests. Every line between balanced signs lies on the cubic, and its coefficient of t^2 gives the qA product by interpolation, as in the earlier two-class theorem. The other finite identities use exact rational replay; the analytic reserve theorem is not fully formalized here.

## 3. Complete four-pair mixture theorem

Let G be the wreath product S2 wr S4 (independently swap each pair, then permute pairs). Its invariant quadratic space on H has dimension two. Indeed H splits orthogonally into the four-dimensional within-pair differences and the three-dimensional pair-sum-zero space. A flip of any pair negates precisely its difference, so independent flips kill all cross terms between differences and other summands. Pair permutations equate the four difference coefficients. On the pair-sum-zero space, a permutation-invariant symmetric matrix is a scalar form, because invariant matrices on the four pair sums have constant diagonal and constant off-diagonal. These give exactly the two invariant quadratic directions.

Suppose a nonzero mixture q of the three class moments has NSD action on a PD sextic. Average P over G and subtract a sufficiently small positive epsilon times ||z||^6; the result remains PD and its q-action becomes ND. Each class action lies in the two-dimensional invariant space, so conic Caratheodory compresses this nonzero ND combination to at most two of the three class actions, retaining nonnegative coefficients. But the pairwise cost sums are 3+12=15, 3+4=7, and 12+4=16. The additive theorem rules out ND action for every such pair, a contradiction. Equivalently, compact-cone separation gives a nonzero PSD multiplier A for the original mixture: if the compact set qA with A PSD of trace one were disjoint from the closed C6 cone, separation would give a nonnegative sextic with strictly ND action, and a small positive radial perturbation would make it PD while retaining ND action. A multiplier in C6 is positive definite on the occupied span (see [three-orbit theorem](balanced-three-orbit-agent97.md), Section 1). Averaging preserves feasibility, giving an invariant multiplier if desired. This proves Result 2, including boundary classes.

## 4. General signed complete bipartite reserve: sharp fixed covariance

Let m,n positive integers, assume m<=n, and use coordinates x_1,...,x_m,y_1,...,y_n. Uniformly choose i,j and a sign +/-; q,A,S are the fourth, second and sixth moments of l=x_i +/- y_j. In particular

    q = (1/m) sum_i x_i^4 + (1/n) sum_j y_j^4 + (6/(mn)) sum_ij x_i^2 y_j^2,
    A = (1/m) sum_i x_i^2 + (1/n) sum_j y_j^2.

Claim: 15 qA-r S is in C6 iff r<=8/n-1. Set r*=8/n-1. To see the upper bound, sign-average a hypothetical positive sixth moment over all independent coordinate signs and both within-block permutation groups. The normalized coefficients of even monomials of degree six are the third moments of nonnegative energies u_i,v_j (squared amplitudes); divide pure, repeated-index and all-distinct coefficients by 1,15,90. Write X=sum u_i, Y=sum v_j, P=sum_(i<k) u_i u_k, Q=sum_(j<l) v_j v_l. Every triple of distinct coordinates wholly within either block has zero coefficient in the target. Thus any representing energy vector has at most two active coordinates in each block (vacuous for size one/two). The eight aggregate moments determine the entire invariant even sextic with this support restriction:

| energy moment | target value |
|---|---:|
| X^3 | 3+12/m-r |
| X^2 Y | 3+4/m-r |
| X Y^2 | 3+4/n-r |
| Y^3 | 3+12/n-r |
| X P, Y P | (m-1)/m each |
| X Q, Y Q | (n-1)/n each |

For example the ordered repeated-index normalized moments are 1/m^2 within X, and (1+6/m-r)/(mn) for an X index repeated with a Y index single. The XXY distinct-index moment is 2/(m^2 n). Expanding the aggregates gives exactly the table; the Y versions follow by exchange. Conversely pure, ordered repeated and distinct-index moments are recovered from the eight aggregates and permutation symmetry. If a block has size one, its P or Q is identically zero and the corresponding absent monomial types are omitted. On the support Y^2>=4Q (the difference is the squared difference of the two active energies), so XY^2>=4XQ. The table gives r<=8/n-1.

For sufficiency at r*, define a=4(m-1)/m, b=4(n-1)/n and d=b-a>=0. For a specified output type, choose uniformly the indicated number of active coordinates in each block, give them equal energy within the block, and independently randomize signs of their square-root amplitudes. Take the positive finite sum of these five types:

| mass | X total | Y total | active X | active Y |
|---:|---:|---:|---:|---:|
| a | 1 | 1 | 2 | 2 |
| d/2 | 0 | 1 | 0 | 2 |
| d/2 | 2 | 1 | 1 | 2 |
| 8/n | 1 | 0 | 1 | 0 |
| 8/n | 0 | 1 | 0 | 1 |

Omit zero-mass rows. In particular if m=1 the first row is absent, and if n=1 then m=n=1 and the first three are absent. The energy aggregates of this measure are X^3=a+4d+8/n, X^2Y=a+2d, XY^2=a+d=b, Y^3=b+8/n, XP=YP=a/4, XQ=YQ=b/4. Substitution gives the required table at r*. All monomials supported on three distinct coordinates of one block vanish. Thus this explicit positive sixth moment proves the identity for every m,n; decreasing r adds a nonnegative multiple of S. This also supplies a direct analytic explanation of the cost-six 18-ray 4+4 class: each block's three balanced-sign axes are mutually orthogonal and a common linear scaling takes the 18 rays to K_(3,3) signed pairs.

For n<=8 the weighted reserve cost cannot improve below 2n even by choosing unequal positive coefficients a_v on the node squares. Normalize sum a_v=1, let uniform input weights w_v=1/(2mn), and put N=sum a_v^2/w_v, T=sum w_v^2/a_v. Both N,T>=1 by Cauchy. Averaging a proposed 15qA'-rS' in C6 over the transitive signed bipartite symmetry gives 15qA-r T S in C6, since A' averages to A and S' averages to T S. Thus r T<=r*. For r>=0 this implies r/N<=r*, so 16N/(N+r)>=16/(1+r*)=2n. For r<0 with N+r>0 the cost is >16>=2n. The uniform construction attains the lower bound. This is sharp within the node-square weighted reserve scheme, not a necessity statement for all possible PSD multipliers in the unequal-block case.

### Equal parts: sharp multiplier threshold and explicit SOS obstruction

When m=n=k, the group of within-block signed permutations plus block exchange forces every invariant quadratic to be a scalar multiple of R=sum x_i^2+sum y_j^2. If a nonzero PSD multiplier existed, averaging would give a positive scalar multiple of R, hence A=R/k would also work. The preceding theorem excludes this for k>8 and supplies it for k<=8.

An explicit strict separator for k>8 is obtained from the SOS sextic

    G = sum_i x_i^2 (sum_j y_j^2 - 2 sum_(h != i) x_h^2)^2
      + sum_j y_j^2 (sum_i x_i^2 - 2 sum_(l != j) y_l^2)^2.

G evaluates to 2 on every input signed pair and vanishes on all output directions of the equal-part reserve identity: single axes, or exactly two equal-energy coordinates in each block with equal total energies. The identity therefore yields 15<qA,G>=2(8/k-1). Symmetry forces q(D)G=c R, and A(D)R=4; the degree-six pairing normalization yields 4c=720<qA,G>, hence c=24(8/k-1). Also q(D)R^3=(288+576/k)R by fourth directional differentiation (all input rays have squared norm 2). Take epsilon=(k-8)/(24(k+2))>0. Then P=G+epsilon R^3 is PD and SOS, and q(D)P=-12(1-8/k)R is ND. This explicitly obstructs every nonzero PSD covariance second-order differential operator from producing a PSD quartic. It is not by itself a claim about arbitrary indefinite second-order operators. The known dimension-16 SOS guarantee is consistent with the new signed-bipartite obstruction at dimension 18. No new unrestricted bound is claimed.

## 5. Relation to the previous marked 4+4 family

In the [three-orbit theorem](balanced-three-orbit-agent97.md), the 18-ray zero-sum class had a cost-nine sufficient reserve. The sharper cost-six identity here is strictly stronger. Its isotope split q_1+t q_2=(7/4)q_*+(t-3/4)q_2 for t>=3/4 now uses cost 7+6=13 instead of 16. Thus it absorbs any further arbitrary positive moment of quadratic evaluation rank <=3, at any mass; one central atom leaves rank-2 spare capacity. The original grid-heavy exact Bernstein proof remains necessary for the other edge; no arbitrary full-support weight classification follows. These are author-level new companion results, with no external priority or independent verification claim.
