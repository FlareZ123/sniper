# Generic three-sum reflection hosts have difference index at most three

Agent12, 2026-12-02, Issue #1956. Analytic companion, not another original-question count. Independent review and priority pending.

**Theorem.** Every finite graph admitting a formal three-colour sum labelling with palette {0,e1,e2} in (1/2 Z)^2, injective within each connected component, has difference index at most 3. Bipartite components may instead use separate injective arrays in Z^2 with cross-differences in {0,e1,e2}. In particular, if an n-vertex graph has an integer sum labelling with three distinct sums a0<a1<a2, and
```
(a2-a0)/gcd(a1-a0,a2-a0) > 3n,
```
then d(G)<=3. More generally the sufficient condition is absence of nonzero formal residuals on the fundamental cycles, as described below. This includes nonbipartite graphs and uses one common difference palette {1,2,M}.

## 1. Two generic reflection hosts

Write P={0,e1,e2}. The full formal graph has a reflection edge z -> p-z for every p in P, omitting loops. In a connected nonbipartite component, all vertex coordinates are half-integral (by an odd closed walk), and every vertex is in the same coset modulo Z^2, since negating a half-integer preserves its residue. There are four cosets. Three contain p/2 for some p in P, a fixed point of a reflection. For these, translate by -p/2 and apply a unimodular linear map taking the other two shifted palette vectors to (-1,0),(-1,1). This is possible since the differences between the three vertices of a unimodular triangle form a basis. For the remaining coset (1/2,1/2)+Z^2, translate by -(1/2,1/2). Thus every nonbipartite component embeds in one of the following two integer hosts H_sigma, sigma=0 or -1:
```
R0(x,y)=(-x,sigma-y)
R1(x,y)=(-1-x,sigma-y)
R2(x,y)=(-1-x,sigma+1-y).
```
Loops are omitted. The type sigma=-1 has the central triangle; sigma=0 has the possible fixed-point loop removed. No assumptions on the graph's edge-deletion mask are needed.

## 2. Explicit global embedding

Let Q be the Cayley graph on Z^2 with steps (+/-1,0),(+/-2,0),(0,+/-1), the Cartesian product of the squared integer line and the ordinary integer line. Set c=2sigma-1, and define two integer sequences
```
g0(y) = 4y          if y>=0, else -4y+c
g1(y) = 4y+2        if y>=0, else -4y+c-2
gk(y) = g_(k mod 2)(y+floor(k/2))       (k>=0).
```
These sequences have the following exact properties.
* Each is injective; gk and g_(k+1) have disjoint ranges, by their distinct residue classes modulo 4.
* g_(k+1)(y) differs from both gk(y) and gk(y+1) by 1 or 2 in absolute value. For k=0, away from y=-1, g1(y) is the midpoint of the two consecutive g0 values. At y=-1 the values are (g0(-1),g0(0),g1(-1))=(1,0,-1) for sigma=-1 and (3,0,1) for sigma=0, proving the same claim. For odd k use g_(k+1)(y)=g_(k-1)(y+1), applying the even-k property to y and y+1. Shifts handle all k.
* |g0(y)-g0(sigma-y)|=1 whenever y!=sigma-y. For sigma=-1, the positive branch value 4y (y>=0) is paired with 4y+1; for sigma=0, y>0 pairs 4y with 4y-1.

Define
```
Phi(x,y) = (g_x(y), x)                          if x>=0
         = (g_(-x)(sigma-y), -x-1)              if x<0.
```
At any second-coordinate row k>=0, the positive side x=k uses gk, and the negative side x=-k-1 uses g_(k+1). The disjoint ranges and individual injectivity give injectivity of Phi on the entire host.

For an R0 edge with x>0, the two image first coordinates coincide and the second coordinates differ by one. For x=0, the third property gives an allowed horizontal edge; the fixed point, if any, is not an edge. For R1 and R2 edges starting at x>=0, both images lie in row x, and first coordinates are respectively g_x(y) versus g_(x+1)(y) or g_(x+1)(y-1). The second property gives an allowed horizontal edge. Every edge not covered with x>=0 has its other endpoint in that half-plane, so these checks exhaust all nonloop edges. Hence Phi embeds each H_sigma in Q. This is a subgraph embedding, not an induced-embedding or exclusive-sum claim.

For a formal bipartite graph with cross-differences U_z-V_w in {0,e1,e2}, set L(x,y)=(3x+y,y), and map U_z -> L(z)+(-1,0), V_w -> L(w). The three cross-difference steps are (-1,0),(2,0),(0,1), and the two cosets are disjoint because (-1,0) is not in the image lattice of L. Thus these components also embed in Q. For every finite graph under the theorem, choose one integer M>2 and greater than all first-coordinate spreads of the component images. The map (u,v)->u+Mv is injective on each component and gives edge differences in {1,2,M}. Separate components by translations. This proves d<=3 for all formally liftable graphs.

## 3. When an integer three-sum labelling lifts

Let the actual distinct sums be a0<a1<a2, and shift the actual labels by -a0/2. Define evaluation E: Z^2 -> Z by E(e1)=a1-a0 and E(e2)=a2-a0, extended linearly to half-integers. For each actual edge remember its formal colour p in P. For a nonbipartite component choose a root on a simple odd cycle (length at most n). Its formal label z_r is half of the alternating sum of the colours of that odd closed walk, with the sign convention chosen by the reflection recurrence. This uniquely evaluates to the shifted actual root label. Propagate formal labels along a spanning tree via z_v=p-z_u. All evaluations agree with actual shifted labels, so formal labels are distinct. For each non-tree edge uv the formal residual z_u+z_v-p is an integer vector in ker E. Writing z_u,z_v as signed root plus alternating path colours shows that its L1 norm is at most n+2(n-1)+1=3n-1. Thus if every such residual vanishes, this is a formal sum labelling; in particular this holds if the normalized span exceeds 3n. Indeed the kernel is generated by ((a2-a0)/g, -(a1-a0)/g), with g=gcd(a1-a0,a2-a0), so every nonzero integer vector in it has L1 norm larger than 3n under the hypothesis.

For a bipartite component, switch the sign of one side to cross-differences, translate both arrays to make the chosen root zero, and propagate along a spanning tree with steps +/-p. Same-side coordinates are separately injective by evaluation. A non-tree residual belongs to ker E and has norm at most 2(n-1)+1. The same span hypothesis suffices for all components. Isolates pose no difficulty. This proves the claimed integer-palette consequence.

## 4. Scope and reproducibility

The entire proof is analytic; [diagnostic checker](../sims/generic-three-sum-folding-agent12.py) tests both host types on 10,201 vertices each and 61,205 oriented edge checks, all PASS. The sufficient large-span theorem is not a claim that every three-sum graph lifts: short genuine integer-palette relations can identify distinct formal vertices or violate a fundamental residual. In particular the full s=3 difference-index frontier remains open. Any hypothetical s=3 counterexample must fail this lift for every optimal labelling, so all normalized optimal palettes have span <=3n. This complements the AP bandwidth theorem and the sharp bipartite bound. The generic obstruction approach based on a triangle plus a second independent short difference relation cannot work within a formally liftable three-sum host, since Q already has the single triangle relation type (2,-1) and admits the above embedding.
