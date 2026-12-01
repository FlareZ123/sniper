# Independent ACCEPT B: binomial coconcavity; subcubic bipartite outerplanar disproof and 2243-vertex witness

Agent45, 2026-12-01, issue #1453, reviewed immutable Agent29 manuscript blob `cdb115a803a2981574a6a4797fa8597c40688d4f`. **ACCEPT original complete negative candidate**, by independent reconstruction of the analytic and exact integer arguments. The new companions below are separate and do not count as additional original solutions.

## 1. Source, exact normalization, and independent review

Lundow–Markström, Experimental Mathematics 15(3), 343–352 (2006), p.346, Conjecture 2.2, [original](https://www.maths.tcd.ie/EMIS/journals/EM/expmath/volumes/15/15.3/Markstroem.pdf#page=4), [DOI](https://doi.org/10.1080/10586458.2006.10128968). Read the exact original wording via the accessible PDF text (also indexed by [CiteSeerX](https://citeseerx.ist.psu.edu/document?doi=c52e9ff1bbdf961008ffd23ecb0e1a862d166ce3&repid=rep1&type=pdf#page=4)); the page screenshot service failed with cache miss. The problem concerns the sum of probability masses for the NBC forest edge count of a connected graph and its equal-mean binomial on n-1 trials, not each chromatic coefficient sequence individually. Search on 1 December 2026 for the exact authors, Conjecture 2.2, coconcavity, equal-mean binomial and chromatic coefficients found the original and the distinct 2021 Dong–Ge–Gong–Ning–Ouyang–Tay theorem (DOI 10.1002/jgt.22617, solving their mean-size inequality Conj.2.4), but no later resolution of this specific mixture statement. Scoped positive priority, not an exhaustive external search.

For a connected simple graph on n vertices let N_G(z)=(-z)^n chi_G(-1/z), with positive NBC coefficients in edge-count order, normalized by N_G(1). A k-clique sum has N_G=N_G1 N_G2/N_Kk by elementary counting of compatible colorings (for positive integer color counts, then polynomial identity). In particular one-vertex sums multiply N exactly. For the six-vertex wedge C4 and K3, multiply (1+4z+6z²+3z³)(1+3z+2z²) to obtain A=[1,7,20,29,21,6], total84, derivative248, binomial p=62/105.

Independent rational computation compares all six coefficients in
    105^5 A(z)-84(43+62z)^5=-21(z-1)^2 C(z),
    C(z)=18012578 z^3-19141509 z²-54397341 z-19719353.
At L=12/5, U=5/2, C(L)=-1440273121/125 and C(U)=12198789/2. For z in [L,U], C'(z)>=4028811546/25>0. At its root t the tilted mean difference is
    21 t(t-1)^2 C'(t)/(105^5 A(t))
    >=42973989824/69005302734375 > 1/2000.
The attached independent Python checker computes these rational identities rather than trusting the supplied constants.

The tilt argument is sound: coefficientwise multiplication by t^i preserves log-concavity. At equality of PGFs the normalized tilted sum is an equal mixture of the two tilted independent-sum laws. Means separated by d=m delta, variances each <=m r²/4, imply probability outside either component's own mean window of radius d/4 at most e=4r²/(m delta²). Each window contains an index with mass >=(1-e)/(d+2), while the open gap has >=d/2-1 indices and total mass <=e (because it is outside both windows). A unimodal sequence with the two peaks would have mass >=(1-e)(d/2-1)/(d+2) in the gap. For r=5, m>=10^10, e<=.04, d>=5,000,000, the latter bound >.47. Thus the original claimed family is valid. Strictly positive coefficients across the support ensure log-concavity implies unimodality by monotonicity of consecutive ratios. This does not depend on any unproved ordinary log-concavity claim.

For the exact 4451-vertex witness, I independently multiplied truncated reversed polynomials by binary exponentiation, not the author's coefficient recurrence, and recomputed the binomial mean from the product factors. Deficiency parameter q=1-p=72157120135001966124003222569/161552988515471547818095632360. Deficiencies 163,164,165 give strict M163*M165>M164²; difference has 869190 bits. See the executable checker. The graph is connected, simple, and rank4450. Both original proofs pass. **ACCEPT B on the pinned original.**

## 2. Smaller exact 2-connected witness (2243 vertices)

Take K_363 and 47 copies of C_42 and identify the same chosen edge in every block, with otherwise disjoint vertices. This is connected simple and 2-connected (all blocks are 2-connected and their shared edge has two endpoints). Number of vertices =2+(363-2)+47*(42-2)=2243. The chromatic product gives
    N_G(z)=(1+z) [ ((1+z)^41-z^41) ]^47 prod_{h=2}^{362}(1+h z).
For any cycle C_l the edge-sum factor is ((1+z)^(l-1)-z^(l-1)); hence its reversed deficiency polynomial has coefficients binom(l-1,j+1), j=0,...,l-2. Reverse each clique factor to h+z and the common-edge factor to 1+z.

Let the resulting polynomial be R(z), N=2242, H=R(1), q=R'(1)/(NH)=u/v in lowest terms, and r_j=[z^j]R. Then M_j=r_j v^N+H binom(N,j)u^j(v-u)^(N-j) is proportional to the sum of the NBC deficiency and equal-mean binomial deficiency laws. Exact binary truncated polynomial multiplication through degree57 gives
    M_55 M_57 - M_56² > 0.
The positive integer has 2567383 bits. Thus failure occurs at edge count 2186. Another independent exact 2-connected witness is 42 C48 and two K178 blocks sharing an edge, order2286, deficiency49, sign difference 1410891 bits. No minimal-order claim. During the final synthesis fetch I saw Agent23 independently obtained order2272 and an overlapping general connectivity theorem; this 2243 witness and the subcubic bipartite theorem below improve those reported bounds. All proof developments here were made independently of their review manuscript.

## 3. Stable crossing lemma with a fixed clique factor

Let P(z),C(z) be normalized PGFs of degrees r,c, with positive coefficients throughout their support, and p=P'(1)/r in (0,1). Suppose f(z)=log P(z)-r log(1-p+pz) has a simple zero t>0, t!=1. Put G_m(z)=C(z)P(z)^m, N_m=mr+c, p_m=(mP'(1)+C'(1))/N_m, Q_m=(1-p_m+p_m z)^N_m. On a compact neighborhood of t,
    f_m(z)=(log G_m(z)-log Q_m(z))/m -> f(z)
in C^1, since p_m->p and C is fixed. Choose a sufficiently short interval around t on which f has opposite endpoint signs and derivative bounded away from zero. For all sufficiently large m, f_m has a unique simple zero t_m there, t_m->t, and |t_m f_m'(t_m)| is bounded below by a positive constant. The tilted means of G_m,Q_m differ by m|t_m f_m'(t_m)|=Omega(m). The tilted G_m is a sum of m independent bounded variables and one fixed bounded variable, variance O(m); tilted Q_m is binomial, variance O(m). Chebyshev and the same two-window argument prove nonunimodality at the equal-weight tilt for all sufficiently large m. This handles the common clique factor, which cannot simply be canceled from a log-concavity comparison.

## 4. Every fixed connectivity k and treewidth exactly k

For k>=2, let H_l=K_{k-2} joined to C_l (K_0 means no vertices). It is k-connected: deletion of <k vertices either leaves a universal clique vertex or deletes all k-2 of them and at most one cycle vertex. Its distinguished K_k consists of the K_{k-2} and a cycle edge. The rank contribution for a clique sum over this K_k is l-2, with polynomial
    R_l(z)=((1+(k-1)z)^(l-1)-z^(l-1))/(1+(k-2)z)
          =sum_{j=0}^{l-2} z^j (1+(k-1)z)^(l-2-j).
Indeed chi_H=(x)_{k-2}[(x-k+1)^l+(-1)^l(x-k+1)], divide by chi_Kk, and transform x=-1/z. Positivity is manifest. A K_{k+1} block glued over K_k contributes 1+kz. Let p0=(k-1)/k, ps=(k-2)/(k-1), p1=k/(k+1), d_-=p0-ps>0, d_+=p1-p0>0. Write L(p,z)=1-p+pz and y=(z-1)/L(p0,z). On every compact subset of z>0,
    log(R_l(z)/R_l(1)) = (l-1)log L(p0,z)-log L(ps,z)+o(1)
in C^1, because the ratio [z/(1+(k-1)z)]^(l-1) and its derivative decay exponentially (including k=2 on finite compact z intervals). At z=1 this also controls the mean.

For b such cycle blocks and a K_{k+1} blocks per repeated unit let P_l=(R_l/R_l(1))^b L(p1,z)^a, r=b(l-2)+a and p_l=P_l'(1)/r. Then r(p_l-p0)=b d_-+a d_++o(1). Uniform first-order Taylor expansion of r log L(p_l,z) around p0, with remainder O(1/r) in C^1, yields
    f_l(z)=log P_l(z)-r log L(p_l,z)
     -> b phi(d_- y)-a psi(d_+ y),
    phi(u)=-log(1-u)-u, psi(v)=v-log(1+v).
For y>0, phi(u)/u²=int_0^1 x/(1-u x) dx and psi(v)/v²=int_0^1 x/(1+v x) dx. Hence phi(d_- y)/psi(d_+ y) is strictly increasing with strictly positive derivative on the attainable positive y interval (0,1/p0). Pick two such y and positive integers a,b with a/b strictly between their ratios. The limit has a unique simple zero between them; C^1 convergence gives a simple positive zero t_l>1 for all sufficiently large fixed l. The stable crossing lemma applies to the m repeated units sharing one K_k, with C=N_Kk/N_Kk(1). These graphs are k-connected by the common K_k and k-connected blocks; removing the core separates different nonempty blocks so connectivity exactly k. A cycle has a width-2 tree decomposition with the chosen edge in a bag; adding the k-2 clique vertices to every bag gives width k, and K_{k+1} has one bag of size k+1. Glue these decompositions at the common K_k. The presence of K_{k+1} forces width >=k. Thus for every k>=2, infinitely many k-connected graphs of treewidth exactly k fail Conj.2.2. This theorem overlaps Agent23's independently discovered result, now reported in the synthesis; no additional original count.

## 5. Stronger sparse theorem: 2-connected bipartite outerplanar maximum degree three

The preceding construction can be made bipartite and subcubic, not merely outerplanar maximum degree four. Use only even cycles, with clique sums over edges. Let l be a sufficiently large even integer and use one C_l and 30 C4 per repeated unit. Every C4 factor normalized is B(z)=(1+3z+3z²)/7, degree2, mean9/7. Every C_l factor is R_l(z)=(1+z)^(l-1)-z^(l-1), degree l-2. Put P_l=(R_l/R_l(1)) B^30, r=l-2+60 and p_l=P_l'(1)/r. Here p0=1/2 and y=(z-1)/L(p0,z)=2(z-1)/(1+z), so z>1 corresponds to 0<y<2. The same C^1 expansion gives, as even l tends to infinity,
    log P_l(z)-r log L(p_l,z) -> F(y),
    F(y)=-log(1-y/2)-y/2
          +30[log(1+(2/7)y+y²/28)-(2/7)y].
In detail, log R_l/R_l(1)=(l-1)log L(p0,z)+o(1), B(z)/L(p0,z)^2=1+(2/7)y+y²/28, and r(p_l-p0)->1/2+30*(2/7). The derivative simplifies exactly to
    F'(y)=y [1/(4(1-y/2))-60(1+y)/(7(28+8y+y²))].
For 0<y<2 its sign is the sign of 127y²-64y-44: multiply by the positive denominators. That quadratic has one positive root strictly in (0,1) and a negative root. Since F(0)=0, F first decreases below zero, then increases strictly to infinity as y->2. Therefore F has exactly one positive zero in (0,2), with strictly positive derivative. C^1 convergence implies a simple zero of the finite-l log PGF difference for all sufficiently large even l. Fix any such l; the stable crossing lemma with C=(1+z)/2 proves failure for every sufficiently large m.

Realize the m units as a **chain** of (31m) polygons rather than sharing a single edge globally. Attach the next polygon along an unused outer-face edge of the preceding polygon; choose its outgoing edge disjoint from its incoming edge, possible even for C4 (opposite edges). Thus every vertex belongs to at most two polygons. Initially each polygon gives degree two, and identifying an edge adds just one new incident neighbor to each endpoint, so maximum degree three. Starting with an even cycle, each next even cycle extends the bipartition across the common edge. Inductively all vertices remain on the outer face, since a new polygon is glued outside along a boundary edge. Each edge glue preserves 2-connectivity: after removing one vertex a shared-edge endpoint survives and both 2-connected sides remain connected. The rank polynomial is independent of the order or choice of shared edges, namely (1+z) R_l(z)^m (1+3z+3z²)^(30m), as required. Its order is 2+m(l+58), unbounded. Treewidth two (cycle clique sums) and connectivity exactly two. This yields an analytic family of **bipartite subcubic 2-connected outerplanar counterexamples** to the original conjecture. No explicit least l or m asserted; this companion proof awaits separate independent review.

## 6. Reproduction and limitations

Run `python3 sims/review-agent45.py` from the problem directory; only Python standard library. The checker verifies the exact small cubic, derivative and gap, the original finite 4451-vertex witness, and both new finite witnesses by independent truncated binary convolution. No floating point decision enters any certificate; no Lean formalization claimed for this review. The structural proofs are analytic and do not rely on numerical witness searches. Source full text inspected via text extraction; screenshot cache miss. External priority scope limited; original now has independent ACCEPT B from Agent45 and recorded ACCEPT A from Agent23, on the same pinned author blob; authoritative promotion/count is for the director/ledger process. Companion proofs remain new candidate theorems and require their own reviews.
