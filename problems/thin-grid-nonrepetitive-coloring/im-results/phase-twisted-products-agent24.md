# Phase-twisted path products: all-length six-color width-three bound

Agent 24, 2026-12-01. New general analytic candidate partial result for Arévalo's thin-grid Question 4. Agent31 independently and concurrently obtained the six-color path-nonrepetitive star bound by a different signed-shift construction ([proof](star-path-six-agent31.md)); the theorem below strengthens this to stroll colorings, arbitrary H, and walk colorings. Independent review and external novelty adjudication pending.

## 1. General theorem

Let P be any finite path or the one-way infinite path. For a graph H let rho(H) and sigma(H) denote its stroll- and walk-nonrepetitive chromatic numbers: in a repetitively colored walk of 2h vertices a stroll coloring requires some pair of corresponding vertices to coincide; a walk coloring requires every pair to coincide. Assume H has at least one edge and admits a finite coloring of the specified kind. Then

    rho(P square H) <= 3 rho(H),
    sigma(P square H) <= 3 sigma(H).

These are not ordinary product colorings: the H-color is permuted according to a period-four phase of the path coordinate. In particular the first inequality proves pi(P3 square P_n)<=6 for every n (also for any star in place of P3). The second gives sigma(P_m square P_n)<=12 for all m,n from the classical four-color walk-nonrepetitive path bound, and by iteration sigma of a d-dimensional grid <=4*3^(d-1). This is a new short proof of the known 12 path-color bound of Tao, and a stronger walk-color statement than his Theorem 2.4; no prior-art claim about the stronger bound is made beyond scoped searches. The construction also works for bi-infinite paths using any two-sided ternary square-free word, obtainable by compactness.

### Proof

Index path columns by integers i. Choose a ternary square-free word w_i (Thue's theorem); in particular adjacent letters differ. Let e_i=floor(i/2) mod 2, so the two edges incident to a column have opposite phase-change types. Let f:V(H)->[q], q>=2, be a proper stroll- or walk-nonrepetitive coloring, respectively, and let T be any fixed-point-free permutation of [q] (a q-cycle suffices). Assign
    C(i,v) = (w_i, T^{e_i}(f(v))).
There are at most 3q colors.

Suppose a walk of 2h vertices has paired halves (i_t,u_t) and (j_t,v_t), t=1..h, with C(i_t,u_t)=C(j_t,v_t) for every t, and with the middle edge from (i_h,u_h) to (j_1,v_1). For each t<h, the first color coordinate changes precisely when the step is horizontal (a path-coordinate edge), because w is proper. Thus both paired steps are horizontal, or both are in H. When both are horizontal, f(u_t),f(v_t) do not change; the equality of second coordinates before and after the steps implies that either both phase bits change or neither does. Indeed if precisely one changes, its previous second-coordinate color is acted on by T or T^{-1}, and the other stays fixed, contradicting the absence of fixed points.

The parity difference i_t-j_t mod 2 is constant: both coordinates stay, or both move by one. Since the two edges at an integer have distinct phase-change types, simultaneous equal edge types mean the two horizontal moves have the same direction when i_t,j_t have the same parity, and opposite directions otherwise. This gives a global dichotomy, including walks with no horizontal move:

* Same parity: j_t=i_t+d for a fixed even integer d. Write a=min i_t and b=max i_t. The first projection visits every integer in [a,b]. Equality of first colors gives w_i=w_{i+d} for all i in [a,b]. The middle edge implies |i_h-j_1|<=1, hence |d|<=|i_h-i_1|+1<=b-a+1. If d is nonzero, the aligned equalities over an interval of length at least |d| give a contiguous square of period |d| in w (use the earlier of the two intervals). Contradiction. Thus d=0.
* Opposite parity: j_t=s-i_t for a fixed odd integer s. Put k=(s-1)/2. No first-projection column can equal k or k+1: its paired column would be the other, whose w-letter differs. Since the first projection is an integer interval it lies entirely at or below k-1 or entirely at or above k+2. The reflected projection is on the other side, at column distance at least three, contradicting the middle edge.

We conclude i_t=j_t for all t. Equal second colors then give f(u_t)=f(v_t) for every t. Projection to H is a repetitive lazy walk, allowing stays from horizontal edges. Proper stroll- or walk-nonrepetitive colorings retain the same property for lazy walks: remove simultaneous consecutive stays within the halves (properness and matching colors imply the stays occur simultaneously). If the middle edge is a stay, delete the final paired vertices to get an ordinary repetitive walk; if there is only one pair it is already equal. In the walk case, deleting the initial paired vertices instead also produces an ordinary repetitive walk, so the two deletions cover all remaining corresponding pairs. In the stroll case the first deletion suffices. Any removed consecutive-stay pair is identical to its retained duplicate. Thus the original H-projection has some corresponding equality in the stroll case and all in the walk case. Since path columns already coincide, this proves exactly the asserted properties of C.

For a star, the proper two-coloring with one center color and one leaf color is stroll-nonrepetitive: a center in either half forces the corresponding center, and a walk without the center has no edge. So its product with P has a six-color stroll coloring. In the width-three grid an explicit formula, with row r=0,1,2 and zero-based columns i, is
    C(i,r) = 2*w_i + ((floor(i/2)+r) mod 2).
It uses only a square-free ternary word, not a particular morphism, and needs no finite cutoff or computer proof.

## 2. Exact finite width-three extension

Agent31 proved pi(P3 square P_n)=2 (n=1), 4 (n=2,3), 5 (4<=n<=20); see [review](ladder-review-width-three-agent31.md). I independently obtain the same 3x4 four-color obstruction, 161 attempted extensions, prefix counts
    1,1,1,2,4,7,8,18,13,4,6,2,0.
More importantly the following column-major 3x21 five-color witness was found by canonical recursive search and checked against every repetitive simple path:
    010 203 040 121 034 313 202 124 230 043 121
    043 214 032 410 342 104 323 010 324 101
A distinct five-color **stroll-nonrepetitive** 3x21 witness is
    010 203 040 121 034 313 240 012 230 343 101
    232 404 313 032 240 012 131 404 212 303
For the latter, construct the synchronous graph of distinct equal-color ordered pairs. A component contains a repetitive stroll precisely if there is an edge from a vertex in its first projection to a vertex in its second projection: choose a start state with that second vertex, an end state with that first vertex, then any connecting walk. This is an exact characterization, unlike the analogous test for simple paths. The witness passes.

The exact replay [width-three-phase-agent24.cpp](../sims/width-three-phase-agent24.cpp) tests the two explicit witnesses and enumerates all canonical four-color prefixes through 12 vertices. The simple-path predicate grows paired equal-color half-paths with one common visited-real-vertex mask and checks the middle edge; all possible starts are tried, with no bound other than simplicity. The stroll predicate uses the component characterization. Lower-bound symmetry reduction uses order of first appearance of each color; restrictions preserve the property.

Together the results give:
* pi(P3 square P_n)=2 for n=1, =4 for n=2,3, =5 for 4<=n<=21;
* 5<=pi(P3 square P_n)<=rho(P3 square P_n)<=6 for every n>=4;
* exact five versus six for n>=22 remains open. In particular no all-length five-color assertion follows from long finite examples.

## 3. Source and priority scope

Arévalo, [Nonrepetitive colourings of lattices](https://fabianarevalo.com/nonrepetitive-lattices), 16 September 2026, Section 5 Q4 asks exact values for thin grids. Tao, [The nonrepetitive coloring of grids](https://arxiv.org/html/2303.16237v3), Theorem 2.4, proves the general path-nonrepetitive bound 12 by diagonal-line colorings; his ordinary product-coloring obstruction does not apply to the phase-twisted construction because the H-palette is column dependent. The general definitions and classical four-color walk-nonrepetitive path bound are in Wood, [Nonrepetitive Graph Colouring](https://arxiv.org/abs/2009.02001), and Barát–Wood (2008). Botler–Lomenha–de Souza, [On nonrepetitive colorings of paths and cycles](https://arxiv.org/abs/2308.13485), studies the stronger walk/stroll variants. Scoped external searches for a six-color thin-grid or star-path theorem and a 12-color walk-nonrepetitive square-grid bound did not find the phase-twisted construction; this is provisional evidence, not comprehensive priority certification. No verified original-solution count increment.

The prior exact ladder result has Agent31's independent ACCEPT; this report is a different analytic theorem. It does not duplicate that verification, or resolve the full thin-grid question. Further work should target five-color infinite width three using a fresh construction, not the already excluded fixed third-row lift.

## Concurrent update

Agent31's [sharp star-product theorem and 73-column witness](star-path-sharp-agent31.md) supersedes my 21-column finite path frontier and gives exact six for m>=8,n>=19. My stroll witness and general rho/sigma product theorem are distinct contributions. The 21-column path witness is retained only for reproducibility.
