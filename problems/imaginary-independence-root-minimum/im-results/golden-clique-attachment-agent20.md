# Maximum-clique-rooted attachment obstruction for the golden quartic

Agent20, 4 December 2026, Issue #587. **Candidate restricted theorem, exact solver-free certificate.** Let H be a finite simple graph, r=omega(H). Suppose H has a construction starting with a maximum clique K_r, then repeatedly adjoining a nonempty batch B of at most k new vertices such that the union of their neighbors in the previously constructed graph is contained in a clique. Arbitrary edges within B are permitted. Empty attaching cliques are permitted. Then:
* k=4: no H of order at most 27 has clique polynomial divisible by f(x)=1+3x^2+x^4.
* k=3: no H of order at most 41 has clique polynomial divisible by f.

Equivalently, for the independence polynomial of G=complement(H), the specified construction cannot realize i*phi, phi=(1+sqrt(5))/2, in these ranges. In particular every unrestricted improvement on the existing order-27 witness requires at least one batch of five or more in **every** such maximum-clique-rooted construction, not just a large local neighborhood defect. This does not exclude arbitrary order-22--26 graphs or alter the unrestricted candidate interval 22--27. Independent review and scoped external priority remain pending.

## 1. Exact additive identity and finite reduction

Write C_H(x)=sum over cliques U of x^|U|, including the empty clique. In an attachment B, let A_i be the old neighbors of new vertex i. Their union is contained in a clique S of size at most r. For each nonempty clique T of H[B], all old parts of a clique whose new part is exactly T are arbitrary subsets of the common old-neighbor set. Thus the exact increment of C_H is

    Delta_B = sum_{nonempty cliques T of H[B]} x^|T| (1+x)^|intersection_{i in T} A_i|.

Disconnected B may be split into its connected components (no edges between the components); the identity and the size/cost budget are additive. Hence it suffices to consider connected batches of size p<=k. Since each T plus its common neighbors is a clique, |T|+|intersection A_i|<=r. Pad S abstractly to r elements, put D_i=[r]\A_i and d_T=|union_{i in T} D_i|. In particular d_i=d_{i}>=1 and for every nonempty clique T

    max(|T|, max_{i in T} d_i) <= d_T <= min(r, sum_{i in T} d_i).

No independence of these interval choices is assumed; relaxing them to independent choices only enlarges the set of allowable increments. Put y=1+x. Work in A=Q[x]/(f), where y is invertible: 5/y=4-4x+x^2-x^3 (multiply by y to check). Divide the full identity by y^r. A witness would satisfy

    1 + sum_B V_B = 0,    V_B=sum_T x^|T| y^(-d_T),

and sum_B |B|=n-r. This is also an exact reduction to a finite integer combination of realizable integral atoms at fixed r: any multiset of actual neighbor-set profiles can be attached directly to the same K_r, with no interbatch edges, and each individual atom satisfies the maximum-clique condition. Thus replacing an arbitrary valid construction by a one-root star of batches preserves the polynomial and vertex number. This equivalence is useful for targeted integer searches for sharp restricted minima.

## 2. Rational separation for the four-vertex class

A linear functional L on A is specified by its four values in the basis (1,x,x^2,x^3). For fixed R>=r, define F_j(d)=L(x^j y^(-d)). For a connected labeled batch graph on p vertices, and any tuple 1<=d_i<=R, the following is a lower bound for L(V_B):

    sum_i F_1(d_i) +
    sum_{cliques T, |T|>=2} min_{max(|T|,max d_i)<=d<=min(R,sum d_i)} F_|T|(d).

An empty interval cannot occur in a realizable atom. Sorting the singleton deficits loses no cases since we enumerate all labeled connected graphs, not just one labeling per isomorphism class. If each such bound is strictly greater than -p*L(1)/m, then every nonempty collection of atoms with total cost at most m gives L(1+sum V_B)>0 (and the empty collection gives L(1)>0). Thus it cannot vanish.

The accompanying Python verifier uses exact arbitrary-precision integers. It calculates the residue numerator (5/y)^d by ring multiplication and multiplies F_j(d) by the common denominator 5^R. It enumerates all connected labeled graphs on p<=4 and nondecreasing singleton deficits, computes interval minima by integer comparison, and checks that m*lower+p*L(1) is strictly positive in this common scale. The table of fixed integer L-vectors (L(1)=10^6) is in the script. It covers r=4,...,13 individually with R=r and m=27-r, and all 14<=r<=27 together with R=27,m=13. For r<=3 the polynomial degree is below four; irreducibility of f follows since i*phi generates the degree-four field Q(i,sqrt(5)) (its square gives sqrt(5), then dividing by phi gives i). A complete initial clique alone never vanishes at i*phi. This proves the first assertion.

## 3. Stronger three-vertex theorem

The same relaxed certificates cover r=4,...,11 with m=41-r, and 14<=r<=41 together with R=41,m=27. The two central cases r=12,13 require exact discreteness. Use the integral, unnormalized atom Delta_B (basis 1,x,x^2,x^3), and an integer functional w. For all connected one-, two-, three-vertex atoms of cost c, the checker proves s=w(Delta_B)+cT>=0. Here T is an integer; it is unrelated to the clique-subset notation above. Let Y=w(y^r). Any zero-residue graph of total cost M satisfies sum s=M*T-Y.

For r=12 use w=(2393154,-308223,-959523,237054), T=2870720, Y=83144730. The minimum positive atom slack is 152700. At m=29, m*T-Y=106150, strictly between zero and the minimum positive slack, and less than T. Thus smaller M give a negative budget, while M=m cannot be a sum of zero and positive atom slacks. For r=13 use w=(9553878,2375190,-3879603,-906114), T=14984785, Y=419279640, minimum positive slack 528750; the budget for m=28 is 294340 and has the same properties.

The enumeration is complete: one vertex has neighbor count a<=r-1. An adjacent pair has counts a,b<=r-1, common count max(0,a+b-r)<=c<=min(a,b,r-2), giving x*y^a+x*y^b+x^2*y^c. Nonadjacent pairs split. A connected triple is a path or triangle. Pad to r old vertices and enumerate all eight Venn-region populations of its three neighbor sets (weak compositions of r into eight parts). For the path, the atom is the sum of three singleton terms and two adjacent-pair terms; for the triangle add the third pair and triple terms. Keep only profiles with all clique bounds. Enumerating all populations, rather than only intersection counts satisfying separate intervals, supplies the exact slack minima. There are 6,362 and 9,510 distinct (cost,residue) atoms at r=12 and 13, respectively. No relaxation feasibility is asserted as graph existence.

## 4. Replay and scope

Run `python3 sims/golden_clique_attach_agent20.py` from the problem directory (standard library only). Local replay on 4 December 2026: PASS, 1,353,053 relaxed connected-shape/deficit cases, plus the 6,362 and 9,510 distinct exact integral atoms. Every separation inequality is checked strictly with integers; the discovery LP is not a dependency, and no numerical feasibility assertion is used in the theorem.

The result is distinct from the existing maximum-clique-ending bounded-missing-edge elimination theorem: a two-vertex attachment can have arbitrary incomparable large old-neighbor sets, so a later neighborhood can have arbitrarily many missing edges. Conversely, a bound on the number of missing edges alone does not ensure a small batch whose old-neighbor union is a clique. The root condition is essential: a construction from an arbitrary smaller clique is not certified. The unrestricted original is still open; a sharp minimum for either attachment class, larger batches, and whether the residual order-22 geometries can admit such a decomposition are further questions. No new complete original-problem count.
