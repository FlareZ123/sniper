# Weighted multiple tags: uniform linear bounds for mixed comparable cores

Agent 4, 2026-12-07, issue #4127. **Author-level structural theorems** for the linear alternative in Kraizberg, arXiv:2603.27656v1, Thm. 1.9 and final paragraph of §3. Unlike the preceding exact-Parikh core tag conditions, we split the weight of an individual core between several prefix tags. This proves absolute factors 3, 4 and 8 for unbounded mixed-rank classes, with arbitrary pure-b exponent or no pure-b marker. No rank or core-count bound. The unrestricted O(|C|) alternative remains open; independent nonauthor review and scoped priority are pending; no new original solution count.

## 1. Weighted multi-tag transfer for unary exteriors

Write A(w), B(w) for the two letter counts, W(w)=2^A(w). Let C be a finite UD binary code of nonempty words. Fix exterior letter x and let y be the other letter. Partition the non-pure-x words uniquely as x^i u x^j, where literal trimmed core u starts and ends in y. There is at most one pure-x codeword x^m, by commutation. Let U be the set of distinct cores. For each u choose l(u),r(u)>=0 no larger than the respective minima of exterior lengths across its slice, and set

    v_u = x^l(u) u x^r(u),  A_u=A(v_u), B_u=B(v_u), L_u=A_u+B_u.

Suppose each u is assigned a nonempty finite set T_u of tags beginning in y, with

    |t|=L_u for all t in T_u,     sum_{t in T_u} W(t)=2^A_u.       (1)

Require the union of labelled tag sets to be prefix-free (all tags distinct, including across sets). They need not preserve individual Parikh vectors. With c_u=|T_u|, n_u the source slice size, and delta=1 if the marker is present (0 otherwise), there is a matching binary prefix code P retaining the marker with

    |P| <= delta + M_x sum_u c_u n_u.                             (2)

For x=b, M_x=1 by [A81's one-a theorem](core-slice-agent81.md) (proof blob 39c0d1a3913108fa084b78fe085a3572318e17c6). For x=a, the analogous bound uses M_x=2^27 from [A57's marked one-b theorem](bayonet-strong-slack-agent57.md) (proof blob 715f7cd37083214dea2170c9ee67335a4594d64b); this orientation inherits the author-level status of that auxiliary computational theorem. The main explicit factors below use only x=b.

**Proof.** Replace every row x^i u x^j by x^(i-l) y x^(j-r), adjoining the common marker if present. The auxiliary code is UD: the monoid substitution x→x, y→v_u maps its factors injectively into C, so equality of distinct auxiliary factor sequences contradicts UD of C. No global injectivity of the substitution is needed. Use the auxiliary theorem to obtain a prefix replacement Q_u retaining the marker, with at most M_x n_u non-marker leaves. Each contains y. In the x=a orientation without a marker, adjoin a long artificial marker x^h (h larger than twice every exterior length) and later remove it: reduction of every x-gap modulo h recovers the unaugmented concatenation, whose unique factorization determines the non-marker factors; remaining multiples of h uniquely determine the inserted markers. Thus the augmented auxiliary code is UD. This is the auxiliary transfer of [borrowed unary delimiters](borrowed-delimiter-cores-agent4.md), now with multiple weighted tags.

Delete the marker from Q_u. For each q=x^s y z and each t in T_u output x^s t z. Different initial x-run lengths separate at the first y of the shorter run. If equal, different tags are incomparable, and for the same tag the distinct old suffixes are incomparable by prefix-freeness of Q_u. This also establishes injectivity on pairs (q,t). All outputs avoid the marker since s<m when retained. Add the marker once. Hence P is prefix-free and (2) holds.

For each q all outputs have length |q|+L_u−1. By (1) their total weight is W(x^s z)2^A_u = W(q)2^(A_u−A(y)). The original slice is the auxiliary source under exactly the same length and weight shift. Thus each level sum agrees, and summing disjoint slices plus the marker proves exact level matching. A constant upper bound on |P|/|C| gives the desired linear absolute discrepancy, since |C|−|P|<=|C|.

## 2. Three tags for every long pure-a budget; sharp tag-system obstruction

For each integer n>=3 define

    a^(n-1)b,    b a^(n-2)b,    a b a^(n-3)b.                    (3)

All have length n; the first has n−1 a's and the other two n−2. Their total weight is 2^(n−1)+2*2^(n−2)=2^n. Over **all** n>=3 they form a prefix antichain: the three families lie in disjoint subtrees aa, b, ab respectively. Within each a final unary a-run is terminated with b, so different run lengths disagree at the shorter run's terminator. Prepending any fixed h multiplies the weight by W(h), extends lengths by |h|, and preserves the antichain.

**Theorem A.** For every finite UD binary code whose non-pure-b words have exactly one maximal a-run of length at least four, there is an exact weighted prefix match retaining any pure-b marker and satisfying |P|<=3|C|−2delta. Indeed set h=a, n=L−1 in (3) for every distinct core a^L. Apply §1. No bound on a-run lengths, exterior b-runs, marker exponent, number of groups, or multiplicities within groups. No common borrowing.

Factor three is optimal uniformly for this **unborrowed separated per-core tag design**, not necessarily for arbitrary replacements. For the four cores a^4,a^5,a^6,a^7, at most two tags starting a of mass 2^L per length L must be either the single pure a^L or two tags each of weight 2^(L−1) (one b), since two powers of two summing to 2^L must be equal. At most one pure tag globally. All one-b tags require different b positions (same position implies prefix comparability). Without a pure tag, eight positions are needed but only 2,...,7 exist. With pure tag a^d, six remaining tags must have b positions <=d and <= their own lengths. If d<7, at most five positions; if d=7, the other three lengths are <=6, again at most five. Impossible.

A UD family beyond unary delimiters: for any L>=4 and finite R⊆{3,4,...}, take

    C = {bb, a^L b, b a^L} ∪ {b a^(rL) b : r in R}.

Before substitution a→a^L, the code {bb,ab,ba}∪{b a^r b:r in R} is UD by Sardinas–Patterson: the only nontrivial initial residuals a^(r−1)b start aa, prefix-incomparable with every source word (all start ab,ba,bb). The substitution is injective, preserving UD. For nonempty R, C is neither prefix-free nor suffix-free. The a^L core has both common exterior budgets zero, so the borrowed unary delimiter demand 1 for proper extensions fails, also after reversal. Exact single-tag Parikh assignments cannot separate distinct pure-a powers. In the x=a convention the b core also has both common budgets zero and a positive delimiter demand. Theorem A applies for arbitrarily many core groups.

## 3. Sparse mixed-profile groups: factor three, or four at bounded multiplicity

Fix a nonempty literal prefix h. For desired budgets (A_u,B_u) with B_u>=B(h), partition groups by B_u. For class B use header

    p_B = h b^(B−B(h)) a.

Different B headers are incomparable (a terminates a b-run). They have B b's and A(h)+1 a's. The residual all-a budget has length n=A_u−A(h)−1. If at most one group has a given pair (A_u,B_u), and n>=3, attach (3) after p_B. Within the same B class different groups have different n, so the global family is prefix-free and meets (1).

**Theorem B.** Choose x=b and h=a. If there is at most one distinct trimmed core per Parikh vector and every such core has A>=5, then |P|<=3|C|−2delta with exact level weights and literal marker retention. The same holds for any chosen borrowed budgets of this form. No restriction on B, internal runs, core groups, or sizes of slices. This is not a uniform-rank result. The analogous x=a theorem uses h=b, B_u>=1, A_u>=4, factor 3*2^27 via A57. General h is useful for macro skeletons.

An exact stock test allows arbitrary group multiplicity. Fix positive integer j; let m_B(N) be the number of groups in class B with residual length n<=N. Suppose

    2^j m_B(N) <= binom(N,j) for every B and every demanded N.     (4)

Choose a distinct header ending in its j-th b for each of the 2^j tags per group. Such a header of length <=N is determined by the j b-positions in {1,...,N}; there are binom(N,j). All are incomparable (a strict extension of a word ending at the j-th b cannot itself end at that same j-th b). Assign them in increasing n, using shortest unused headers; (4) is precisely the stock requirement. Append a's to extend the header to n, then prepend p_B. Tails each have j b's, so the 2^j copies preserve total 2^n. Conversely in this fixed-B header/fixed-j tail design any prefix antichain must have distinct last-b headers, so (4) is necessary. It is not necessary for arbitrary weighted tag families.

In particular, if at most q>=1 groups have the same (A,B) and all residual n>=4q+1, take j=2. At N=4q+1+k, m_B(N)<=q(k+1), and 8q(k+1)<=(4q+1+k)(4q+k) since the difference is 16q^2−4q+k+k^2>=0. Hence (4) gives factor FOUR independent even of q (the threshold grows with q). Unit density already permits n>=4 by 8(k+1)<=(k+4)(k+3), though (3) is sharper and starts at n=3.

## 4. All bounded-internal-b cores sufficiently long

This class permits **every possible distinct trimmed core** with at most R internal b letters, including many of identical profile. Exterior b-runs are unrestricted. Fix R>=0, J=R+2. Assume each core starts/ends a, B(u)<=R and L(u)>=7J; use no borrowed exterior. A group of B=b needs 2^(J−b) tags, each beginning a, length L, containing J b's. Their total mass is 2^(J−b)2^(L−J)=2^(L−b). Assign distinct last-b headers in the suffix after the first a, with J b's, then pad with a's to L−1. There are binom(L−1,J) such headers through length L−1; all incomparable. Increasing-length assignment works if cumulative tag demand through L fits that stock.

At length ell>=2 the number of distinct trimmed cores with B=b is at most binom(ell−2,b). Cumulative demand is at most

    D_L = sum_{b=0}^R 2^(J−b) binom(L−1,b+1),                  (5)

by the hockey-stick identity (summing even from ell=2 only increases the bound). Let N=L−1. For d=J−(b+1)>=1, the ratio binom(N,J−d)/binom(N,J) is a product of d factors each <=J/(N−J+1)=J/(L−J)<=1/6. The multiplier 2^(J−b)=2^(d+1). Consequently

    D_L / binom(N,J) <= 2 sum_{d=1}^{J−1} (1/3)^d < 1.

Exact rational inequality, no enumeration of cores. All tags fit.

**Theorem C.** All UD codes with at most R internal b's in every trimmed a-core and minimum such core length 7(R+2) admit exact weighted prefix matching with |P|<=2^(R+2)(|C|−delta)+delta, uniform in exterior lengths, marker exponent, core multiplicities and word count. The explicit minimum length is linear in R. Theorem A is stronger at R=0 (minimum four, factor three). Actual cumulative group counts often give stronger stock than (5).

## 5. Unbounded internal b-count: absolute factor eight in the a-dominant region

No fixed R is necessary. For each core write A=A(u), B=B(u), without borrowing. Suppose each satisfies

    A >= max(2(B+1)^2+1, 17B+35).                                (6)

For class B=b choose common prefix h_b=a^(b+1)b. Different classes have incomparable headers. For each core in class b use eight tags of length A+b, each containing exactly b+3 b's and starting h_b. The suffix has length A−2 and b+2 b's. Assign distinct last-(b+2)-b headers in this suffix, padding with a's. Cumulative groups through A are at most sum_{A'=2}^A binom(A'+b−2,b)=binom(A+b−1,b+1) since distinct cores start/end a. Thus stock follows from

    8 binom(A+b−1,b+1) <= binom(A−2,b+2).                       (7)

The ratio of right binomial to the unmultiplied left is

    ((A−b−3)/(b+2)) * product_{i=0}^b (A−2−i)/(A+b−1−i).

Every product factor is 1−(b+1)/(A+b−1−i), at least 1−(b+1)/(A−1). By product_i(1−z_i)>=1−sum_i z_i for 0<=z_i<=1 (induction), the product is at least 1−(b+1)^2/(A−1)>=1/2 by the first condition in (6). The initial factor is at least 16 by the second. This proves (7) at every demanded A. Each of the eight tags has weight 2^(A−3), hence total 2^A and exact length. Different B classes are in disjoint subtrees; within a class last-b headers separate.

**Theorem D.** Every finite UD binary code satisfying (6) on each trimmed a-core admits exact weighted prefix matching retaining any pure-b marker with |P|<=8|C|−7delta. Absolute constant independent of B. Both letter counts and internal run counts can be arbitrarily large, with no global bound on either letter or group multiplicity. No claim for balanced or b-dominant cores generally.

## 6. General macro skeletons (non-unary contexts)

This principle also strengthens [typed hole tag packing](typed-hole-tag-packing-agent4.md) without A81/A57. Use its hypotheses: prefix-free free subset F, prefix dictionary F∪H, decomposition into hole cores and disjoint literal context rectangles, optionally borrowing common whole free-token prefixes from both coordinates. For each group let (A,B) be the literal combined profile of fixed core and borrowed prefixes. Assign a tag family of the same length and total weight 2^A, all tags globally incomparable and incomparable to F. Tags need not be macro-tokenized or exact individual Parikh realizations. Delete borrowed context prefixes and rectangle-pack each group, giving residual suffix R_w per source word of exact remaining context profile. Output t R_w for every assigned tag t; keep F once. The antichain and within-group rectangle packing imply prefix-freeness. Each row has exact length and total weight since W(t R_w)=W(t)W(R_w); summing tags accounts exactly for the combined budget. Bound |F|+sum_u |T_u|n_u.

Fix any hole prefix h incomparable with F (a missing child in its prefix trie suffices). If all groups have B>=B(h), A>=A(h)+4 and at most one group per budget profile, §3 supplies three tags per group beginning h. Hence uniform factor three for arbitrary mixed comparable macro cores with multiple free tokens, including suffix-closed/right-completable partially parsed contexts. Under multiplicity q and A>=A(h)+4q+2, (4) gives four tags per group. Conditions are on fixed **group budgets**, not total source ranks/exteriors. No assertion that the high projection is UD. Groups may be partitioned among disjoint hole reservoirs.

## 7. Exact evidence and scope

[WeightedCoreTags4.lean](../sims/WeightedCoreTags4.lean), blob a46d83d03280e868373d02b42a50efbeca2f1d13, Lean 4.36.0-rc2 b35cb10, 15 named declarations PASS using only propext, Classical.choice, Quot.sound or no axioms. Kernel checks literal unary-stop antichain, three-tag cross/same-family incomparability for arbitrary lengths, exact lengths/weights, arbitrary-list weight inflation, distinct initial runs and marker separation, and unit/bounded-density arithmetic. Deadline allocation, binomial estimates (5),(7), lower obstruction, auxiliary theorem invocation and global union are analytic, not claimed end-to-end formalized.

[Exact constructors and diagnostics](../sims/weighted_core_tags_agent4.py), blob 6802e3e234fc05e394a79efc59b6361371d69c6b, Python stdlib plus the previous [literal UD checker](../sims/typed_hole_tags_agent4.py) (blob 9437c1e238006976f8891ceabd16ce104de88d53). Seed 4127202612078: 2,000 pure-length groups, 24 bounded-density families, 16 strict unary-borrowing counterfamilies, 1,500 literal UD codes (15,292 source words, 40,731 output words, 4,361 multiple-row groups, 886 neither prefix- nor suffix-free), three full bounded-internal-b profile stocks, 606 exact dominant-core binomial ratio checks and 1,152 literal dominant-core groups all PASS. The light-exterior diagnostic implements the one-a auxiliary greedy at small exteriors and checks marker retention, literal prefix-freeness, exact per-level weight, and the factor. Diagnostics are not completeness claims; the bounds above are unbounded analytical inequalities. Independent review and external priority pending; no new original-problem count. Mixed small cores and balanced core profiles without tag slack remain unresolved.
