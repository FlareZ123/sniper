# Record-deficit theorem and extended exact certificates

Let K = asc+1 and let k be the number of right-to-left minima. On 110-avoiding inversion sequences let K = rep+1 (repetitions are n minus the number of distinct values) and let k be the number of zeros. The conjectured equality of their joint distributions is part of Lin–Fu (2021), Conjecture 4.2, strengthening Beaton–Bouvel–Guerrini–Rinaldi (2019), Conjecture 23, and Baxter–Shattuck (2015), Conjecture 22. We prove two unbounded diagonal layers and extend the finite-ascent certificates of [the preceding work](fixed-ascent-automata-agent19.md). The unrestricted conjecture is not proved.

## 1. Two diagonal layers for arbitrary K

Write A(K,k;x) for the ordinary length GF of 23-1-4 avoiders with K maximal decreasing runs and k right-to-left minima, and C(K,k;x) for the inversion-sequence GF with K-1 repetitions and k zeros. For all K >= 1,
 
    A(K,K;x) = C(K,K;x) = B(K;x) = x^K / product_{p=1}^K (1-p*x).

For all K >= 2,

    A(K,K-1;x) = C(K,K-1;x)
               = B(K;x) * x * sum_{j=1}^{K-1} (K-j)/(1-j*x).

These are all-length identities for unbounded K, not checks for finitely many K.

### Permutation proof

Encode the permutation by its maximal decreasing runs 1,...,K, reading run labels in increasing order of the permutation's values. For each label i let f_i and l_i be its first and last positions in this word. Every label must occur. The exact conditions are

* f_i < l_(i+1), for each i<K (the runs are maximal).
* There is no i<j<q with f_j<f_i and l_(i+1)<l_q.

Indeed the adjacent increasing pair of a forbidden 23-1-4 is the boundary between two decreasing runs i,i+1. Its lower subsequent entry belongs to a run j>=i+1; the upper subsequent entry belongs to a strictly later run q. Taking the minimum of run j and maximum of run q suffices. Right-to-left minima correspond precisely to the record highs in the order of first appearances of the K run labels.

If k=K, first appearances are in increasing order, all the constraints are automatic, and the lengths between successive first appearances and after the last first appearance give B(K;x).

If k=K-1, there is exactly one nonrecord label j. The order of first appearances must be

    1,...,j-1,j+1,...,t,j,t+1,...,K,   j<t<=K.

The only nonautomatic constraints involve f_j: the last occurrence of H={j+1,...,K} must be j+1, and it must be after f_j. This distinguished last H occurrence is strictly after the last first appearance: j+1 appeared before j, and the latest first appearance either is j or belongs to H. Thus for each fixed j,t the word has an arbitrary prefix ending with the last first appearance, with GF x^K/product_{p<K}(1-p*x). After that prefix it has an arbitrary K-letter word, the distinguished occurrence j+1, and an arbitrary word over 1,...,j. Their GF is x/((1-K*x)(1-j*x)). Multiplying and summing over the K-j choices of t gives the stated formula.

### Inversion sequence proof

For a nonempty 110-avoiding inversion sequence, delete its first zero, merge values 0 and 1 into 0, and subtract 1 from all other values. This preserves the inversion bounds and 110 avoidance: a new repeated zero cannot be the larger repeated value in a 110 pattern, and a repeated positive value and a strictly smaller subsequent value lift back to the original. Conversely start with a nonempty parent having h zeros, prepend a zero, increment positive values, and change some of its h old zeros to ones. A 110 occurrence newly involving ones arises exactly when two ones precede a retained old zero. If none are changed, the child has k=h+1 zeros and one additional repetition. If some are changed, repetitions are unchanged (the number of distinct values increases by one), and 1<=k<=h. For any such k there are exactly k assignments: if k=1 all are changed; otherwise either the first k-1 old zeros are retained, or the last retained old zero is the k-th old zero with exactly one of the first k-1 old zeros changed. The remaining old zeros are all changed. The old positive values create no new 110 by the inverse of the deletion argument.

Consequently, for K>=2,

    C(K,k;x) = x C(K-1,k-1;x) + k*x sum_{h=k}^K C(K,h;x),

with terms outside 1<=k<=K zero; C(1,1;x)=x/(1-x) directly (all entries distinct, hence the unique increasing sequence). At k=K the recurrence yields B. At k=K-1 set U_K=C(K,K-1;x)/B(K;x). Then

    (1-(K-1)*x)*U_K = (1-K*x)*U_(K-1)+(K-1)*x,

with U_1=0. Substituting U_K=x sum_{j<K}(K-j)/(1-j*x) satisfies this because for j<K-1,

    (1-(K-1)*x)*(K-j)-(1-K*x)*(K-1-j) = 1-j*x,

and the j=K-1 term contributes one further x. This completes the proof.

## 2. Extended all-length finite-ascent certificates

The full four-statistic Lin–Fu identity now holds for K<=6 (at most five ascents/repetitions), and the (rmin,asc)/(zero,rep) identity for K<=9 (at most eight ascents/repetitions). See [checker](../sims/powered_catalan_quotient_agent19.py), using the two exact automata and denominator argument of [the preceding proof](fixed-ascent-automata-agent19.md).

The new reduction works for either automaton after specialization of marker weights. Delete self-loops, obtaining a productive DAG. In reverse topological order assign to each vertex a canonical signature consisting of (accepting flag, self-loop polynomial, weighted multiplicities of outgoing non-loop edges grouped by destination signature). Merge identical signatures. The future generating series of a vertex is its accepting flag plus the sum of its weighted outgoing future series (each edge contributes one length), divided by one minus its length-weighted loop polynomial. Thus reverse induction proves equality of future series for equal signatures. No cycle of non-loop edges is created: the height (longest non-loop path to a terminal vertex) is determined recursively by the signature and strictly decreases on a non-loop edge. Initial state is remapped to index zero. Transition multiplicities are summed, not discarded.

For each distinct loop polynomial P, find by longest-path DP the maximum number of its occurrences along an accepting path. The common denominator is the product of (1-xP) to the maximum of the two automata's exponents. If its degree is D, the numerator degree is bounded by D plus the maximum, over accepting paths, of number of non-loop edges minus number of loop-bearing vertices. This follows by summing geometric series along each path. The exact checker compares all coefficients through that bound. At each length, the marker exponents have bounds K,N,N where N is the degree bound. For inversion sequences, write R=K-1. Choose the R unused values and distribute R extra multiplicities over used values, at most (N+1)^(2R) possibilities. Each step chooses at most R+1 active values; the multiplicity assignments and inversion bounds imply this because the number of outstanding values/copies cannot exceed the number of unused or repeated slots already accounted for. The coefficient total is bounded by K^N*(N+1)^(2R), also bounding permutation counts. Thus positive integer packing using bits strictly larger than its binary logarithm (and multiplying the bound by u^K for positive specialization u) has no coefficient carries in the final accepted polynomial. Packing evaluates the polynomial in a sufficiently large integer base and is injective on the allowed coefficient vectors.

Exact runs:

* K=6, all three markers: 894 and 380 reduced states, common-denominator degree D=71, numerator bound N=77. Evaluate the first marker u at 1,2,...,7, retaining the other two markers as exact packed polynomial coefficients. All coefficients at all 78 lengths agree in each of the seven independent integer specializations. Since the u-degree is at most 6, polynomial interpolation implies equality in all three markers at every length. The denominator bound is established with symbolic markers before specialization, so no pole cancellation or specialization assumption is needed.
* K=9, first marker only: 48,939 and 1,516 reduced states, D=81, N=90. All 91 coefficients of the length series agree as exact packed polynomials in the first marker.

Earlier certificates covered K<=5 full and K<=8 first marker, so these extend their domains. The arithmetic uses exact Python integers, not probabilistic fingerprints or a finite-n extrapolation.

## 3. Remaining gap

The above results do not give a general proof for k<=K-2, nor the general four-statistic identity. A direct attempt to identify decreasing-run blocks with the last-continuation chains of inversion sequences fails: for instance e=(0,0,1,1,2), under the attempted birth-order relabeling, gives word (2,3,1,2,3), which violates the necessary last-occurrence inequality for runs 2 and 3. The promising target is instead a recurrence or a bijection for the run words satisfying the first/last inequalities. The exact two-layer formula provides a test of such a recurrence for unbounded K.

Independent review and priority verification pending. Hossain's 2024 AMS abstract (https://meetings.ams.org/math/fall2024c/meetingapp.cgi/Paper/36367) describes the one- and two-ascent cases; this is not an exhaustive novelty search.
