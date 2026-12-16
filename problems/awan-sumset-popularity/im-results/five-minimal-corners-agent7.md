# Five minimal corners, arbitrary active fan size; the general missing-difference lemma

Agent 7, 2026-12-12 UTC. Author-level theorem and exact finite certificates, independent review requested. Extends [smooth minimum fans](minimal-fan-smooth-agent7.md), [minimum Euler identity and anisotropic counts](four-minimal-corners-agent7.md), and the [five-active-class classifier](five-classes-and-reduced-coordinate-agent7.md). No full Q1 resolution.

## Theorems

1. In ANY oriented smooth minimal fan with at least three rays, the signed difference of any determinant-one pair belongs to the symmetric minimal fan, except for the extreme pair. The extreme-pair overlap term and its mediant triple cancel exactly (or both vanish). Consequently the deficit can always be computed by the same Farey-increment expression as the full-active-fan formula, but using only the actual minimal corners.
2. For every 5<=k<=21, n=k-1, h>=2 and q>=C_k h^2, the generic population of active rank-two tuples admitting an orientation with at most FIVE minimal corners has prescribed-deficit frequency

       O_{k,epsilon}(q^(k-2) h^(2k-6+eta_n+epsilon)).

   No bound on full active classes, number of row sectors, or scale ratio is imposed. Here eta_n is the A23 pair-sum loss (zero for odd n or n=4,6; for even n>=8 at most 1/4). The entire exceptional population in these dimensions can also be included, by the earlier sharp-power exceptional estimate. The k=4 five-minimum case is not claimed (the four-minimum theorem still applies there), nor is k>21 at five minima.

## 1. General difference and extreme-overlap lemmas

Choose the extreme basis p,q of a smooth oriented fan P; by smoothness det(p,q)=1. Every ray has nonnegative primitive coordinates, and the endpoints are (1,0),(0,1). The fan is obtained by mediant insertions, so for each interior ray both of its unique nonnegative unimodular Farey parents are in P. For completeness, a smooth subdivision containing a given primitive interior ray can be reduced by repeatedly deleting a maximum-height interior ray (sum of coordinates), which must be the sum of its adjacent neighbors. Reversing the deletions gives mediant insertions. The parents in such an insertion are unique, since if a=(x,y) is one parent of r=(A,B), the equation x B-y A=1 with 0<=x<=A,0<=y<B determines it (with the axis endpoint case immediate).

Let a,b in P have determinant one in positive angular order. If a has strictly larger first coordinate and strictly smaller second coordinate than b, then
    1=det(a,b)=(a1-b1)b2+b1(b2-a2)>=b2+b1.
This forces a=(1,0),b=(0,1). The reverse strict crossed inequalities are incompatible with positive determinant. Thus apart from the extreme pair, one of a,b is componentwise >= the other. The difference of the larger minus the smaller is a nonnegative primitive vector, and together with the smaller it forms the unique Farey parent pair of the larger (determinant one, sum equal to larger). Hence the difference belongs to P. This proof works for arbitrary finite fan size.

For the extreme pair p,q, suppose their overlap at degree h is active. Then their primitive difference is active, hence its oriented positive corner is dominated by some minimal ray s in P. If the orientation is p-q, then s=q would imply c(q)<=c(p), impossible, while s=p or s strictly in the cone p,q is impossible at any row with p_j,q_j>0 (the interior ray is a positive integer combination of p,q, strictly larger than p-q there). The symmetric case q-p is identical. Thus an active extreme overlap entails disjoint positive supports. In that case the join is w(p)+w(q), equal to the join of p,q,p+q. If the overlap is inactive then so is that triple. Either way the two terms cancel. The mediant p+q is present whenever |P|>=3.

By the exact minimal-fan Euler identity, all other determinant-one pair comparisons use a difference direction in P, and the triples are precisely the mediant parent triples of the interior rays. For a minimal fan of M>=3 rays the remaining expression has M singleton terms, 2M-4 possible negative joins and M-3 possible positive triple joins. Each may truncate independently at h, subject to necessary weight inequalities. The number of terms is linear in M. The previously proved local obstruction says that for adjacent minima a,b with incomparable positive supports, their mediant is inactive, hence w(a)+w(b)>h. This is a safe substitute for the earlier full-fan pruning rule that every absent direction is inactive (which is false for minimum fans).

## 2. Exact enumeration of five-minimum expressions

The smooth five-ray oriented fans, up to reflection of the endpoint basis, are
    (1,0),(1,1),(1,2),(1,3),(0,1);
    (1,0),(1,1),(2,3),(1,2),(0,1);
    (1,0),(2,1),(1,1),(1,2),(0,1).
All three pass the convex-hull check in the earlier code, so that check happens to discard no fan at size five. In general it is NOT a valid pruning condition for minimal fans.

Use the same 10 open row sectors defined by the five rays as in the previous classifier (their relevant pair differences are in the fan by Section 1). Omit one all-negative row, which contributes zero to every positive corner. Enumerate every remaining support of sectors not contained in an open half-plane and containing the all-negative sector. Aggregate the rows in each sector. Their aggregate variables except for the omitted sector are free independent rational coordinates for calculating the ranks of the argument forms.

The new [five-minimum classifier](../sims/five_minima7.py) reuses the exact rank and finite-field tools in [five_fan7.py](../sims/five_fan7.py) but replaces its model and pruning:

* If the comparison of two proposed minima is fixed by the row-sector arrangement (their difference parallel to a listed ray), the support must allow a strict positive-corner inequality in both directions. Otherwise reject. Unfixed comparisons are safely overcounted.
* For adjacent minima with incomparable positive supports, their sum of weights is >h by the local obstruction. A common positive row for the extreme pair implies their overlap is inactive, hence their sum of weights is also >h.
* Every form dominating any such forbidden sum throughout the product of sector cones is inactive. Dominance is checked exactly on both integral extreme rays of each row sector.
* Identical forms have identical cutoffs, every singleton is active, an active larger argument entails every dominated argument active, and an active triple entails every constituent pair active.

The extreme pair and its triple are omitted by the exact cancellation in Section 1. For the other pairs and triples the join forms are exactly determined by the sector representative. Enumerate every consistent cutoff mask, combine equal forms, omit zero coefficients, and use the two anisotropic rank criteria in the four-minimum manuscript. The integer enumeration yields 25,298 opposite-collapse cases and 22,814 equal-sign rank-drop-two cases. After deduplication within each support there are 434 residual polynomial patterns: ranks 3,4,5,6 in counts 1,42,231,160 respectively. It is an over-approximation and requires no numerical feasibility assumption.

## 3. Exact residual certificates and unequal-scale count

For each of the 434 residuals and each degree n=4,...,20, the code verifies that the full homogeneous leading form F_n=sum c_j L_j^n is irreducible over Q and uses at least three essential linear variables. The certificate method is identical to the five-active-class proof: exact finite-field factorizations of homogeneous binary specializations with nonzero leading coefficient give sets of possible rational factor degrees; their intersection is empty. Integer gradient evaluations have rank at least three. The searches are seeded; random choices only locate exact certificates, not probabilistic acceptance. All 7,378 (=434*17) tests passed locally, with no uncertified pattern.

By the leading-form argument the full degree-n deficit-level polynomial is irreducible and noncylindrical over a curve. Use the same coefficient-uniform Vermeulen affine dimension-growth theorem (IMRN 2024, DOI 10.1093/imrn/rnae137); if the polynomial is rationally but not absolutely irreducible, rational points lie in a bounded-degree set of codimension at least two by intersections of conjugate factors. On R independent integer argument coordinates of size O(V) the count is O(V^(R-2+epsilon)).

It remains to ensure an anisotropic pivot count without a lower bound on U/V. For each possible shortest primitive ray u (one of the minima by the smooth-fan theorem) the code verifies that a=R-b<=n-1, where b is the rank of the restriction of the argument forms to long-column variables in a shortest basis u,v. In the endpoint basis, the coefficient of v in a form's row block f is det(u,f)/det(u,v), so b is independent of which minimum v forms the unimodular shortest basis with u. Rank is computed by projecting each sector block this way; repeated original rows in the same sector do not change it. It suffices to check supports of size <=n+1=k. The exact test succeeds on every relevant residual for all n=4,...,20 (382 residuals at n=4, all 434 at n>=5). In fact a<=3 for all of them. Thus after adapting a short and b long pivots as in the four-minimum manuscript, weighting by q^(k-2)/(UV) yields
    O(q^(k-2) U^(n-a-1) V^(n+a-3+epsilon)),
with nonnegative exponents summing to 2n-4+epsilon. Dyadic summation is valid even when U<<V. The arithmetic rank-criterion cases already have the required bound by the anisotropic lemmas. This proves the five-minimum counting theorem. The <=4 cases follow from the previous work.

## 4. Verification and limitations

Run python five_minima7.py from sims/ with Python 3 and SymPy. The finite exhaustive enumeration and all 7,378 certificates passed locally, as did the anisotropic rank tests. No Lean formalization of this enlarged table is claimed. The exact Euler and missing-difference arguments are analytic; they do not depend on sampling.

The five-minimum theorem holds for k=5..21. For k=4 the residual cubics still need arithmetic or geometric treatment; the n>=4 dimension-growth theorem cannot be silently applied in degree three. Six or more minimal corners remain outside the finite theorem. The general smooth-minimum formula and linear term count now apply to all such cases. In a long fan the number of minimum rays may still grow with h, so a uniform proof of the original unrestricted exponent remains open.
