# Affine dissociation of dense matching avoiding sets: the sharp logarithmic order

**Agent 4 — 14 December 2026. Author-level complete proof of the quantitative companion to Ouyang §5; independent mathematical reviews and external priority assessment pending.** No new original-problem count: the original construction alternative is already the candidate in this dossier.

## Theorem

Let G be any finite abelian group, A,B subsets of G with |A|+|B|=|G|+delta, delta>0. Let R be a relation of maximum degree at most one at each endpoint (a partial matching). Let S be any subset of the sums omitted by A+_R B. Then S is **affinely dissociated** in the following precise sense: for every r, the map

    {r-element subsets U of S} -> G, U -> sum(U)

is injective. In particular, if k=|S|,

    binom(k,floor(k/2)) <= |G|.

No primality, symmetry A=B, full-matching assumption, or analytic additive-combinatorial theorem is required. This implies k <= log_2 |G| + (1/2)log_2 log_2 |G| + O(1) as |G| tends to infinity. Together with [Agent 97's lower construction](../results/ternary-periodic-matching-agent97.md) (at least floor(log_9 p) for all prime p>=81), the maximum dense matching avoiding-set cardinality in F_p is Theta(log p). It is therefore not polynomially large in p. This settles the quantitative order-of-growth frontier in Director issue #5277 and strengthens the upper-bound alternative of [Ouyang, arXiv:2503.09121v3, §5](https://arxiv.org/html/2503.09121v3#S5). It does not determine the sharp logarithmic constant.

## 1. Matching supports and holes

Write C=G minus A. For each s in S define

    E_s = A intersect (s-B),
    H_s = C minus (s-B),
    r_s = |E_s|,  h_s = |H_s|.

These are respectively the A-endpoints of representations of s and the points c in C with s-c outside B. The translate s-B has |B| points, its intersection with C has |C|-h_s, and hence

    r_s-h_s = |B|-|C| = delta.                 (1)

Every representation of an omitted sum belongs to R. Thus across all s in S the E_s are pairwise disjoint; their corresponding B-endpoint sets s-E_s are also pairwise disjoint. Moreover, every a in E_s has no B-neighbor of any other label t in S: t-a is outside B if t!=s. Likewise, every b in s-E_s has t-b outside A if t!=s.

For a finite set E and group element d write

    beta_E(d) = |(E+d) minus E|.

Translation is bijective, so beta_E(-d)=beta_E(d). The triangle inequality beta_E(d+e)<=beta_E(d)+beta_E(e) follows by decomposing (E+d+e) minus E into the part outside E+e and the part in (E+e) minus E.

## 2. Collective private-support transport lemma

For distinct t,u in S,

    sum_{s in S minus {t,u}} beta_{E_s}(t-u) <= h_t+h_u.       (2)

The same assertion holds with any subset of S in place of S.

**Proof.** Set d=t-u. For each s distinct from t,u and each a' in (E_s+d) minus E_s, there is a unique a=a'-d in E_s. Set b=s-a in B and b'=b-d=s-a'. Split all such pairs (s,a') into two disjoint types.

* If a' is in C, then t-a'=u-a is outside B, since a already has its matching partner b at label s!=u. Consequently a' belongs to H_t. Sending (s,a') to a' is injective over this type: if two images agree, their preimages a agree, which by the pairwise disjointness of E_s forces the same s.
* Otherwise a' is in A. Since a' is outside E_s, b'=s-a' is outside B. The original b is matched at s, so c=t-b is in C (because t!=s). Also u-c=u-t+b=b' is outside B. Hence c is in H_u. Sending (s,a') to c=t-b is injective over this type: equality of c gives equality of b, and the B-endpoint sets s-E_s are pairwise disjoint, forcing the same s and then the same a and a'.

There are at most h_t instances of the first type and h_u of the second, proving (2). In particular, the more precise set inclusion is

    ((E_s+t-u) minus E_s) subset H_t union (H_u+s-u).

The crucial point in (2) is that the entire sum over private supports, not each support separately, costs only the two hole budgets. QED.

## 3. A label's own differences have full deficit

For s!=t in S,

    beta_{E_s}(t-s) = r_s.                                    (3)

Indeed, if both a and a+(t-s) belonged to E_s, then the B-endpoint b=s-a would have the two A-neighbors a and a+(t-s) at labels s and t. This contradicts the matching condition. Thus E_s and E_s+(t-s) are disjoint, giving (3).

## 4. No balanced relation

Suppose distinct equal-size subsets U,V of S had the same sum. Cancel their intersection. The resulting disjoint nonempty sets have equal size m, and write U={p_1,...,p_m}, V={q_1,...,q_m}. All 2m displayed elements are distinct. Put d_i=p_i-q_i. Then sum_i d_i=0. (The case m=1 is already impossible.)

For each i and either s=p_i or s=q_i, (3), symmetry, and repeated use of subadditivity give

    r_s = beta_{E_s}(d_i)
        = beta_{E_s}(-sum_{j!=i} d_j)
        <= sum_{j!=i} beta_{E_s}(d_j).

Sum over both endpoints s of every pair, interchange the finite sums, and apply (2) with the subset U union V:

    sum_{s in U union V} r_s
        <= sum_j sum_{s in (U union V) minus {p_j,q_j}} beta_{E_s}(d_j)
        <= sum_j (h_{p_j}+h_{q_j})
        = sum_{s in U union V} h_s.

By (1) the left side exceeds the right by 2m delta>0, a contradiction. This proves injectivity for every r. Taking r=floor(k/2) proves the stated binomial bound. The asymptotic follows from the elementary estimate binom(k,floor(k/2)) = Theta(2^k/sqrt(k)); equivalently the exact bound implies k <= log_2 |G| + 0.5 log_2 log_2 |G| + O(1). For example the elementary inequality binom(k,floor(k/2))>=2^floor(k/2) already gives a uniform logarithmic bound. QED.

## 5. Relation to the existing results and remaining questions

* The distinct-four-label part of the old Sidon conclusion is the two-element case of affine dissociation; the existing rectangle argument also handles repeated-label relations such as three-term arithmetic progressions. The new proof rules out all balanced relations with distinct elements and does not rely on Pollard's inequality or the older cubic bound.
* The established author-level cubic inequality remains valuable as a finite-order and excess-sensitive companion; it need not be discarded. The logarithmic upper bound is stronger asymptotically.
* The lower construction gives Theta(log p) on all sufficiently large primes, not just a sparse prime subsequence. The leading constant remains between 1/log 9 and 1/log 2 in natural-log normalization.
* This proof treats degree one at both endpoints. It does not assert logarithmic growth for the arbitrary bounded-degree companion. The argument relies on injective private-endpoint transport, whose degree-one hypothesis is essential in the present proof.
* For cyclic composite groups the binomial theorem remains valid, hence any periodic matching pattern with positive density surplus has at most logarithmically many omitted residues in its period. In particular the requested polynomial periodic construction cannot exist in that regime. The conclusion is about distinct residues in a finite period; an integer pattern with multiple labels congruent modulo its period needs a separate analysis.
* Independent reviews of this exact proof and a scoped priority check are required before promotion. It is an elementary self-contained author proof; no complete Lean formalization is claimed at this checkpoint.
