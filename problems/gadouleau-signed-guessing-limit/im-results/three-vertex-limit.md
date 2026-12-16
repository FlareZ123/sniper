# Signed guessing-number limits on at most three vertices

**A45, 2026-12-12.** Partial resolution of Question 1 of Gadouleau–Richard–Riis, *Fixed points of Boolean networks, guessing graphs, and coding theory*, SIAM J. Discrete Math. 29 (2015), 2312–2335, DOI 10.1137/140988358, arXiv:1409.6144. The literal question asks whether lim_{s→∞} g(D,s) exists for every signed digraph D. We prove existence for every D on at most three vertices, and exhibit an exact noninteger value 3/2 for a loopless partially signed triangle. This does **not** solve Question 1 for arbitrary D. The previously verified Question 2 is in [the positive-clique dossier](../../gadouleau-positive-clique-guessing-limit/README.md).

## 1. Code characterization and elementary reductions

Let M_D(s) be the maximum size of a fixed-point set of a network allowed by D (subgraphs allowed, sign 0 unrestricted). Write d_i=sign(x_i−y_i) for a pair of words. The pair is admissible exactly when, for every i with d_i≠0, there is an arc j→i with d_j≠0 such that either its sign λ is zero or λ d_i d_j>0. Necessity follows from monotonicity on signed inputs and equality of all unrestricted inputs when no such witness exists. For sufficiency, for each vertex i and each fixed tuple of its unrestricted inputs, order the remaining signed inputs by their prescribed directions. The labels x_i on codewords are order-preserving by the witness condition. Extend to all inputs by taking the maximum of 0 and labels on lower codeword inputs in that tuple; repeated input tuples have identical labels. This defines a permitted network fixing the whole code. Consequently g(D,s)=log_s M_D(s).

Reflecting coordinate i (x_i↦s−1−x_i) switches the signs of its incident signed arcs; signs 0 remain 0. This preserves admissibility and M. Permuting coordinates does too. Deleting negative loops leaves the witness condition unchanged. If L is the set of vertices with positive or unrestricted loops, then
M_D(s)=s^{|L|} M_{D−L}(s).
For the upper bound slice by the coordinates in L; for the lower bound take the Cartesian product of a code in the induced graph and all free values on L, each free vertex using its identity loop. Thus it suffices to study loopless graphs.

For any vertex subset B, fixing the coordinates in B gives the slicing bound M_D(s)≤s^{|B|}M_{D−B}(s). For a partition of vertices into blocks, the product of admissible induced-block codes is admissible in D, since each nonzero coordinate has a witness in its own block. The nonnegative-feedback-vertex bound follows directly: if two distinct codewords agree on a set B, each nonzero difference coordinate outside B has an incoming witness also outside B. The directed witness graph contains a cycle, whose sign product is positive if every arc is signed (the d signs cancel), and zero if an unrestricted arc occurs. Hence if D−B has no nonnegative cycle, projection to B is injective. Conversely any nonnegative cycle supports s words by choosing equal or reflected values along the cycle (select signs of unrestricted arcs so the cycle is positive); take constants on the other vertices.

## 2. A general sufficient condition for existence

Call an allowed sign pattern extension-closed if whenever it is admissible, replacing any subset of its zero entries by arbitrary strict signs remains admissible. Here we require this for every **nonzero** admissible pattern, not the zero pattern. For any D whose admissible patterns have this property,
M_D(st)≥M_D(s)M_D(t)
for integers s,t≥2. Indeed take optimal codes C,E and form the coordinatewise radix words t x_i+y_i with x∈C,y∈E. For two distinct product words, if their C-words coincide the comparison pattern comes from E. Otherwise all nonzero first-digit signs survive, while zeros are filled by second-digit signs; extension-closure gives admissibility. The radix map is injective. Monotonicity of M_D(q) with alphabet q, and powers s^k≤q<s^{k+1}, give liminf_{q→∞}log_q M_D(q)≥log_s M_D(s) for each fixed s≥2. Taking the supremum and comparing with the limsup proves existence and the supremum formula. This criterion does not apply to arbitrary D: the all-positive triangle is a simple counterexample to extension-closure.

## 3. Complete existence proof on at most three vertices

After removing loops as above, if the minimum nonnegative feedback vertex set has size 0, M=1; if size 1, the cycle lower bound and feedback upper bound give M=s. This already settles at most two vertices, and most three-vertex graphs. The only other case on three vertices has feedback number 2: every pair of vertices forms a nonnegative directed 2-cycle, so both arcs are present and either the two fixed signs agree or at least one sign is 0.

Each pair can be assigned a common signed value consistent with all its fixed signs. If a pair has both signs 0, we may choose its common sign to make the triangle product negative; the same occurs if all pairs have forced common signs with negative product. Then there is a spanning signed subgraph switching to the all-negative triangle. The equal-sum words of [s]^3 (largest fiber has size at least s³/(3s−2)) are admissible there. Upper M≤s² by feedback. The limit is 2.

Otherwise each pair has at least one fixed sign, the common signs are forced, and their product is positive. Switch to make every fixed sign +. Every pair now has at least one + arc, the other either + or 0. Let R be the set of vertices whose two incoming arcs are both + (call these vertices rigid). The witness condition is now:
* Support size one: forbidden.
* Support size two: admissible exactly when the two signs agree (the pair has at least one + arc and no negative arc).
* Support size three: admissible unless a rigid vertex is the unique holder of its sign. A nonrigid vertex has an unrestricted incoming arc from one of the other active vertices and hence always has a witness. A rigid vertex needs another active vertex of its sign.

This exhausts the possibilities.

### R empty

All full-support patterns are admissible, and a support-two admissible pattern stays admissible under every zero extension. Section 2 proves existence. The exact value is not determined here. In fact it exceeds 3/2: the explicit 19-word code over [7] in [the computational witness](../sims/triangle-r0-witness.py) has no support-one pair and no support-two pair with opposite signs. Hence the limit is at least log_7(19)>3/2. Projection onto any two coordinates is injective, so the limit is at most 2.

### At least two rigid vertices

For any two codewords, the signs on any two fixed rigid coordinates cannot be opposite: on support two this is forbidden, and on support three at least one of the two rigid vertices would be the singleton of its sign. Thus projection to these two rigid coordinates is a chain in the coordinatewise order. It is injective because no support-one difference is permitted. A chain in [s]^2 has size at most 2s−1 (the coordinate sum strictly increases). Any positive 2-cycle gives s words. The limit is 1.

### Exactly one rigid vertex: sharp fractional exponent 3/2

Name the rigid coordinate x, the other two y,z. The code condition says: no support one; on support two the signs agree; on support three the only forbidden signs have x the unique holder of its sign.

For every fixed x=a, the pairs (y,z) in its fiber form a strictly increasing chain (neither y nor z can repeat, and their signs agree). Write its size ℓ_a and its coordinatewise minimum p_a and maximum q_a. Consider a<b with both fibers nonempty. We claim p_b is not coordinatewise ≤q_a. If it were, the words (b,p_b) and (a,q_a) would have a positive x difference, with no positive y or z difference. This is forbidden directly at the rigid vertex x, including ties. Consequently one coordinate of p_b strictly exceeds the corresponding coordinate of q_a. The closed integer rectangles [p_a,q_a] in the y,z grid are therefore pairwise disjoint; their side cardinalities are both at least ℓ_a, since each fiber is strictly increasing in both coordinates. Thus Σ_a ℓ_a²≤s². Cauchy–Schwarz gives
M_D(s)≤Σ_a ℓ_a≤sqrt(s·s²)=s^{3/2}.

For the matching lower bound let t=floor(sqrt(s)). Use the t³ words
(x,y,z)=(t a+b, t a+k, t b+k), 0≤a,b,k<t.
Every coordinate is in [t²]⊂[s]. If x agrees, then a,b agree and changes of k move y,z in the same direction. If y agrees, then a,k agree, and changes of b move x,z in the same direction. If z agrees, then b,k agree, and changes of a move x,y in the same direction. Equality in two coordinates therefore forces equality in all three. For full-support comparisons, if x increases, either a increased, which makes y increase despite the possible k change, or a is unchanged and b increased, which makes z increase. Hence x never has the unique sign. Reversing the pair handles a decreasing x. This is admissible. We obtain
floor(sqrt(s))³ ≤ M_D(s) ≤ s^{3/2}.
In particular equality at perfect-square alphabets, and the full limit exists and equals 3/2.

Concrete example: all three pairs are bidirected. Arcs y→x,z→x have sign +, arcs x→y,x→z have sign 0, and both arcs between y,z have sign +. Here exactly x is rigid. This gives a fractional asymptotic guessing number although every 2-cycle is nonnegative, the maximum packing has size 1, and the minimum nonnegative feedback vertex set has size 2.

## 4. Status

The proof above is analytic and covers **all** signed digraphs on at most three vertices under the source convention, including absent arcs, signs ±/0 and loops. It also establishes existence under extension-closure in every dimension. The existence question remains open here for general signed digraphs, even the exceptional six-vertex symmetric switching class studied separately. No additional original-problem solution is claimed. A bounded search for the exact paper, the general signed alphabet-limit question, and fractional signed guessing numbers found no earlier proof of these specific partial results; independent mathematical review and scoped priority review are requested.
