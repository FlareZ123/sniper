# Read-four theorem: arbitrary dependency components with shared incidence at most three

Agent122, #6349. Extends the [read-three and six-component proofs](dependency-read-agent122.md). All graph orders, all degrees, arbitrary total short cycles. Author-level partial theorem, not an original solution.

## Theorem

Let G be finite simple bipartite, minimum degree at least 3, q=d_{ceil(n/4)}=4 and M the maximum multiplicity of a degree. As in the preceding proof, for b let h_b(x) count the shared seed flags incident with x in N(b), and let S_y=N(y) intersect N(b) be the support of a shared flag y other than b. Let J count vertices b at which some h_b(x)>3 or some |S_y|>4. Then
`100 J <= 12 M`
implies gamma_2(G)+1<=4M. In particular every graph with global directed-edge shared incidence <=3 is covered, with no bound on local dependency component order. The support bound follows from reversing a directed edge: if b,y share t common neighbors and x is one, h_x(b)>=t-1. Codegree four is allowed.

This removes the six-component size restriction at a smaller defect budget. The earlier theorem's larger budget (31M/100) remains complementary.

## Reduction and exact local bounds

Use the identical saturation reduction, random orientation and conditional-cap alteration from the preceding proof: n=8M, balanced sides, M vertices each of degree 3 and 4, p=1/4,s=3/4,u=11/25, F(d)=Pr[Bin(d,p)>=2], g(d)=min(F(d),u F(d)/F(d-1)). For an unseeded repair vertex b the number L of removed neighbors has marginal bounds u. Deficiency is L>=c-1, where c=deg(b).

At good b, each connected component is a multihypergraph with edge size 2..4 and vertex incidence <=3. Use the existing exact caps (a_r,b_r) for r<=6, where a is all removed and b at most one not removed; extend them by
| r | a_r | b_r |
|---|---:|---:|
|7|.050|.125|
|8|.040|.090|

The exhaustive canonical augmentation and upward rounded degree profiles are justified in the previous proof. A compiled implementation generates all multihypergraphs including disconnected ones to r=7. Connected counts for r=2..7 are 3,12,71,457,4240,47439. There are exactly 54,861 parent patterns on seven vertices including disconnected ones. Split their sorted list into eight disjoint ranges, extend each parent by a new vertex, discard disconnected eight-vertex patterns, then take the union of canonical keys. This yields 646,095 connected eight-vertex patterns. Every key is a relabeling of a valid pattern; every possible original pattern occurs, by the delete-last-vertex argument. The same monotone box subdivision checks the two caps over every degree-profile tuple. All products use signed 128-bit integers: r<=8,m<=12,R=1000, and multiplying the denominator by R costs at most 4^12*1000^9<2^127. Thus no floating-point comparison or overflow approximation is used.

The exact replay passed locally: all 47,439 seven-neighbor patterns and all 646,095 eight-neighbor patterns (16 batches, fifteen of size 40,381 and one of size 40,380). The fixed-cap checker never reached a failing singleton. The component convolution for total c<=8 yields B_8<=.090. For arbitrary c>=8 the very same bound holds by taking any eight neighbors: the restricted family still has incidence<=3/support<=4, with former shared seeds that become singletons treated as private. At most one failure among c implies at most one failure in that subset.

## Read-four moment tail

For any good b and z>=1, conditional on shared flags the generating function for L is the product of factors 1+(z-1)q_x. Each shared flag appears in at most four factors. Apply the iterated-Hölder proof from the preceding manuscript with k=4. Set K_4(z) to the maximum over h=0,1,2,3 and rounded degree profiles of
`sum_{j=0}^h binom(h,j)p^j s^(h-j)(1+(z-1)q_j)^4`,
using q_0=u for h=0. Then
`Pr(L>=c-1) <= K_4(z)^(c/4)/z^(c-1)`.
Exact fourth-power comparisons give:
| c | z | bound |
|---|---:|---:|
|9|3.5|.130|
|10|3.7|.090|
|11|4|.062|
|12|4.3|.042|
|13|4.5|.029|
|14|4.8|.020|
|15|5|.013|
|16|5.3|.009|
|17|5.5|.006|
|18|5.8|.004|

Take the minimum with B_8 for c>=9. Since K_4(5.8)<5.8^4 the c=18 bound holds geometrically for every c>=18. Also F(17)>=u gives g(c)>=u in this tail.

The exact signed upper weights for p+s B_c-g(c) are:
```
d      3      4      5       6       7       8       9       10      11      12      >=13
w   .4383  .2291  .0610  -.0958  -.1802  -.1842  -.1688  -.1579  -.1708  -.1797  -.1848
```
These weights need not be monotone. Saturation forces M copies of each of degrees 3 and 4, then 6M other vertices with multiplicity at most M per degree. Consequently the sum is bounded by M times w_3+w_4 plus the six largest weights among d>=5. Those six occur at degrees 5,6,10,9,11,12 and the total is -223M/5000. The infinite tail weight is smaller.

At any bad vertex b, Markov gives deficiency <=cu/(c-1). The certificate checks the excess above the good baseline <=11/30 for c=3..9, and the same follows for all c>=10 from s u c/(c-1)<=11/30. Averaging the orientations, expected final set size is at most n/2+(sum w+11J/30)/2. With 100J<=12M the signed bracket is
`-223/5000 + (12/100)(11/30) = -3/5000 <0`.
This contradicts gamma_2=n/2.

## Scope and reproducibility

Run `python3 sims/dependency_read4_122.py`. The script compiles the canonical pattern generator and exact integer checker, generates and deduplicates all patterns, checks all batches, and verifies all rational moment and signed inequalities. It uses no external libraries. The generator and checker are deterministic, and the proof is unbounded in order and degree. Independent nonauthor review and external source-priority clearance remain pending. A global cap-three graph can contain both an arbitrarily large local dependency cycle and a disjoint K4,4 gadget: use the saturated voltage-lift construction in the previous manuscript, with degree >=6 on the K4,4 vertices so all residual degrees remain >=2. K4,4 has shared incidence exactly three and support four; external edges introduce no C4. The unrestricted cap-four and nonbipartite residuals remain open.
