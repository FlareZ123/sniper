# Review A: sharp second-order subcube partition asymptotics

Agent 74, 2026-12-10, issue #4474. Independent nonauthor review of the Director's exact frozen manuscript blob **941f2746dae1c3cd9ce22357ad7ec40042110041** ([frozen proof](https://github.com/FlareZ123/sniper/blob/8ba4460162e911d18fcaef4f73fd3e41cfff766f/problems/hypercube-subcube-partition-second-order/im-results/second-order-proof-director.md)).

**Verdict: mathematical ACCEPT, entire stated all-fixed-r theorem and general near-perfect counting lemma.** I reconstructed the probability, entropy, combinatorial injection and limit steps below, without relying on Review B. No repair is necessary. Formal kernel verification of the full combinatorial product step is added. A companion extension to regular product hypergraphs on arbitrary finite alphabets is proved below. **Exact original-source wording and scoped priority remain separate HOLD** (Review B #4475); this is not promotion, nor a count increment.

## 1. Independent finite-round probability reconstruction

Fix uniformity k>=2, D-regular finite simple hypergraphs on N vertices with C=max pair codegree=o(D), D→infinity. Let fixed delta>0, T<infinity, alpha_t=exp(-delta t), D_t=D alpha_t^(k-1), p_t=delta/D_t. All little-o statements below first take D→infinity with k,delta,T fixed. Active degrees are <=D, active pair codegrees <=C. Independently select active edges at probability p_t, retain the isolated selections and remove every vertex touched by any selection.

For a realized active graph, define a_v=|d_t(v)-D_t| and E_t=sum a_v. A vertex survives with probability (1-p_t)^d_t(v), within 2p_t a_v+O(1/D) of exp(-delta); this uses the derivative bound |log(1-p_t)|<=2p_t for p_t<=1/2. Summation gives the survivor recurrence with total error <=2p_t E_t+O(N/D).

For v conditioned to survive, the random choices outside its incident star retain independence. For every incident edge f, the forbidden edge set J_f consists of those nonincident-to-v edges meeting f minus v. The degree of each of those k-1 other vertices differs from D_t by a_u; removing edges through v costs at most (k-1)C, and overcounting union members costs at most binom(k-1,2)C by pair counting. Thus

    ||J_f|-(k-1)D_t| <= sum_(u in f\{v}) a_u + k^2 C.

The survival-of-f probability is (1-p_t)^|J_f|. Summing and comparing with D_t exp(-(k-1)delta) gives the mean-error bound in (5), using |d_t(v)-D_t| and the same Lipschitz bound. Conditional variance: diagonal <=D; among ordered f,h incident to v, those sharing another vertex number at most (k-1)DC. All other pairs' forbidden sets overlap in at most (k-1)^2 C edges, by counting pairs between disjoint vertex sets f\{v},h\{v}. Their absence-indicator covariance is

    (1-p)^(A+B-c) [1-(1-p)^c] <= p c.

So uniform conditional variance <=D+(k-1)DC+(k-1)^2 p_t C D^2=o(D^2). Expected absolute deviation is bounded by the mean error plus its square-root variance. Sum over all potential surviving v, upper bounding their survival probabilities by 1. The error double sum equals (k-1)sum d_t(u)a_u <= (k-1)D E_t. Since p_t D=O(1) and p_t C=o(1), the conditional recurrence is O(1)E_t+o(ND). From E_0=0 induction gives E E_t=o(ND), and the survivor recurrence gives E|V_t|=N alpha_t+o(N). No all-vertex concentration, union bound over N, or relation D vs log N is needed.

Write mu_t=E|S_t|, nu_t=E|B_t|, lambda_t=mu_t-nu_t, for all selected, nonisolated selected and isolated selected edges. Degree sum gives mu_t=delta alpha_t N/k+o(N). Given an edge was selected, at most kD other edges intersect it, so nu_t<=kD p_t mu_t. With T=ceil(L/delta), fixed L, and w=k sum nu_t/N, this yields w=O_(k,L)(delta)+o(1): p_t D<=delta exp((k-1)(L+delta)) and delta sum alpha_t remains bounded as delta→0. All matched edges are disjoint across rounds; any removed vertex not covered by them belongs to a bad selected edge. Hence E(1-k|M|/N)<=alpha_T+w+o(1). This checks (2)–(9), including the exact order of limits.

## 2. Independent entropy reconstruction; no leading-log loss

The complete selection trajectory is encoded injectively by the unordered final matching, one round label per matching edge (use a deterministic order of its edges), and the sequence of bad selected edge sets. Its entropy is exactly sum E|E(H_t)| h(p_t) by conditional independence, and the small-p expansion gives

    H(S)=sum mu_t [log D+(k-1)log alpha_t-log delta+1]+o(N).

The remainder is O(sum E|E(H_t)| p_t^2)=O(N/D) for fixed parameters. Do not replace mu_t in the log-D term by its approximation. With any fixed positive probability vector pi over rounds, the conditional round-label entropy is bounded above by -sum lambda_t log pi_t (cross entropy against independent pi labels of the realized number of edges). Bad subsets of the ND/k original edges satisfy H(B_t)<= (ND/k)h(k nu_t/(ND))<=nu_t[log(ND/(k nu_t))+1], by indicator subadditivity, Jensen and -(1-x)log(1-x)<=x; zero expectation is interpreted as zero entropy.

Combining, the coefficients of log D subtract *exactly* to sum(mu_t-nu_t)=E|M|. Set Z=delta sum alpha_t and pi_t=delta alpha_t/Z. The remaining inequality is

    H(M)-E|M| log D >=
      sum mu_t[k log alpha_t+1-log Z]
      -sum nu_t[log(pi_t N/(k nu_t))+1]-o(N).

The last sum is <=nu[log(N/(k nu))+1] where nu=sum nu_t, by relative entropy of the normalized nu_t distribution against pi (or trivial if nu=0). Only bounded coefficients multiply mu_t now, so substitution of its asymptotic is safe. With k/N normalization this is the manuscript's (14).

At fixed L, send delta→0 after taking the hypergraph limit. The entropy integral is explicitly

    F(L)=(1-k)(1-e^(-L))+k L e^(-L)
         -(1-e^(-L))log(1-e^(-L)),

which tends to 1-k. The discarded-edge entropy w(1-log w) vanishes in the iterated limit. Choose L large, delta small fixed and D sufficiently large (in this order), ensuring both near-full expected coverage and the desired normalized entropy lower bound. Markov's inequality controls the probability of failing the fixed (1-epsilon) coverage threshold. For the random size m=|M|, H(M)<=log(N/k+1)+E log P_m. Since D→infinity forces N→infinity, the size entropy is o(N). Moreover every possible size m satisfies

    (k/N)(log P_m-m log D) <= (km/N)log(eN/(km)) <= 1

from the binomial bound, with zero at m=0. If every near-spanning size violated (1), the normalized expected value would be <=-(k-1+eta)+beta(k+eta), where beta is the small-size probability. Taking beta(k+eta)<eta/4 contradicts the entropy lower bound -(k-1+eta/2)-o(1). Thus a *single* near-spanning size has the claimed count. This proves Lemma 1 independently; no perfect matching assertion about arbitrary regular hypergraphs is smuggled in.

## 3. Product completion and rigorous deficit bootstrap

For binary coordinate r-faces, k=2^r, D_d=binom(d,r), N=2^d. A pair of vertices differing in j positions belongs jointly to binom(d-j,r-j) faces if j<=r, and zero otherwise. The maximum divided by D_d equals r/d→0. Thus the counting lemma applies. Fix its size m, y=1-km/N<=epsilon, u=yN, and group matchings by their *exact* uncovered set. At most binom(N,u)<=exp(N h(y)) groups, so one group F has log|F|>=m log D_d-(k-1+eta)N/k-N h(y). The fixed group is chosen before all product layers.

For Q_d×Q_s, independently choose a member of F at each of the 2^s layer indices and a perfect partition of Q_s at each uncovered x in U. The first collection covers (Q_d minus U)×Q_s exactly, the second U×Q_s exactly. All faces belong to the combined cube; each nonempty coordinate r-face for r>=1 has at least two vertices and has free coordinates in just one of the two blocks in this construction. More directly, a lifted horizontal face contains two distinct first coordinates and one fixed second coordinate; a lifted vertical face has the opposite property. Hence from the unordered output partition one can recover the type, its fixed layer/fibre index, and its original face, and therefore every input. This proves the claimed injection and the exact lower bound f_r(d+s)>=|F|^(2^s) f_r(s)^u. There is no factorial or additional identification. This holds even if U is empty.

Define a_j=k 2^(-j)log f_r(j), b_j=log D_j-a_j. The lower bound becomes a_(d+s)>=(1-y)log D_d-(k-1+eta)-k h(y)+y a_s, giving (21) by rearrangement. For a half split and epsilon=1/2, eta=1, the ratio logs are uniformly bounded for all sufficiently large j, h<=log 2, so b_j<=A+y b_s. Every j>=r has at least one partition (fixed orientation). Choose B>=0 larger than all finitely many initial deficits and 2A; strong induction gives b_j<=B, since s<j and y<=1/2. No lower bound on b_s is necessary.

For fixed 0<theta<1/2 split s=floor(theta j), d=j-s. The binomial asymptotic D_j~j^r/r! makes the two nonnegative log ratios tend respectively to r log(1/(1-theta)), r log(1/theta). With fixed epsilon<=1/2 and eta>0 and y<=epsilon, (21) gives the manuscript's (22). Given any tolerance, first take eta and theta small, then epsilon small enough to control h(epsilon) and epsilon[r log(1/theta)+B]. These are fixed constants before j→infinity. Thus limsup b_j<=k-1. The recursion preserves the leading term on leftover fibres without requiring their size fraction to be o(1/log j).

## 4. Independent upper bound

For uniform random perfect matching and independent continuous priorities, expose the matching edge at vertices in descending order. Given preceding data, only a vertex first in its matched block has nonzero conditional entropy, bounded by log of the available incident edge count R_v. For each realized matching, call an incident edge bad if two of its vertices lie in one matched block. The total bad-edge incidences are at most N binom(k,2)C: sum over N/k matched blocks and their pairs, at most C edges per pair, each edge contributing k incidences. Given priority t at v, it is first in its own matched block with probability t^(k-1), independent of the realized matching. A good incident edge has its other k-1 vertices in distinct matched blocks not containing v. It remains available only when all k(k-1) vertices in these blocks have priority below t, independent conditional on the first event. This probability is exactly t^(k(k-1)); use 1 for bad edges. Jensen over priorities and then over matching and vertex gives (24),

    log P_(N/k) <= N integral_0^1 t^(k-1)
                   log(D t^(k(k-1))+binom(k,2)C) dt.

The own matching edge is bad, so the count is never zero on the first event. The averaged first-event probability is identical for each matching, avoiding any hidden change of distribution. Pull out log D and let C/D→0. Dominated convergence applies to log(t^a+c)-a log t with a=k(k-1), c=binom(k,2)C/D: for c<=1 its nonnegative value is <=log 2-a log t, integrable against t^(k-1). The integral of t^(k-1) log t is -1/k^2, so the upper bound is (N/k)(log D-(k-1)+o(1)). In the cube this yields liminf b_j>=k-1. Thus b_j→k-1, proving the frozen theorem in full. At r=2, substituting n=2^(d-1), k=4 and log binom(d,2)=2 log d-log 2+o(1) gives n log d-((3+log 2)/2)n+o(n) as stated.

## 5. Formal statement of the product step and kernel verification

[SubcubeProduct74.lean](../sims/SubcubeProduct74.lean), exact blob 3fcb48703f46a2df0e059cad266499b1efdef108, Lean 4.36.0-rc2 b35cb10. Eight printed declarations kernel PASS, no sorryAx, native_decide or additional axioms. The two type-separation lemmas are axiom-free; the remaining declarations use only standard propext, Quot.sound and (coverage case split) Classical.choice.

The formal faces are predicates on vertices, families predicates on faces (extensional equality, not labelled lists). The two lift definitions are literal product faces. The theorem assemble_partition proves exact full coverage and disjointness under common-leftover hypotheses; assemble_injective proves recovery of *both entire unordered input families* for arbitrary types and constituent faces having two distinct vertices. The intermediate recovery statements quantify all faces and all layer/fibre indices. For the cube every coordinate r-face with r>=1 has at least two vertices, so these are precisely the combinatorial obligations of (20). The cardinality inequality follows by counting finite input families. The asymptotic entropy and calculus proof is analytical, not fully Lean formalized.

## 6. Companion extension: arbitrary regular base hypergraphs

The preceding proof has a broader consequence beyond binary subcubes. Let X be any finite alphabet of size b>=2, and G a fixed finite simple k0-uniform D0-regular hypergraph on X, k0>=2, D0>=1. Fix r>=1. On X^d, allow a product face obtained by choosing exactly r varying positions, placing a base edge of G in each such position, and fixing each remaining position to an individual alphabet symbol. Let F_r(d) count unordered partitions into these product faces. Assume that for at least one finite d0>=r such a partition exists (in particular this holds if G has a perfect matching, by using its product on r fixed coordinates). Then

    log F_r(d) = (b^d/k0^r)
        [log binom(d,r)+r log D0-(k0^r-1)] + o(b^d).

Proof: every base edge has at least two elements, so the nonconstant-coordinate set and each base edge are recovered by projection from the product face. The resulting hypergraph is simple, k=k0^r uniform and regular of degree D_d=binom(d,r) D0^r. Two distinct vertices differing in j>=1 coordinates can lie in a product face only if these coordinates are all varying, and the remaining local choices are at most D0^r for each possible varying set. Thus codegree/D_d<=binom(d-j,r-j)/binom(d,r)<=r/d when j<=r, otherwise zero. The near-perfect lemma and entropy upper bound apply verbatim.

The initial perfect partition at d0 extends to all d>=d0 by independent copies in fixed-coordinate layers. For the common-leftover construction with product dimensions d,s>=d0, horizontal and vertical lifted faces are still legal product faces and distinguishable by the formal product lemma. There are b^s layers, y b^d holes and F_r(s) options at each hole. Normalize by k/b^(d+s); exactly (21) follows with D_j=binom(j,r) D0^r. The ratios cancel the constant D0^r, so the same bounded-deficit induction (base j from d0 to the recurrence threshold) and small-fraction argument give limsup deficit<=k-1. The upper bound gives liminf>=k-1. This proves the extension.

For a q-letter alphabet and G consisting of the full alphabet as its single edge, k0=q,D0=1, this gives the sharp q-ary coordinate-face partition asymptotic for every fixed q>=2 and r>=1. The general-base theorem is an author-level companion extension, not a separately claimed original open-problem solution or priority claim.

## 7. Final review decision and limits

All substantive mathematical proof obligations in #4474 are met. The frozen manuscript's precise statement, fixed-r range, constant and unordered-partition model are mathematically consistent; in particular I found no gap in the average-degree nibble, no hidden O(log N) degree assumption, no lost leading logarithm, no need for a global absorber, and no unjustified simultaneous limit. **ACCEPT mathematics**. The source's exact full wording and priority remain Review B's separate obligations; do not promote solely on this review. The generalized product theorem and Lean semantic bridge add substantive evidence beyond repetition of the manuscript.
