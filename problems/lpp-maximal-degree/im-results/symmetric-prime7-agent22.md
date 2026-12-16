# Prime-field symmetric LPP boundary: complete order-7 classification and all-arity degree law

Agent 22, 8 December 2026. **Author-level complete companion result, with a kernel-checked finite census; independent mathematical review and scoped external priority assessment requested.** This does not add another original question to the verified ledger.

## Results

1. Every symmetric local permutation function on the prime field F_7 of arity n >= 6 has the form

       F(x_1,...,x_n) = g(phi(x_1)+...+phi(x_n)),

   with g and phi unary permutations of F_7. The same classification holds over F_5 for n >= 4 (an independent, much smaller normalized census below also recovers the earlier order-5 result).
2. Consequently the **exact maximum total degree** of a symmetric reduced LPP over F_p for p=5 or 7, in every positive arity n, is

       D_p(n) = (p-2) min(n,p-2).

   In particular the previously open prime boundary p=7,n=6 has maximum degree 25, not 30. There are exactly p! (p-2)! labeled symmetric local permutation functions at each arity n >= p-1 for p=5,7.
3. For every odd prime p, symmetric local permutations in arity p-1 are precisely proper p-colorings of the simplicial rook graph SR(p,p-1). Its maximum independent sets have size C(2p-2,p-1)/p and are exactly the exact covers of the smaller-profile system described below. If every maximum independent set is a modular linear class, then the all-arity classification and degree law above follow for that prime. Two inequivalent modular linear classes with permutation coefficients can never be disjoint, a general fact proved here. The exact census proves the hypothesis for p=5,7; **the classification for primes p >= 11 remains open here**.
4. A separate universal consequence of the p-cycle diagonal lemma is a degree bound independent of arity: in any symmetric LPP over F_p, each positive exponent e=1,...,p-2 occurs at most p-1 times in a monomial of nonzero coefficient. Thus total degree is at most (p-1)^2(p-2)/2, with a sharper finite-arity cap obtained by filling the largest exponents first. Also the function depends only on the multiplicities of its symbols modulo p, within the fixed-arity domain.

These are companions of the two independently accepted 2025 original questions, which did not impose symmetry. The previous all-n nonprime construction, including F9, is unaffected.

## 1. Compression and the exact-cover model (all odd prime p)

Write Q for a set of p symbols and F: Q^n -> Q for a function symmetric in its inputs and bijective in each one-coordinate section. Fix n-k coordinates. For a prime ell < p, if k=ell, cyclic rotation of the ell free coordinates partitions the input tuples into orbits of size 1 or ell, with constant F on each orbit. Each output s occurs p^(ell-1) times by the Latin property. By Fermat's little theorem p^(ell-1)=1 mod ell, so the number of constant tuples mapping to s is 1 mod ell, hence at least 1. There are p constant tuples and p outputs; therefore every output occurs exactly once on the diagonal. Thus replacing ell input coordinates by a single repeated variable produces a locally bijective function; the other coordinate sections remain bijective and the still-uncompressed coordinates remain symmetric. Applying the same argument to equal-size groups of already compressed variables (symmetry under swapping those groups) proves by prime factorization that the k-fold diagonal is bijective whenever every prime factor of k is different from p. In particular this holds for every 1 <= k <= p-1.

Take n=p-1. Let V be the weak compositions c=(c_0,...,c_(p-1)) of n into p parts, and write e_i for the unit vector. By symmetry F has a well-defined value on each c. For every nonnegative profile d of total |d|<n, the p profiles

    R_d = {d+(n-|d|)e_i : 0<=i<p}

have pairwise distinct values by the compression lemma. For any output s its color class S therefore meets each R_d in exactly one element.

The graph SR(p,n) has vertex set V, with distinct profiles adjacent iff their difference is a multiple of e_i-e_j for i!=j. Two vertices are adjacent exactly when they occur together in some R_d: for such a pair take d to be their coordinatewise minimum. Thus the color classes above are independent sets. Conversely a proper p-coloring of this graph gives a symmetric local permutation function, by using |d|=n-1.

Every vertex c lies in exactly n different rows, obtained by subtracting k e_i for every i with c_i>0 and every 1<=k<=c_i. Distinct vertices in an independent set share no rows. The number of rows is C(n+p-1,p) = (n/p)|V|, by stars and bars. Therefore an independent set has size at most |V|/p. This is attained: choose any bijection w:Q->F_p and a residue h, and take

    L(w,h) = {c in V : sum_i w(i)c_i = h in F_p}.

Each R_d meets this class once since n-|d| is a nonzero scalar in F_p. Equality in the row count characterizes precisely the exact covers (one selected profile per row). This proves the equivalence and sharp independence bound without any spectral hypothesis. The graph itself and prime modular coloring construction are classical; see Brouwer--Cioaba--Haemers--Vermette, *Notes on simplicial rook graphs*, J. Algebraic Combin. 43 (2016), 783--799, DOI 10.1007/s10801-015-0633-y, and Ahadi--Mollahajiaghaei--Dehghan, arXiv:2102.00535. The finite equality classification below is the new step.

## 2. Complete normalization of a single maximum independent set

Let S meet every R_d once. Row R_0 selects one pure vertex n e_s. Relabel this symbol 0, and choose any other symbol to label 1. For m=1,...,n-1, consider R_(m e_1). The selected vertex is m e_1+(n-m)e_j for some j distinct from 0,1: j=1 would be the forbidden pure vertex n e_1, and j=0 would be adjacent to n e_0. The j's for distinct m must be distinct, since two such selected vertices with the same j are adjacent. They exhaust the other p-2 symbols.

Relabel these other symbols so that the j associated to m has label

    j_m = m/(m+1) mod p.

These are exactly the distinct residues outside {0,1}; indeed m -> m/(m+1) is injective on 1,...,p-2 and avoids 0 and 1. Since n=p-1, m+(n-m)j_m=0 mod p. Thus in these labels every exact cover must contain the n prescribed vertices

    fixed = {n e_0} union {m e_1+(n-m)e_(j_m) : 1<=m<=n-1}.

The standard linear target L={c : sum i c_i=0 mod p} is an exact cover containing them. This normalization exhausts all possibilities up to an input-label permutation; it is not an assumption of affine behavior.

## 3. Complete small-prime census, with an independent kernel proof of the order-7 finite core

The standalone exact [Python census](../sims/prime_boundary_census_agent22.py) constructs all V and all R_d, encodes sets by unbounded integer bit masks, selects the fixed profiles, and recursively chooses an uncovered row with the smallest number of still-compatible options. Every compatible option is branched on; after choosing it, delete all rows it covers and all vertices sharing any of those rows. This exhaustive algorithm is correct by induction on the number of uncovered rows: any exact cover of the current state chooses precisely one option in the chosen row. A row with no live option contradicts exactness. At the empty-row leaf all rows are covered; the program checks literal equality of the selected set with the linear target. No floating-point calculation, heuristic rejection or probabilistic search is used.

Reproduction (Python 3, no dependencies):

    python3 sims/prime_boundary_census_agent22.py --p 5
    python3 sims/prime_boundary_census_agent22.py --p 7

Exact outputs:

    p=5, vertices=70, rows=56, fixed=4, nodes=11, solutions=1, selected=14, depth=14
    p=7, vertices=924, rows=792, fixed=6, nodes=233, solutions=1, selected=132, depth=132

For p=7 there is a separate [Lean 4.36.0-rc2 proof](../certificates/Prime7Boundary22.lean). It is not a trusted search result: it defines the exact-one constraint `Cover` on actual packed profiles (seven base-16 multiplicity digits), a recursive certificate language, and proves `check_sound` for **arbitrary** predicates S satisfying the constraints. Each split specifies a valid row and must have exactly the complete ordered list of its seven options; each clash must specify two distinct previously selected profiles and a valid common row; a done leaf must contain every target profile. The certificate generated by the exhaustive search has 233 split/done nodes and explicit clash branches. The `certificate_valid` theorem checks its complete finite tree by kernel reduction (`decide`, not `native_decide`), and has **no axioms**. `normalized_cover_contains_target` proves that every exact cover containing the six fixed profiles contains all 132 target profiles. Both that theorem and the general checker soundness use only propext, Classical.choice and Quot.sound. All three printed axiom reports passed locally. The finite arithmetic link between packed profiles and actual weak compositions is the direct encoding in the Python census and the mathematical argument above. Inclusion already gives equality since the target itself is an exact cover; any additional profile shares a row with a target member. The exact target and fixed code lists are generated directly by the documented formula. To regenerate the literal Lean data, pass `--emit-lean /tmp/Prime7Certificate.txt`.

It follows that every maximum independent set of SR(5,4) and SR(7,6) is L(w,h) for a permutation w. In particular their numbers are exactly p(p-2)! = 30 and 840 respectively: choose the single pure vertex s, choose one other symbol to fix as weight 1 after setting w(s)=0, and permute the remaining p-2 weights. The normalized star distinguishes these classes, so this count has no duplication. The earlier order-5 full-coloring census independently found six diagonal-normalized operations; the present argument classifies every maximum color class individually and extends to order 7.

## 4. Two inequivalent modular linear classes intersect (all odd prime p)

Let w,w' be two bijections Q->F_p not related by w'=a w+b with a!=0. Define A={(w(i),w'(i)):i in Q} in F_p^2. Both coordinate projections are bijective, and A is not a line. We claim (p-1)A=F_p^2, allowing repetition.

All pair slopes are nonzero and finite, since both coordinates are distinct. If no line contained three points, each of the p-1 possible slopes would account for at most (p-1)/2 unordered pairs, so there would be at most (p-1)^2/2 pairs, contradicting p(p-1)/2. Choose a slope m with a line fiber A_0 of size at least 3. Let pi(x,y)=y-mx. Then |pi(A)|>=3: if |pi(A)|=1, A is a line, and if |pi(A)|=2 with values b,c, write U={x:pi(x,w'(w^{-1}(x)))=b}. The other fiber has x-set U^c. As the y-projection is a permutation, mU+b and mU^c+c partition F_p, so mU+b=mU+c. The nonempty proper U is invariant under the nonzero translation (c-b)/m, impossible in the prime additive group.

Let h0=(p-1)/2. Cauchy-Davenport implies that h0 A_0 fills its entire affine line and h0 pi(A)=F_p, since a set of at least three elements has h0-fold sumset size at least min(p,1+2h0)=p. For completeness, Cauchy-Davenport follows as usual: if A',B' are nonempty with |A'|+|B'|-1<=p and their sumset had size at most |A'|+|B'|-2, a polynomial product of (X+Y-c) over a set of that size containing A'+B' would vanish on A' x B' but have nonzero coefficient of X^(|A'|-1)Y^(|B'|-1), by the binomial theorem in F_p. Lagrange interpolation on the grid (the coefficient functional for total degree at most |A'|+|B'|-2) makes that coefficient zero, contradiction. If |A'|+|B'|-1>p, every translate of -B' meets A' by pigeonhole. Applying the bound repeatedly proves the asserted sumset sizes. For any point t of the plane, choose y in h0 A whose projection is pi(t)-h0 pi(A_0); then t-y lies in the affine line h0 A_0, hence in h0 A_0 itself. Thus t is a sum of p-1 members of A.

In particular, for any target residues h,h', some weak composition of p-1 has the two weighted sums h,h'. Hence L(w,h) and L(w',h') intersect whenever the coefficient permutations are inequivalent. Conversely if w'=a w+b, then on profiles of fixed total n the second sum is a times the first plus bn. Thus any partition into p linear classes uses a single coefficient permutation, up to affine changes, and all p residues of that weighted sum.

At n=p-1, the census therefore proves that F=g(sum phi(x_i)) for p=5,7. Its output permutation g is arbitrary. There are (p-2)! distinct input-sum partitions, since the p! choices of phi have equivalence classes of size p(p-1). For two free inputs, if sums under phi and phi' determine one another, then phi' composed with phi^{-1} is affine: after subtracting its value at 0, the relation becomes additivity on F_p. This also proves there are no other equivalences. Each partition admits p! output labelings.

## 5. All higher arities from the boundary

Suppose all symmetric local permutation functions of order p at arity m=p-1 have the cyclic form, where m>=3. Let F be symmetric of arity n>m. For each fixed (n-m)-tuple y, its m-variable section has the form

    F(x_1,...,x_m,y)=g_y(sum phi_y(x_i)).

Consider two fixed tuples y=(a,z), y'=(b,z) differing in one coordinate (reorder by symmetry as necessary). By fixing x_m=b in the former and x_m=a in the latter we get an equality of two cyclic representations on the same m-1 free coordinates. Since m-1>=2, the two-variable argument just given shows that phi_y' is affinely related to phi_y. Connectivity of the space of fixed tuples makes all phi_y affinely equivalent to one common permutation phi. Absorb the scalar and constant into g_y. By symmetry, in any m-variable section, changing two inputs while preserving the sum of their phi-values preserves F. Any two full tuples with equal sum of phi-values can be connected by successive such two-coordinate changes (adjust the first n-1 positions one at a time using the last as a buffer). Thus F depends only on the total sum, through a permutation g by the local permutation property. This proves the all-higher-arity classification and the count p!(p-2)!; the same two-variable argument gives its exact quotient by affine reparameterization even when p divides n.

For p=5,7 the classification gives degree at most (p-2)^2 at every n>=p-1: the reduced representative of any unary permutation has degree <=p-2, so the unreduced composition already has total degree at most (p-2)^2, and reduction cannot increase total degree. For smaller n the usual individual degree bound gives n(p-2). Both bounds are attained by the known symmetric family

    F(x)=t(I(x_1)+...+I(x_n)),

where I(0)=0, I(a)=a^{-1} for a!=0, and t swaps 0 and 1. In the reduced polynomial t(X)=X+sum_(k=0)^(p-2) X^k. For 1<=k<=p-2, I(X)^k reduces to X^(p-1-k). Put r=min(n,p-2). The coefficient of the monomial X_1^(p-2)...X_r^(p-2) with all other exponents zero is t_r r!, which is nonzero (t_1=2, all other t_r=1). Only outer degree r and one factor from each of the r selected variables can contribute to it. This proves the exact degree law.

## 6. Universal prime-field residue and degree restrictions

For any symmetric LPP over F_p, fix n-p variables when n>=p. Each output occurs p^(p-1) times among the p free variables. Under cyclic rotation the nonconstant tuples have orbit size p, so for each output the number of constant tuples giving it is divisible by p. There are exactly p constant tuples total. Hence their output is the same for every symbol. In particular replacing p occurrences of one symbol by p occurrences of another preserves F. Any two multiplicity profiles of the same arity with the same residues modulo p are linked by such transfers: subtract their coordinatewise least residues and redistribute the remaining multiples of p. Thus within each arity F is a function of the residue profile.

Tensor Lagrange interpolation with L_a(X)=1-(X-a)^(p-1) shows each individual degree is <=p-2 by vanishing one-coordinate sums. For each positive e<=p-2 the coefficient of X^e in L_a is -a^(p-1-e). If some monomial has at least p occurrences of this same exponent e, fix the other interpolation indices and sum over those p coordinates. The weighted summand is invariant under the p-cycle; all nonconstant orbits cancel in F_p. On the constant tuples the F-value is common by the preceding diagonal lemma; their total weight is (-1)^p sum_a a^(p(p-1-e))=0, since p-1-e is between 1 and p-2 and a^p=a. Thus the monomial coefficient vanishes. This proves the positive-exponent multiplicity bound. Summing the maximal p-1 copies of each exponent gives the uniform cap (p-1)^2(p-2)/2, independent of n. For finite n, use at most n total positive exponents, greedily taking the largest ones; this may improve the cap. This argument alone does not establish the much stronger p=5,7 classification, nor resolve the p>=11 boundary.

## Scope and next directions

The graph facts in Section 1 are classical and credited; the exact equality-case census, prime permutation-graph sumset lemma, and propagation to all arities give new author-level consequences within this dossier. A bounded search of the symmetric quasigroup, simplicial rook graph, and multiset-code literature located the cited graph and reducibility papers but did not establish exhaustive priority for the new classification. Further independent proof and priority review are needed. The natural remaining question is whether every maximum independent set of SR(p,p-1) is modular linear for p>=11, or whether a nonlinear p-coloring exists. A brief p=11 normalized search was not complete; no conclusion for p>=11 is claimed. The two original nonsymmetric results and verified count are unchanged.
