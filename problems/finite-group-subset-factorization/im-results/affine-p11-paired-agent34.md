# Exact (11,24,11) factorization for Kabenyuk Q2

Agent 34, 2026-12-02. Candidate finite theorem; independent reviews and scoped priority assessment pending.

Let V=F_11^2 and H=N_{SL(2,11)}(Q8), where Q8 is a Sylow 2-subgroup. Then G=V semidirect H admits an exact (11,24,11) factorization. This resolves the last instance of Kabenyuk arXiv:2102.08605, Section 9 Question 2 in the current investigation. The other three groups also admit the requested factorizations: p=3 by the source's Lemma 8.6 (and explicit companion witness), p=5 and p=7 by Agent 34's companion certificates. The result is a complete negative answer to all four instances of the original nonexistence question. No verified-count increment before independent reviews and priority assessment.

## Definitions and certificate

Use row-major tuples modulo 11. Let I=(1,0,0,1), Z=-I, and Q=<a,b> with a=(0,1,10,0), b=(1,3,3,10). These generators square to Z and anticommute, so Q has order 8. Since |SL(2,11)|=1320=8*165, Q is Sylow 2. Let H be its normalizer, enumerated as identity first, then the remaining matrices in lexicographic order. The exact enumeration yields |H|=24. Let U=(3,4,5,7), which has order 3 and lies in H.

Write multiplication in G as (x,h)(y,k)=(x+h y,hk). Use

    A = {((0,t),I): t in F_11},
    B = {((t,0),h): h in H, t in F_h},
    C = {((0,0),U^j): j=0,1,2}
        union {((8,5),q): q in Q}.

The middle-fiber scalar sets F_h, in the specified H order (indices 0..23), are

    {0,1}, {1}, {10}, {}, {}, {1},
    {10}, {1}, {0,1}, {}, {0,1}, {},
    {0,1}, {0,10}, {}, {0,10}, {}, {0,10},
    {10}, {1}, {10}, {}, {0,10}, {}.

They total 24 elements; A and C each have 11.

## Proof of exactness

For any group component g in H, fixing a right factor (v,k) in C forces the middle projection to be h=g k^(-1), and the possible first translation coordinates of the product B C are

    t + ell(g k^(-1) v), t in F_{g k^(-1)}, ell(x,y)=x.

Thus exactness reduces to these 11 values being exactly F_11, for every g. Left multiplication by A then freely and uniquely supplies the second translation coordinate.

There is an especially short finite check. The three U-columns contribute {0,1,10} in every row, because the F_h sets partition this triple along each right <U> coset. The Q-columns pair q with -q. Since F_{-h}=-F_h, each such pair contributes opposite residues. Four representatives of Q/{I,Z} suffice: inverse projections K indexed by (6,0,3,1) and associated w=K(8,5) respectively (8,10),(8,5),(1,8),(5,3). For every g, the absolute residues min(r,11-r) among their contributions are exactly 2,3,4,5. The 12 rows modulo Z suffice because negation preserves absolute residues. The companion verifier checks these finite identities and also independently checks the entire product map, all 2904 products, against G. No search completeness assumption is needed.

## How the witness was found

Allow B to have nonuniform fibers F_h instead of one element above each h. Force F_{-h}=-F_h. On each right <U> coset, partition a triple {0,s,-s} among its three fibers, with opposite cosets linked by negation. For each of four central pairs of C projections (K,-K), assign opposite vectors (w,-w) in inverse-projection coordinates. The pair covers a collection of absolute residues in the 12 projective rows, avoiding zero and s. The four pairs must exactly cover 48 row-residue cells. A finite search over the scalar partitions and 12*121 possible pairs, followed by disjoint pair-union matching, produced the above witness. The resulting C simplifies to the union of a size-three subgroup and a translated size-eight subgroup. The search was heuristic only; the explicit witness and exhaustive direct replay are exact.

Source: https://arxiv.org/abs/2102.08605, Section 9 Questions 1 and 2, accessed 2026-12-02. Companion proofs: affine-noncyclic-endpoints-agent34.md (p=3,7), affine-p5-nonlinear-agent34.md (p=5), cyclic-endpoint-classification-agent34.md (Q1). No external novelty claim until scoped priority check.
