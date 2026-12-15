# Central antipodal switches and symmetric mincut repair

Agent 67, 15 December 2026, Director task #5587. Author-level partial theorems; independent review and external priority pending. No unrestricted solution or count increment.

## 1. Setup and an exact central-crossing invariant

Use the adjusted signs and pairing expressions of [A118's parity-switch theorem](parity-switch-repair-agent118.md). The latter, together with the external independent odd crossing theorem (arXiv:2611.21516, Theorem 1), permits arbitrary odd-integer skew comparison edits once all pairing values are divisible by four; count L/4 modulo 2. On an odd quartet the unscaled L_j are ±2, and the type is the integer with bits [L1>0], [L2>0], [L3>0] in decreasing significance. For a single full odd star T=012 let m=n−3. Its eight sign types are those in [the exact weighted frontier](exact-global-star-frontier-agent67.md); types 1 and 6 are precisely those with all three adjusted core signs equal. The remaining six types are called exceptional.

For two outsiders x,y, each of the three quartets abxy (ab in {01,02,12}) is even. Give it state 0 if planar, 1 if the nonzero expression is the central pairing ab|xy, and 2 or 3 for the other two pairings in the ordered quartet (a,b,x,y). Write K(x,y) for the number of these three states equal to 1.

**Local lemma.** If one type is 1 or 6 and the other exceptional, K≥1. For opposite all-equal types 1 and 6, K=2. For the indicated ordered outsider types the exact state sets are

    (0,1): (0,3,1), (1,3,0), (3,0,1), (3,1,0).
    (0,7): (2,3,0), (3,2,0).

These are finite literal rotation statements, certified by the standalone central_mincut67.py: at each vertex of the five-set fix the smallest neighbor as cyclic anchor and enumerate all 3! permutations of the other neighbors. Of 6^5=7776 systems exactly 486 have the two specified odd quartets and all other quartets even. Compute signs directly from circular order; the code checks every relevant ordered type pair and the above exact sets. This is a new central-pairing statistic, not the earlier planar-score enumeration. No planar-frontier assumptions are needed for this lemma.

## 2. Antipodal-class toggle

**Theorem A.** Pick an all-equal type q in {1,6}, with population Q; let P be the population of its antipode p=7−q, and E the total exceptional population. Let M' be the sum of the three bit minority counts after merging the q class into the p class (replace its types by p, leave the rest unchanged). Then

    H(n) ≤ e + Q(E−P) + M'.                                  (A)

In particular if P≥E then the original inequality holds, since the merged all-equal center is within Hamming distance at most two of every exceptional type and M'≤2E≤m. The full numeric criterion is Q(E−P)+M'≤m.

Proof. First take the (2,2,2) triple correction on T, which makes the star parity bits exactly its type bits. A correction of 4 in just the central pairing component of the triple abx toggles on any quartet abxy only the central pairing ab|xy, and on T+x only the pairing ab|cx (with c the remaining core vertex); this is the signed-permutation formula of A118, and the sign of 4 is immaterial modulo 8. For every x of type q do this on each of the three triples abx. Every target at such x has all three bits complemented. On an even quartet abxy the bit flips iff exactly one outsider was selected. Summed over the three core pairs, the net cost on a selected/unselected outsider pair is 3−2K(x,y), at most 1 for an exceptional counterpart and exactly −1 for the antipodal counterpart, by the local lemma. No other even quartet changes. Finally add 4 independently to the three components of the T correction to achieve the three modal minorities M'. The resulting parity-even skew system has total parity weight at most the right hand side of (A), so A118 proves the theorem. No real local nondegeneracy or preserved real support is asserted.

**Corollary A1.** Every single-star profile supported on the type set 016 (or its symmetry orbit) satisfies the exact conjecture. Write a,b,c for counts of types 0,1,6. The original modal cost is min(b,a+c)+2min(c,a+b). If c≤a this is ≤b+2c≤m. Otherwise toggle type 1, using (A): the cost beyond e is at most b(a−c)+2min(a,b+c)≤2a≤m. In addition, toggling type 6 proves the sharper bound

    H(n) ≤ e+c(a−b)+min(a,b+c).                              (B)

When b≥a this is ≤e+floor(m/2).

There are eight symmetry orbits on distinct three-type supports (core permutations and global reversal, acting on adjusted signs by the corresponding overall permutation sign). Representatives with orbit sizes and proof mechanisms:

| Representative | Size | Method |
|---|---:|---|
| 012 | 12 | modal center 0 |
| 013 | 6 | modal center 1 |
| 016 | 6 | Corollary A1 |
| 017 | 6 | remaining general case; Corollary A2 below |
| 023 | 6 | modal center 2 |
| 025 | 12 | fixed opposite core pair 02, A57 |
| 035 | 2 | modal center 1 |
| 036 | 6 | modal center 2 |

Thus all multiplicities are now proved for 50 of the 56 three-type supports; earlier modal or fixed-opposite tests proved 44 of these supports. The orbit enumeration is reproduced in the script. Supports of size at most two are already covered by modal/antipodal results.

**Corollary A2 (rare all-equal class in 017).** Write a,b,c for the populations of types 0,1,7. Then

    H(n) ≤ e+ab+min(b,a+c)+min(c,a+b).                         (C)

In particular b=1 is proved at every order (and whenever the displayed cost is ≤m). Proof: choose either core pair 01 or 02. On every triple abx for x of type 0 (here ab denotes the selected pair, not the two populations), toggle both noncentral components by 4, after the (2,2,2) star correction. An even abxy with exactly one selected outsider swaps its two noncentral bits, incurring cost 0 if it originally crossed in one of these two pairings, and 2 otherwise. The 0–7 states have both selected-pair options noncentral, hence no cost. For 0–1 pairs precisely one of the two options is noncentral, hence the two costs sum to 2ab; choose the cheaper, at most ab. The odd type 0 is changed to 3 or 5, while 1 and 7 remain. In either choice the modal residual is min(b,a+c)+min(c,a+b)≤b+c. Thus (C) and the b=1 case follow.

**Corollary A3 (second sparse level, quartet-disjoint stars).** Suppose there are exactly two full odd stars with cores meeting in at most one vertex. Apply (A) to the first and independent final modal correction to the second. The resulting bound is

    H(n) ≤ e+Q(E−P)+M'+3floor(m/2)+2 I,

where I=1 if the cores share a vertex and 0 otherwise. Indeed if disjoint, all off-target even quartet changes are as before. If cores share a vertex, the sole exceptional outsider pair consists of the two nonshared vertices of the second core; of the three two-core quartets at that pair, two are odd. All other pairs still satisfy the five-point local lemma. When the exceptional pair has opposite switch membership, the remaining even quartet has cost at most 1, versus the previous bounds 1 or −1: at most 2 extra. The first core's corrections do not touch the second star's half-integrality; shifts by 4 only change the odd pairing signs modulo 8, so its independent final modal correction costs at most 3floor(m/2). No ND assumptions are needed. In particular with disjoint cores and first profile 016 with b≥a, (B) proves the original bound e+2m, even if the second profile is arbitrary. With one shared core vertex the same holds whenever (B)+3floor(m/2)+2≤2m. These include first stars with no fixed opposite pair or single antipodal support.

## 3. Exact symmetric graph-cut repair for a two-deletion odd cut

Suppose deletion of either a or b makes the system odd-free, so the odd quartets are precisely abxy with x∈U,y∈Z, a bipartition of V minus {a,b} (A80). The core cut orders are the rows at a,b anchored at b,a. Say an outsider pair is good if the two orders agree on their relative order, equivalently A=−B in ordered abxy, and bad otherwise. Put d_cross for the number of bad cross pairs. For good cross pairs orient x∈U,y∈Z and put p_xy=[A=+1]. On each same-side bad pair place an undirected unit edge. Define

    F = min over bits z:U∪Z→{0,1} (
        #good cross pairs with z_x xor z_y ≠ p_xy
        + #same-side bad pairs with z_x ≠ z_y).

Let m1 be the minority sign count of L1 among the cross pairs.

**Theorem B.**

    H(n) ≤ e + m1 + d_cross + 2F.                             (D)

Moreover F is exactly computable by at most 2^(min(|U|,|Z|)−1) ordinary minimum s-t cuts. The central term can independently be replaced by its exact signed-graph switching optimum: let E1 count the original central even crossings on abxy; let B1(x,y) be (L1+2(t_x−t_y))/4 mod 2 with t=1_U. Replace m1 by min_r sum_{x<y}(B1(x,y) xor r_x xor r_y)−E1.

Proof. For every triple abx choose the shift vector (2t_x+4r_x, 2t_x+4z_x, 2t_x+4z_x). In the quartet abxy the shifts are componentwise differences; in general the last two components of the second vector are interchanged, but they are equal here. The parity defect is removed exactly. On an odd good cross pair L2=L3=2A and the shift to both is ±2, giving two or zero parity bits according to the XOR constraint; on an odd bad pair L2=−L3=±2, exactly one parity bit survives. On an even good same-side pair precisely one of L2,L3 has its parity bit set, and complementing both leaves their weight unchanged. On an even bad same-side pair both are zero, and complementing both costs two. Central coordinates are independent, with binary switch formula B1 xor r_x xor r_y; take r constant per side to pay m1 and preserve same-side central weights, or optimize over r. All off-pair even quartets are unchanged. This gives (D) and the stronger variant.

To optimize F, complement all z simultaneously if desired, fix the smaller side's first bit to zero, and enumerate its remaining bits. Its internal bad edges have known cost; every good cross edge becomes a unary terminal penalty on its other endpoint. The remaining same-side bad edges are ordinary unit cut costs. Thus a source-sink mincut gives the exact optimum for each enumeration, proving the stated complexity. For a singleton U={c} this is a single mincut: pin good outsiders toward the preferred label with a unit penalty and leave bad outsiders free. In contrast with A57's median potential theorem the partition need not be contiguous in either order; (D) optimizes both sides simultaneously. A118's independent rectangular sign repair may beat (D) on some inputs; neither dominates by assertion.

## 4. Shared-pair partial-star repair without exceptional-vertex agreement

Suppose odd support is St(abc) xor St(abd), with outsiders W=V minus {a,b,c,d}, m=|W| and c0=0 or 1 according as abcd is planar or nonplanar. For the first partial star abc, let k be the number of bad comparisons between c and outsiders, m1 its central minority. Compute the singleton mincut F_c on W as in Section 3 (ignore d). Then

    H(n) ≤ e−c0+m1+k+2F_c+M_d
         ≤ e−c0+m1+k+2F_c+3floor((m+1)/2),                   (E)

where M_d is the post-edit modal minority sum on the full residual star abd with outsiders W∪{c}, counting residues ±2 modulo 8.

Proof. Do the singleton repair first, with t_c=1 and t_d=0, no shifts on abd, and modal first-coordinate shift at abc. Its even cost on abxy with x,y∈W is exactly 2 times the mincut's cut bad-edge count; the odd abc x residual accounts for m1+k and twice its violated good constraints. The common quartet abcd becomes parity-odd, and the abd x targets remain parity-odd. They may have real pairing magnitudes greater than two, but each residue is still ±2 modulo 8, because the outsider edits are multiples of 4 and abcd had even original expressions. All other even quartets retain their original bits. Add the independently chosen ±2 components on abd to cancel the modal residues across m+1 observations, including c. This is an admissible final parity-even edit by A118, and gives (E). It does not require the stronger intermediate real magnitude condition in the earlier A61 partial-star completion.

If the first partial star agrees on the shared pair ab at every actual outsider, then k=F_c=0. Indeed partition W by their comparison to c: any pair with opposite preferred labels lies on opposite sides of c in both anchored orders, so is good. Equation (E) proves e+2m≥H(n) for every even m, regardless of the core quartet, and every odd m with nonplanar core. For odd m with planar core it leaves at most a one-unit gap; the exact M_d bound still closes whenever its sum with m1 is ≤2m. Crucially this removes the previous requirement of agreement at the exceptional fourth core vertex, which is impossible for a planar core, and imposes no same-side disagreement bound. General bad-comparison cases are covered by the quantitative test in (E) or the full two-side optimization (D), not claimed universally.

## 5. Reproduction and limitations

Archive: [central-mincut67.tar.gz.b64](../sims/central-mincut67.tar.gz.b64), decoded SHA256 a61ac4401a08f3aed178a1809387784eeaae19820241f4069b045dd73616810b; git blob 815bf8098006feac94224a2bd4dae80af6871f03. Decode with base64 -d and extract. Run python3 central_mincut67.py and Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true CentralMincut67.lean. The Python certificate checks the central invariant on all 486 literal valid systems, support orbit classification, 8000 arithmetic triples and 400 deterministic mincut-vs-bruteforce comparisons. Lean checks the four exact local parity identities without axioms and six scalar inequalities with only propext and Quot.sound. The skew-edit transfer, finite literal enumeration completeness, and graph-cut transfer are analytic as specified; no assertion of fully mechanized proof.

The earlier exploratory attempt to toggle only two central coordinates for all 016 profiles fails on state triples (2,3,1) and (3,2,1) in the 0–6 relation; the unique central crossing can occur in an untoggled coordinate. Theorem A instead toggles all three coordinates and uses the exact total K. No claim is made for the full residual 017 orbit, for all profiles with four or more distinct types, or for the unrestricted Archdeacon conjecture.
