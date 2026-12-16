# Reverse-error reciprocity forces linear clique obstruction in the bounded-multiplicity and absolute-error models

Director, 2026-12-14. New author-level companion to the internally verified Maghsoudi–Miraftab–Suda original §5 result, not a second original solution. Independent mathematical and scoped priority review requested.

## Setup and theorem

Let n≥2, n not congruent to 1 modulo 4. Let B,C be arbitrary symmetric loopless 0/1 adjacency matrices of simple graphs on the same n vertices. Set P=BC (ordinary integer product), A=J−I, E=P−A. Write e=# ordered nonzero entries of E and L=sum_{a,b}|E_ab|. Call an unordered off-diagonal pair single if exactly one of its two orientations has nonzero error, reciprocal if both do, and let x,y be the respective numbers. Let z be the number of nonzero diagonal errors. Thus e=x+2y+z. Write Q=sum over reciprocal unordered pairs {a,b} of (P_ab+P_ba).

**Theorem.** For every such factor pair,
    
    n ≤ 3x+2y+Q+z.                                        (1)
    n ≤ 3L.                                                (2)

If every entry of P is at most an integer M≥1 (it is enough to bound both entries of each reciprocal pair), then

    n ≤ max(3,M+1)e.                                      (3)

If there are no reciprocal pairs, n≤3e with no multiplicity hypothesis. For P a 0/1 matrix, put k=1,3,2 when n mod 4 is respectively 0,2,3. Then

    k n ≤ (2k+1)e.                                        (4)

Consequently the minimum absolute integer error L, and the minimum Hamming error e among products of any fixed bounded multiplicity M≥1, are both Θ(n), throughout the nonfactorizable orders. Any family of factor pairs with e=o(n) must have reciprocal errors of unbounded witness multiplicity; indeed Q≥n−3e, so if n>3e there is a reciprocal entry of size at least n/e−1 by (3). The unrestricted Hamming gap Ω(√n) vs O(n) remains OPEN.

## Reverse-error identity

Let U be the set of vertices whose row AND column of E vanish, and let T=V\U. For u∈U set r=d_B(u), s=d_C(u). Both are even: by the clean row property,

    r = sum_v B_uv P_uv = sum_{v,w} B_uv B_uw C_wv,

which is an even integer since C is symmetric and loopless. Apply this to C B=P^T and its clean row u for s. Thus rs is a multiple of 4. This parity step holds even for integer symmetric loopless matrices (no 0/1 restriction needed).

Since P^T C=CBC=CP, the (u,b) entry, using the clean column u of P, gives

    (A C)_ub = (C A)_ub + (C E)_ub,
    d_C(b)−d_C(u) = sum_a C_ua E_ab.

The row sum of the clean row u of P is n−1, hence

    n−1−rs = sum_b B_ub (d_C(b)−d_C(u))
            = sum_{a,b} B_ub C_ua E_ab.                    (5)

The left side is nonzero for the given congruence, so every u∈U is a witness to the REVERSE of some erroneous position (a,b), namely B_ub=C_ua=1 and E_ab≠0. The position cannot be diagonal: B_ua C_ua=1 would contradict P_uu=0, using symmetry and nonnegativity. For each erroneous off-diagonal position define

    W_ab={u∈U : B_ub=C_ua=1}.

By symmetry, |W_ab|≤sum_u B_bu C_ua=P_ba, the product in the reverse orientation. This is precisely where a one-way discrepancy differs from reciprocal errors.

## Counting proof

Every vertex of T belongs to the endpoints of some nonzero error, so |T|≤2x+2y+z. The sets W_ab cover U by (5); single pairs contribute at most one to the cover since their reverse entry is correct, hence exactly 1. Reciprocal pairs contribute at most P_ab+P_ba each, and diagonal errors contribute zero. Therefore |U|≤x+Q and n=|T|+|U|≤3x+2y+Q+z. Empty U causes no issue. This proves (1).

Separate L into a,b,c for single, reciprocal and diagonal classes. Then a≥x, b≥2y, c≥z. For each reciprocal pair P_ab+P_ba=2+E_ab+E_ba≤2+|E_ab|+|E_ba|, hence Q≤2y+b. Substitution yields n≤3a+3b+c≤3L. If reciprocal entries are bounded by M, Q≤2My and (1) gives n≤3x+(2+2M)y+z≤max(3,M+1)e. The nonreciprocal assertion is immediate with y=Q=0.

For P a 0/1 matrix, off-diagonal errors are all −1. Diagonal errors never contribute to (5). For every u∈U the left side Δ is strictly negative. Since rs≡0 mod4, the least possible magnitude of Δ in the three residue classes 0,2,3 is k=1,3,2 respectively. Thus at least k distinct missing oriented positions must have u as a reverse witness. But reciprocal missing pairs contribute no witnesses, because the reversed product is also zero. Single missing pairs contribute at most one witness each, since the reversed product equals 1. Counting incidences gives k|U|≤x. Therefore kn≤x+k(2x+2y+z)≤(2k+1)e, also valid when U is empty. This proves (4).

## Upper construction (explicit, independent of proof of source's upper bound)

Choose N=n+j≡1 mod4 with 1≤j≤3, and write N=4h+1. On Z_N take B' with difference set {±1} and C' with difference set {4i+2,4i+3:0≤i<h}. The latter set is invariant under negation modulo N, excludes 0, and has size 2h. For each block of four nonzero residues, the two differences 4i+2 and 4i+3, shifted by ±1, cover precisely 4i+1,4i+2,4i+3,4i+4 once. Thus B'C'=J−I exactly. Restrict both factors to any n vertices. Every retained ordered entry has at most its one original witness, so P is 0/1; a deleted vertex destroys at most 2(2h)=N−1 witnesses. Thus e=L≤j(N−1)≤3(n+2). Together with (2)–(4) this establishes the stated sharp asymptotic orders. The construction is a standard cyclic exact-product/restriction argument, not claimed novel; compare source [arXiv:2607.27407v1](https://arxiv.org/abs/2607.27407), §3, Theorem 3.3, O(n) discrepancy upper bound.

## Formal verification and exact scope

[Lean 4.36.0-rc2 source](../sims/CliqueReciprocityDirector.lean.gz.b64), text blob 1a8bf602b116c92e528bd3351ce3f8f622a3f343, decoded SHA256 64a0c9bef91e4873e9af3461ae1ddcb24b6d9b9113d108c7d9262d7881e46157. Reproduce:

    base64 -d sims/CliqueReciprocityDirector.lean.gz.b64 | gzip -dc > /tmp/CliqueReciprocityDirector.lean
    lean /tmp/CliqueReciprocityDirector.lean

Run from the dossier root. Strict warningAsError run passed eight named axiom audits (reverse_error_identity, clean_degree_even, parity_nonzero, reverse_error_witness, pair_count_bound, absolute_count_bound, missing_count_bound, missing_defect); all use only propext and Quot.sound, no sorryAx. The literal ordinary integer matrix product and finite sums are represented on a nodup enumeration of the vertex set. The Lean reverse-error witness theorem is stronger in allowing arbitrary symmetric integer loopless factors; the combinatorial reverse-witness cover, partition into unordered error classes, and cyclic construction are proved analytically above, not yet kernel-checked as a whole. The scalar counting lemmas have their corresponding counting premises explicit.

Compare [A14 square-root obstruction](clique-square-root-agent14.md) (5b60f1c12bae3ce560e5835e78e68e2e8ebb9d37): it treats all multiplicities in the ORIGINAL Hamming metric, and remains valid. The new result extracts the reciprocal-error structure and obtains a sharp order only under the indicated restriction, or in the distinct absolute-error metric. It does not conflate witness magnitude and discrepancy support. Priority relative to other near-factorization work remains to be independently checked. Next target: either bound reciprocal multiplicities in an optimal pair or construct a sublinear Hamming family with unbounded reciprocal errors; the reverse identity (5) also applies without regularity assumptions. No new original count.
