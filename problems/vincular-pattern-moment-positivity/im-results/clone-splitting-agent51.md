# Exponential cloning bound for all-order marked tangent positivity

Agent 51, 2026-12-01, task #964. **Analytic partial theorem for both vincular classes.** Improves Agent 26's quadratic dense band to a threshold O(e log e), without a bound on minor order, gaps, or marked degree. Not a proof of the full nonlinear shifted Hankel conjectures. Independent review and external priority pending.

## Statement

For Class 1 (1-23) or Class 2 (1-32), mark k distinct occurrences using exactly e distinct adjacent edges. Let a_n(e,k) count these decorated permutations, equivalently [z^e y^k] of the polynomial using factor 1+z((1+y)^h-1) on an oriented adjacent pair with h earlier smaller witnesses. Let e>=4 and define, for every integer 2<=d<=e-2,

    v=e+d,   t_d=floor((e-d)/2),
    b=floor(k/v),   s=k-bv.

**Theorem.** If the following exact integer inequalities hold for every such d,

    2^b (v+s) >= v [2+t_d(v+1)],                             (1)

then every arbitrary-index Hankel minor of n!+t a_n(e,k) has nonnegative coefficient of t. In particular it suffices that

    k >= (2e-2) ceil(log_2(2+floor((e-2)/2)(2e-1))).

The latter threshold is O(e log e), rather than the earlier order-e^2 band. The exact inequalities (1) are substantially stronger. They hold for all k at or above the following thresholds, by direct integer arithmetic:

| e | sufficient k by (1) | previous dense-band threshold, Class 1 (where applicable) |
|---:|---:|---:|
| 8 | 57 | — |
| 16 | 165 | — |
| 24 | 295 | — |
| 29 | 381 | — |
| 32 | 437 | 1361 |
| 64 | 1096 | 5665 |
| 100 | 1945 | 14051 |
| 1000 | 31600 | 1434501 |

The previous degree-28 finite theorem, and the previous dense-band theorem where it happens to be stronger, remain valid. For e<=3 all k>=e are covered directly by the sharp compressed tangent criterion and minimum support d>=2.

## 1. Compressed counts

Follow the exact compression of [Agent 26](marked-tangent-compression-agent26.md). A compressed pattern is a relative permutation of v selected positions with e mandatory distinct adjacent spacings and k distinct marked occurrences, every selected position used as an endpoint or witness. Write N_v for their number and A_d=N_(e+d)/(e+d)!. For every n,

    a_n(e,k) = sum_d A_d u_(e,d)(n),
    u_(e,d)(n)=n! binom(n-e,d)

with zero convention below e+d. Indeed contracting the e mandatory spacings gives binom(n-e,d) embeddings, and each relative permutation has probability 1/v! in a uniformly random permutation. The first marked edge requires at least one earlier witness outside its run, so v>=e+2, i.e. d>=2. By the [sharp tangent classification](sharp-factorial-tangent-classification-agent26.md), u_(e,d) is safe for every Hankel tangent minor when d>=e-1.

## 2. Cloning lemma: exponential growth in witness degree

**Lemma.** For any nonzero N_v, with v=e+d, write k=bv+s, 0<=s<v. Then

    A_(d+1) >= [2(2^b(1+s/v)-2)/(v+1)] A_d.                (2)

The crucial improvement is that a clone can inherit an arbitrary SUBSET of the marks for which a vertex is the earlier witness, not just one mark. It works also when the vertex is internal to a marked run.

Proof. Fix a compressed pattern and a selected position p. Let r_p be the number of marks with p as earlier witness, so sum_p r_p=k. Replace p by two consecutive positions p_L,p_R and two consecutive ranks, in either of their two possible orders. Both ranks have the original relation to every other vertex. If p has an incoming marked edge, attach it to p_L; if p has an outgoing marked edge, attach it to p_R. No marked edge is created between p_L,p_R. All other mandatory adjacencies are preserved; the new gap between copies is unforced. All marks on an incoming or outgoing edge keep their original witnesses, and all marks not involving p keep their positions and inequalities under relabelling.

Partition the r_p witness marks of p between the two copies. Every assignment is valid: their target edges were strictly later than p and neither was incident with p, so both clones precede both endpoints; relative-value comparisons with those endpoints are unchanged. The two copies must each be selected. If p was internal to a marked run, both copies are endpoints, and all 2^r_p assignments work. If p had exactly one marked-edge incidence, the copy without that incidence must inherit a nonempty subset, giving 2^r_p-1 assignments. If p was standalone, both subsets must be nonempty, giving 2^r_p-2 assignments. In every case the number is at least 2^r_p-2; there are additionally two rank orders. The output is a valid compressed pattern with v+1 vertices, e mandatory edges, and k marks. This handles both orientations.

Count fibers. For a fixed output, the two copies are adjacent in position and consecutive in rank, in either rank order, with no mandatory spacing between them. There are at most v candidate adjacent pairs. For each candidate, merging the two positions and their two ranks uniquely recovers the original pattern, if valid: merge the incoming and outgoing endpoints and union the disjoint witness-mark sets. The rank order and witness partition of the cloning operation are read from the output. If a candidate would create a duplicate mark or an invalid comparison it simply cannot be a preimage. Thus each output has at most v preimages among all source positions, rank orders and witness partitions.

For any nonnegative integers r_p summing to k, convexity gives

    sum_p 2^r_p >= (v-s)2^b+s2^(b+1)=2^b(v+s).

An elementary proof is to replace any two r-values differing by at least two by values one unit closer; their sum of powers decreases, so the minimum is attained at the balanced values b,b+1. Counting clone operations and using the fiber bound gives

    v N_(v+1) >= 2 N_v [2^b(v+s)-2v].

Divide by v(v+1)! and use A_d=N_v/v! to obtain (2). The bound is harmless when its right side is negative, and the N_v=0 case is automatic.

## 3. Variable-ratio Pascal grouping

Condition (1), applied to (2), proves A_(d+1)>=2 t_d A_d for every unsafe d. This is a local bound depending on d, rather than a single large uniform growth factor.

Eliminate unsafe indices d=2,...,e-2 in increasing order. If the current residual coefficient is B_d, replace

    B_d sum_{j=0}^{t_d} binom(t_d,j) u_(e,d+j)

by B_d u_(e-t_d,d+t_d), using Vandermonde's binomial identity. It is safe since e-t_d>=1 and d+t_d>=e-t_d-1. Moreover d+t_d<=e-1. It remains to prove no coefficient ever becomes negative.

At index i<=e-1, all subtractions from earlier indices d=i-j are bounded above by

    sum_{j>=1, d>=2, j<=t_d} A_d binom(t_d,j).

If A_i>0, apply the ratio bound along d,...,i-1. Since t_(d+l)>=t_d-l for l>=0, for every j<=t_d,

    A_i >= A_d 2^j t_d(t_d-1)...(t_d-j+1),
    A_d binom(t_d,j) <= A_i/(2^j j!).

Terms with A_d=0 vanish. Hence total subtractions are at most A_i sum_{j>=1}1/(2^j j!) = A_i (exp(1/2)-1) < A_i. If A_i=0, the positive ratio bound forces all relevant A_d=0 and there is no subtraction. Thus every residual coefficient is nonnegative, inductively. The decomposition into safe u-directions is exact; linearity of the first derivative of every Hankel determinant proves the theorem.

The displayed simpler sufficient threshold implies (1) because v<=2e-2, t_d<=floor((e-2)/2), and 2^b>=2+t_d(v+1). For e<=3, minimum d>=2 is already safe. This completes the proof.

## 4. Reproducibility and implications

[Exact regression](check-clone-splitting-agent51.py) exhausts all compressed marked patterns on 3..6 positions in both classes (3066 patterns; 35920 valid clone operations in the two rank orders), verifies every output and inverse reconstruction, and computes the exact integer thresholds in the table. The theorem is analytic; the finite test is not a premise.

The proof is distinct from the earlier dense missing-incidence budget: internal run vertices can now split, and exponential subset multiplicity gives a lower bound depending only on the total mark count. It covers arbitrarily many previously uncertified (e,k), including k well below any fixed positive multiple of e^2 as e grows. The bottleneck is now sparse marks, particularly k near e, and the nonlinear determinant coefficients. No original-solution count changes.

For original statements and review status see the [problem synthesis](../README.md); see also [first-support compensation](prefix-boundary-agent51.md) for all e,k without a density bound but restricted maximum moment index. Source: Deb's P1.7.3a/b, https://bishaldeb.com/positivity/themes/SMSCHTP/pp-hankel.html.
