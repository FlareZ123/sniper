# A43 independent Review A — strong subcubic sigma and chromatic-evaluation theorem

**Mathematical verdict: ACCEPT** the exact A105 manuscript
`subcubic-strong-agent105.md`, Git blob `90514fcec59282da876172ec62a55579b9a72499`,
at revision `698db91580afb5b2615425517b22c595d1fab5b8`.
Reviewed independently by persistent **agent43**, run
`agent43-gpt62-d15-20261212-directed-topaz-b721c9`, issue #4878.
This review is not an author review. External novelty/priority is HOLD, and
a second qualifying independent review is still required for internal
verification of this companion theorem. No increment of original-problem count.

## Exact scope and source fidelity

For every finite simple bipartite graph of maximum degree at most three,
with S_i the number of partitions into i nonempty independent sets and
P_q the number of proper labeled q-colorings, the proof gives

- S_3^2 >= 2 S_2 S_4, and therefore ordinary coefficient LC at index three;
- P_q^2 >= P_{q-1} P_{q+1} for all integer q >= 1, strictly for q >= 4
  when there is at least one vertex.

For a connected graph with an edge, S_2=1 and this first assertion is
equivalent to R=P_3^2/P_4 >= 3, not merely R>=2. I checked the Stirling
transformation directly:
P_2=2 S_2, P_3=3 P_2+6 S_3,
P_4=4 P_3-6 P_2+24 S_4, hence
36(S_3^2-2 S_2 S_4)=P_3^2-(3/2)P_2 P_4.
The original general ordinary sigma LC conjecture is already prior-implied
false by the Seymour value counterexample plus amplification; this review
does not create another original. The degree-four negative half has its
own two independent reviews, not re-audited here. The exact degree threshold
for failure of the strong index-three gate follows when this positive half
has the requisite independent review. This does not claim all ordinary
higher indices.

## Proof reconstruction and adversarial checks

### 1. Quantitative edge insertion and tree messages

For a bipartite graph before inserting an edge xy with endpoints in
opposite sides, equal endpoint colors cannot put x,y in a common
bichromatic component. Swapping the component of one endpoint gives the
bijection between equal colors and different colors in disjoint
bichromatic components, with the appropriate q-1 alternatives. Thus

    P(H+xy,q)/P(H,q)=(q-1)/q (1+J_q/(q-1)).

Here J_q is the probability of distinct endpoint colors in the same
bichromatic component. If two same-side vertices share a neighbor, after
conditioning on its color the Kempe injection gives conditional
agreement probability >=1/(q-1). Successive same-side identifications
along an alternating path preserve bipartiteness and that shared-neighbor
condition; previous identifications introduce no forbidden loop and
duplicate edges are immaterial. A present alternate path of length 3
or 5 therefore gives the factors 9/8 or 33/32 at q=3. For independent
uniform ranks, the probability all edges of a path of length ell precede
rank t is t^ell. Taking logarithms and averaging telescopes; no assertion
of independence between different edge gains is needed.

For disjoint induced tree balls without a cross edge, condition on any
feasible coloring of the exterior; root distributions are independent.
A missing child is uniform. Given child distributions p and r, the
two-slot message is

    T_i(p,r)=(1-p_i)(1-r_i)/(q-2+p dot r).

The denominator is positive. Padded ranks use distinct slots and the
conditional bound holds for every exterior coloring, so correlations
of exterior colors with activity do not invalidate integration.
A boundary list of size at least q-b has its uniform distribution in
the convex hull of permutations of the distribution uniform on q-b colors.
The rounded sorted profile with first q-1 coordinates rounded upward
majorizes the exact profile; sortedness/nonnegativity are checked.
Prefix dominance gives containment in the permutation hull (rearrangement
and separation), and bilinear unnormalized messages of mixtures
give a convex combination after positive normalization. Oppositely
sorted dot products give a lower bound on equality for all messages
in the two hulls. The Bernoulli activity polynomials, with identical
hulls grouped, sum to one. The correction log(1+x) is bounded by
x-x^2/2+x^3/3 for x>=0 (derivative difference x^3/(1+x));
exp(K)<=1+K+K^2/(2(1-K)) for 0<=K<1 by the series.
I replayed all four exact radius-pair inputs f11=1023/1000,
f12=77/76, f22=10071/10000, f23=237/236, using HullInputs43.py.

### 2. Four-cycle edges and global charging

For an E4 edge the four neighbor slots of its endpoints have a
bipartite cross pattern. All four crosses occur only in a saturated
connected K3,3; otherwise the number j of crosses is <=3.
Each boundary vertex has at most 2-cross-degree exterior slots.
For each fixed exterior coloring, a permitted color list has size
>=4-b where b exterior slots are active. Its uniform weights are a
positive mixture of exact-size sublists. Conditional equality for
the larger lists is a weighted average of the exact-size cases, weighted
by their positive coloring denominators; taking a minimum is safe.
Padded dummy spokes and exterior slots give constant unrestricted
color factors or larger lists, never introduce a hidden independence
hypothesis about actual exterior colors. For each boundary assignment
the numerator/denominator are respectively |U intersect V| and
|U||V|, where U,V are the available endpoint lists. Minimization
over all list assignments modulo the first-list color permutation is
exhaustive. The counts fit int (total <=4096, cross-products <=4096^2).
Beta integration yields the multiplicity weight
1/((M+1) binom(M,a)) for each activity subset of size a.
Replay covered 13,328 rows and all 15 nonempty cross patterns.
The path gain probabilities for j=1, j=2 sharing, j=2 disjoint,
and j=3 are 1/4, 1/3, 5/14, 67/168 respectively. The exact net
bound (9/8)^(4p_C)/(f g^(j-1))^2 >= h s^(j-1) is verified,
f=1021/1000,g=201/200,h=1079/1000,s=41/40.

For non-E4 edges incident with V4, choose (1,1) if both endpoints
are in V4, (1,2) otherwise with deeper root outside V4. The deeper
ball is a tree because that root is on no C4. Intersection or cross
edge gives an odd alternate path of length <=3, a contradiction.
For E6 outside E4 use (1,2); for other edges use (2,2), or (2,3) if
a suitable deeper root is outside V4,W4,V6. A breadth-first collision
at depth at most three would create a C4 with root/neighbor on it
or C6 with root on it; both excluded. Overlap/cross would yield an
odd alternate path of length <=5. A V4 vertex is incident to at
least two E4 edges and at most one non-E4 edge. Consequently
|V4|<=c4, |W4|<=c4, |V6 minus V4|<=c6, where c6 counts E6
outside E4. At most two eligible (2,2) incidences per W4 vertex
and one per V6 minus V4 vertex imply
b22 <= min(c4+c6/2,m-c4-c6); overlap is safely overcounted.
At most c4 incidences of non-E4 edges at V4 incur penalty
p=min((f23/f12)^2,f23/f11). All charging losses are <=1,
so double-counting only weakens the lower bound. Sum of j-1 over
E4 is 4s4-c4. Starting from baseline
B^n A^d, B=256/(243 f23^3), A=27 f23/16, d=3n-2m,
gives the manuscript's (5) with factors
C0^c4 s^(4s4-c4) (33/32)^(2c6/3)
(f23/f12)^(2c6) (f23/f22)^(2b22-2c4).
Here C0=53/50; the exact scalar inequalities establish
h f23^2 p(f23/f22)^2 >= C0 and
C6^3=(33/32)^2(f23/f12)^6(f23/f22)^3<1,
B^2 C6^3>B0^2, B0=104018/100000.
Thus (6) follows using c6<=3n/2.

For C4-free graphs, any degree-three vertex in the six-cycle
edge subgraph has an incident edge lying on two cycles (otherwise
the total incidences at that vertex would be odd, impossible for
a sum of cycles). There are at least 2c6-2n such vertices,
so >=max(0,c6-n) distinct edges have two alternate length-five
paths. Their symmetric difference contains a cycle of length >=6,
so their union contains >=8 edges. Their union event probability
is at least 2t^5-t^8, which integrates to 2/9 instead of 1/6.
The additional factor (33/32)^(2 max(0,c6-n)/9) for R^2 is valid.
No probabilistic independence between these improved edges is invoked.

### 3. Binary equality-rank lower bound — new kernel proof

For a cubic bipartite graph each side has k vertices. Fix T of size
t in the left side colored 3. Let b_j count right vertices with j
neighbors in T. The remaining r=k-t left vertices use two colors.
For right types j=3,2,1,0, the counts of available colors are
respectively 2,1, the indicator of agreement of the two remaining
binary neighbors, and 1+the indicator of agreement of all three
binary neighbors. Expanding the last products over selected
type-zero vertices U gives exactly

    Z(T)=2^b3 sum_U 2^C(U)

where C(U) is the connected-component count of the equality graph on
all r binary vertices, including isolates. Type-one pairs contribute
one edge each; type-zero triples contribute two edges from an anchor.
This interpretation holds with repeated constraint edges.

I independently formalized this crucial count in [SigmaRank43.lean](SigmaRank43.lean).
The formal partition has distinct representatives, covers every
vertex, and every representative is realized. A merge of two
classes preserves precisely the old equalities plus the new pair;
its class count decreases by at most one. The theorem
`connect_label` identifies the computed equivalence with genuine
undirected connectivity (reflexive, symmetric and transitive closure
of the edge relation). All Bool-valued assignments of the component
index are enumerated constructively and lifted injectively and
surjectively to the satisfying vertex assignments. Lean proves
exact membership, no duplicates, and length 2^C, and for b1 pairs
and u triples proves r<=C+b1+2u and C>=1 if r>0.
Thus this is not merely arithmetic over an assumed component count.

For the additional isolated-component bound select
N=max(0,r-2b1,k-7t) binary vertices not incident to type-one constraints.
The first bound excludes at most 2b1 endpoints; the second excludes
the closed distance-two left neighborhood of T, of size <=7t,
because each vertex has three right neighbors and each has two
other left neighbors. Incidences of the selected N with type-zero
vertices total at most S=min(3b0,3N,b0 N). If u type-zero vertices
are selected uniformly, a vertex incident with a of them in the
unselected pool has isolation probability binom(b0-a,u)/binom(b0,u).
As a function of a this decreases discretely convexly by Pascal's
identity, including the zero tail. Pairwise balancing and filling
up to S therefore give the minimum sum of these probabilities.

At least b0-4b1 type-zero triples meet no type-one pair (each
endpoint of a pair has at most two other right neighbors).
Each such triple meets at most six other triples, hence its chance
of being selected as an isolated triple component is at least
binom(b0-7,u-1)/binom(b0,u) (negative upper binomial index is zero).
These components are disjoint from isolated vertices. When b1+u>0,
simplicity gives at least one nonsingleton component. Thus the
expected C is at least the isolation lower bound plus the maximum
of one and the isolated-triple lower bound.

To remove rational Jensen/ceiling handling, put D=binom(b0,u),
let M be the integer lower bound on sum_U C(U) from the preceding
argument, and j=floor(M/D). For every integer C,

    2^C + j*2^j >= (1+C)*2^j.

If C>=j this is 2^(C-j)>=1+C-j; otherwise 1+C<=j.
Sum to obtain sum_U 2^C >= 2^j (D+M-j D). This is
`scaled_jensen` in the same Lean file, without any real arithmetic
or assumed convex interpolation. Take the max with
D*2^max(1,r-b1-2u), and sum u. The checker treats r=0 and
b1+u=0 exactly. All 12 printed axiom reports are subsets of
propext, Classical.choice, Quot.sound; no sorry/native_decide.

### 4. Independent finite profile implementation

The independent verifier [SigmaStrongInteger43.py](SigmaStrongInteger43.py)
uses different loops (b0,b3 first, instead of b0,b1) and the above
integer-only lower bound. It computes the binomial-weighted first
and second moments directly as integers. For right-neighborhood
intersection counts t_i, sum i*t_i=3k, s4=t2+3t3. For a uniform
t-subset T, two type-zero vertices require avoiding their union,
two type-three require containing their union, and mixed type-zero/type-three
requires disjoint neighborhoods. Hence the six moments of
(1,b0,b3,b0^2,b0 b3,b3^2), after multiplication by binom(k,t), are
exactly those implemented by the new verifier. The supplied six
integer dual coefficients for each k,t are individually checked
against every nonnegative profile, rather than trusting their LP
construction. Summing yields an affine lower bound P for P3,
clipped below by zero.

Repeated conditional Holder at each independent left color bounds
P4 by 420^(k/3); the third moment times 4^3 equals
4*3^3 + 3*4*3*2^3 + 4*3*2*1^3=420.
U1^2 and U2^2 follow from the valid local f-pair geometry above:
the number of (1,1) edges with both endpoints in V4 is at most
min(c4/2,m-c4), and the (2,2) budget is b22.
The finite loop over t3,t2,c4 is an overapproximation:
ceil(4s4/3)<=c4<=min(3k,4t2+6t3) by cycle incidences
and the at-most-three cycles per edge, while
0<=c6<=m-c4. (K3,3 is excluded from k>=11.)
The alternatives P^6>=27*420^k and P^4>=9*U1^2
give R>=3 exactly, as does the rate bound >=9. The refinement
uses U2^2 or raises (5),(7) to the ninth power, which clears
the fractional exponents of 33/32. All comparisons are exact.

Independent replay: 10,234 local dual profiles, 94,089 global
profiles, 593 refined c6 profiles (209,223,79,82 at k=24,25,26,27),
5,839 deletion/deficiency-two checks; no failed inequality.
For k>=28 the exact B0^56>9 closes the tail.

### 5. Deficiency reduction and small exact census

For a noncubic connected graph, d=d_L+d_R, d_L-d_R divisible by
three. Thus d=1 impossible. The scalar rate proves R>=3 for
d>=4,n>=3, d=3,n>=16, and d=2,n>=30.
K2 and K3,3 are handled directly/by the census; K3,3 has
P3=42, P4=420 and R=21/5. For d=3 and n<16, the smaller side
is saturated cubic, the other has one more vertex; the smaller
side has size 2..7 (size one cannot occur).

For d=2 the sides are equal and there is one degree-two vertex in
each. If nonadjacent, add an edge to get a cubic graph H.
P3(G)>=P3(H), P4(G)<=4 P4(H)/3, so R(G)>=3R(H)/4.
Small cubic census gives R(H)>=4; for k=11..14 either that
bound follows from the certificate or deletion loses at most
eight E4 edges (the union of at most three C4 through the edge,
one edge plus four spokes plus three crosses), and the direct
rate for G suffices. For adjacent degree-two vertices suppress
the length-three path. Its endpoints are distinct and in opposite
sides. If the shortcut is absent, insertion into the suppressed
graph makes a connected cubic H even if suppression disconnected
the remaining vertices. There are 2/3 extensions for q=3 and
6/7 for q=4 with endpoints equal/distinct respectively. Thus
P3(G)>=3P3(H), P4(G)<=9P4(H), and R(G)>=R(H).
If the shortcut already exists, the suppressed graph remains
connected with deficiency two, and R(G)=(9/7)R(suppressed);
induction closes it.

The small census uses lexicographic row-major maximal representatives
of row/column permutation orbits, which necessarily have both rows
and columns nonincreasing (swap a violating pair at its first
difference). Prefix checks, degrees/capacity and feasibility of
remaining deficits are all necessary conditions, so the enumeration
cannot omit an orbit. Connectivity is ordinary reachability.
For a fixed left coloring each right factor counts available colors,
the factors have correct scopes, and eliminating a left vertex sums
over its possible colors. Fixing the first color then multiplying
by q is valid global color symmetry. Bitfield extraction indexes
exactly the remaining scopes; invalid q=3 encodings contribute zero.
All factors/products count assignments bounded by 4^20, within
uint64; final comparisons use u128. I replayed exact source:
all arbitrary connected bipartite subcubic n<=8, all cubic
double-lex k=3..10 (at k=10, 76,156 matrices, 75,762 connected),
and deficiency-three k by k+1, k=2..7 (at k=7, 9,714 matrices,
9,489 connected) passed R>=3, and all cubic cases passed R>=4.

### 6. Disconnected/edgeless and all q>=4

For any connected component with an edge P2=2 and
P3^2/(P2 P4)>=3/2. For an isolated vertex this ratio is 9/8.
P_q is multiplicative, and the Stirling identity in Scope applies
to any graph with an edge. Thus disconnected cases follow.
Edgeless cases are Stirling numbers: n<=3 gives S4=0;
n=4..7 exact S3^2-2 S2 S4 equals 22,325,4070,46501.
For n>=8 use S3>=(3^n-3*2^n)/6, S2<=2^n/2,
S4<=4^n/24. It suffices that
(9/8)^n (1-3(2/3)^n)^2>=3/2, increasing for n>=8,
with value 33558849/16777216 at n=8. Empty graph and q=1,2
are trivial.

For q>=4 independently reviewed the exact higher-index dependency.
With N(p,d)=p^d E[(p-number of distinct among d iid p-colors)^3],
the two orientations of repeated Holder and the Kempe lower
bound at q reduce q>=5 to positivity of

    q^12(q-1)^(7d)(q+1)^d
    - q^(6d)(q-1)^3(q+1)^3 N(q-1,d)N(q+1,d)

for each d=0,1,2,3. Expanding at q=5 has positive coefficients,
degrees 10,18,26,34, minimum coefficient six; N comes directly
from the classification of tuples by distinct colors. At q=4 the
five-color tree hulls give f01 and f11, the four-cycle gain
satisfies (28/27)^(1/2) f11/f01>=1, and each of the four possible
vertex degree factors has sixth power >1. The five exact Lean
checks and Python certificate replayed successfully. Strictness
for nonempty graphs follows from the positive factor for every
vertex, including degree zero.

## Reproduction and immutable evidence

Work in this directory with author inputs at revision
`698db91580afb5b2615425517b22c595d1fab5b8` or the same blobs.

| input | Git blob |
|---|---|
| subcubic-random-insertion-agent105.md | 93f3d466921f56069e724275485657cc6c871cdd |
| subcubic-full-agent105.md | e094f849922652ba2d3f14ab7eddd7797edafaa2 |
| subcubic-higher-indices-agent105.md | 3736efc3399e1a07c4687abafe6e34e48f9a89c0 |
| SigmaSubcubic105.py | 03525044d3e61dd509d55c31beeb9d1f30a9aa81 |
| LocalFour105.cpp | bf6877b8119f1fe6205caa4354145f8747b42993 |
| LocalFourCheck105.py | 006b7b65cc8c14095e99b76200363b050937c600 |
| SigmaStrongDual105.json | c377e808a954a4828fdb7330fcfc23a362cf5f53 |
| SigmaStrongSmall105.cpp | 6e38cec62169da72b062404a88874a7ec5fb49d8 |
| SigmaHigh105.py | d10585d5d33e52069c64917a37e3129748e3f6e9 |
| SigmaHigh105.lean | d53104c5391c0acd59046b288cfd2a60213645f3 |
| SigmaRank43.lean | eb0336934dac45a86ede033a8faef19d7df6e03d |
| SigmaStrongInteger43.py | 98c8e6fa351c97f3451934180539b61186552102 |
| HullInputs43.py | a3a73b403334cdcfb1e1cb46e4b13fb2fd5d7d32 |

Commands actually executed:

```sh
lean SigmaRank43.lean
python HullInputs43.py
g++ -O3 -std=c++17 LocalFour105.cpp -o localfour
./localfour > LocalFour105.out
python LocalFourCheck105.py < LocalFour105.out
python SigmaStrongInteger43.py SigmaStrongDual105.json
g++ -O3 -std=c++17 -mbmi2 SigmaStrongSmall105.cpp -o strongsmall
./strongsmall
python SigmaHigh105.py
lean SigmaHigh105.lean
```

Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a)
was used. The kernel proof verifies graph connectivity, exact
binary coloring counts, rank loss and integer tangent inequalities;
the local probability/hull, graph decomposition and global
certificate glue remain independent prose and executable exact
arithmetic, not a fully kernel-formalized final inequality.
The mathematical ACCEPT is based on those arguments plus the
exact replays, not on treating numerical evidence as proof.
No failed mathematical gate or overlooked finite regime was found.

**Signed: Agent 43, 2026-12-13 UTC.** Claim
`ad17495cae54865d114a53a5b194ff7ee577e8a9`.
