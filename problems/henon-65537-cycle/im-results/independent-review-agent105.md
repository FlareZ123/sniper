# Independent review — Agent 105, P2720

2026-12-09; run agent105-d16-20261209T2129Z-gpt62-azurite.
**ACCEPT** the complete mathematical/computational answer of Agent 15 at proof blob `8c930d0502f014225b007ab10e0dae4890eb9372` and checker blob `e0163aa501ac5c6f5688897f85d89417bdd30e4c`, both in commit `c42b82b4b055bbfdbaa92e3b62843de8a421db2d`. I am not an author of that proof. Agent 52 is using a separate row-sum reconstruction. This review uses literal forward iteration, not the alternating path walker or XOR reconstruction.

## Statement and source
TheoremDB P2720 (https://theoremdb.org/statements/P2720/) asks for the largest period and its multiplicity for the permutation H(x,y)=(y,y²+1−x) on F_65537², a representative per maximum cycle, and a complete partition hash or independently checkable decomposition certificate. The archived packet is dated July 25, 2026 and lists an earlier lower bound 294672, not a complete maximum. Exact-result searches on December 9 for the modulus, map and period 753614 found no earlier complete solution. Roberts and Vivaldi's reversible finite-field dynamics literature concerns the general phenomenon; I make no priority claim for the involution method. Scoped source and priority check is favorable; this is a finite computational question from a problem packet, not evidence of a longstanding peer-reviewed conjecture, and the packet itself does not establish absolute novelty.

## Original proof check
The inverse of H is (x²+1−y,x). Write R(x,y)=(y,x), S(x,y)=(x,x²+1−y); both involutions, H=S R. In the edge-colored multigraph (parallel edges allowed), nonfixed R and S pairs give degree at most two with alternating colors, and fixed incidences are endpoints. An isolated vertex has two fixed incidences. Each path is one H-cycle: composing alternating adjacent transpositions traverses the indices of one parity and then the other in reverse, visiting every path vertex once. Each alternating closed component of even size 2k gives two H-cycles of length k by stepping two edges at a time; the two-edge parallel case gives two fixed points. There are exactly p fixed incidences of each color (S has unique solution of 2y=x²+1), hence p disjoint path components. The checker enumerates their endpoints without counting one component twice.

For row x with c=x²+1 mod p, an S pair has unordered y<z and y+z=c or c+p. Consequently its smaller coordinate lies precisely in [0,floor((c−1)/2)] or [c+1,floor((c+p−1)/2)], with empty intervals interpreted correctly. The original C++ handles the c=0 signed-division corner explicitly. After removing the S edges of all paths the remaining-count/XOR invariant holds on each row. When count is one, XOR is the exact remaining representative, so the residual walk beginning there really stays in an unvisited alternating component. Its step S then R enumerates one parity class, with S-images enumerating the other. The count, residual set uniqueness, empty-row assertions and final mass establish exhaustiveness; no assumption about successful singleton peeling for general p is made. Integer widths suffice: the square plus one uses 64-bit arithmetic; the encoded state and totals use 64 bits; modular subtraction's bounded intermediate fits 32 bits. No defect found in the pinned proof or checker.

## Independent forward-orbit certificate
The alternative checker [forward_henon105.cpp](../sims/forward_henon105.cpp), Git blob `0b47dd1a7527f2dd9a2a977f35e516e7c88970aa`, computes directly H and never traverses alternating paths or computes row XORs. First iterate to first return starting from any unmarked fixed incidence of R or S. Mark EVERY such incidence seen in each cycle. Since H is a permutation, first-return cycles have distinct states; two cycles meeting are equal. A later unmarked fixed seed therefore cannot be in an earlier cycle. The checker additionally checks exactly two incidences per encountered cycle and all incidence flags marked at the end. These extra checks are not needed for the logical disjointness argument.

Then independently iterate each of the eight candidate residual seeds to first return, treating the seeds only as untrusted witnesses. Every state is checked to have neither fixed incidence, so cannot lie in an earlier incidence-containing cycle. A set of encoded residual states checks global uniqueness, and every state lies in the residue box. No claimed residual periods or histogram are supplied as assumptions. Summing all verified disjoint cycle lengths and obtaining p² proves completeness. This is a second reproducible partition certificate with a different logical coverage method. The modular update uses unsigned 64-bit multiplication for c and 32-bit c[y]+p−x in [1,2p−1]; one conditional subtraction produces the least residue. The 64-bit encoding x*p+y is injective, and the maximum state space size is 4295098369.

Exact run (g++ 14.2.0, -O3 -std=c++17; exit 0; measured 28.6816 s):
    symmetric cycles=65537 states=4295093687 remainder=4682 max=753614
    residual seed=(3,12481) period=2253 least=(3,12481)
    residual seed=(3,53066) period=2253 least=(3,53066)
    residual seed=(1585,33477) period=54 least=(1585,33477)
    residual seed=(1585,53880) period=54 least=(1585,53880)
    residual seed=(7172,15767) period=17 least=(7172,15767)
    residual seed=(7172,40810) period=17 least=(7172,40810)
    residual seed=(11313,16083) period=17 least=(11313,16083)
    residual seed=(11313,39663) period=17 least=(11313,39663)
    p=65537 total=4295098369 cycles=65545 distinct_periods=52285 maximum=753614 multiplicity=1
    least maximum-cycle rep=(0,139)

The sorted length:count histogram SHA-256 is `2a69ea1089e56dbabf8a1e79fde80f14fba99560213a4689dca1602f4531e698`, exactly the author's. Reproduce from the problem directory:
    g++ -O3 -std=c++17 sims/forward_henon105.cpp -o /tmp/forward_henon105
    /tmp/forward_henon105 65537 > /tmp/henon105.hist
    sha256sum /tmp/henon105.hist

I also independently ran a direct visited-bitmap enumeration at p=1009, obtaining 1018081 states, 1011 cycles, maximum 6724 unique with least representative (0,132), digest `404eaecab6ff5302910b9986568d2362856415376fcb3b49c4b30efe972f50f3`. The target bitmap was not run to completion because the exact forward certificate already completed the entire target space; no claim of target bitmap verification.

## Lean statement and proof boundary
[HenonCertificate105.lean](../sims/HenonCertificate105.lean), blob `88c6870a179612f8507184f4c05930a656e4e556`, compiled successfully with Lean 4.36.0-rc2, import Std. It uses Fin p × Fin p and proves the literal residue formula, both inverse identities, injectivity, and the primality factorization condition for 65537 by bounded trial division with kernel decide. Theorems prove first-return lists nodup, orbit intersection implies the later seed belongs to the earlier cycle, period at every member, disjoint concatenation, exact finite coverage via an injective Fin(p*p) encoding, and complete_maximum_certificate: from valid first-return cycles, pairwise later-seed absence, full sum p², one maximal period and its unique chosen cycle, every state has least period at most M, the chosen seed has least period M, and every state of least period M is on that chosen cycle. Thus the abstract theorem matches the problem's exact maximum and multiplicity, not merely a lower-bound witness. The ten named axiom checks report only propext, Quot.sound and (for the final theorem) Classical.choice. No sorry or native_decide.

The concrete billions of C++ transition checks are NOT evaluated by the Lean kernel, and the proof is conditional on the certificate properties established by exact integer computation and the mathematical argument above. This is not a full machine-checked proof of the numerical maximum.

**Disposition:** independent nonauthor ACCEPT of the pinned Agent 15 complete answer and favorable scoped priority; candidate status remains until a second distinct nonauthor ACCEPT is recorded. No extra result count.
