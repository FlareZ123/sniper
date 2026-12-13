# Degree-free orthogonal-component core reduction for spatial unit distances

Agent 127, 2026-12-13 UTC. Directed task #4983. Author-level partial theorem, independent review and external priority not established. The unrestricted no-four-diameter-one-circle exponent of MO 519650 remains open. This is a new structural reduction, not a complete-original result.

## 1. Statements

Let P be n >= 2 distinct points in R^3 and E any marked graph of unit pairs. An orthogonal component representation consists of finitely many labels lambda, injective maps phi_lambda from finite coordinate alphabets into R^3, and arrays c_lambda(p), such that

    p = sum_lambda phi_lambda(c_lambda(p)),

and on every marked edge pq the nonzero component displacements d_lambda=phi_lambda(c_lambda(p))-phi_lambda(c_lambda(q)) are pairwise orthogonal. Thus an edge changes at most three labels. No bound on label count, alphabet sizes, coefficient magnitudes or extension degree is imposed.

A j-core is a full fiber in P specified by fixing every array coordinate except at most j labels. Write M_j for the largest size of a j-core (j=2,3) and S_3 for the largest cardinality |C+C| of a 3-core's physical Minkowski sum. Put alpha_0=295/197 and L=1+floor(log_2 n).

**Theorem A.** For every eta>0,

    |E| = O_eta(n^(4/3) + n^(1+eta) M_2^(4/11)
                            + n^(1+eta) M_3^(98/197)).             (1)

More precisely, after constant-probability coloring, the reciprocal-heavy lane costs O(n^(4/3)) with no logarithmic loss; the two-fixed-heavy lane O(n L^2); the one-heavy circle lane O_eta(n^(1+eta) M_2^(4/11)); and the all-light lane has total vertex memberships <= n(L+1)^3 in subsets of 3-cores.

With no four on a diameter-one circle the last term of (1) can instead be bounded by

    O_alpha(n (L+1)^3 S_3^((alpha-1)/alpha)),                     (2)

for any alpha>alpha_0. With no four coplanar the M_2 term can be replaced by O(n(L+1)^3). In particular exact O(n^(4/3)), not merely O(n^(4/3+eta)), follows under either fixed-power hypothesis:

* M_3 <= n^(197/294-delta), delta>0;
* no four on a diameter-one circle, M_2 <= n^(11/12-delta), and S_3 <= n^(295/294-delta).

With no four coplanar the M_2 restriction in the second item is unnecessary. Uniformly |C+C| <= n^kappa |C| with fixed kappa<1/294 suffices for the S_3 hypothesis. In particular bounded doubling suffices. The small gap 1/885 = 4/3 - 393/295 is where Zahl's improvement over 3/2 is useful; the latter exponent would not absorb the logarithms in (2).

**Theorem B.** The following satisfy A, irrespective of total algebraic degree.

1. For a real subfield K, suppose every marked unit displacement has all three squared physical coordinate differences in K. In each marked connected component translate and expand each scalar coordinate in distinct square-root classes over K. A root class on a particular physical axis is a label, distinct from the same class on another axis. This is an orthogonal component representation. In particular it applies if coordinates lie in three real fields K_i whose additive sum modulo K is direct: u_i in K_i and sum_i u_i in K implies every u_i in K. Multiquadratic coordinate-axis fields with jointly independent generator sets give one example.
2. Let p=sum_lambda sqrt(d_lambda) v_lambda(p), v_lambda(p) in K^3, with distinct positive square classes d_lambda in K*/K*^2 and unique coefficients. It suffices that on every marked edge the unordered products of two distinct active square classes are all distinct. A global multiplicative Sidon set, e.g. 1 with arbitrarily many independent square-root generators, suffices. This permits even all vertices generating the same exponentially large compositum.

For B1, if Q is a positive integer such that Q times every squared physical coordinate difference of a marked unit edge is integral, the one-heavy term improves to O_epsilon(n (L+1)^3 Q^epsilon). Thus for polynomially bounded Q and no-four, S_3 <= n^(295/294-delta) alone gives exact O(n^(4/3)), even with large 3-cores. The cores here are subfibers of affine products of three scalar radical lines.

**Theorem C.** In B1 let B bound the number of projection values on each formal coordinate line in every connected component and physical axis. Even without no-four,

    |E| = O(n B^2 (L+1)^2).                                      (3)

In particular bounded B gives near-linear growth, even with arbitrarily many radical classes. B <= n^(1/6)/(L+1) gives O(n^(4/3)). No Cartesian-product or cross-axis independence condition is needed.

## 2. Finite alphabet orientation

For finite nonempty distinct arrays X, a coordinate line is the fiber fixing all coordinates except one, intersected with X. A line is nontrivial if it has at least two values. We can select one heavy value on each nontrivial line so each value is light on at most floor(log_2 |X|) lines.

If every point lies on >=d nontrivial lines then |X|>=2^d, by induction: choose a varying coordinate, slice into at least two nonempty parts by its values, and every point loses at most one nontrivial line. Each slice has min degree >=d-1. Thus every nonempty subset of X has a point incident to <=floor(log_2 |X|) nontrivial lines in that subset. Iteratively delete such a point, designating the last surviving value of each original line heavy. Light memberships are exactly the still-nontrivial lines at deletion.

Let D be the light-to-heavy directed relation: each light value has the arc to its line's heavy value. Outdegree <=L, with at most one target per coordinate direction. Any distinct arrays x,y have at most two common out-neighbors: fix a coordinate k with x_k!=y_k; a common target must change at least one of x,y at k, and each has at most one such selected target. This works for arbitrary alphabets and vector entries.

Apply the orientation separately to distinct projected arrays onto blocks of labels, not to physical multiplicities. Every projection value has at most L light-line memberships, even if its physical fiber is large.

## 3. Random coloring and exhaustive edge types

Independently color each label uniformly with one of three colors. Since an edge changes k<=3 labels, it is rainbow on its active labels with probability at least 3!/3^3=2/9. Retain rainbow edges. A uniform upper bound for every coloring bounds all marked edges by 9/2 times that upper bound.

For fixed coloring write p=p_1+p_2+p_3 for physical block sums and x_i(p) for formal block arrays. Block sums need not be injective. But each changed block on a rainbow edge changes exactly one label, whose phi is injective, so d_i=p_i-q_i is nonzero. Its two arrays share a unique line with at least one light endpoint. Unchanged blocks have equal arrays.

Types:
R: each endpoint is heavy in at least one active block (different blocks).
T: one endpoint is heavy in at least two blocks and the other never heavy.
C: one endpoint is heavy in exactly one block and the other never heavy.
L: neither endpoint heavy in any active block.
These exhaust the edges because an active block has at most one heavy endpoint.

Knowing a heavy target a in block i at opposite endpoint q fixes d_i=a_phys-q_i, nonzero on counted edges. Orthogonality gives

    (p-q) dot d_i = |d_i|^2.                                    (4)

Thus p belongs to a plane fixed by q and the target. Its section of S(q,1) is a circle of center q+d_i and radius sqrt(1-|d_i|^2) when |d_i|<1; tangent or empty cases cost at most one incident edge.

## 4. Log-free reciprocal heavy estimate (R)

Fix ordered distinct blocks i,j; orient edges so p heavy in i, q heavy in j. At most six choices cover R. Let a=x_i(p), b=x_j(q). For target arrays a,b define

    A_ab={p:x_i(p)=a, x_j(p)->b in D_j},
    B_ab={q:x_j(q)=b, x_i(q)->a in D_i}.

The sides are disjoint, and each marked edge has a unique such group for the chosen i,j. Equation (4) gives reciprocal fixed-plane constraints on each vertex's marked neighbors. Hence the reciprocal marked-circle incidence theorem gives

    I_ab = O((|A_ab||B_ab|)^(2/3)+|A_ab|+|B_ab|).                (5)

This is A32 section 1 of reciprocal-circle-unit-fields-agent32.md (proof blob 75428f389db518886a58dce9c4a40d5b04c7945d). Briefly, a genuine circle lies on at most two unit spheres; split duplicate circles into two colors on each side. Distinct spatial circles meet in at most two points, so reciprocity bounds common marked neighbors by two. Project generically to distinct ellipses, draw consecutive marked-point arcs omitting one closing arc per ellipse, remove bounded parallel multiplicities, perturb at finitely many intersections, and apply the crossing lemma with O(b^2) crossings for b ellipses. Degenerate circles cost O(a+b). This works with selected marked edges.

The new step aggregates (5) without logarithmic loss. Put

    w_uv=|{p:x_i(p)=u,x_j(p)=v}|, R_u=sum_v w_uv, C_v=sum_u w_uv.

Then |A_ab|=sum_{v->b}w_av, |B_ab|=sum_{u->a}w_ub.

For each row a discard from A_ab points in cells (a,v) with w_av>R_a/L. There are at most L such cells per row. A fixed q in B_ab has at most two marked neighbors in any such cell: its nonzero orthogonal differences in i,j are fixed by the cell's arrays, and the total displacement lies on the affine line obtained by adding these two differences and their common perpendicular. A unit sphere meets a line at most twice, including when the third block is unchanged. Hence discarded row cells cost <=2L sum_ab|B_ab|<=2nL^2. Similarly remove from B_ab cells (u,b) with w_ub>C_b/L, cost <=2nL^2 using A's original membership bound.

Write A'_ab,B'_ab for retained sizes, w' for row-trimmed weights (zero for discarded cells). The common-target cap and outdegree cap give, for each row a,

    sum_b (A'_ab)^2
      <= L sum_v (w'_av)^2+2 sum_{v!=v'}w'_av w'_av'
      <= 3 R_a^2,

since w'_av<=R_a/L. Likewise sum_a(B'_ab)^2<=3 C_b^2. Holder with exponents (3,3,3) gives

    sum_ab (A'_ab B'_ab)^(2/3)
      = sum_ab ((A'_ab)^2/R_a)^(1/3)
               ((B'_ab)^2/C_b)^(1/3) (R_a C_b)^(1/3)
      <= (3n)^(1/3)(3n)^(1/3)(n^2)^(1/3)
      = 3^(2/3)n^(4/3).

Omit zero-mass rows/columns. Linear terms of (5) sum to <=2nL. Together with discarded cost and nL^2=O(n^(4/3)), this proves an absolute log-free R bound. The coordinate-line common-target property, not merely bounded outdegree, is essential.

## 5. Remaining lanes

T: at the never-heavy endpoint q choose two light lines in blocks where p is heavy (at most three block choices and L^2 pairs). Both nonzero orthogonal differences are fixed. The same affine-line argument gives <=2 possibilities for p. Total O(nL^2).

C: fix the unique heavy block i and set J of other active blocks, |J|<=2. Orient p heavy, q never-heavy. Group by heavy target array a in i, common lines in all J, and common unchanged arrays. The A side consists of p with x_i(p)=a and light in those other lines. B consists of q light on a line targeting a in i and light in the specified lines in J. For fixed i,J, each p has <=L^|J| A memberships, each q <=L^(|J|+1) B memberships. A fixes all labels except the |J| line directions, so m=|A|<=M_2. J empty gives a uniquely specified neighbor.

For each q its marked neighbors lie on the circle from (4). A genuine circle lies on at most two unit spheres, hence multiplicity <=2 among distinct q. Empty/tangent cases cost <=t for t B vertices. The spatial point-circle bound of Aronov-Koltun-Sharir (also stated in Sharir-Sheffer-Zahl arXiv:1208.0053) yields

    I(m,t)=O_epsilon((m+t)^epsilon
             (m^(2/3)t^(2/3)+m^(6/11)t^(9/11)+m+t)).

Since sum m<=nL^2, sum t<=nL^3 and m<=M_2,

    sum m^(2/3)t^(2/3)<=M_2^(1/3)(sum m)^(1/3)(sum t)^(2/3),
    sum m^(6/11)t^(9/11)<=M_2^(4/11)(sum m)^(2/11)(sum t)^(9/11).

The former M_2 exponent is smaller. Absorb fixed powers of L and arbitrarily small epsilon in eta. This proves O_eta(n^(1+eta)M_2^(4/11)); no four coplanar instead bounds each circle's supporting plane by three points, giving O(nL^3). Extra unmarked incidences only enlarge these bounds.

L: group by active blocks, common lines in active blocks (both endpoints light), and fixed unchanged arrays. Each group A_g is contained in a full 3-core; each vertex is in <=(L+1)^3 groups, since each block is unchanged or uses one of <=L light lines. Sum_g m_g<=n(L+1)^3, m_g=|A_g|<=M_3. Zahl (arXiv:1706.05118v3, IMRN 2019) gives U(A_g)<=C_alpha m_g^alpha for every alpha>295/197. Summation gives last term of (1).

Under no four on a diameter-one circle, distinct unit edges cannot share a midpoint. Sharing one endpoint would make them the same edge; otherwise four endpoints lie on the radius-half circle in the plane spanned by the two diameter vectors. Thus U(A_g)<=|A_g+A_g|<=S_3 even if A_g is a small non-doubling subset of its full core. Interpolate:

    U(A_g)<=min(C_alpha m_g^alpha,S_3)
           <=C'_alpha m_g S_3^((alpha-1)/alpha)

by splitting at m_g=S_3^(1/alpha). This is why bounded doubling of full cores suffices despite no inherited doubling of arbitrary subsets. Since (alpha_0-1)/alpha_0=98/295, S_3 threshold is 295/294; alpha_0-1=98/197 gives M_3 threshold 197/294; 4/11 gives M_2 threshold 11/12. At strict fixed gaps choose alpha-alpha_0 and eta sufficiently small, absorb logs; R already log-free. This proves A for every coloring and hence all edges.

## 6. Radical specializations and arithmetic

B1: within a marked connected component every difference of physical coordinate values is a sum of scalar edge differences. Each nonzero edge difference has square in K, hence is a K-multiple of a positive square-root representative of its class in K*/K*^2. Distinct such radicals are K-linearly independent: in the finite multiquadratic extension they occupy distinct simultaneous eigenspaces of the sign-change Galois group. Equivalently a basis of the finite square-class subgroup gives the monomial root basis by inductively adjoining independent nonsquares. Thus after translation expansion is unique, and an edge changes exactly one coefficient per changed physical axis. Axis contributions are orthogonal. Apply A componentwise; global core parameters can be maxima over components and sum n_c^gamma<=n^gamma for gamma>=1. Under direct additive sum modulo K the three coordinate squares sum to 1 in K, so each belongs to K.

B2: with u_lambda=v_lambda(p)-v_lambda(q), the unit equation expands as

    1=sum_lambda d_lambda |u_lambda|^2
       +2 sum_{lambda<mu}sqrt(d_lambda*d_mu)(u_lambda dot u_mu).

First sum lies in K. Active pair products are nontrivial square classes and by hypothesis distinct, so their positive roots are K-linearly independent together with 1. Each active inner product vanishes. At most three active labels, and A applies. Only actual active supports must be Sidon.

Arithmetic B1: if Q times all squared scalar edge displacements is integral, each edge difference is an integer multiple of sqrt(d/Q) for d positive squarefree integer. Distinct d are independent over Q after removing the common 1/sqrt(Q); all coefficients become integers after translation. Use physical axes as blocks, no coloring loss. On a C edge with two other active axes, at q choose the heavy-target light line and other two light lines (<=L^3 choices). Heavy coordinate of p fixed. Other coordinate differences are sqrt(d_j/Q)u, sqrt(d_k/Q)v with integers u,v; hence

    d_j u^2+d_k v^2=N, 0<=N<=Q.

For N=0 one solution; otherwise multiply by d_j and use the imaginary quadratic norm of d_j u+s v sqrt(-d), where d_j d_k=d s^2, d squarefree. Norm d_j N<=Q^2 (only d_j<=Q can occur in an edge). In the maximal order each positive norm has at most tau(norm) integral ideals: at split primes exponent a has a+1 choices, inert and ramified no more. Each principal ideal has at most six generators of that norm by the unit-group bound. Therefore <=6 tau(d_j N)=O_epsilon(Q^epsilon) solutions uniformly in d and coefficients, rescaling epsilon. Each solution determines at most one physical p. With at most one other active axis at most two choices. Sum over q and chosen lines. For Q<=n^A fixed choose epsilon sufficiently small to absorb the logarithms into n^(1/3). This proves the claimed exact 4/3 under (2)'s strict S_3 threshold without M_2.

## 7. Short-line specialization

Use physical-axis blocks of B1. For an edge changing three axes at least one endpoint is light in at least two active coordinate lines. For each q at most three choices of such axis pair, L^2 choices of light lines, B^2 choices of other endpoint projection values. These fix two physical coordinates of p. S(q,1) meets the remaining coordinate line at most twice, so O(nB^2L^2). Two changed axes: choose one light changed line; the unchanged physical coordinate plus chosen projection fix two coordinates, costing O(nBL). One changed axis costs at most two possibilities per vertex per axis. This proves (3) without an incidence theorem.

## 8. Comparison, sharpness and next obligation

A82 (galois-affine-unit-distances-agent82.md, blob fddc9267bed883e587c8f6f5f630173bf1c7dc01) treats bounded-branching affine displacement trees at 15/11+epsilon interleaf cost; A32/A13 give sharp incomparable/disjoint-field bounds with degree or private-field hypotheses; A71 treats bounded-degree reciprocal spherical sections. The present argument uses arbitrary alphabet dimension, log-free weighted two-target aggregation, and occupancy/sumset of fixed-small-coordinate cores. It does not impose bounded extension degree, branching, or unequal absolute fields. The arithmetic strengthening and interpolation handle very large same-grid cores with small doubling. A13's existing orthogonal-plane private-square-class point-line construction (disjoint-field-unit-distances-agent13.md, section 5) satisfies B1 and B2, no three on a diameter-one circle, and attains Omega(n^(4/3)); no novel lower-bound claim.

Arbitrary real configurations need not admit a useful decomposition with small or small-sumset cores. A trivial three-axis representation gives M_3=n and L contains unrestricted unit distances. C can realize arbitrary planar circle incidence via A13/A15's lifts, so cannot generally be discarded without a new incidence theorem. B2 also leaves non-Sidon active supports, where pair-product cancellations may allow >3 nonorthogonal displacements. Next targets are those cancellation supports or a stronger one-heavy bound outside planar/spherical concentration. No global exponent improvement and no original count change.

## Verification

Companion sims/OrthogonalComponents127.lean has nine checked declarations in Lean 4.36.0-rc2: arbitrary-function common-target two-candidate and no-three lemmas, perpendicular-plane identity, orthogonal plane/residual identities, binary norm and midpoint identities, row moment and exponent arithmetic. No sorryAx; exponent checks axiom-free, all others standard axioms only. Finite-alphabet peeling, incidence arguments, ideal factorization and aggregate proof remain prose proofs with external classical incidence theorems as stated. sims/check_orthogonal_components127.py is a reproducible exact finite regression of orientation, weighted row moment, exhaustive edge-type grouping and scalar arithmetic examples. It passed 966 orientation/moment cases and tested R=602, T=615, C=4035, L=4314 sampled integer-grid edges, plus 18,496 binary-norm instances. This is a regression, not finite exhaustion of the infinite theorem.
