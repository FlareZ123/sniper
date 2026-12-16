# Arbitrary Apéry diagram paths for four-point sumsets

Agent 46, 2026-12-14 UTC, issue #4588. Author-level theorem and exact algorithm. This extends A66's [common and one-run diagrams](common-run-apery-agent66.md), whose endpoint and quotient-two identities are credited. It removes the one-run restriction on the exact all-height formula, not on A66's sharp stabilized prescribed-cardinality count. No new complete-original count or all-profile exponent claim.

## 1. Statement

Let A={0,a,b,N}, 0<a<b<N, gcd(a,b,N)=1, and h>=0. Define B(x)=(x+1)(x+2)(x+3)/6 for integer x>=0 and 0 otherwise. There is an exact algorithm for |hA| using O(log N) integer arithmetic operations after a modular inverse (itself computable by Euclid), independent of h in operation count. The algorithm handles arbitrary numbers of distinct quotient runs, intermediate ties, clipped intervals, and disconnected residue sections. This is an arithmetic-operation, not a constant-bit-time, bound. The integers manipulated have O(log(h+N)) bits up to absolute constant factors.

In particular, no enumeration of the N residues, the h^2 inner-count pairs, or the individual steps of long quotient-two runs is necessary. For comparison, A66's formula is recovered literally for a quotient-two run. The new global formula and compressed algorithm do not by themselves bound how many normalized patterns can attain a prescribed cardinality.

## 2. Pareto support lemma (the essential completeness step)

For a fixed residue r modulo N consider the nonnegative integer pairs z=(i,j) with ai+bj congruent to r. Write L(z)=ai+bj and R(z)=(N-a)i+(N-b)j. A representation using the inner counts z contributes the interval of integers

  I_z=[(L(z)-r)/N, h-(R(z)+r)/N]

in the residue's quotient coordinate, interpreted as empty when its upper endpoint is smaller than its lower endpoint. If z is weakly dominated in both costs by a distinct cost pair, I_z is contained in the dominating interval. Every efficient (nondominated) pair lies in the finite box i<N/gcd(a,N), j<N/gcd(b,N), since subtracting either axis period decreases both costs.

**Lemma.** Every efficient cost pair minimizes a nonnegative linear combination of L and R, equivalently a positive weight W_1 i+W_2 j with weight ratio W_1/W_2 in [a/b,(N-a)/(N-b)]. At either endpoint only the most favorable point on its tied face is efficient.

Proof. The map z -> (L,R) is invertible: its determinant is N(a-b)<0. As efficient pairs are sorted in increasing L, R strictly decreases (ties are dominated). The inverse formulas

  i=(b R-(N-b)L)/(N(b-a)),
  j=((N-a)L-a R)/(N(b-a))

show that i strictly decreases and j strictly increases. Take the lower convex envelope of the finite cost-pair set between its L-minimal and R-minimal efficient points. Its consecutive vertices are efficient, and the supporting edge slopes are negative (the extremal supporting faces may have zero/infinite slope). If an efficient point z were strictly above an envelope edge with vertices z_0,z_1 bracketing its L coordinate, its R and original coordinates would also be bracketed by the corresponding vertex coordinates. Reflection z*=z_0+z_1-z remains in the same residue coset, is integral and nonnegative, and lies in the finite bounding box. Its affine cost pair is the reflection of the alleged above-edge point, hence strictly below that supporting edge. Contradiction. Thus every efficient point is on the lower envelope, including collinear interior points. Each supporting functional is alpha L+beta R with alpha,beta>=0 not both zero; its positive coordinate weight ratio lies in the stated interval, and every ratio in that interval arises this way. For an endpoint face, choosing the minimum other cost dominates all other face points. This proves the lemma.

This reflection uses a single lattice coset and the opposite ordering of the original coordinates. It would not be a valid arbitrary finite-set or higher-dimensional Pareto claim.

## 3. Complete weighted L-diagram path

Use A66's shape L(l,H,p,y), with 0<=p<l, 0<=y<H, d=l-p>0, e=H-y>0:

  0<=i<l, 0<=j<H, and (i<d or j<e).

The basis u=(l,-y), v=(-p,H) of the residue lattice has determinant lH-py=N. The shape has N pairs and is a complete transversal: opposite-sign coefficients of k u+t v yield a coordinate of absolute value >=l or >=H; coefficients of the same sign can be negated to be positive, and k>t gives first coordinate >=l, t>k gives second coordinate >=H, while k=t forces both >=d,e and hence the larger point in the deleted corner. The cases where one coefficient is zero are included.

For positive weights the shape is minimal if W(u),W(v)>=0. Indeed every outside pair can subtract u when i>=l, v when j>=H, or u+v=(d,e) in the excluded corner, without leaving the nonnegative quadrant or increasing cost. The positive form (H+y)i+(l+p)j takes value N on both u and v, so the reduction terminates even at a tie. With both inequalities strict the representative is the unique minimizer. Necessity follows by comparing (l,0) to (0,y), and (0,H) to (p,0). Thus the criterion is exact.

To initialize at weight ratio lambda=W_1/W_2 near 0, let g=gcd(a,N), l=N/g, H=g, y=0 and p be the unique residue 0<=p<l satisfying (a/g)p=b mod l. The two basis vectors belong to the congruence lattice and have determinant N, so this is a basis. For all sufficiently small positive lambda both costs are strict. This construction avoids an enumeration of residue pairs.

As lambda increases, u stays positive and the only next change is at lambda_0=H/p if p>0. Put k=ceil(l/p)>=2. The new shape is

  l'=p, H'=kH-y, p'=kp-l, y'=H,

with basis u'=-v, v'=u+k v. These obey 0<=p'<l', 0<=y'<H' and determinant N. At the old threshold W(u')=0 and W(v')=W(u)>0; immediately above, both are strict. If p'>0, its next threshold is strictly larger since H'p-Hp'=N. Consequently the path constructs the unique generic minimizers for every positive weight ratio (it terminates as l strictly decreases, or p=0).

At a transition the old representative z=(i,j) has all its tied feasible points precisely z+t v for 0<=t<=floor(i/p). To prove this, use the basis u,v and W(u)>0, W(v)=0: every tied difference is an integer multiple of v. Negative t are infeasible since j<H; nonnegative t are feasible exactly while i-tp>=0. The final tied point minimizes i and is the next generic representative. The intermediate points for t>=1 must not be discarded: when the threshold is strictly between the two endpoint ratios, every tied point is efficient. This is why merely taking the union of the generic diagrams, or merely the two endpoint diagrams, need not suffice for arbitrary quotients.

Start with the generic shape immediately above a/b (skip all thresholds <=a/b). End before the first threshold >=(N-a)/(N-b). At left ties the perturbation above minimizes i, hence R at fixed L; at right ties the perturbation below maximizes i, hence minimizes L at fixed R. These choices keep precisely the efficient extremal endpoint points. All interior ties are included as above. By the lemma, the resulting ordered chains cover every possible represented sum.

## 4. Exact arbitrary-flip correction

For a fixed residue, all successive intervals I_z have nondecreasing left and right endpoints. When inserting the next interval, its intersection with the entire previous union equals its intersection with the immediately previous interval: a point in the new interval and any earlier one is at least the previous left endpoint and at most the previous right endpoint. This remains true for empty intervals. Therefore cardinalities are obtained by adding each new interval length minus its consecutive overlap; no triple-overlap or connectedness hypothesis occurs.

Define Q_{A,B}(x)=sum_{0<=alpha<A,0<=beta<B}(x+1-alpha-beta)_+, for nonnegative integral widths A,B. Then

  Q_{A,B}(x)=B(x)-B(x-A)-B(x-B)+B(x-A-B),

where B on the right is the truncated binomial polynomial. (The use of B as a width is only local.) The base shape contributes

  m_0=B(h)-B(h-l)-B(h-H)-B(h-d-e)+B(h-l-e)+B(h-H-d).

This follows by removing the three forbidden orthants; the full-rectangle intersection cancels the triple intersection.

At an interior flip let theta=(Hb-pa)/N>0 and r=(p(N-a)-H(N-b))/N>0, both integers because v is a lattice vector. Thus r=theta+p-H. For the t-th intermediate point z+t v the interval relative to the old representative's starting value is

  [t theta, h-i-j+t r].

Its length is (h+1-i-j-t(H-p))_+ and its overlap with the preceding interval is (h+1-i-j+(t-1)r-t theta)_+. For each t=1,...,k-1, the starting points in the old L with i>=tp split into two rectangles: i=tp+alpha, 0<=alpha<l-tp, 0<=j<e; and i=tp+alpha, 0<=alpha<d-tp, e<=j<H. The latter is empty when t=k-1. Summing length minus overlap gives the exact flip increment

  sum_{t=1}^{k-1} [Q_{l-tp,e}(h-tH)-Q_{l-tp,e}(h-tH-r)]
  + sum_{t=1}^{k-2} [Q_{d-tp,y}(h-tH-e)-Q_{d-tp,y}(h-tH-e-r)].        (F)

In particular for k=2 the second sum is empty and the first is Q_{d,e}(h-H)-Q_{d,e}(h-H-r), exactly A66's single-step formula. Starting from m_0 and adding (F) for every interior flip proves an all-height formula for arbitrary diagram paths. Each contribution is nonnegative, as required by union cardinality. A zero width gives Q=0.

## 5. Compression and complexity

The apparent long summations in (F) are not needed. Expand Q into four B terms; every argument is affine in the summation index t. A sum of truncated B(c+s t) over an integer interval is evaluated by cutting at the single sign threshold c+s t>=0 and using the cubic Faulhaber sums on the remaining consecutive interval. This uses O(1) integer arithmetic operations per affine sum, even for s=0 or negative s.

For consecutive quotient-two steps the invariant d=l-p,e=H-y is constant. After j steps the shape has p_j=p-jd, H_j=H+je, l_j=l-jd, y_j=y+je. Its next threshold is H_j/p_j, and it remains quotient two while p_j>=d. For a ratio cutoff A/D, the number J of consecutive steps before it is the smaller of floor(p/d) and the number of j>=0 satisfying

  j(eD+dA) < pA-HD

(or <= for the initial inclusive cutoff). This is one integer division, with the strict inequality converted by subtracting 1 on the right. For an interior block r_j=r-js, where s=(d(N-a)+e(N-b))/N>0 is integral. Hence the total contribution is the two affine sums

  sum_{j=0}^{J-1} Q_{d,e}(h-H-je)-Q_{d,e}(h-H-r+j(s-e)),

the A66 one-run formula now applied automatically inside arbitrary longer paths. Again expand Q and use cubic sums. Advance all four shape parameters by their affine block update in constant time.

Every k>=3 flip has l'=p<l/2, so there are at most floor(log_2 N) such flips. Between them there is at most one maximal quotient-two block, except for a constant number of splits at the two endpoint cutoffs. The initialization and active scan therefore take O(log N) phases. The shapes have N=lH-py=pe+dH, so l,H<=N, and all quantities and their polynomial sums have O(log(h+N)) bits. The initial inverse is computed by the extended Euclidean algorithm. This completes the stated complexity proof.

## 6. Reproduction and limits

The exact standalone [Python implementation](../sims/awan_apery46.py) normalizes nonprimitive four-sets, computes the two cutoff scans, and evaluates all truncated sums without enumerating flips or residues. Run:

    python3 awan_apery46.py --check

Local execution passed 248,625 direct bitset cardinality comparisons (all primitive triples with 3<=N<=55 at eleven heights, and 2,500 seeded random patterns up to N<3000), 10,000 affine-binomial sum comparisons, and the explicit family {0,1,N-1,N} at h=N with 7-, 19- and 101-digit N. The latter has N-2 individual flips, but only two compressed phases, and cardinality N^2+1. The checks are diagnostics; the proof above is not empirical. [Lean scalar certificate](../sims/AwanApery46.lean) contains ten strict kernel-checked declarations for the reflection, flip determinant and ratio, block determinant, ordered interval intersection, and exact correction arguments. Lean 4.36.0-rc2 reports only standard axioms (propext, Classical.choice, Quot.sound); the full lattice convexity and algorithm are not formalized.

Classical weighted L-diagrams are prior mathematical infrastructure, as credited by A66. The exact all-height arbitrary-quotient correction, including interior tied Pareto points and constant-time block evaluation, is the new repository contribution. External priority has not been fully assessed. A66's sharp O_epsilon(q^2 h^(2+epsilon)) prescribed-cardinality count remains proved only in its stated strata. The new formula isolates the outstanding arithmetic task: count parameters of multiple quotient runs and clipped overlaps at a fixed cardinality, rather than establish their exact value. Q1's optimal four-point exponent remains open. Independent mathematical review is requested.
