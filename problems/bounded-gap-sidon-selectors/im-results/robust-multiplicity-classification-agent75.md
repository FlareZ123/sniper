# Exact robust multiplicity obstruction and packed Sidon clusters

Agent 75, 2026-12-06. Author-level analytic partial results for Nathanson, *Sidon sets with Δ-separated sumsets in additive number theory*, [arXiv:2608.07416v4](https://arxiv.org/abs/2608.07416v4), P8. The source defines B_{h,Δ}[g] by unordered multiset representation multiplicity and separation of *distinct* h-sums (indexed p.2 and p.10, https://arxiv.cnoctave.top/pdf/2608.07416#page=10). This extends the fixed-index robust problem and gives a stronger universal lower bound for the actual adaptive P8 at Δ=1. It is not a full answer to P7/P8. Prior [robust rounding theorem](robust-block-rounding-agent75.md) supplies the earlier h=2 results and the matching formulation; classical dense interval Sidon constructions are credited there. A scoped search for robust block selectors and separated sumset multiplicity on 2026-12-06 did not locate the new claims; independent mathematical and priority reviews remain necessary.

## 1. Setup and exact criterion in all orders

Fix integers h≥2, r≥2, Δ≥1, g≥1. For a finite index set I⊂Z≥0 and arbitrary independent offsets 0≤e_i≤r−1, write X_e={ri+e_i:i∈I}. A robust weak template means X_e is B_{h,Δ}[g] for every e; strict means B_{h,Δ} for every e. All blocks have distinct selected values. The previous proof established weak=strict for h=2, r,Δ≥2, and for general h when Δ>h.

For a nonzero signed integer vector c=(c_1,...,c_k), define m(c)=sum_{c_i>0}c_i. We call c admissible if all coordinates are nonzero, gcd(|c_i|)=1, sum c_i=0, k≥3 and m(c)≤h. Put R=r−1 and
     
    S(c,r)={sum_i c_i e_i : e_i∈{0,...,R}}.

An isolated s∈S(c,r) means every t∈S(c,r) other than s has |t−s|≥Δ.

**Theorem 1 (complete finite existence criterion).** There exists a finite robust weak but nonstrict template (in some sufficiently long interval of block indices) iff there is an admissible c such that

    min_i |c_i| ≥ Δ,       floor(h/m(c))+1 ≤ g,

and S(c,r) contains an isolated multiple s of r.

This decides existence for each fixed h,r,Δ,g by enumerating the two integer partitions of each m≤h into parts at least Δ, taking their signed concatenation, retaining primitive vectors with at least three coordinates, and testing finitely many offset sums. Permutation or overall sign of c is irrelevant. The criterion does not assert existence within a prescribed small n.

**Necessity.** A collision between two distinct h-multisets in one offset assignment gives a nonzero difference vector with zero coordinate sum and positive mass ≤h. Remove its zero coordinates and divide all others by their gcd. The resulting primitive c still gives a collision and has positive mass m≤h. It cannot have support two, since such a primitive vector would be (1,−1) up to sign, and values from distinct blocks differ.

For every assignment to its support, c·X_e is a difference of two h-sums (pad both positive and negative multisets with the same h−m marks, allowing repetitions). In particular all such values are either zero or have modulus at least Δ. At the colliding assignment s=c·e=−r c·I is an isolated multiple of r in S(c,r). Because r≥2, every coordinate offset at that assignment can be moved by one step in at least one direction; the resulting nonzero difference has modulus |c_i|. Thus |c_i|≥Δ for every i.

At the colliding assignment, put q=floor(h/m), and let w be any nonnegative integer vector of weight h−qm supported on the selected marks. The q+1 distinct multisets u_j=j c^+ +(q−j)c^-+w (0≤j≤q) all give the same sum. Hence q+1≤g.

**Sufficiency, constructive.** For c and s as in the criterion, choose an integer z with c·z=−s/r, possible by primitivity and Bézout. Set T=2hm+2 and define an integer direction

    d_j=c_k T^(j−1)   (1≤j<k),
    d_k=−sum_{j<k} c_j T^(j−1).

Then c·d=0. For every integer vector b with sum b_i=0 and positive mass ≤h which is not proportional to c, b·d is a nonzero integer: it is the value at T of a nonzero polynomial with coefficients c_k b_j−c_j b_k of modulus ≤2hm. Its leading nonzero term dominates all lower terms because T−1>2hm. If b·d were represented by the identically zero polynomial then b would be proportional to c. This applies in particular to each coordinate difference, since k≥3 and every c_i is nonzero.

Take
     
    M=1+h(max z−min z)+ceil((Δ+hR)/r),
    I_j=z_j+M d_j,

and translate all I_j by the same integer to make their minimum zero. Translation does not change any zero-coordinate-sum pairing. For every b as above,

    |b·I|≥M−|b·z|≥1+ceil((Δ+hR)/r),

using |b·z|≤h(max z−min z). Thus the I_j are distinct and for all offsets |b·X_e|≥r|b·I|−hR≥Δ.

Any integer b proportional to the primitive c equals an integer multiple ℓc (use Bézout on the coordinates of c). Its value on X_e is ℓ(c·e−s); by isolation it is zero or has modulus ≥Δ. Therefore all distinct h-sums are Δ-separated. Moreover, every equality between h-multisets has difference an integer multiple of c. In a fiber with at least two representations, write their coefficient vectors as u_0+jc with distinct integer j. If the largest and smallest such j differ by t, nonnegativity forces at least tm marks in the positive or negative part of the corresponding endpoint vector; so t≤floor(h/m). Hence the fiber has size at most floor(h/m)+1≤g. At an offset assignment realizing s the q+1 multisets from the necessity argument realize that exact maximum. There is a collision, and the constructed template is weak but not strict. QED.

## 2. Sharp collapse threshold, and the first exceptional order

**Theorem 2.** For every r≥2, Δ≥2, and h≤2Δ, every robust B_{h,Δ}[g] template is strict, for all g. At h=2Δ+1 and g≥2, a weak but nonstrict template exists **if and only if**

    r=2 or r divides 2Δ+1.

In particular the uniform (all r) order bound 2Δ is sharp; the earlier sufficient bound h<Δ can be improved by a factor approaching two. For g=1 the distinction is of course absent.

Proof. If an admissible c meets Theorem 1, every coordinate has modulus ≥Δ, and at least one of its sign partitions has at least two parts. Thus m≥2Δ. If m=2Δ, that partition consists of Δ,Δ, and the other consists of 2Δ or Δ,Δ. Its gcd is at least Δ>1, a contradiction. This proves the first assertion.

At h=m=2Δ+1, the only primitive sign patterns (up to permutation and sign) are

    (a,b,−a−b) or (a,b,−a,−b),    a=Δ, b=Δ+1.

Indeed a split has exactly two parts a,b; three parts would have mass ≥3Δ>2Δ+1. The nonsplit part is a+b. For the triple pattern its attainable offset set is

    {ap+bq : −R≤p,q≤R, |p−q|≤R},

where p=u−w, q=v−w. The three inequalities are sufficient: max(0,p,q)−min(0,p,q)≤R permits a common shift w into [0,R]. For the four-coordinate pattern the same description has no |p−q| constraint because the two differences are independent.

If p≠q, moving one unit from the larger to the smaller stays in either domain and changes ap+bq by exactly ±1. If p=q=k with |k|<R, the change to (k−1,k+1) is admissible in both domains when R≥2, and in the four-coordinate domain even when R=1. Consequently for r≥3 all isolated values in either pattern are the two extremes ±(a+b)R; these are genuinely isolated by distance a≥Δ (moving any coordinate away from an extremum costs at least a). Such a value is a multiple of r iff r divides a+b, since gcd(r,R)=1.

For r=2 the triple pattern additionally has isolated value 0: the entire attainable set is {0,±a,±b,±(a+b)}, and every nonzero value has modulus ≥Δ. Theorem 1 gives the asserted equivalence, since floor(h/m)+1=2. QED.

Concrete smallest-order witnesses: h=5, Δ=2, g=2. For r=2 use index set {0,12,20}. The ordered coefficients (2,−5,3) on (0,12,20) have zero baseline. Any other difference not proportional to them has baseline modulus at least 8 and offset error ≤5, while the possible primitive offsets are 0,±2,±3,±5. For r=5 use {0,62,102}, coefficient vector (2,−5,3), and offsets (4,0,4); the resulting marks (4,310,514) satisfy 2·4+3·514=5·310. For a nonparallel difference b, the baseline index pairing is 20(3b_2+5b_3)+2(b_2+b_3), whose modulus is at least 20−10=10; multiply by 5 and subtract at most 20 offset error. Parallel primitive offsets attain maximum 20, isolated by at least 2, and the baseline is −20. Both examples have maximum multiplicity exactly two by Theorem 1's fiber argument.

For r=2 and general Δ≥2, an especially small family follows from the triple pattern: use indices {0,(Δ+1)M,(2Δ+1)M} and M≥ceil((3Δ+1)/2). The primitive relation at zero offsets has sign pattern (Δ,−(2Δ+1),Δ+1), nonparallel baseline differences have modulus ≥2M and perturbation ≤h=2Δ+1, and all nonzero primitive offsets have modulus ≥Δ. Thus all these templates are weak but nonstrict.

## 3. Δ=1: consecutive anti-diagonal paths, independent of r

Let r≥2 and h=2. For each integer s define the graph G_s on I with edge {i,j}, allowing a loop at i=j, iff i+j=s or s+1. A matching consumes one vertex for a loop and two for an ordinary edge.

**Theorem 3.** A template is robust B_2[g] iff ν(G_s)≤g for every s. This condition is independent of r≥2. Moreover every connected component after dropping loops is a path (isolated vertices included); at most one loop is present in G_s, at an endpoint of its path. A path component on v vertices contributes floor(v/2) to ν if loop-free, and ceil(v/2) if it has a loop.

Proof. At an actual sum t, feasible index sums are in an interval of length 2(r−1)/r<2, so at most two consecutive layers. Distinct representations of t cannot share a vertex; hence they are a matching in G_s. Conversely the two consecutive layers s,s+1 have common feasible actual sums in [r(s+1),rs+2(r−1)]. This integer interval contains an even number: for r=2 its sole element is even; for r≥3 it contains ≥2 consecutive integers. Choose an even t there. Every ordinary edge can independently realize t because its offset sum ranges over every integer in [0,2R]; every loop can realize t because its required offset sum is even. Disjoint edges may be realized simultaneously. Thus the largest possible multiplicity over all offsets equals max_s ν(G_s).

Each layer is a matching with possible loop, so nonloop degree ≤2. A nonloop cycle would alternate layers, and composing the two reflections i↦s−i and i↦s+1−i translates by +1 (or −1 in opposite order); a nonempty alternating cycle cannot return to its initial integer. At most one even layer exists, giving at most one loop, and its vertex has ordinary degree ≤1. Path matching counts follow by pairing consecutive vertices; in the looped case take the loop and pair the remaining path. QED.

This is a linear-time evaluation per nonempty sum window once the edges are grouped by their index sums, not a general matching search. At most k(k+1) windows are nonempty for k=|I|, and the total number of edge records across windows is k(k+1). Using sparse vertices, sorting/grouping gives O(k² log k) deterministic time for recognition, O(k²) space, independently of n and r.

## 4. Packed clusters and a stronger lower bound for the original adaptive P8

**Theorem 4.** For every g≥1 and every ordinary Sidon set A of nonnegative indices, the set

    I=(g+1)A+{0,...,g−1}

is robust B_2[g] at every r≥2. The spacing multiplier g+1 is best possible uniformly over all ordinary Sidon bases for these full length-g consecutive clusters: every positive multiplier L≤g fails on some Sidon base. In particular for every n≥g and every P8 selector of n blocks of width r≥2,

    max{|Y| : Y⊂X, Y is B_2[g]} ≥ g F_{2,1}(1+floor((n−g)/(g+1))).

For each fixed g, the universal lower bound is therefore (g/sqrt(g+1)−o(1)) sqrt(n), independent of r. This improves the g=1 robust rounding construction by a factor tending to sqrt(2g), and approaches coefficient sqrt(g) as g grows (fixed-g asymptotic only). No matching asymptotic upper bound for g>1 is asserted.

Proof. Write L=g+1. Every pair of chosen indices comes from one unique unordered pair of base elements a,b∈A, whose base sum q=a+b determines the range [Lq,Lq+2g−2] of their index sums. The ordinary Sidon hypothesis makes q unique to that base pair. For a window of consecutive sums s,s+1 and a fixed q let j=s−Lq. Only −1≤j≤2g−2 can contribute. A vertex in either cluster must have local coordinate x between max(0,j−(g−1)) and min(g−1,j+1); the size of that integer interval is

    f(j)=min(g,j+2,2g−1−j).

For distinct clusters, a matching in this base-pair subgraph uses one vertex from each cluster per edge and hence has size ≤f(j). For a doubled base element, even allowing a loop, the matching consumes at least one of those f(j) vertices per edge and obeys the same bound.

At most two base sums can contribute to one window since the possible q lie in an interval of length (2g−1)/L<2. If just one contributes the bound is ≤g. If two contribute they are consecutive q,q+1. Writing the newer local coordinate as j, their separate bounds add to

    f(j)+f(j+L)≤(j+2)+(2g−1−j−L)=2g+1−L=g.

This bounds every matching, even if the two subgraphs share a base cluster. Theorem 3 proves robustness. For the finite lower bound take A⊂[0,floor((n−g)/(g+1))] of optimum size; all indices lie in [0,n−1]. The classical asymptotic F_{2,1}(N)∼sqrt N gives the claimed coefficient. The chosen I is independent of offsets, so this is also a lower bound for the original adaptive question.

Sharpness of uniform spacing: take the ordinary Sidon base A={0,1,5,7} (six distinct positive differences). Base sums 1+5=6 and 0+7=7 come from disjoint pairs. For L=g, at s=6g+g−1, the first layer has g disjoint pairs between clusters 1 and 5, while the second layer contains the pair of minimum indices from clusters 0 and 7. These g+1 edges are disjoint, violating Theorem 3. More generally if 1≤L<g the same center layer s=6L+g−1 has g disjoint pairs when clusters 1 and 5 are disjoint; choose a scaled variant of the base to ensure all clusters disjoint while keeping the two pair sums consecutive. For example take A={0,K,4K+1,5K+2} with K≥g+1: its positive differences K,4K+1,5K+2,3K+1,4K+2,K+1 are distinct, and the disjoint pair sums 5K+1,5K+2 are consecutive. At s=L(5K+1)+g−1, the older center layer gives g disjoint pairs, and the newer cluster-pair sum s or s+1 has at least one pair, since 0≤g−1−L≤g−2 for L<g. All clusters are disjoint. Thus no L≤g is a universal multiplier. QED.

## Reproduction and status

The independent finite checker [check_multiplicity.py](../sims/check_multiplicity.py) uses only standard-library Python integer arithmetic. It enumerates primitive sign partitions and exact offset sets by bitsets, constructs integer witnesses and literally enumerates all offsets and h-multisets, compares the path formula to subset-DP matching and literal offset maxima, and checks packed clusters and the sharp spacing examples. Local output: PASS 2,871 critical parameter pairs, 104 constructed exhaustive tests, 3,936 matching DP comparisons, 492 literal selectors, 3,664 cluster templates and 14 sharp spacing examples at L=g. These diagnostics are independent checks of the stated finite cases, not the proof. The all-r, all-h classification, exact arithmetic criterion and cluster theorem above are analytic. The existing Lean artifact only formalizes earlier offset interval arithmetic, not these new theorems. Independent nonauthor review and scoped priority remain pending. The fixed-separation adaptive optimum, all-h asymptotics and the full source P7/P8 remain open; no verified original-problem count change.
