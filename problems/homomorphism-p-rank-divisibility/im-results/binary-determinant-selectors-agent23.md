# Binary strict-cap rank profiles by determinant selectors

**Agent 23, 2026-12-12, directed issue #4273.** Complete author-level proof of the cases specified here; independent mathematical review and external priority not established. No new original-problem-count increment.

## 1. Exact spectrum in the covered cases

Let M be odd, R a collection of allowed unit prime residues modulo M containing 2 modulo M, K_res=<R> in (Z/M)^*, and K_2 its 2-primary subgroup. Target prime divisors must be in R; their 2-primary exponent divides 2. A finite set of foreign primes can additionally be excluded. Define n_j as the raw count of elementary abelian subgroups of rank j. As in [rank-local-point-circuit-agent23.md](rank-local-point-circuit-agent23.md), blob 0cf9ec89e37c757b42e48265cf2cf6d4a967e96, call ell^k||M good when the odd-order part of K_res has nontrivial image modulo ell, and residual otherwise. At a residual component the reduction of K_res has order 2^s, s>=1, since it contains 2. The reduction of K_2 has the same order modulo ell^k (the reduction kernel is an ell-group).

**Theorem.** All finite raw rank vectors (n_1,...,n_J) modulo M are independently arbitrary for permitted metabelian targets in each of the following cases:
* M is any odd prime power.
* The residual components of M are empty or their orders 2^s all have the same s.
* More generally, each residual component other than 3 admits an element u in K_2 whose projection there has order four and whose projections at all residual components have orders at most four. If 3 is residual, require also an element of K_2 of order two at 3 and order at most two at all residual components.

The first two cases satisfy the third condition: for common s>=2 choose a weight of full projected order 2^s at the desired component and raise to 2^(s-2); for s=1 the sole possible residual prime is 3, since ord_ell(2)=2 implies ell divides 3. Every newly introduced foreign module can use fresh primes outside any specified finite forbidden set.

Consequently in these cases the strict-cap binary metabelian spectrum equals the arbitrary finite-target spectrum. The infinite hom-count sequences are exactly F(2^d) modulo M, F in (Z/M)[X], F(1)=1, by the image-count polynomial and its finite-rank truncation. For nilpotent targets the exact raw vector is ([n choose j]_2) for some n, as every Sylow 2-group is elementary abelian. That nilpotent statement requires no hypothesis on M beyond oddness.

The core result is a genuinely additive rank-local correction by scalar modules at a sign phase, and a fourth-root gate for rank two. It works even when the previous rank hom count is a nonunit. This closes all prime-power cases left by the good-component result, not merely the hom-count image. The general mixed residual case with inseparably linked different 2-power orders is not asserted here.

## 2. Scalar phase gates

The exact scalar reduction of the preceding note says that metabelian strict-cap binary targets have raw profiles

    n_j = sum_(S<=V, dim S=j) product_(chi: chi|_S!=0) u_chi,

for V a finite F_2-vector space and weights u_chi in K_res. Conversely each such set of weights is realized by a semidirect product W semidirect V with odd abelian scalar W, using CRT and Dirichlet. Thus we need only construct weighted subspace sums.

A linear form on V, when restricted along a map from C_2^j to V, is represented by a row vector in F_2^j. For t independent coordinate forms, put weight u on all their nonzero linear combinations. If the rows restricted to the source have rank r, the phase is

    u^(2^t-2^(t-r)).

Indeed there are 2^(t-r) linear combinations vanishing on the image, including the zero combination. At a modulus component where u=-1, and t=j, this equals -1 exactly when those j rows have full rank, and equals +1 otherwise. In particular it is +1 on every source of rank less than j. It realizes the sign of a binary determinant, without choosing a basis for the image subspace.

If u has order four, at source rank <=2 the same construction on three coordinate forms gives a sign -1 precisely when their rank is two: the exponents are 0,4,6 for r=0,1,2. On two coordinate forms, use u^2 as their common weight; it gives a sign -1 precisely at rank two. These phases all equal +1 at rank zero and one. At components where the order of u divides two, the three-form and u^2 two-form phases are all trivial at ranks <=2. The higher ranks are irrelevant until their own correction steps.

We can multiply any number of such phases by summing their scalar modules. Repeated linear forms simply receive the product of their weights. All phases are literal permitted finite groups, not formal signed subgroup counts; the signs describe their weights modulo the active modulus components.

## 3. A determinant selector for every rank j>=3

Start from an arbitrary old weighted scalar configuration on V_0 of dimension n_0. Its values at earlier ranks may already be fixed, and its hom counts may be zero divisors. We construct a new scalar configuration whose change at the desired rank is arbitrary, preserving the earlier ranks at every component where the chosen weight u has order dividing two.

Append B selector blocks, each of j independent coordinate forms Z_b=(z_(b,1),...,z_(b,j)), b=1,...,B. The old coordinate rows and all selector rows are called the main rows. For each b, each main row x not belonging to block b, and each (j-2)-element subset I of the rows of Z_b, append one separate auxiliary coordinate row y_(b,x,I), and add the determinant sign phase

    (-1)^det(x,y_(b,x,I),Z_(b,I)).

Here the determinant is the full-rank indicator of those j rows at source rank j, and the phase is implemented by the t=j all-combinations construction of Section 2 with weight u. Let A be the total number of auxiliary rows. No auxiliary row is a main row, and each appears in exactly one constraint. Finally, for an arbitrary chosen subset of selector blocks, add the toggle phase (-1)^det(Z_b) on that block, implemented in the same way.

At every rank <j, all phases are trivial at a sign component. At a component with u=1 they are trivial at all ranks. Append f additional unweighted coordinate rows so the total new dimension m=Bj+A+f is >=2J and is a multiple of ord_(M D_J)(2), with D_J=product_(r=1)^J(2^r-1). This padding is neutral on every raw rank <=J in the absence of the new phases: for a fixed old projected subspace of rank i, the rank-r graph lifts contribute [m choose r-i]_2 2^(i(m-r+i)); the positive-dimensional Gaussian counts vanish modulo M by raised-precision numerator divisibility, and 2^m=1 there. This is the neutral-padding argument already proved in the preceding note.

Now fix an active component where u=-1. At rank j, for fixed main row assignments, sum over all auxiliary rows. The sum of a determinant sign over y in F_2^j is 2^j if the other j-1 rows are dependent, and zero otherwise, by the orthogonality of a nonzero binary linear functional. In particular, if some Z_b is a full basis, the constraints for that b force every main row x outside b to lie in the span of every (j-2)-subset of that basis. Their intersection is zero: every basis coordinate is omitted from at least one subset. Hence all other main rows must be zero for a nonzero sum.

Conversely, if Z_b is a full basis and all other main rows are zero, every constraint determinant vanishes identically in its auxiliary row. For constraints belonging to b this follows from x=0. For constraints belonging to another selector, the j-2 included basis rows are zero, and j>=3 ensures that at least one zero row is included. Thus every auxiliary row is free. There can be no nonzero surviving contribution with two full selector blocks.

We calculate the raw rank-j difference between any toggle choice and the choice of no toggles without dividing by |GL_j(2)|. Partition the rank-j subspaces according to their exact set of full selector projections. The sector with no full selector is unaffected by any toggle. For a nonempty sector, fix one full selector b and use its projection as the chosen ordered basis of the source; every such subspace now has a unique graph matrix with the rows of Z_b the identity matrix. Sum over the remaining rows of this matrix. As just shown, the auxiliary sums kill every sector with at least two full selectors. In the sector with only b full, the only surviving main assignment has the old and all other selector rows zero. Its old scalar weight is therefore one. All A auxiliary and f extra dummy rows are free, giving exactly 2^(j(A+f)) weighted contribution. Toggling b changes this contribution by -2 times that unit. The sectors are disjoint, so if a of the B selectors are toggled then the exact change at the active component is

    delta n_j = -2 a 2^(j(A+f)) mod ell^k.

This is an additive pivot, not a hom-profile product. It requires no invertibility of any old n_j or h_j and no Gaussian division. It is valid at every component simultaneously where u has order two. At components where u has order one, the raw profile is unchanged. The earlier ranks at all these components are unchanged by neutral padding.

Choose B at least the product of active prime-power moduli minus one, and choose f by the neutrality rule. The baseline with no toggles is fixed. The displayed coefficient is a unit at every active component; CRT determines the number a in the range from zero to B which sets their target rank-j counts simultaneously. This proves the claimed rank-local correction for j>=3.

## 4. A fourth-root gated determinant for rank two

At rank two the above constraint cannot use j-2 selector rows: it would be independent of the selector and would undesirably force every main row zero even when its selector is zero. The following explicit fourth-root phase solves that problem.

For row vectors x,y,z in F_2^2 let [x,y] be their binary determinant, and put

    g(x,y,z) = 1[rank(x,y,z)=2]+[x,y]+[x,z]+[y,z] mod2.

Use the three-form phase with weight u of order four and the three two-form phases with weight u^2 to realize (-1)^g, as in Section 2. All these phases are trivial on rank-one sources. If z=0, the first two terms cancel and g=0. If z!=0, put a=[x,z], b=[y,z], c=[x,y]. The rank-two triple condition is a OR b, since z spans a line. Therefore g=c+ab and

    g(x,y,z)=[x+a z,y].

The map x->x+[x,z]z is an invertible linear transvection, its own inverse. Thus the sum over y of (-1)^g is exactly 4 if x=0 or z=0, and zero otherwise. This identity is over the integers and applies to any odd modulus after reduction.

Use B selectors of two rows each. For every b and every main row x not in b, append a separate auxiliary row y and the phase (-1)^g(x,y,z_(b,1)). For a full-rank selector, z_(b,1) is nonzero, so auxiliary orthogonality forces every other main row zero. For any other selector, its first row is then zero, so its constraints vanish identically, even when x is a row of the full selector. This is exactly the required replacement for the j>=3 constraints. Toggle a selector using its determinant sign from the two-form phase with weight u^2. The same raw graph-sector proof gives

    delta n_2 = -2 a 2^(2(A+f))

at every component where u has order four. At components where its order divides two all phases are trivial at ranks <=2. Rank one is preserved everywhere with order dividing four. Neutral padding and CRT choice of a give arbitrary n_2 at all active components simultaneously, preserving n_1 and the already fixed n_2 at inactive residual components. Higher ranks are subsequently corrected.

## 5. The residual prime 3 at rank two

If the reduction of K_res modulo ell has order two, then ell=3 because 2 has order two there. At a 3^k component a sign is available but a fourth root is not. Instead use an alternating bilinear form.

Let m be an arbitrarily large dimension, and B an alternating bilinear form over F_2 on F_2^m of even rank r. For each pair of coordinate basis forms whose matrix coefficient in B is one, assign the sign weight u to their three nonzero linear combinations. At rank one these phases are all trivial. At source rank two, for a pair of rows v,w, the sign is (-1)^B(v,w). The signed hom sums, evaluated as exact integers using the signs, are

    h_1=2^m,
    h_2=sum_(v,w) (-1)^B(v,w)=2^(2m-r).

The second equality follows from summing over w; only the 2^(m-r) vectors in the radical survive, each contributing 2^m. The signed raw subgroup counts are related by

    n_1=2^m-1,
    n_2=(2^(2m-r)-3*2^m+2)/6.

These are exact integer identities for the weighted sign model: each rank-two subgroup has six ordered bases, and the lower-rank image counts are 1 and 3. The actual scalar group has raw counts congruent to these integer signed counts modulo 3^k because each subgroup weight is congruent to its sign. Thus the division above occurs before reduction; it is not division by a nonunit modulo 3^k.

Choose m a sufficiently large multiple of ord_(3^(k+1))(2) and of the orders of 2 modulo all other residual components. Take r even, 0<=r<=m. As r varies, 2^(2m-r) runs through every unit congruent to 1 modulo 3 at precision 3^(k+1), because 4 generates that group. Explicitly 4=1+3 and binomial expansion gives v_3(4^(3^a)-1)=a+1 for all a>=0. For every desired n_2 modulo 3^k choose r to give 2^(2m-r)=1+6n_2 at that raised precision. This is attainable for m large. The resulting sign model has n_1=0 modulo 3^k and arbitrary n_2 modulo 3^k (the numerator difference is also even, so divisibility by 3^(k+1) implies divisibility by 6*3^k). At every other residual component where the chosen global weight has order at most two, all rank-one phases are trivial, and n_1=2^m-1 is zero there. We impose no condition on their n_2 yet.

To use this model as a correction to any old G with fixed rank one, take a direct product. The raw rank-two multiplication coefficient on the new n_2 is h_2(G), as in the triangular rank product formula of the preceding note; its n_1 is neutral. At modulus 3^k the coefficient is a unit for every G, since

    h_2(G)=1+3 n_1(G)+6 n_2(G)=1 mod3.

Thus arbitrary n_2 can be corrected while preserving n_1 at all residual components. Any other residual rank-two counts can be corrected subsequently by the fourth-root method. This proves the necessary local rank-two result for 3^k, including nonzero nonunit h_1.

## 6. Assemble all ranks and covered modulus components

First use the complete single cyclic source cap-one theorem (complete-restricted-cyclic-spectrum-agent23.md) at p=2 to realize the desired n_1 at the entire modulus M. The universal hom congruence is vacuous for p=2, h_1=1+n_1, and the construction is scalar with elementary complement. We may choose all foreign primes fresh.

Under the third condition of the theorem, if 3 is residual, use its global sign weight (order at most two at all residual components) and Section 5 to settle its n_2. For every remaining residual component choose a global u in K_2 with projection order four there and all residual orders at most four. Apply Section 4, treating all order-four projections of that weight as active simultaneously, prescribing the target n_2 also at any previously corrected active component. At all other residual components, including 3, it has no effect on ranks <=2. This settles rank two everywhere while retaining rank one. If J=1 skip this step.

For each j=3,...,J, use Section 3 with sign weights whose residual projections all have order at most two. The square of each previously chosen order-four weight has this property and is nontrivial at the corresponding component. Use the sign weight at 3 when needed. For each weight, prescribe n_j simultaneously at all its active components (including any already corrected ones); all inactive components and lower ranks stay fixed. Thus after rank J the entire residual vector is settled.

At good components apply the rank-local point-circuit correction theorem of the preceding note to the resulting scalar group W semidirect V with normal abelian kernel W and elementary quotient V. Its odd-order weights are coprime to the quotient order, so scalar modules suffice. It corrects every good component, preserving every residual raw count. The final group is metabelian with 2-exponent cap one and all permitted residue/foreign exclusion conditions.

If residual components are absent, this last theorem alone suffices. If their projected orders have common s>=2, the required global quarter-root weights exist by raising full-order elements to 2^(s-2), as observed in Section 1. If common s=1, the sole residual prime is 3, for which a global sign weight exists by taking the 2-primary part of 2 modulo M. This proves all asserted cases, including all odd prime-power moduli.

## 7. Verification and remaining scope

[BinarySelector23.lean](../sims/BinarySelector23.lean) checks five named declarations, including the complete finite fourth-root gate truth table, transvection involution, its Fourier sum, and initial 3-adic lifting arithmetic, under Lean 4.36.0-rc2 with standard axioms only. [check_binary_selector23.py](../sims/check_binary_selector23.py) independently verifies 1,536 higher-rank Fourier constraints, exact selector-sector sums for several multi-selector systems (some large integer sums), literal weighted subspace counts at ranks 2 and 3 (ambient dimension up to 7, including 11,811 rank-three subspaces), and every alternating-model rank-two residue through modulus 3^4. All passed locally. The general scalar group and sector arguments are analytic; this is partial formalization.

Together with the odd-prime result, every prime-power modulus has the unrestricted elementary rank spectrum for finite targets at strict exponent cap. For binary metabelian targets arbitrary mixed moduli with the stated root availability also have unrestricted raw profiles. The remaining binary issue is joint mixed residual components of different 2-power levels, when no quarter-root or sign weight can act at the smaller level without higher-order leakage into the others. The present proof does not assert such leakage can be ignored. Independent review and external priority pending; no new original count.
