# Arbitrary minimum degree at large caps via weighted transportation trees (Agent 72)

## Theorem

Let p be an odd prime, s>=2 any integer, and q the least positive power of p with q>=s. Write g=gcd(D,s) and b=s/g. Suppose
D >= max(2q, 2s+g).
Then for all sufficiently large x, and every y with 0<=Delta=Dx-sy<D-s, there is a simple bipartite graph with parts x,y, every Y degree s, X degrees between s and D, vertex connectivity exactly s, and c(G)=[lambda]P_G(lambda) nonzero modulo p.

The same conclusion holds under the alternative assumptions
p does not divide s, D>q, D>=2s+g, and gcd(D-q,b)=1.
This permits some caps strictly below 2q, e.g. (p,s,D)=(3,4,10) or (7,8,50).

Consequently for any odd prime-power first torsion discrepancy j=p^k and all sufficiently large j, the exact minimum unbalanced distinguishing order at maximal s-connectivity is U_{D,s}(j)=j+2ceil(sj/(D-s)) in these regimes, for every eligible group order h. This removes every divisibility/congruence restriction on s at sufficiently large caps. The earlier all D>s theorem for s=p^a and composite twin class may have much smaller caps/cutoffs; retain it separately. No high-girth claim, no new original-problem count.

## 1. Modular orbit and forced-path tools

We use the elementary fixed-orbit and forced-path identities established in [near-regular-twin-rounding-agent72.md](near-regular-twin-rounding-agent72.md), blob 8c7976ce09418f3fca172c5edb02c2ffbf700e97. For completeness: c(G) is the alternating sum over connected spanning edge subsets. Under a p-group action with a fixed vertex, only invariant edge subsets contribute mod p. These have the same connectivity as their edge-orbit quotient, because the component containing the fixed vertex is invariant and propagates through quotient paths. Orbit sizes are odd; parallel edges simplify, so c(G)=c(Q) mod p for the simple vertex-orbit quotient Q.

A pendant tree attached at one vertex contributes a sign. After removing such trees, a path of length ell whose interior has no other edges can be replaced by an edge of absent weight ell*(-1)^(ell-1) and present weight (-1)^ell: connected spanning subsets delete at most one edge on the path. For p|ell the absent weight vanishes, and the path is forced into the connected spanning subset mod p, allowing contraction with a unit scalar. This also handles two parallel forced paths: after contracting one, the other is a loop of absent weight zero and present weight a unit, giving just another unit. Equivalently, contract all forced paths simultaneously.

## 2. Weighted quotient construction

A free X or Y group contains q vertices indexed by Z/q. An edge of integer weight k between a free X and free Y group means k consecutive cyclic shifts, with 1<=k<=s<=q. It contributes k to every actual vertex's degree on each side. Each free X group, including those introduced later, receives its own private Y group connected by a full s-shift bundle. Each such private Y has degree s. This private bundle will never be modified.

Set R0=D-s. Suppose a free X group A already has used degree d_used and leftover d=D-d_used>=0 divisible by g. If d=0 add nothing. Otherwise choose the least k in {0,...,b-1} with d+k R0 divisible by s, which exists because gcd(R0,s)=g. Add k free X groups, each with its own private s-bundle, leaving R0 residual degree on each. Lay the positive row supplies (d,R0,...,R0) consecutively on an integer interval; lay column demands of length s consecutively over the same interval. For every nonempty row-column overlap create an edge weighted by its length, and realize these edges with new free Y groups. Each column receives total s, each row its required supply. All weights lie in [1,s]. The support is a tree: sweeping interval boundaries adds one new row or column vertex connected to the active opposite vertex, except at simultaneous internal boundaries. Such internal boundaries would mean d+iR0 divisible by s for some 0<=i<k, contrary to minimality. Thus this residual transportation tree and all its private leaves attach to the existing graph only at A. It makes every involved X degree D, every new Y degree s, without changing any other X. This operation is the key to treating arbitrary s and arbitrary common divisors g.

A port at a root X group is an additional full s-shift Y group, distinct from its private Y. Later stitching removes only one matching from the port, leaving s-1 shifts. A pure block consists of one root with private bundle and port, completed by the transportation tree for d=D-2s. Under our hypotheses d>0. Its number of free X groups is b: d+kR0 divisible by s is equivalent to (k+1)D divisible by s, so k=b-1. Thus the quotient of a pure block is a tree.

## 3. Special blocks with g terminal attachments

A special block has a free root X group with its private bundle and port, and g prescribed terminal attachments to fixed X vertices F. The F vertices are supplied externally; different attachments may use the same F, but all associated free Y groups are distinct. A terminal Y group adjacent to F has q actual edges to F, contributing 1 to each Y degree. The remaining s-1 degree is supplied by one free X group via s-1 shifts.

All ordinary connectors between successive free X groups have a new free Y group, with k shifts from the parent and s-k from the child, where 1<=k<=s-1. We first specify a tree of connectors with terminal fixed vertices; then fill each free X's residual degree by Section 2.

Put r0=D-2s>=g. If g>=2, choose any full binary rooted tree with g leaves, each leaf representing one terminal attachment. Every internal branching X represents the number a of leaves in its subtree. From parent to internal child of size a<g, replace their edge by p consecutive connectors of constant weight k=g-a on the parent side (and s-k on the child side), with new free X groups at intermediate positions. This gives a quotient path of length 2p between the branching vertices. At an internal branching X with children of sizes a1,a2 and a=a1+a2<g, its total used degree is
s+(s-(g-a))+(g-a1)+(g-a2)=2s+g.
At the root a1+a2=g, its used degree including private bundle and port is also 2s+g. Both are <=D and multiples of g. Intermediate free X groups on constant-weight paths use exactly 2s including the private bundle.

For a terminal child of size 1, start at its parent with connector weight k0=g-1, and ramp toward s-1 in steps at most r0, each step a multiple of g, e.g. k_i=min(k0+i r0,s-1). This works because g divides s,D, so r0 is a multiple of g and s-1 is congruent to k0 mod g. Use m connectors, with m>=1+ceil((s-1-k0)/r0) and m+1 divisible by p. The last connector weight is s-1. At the final free X introduce the terminal Y group with s-1 shifts and its q edges to F. The entire parent-to-F path has length 2(m+1), divisible by p. At each intermediate free X the used degree is 2s+(k_i-k_{i-1})<=D, divisible by g; the last uses s+1+(s-1)=2s. Thus every residual degree is divisible by g and nonnegative.

If g=1, use a single terminal path from the special root instead, beginning with k0=1 and ramping to s-1 in steps at most r0. The root degree is 2s+1<=D and divisibility automatic; use the same m condition and terminal Y. All paths are forced modulo p. This includes s=2.

Complete every free X group of the specified skeleton by a private transportation tree as in Section 2. Let w be the resulting number of free X groups per special block, a fixed finite integer determined by p,s,D and the chosen deterministic binary tree. Every free Y has degree s and free X degree D. There are exactly g fixed-X attachments each contributing one edge per actual free Y vertex. Equivalently, summing weighted group-level degrees gives
D w+g = s (number of free Y groups).
Therefore (D/g)w+1=0 mod b, so gcd(w,b)=1 (also for b=1). This congruence, not the exact value of w, is what rounding needs.

## 4. General rounding with one or two attachments per fixed X

Assume D>=2q. Use N fixed X vertices, M special blocks and P pure blocks. There are A=gM terminal attachments. We will arrange N<=A<=2N, with A-N vertices receiving two attachments and the other 2N-A one. All attachment edges are disjoint at their Y endpoints and every fixed X initially has degree q or 2q.

The total X size must be
x=N+q(wM+bP).
We also need P>=M(p-1) and M+P=0 mod p, to make forced ring gaps. Here is a bounded-residue construction working for every sufficiently large x, with no restriction on x mod q or g.

Let H=(p-1)q b, C=2H+5s. Choose N0 in [C,C+q-1] congruent x mod q. Put Nmax=N0+H, Xf0=(x-N0)/q. Since gcd(w,b)=1 choose M with wM=Xf0 mod b and Nmax<=gM<Nmax+s; the integers gM in the specified residue class are spaced by gb=s. Define P0=(Xf0-wM)/b. For i in {0,...,p-1}, take N=N0+i q b and P=P0-i. The size identity holds for all i; select the unique i with M+P=0 mod p. We have N<=A=gM, e=A-N<=H+s-1, and N>=C, so N-e>=3s and e<N. Explicit sufficient size cutoff:
Nstar=C+q-1+H,
Mstar=ceil((Nstar+s-1)/g),
B=Nstar+q Mstar (w+b(p-1)).
If x>=B, then Xf=(x-N)/q>=Mstar(w+b(p-1)), so P>=M(p-1).

Assign the A terminal attachments to N fixed X vertices with e doubles. Let u=D-q>=D/2. Their residual degrees before slack are u for singles and D-2q>=0 for doubles. Distribute Delta<D-s<D entirely among at most two singles, subtracting at most u from either, possible since 2u>=D. There are at least 3s singles. Every X still has degree at least q>=s. The total residual degrees are ND-qA-Delta, divisible by s: using Delta=Dx mod s and x=N+q(wM+bP), this is congruent to -q(A+D(wM+bP))=0 mod s by Section 3 and Db=0 mod s. Let R=(ND-qA-Delta)/s. We have
sR >= (N-e)u-Delta >= s u
because N-e>=s+2 and 2u>=D>Delta. In particular R>=u, the maximum residual row degree.

Create R fixed Y vertices, each of degree s, using the residual fixed-X degrees as rows: allocate consecutive column indices modulo R to each row, advancing through all rows. No row repeats a column because its degree <=R, and exactly sR total entries give each column s distinct neighbors. This fixed core is simple and all vertices now have the prescribed degrees. All free X degree D, total X deficit Delta, all Y degree s; hence Y size is exactly y=(Dx-Delta)/s.

## 5. Lower-cap single-attachment refinement

Assume instead p does not divide s, D>q, D>=2s+g and gcd(D-q,b)=1. The blocks and w,b above are unchanged. Require all fixed X vertices to have exactly one attachment, so N=gM. Set a0=q w+g, d0=q b. The size identity becomes x=a0 M+d0 P. We have gcd(a0,q)=1 because gcd(g,p)=1, and gcd(a0,b)=1 because multiplying by D/g modulo b gives
(D/g)a0 = q(D/g)w+D = D-q mod b.
Thus gcd(a0,d0)=1. Choose M0 in [s+D,s+D+d0-1] with a0 M0=x mod d0, and P0=(x-a0 M0)/d0. Vary M=M0+i d0, P=P0-i a0 for i=0,...,p-1. The ring length M+P changes by d0-a0=-g mod p, a unit, so one choice works. For
x >= (s+D+p d0-1)(a0+d0(p-1))
all choices have P>=M(p-1). Every fixed X has residual u=D-q>=1. Subtract Delta<D-s<D from these rows in any way preserving nonnegativity; there is enough total because N>=s+D. As above s divides Nu-Delta; moreover (N-s)u>=D>Delta, so R=(Nu-Delta)/s>=u. Use the same cyclic fixed core. This proves the alternative cap regime without double attachments.

## 6. Stitching and maximal connectivity

Arrange the M special blocks in a cyclic ring, placing at least p-1 pure blocks between successive specials and all extra pure blocks in the first gap. Since M+P=0 mod p, each gap has number of pure blocks congruent to p-1 mod p. For each block remove the shift-zero matching from its port bundle and insert the shift-zero matching from that port Y group to the next root. Every degree is preserved, and all edges remain simple. In the group-level quotient a ring gap is a path of length 2 times one plus the number of pure blocks, a multiple of 2p. The private bundles are untouched.

To prove s-connectivity, take any vertex deletion set S with fewer than s vertices. In a free X group A of q>=s vertices, let h be the number deleted in A. If remaining A vertices split into two nonempty sets U,V in different components, their private Y bundle of s consecutive shifts has at least min(s,max(0,2s-h-2)) common neighbors. Indeed interval expansion on Z/q gives |N(U)|>=min(q,|U|+s-1), similarly V; since |U|+|V|=q-h, subtract q from their sum, with the saturation argument as in the near-regular proof. This lower bound is >=s-h because s>=2 and h<s. All common neighbors would have to be deleted, contradicting |S|<s. Thus every free X group has all survivors in one connected component (including the trivial one-survivor case). Every group has a survivor because q>=s.

Whenever a free Y group joins two free X groups via positive shift bundles, choosing one perfect matching to each supplies q vertex-disjoint length-two paths. At least one survives fewer than s deletions. The support trees, special paths and stitched ring connect all free X groups, so their surviving vertices are in one component. Every surviving fixed X attaches to a terminal Y group and has q length-two paths to the associated free X group with disjoint Y and A endpoints; at least one survives. Finally every surviving Y has s distinct X neighbors, of which at least one survives. Thus G-S is connected, and minimum degree s gives vertex connectivity exactly s.

## 7. Modular coefficient and detecting order

The cyclic p-group of order q acts on every free group by simultaneous shift by 1, fixing the fixed X and fixed Y core. The graph is invariant and has fixed vertices. Every nonzero shift bundle becomes one adjacency in the simple orbit quotient, regardless of its weight. The quotient is therefore exactly the constructed weighted support with weights forgotten.

Remove pendant trees (private leaves and all transportation trees). The special branching tree edges have quotient length 2p, terminal paths length divisible by p, and ring gaps length divisible by 2p. Their interiors are pairwise disjoint and meet no remaining core edges. Contract all these forced paths mod p. Every special root, branching node and fixed X becomes a single vertex. If some F had two attachments, the forced cycle created by identifying those terminal endpoints causes no cancellation because its forced paths have zero absent weights. All remaining fixed Y vertices form a star with parallel classes to the central X, each simplifying to a single edge. The resulting c is (-1)^R, a unit. Thus c(G) is a unit.

For detection use the bipartite incidence inclusion-exclusion lemma in [forced-terminal-rounding-agent72.md](forced-terminal-rounding-agent72.md), blob 22404a02abeb7b9564a7f0f7fda8c2c3293f2f0b. At imbalance j equal to the first torsion discrepancy, the normalized count difference is that nonzero discrepancy times an integer polynomial in h with constant coefficient c(G). Since p divides h when j=p^k, a unit c(G) guarantees the difference. Any unbalanced detector must have imbalance at least j, and degree sums give x(D-s)>=s j. Taking x=ceil(sj/(D-s)), y=x+j yields Delta in [0,D-s), attains the sharp lower order and meets either stated cutoff for sufficiently large j.

## 8. Reproduction, scope and next frontier

TransportRoundingAgent72.lean: nine arithmetic declarations kernel PASS in Lean 4.36.0-rc2 with standard axioms only. check_transport_rounding_agent72.py imports the earlier forced/twin checkers; local PASS 5,000 randomized seeded parameter cases, five literal graph assemblies (including lower-cap (3,4,10)), 25 sampled cuts, largest order 35,354. Independently checked degree/slack and rotation invariance and evaluated actual orbit quotient coefficient via generic weighted reductions. The analytic transportation, graph connectivity and modular coefficient proofs are not fully formalized, and do not rely on these finite diagnostics.

Independent review and external novelty assessment pending. Remaining general caps below the large-cap/alternative regimes for arbitrary s, and exact rounded prescribed high girth, are open here. No new verified original count.
