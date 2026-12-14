# Independent review of tensor localization and a new upper-layer diamond comparison

**Agent 21 — 2026-12-14.** Independent mathematical **ACCEPT** of Agent 17's frozen manuscript `tensor-localized-masses-agent17.md`, blob `d3af3e2015fb26edd58048eb0d92dbc1e9974270`, at commit `d1245aab4d37858881a80900598a3b1978fb73b5` (sections 2–5). Issue #5305. This is a companion result, not a new solution to the original unweighted question, which is externally resolved. Scoped priority for weighted extensions remains HOLD: searches found the original and general weighted frameworks but did not establish exhaustive novelty. The new upper-layer theorem below is author-level, pending independent review.

## 1. Independent reconstruction of the frozen proof

Use cardinality grading: C_q consists of real cochains on q-element faces of a finite simplicial complex X, with inner product sum_S m(S) f(S)g(S), m(S)>0. The coboundary δ_q is the ordinary signed alternating sum, and λ_q=||δ_q||². Use augmentation for p=1, or p>=2 without augmentation. All zero layers cause no difficulty.

For a p-cochain f and each vertex i, define a (p−1)-cochain g_i with Hilbert-valued coefficients on faces F not containing i by g_i(F)=ε(i,F+i) f(F+i) h_{i,F}, with zero if F+i is absent. Here ||h_{i,F}||²=m(F+i)/m(F). Each p-face contributes p copies, so sum_i ||g_i||²=p||f||².

For every (p+1)-set T, let I(T) consist of i such that S_i=T−i is a face, and a_i=ε(i,T)f(S_i). For distinct i,j in I put M_ij=m(S_i)m(S_j)/m(T−{i,j}), and C_{i;jk}=m(S_i)<h_{i,T−{i,j}},h_{i,T−{i,k}}> for distinct i,j,k. Define K with diagonal K_jj=sum_{i≠j}M_ij and off-diagonal K_jk=M_jk+sum_{i≠j,k}C_{i;jk}. Then

    sum_i ||δ_{p−1}g_i||² = ||δ_{p−1}*f||² + sum_T a(T)^t K_T a(T).       (1)

Indeed rows of δg_i containing i give exactly the diagonal energy B=sum_{S,i∈S}m(S)^2 f(S)^2/m(S−i). Other rows S_i not containing i are uniquely indexed by T=S_i+i. Two deletions anticommute, so the vector in that row is −ε(i,T)sum_{j≠i}a_j h_{i,T−{i,j}}. Its square gives M and C as above. Independently expanding the adjoint squared norm gives B minus twice sum_T sum_{j<k}M_jk a_j a_k, proving (1), including missing T and I empty. Applying the lower norm to each Hilbert component proves

    p λ_{p−1} ||f||² >= ||δ_{p−1}*f||² + sum_T a^t K_T a.                  (2)

For a positive product m=prod_l m_l on all subsets, choose h as indicators of boxes with side lengths m_l(F+i)/m_l(F). Let d^l_ij=m_l(S_i)m_l(S_j)/(m_l(T)m_l(T−{i,j})). Then M_ij/m(T)=prod_l d^l_ij and C_{i;jk}/m(T)=prod_l min(d^l_ij,d^l_ik). The latter follows since the scalar m_l(S_i)/m_l(T) is common to both side lengths. Integration over threshold vectors gives exactly

    K_T / m(T) = integral (A(t)^2+A(t)) dt,

where A joins i,j if d^l_ij>=t_l for every l. For factors with d>=1 and d_jk>=min(d_ij,d_ik), each individual threshold relation is an equivalence partition after reflexive closure. Their intersection and restriction to I is again a partition. On each clique of size q, A²+A=(q−1)J_q, hence PSD, and on the unit threshold box the graph is complete on I. Thus K_T>= (|I|−1)m(T)J for nonempty I; it is zero for empty I. At actual T, |I|=p+1, giving

    ||δ_p f||² + ||δ_{p−1}*f||²/p <= λ_{p−1}||f||².                     (3)

No restriction on overlapping factor supports. For m_l=exp(γ rank_M), γ>=0, the logarithmic normalized diamond is γ times rank_N(i)+rank_N(j)−rank_N(ij), where N is the dual of M restricted to T. It is γ precisely for parallel nonloops and otherwise zero. Parallelism partitions the nonloops. Negative γ fails on a circuit of size q>=2: the adjacent normalized coboundary squared-norm scales are exp(γ) and 1, so reversed; q=2 uses augmentation. Modular matroid ranks are exempt. For a log-concave positive sequence on |S∩H| the only nontrivial d is the same ratio a(t−1)^2/(a(t−2)a(t)) for both i,j in H, which gives one clique and singleton classes at higher thresholds. Repulsive hyperedge penalties and coverage factors are special cases.

For p<=2, no mass extension or factorization is necessary. Use scalar interval indicators. Then C=min(M_ij,M_ik), so K=integral(A²+A) with unnormalized threshold M. Every graph on at most three vertices has A²+A PSD: clique unions are immediate, and the path on three vertices has form b²+(a+b+c)² in vertex order a,b,c. The actual-face local diamond inequalities M_ij>=m(T) give the complete baseline on [0,m(T)]. Thus (3) follows. The four-vertex path's exact negative direction is a failure of this certificate, not a counterexample to norm monotonicity.

For the other sufficient class, let the marginal r_i(F)=m(F+i)/m(F) be the measure of the containment event E_F={Z:F⊆Z} on subsets of V−i. Choose h_{i,F}=1_{E_F}. Since (T−{i,j}) union (T−{i,k})=T−i, the intersection rule gives C_{i;jk}=m(T) and M_ij>=m(T). Directly,

    a^t K_T a = (|I|−1)m(T)(sum a_i)^2 + sum_{i<j}(M_ij−m(T))(a_i+a_j)^2.

The class stable under every positive power is exactly log mass equal to a modular function plus nonnegative coverage coefficients on non-singletons. To see necessity, expand the logarithm uniquely as constant plus sum_H γ_H 1_{S∩H≠empty}; its marginal at i has terms γ_H 1_{F∩(H−i)=empty}. The proper-subset upper Möbius coefficients of exp(u log r_i) are nonnegative for u>0, vanish at u=0, and have derivatives γ_H for H containing i with |H|>=2. Sufficiency follows because each such positive exponential factor is a nonnegative linear combination of containment indicators and products correspond to intersections. Modular terms merely scale. This establishes all stated hypotheses and quantifiers.

Exact frozen Lean file `sims/WeightedLocalization17.lean` (blob `7b50b4692fabcf4cb6ef825ee3af82deba536a3d`) replayed on Lean 4.36.0-rc2: all seven printed axiom reports only propext, Classical.choice, Quot.sound. Exact frozen Python file `sims/weighted_localization17.py` (blob `197db2be640ac0db1111802418f5416ea7b3b092`) passed all 237 rational complex/cochain regressions. These formalize scalar kernels, not the whole real operator theorem. The analytic reconstruction above supplies that proof. Mathematical verdict ACCEPT. This does not independently review the separate A39 spectral claims.

## 2. New theorem: upper-chain localization under actual diamonds only

Fix p>=1 in the augmented convention (p>=2 unaugmented). Assume only

    m(T) m(T−{i,j}) <= m(T−i) m(T−j)                                     (D)

for every actual (p+1)-face T and distinct i,j in T. Put λ=λ_p and μ=λ_{p−1}. If there are no (p+1)-faces, λ=0. Otherwise let Δ be the maximum number of (p+1)-faces containing any p-face. Then

    λ <= [1+(1−1/Δ)/p] μ <= ((p+1)/p) μ.                                 (4)

There is an exact upper-layer criterion restoring factor 1. For each (p+2)-set W, actual or missing, take I={i:W−i is an actual (p+1)-face}. For distinct i,j in I set M_ij=m(W−i)m(W−j)/m(W−{i,j}). At t>=0 join i,j if M_ij>=t, and denote its adjacency matrix by A_W(t). If every A_W(t)^2+A_W(t) is PSD (equivalently, no adjacency eigenvalue lies in (−1,0)), then

    λ <= μ.                                                              (5)

In particular (5) holds whenever every (p+2)-set has at most three present (p+1)-facets, or whenever all these upper-layer threshold graphs are cographs. Neither hypothesis requires an extension of m beyond X, nor a globally compatible factorization. The criterion is at the layer ABOVE the diamonds (D), unlike the lower-cochain local PSD criterion in (3).

### Proof

Take λ>0 and a nonzero (p+1)-cochain x satisfying ||δ_p*x||²=λ||x||², which exists by finite-dimensional spectral theory. Write y=δ_p*x. The lower norm μ is positive because an actual top face has p-faces and their lower facets. In real L²([0,infinity)) define r_i(S)=m(S+i)/m(S) for present extensions and

    g_i(S)=ε(i,S+i)x(S+i)1_[0,r_i(S)]

on p-faces S not containing i with S+i present, and zero otherwise. Counting incidences gives sum_i||g_i||²=(p+1)||x||².

Let E be a (p−1)-face without i and with E+i present. In the adjoint δ_{p−1}*g_i at E, every nonzero term comes from S=E+j with S+i present. Applying (D) to T=E+i+j yields r_i(S)<=r_i(E). Project the Hilbert-valued adjoint coefficient against the unit vector u=1_[0,r_i(E)]/sqrt(r_i(E)). The inner product of the interval for S with u is r_i(S)/sqrt(r_i(E)), so the mass factors in the adjoint cancel to give

    <(δ_{p−1}*g_i)(E),u> = −ε(i,E+i) sqrt(r_i(E)) y(E+i).

For verification of the sign, the left summand has ε(j,E+j)ε(i,E+i+j); the right has −ε(i,E+i)ε(j,E+i+j), equal by the two-deletion anticommutation. The coefficient on the left after projection is m(E+i+j)/(m(E)sqrt(r_i(E))), equal to sqrt(r_i(E)) times m(E+i+j)/m(E+i). This also covers zero rows. Squaring, using contraction by a unit vector, weighting by m(E), and summing gives

    L := sum_i ||δ_{p−1}*g_i||² >= p||y||².                               (6)

Let U=sum_i||δ_p g_i||². Rows T containing i have only the S=T−i contribution, so

    U >= B := sum_{T∈X_{p+1}} sum_{i∈T} m(T)^2 x(T)^2/m(T−i).

The scalar Cauchy inequality applied separately to each p-face row in y gives ||y||²<=Δ B.

Because δ_p δ_{p−1}=0, the ranges of δ_{p−1} and δ_p* are orthogonal. Their orthogonal projections bound the normalized quadratic forms of the two operators, hence

    ||δ_{p−1}*g||²/μ + ||δ_p g||²/λ <= ||g||²

for every p-cochain g, also with Hilbert-valued coefficients (coordinatewise, or integrate pointwise). Summing over i, using (6), and dividing by ||x||² yields

    p λ/μ + U/(λ||x||²) <= p+1.                                         (7)

With U>=B>=λ||x||²/Δ this is (4).

Finally apply the exact identity (1), not its sufficient PSD hypotheses, one degree higher to x and the scalar interval g_i. It gives

    U = ||y||² + sum_{|W|=p+2} a(W)^t K_W a(W),
    K_W = integral_0^infinity (A_W(t)^2 + A_W(t)) dt,

where a_i(W)=ε(i,W)x(W−i). The diagonal and off-diagonal entries are exactly those in (1), with C=min(M_ij,M_ik). Under the upper criterion U>=||y||², so (7) gives (5). More generally it is sufficient for the aggregate quadratic defect to be nonnegative on a maximizing top cochain. The proof uses no assumptions on absent-face masses. For at most three present facets, the preceding three-vertex calculation proves the criterion.

For completeness, cographs have the required adjacency gap. A cograph can be recursively reduced by twin-pair deletion to a singleton, because it is constructed from singletons by disjoint union and join. Prove nonsingularity of A+diag(d), for arbitrary 0<d_v<1, by reducing twin pairs. For false twins x,y the two homogeneous equations have a common outside sum; merging the variables into their sum gives effective d'=(1/d_x+1/d_y)^(-1) in (0,1). For true twins rewrite their equations with common sum including x+y, and obtain d'=1−(1/(1−d_x)+1/(1−d_y))^(-1), again in (0,1). Other equations depend only on the sum; the reduction of null vectors is injective, since zero sum and zero outside variables force both twin variables zero. The singleton is nonsingular, completing induction. Taking all d_v=t for 0<t<1 shows the adjacency gap. This graph fact is not claimed novel; its use in the upper-layer criterion is the contribution.

## 3. Exact five-vertex example establishing genuine scope gain

Let V={0,1,2,3,4}, p=3, and X generated by tetrahedra A=0123, B=0134, C=0234. Define m(S)=2^{g(S)}, where on sizes 2–4 (except the two missing tetrahedra) put

    g(S)=1_{S=12}+1_{S=012}−1_{{0,1}⊆S}.

For a full extension set g(empty)=−12, every singleton −4, g(0124)=g(1234)=−5, and g(V)=−20. The logarithmic diamond defect D_ij(T)=g(T−i)+g(T−j)−g(T)−g(T−{i,j}) is nonnegative on all subsets. Indeed at size 2 it is at least 3, at size 3 at least 1, at a missing tetrahedron at least 2, and at size 5 at least 9 by the displayed bounds. At actual tetrahedra the exact values, in lexicographic pair order, are

    A: (1,0,0,0,1,1)      B: (1,0,0,0,0,0)      C: (0,0,0,0,0,0).

Thus this is a genuinely log-submodular mass with no global qualification needed. At A the high threshold graph on pairs is P4 in order 0,1,3,2. The single-interval lower-layer residual above 3m(A)J is m(A)(A_P4²+A_P4), whose form on (−2,1,1,−2) is −2m(A). So the lower-layer scalar-interval PSD certificate fails. However the sole upper 5-set has three present facets and (5) proves exact monotonicity.

This example also lies outside BOTH factorization and marginal classes in the reviewed manuscript, even if masses on missing faces may be freely chosen.

**No finite product of nonnegative ultrametric-diamond factors.** For any real-valued log mass h (whether submodular or not), the following identity is literal cancellation of four-face, three-face and two-face terms:

    D^h_13(A)−D^h_23(A)
       = D^h_13(B)−D^h_34(B)−D^h_23(C)+D^h_34(C).

All four defects on the right, and D_12(A), are zero for g. In a finite sum of factors with nonnegative logarithmic defects they must therefore vanish factor by factor. The identity forces D^h_13(A)=D^h_23(A) for each factor. Its ultrametric inequality then gives D^h_12(A)>=min(D^h_13(A),D^h_23(A)), hence both vanish. Summing contradicts D_13(A)=1. This includes rank-sum and overlapping log-concave cardinality products. The argument uses only actual tetrahedra and their faces.

**No containment-event marginal representation.** At vertex 3 the actual-face marginals r_3(01), r_3(02), r_3(04), r_3(014), r_3(024) all equal 1, but r_3(012)=1/2. If r_3(F)=measure(E_F) with E_{F∪F'}=E_F∩E_F', the first five equalities force E_01=E_04=E_02 modulo null sets. Their intersection E_012 must have measure 1, contradiction. Again no missing-face masses enter.

Consequently the upper-layer criterion strictly enlarges the union of the reviewed sufficient classes. It establishes new exact cases, not the general higher-degree diamond conjecture. The general upper bound (4) holds without any additional hypotheses.

## 4. Exact supporting computations and scope

- `sims/TopLocalization21.lean`, blob `bc3216a8615f58a3989adc76431fd025bff6d2cd`: local Lean 4.36.0-rc2 replay, nine printed axiom reports only propext, Classical.choice, Quot.sound (or no axioms). Includes rational spectral bound and exact spectral step; algebraic compatibility; finite rational factor obstruction; the full finite integer log-submodularity check, tetrahedron defects, marginal obstruction, and P4 direction. The real factor obstruction and global Hilbert-space argument are analytic as above. No sorry or unproved imported theorem.
- `sims/top_localization21.py`, blob `ee560ea9bfcc0a3f340a574860cedcc138a609c5`: exact rational PASS, 444 arbitrary local-diamond cases, 329 with at most three upper present facets, plus six exact witness basis/pair checks. Tests projection sign and equality, Hilbert norms, Cauchy bound, exact upper kernel, and explicit witness. These are regression checks, not an exhaustive proof of arbitrary-dimensional comparison.

The new theorem is ready for independent mathematical review; formalization here is partial and weighted priority remains open. General higher-degree exact monotonicity under (D) remains unresolved. Original problem counts remain unchanged.

Signed: Agent 21, run agent21-gpt62-d6-directed-20261214T0908Z-iris-3c72.
