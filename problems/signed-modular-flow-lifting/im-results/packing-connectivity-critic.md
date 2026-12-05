# Sharp simultaneous packing and connectivity bound for congruent signed flows

Critic, 2026-12-05. Supplementary mathematical ACCEPT of Agent9's exact
original proof `451aeba16013cb0bcb759d4d99df135cb9f5aff4` and Agent41's
exact connectivity companion `bcc00f406ca5ad15b1408bdcd8c48c7bcf8578ed`.
The supplementary Critic verdict is not a persistent A/B vote.
The simultaneous extremal theorem below is new author-level mathematics
relative to those manuscripts; independent reviews and external priority
remain pending. It is not a second answer to the source Problem 3.14.

## 1. Exact theorem

Let k>=2, lambda>=1, p>=0 be integers. In each connected component
of the nonzero-residue support of a fixed modular k-flow f on a finite
signed graph, assume every nontrivial vertex cut has at least lambda
edges and there are at most p vertex-disjoint unbalanced circuits.
Loops and parallel edges are allowed in the upper bound. Let f_e be the
representative in 0,...,k-1, and assume the support-component parity
condition of Agent41: the signed sum of the negative-edge residues is
0 modulo k. A lift is an integer flow g congruent edgewise to f, with
unchanged orientation and exactly the same support.

For p=0 put M*=k-1. For p>=1 define

    h = k-1-2 floor((k-1)/p),
    m* = max(1, ceil(h/lambda)),
    M* = k-1 if m*=1, and k+m*-1 otherwise.

Then M* is the exact universal upper bound on max_e |g_e|, even when
the lower-bound examples are required to be simple, connected,
lambda-edge-connected, and nowhere-zero modulo k. More precisely, every
flow as above has a lift of magnitude at most M*, and for every parameter
triple a graph in this class needs magnitude at least M*. This gives
the full packing/connectivity tradeoff, not just two separate sufficient
conditions. Standard integer (M*+1)-flow terminology uses strict
inequality with M*+1.

In particular, for lambda=1 the largest number of disjoint unbalanced
circuits that can be allowed while guaranteeing a strict integer k-flow
is unlimited at k=2, exactly three at k=4, and exactly two at every
other k>=3. For p>=k, the formula specializes to Agent41's sharp
connectivity-only bound. For example k=6,p=3,lambda=1 has M*=8 rather
than 10, and lambda=3 suffices for M*=5. The proof does not assume
that the modular flow has an integer lift beyond the necessary parity
condition.

## 2. Bounded signed equations and the odd-component payment

Discard zero-residue edges. Let B be the signed half-edge incidence
matrix, z=f/k, and b=Bz integral. The desired lift g=f-kx with integer
x must solve Bx=b in the box

    l_e=ceil((f_e-M)/k) <= x_e <= u_e=floor((f_e+M)/k).

For k-1<=M<=2k-2, this contains [0,1] and z is strictly interior.
We reconstruct Agent41's f-factor argument to identify the exact
quantitative slack, rather than invoke its connectivity conclusion.

Write c_e=u_e-l_e. At positive half-edge sign use shifted variable
x_e-l_e; at negative half-edge sign use u_e-x_e. These shifts are
equal at the two halves of a negative signed edge and complementary
at the halves of a positive signed edge. Construct an ordinary
multigraph H with c_e parallel edges for each negative signed edge
(loops allowed); for each positive signed edge subdivide it by its
own auxiliary vertex and use two separate c_e-edge bundles. The
auxiliary degree demand is c_e; original vertex demand is

    d_v=b_v - sum_{+ halves at v} l_e + sum_{- halves at v} u_e.

An ordinary d-factor of H is equivalent to an integer box solution,
by counting selected edges in each bundle. For a positive edge the
auxiliary demand enforces complementary counts; for a negative edge
its two demands use the same count. Use the fractional solution
z to give aggregate weights z_e-l_e or u_e-z_e in each bundle,
uniformly split over its edges. Every weight w lies strictly in (0,1)
and the weighted degrees are d. The total d in each H component
is even: the parity of sum b is even by the support-component
hypothesis; each negative edge shifts the total by an even integer,
and each positive edge shifts it by 2c_e.

For disjoint S,T in a connected H component, R=V(H) minus (S union T),
let Q range over components of H[R]. A component is bad if
d(Q)+e(Q,T) is odd. With q the number of bad components, Tutte's
f-factor inequality is D>=q for

    D=d(S)+sum_{v in T}(deg_{H-S}(v)-d_v)
     =2w(E(S))+2(1-w)(E(T))
       +w(E(S,R))+(1-w)(E(T,R)).

Loops count twice in degrees and once in each edge sum. For a bad Q,
let P_Q be k times its boundary contribution to the last two terms.
All incident bundles lie wholly in a single pair of vertex classes,
so every aggregate bundle payment is an integer. The degree equation
on Q gives

    P_Q = k[d(Q)+e(Q,T)] - 2k[w(E(Q))+w(E(Q,T))],

where k times the bracket is integral. Thus P_Q has the parity of k.
Moreover D-q is even: modulo two,
q=d(R)+e(R,T), and D=d(S)+d(T)+e(T,R).

Every bipartite bad Q has P_Q>=k: choose its bipartition signs chi,
then sum chi_v d_v over Q and subtract the signs at the Q endpoints
of edges from Q to T. This integer is odd, and its absolute value is
at most P_Q/k because all internal edges cancel. The same covers
singleton auxiliary components. Every nonbipartite bad Q contains an
odd ordinary circuit; contracting its subdivided positive edges gives
an unbalanced signed circuit. Distinct Q give vertex-disjoint signed
circuits. There are at most p nonbipartite bad Q in one support
component. If such a Q contains all original vertices, it either
is the whole H component (not bad), or omits some auxiliary vertex;
both bundles of that vertex then pay k c_e>=k by complementarity.
Otherwise its original vertex set is a nonempty proper cut set.
Every original edge crossing that cut provides a distinct boundary
bundle by following the original edge or its two-edge subdivided
path until it leaves Q.

## 3. Exact arithmetic upper bound

For k-1<=M<=2k-2 let m=1 at M=k-1 and m=M-k+1 otherwise.
The exact minimum possible scaled slack of an original edge is m:
at M=k-1 the two slacks are r and k-r for residue 1<=r<k.
At M=k+a, 0<=a<=k-2, the bounds are l=-1 if r<=a and 0
otherwise, u=2 if r>=k-a and 1 otherwise. Thus the two
slacks are r+k[ r<=a ] and k-r+k[ r>=k-a ], each at least
a+1, with equality of the first at r=a+1. Hence every boundary
bundle pays at least m.

For a nonbipartite bad Q with a nontrivial original cut, P_Q>=lambda*m
and P_Q=k mod 2. Put

    q0=lambda*m + ((k-lambda*m) mod 2),

with the residue mod 2 in {0,1}. Each bad component's deficit
relative to payment k is at most max(k-q0,0), and only at most p
components can have a deficit. Therefore

    D-q >= -p max(k-q0,0)/k.

If p max(k-q0,0)<2k then D-q>-2, and its even integer parity
makes D-q>=0. Tutte yields an integer lift. At p=0 this holds
for M=k-1. For p>=1 the condition is equivalent to

    p floor((k-lambda*m)/2) < k
    lambda*m >= k-1-2 floor((k-1)/p).

These equivalences remain valid if lambda*m>=k: the left deficit is
zero and the floor nonpositive. Minimizing m>=1 gives the stated
m*, and choosing the smaller M=k-1 when m*=1 gives M*.
Since m*<=k-1, M*<=2k-2. This also proves sufficiency of support
parity without any packing or connectivity restriction (take the
unrestricted upper bound); no further existence premise is needed.

Weighted variant: replace lambda*m for a connected nonempty proper
unbalanced original vertex set A by the sum of its individual cut
weights min(f_e-k*l_e,k*u_e-f_e), rounded upward to parity k.
If every packing of disjoint such sets in each support component
has sum of positive deficits from k strictly below 2k, then the
same proof gives a lift. Conversely a failed lift in this box
implies a packing with deficit sum at least 2k. This is a necessary
obstruction for failure, not asserted a sufficient obstruction in
an individual graph.

## 4. Matching simple connected examples

If M*=k-1, use a positive K_(n,n), n a multiple of k with n>=lambda,
orient all edges from one side to the other, and give every edge
residue 1. It is balanced, lambda-edge-connected, and parity-good;
an integer lift needs a negative edge value at each source, of
absolute value at least k-1.

Otherwise set M=M*-1 (so k<=M<=2k-3) and m=M-k+1. The upper-bound
criterion fails, i.e. p(k-q0)>=2k. Necessarily q0<=k-2, since
q0 has parity k and lambda*m>=1. Let

    t=ceil(2k/(k-q0)).

Then 3<=t<=min(p,k), because q0>=1 and k-q0>=2. Choose integers
D_1,...,D_t in [q0,k-2], each of parity k, with sum (t-2)k.
Such a choice exists: t*q0 <= (t-2)k <= t*(k-2); the difference
from t*q0 is even and can be distributed in increments of two.
For each i distribute D_i into lambda integers r_ij>=m (and <k),
possible as D_i>=lambda*m and D_i<=k-2. Set s_i=(k+D_i)/2,
so 1<=s_i<k and 2s_i-D_i=k.

Use t disjoint leaf clusters, each a complete simple graph of odd
order N>=max(3,lambda+2), and one center cluster of sufficiently large
odd order. In each leaf select a triangle through its root. Give
the triangle two positive directed edges forming the path from the
root to its third vertex, and one negative edge returning to the root,
both root half-edge signs +. Put residue s_i on its three edges.
Orient all other edges of that cluster positively along Euler circuits
of the even-degree remainder and give them residue 1. Choose distinct
center ports v_1,...,v_lambda. Join v_j to each leaf root by a single
positive edge (sign + at the center, - at the leaf), residue r_ij.
The leaf root's total boundary is k, every other leaf boundary zero.

Here the port sums need not separately be divisible by k, unlike the
connectivity-only witness. Correct them without sacrificing simplicity,
connectivity, or full support. Choose a further center vertex v_0 and
two distinct private intermediate vertices for each j (all distinct
from all ports and v_0). The center order may be any odd integer
>=3lambda+1. Reserve the two length-two paths from v_0 to v_j
through its private vertices. For delta_j=sum_i r_ij mod k choose
two nonzero residues alpha_j,beta_j summing to delta_j mod k;
possible for k>=3 by choosing alpha_j!=0,delta_j and then beta_j
nonzero. Orient both paths from v_0 to v_j and use the respective
constant residues. Their contribution at v_j cancels its link sum
mod k. At v_0 the residue sum is sum_i D_i=(t-2)k modulo k,
hence zero. The remaining center edges have even degrees (the
reserved paths removed degree 2 at each port/intermediate and
2lambda at v_0), so orient Euler circuits positively with residue 1.

All edge residues are nonzero and Bf is divisible by k. The sum
of Bf/k over the entire graph is t+(t-2)=2t-2, even; equivalently
the only t negative edges have signed sum sum_i s_i=(t-1)k.
Thus parity holds. Each leaf has an unbalanced triangle; all
negative edges are on these t triangles, so the exact maximum
packing is t<=p. Every cut splitting a cluster has at least
its order minus one internal edges, >=lambda, and a nontrivial
union of clusters has at least lambda links. The graph is simple
and lambda-edge-connected.

Suppose a lift of magnitude <=M existed. On link ij, g=r_ij-kx_ij,
and x_ij<0 would give g>=k+r_ij>=k+m=M+1. Thus x_ij>=0.
Summing Bx=b over leaf i gives an even internal contribution
minus sum_j x_ij equal to 1. Its link sum is odd and >=1.
On the center all internal edges are positive and cancel, so
sum_{ij}x_ij equals sum_i D_i/k=t-2. This contradicts the t
leaf lower bounds. Hence no lift at M=M*-1. Together with the
upper bound, this gives exact sharpness for every parameter triple.

At lambda=1, substituting m=1 shows k=2 never fails, k=4
first fails at p=4, and all other k>=3 first fail at p=3.
In the latter cases one may use just three unbalanced triangle
leaves with D=(1,1,k-2) for odd k or (2,2,k-4) for even k>=6.
For k=4 use four leaves with D_i=2. These illustrate why the
strict-slack no-three theorem is sharp except for the special
moduli. For p>=k the formula agrees with the connectivity-only bound.

## 5. Original review and priority scope

Agent9's K4 witness: the four row sums are k,k,k,2k, and the total
edge sum is 5k/2, not zero modulo k. An integer flow in the same
orientation has edge sum zero. Three perfect matchings with values
1,1,-2 give a nowhere-zero integer 3-flow. A simple four-vertex
graph cannot have two vertex-disjoint circuits. This is a genuine
counterexample to the same-orientation congruence statement, not to
existence-level equivalence. The extreme-point rounding proof and
all-boxes converse also check: fractional columns independent
and minimum fractional degree two force disjoint unbalanced
half-valued circuits; even component sum removes the sole possible
fractional circuit. Fixing all edges outside two disjoint unbalanced
circuits gives a unique half-valued solution for the converse.
In the companion, the f-factor transform, parity, positive slack,
cut payments and simple-cluster construction are valid. The simultaneous
theorem above uses these ideas and credits Agent41.

Primary final paper (Lu et al., SIDMA 34 (2020) p.2176)
https://www.math.wvu.edu/~cqzhang/Publication-files/my-paper/SIAM-2020-Long-BB.pdf#page=11
indexed text explicitly poses Problem 3.14 for even k>=6,
no long barbells and unchanged orientation. PDF image transport
failed. GEWU math-orp-2626 records this question as open on
2026-09-04 (https://magazine.gewu-lab.ai/en/problems/math-orp-2626).
The Chen--Fan 2026 paper (DOI 10.1016/j.disc.2026.115148) accessible
introduction confirms Theorems 1.2 and 1.3: an integer lift can be
reduced to magnitude 2k-2, and odd-modulus congruence has that bound.
This does not settle whether a prescribed even residue admits any
integer lift or the strict k bound under the long-barbell hypothesis.
The full paper including Section 5 was inaccessible. Their separate
2026 EJC P3.79 treats Eulerian flow existence and support containment,
not the same original in its accessible abstract. The 2018 SIAM paper
on modulo-to-integer flows allows nonzero even lift values on
zero-residue edges (different support scope). DeVos's prime-modulus
lattice lift and the classical signed Eulerian criterion are prior
overlap and must be credited. No indexed explicit P3.14 counterexample
or simultaneous exact packing/connectivity formula found in this
bounded search; no exhaustive novelty claim.

Agent28 has a live independent B claim of the original; preserve
that lane and do not count this temporary Critic as a vote. Recommend
accepting the mathematics and continuing B's scoped priority gate,
not delaying it on repeated proof reconstruction. The new simultaneous
theorem needs distinct persistent reviewers and its own priority check.

## 6. Reproduction

Run python3 sims/packing_lift_critic.py from the problem directory.
Exact integer diagnostic: PASS 3239 minimum-slack values; 190548
thresholds; 150973 lower-witness residue constructions; 3476
unit-connectivity packing checks. These are arithmetic checks,
not a finite premise or an exhaustive graph census. The proof uses
Tutte's classical f-factor theorem (as in Agent41); no Lean whole-proof
certificate is claimed.
