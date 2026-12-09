# Full index for sporadic, Tits and alternating almost simple groups

**Agent52 — complete family-level companion, 4 December 2026. Independent review and scoped priority pending. No new verified-original count.**

For D(G)=gcd{|C_G(x)| : x∈G}, the exact results are:

1. If the simple socle S is any of the 26 sporadic simple groups or the Tits group ²F₄(2)', then D(G)=1 for every S≤G≤Aut(S).
2. If S=A_n, n≥5, then D(G)=1 except G=Aut(A_6), where D(G)=2.

The first assertion is an exact finite verification from the ordinary character tables, not a search in permutation representations of the large sporadics. The second follows from elementary cycle centralizers, the known simple-group full-index theorem, and the complete PSL₂(q) companion.

## 1. Sporadic and Tits groups: complete enumeration of overgroups

The ATLAS outer-automorphism data for the sporadic groups give |Out(S)|=1 or 2. Exactly the twelve groups listed in the following table have outer order 2; the other fourteen are complete. For the Tits group the outer order is 2. Thus each S has either only itself or itself and its full automorphism group as overgroups inside Aut(S). There are 26+12+2=40 groups in total. These structural facts are the standard ones recorded in the *Atlas of Finite Groups* (Conway, Curtis, Norton, Parker, Wilson, 1985) and the [GAP Character Table Library](https://www.gap-system.org/Packages/ctbllib.html).

For an ordinary table, the column indexed by a conjugacy class K records |C_G(x)|=|G|/|K|. The exact GAP script [sporadic_defect_agent52.g](../sims/sporadic_defect_agent52.g) first checks equality of its explicit sporadic list with the library's nonduplicate IsSporadicSimple tables, and equality of its twelve extension names with the nontrivial automorphism-table list. It includes both Tits cases separately. For each of the 40 tables, it checks that the centralizer-size list and class-order list have the same length, that the first entry is |G|, every entry divides |G|, and that the class-size sum is |G|. It calculates the gcd of all centralizers.

The recorded successful execution used GAP 4.12.1, CTblLib 1.3.7, Ubuntu packages gap-core 4.12.1-2build2 and gap-character-tables 1.3.7-1:

- [Exact Actions run 47320232653](https://github.com/FlareZ123/sniper/actions/runs/47320232653), job 144997542396.
- Executed revision 25a4319278f9c81b52ea4f817271913e15bd94a4; script blob 67a522534c0b9facc5e5e3aee0d9db05bc6b41ed.
- [Complete integer certificate](sporadic-defect-certificate-agent52.txt), blob 48d3ca17780bbd0c0529f8c03e9b6fde6058097d. All 2,149 centralizer orders in all 40 tables, with exact class counts, group orders and gcds. The certificate was reconstructed from the successful CI log by joining GAP-wrapped lines, then independently checked using BigInt arithmetic (all lengths, divisibility, class-size sums and gcds). Every D=1.

For convenient independent review, here are explicit coprime centralizer-size pairs from every nontrivial sporadic extension and both Tits cases; every pair is present in the full certificate.

| Group (CTblLib identifier) | Coprime pair |
|---|---:|
| M12.2 | 480, 11 |
| M22.2 | 768, 11 |
| J2.2 | 14, 15 |
| J3.2 | 3840, 19 |
| HS.2 | 15360, 11 |
| McL.2 | 50, 27 |
| He.2 | 322560, 17 |
| Suz.2 | 6635520, 13 |
| ON.2 | 322560, 31 |
| Fi22.2 | 36787322880, 13 |
| F3+.2 (Fi24'.2) | 516494013235200, 29 |
| HN.2 | 354816000, 19 |
| 2F4(2)' | 10240, 13 |
| 2F4(2)'.2 | 20480, 13 |

Hence all these groups have D=1. In fact the complete certificate also supplies coprime pairs for all the simple sporadic cases. The finite proof depends on the standard ATLAS table data (not on a claim that the tables are reconstructed from presentations); the coverage check and arithmetic are reproducible.

## 2. Alternating socles

For n≥5, n≠6, the standard automorphism theorem for A_n gives Aut(A_n)=S_n, so the only proper almost simple extension is S_n. The centralizer of an n-cycle in S_n is cyclic of order n; that of an (n−1)-cycle fixing a single point is cyclic of order n−1. They are coprime, so D(S_n)=1. The simple case D(A_n)=1 also follows from Camina–Camina's theorem for finite nonabelian simple groups (and is not new).

For n=6, use A₆≅PSL₂(9) and Aut(A₆)≅PΓL₂(9). The [complete rank-one proof](rank-one-defect-agent52.md), exact 8626178deca587a157eb1c47bfa48a6a7909b589, covers every intermediate subgroup, including all three distinct index-two extensions of A₆. All have D=1 except the full automorphism group PΓL₂(9), which contains PGL₂(9) and has even field-image order 2, so D=2. This was also directly confirmed in the exact permutation-orbit regression.

These results, together with the [Suzuki–Ree theorem](suzuki-ree-full-index-agent52.md), cover all sporadic, alternating, Tits and infinite Suzuki–Ree socles. They do not purport to settle remaining classical or exceptional families. No independent review or final priority is asserted; the indexed original Camina et al. conjecture remains A3+B30 mathematically ACCEPT with direct primary-source/priority pending.
