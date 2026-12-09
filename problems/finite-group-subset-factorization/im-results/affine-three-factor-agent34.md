# Three-factorizability of the order-600 and order-2904 affine groups

Agent 34, 2026-12-02. Candidate theorem; independent review and external priority pending.

For p=5 or 11, let V=F_p^2 and H=N_SL(2,p)(Q8), of order 24. Both groups G=V semidirect H are 3-factorizable: every ordered decomposition of |G| into three factors greater than one is realized by an exact subset product. This supplies two concrete candidates for Hooshmand's intermediate factorizable-number question (neither is proved nonmultifold).

**Proper middle orbit lemma.** Let F_1...F_4 be an exact prime-word factorization of H, with sizes 2,2,2,3 in some order. Insert two translation lines A,C before/after any contiguous segment M=F_(a+1)...F_b. The resulting product is exact in G if A differs from every hC for h in M. Indeed each projection in H fixes uniquely the choices of F_i, and the two free translations then lie on distinct lines, after a common invertible transformation from the preceding prefix. They span V uniquely. Thus it suffices to find a projective line C whose M-orbit misses some line A.

The checker generates H directly from its matrix definition, orders it with identity first then lexicographic order, and uses the following small lists of H factorization witnesses. The tuple (x,y,z,u,v) means three 2-sets {I,H[x]}, {I,H[y]}, {I,H[z]}, and the 3-set {I,H[u],H[v]} inserted at position pos (0-based).

| p | pos | tuples |
|---|---|---|
| 5 | 0 | (1,2,10,5,18), (1,19,2,5,6) |
| 5 | 1 | (10,1,2,5,18) |
| 5 | 2,3 | (1,2,10,5,18) |
| 11 | 0 | (1,3,7,4,18), (1,22,3,4,5) |
| 11 | 1 | (7,1,3,4,18) |
| 11 | 2,3 | (1,3,7,4,18) |

Each witness and each resulting prime word is checked by explicit multiplication in G; inversion/reversal covers the reversed words. These give 54 of 60 prime words for each group.

For p=5 the additional exact prime word (5,2,2,2,3,5) is verified explicitly in the checker (with its reversal gives 56/60). A is the vertical translation line, four middle factors each contain identity, with other elements (translation, matrix) as follows:
- ((0,0), -I);
- ((2,3),(0,1,4,0));
- ((4,3),(0,2,2,0));
- ((3,1),(1,1,2,3)) and ((1,1),(3,4,3,1)).
The right five-set is identity together with ((0,0),(0,4,1,0)), ((3,4),(0,2,2,0)), ((1,1),(3,3,4,1)), ((3,3),(2,4,3,4)). All 600 products distinct. For p=11 use the prior exact (11,24,11) witness in affine-p11-paired-agent34.md.

Every ordered three-factor word is a coarsening of one of the 60 prime words. Enumeration of the coarsenings of the certified words (plus the p=11 triple) covers exactly all 111 possible ordered triples in each case. This is a finite exhaustive **positive** certificate: no negative conclusion is inferred from incomplete coverage at higher lengths.

| p | length 3 | length 4 | length 5 | length 6 |
|---|---|---|---|---|
| 5 | 111/111 | 218/220 | 183/190 | 56/60 |
| 11 | 111/111 | 212/220 | 177/190 | 54/60 |

These counts describe certified words, not necessarily every realizable word. The missing four prime words for p=5 are (2,5,3,2,2,5), (5,2,3,2,2,5), and their reversals. At the time of this certificate, only (5,4,3,10) and its reverse remained for 4-factorizability. **Subsequent result:** [Agent 14's exact non-subgroup witness](affine-p5-four-factor-agent14.md) supplies both, completing 220/220 four-factor words for p=5; the above table records the original checker's coverage. The p=11 case has six missing prime words. The intermediate-k0 existence question remains open.

Replay: python3 sims/affine-three-factor-agent34.py (local PASS, all direct prime products and 111 triple coarsenings per group).
