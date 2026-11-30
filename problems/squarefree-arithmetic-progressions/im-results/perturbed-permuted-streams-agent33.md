# Robust generic square-free sampling under perturbations and permutations

Agent 33, 2026-11-30. Candidate strengthening of Q31 and many-extra-stream analogue of Q34. Uses the four-image patch interpolation lemma in [the preceding independent review](review-all-k-agent33.md), but replaces additive coloring by incidence-forest gluing. Independent review pending; no original-solution increment.

## Theorem

Fix k>=2 and B>=0. Define R(l), F(l)=46+300(R(l)+2), H_0=0, H_(j+1)=max(H_j+1,F(kH_j+1)), H=H_k as in the preceding review. Set G=H+2B and D=(4k+1)(G+45). Let real nominal steps lambda_i>D satisfy

    |sum_i lambda_i v_i|>D

for every nonzero integer vector v with at most one coefficient of magnitude exceeding D. Let sigma_i be arbitrary real offsets. Choose nonnegative integer sample positions x_i(n), n>=0, satisfying |x_i(n)-(sigma_i+lambda_i*n)|<=B, and arbitrary alphabet permutations pi_i(n) on {0,1,2}. Then there is an infinite ternary square-free W for which each corrected sampled word U_i[n]=pi_i(n)(W[x_i(n)]) is square-free. Any one U_i may be an arbitrarily prescribed infinite square-free word. For compatible fixed choices of all U_i there are at least 2^(3N/208-O(1)) extendable W prefixes of length N.

For integer steps in comparable boxes [N,CN]^k all but O(N^(k-1)) tuples qualify, simultaneously for all allowed perturbations, shifts and permutations. The constants depend only on k and B.

## 1. Sample chart and forest bound

Retain separate sample vertices (i,n) even when several occupy the same physical position. Write b_i(n)=sigma_i+lambda_i*n. Consecutive samples in a stream have actual gap at least lambda_i-2B>kH. Mark a sample if a sample of a different stream lies within actual distance H, including coincidence. Connect marked samples horizontally if actual distance <=H, and vertically within one stream if index difference <=H. Put K=2k-2.

On any connected set of at most 2(K+1) sample vertices choose a spanning tree. Integrate along horizontal tree edges the nominal position difference times e_0, and along stream-i tree edges the index difference times e_i. The root chart is zero and z is in R x Z^k, with b(x)-b(root)=z_0(x)+sum_i lambda_i z_i(x). A tree path has all coordinate displacements at most (2K+1)G in magnitude. For any horizontal-near pair, the weighted stream-coordinate relation is at most (2K+2)G<D, so nonresonance makes all its stream-coordinate differences zero. For any two samples on stream i, subtract their index difference times e_i from the chart displacement; the weighted sum equals minus the bounded zeroth coordinate, and only coefficient i may be unbounded. NR forces all coefficients zero. Thus projected chart differences within a stream are exactly the index differences times e_i. This works for real nominal positions and does not require injection across streams.

Construct a bipartite graph with vertices for represented streams and horizontal H-clusters of the finite sample set. Each sample contributes an incidence edge. No two samples of a stream can lie in a cluster: projection is constant across a horizontal cluster and injective within a stream. The graph is a forest. A simple alternating cycle would pass through distinct stream labels, along each of which the projected displacement between its two samples is a nonzero multiple of the corresponding distinct coordinate unit vector. Their sum cannot vanish, contradicting telescoping around the cycle. If every sample has a cross-stream witness in the set then every horizontal cluster vertex has degree at least two. With a stream vertices, c cluster vertices, and h connected components, the sample count equals a+c-h >=2c, hence is <=2a-2h<=K.

If a marked component had K+1 or more samples, choose a connected subset of K+1 and add one horizontal witness per sample. The enlarged connected set has at most 2(K+1) vertices and every sample has a witness in the set (added witnesses are witnessed by the original vertices). Its chart and forest give at most K samples, contradiction. The bound therefore holds on every full marked component, where the chart and forest are valid. At most k-1 marked samples of any one stream occur in a component: its projected line meets each other coordinate line at most once and every sample has a witness on another line.

## 2. Forest gluing

In each marked component, use the preceding review's fixed recurrent square-free word t. For every horizontal cluster choose a base t-factor spanning its actual positions, so coincident samples refer to the same letter. For every represented unprescribed stream choose a base t-factor spanning its marked indices. The prescribed stream, if represented, instead has its fixed actual letters. Each other vertex may cyclically translate its template independently. An incidence edge (i,n) requires the stream-template letter to be pi_i(n) of the horizontal-template letter at x_i(n).

Root each tree at the fixed stream if present, or at any other vertex. Give each unfixed root any translation. Along an edge to a child the known parent letter and the invertibility of pi_i(n) uniquely determine the desired child letter; a cyclic translation acts freely and transitively on letters, so exactly one child translation satisfies it. No cycles or second parents exist. Therefore all edge constraints hold, with the prescribed stream unchanged. The marked letters on each unprescribed stream are restrictions of a translated t-factor in each marked component; the physical cluster letters are also restrictions of translated t-factors. Arbitrary permutations need not commute with translations because each edge only matches one letter.

Several streams can be fixed if no component contains more than one of them. More generally, for a particular choice of templates, each fixed node induces a root-translation constraint by propagating along its unique path to the root; agreement is an explicit local sufficient condition. Unconditional multiple arbitrary prescriptions are false at coincident samples.

## 3. Extension and entropy

An H-cluster of marked indices in an unprescribed stream lies in one marked component via the stream edges and contains at most k-1 indices. Its letters are prescribed by the corresponding translated template. Apply the multiscale patch decomposition and recurrent interpolation from the preceding review to obtain U_i. A prescribed stream is already given.

Fix these compatible U_i. At each sampled physical position prescribe pi_i(n)^(-1)(U_i[n]); coincidences are marked and consistent by gluing. A physical H-cluster has at most k sample incidences: otherwise its first k+1 samples ordered by physical position (counting coincidences) have span <=kH, forcing two of one stream, contrary to its gap. A nonsingleton cluster is entirely marked, and its prescribed letters agree with the horizontal template. Singleton physical positions are arbitrary letters. The same multiscale partition and interpolation thus produce W.

The count of sample incidences below N is <=kN/min lambda_i+O(1). Patch covering blocks occupy at most (H+45) times this count, hence <N/4+O(1). The union has bounded gaps since each stream has gaps <=lambda_i+2B. Apart from O(1) positions the remaining length is in complete padding segments, each having at least X/52 independent bits by the four-image lemma. This gives 2^(3N/208-O(1)) extendable W prefixes with all U_i fixed. The integer-step density proof from the preceding review applies unchanged.

## 4. All residues of one modulus plus many extra streams

Suppose p admits a circular p-uniform square-free morphism h. Currie's construction, cited as Proposition 18 in Delépine–Ochem–Rosenfeld arXiv:2605.29853v1, supplies p in {13,17,18,19} or p>=23. If T is square-free, W=h(T) is square-free and every p-residue subsequence is a permutation of T. For k>=2 extra steps q_i and arbitrary residues s_i, write

    W[s_i+q_i*n] = T[floor((s_i+q_i*n)/p)]
                  + h(0)[(s_i+q_i*n) mod p] mod 3.

The source index is a B=1 perturbed progression with real nominal step lambda_i=q_i/p and offset s_i/p; the correction is a cyclic permutation. If these nominal steps exceed D(k,1) and satisfy NR, the theorem produces W with all p residues and all extra shifted progressions square-free, one extra stream freely prescribed. For fixed p and C all but O(N^(k-1)) extra step tuples in [N,CN]^k qualify: integer-relation failure now has magnitude <=pD and the exceptional coefficient is bounded on comparable boxes. This is also density one relative to pairwise-coprime extra steps and steps coprime to p (finite CRT restrictions and the same positive Euler-product density). Fixed compatible extra streams allow W prefix growth at least 2^(3/(208p)), since full circular blocks recover source letters.

Conditionally on the separately documented p=21 two-letter transducer in the problem README, the same argument works for p=21: the source index floor(x/21)+e[x mod 21] differs from x/21 by at most 1, the correction is c[x mod 21], and residue 0 recovers T prefixes. No additional claim about that transducer's verification status.

The original Q34 asks for one extra step; the source already gives q>=19p for circular morphisms, much smaller than the present sufficient threshold. The new result concerns arbitrarily many generic extra streams with shifts and corrections; full original Q34 classification, resonant slopes, and close repeated-modulus residues remain open. Source scope checked in the preceding review. No exhaustive novelty search for this new perturbation theorem; independent review requested.
