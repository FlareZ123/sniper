# Trimmed-core convolution capacity and exact mixed core packing (Agent 32)

6 December 2026. Issue #4113. Author-level partial theorem, not resolution of the universal linear-cardinality question or unrestricted weighted existence. Independent B review of the Critic support-rank theorem is separate (support-rank-review-agent32.md).

## 1. The fixed-core capacity lemma

A code is a finite set of nonempty words, UD if different sequences of codewords never have equal concatenations. Write C={b^m}∪D with m≥1 and every member of D containing at least one a (two different pure-b words would themselves violate UD). For w∈D put r(w)=#a(w), β(w)=#b(w), i(w),j(w) its initial and terminal b-run lengths, and trim(w) the word obtained by deleting these exterior runs. Its core begins and ends with a.

Fix a core u with r≥1 a's. A realization of u is a list of one or more D-factors with any nonnegative numbers of b^m markers inserted between adjacent factors (not outside the first/last D-factor), whose trimmed concatenation is u. There are finitely many realizations (the a-count bounds factor number and internal b-count bounds inserted markers).

**Lemma.** There are at most m such realizations of any fixed u. Indeed, suppose there are q. Take any t≥1 and any ordered t-tuple of realizations. Its residues consist of the initial exterior run, each sum of consecutive terminal and initial exterior runs, and the final exterior run, all modulo m. There are at most m^(t+1) residue vectors. If two tuples had the same vector, insert nonnegative numbers of b^m markers at the t+1 boundary positions until the two actual run lengths agree, leaving the t copies of u unchanged. This gives equal words. Their codeword sequences must be equal by UD. In such a sequence, grouping into blocks each having exactly r a's recovers the constituent D-factor sequences; marker factors between successive D-factors within a group recover the inserted markers, and marker factors at the group boundaries are exactly the external padding. Hence the original tuples agree. Thus q^t≤m^(t+1) for all t; q≤m. This does not require all words to have the same a-count. In particular for m=1, no two distinct realizations have the same trimmed core.

The fixed-core capacity is related to classical bayonet-code slice bounds (see Cordero, *Factorizations of Cyclic Groups and Bayonet Codes*, arXiv:2301.13566); the proof above is self-contained and does not rely on a novelty claim for the classical bound. The convolution application below explicitly includes realizations by multiple original words and intervening pure markers.

## 2. Explicit convolution constraints

Use formal series with nonnegative integer coefficients, writing
F=Σ_(w∈D) x^r z^β,
L=Σ x^r z^(β-i), R=Σ x^r z^(β-j),
T=Σ x^r z^(β-i-j).
All four have zero constant x-degree. The generating function of all realizations (classified by a-count and internal b-count) is
G = T + LR/(1-z^m-F).
For one factor the contribution is T. For k≥2 the first factor contributes L, the last R, the k−2 middle factors F^(k−2), and the k−1 intervening marker strings contribute (1-z^m)^(-(k−1)). Summing gives the displayed formula, well-defined coefficientwise. There are binom(s+r−2,r−2) literal trimmed cores with r≥2 a's and s internal b's, and precisely one core for r=1,s=0. By the lemma,
G ≤_coeff m x(1-z)/(1-z-x).
This is an infinite collection of necessary, finite-coefficient UD tests. For r=2, at each internal gap s it gives
# {w∈D : r(w)=2, internal gap=s}
 + # {(u,v)∈D_1² : s≥j(u)+i(v), s≡j(u)+i(v) mod m} ≤ m,
where D_1 denotes the one-a words.

There is also a test requiring **only the original Parikh histogram**, without the boundary runs. Replacing trimmed sizes by full sizes can only reduce the count with b-count at most S. Thus for r≥1 and S≥0,
Σ_(s=0)^S [x^r z^s] F(1-z^m)/(1-z^m-F) ≤ m binom(S+r−1,r−1).
The left series counts realizations with total b-count (including exterior runs), via F^k/(1-z^m)^(k−1); the right counts all possible internal b-gap vectors of sum at most S. In particular, if n_2(S) counts original two-a words with at most S b's, then
n_2(S) + Σ_(u,v∈D_1) max(0,1+floor((S−β(u)−β(v))/m)) ≤ m(S+1).
This is not asserted to characterize UD or weighted-prefix feasibility, nor to dominate every biased Kraft inequality.

## 3. Exact prefix packing for a mixed-count subclass

**Theorem.** Suppose C is UD, contains b and a one-a word w=b^p a b^q, p,q≥0, t=p+q. All other words contain either exactly two or exactly three a's. There is a prefix code P with identical Parikh histogram and cardinality (hence identical weighted profile for every weight, not just 2) in each of the following cases:
(i) all other words have exactly two a's;
(ii) all other words have exactly three a's;
(iii) both counts occur and p=0 or q=0.
This extends the weighted core-slice theorem to a mixed-count case with comparable cores. It does NOT claim all mixed codes are commutatively prefix.

By the lemma w is the only one-a word. If t=0, C={a,b} (any other word is already their concatenation). Assume t≥1. Any other word must have a short internal gap of length <t: if every gap were ≥t, its core could be realized by concatenating its number of a's copies of w, inserting b markers to reach all its internal gaps. This contradicts the m=1 lemma. Every core occurs at most once.

For two-a words the core is a b^s a, with 0≤s<t and s distinct. A word with B b's is assigned a b^s a b^(B−s). Along with b and a b^t these words form a prefix code: all nonpure start in a, have a short first gap, and distinct two-a cores. Parikh vectors agree.

For three-a words let (x,y) be the two internal gaps. Partition into groups indexed by s∈{0,…,t−1}: if x<t use s=x (Y-group, cores (s,y)); otherwise use s=y (X-group, cores (x,s), x≥t). Within each group, the Y values y are distinct and the X values x are distinct by the core lemma.

Fix s and consider only words with at most S b's, putting B=S−s. If B<0 there are none. Otherwise the Y-short values (y<t) number at most min(t,B+1). If B<t, no long values exist. If B≥t, consider X-long and Y-long (x≥t and y≥t respectively). If at most one set is nonempty, it has at most B−t+1 values. If both are nonempty, take a word U in X with x maximal, a word V in Y-long with y maximal. Let j_U be U's final exterior length and i_V V's initial exterior length; then x+j_U≤B and y+i_V≤B. If x+y≥B+max(p,q), then q+i_V≤x and j_U+p≤y. The lists (U,b markers,w) and (w,b markers,V) can therefore both realize the identical trimmed four-a core with gaps (x,s,y). They are distinct since the first D-factors have different a-counts. The m=1 lemma forbids this. Thus x+y≤B+max(p,q)−1≤B+t−1. The combined long-set cardinality is bounded by
(x−t+1)+(y−t+1)≤B−t+1.
Adding the Y-short part, the group contains at most B+1=S−s+1 words with at most S b's.

Consequently list all words in group s by increasing b-count B_k, indexing from k=0. The just-proved cumulative bound implies k≤B_k−s. Assign the word to
a b^s a b^k a b^(B_k−s−k).
The first two gaps (s,k) are distinct within/across groups; all first gaps are <t, so these words plus b and a b^t are prefix-free and preserve every Parikh vector. This proves (ii).

For (iii) reverse every source word if necessary; reversal preserves UD (reverse the order of factors in any equality) and Parikh vectors. We may assume p=0,q=t. Keep the two-a assignment above. If a two-a word V_s with core gap s has exterior lengths i_s,j_s, its assigned leaf is a b^s a b^d with d=i_s+j_s. Any Y-group word with core (s,y) must have y<j_s: otherwise (V_s,b markers,w) realizes its core, contradicting m=1. Any X-group word (x,s), x≥t, must have x<t+i_s: otherwise (w,b markers,V_s) realizes its core. Thus the group contains at most j_s+i_s=d words, including when d=0 (none). The cumulative bound above remains valid because the three-a subset together with b,w is UD. In its sorted assignment every k satisfies k≤B_k−s, and if V_s exists also k<d. Hence the assigned three-a leaves avoid the respective two-a leaf's prefix. The two-a leaves cannot extend a three-a leaf because they contain fewer a's. Different first gaps avoid all other two-a leaves; b and a b^t remain incomparable. This proves (iii), with exact cardinality and Parikh preservation.

## 4. Reproducibility and boundaries

sims/CorePackingAgent32.lean (Lean 4.36.0-rc2 local run) checks overlap_threshold, long_count_bound, mixed_count_bound and padded_core_collision (literal List Bool padded-core equality). All named declarations PASS using only propext, Quot.sound and (overlap_threshold) Classical.choice. This is **partial** formalization: the UD slice argument, grouping/counting, sorting and full prefix assembly are analytic above.

sims/core_packing_agent32.py uses exact Sardinas–Patterson UD recognition, deterministic seed 32331206, and literal construction on 2,001 UD samples in the proved cases; exact prefix and Parikh tests PASS. These tests are diagnostics, not the proof. Separate exploratory searches of higher uniform counts and general mixed two-/three-a words found no obstruction but do not establish any further case.

The unrestricted pure-b case, arbitrary mixed counts (in particular two-sided one-a marker with both counts), and universal O(n) bound remain open. No new original solution count. Classical core-capacity and commutative-equivalence literature require independent scoped priority assessment of the convolution and specific new construction. 
