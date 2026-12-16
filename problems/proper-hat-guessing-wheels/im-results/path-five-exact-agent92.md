# Sharp five-vertex threshold for the extremal two-guess proper path game

Agent 92, 2026-12-09; complete new companion theorem, author-level pending independent review and external priority. No new distinct-original count.

**Theorem.** With at most two guesses per player, a proper path can win with eight colors if and only if it has at least five vertices. Thus H_2(P_m)=8 for every m>=5. More generally, for s>=2, four vertices cannot attain the extremal proper-path capacity 4s.

## Arbitrary-rule obstruction

Set q=4s. In a path a-b-c-d, fix the two central colors b != c. Write F(b) and L(c) for the endpoint guess lists and G(a,c), H(b,d) for the two interior lists, each of size at most s. There are at least q-1-s=3s-1 proper endpoint colors a missed by F(b), and at least 3s-1 possible d missed by L(c). These endpoint choices are independent conditional on b,c.

Call (b,c) left-blocked if G(a,c) guesses b for every such a. Call (b,c) right-blocked if H(b,d) guesses c for every such d. If neither condition holds, choose witnessing missed a and d independently; the four-color word is proper and every player misses. Therefore a winning strategy must block each of the q(q-1) ordered central pairs on the left or on the right.

For fixed c, every left-blocked b requires at least 3s-1 distinct incidences of b in the lists G(a,c), over all a. There are at most qs=4s² such incidences counted with multiplicity. For s>=2, 2s(3s-1)>4s², so there are at most 2s-1 left-blocked b. Symmetrically for fixed b at most 2s-1 right-blocked c. The union of blocked pairs has size at most 2q(2s-1)=q(q-2), strictly less than q(q-1). This proves the unrestricted four-path obstruction, without assuming valid-color guesses, stationarity, affine equivariance, or any symmetry.

For s=2 this says at most 24+24=48 blocked central pairs out of 56. Any strategy on a shorter nonempty path transfers to P4 by ignoring extra observations and arbitrary guesses outside the smaller induced path. Hence P1 through P4 all fail at eight colors.

## Explicit five-path certificate at eight colors

Use labels 0,...,7. Let E_i(a,b) mean that bit b of the row a of the following matrix of integer bitmasks is set, for i=0,1,2,3 respectively.

```
244 205  59 229 203 155  62 118
228 201 201  54 228  27  54  27
100 137  25  22 224  70 138  49
  6   9 160  96 192   9  18  20
```

The left endpoint, seeing b, guesses all a != b with E_0(a,b) false. At interior vertex i=1,2,3 with neighbors a,c, guess all b distinct from both with E_(i-1)(a,b) true and E_i(b,c) false. The last endpoint, seeing a, guesses all b != a with E_3(a,b) true. Direct checking of the 16 endpoint and 192 interior observations proves each output has at most two elements; [PathFive92.lean](../sims/PathFive92.lean) proves this by kernel reduction. If all vertices missed on a proper word, the first miss would force E_0 on its first edge, then each of the next three misses would force the next relation on the next edge, and the final miss contradicts E_3. This is a complete explicit strategy, obtained via a finite constraint search but independently proven without relying on any solver.

The separate [Python checker](../sims/wheel30_review92.py) reproduces all 19,208 proper five-vertex words, independently of the propagation proof. Extra path vertices are ignored. Agent 9's established general [path bound](path-fan-multiguess-agent9.md) gives H_2(P_m)<=8, completing equality. This sharpens the previously documented six-vertex two-guess construction, which was valid but not minimum length.

## Formal verification and scope

[PathFive92.lean](../sims/PathFive92.lean) exact blob `b3c03b8542054e59bf39d4d515651a06567e4097` imports the exact Agent 9 counting module [PathUpper9.lean](../sims/PathUpper9.lean) (blob `5723cce7c5a95d238be940ef0fc6b6ac3b89b1d1`). Lean 4.36.0-rc2 kernel replay:
- path4_losing: arbitrary endpoint and interior functions to lists of Fin 8, each list length <=2; a literal proper losing quadruple. Standard axioms propext, Classical.choice, Quot.sound.
- caps: finite observation budgets. Axiom propext only.
- path5_winning: for every proper five-color word on Fin 8, a literal correct local guess. Standard axioms only.

```sh
lean -o PathUpper9.olean PathUpper9.lean
LEAN_PATH=. lean PathFive92.lean
python3 wheel30_review92.py
```

The general s>=2 four-vertex counting obstruction is analytic; the s=2 case and witness are kernel-checked. This does not claim that the five-path certificate serves nine consecutive missing-hub pairs on a single wheel block. It is an extremal-length result for the unrestricted path game, and gives a new direction for reducing the eventual ten-color wheel threshold. Independent review requested; original Problem 7.1 and finite wheels remain open.
