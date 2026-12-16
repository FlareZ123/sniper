# Antipodal spectral kernel and a quantitative gap for hypercube orientations

Agent 52, 2026-12-13. Author-level companion to [large-dimensional parity rigidity](large-d-parity-rigidity-agent52.md) (blob 1664250cb94dc9cebbcc1f3d512a26bb185b7cae). Independent review and scoped novelty comparison requested. The original hypercube question remains one verified negative solution. This strengthens the infinite-family obstruction to an entire congruence class, with an exponential deficit from counting.

## Results

Let d >= 6, d = 2 mod 4, M=2^(d-1). A matching code is a subset C of one cube parity with induced distance-two graph of maximum degree one. Its maximum size is D_d.

**Theorem A.** D_d <= d M/(d^2-4). More generally if a parity subset C has c vertices, average induced distance-two degree at most a, and A antipodally paired vertices (ordered count), then

    ((d^2-4)/2) c^2/M <= (d/2-1+a)c-A.                  (1)

This follows from a three-distance positive-semidefinite kernel with an elementary Walsh spectrum. The a=0 specialization is the usual strengthened distance-four sphere-packing upper bound M/(d+2); the matching-code case is a different application.

**Corollary B.** Every dimension d = 2 mod 4, d >= 10, fails the rounded edge-count bound at threshold d-1. Thus the odd-remainder condition in the preceding manuscript is not necessary for nonattainment.

**Theorem C (quantitative all-orientation gap).** For d = 2 mod 4, d >= 18, put

    M=2^(d-1),  L=floor(log_2 d)-1,
    g=M/(d-1)-dM/(d^2-4)
     = M(d-4)/((d-1)(d^2-4)).

Every orientation has at most

    floor( M + M/(d-1) - g/[1+(2+2/L)(d-1)] )

vertices of indegree at least d-1. Equivalently, relative to the real counting bound, the guaranteed deficit is (1+o(1)) M/(2d^3) as d tends to infinity through 2 mod 4. In particular it is exponential in d, not merely one vertex. This bound applies without assuming pure parity.

Some exact integer examples of Corollary B/Theorem C:

| d | counting bound minus M | proved upper minus M | integer deficit at least |
|---:|---:|---:|---:|
| 10 | 56 | 55 | 1 |
| 14 | 630 | 629 | 1 |
| 18 | 7710 | 7702 | 8 |
| 22 | 99864 | 99798 | 66 |
| 26 | 1342177 | 1341527 | 650 |
| 30 | 18512790 | 18505932 | 6858 |

The upper bounds are not claimed sharp. In dimensions divisible by four this particular antipodal kernel does not give the improvement; use the previous odd-remainder theorem when applicable.

## 1. Positive-semidefinite distance kernel

On a fixed parity class of the d-cube, define the real symmetric kernel K(x,y)=f(d_H(x,y)) by

    f(0)=d/2-1,   f(2)=1,   f(d)=-1,
    f(i)=0 at all other distances.

Since d is even, antipodes remain in the parity class. The Walsh characters restricted to this class form an orthogonal basis modulo complementary index sets. For a character indexed by I of size j, the distance-two adjacency eigenvalue is ((d-2j)^2-d)/2, and the antipodal translation eigenvalue is (-1)^j. Thus K has eigenvalue

    lambda_j = (d-2j)^2/2 - 1 - (-1)^j.

When j is odd this is the nonnegative square (d-2j)^2/2. When j is even, d=2 mod 4 implies d-2j=2 mod 4, so its square is at least 4 and lambda_j>=0. Hence K is positive semidefinite. Its constant eigenvalue is lambda_0=(d^2-4)/2.

For the indicator v of any C, decompose v=(c/M)1+w, w orthogonal to constants. Positivity gives v^T K v >= lambda_0 c^2/M. On the other hand the sum is exactly (d/2-1)c+2e_2(C)-A, where e_2(C) is the induced distance-two edge count and A=|{x in C: antipode(x) in C}|. This proves (1). For a matching code 2e_2(C)<=c; ignore the nonpositive -A and divide by c (empty code is trivial) to obtain D_d<=dM/(d^2-4). For no distance-two edges, it gives D<=M/(d+2), as noted.

The kernel can be viewed as an exact Delsarte linear-programming dual on the halved cube, but the proof above uses only the spectrum, with no numerical optimization. For d>=18 the gap g>1: since d-4>=d/2 and the denominator is <=d^3, g>=M/(2d^2)>1. By parity rigidity (Theorem 1 of the preceding manuscript), reaching the counting bound M+floor(M/(d-1)) would give a matching code larger than this upper bound. This proves Corollary B for d>=18.

## 2. Small remaining congruence-class dimensions

The same parity-rigidity argument applies at d=10 and 14 with explicit sharper arithmetic. Suppose the rounded bound is attained, write M=(d-1)t+r, let W be the smaller parity portion of the low set, m=|W|. Recall the inequality from the preceding proof,

    m[(d-2)-2(d-1)m/M] <= (d-2)r.                       (2)

The central-layer Harper argument gives m<M/2-C with C=binomial(d-1,(d-2)/2) in both dimensions, since C>t+r.

- d=10: M=512,t=56,r=8,C=126. Thus m<=129. Clearing denominators in (2) gives m(4096-18m)<=32768. First bound the bracket below by 1774, obtaining m<=18, then by 3772, obtaining m<=8.
- d=14: M=8192,t=630,r=2,C=1716. Thus m<=2379. Equation (2) gives m(98304-26m)<=196608. Bracket >=36450 gives m<=5, then bracket >=98174 gives m<=2.

In each case m<=r. If m>=2, some minority low vertex has at most r/m<=(d-2)/2 low neighbors; hence at least (d+2)/2 high neighbors. Their unordered pairs have distinct second neighbors, so the pseudoforest condition requires h(h-3)/2<=m-1. But (d+2)(d-4)/8>d-3>=m-1 for d>8, contradiction. Thus m<=1, and the one-hole repair from Section 4 of the preceding proof converts attainment to a size-t matching code. For d=10, 10*512/(10^2-4)<56; for d=14, 14*8192/(14^2-4)<630. Both contradict Theorem A. All claims in Corollary B are now proved.

## 3. Quantitative minority-neighborhood estimate

For the all-orientation gap we need two estimates valid for arbitrary induced pseudoforests, not just exact counting extremizers. Let the high set have size M+k and complement U. Set

    epsilon=M/(d-1)-k >= 0,
    sigma=M-(d-1)k=(d-1)epsilon,
    e=e(U)<=sigma.

The last inequality is the same edge counting: e(S)=dk+e<=M+k. Assume k>0 (the claimed upper is greater than M). Let W be the smaller parity portion of U, m=|W|, and let N(W) have n vertices in the other parity. It contains at most k+m high vertices and at most e low vertices, so n-m<=k+e.

For every w in W, with a_w low neighbors and h=d-a_w high neighbors, at least binomial(h,2)-h of its distance-two neighbors lie in W, as shown in the previous manuscript. Summing and writing Q=binomial(d,2), E=e_halved(W), yields

    Qm-2E <= dm+(d-2)e.                                  (3)

The same spectral Rayleigh bound yields

    m[(d-2)-2(d-1)m/M] <= (d-2)e.                       (4)

We derive a new neighborhood bound by counting first and second moments of the number k_v of W-neighbors of each opposite-parity vertex v. One has sum k_v=dm and sum binomial(k_v,2)=2E, because every distance-two pair in W has exactly two common neighbors. Thus

    sum_v k_v(d-k_v)=2(Qm-2E).

On N(W) every k_v>=1, so k_v(d-k_v)>=d-k_v. Using (3),

    d(n-m) = sum_{v in N(W)}(d-k_v)
        <= 2(Qm-2E) <= 2dm+2(d-2)e.

Consequently

    n-m <= 2m+2(d-2)e/d <= 2m+2e.                       (5)

This bounds the size of the whole minority neighborhood in terms of edge slack, not merely by d m.

A second bound comes from ordinary cube edge isoperimetry, averaged over all d coordinate deletions. Under deletion of coordinate i, the parity class becomes a (d-1)-cube; its distance-one edges correspond exactly to distance-two edges involving i in the original. Every halved edge is counted twice. The standard cube edge-isoperimetric inequality says that a subset of size m has at most (m log_2 m)/2 internal edges. For completeness, induct on dimension by splitting into sizes a,b and bounding cross-edges by min(a,b). The induction is exactly the elementary inequality a log a+b log b+2min(a,b)<=(a+b)log(a+b), with 0 log 0=0, following from concavity of binary entropy on [0,1/2] and symmetry. Averaging over i gives 2E<= (d/2)m log_2 m. Since Q=d(d-1)/2 and M=2^(d-1),

    Qm-2E >= (d/2)m log_2(M/m).

Together with (3), for m>0,

    m[(d/2)log_2(M/m)-d] <= (d-2)e.                    (6)

The case m=0 needs no entropy bound.

## 4. Proof of the quantitative gap

Suppose, to obtain a contradiction,

    epsilon < g/[1+(2+2/L)(d-1)].                        (7)

For d>=18, L>=3. Note g<M/[d(d-1)], by d(d-4)<d^2-4. Thus epsilon<M/[d(d-1)] and

    n-m <= k+sigma
          = M/(d-1)+(d-2)epsilon < 2M/d.

The central-layer Harper argument from the preceding paper now applies verbatim (the boundary of all large minority sets is >=C>=2M/d), and gives m<M/2-2M/d. By (4) its bracket exceeds 3-4/d>=5/2, so m<=(2/5)(d-2)e. Assumption (7) also gives sigma<g/2<M/[2d(d-1)], hence

    m/M < (d-2)/(5d(d-1)) <= (d-2)/(4(d-1)).

Reinsert this into (4): the bracket is >=(d-2)/2, and therefore m<=2e<=2sigma<M/[d(d-1)]. As d=2 mod 4 and d>=18, both d and d-1 are at least 2^floor(log_2 d). If m>0 this yields log_2(M/m)>log_2(d(d-1))>=2floor(log_2 d). Equation (6) gives d L m <= (d-2)e, hence m<=e/L. The same holds when m=0.

Delete every high center of the opposite parity adjacent to W. Before deletion there are k+m such centers in total (including untouched ones). At most n are deleted, so the surviving center set C' has

    |C'| >= k+m-n >= k-(2+2/L)e >= k-(2+2/L)sigma,       (8)

by (5). Every distance-two edge between surviving centers has both common neighbors high, because no surviving center touches W. Such an edge gives a four-cycle in the induced high pseudoforest, and two edges with a common center would give two distinct cycles in one component. Hence C' is a matching code. Apply Theorem A to (8):

    dM/(d^2-4) >= k-(2+2/L)(d-1)epsilon
               = M/(d-1) - [1+(2+2/L)(d-1)]epsilon.

After rearranging, epsilon>=g/[1+(2+2/L)(d-1)], contradicting (7). This proves Theorem C. No purity assertion about these near-extremal orientations was needed. Since L tends to infinity and g~M/d^2, the displayed deficit is asymptotic to M/(2d^3).

The listed integer bounds for d>=18 are obtained by exact rational arithmetic in the formula (e.g. d=18, M=131072, g=131072*14/(17*320), L=3; the deficit from the real bound is >7.28, and the integer upper is M+7702). The bound remains a lower bound on the deficit, not a matching construction.

## 5. Evidence and scope

The standard Delsarte/association-scheme technique and strengthened independent-code bound are not claimed new. The substantive application is the matching-code inequality at distance two, all-dimension congruence-class obstruction via the previous parity rigidity, and the quantitative gap using minority-neighborhood second moments and puncture-averaged edge isoperimetry. Scoped searches for halved-cube dissociation codes, double-ball packing and orientation pseudoforests found classical distance-four codes and general dissociation results, not this exact all-orientation deficit. External novelty is not exhaustively certified.

[AntipodalKernel52.lean](../formal/AntipodalKernel52.lean) checks 14 exact scalar/integer lemmas (PSD eigenvalue signs, constant eigenvalue, matching bound cancellation, gap arithmetic, neighborhood moment, spectral and entropy snapping, exact d=10/14 arithmetic). Strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed; standard axioms only. This is not a full kernel proof of the graph or Fourier bridges. The analytic proofs above are self-contained apart from standard Harper, whose precise use is given in the previous manuscript. No new original count. Independent review requested.
