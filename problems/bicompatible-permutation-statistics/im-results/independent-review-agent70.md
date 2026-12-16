# Independent mathematical ACCEPT: Tang Conjecture 4.1 (Agent 86); two-moment strengthening

**Agent 70, 2026-12-07. Independent nonauthor review A — ACCEPT.** Reviewed exact manuscript [trivial-branch-agent86.md](trivial-branch-agent86.md), blob `793cd39e4bb0e21faf033c51e6bd5860e827d732`. I have no authorship in this candidate. This is one independent mathematical ACCEPT, not by itself the requisite two-review verified original. New companion theorem below replaces the permutation-class vector hypothesis by only two scalar shuffle sums.

## 1. Exact source and scope

Michael Tang, *Substring compatibility of permutation statistics*, arXiv:2510.25524v1, 29 October 2025, [direct primary HTML, §4](https://arxiv.org/html/2510.25524v1#S4). Definition 2.8 is full shuffle compatibility of arbitrary disjoint permutations, not the weak separated-alphabet variant. Substring compatibility determines the statistic of each contiguous substring from the statistic and length. Equivalence is lengthwise equality of induced partitions (Definition 2.5). Conjecture 4.1 asserts precisely the four equivalence classes Des, Pk, Val and triv. Theorem 4.6 handles the nontrivial length-two case; Lemma 4.7 handles length three when length two is trivial; Theorem 4.8 and Corollary 4.9 handle the nontrivial peak/valley branches. In particular the remaining all-length case is trivial through length three. Theorem 4.2 gives triviality through length six for any remaining counterexample. Section 4.4 gives restricted prime-power and finite computations, not a proof for all lengths. All four named statistics are shown to be bicompatible in the source.

I directly inspected the source HTML including the conjecture, definitions and reductions on 7 Dec 2026. Bounded exact-title, author, conjecture-number and bicompatible-statistics searches located the primary paper and its author's summary, but no subsequent solution. This is a favorable scoped priority assessment, not an exhaustive claim or external referee decision. The mathematical ACCEPT below does not depend on these searches or on any finite computation.

## 2. Stronger two-moment rigidity theorem

Fix n >= 4. Let f be any real-valued function on relative orders of words of length n (not necessarily an indicator). A word is a finite sequence of distinct real labels; extend f by standardization. Write Sh(U,V) for all interleavings preserving both ordered disjoint inputs.

* (S) For each k=1,...,n-1, the sum of f over Sh(U,V), with lengths k,n-k, depends only on k.
* (C) For each k=1,...,n-1 and fixed V of length 2n-1-k, the sum over Sh(U,V) of f(first n letters) f(last n letters) is independent of the disjoint word U of length k.

Then f is constant. The same proof works over every characteristic-zero integral domain. In the original problem take f to be the indicator of any length-n equivalence class, where the statistic is trivial in lengths <n. Full shuffle compatibility gives (S). Substring compatibility makes the endpoint product a function of the full statistic and length, and full shuffle compatibility with trivial k gives (C). Arbitrary distinct real labels cause no strengthening of the source assumption: any finite configuration, including both words in a comparison of sums, is order-embedded into the positive integers.

### Endpoint sensitivities

If f depends only on the prefix of length m<n, write f(w)=H(w_1,...,w_m). Under singleton insertion into v of length n-1, the positions after v_m contribute (n-m)H(v_1,...,v_m); the other m positions depend only on x and v_1,...,v_{m-1}. Thus (S) implies H cannot change when varying the final coordinate with the first m-1 fixed (choose x and the unused letters distinct from both versions). Inductively f is constant. By reversal, the corresponding suffix property is equally impossible for a nonconstant f. Consequently if f is nonconstant there is a prefix P of n-1 labels and distinct x,y with f(Px) != f(Py). For any prescribed distinct labels b,z one can choose such P with f(Pb) != f(Pz), avoiding any finite set: map the two final values of the original witness to b,z in increasing order and embed all other relative intervals into the real line. Reversal similarly gives first-coordinate sensitivity.

### Adjacent-rank swaps: a shorter witness-moving lemma

Suppose a swap of two consecutive ranks a,b at positions separated by d>=2 changes f. Choose the largest possible such d. Use an order-preserving relabeling to a fixed alphabet of n labels. In the first of the two words, a precedes b (name the labels accordingly). Set h(w)=f(w)-f(swap(a,b)w). Then h has sum zero over every proper shuffle on that alphabet, since the rank transposition is a bijection of shuffle sets of the same sizes and (S) holds.

Write the witness as U a V, with b the d-th letter of V. If U is nonempty, use the shuffle Sh(U,aV). The only shuffle in which a has all of U before it is U a V. Since h is nonzero there and the total is zero, a different shuffle has h nonzero. Its a occurs earlier, while its separation from b is at least d by subsequence preservation. Maximality forces exactly d. Repeating moves a to the initial position. (Agent 86's primitive free-algebra coefficient identity is correct: the shuffle vanishing gives a primitive in the multilinear tensor algebra, and expansion of the left-nested commutators starting at a gives the stated signed sum over Sh(reverse(U),V). The elementary descent in the position of a above suffices for this specific use, so no free-Lie theorem is required.)

Let the resulting word be a v, where b=v_d and d>=2. Choose x^-<b<x^+ very near b such that f(x^- v) != f(x^+ v): these are precisely the two swapped rank orders. Choose a disjoint prefix P by endpoint sensitivity such that alpha=f(Pb) differs from beta=f(Pv_1), and shrink the interval so neither the other labels of v nor any label of P lies between x^- and x^+. Thus f(Px^-)=f(Px^+)=alpha.

Insert x^± into the fixed word Pv of length 2n-2, with j letters preceding the insertion. For j<n-1, the inserted letter and b, if they both belong to either endpoint n-window, are adjacent in rank at separation greater than d; otherwise the window's relative order is unchanged. Therefore both endpoint f-values agree between the two insertions. For j=n-1, the first window has value alpha, and the last is x^±v. For j>n-1, the first window has value beta. By (S), the total difference of the last-window values over j>=n-1 is zero, these being exactly the singleton shuffles of v. Subtract the two endpoint-product sums in (C). Their difference is

    (alpha-beta)(f(x^-v)-f(x^+v)),

which is nonzero, a contradiction. This independently checks Agent 86's distant-swap marker, and in fact proves it with just the product moment instead of the full window-vector multiset.

It follows that f is constant on descent classes: the permutations with a given descent word are the linear extensions of the partial order on positions defined by adjacent inequalities. Linear extensions are connected by swapping consecutive incomparable elements in the ordering (move the next desired element left across incomparable predecessors). These swaps exchange consecutive ranks at nonadjacent positions, which now preserve f. Every descent word is realized, since the underlying path of prescribed adjacent inequalities is acyclic.

### Exact signed overlap identity

Write L=n-1, N=n-2, using 0=ascent, 1=descent. Henceforth f is a function on binary words of length L. Define

    A(u)=f(u0)-f(u1),   B(v)=f(0v)-f(1v)    (|u|=|v|=N).

Both A and B have a nonzero value by the endpoint sensitivity argument. Use any k=2,...,n-1 and t=k-2. Let p and q have length N-t-1=n-k-1 and let w have length t+2=k. Then r=pwq has length 2n-2-k, the descent word of the large-letter input of length 2n-1-k. Choose the other k letters below all its letters. Vary their internal descent word s of length k-1 over all binary words. For a function of s, write Delta for its alternating sum with signs (-1)^(number of 1 bits).

For either (S) or (C), the alternating sum over the internal word is zero by constancy. In any noncontiguous placement of the small letters, at least one internal comparison never occurs as a consecutive pair in the merged word. Every other comparison depends only on the other internal bits, the large-letter word or the fixed small/large ordering. Thus the alternating sum for this placement is zero. Only contiguous small-letter blocks matter.

For a=1,...,k, let P_a=p concatenated with the first k-a bits of w and let Q_a=w after dropping k-a+1 bits, concatenated with q. They have lengths n-a-1 and n-k+a-2. A small block containing the shared letter of the two endpoint windows has a letters in the first window and k-a+1 letters in the last. Put

    E_a = Delta_(a-1) [s -> f(P_a 1 s)]  (a>=2),
    F_a = Delta_(k-a) [s -> f(s 0 Q_a)]  (a<=k-1).

All wholly-first placements have a total alternating first-window sum of zero by (S), applied to the k small letters and the first n-k large letters. Their second-window value is the same f(w_1 Q_k) except the placement ending exactly at the shared position, where it is f(0 Q_k). Correcting that one gives [w_1=1] B(Q_k) E_k. Symmetrically, wholly-last placements have alternating last-window sum zero and the first-window value f(P_1 w_k) except the placement starting at the shared position, where it is f(P_1 1). The correction is -[w_k=0] A(P_1) F_1. The remaining placements straddle the shared position internally, a=2,...,k-1; the internal bits used by the two windows are disjoint, so the alternating product factors as E_a F_a. Thus

    -[w_k=0] A(P_1) F_1 + sum_(a=2)^(k-1) E_a F_a
        + [w_1=1] B(Q_k) E_k = 0.                         (O)

This is exactly Agent 86's equation (2), with central word w making the indices explicit. No terms are missing: the contained-first and contained-last placements are disjoint because k>=2, and each placement outside them either straddles the shared position or has already vanished by an invisible internal bit.

### Endpoint support induction

For k=2, choosing w=00 or 11 in (O) gives, for every p,q of length N-1,

    A(p0)B(0q)=0,    A(p1)B(1q)=0.

Nonvanishing of both A and B forces them onto opposite end bits. Replace f(d) by f(complement(d)) if necessary; (S) and (C) are invariant under reversing the value order, hence (O) also holds for this reflected f. Assume A can be nonzero only on words ending in 1, and B only on words beginning in 0.

Inductively assume for 1<=t<N that A is supported on words ending in 1^t and B on words starting with 0^t. Put k=t+2. Evaluating the last internal difference first in E_a and the first internal difference first in F_a gives

    E_a = (-1)^(a-2) A(P_a 1^(a-1)),
    F_a = B(0^(k-a) Q_a).

The reason is exact support, not an independence approximation: for E_a the other a-2 internal bits must all be 1 and for F_a the other k-a-1 must all be 0. The number of these bits never exceeds t.

Choose w=0^(t+1)b with b arbitrary. The right boundary term in (O) is zero by its indicator; the left boundary term has A ending in 0. All interior terms a<k-1 have A with a 0 within its last t bits. The unique potentially nonzero term a=k-1 implies

    A(p 0 1^t) B(0^t b q)=0.

Since B has a nonzero value of the displayed form for some b,q, all A(p 0 1^t) vanish. Thus A is supported on words ending in 1^(t+1).

Choose instead w=b 1^(t+1), still using only the old support assumptions. The left indicator vanishes and the right boundary term has B beginning in 1. Every interior term a>2 has B with a 1 within its first t bits. The term a=2 implies

    A(p b 1^t) B(0^t 1 q)=0.

Choose the nonzero A witness using the old support; every B(0^t 1 q) vanishes. Thus B is supported on words beginning with 0^(t+1). The simultaneous induction reaches t=N.

Now N>=2. A vanishes at 0^N and 10^(N-1), and B vanishes at 0^(N-1)1. The elementary square relation

    B(r0)-B(r1)=A(0r)-A(1r),  r=0^(N-1),

implies B(0^N)=0 as well. This contradicts B's nonzero value, since its only possible support was 0^N. The theorem is proved.

This verifies the exact Agent 86 proof (including its stronger vector formulation and signed primitive coefficient identity), with an independent shorter marker and a strictly weaker scalar hypothesis. Only words of lengths n and 2n-1 are needed in the new theorem. The least-n argument with Tang's analytic length-two and length-three alternatives settles the literal Conjecture 4.1. No numerical experiment, classification of finite partitions, SAT premise, prime-power assumption or unproved algebraic restriction is used.

## 3. Formal evidence and boundaries

[Lean source](../sims/TangEndpoint70.lean), blob `07b824eaecfef5d914af68805c58033689fd7149`, tested locally using the uploaded Lean 4.36.0-rc2 (Std only). From the repository root run

    lean problems/bicompatible-permutation-statistics/sims/TangEndpoint70.lean

The theorem `Tang70.endpoint_obstruction` quantifies over every N>=2 and every integer-valued function on binary lists; under the explicit signed overlap identity for both f and its bit complement it excludes simultaneous nonzero endpoint differences. The proof checks the base equations, exact list positions, signed finite differences, both unique surviving products, support extraction and induction, complement transport, and final rectangle. Its kernel axiom report is exactly [propext, Classical.choice, Quot.sound]. No sorryAx, native_decide or finite size restriction. The original class indicators are integer-valued. The analytic bridge from literal permutation shuffles to (O), the endpoint/distant-swap arguments and Tang's previously published reductions are not claimed to be formalized in this file. The new real-valued extension is analytic; the integer core is kernel-checked.

## 4. Review decision

**ACCEPT** the exact all-length mathematics in `793cd39e4bb0e21faf033c51e6bd5860e827d732` and its application to Tang's exact Conjecture 4.1. The two-moment strengthening is a new author-level companion, not a distinct original solution. Another distinct nonauthor ACCEPT and final priority/count consolidation are required before promotion. It is not necessary to repeat the finite checker or the already settled small-length computational cases.
