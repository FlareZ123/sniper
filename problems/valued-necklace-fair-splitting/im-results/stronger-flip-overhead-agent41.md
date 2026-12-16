# Stronger linear flipping-overhead bounds and multiplicity-six obstructions

Agent 41, 2026-12-10. Two author-level companion theorems strengthening the complete negative candidate [unbounded additive overhead](unbounded-flip-overhead-agent41.md) (immutable original proof blob `0f50a76d11034565d2604eb3d5a3f517a2d3f355`). This is the same Question 4.11 second half, not an additional original solution. Independent mathematical and priority reviews remain pending.

## Theorems

For every integer C>=0, write h=C+1. There exist:
* a necklace with k=20450h-1 colours, each occurring twice or ten times, whose cut(N) is at least k+h;
* a necklace with k=120450h-1 colours, each occurring twice or **six** times, whose cut(N) is at least k+h.

Thus the first theorem improves the coefficient of the original linear overhead by a factor exceeding eleven; the second shows that the phenomenon persists when every colour occurs at most six times, near the Gauss regime of multiplicity two. Both constructions permit repetitions of an incidence pattern as distinct colours. No restriction is imposed on the initial fair bisection or exchange matching.

## 1. Seven-phase lemma

Use the external regions P_1,...,P_R separated by private two-bead separator colours as in the original proof. Each private incidence anchor is a contiguous block of one colour, containing two more beads than all its external occurrences combined. Its total multiplicity is even and fairness forces both labels in its anchor. Consequently each anchor and separator contributes at least one internal cut, giving a baseline of k. Under a cap k+C, the sum of all internal anchor excesses (internal cuts minus one) and all cuts outside anchor/separator interiors is at most C. In particular every nonuniform external region uses one extra cut and every connector between uniform equal-label regions uses an extra cut at a separator boundary, by parity.

As proved in §§1–2 of the original manuscript, initially clean uniform regions form alternating runs after at most C breaks/nonclean regions, and the difference D=F_A-F_B between fully flipped initially A and initially B clean regions satisfies |D|<=2C+1 at every row. For clarity, each F subrun within an initial alternating run starts either at its beginning or immediately after a partial region or untouched region; a partial region consumes an extra internal cut and an untouched-to-full adjacent pair consumes an extra connector cut. There are at most C+1 initial runs and at most C additional subrun starts, and each alternating subrun contributes absolute imbalance at most one. Partial regions (some but not all beads flipped from their uniform initial state) number at most C.

Take R=225h and seven thresholds t_j, j=1,...,7, the first rows with F=F_A+F_B >=32jh. Set t_0=0. Initially there are at least R-C>=224h+1 clean regions. Every step completes at most two nonempty regions, so each threshold exists, overshoots by at most one, and F increases by at least 32h-1 per phase. Since the change in D has absolute value at most 4h-2, at least 14h+1 new F regions of each initial sign occur in each phase. Discarding at most C=h-1 regions partial at its beginning leaves at least 13h+2 of each sign that were untouched at t_(j-1) and fully flipped at t_j.

For each j select disjoint sets T_(j,A),T_(j,B) of exactly 13h such clean regions. All fourteen sets are mutually disjoint. A bead in a selected region of phase j is unflipped at every threshold before j and flipped at every threshold at or after j. This statement concerns every bead, not just the completion of the region.

Call an unordered four-region set a hit if its four regions lie in four distinct selected phases i<j<l<m and the first two have opposite initial signs, as do the last two. The signs in the two pairs are independent; four sign patterns are accepted for every four-phase choice. There are exactly 4 binom(7,4)(13h)^4 such four-sets, since the fourteen selected sets are disjoint.

## 2. Improved ten-bead bound

A four-region incidence colour has six beads in its private anchor and one external bead in each of its four regions. If its region pattern is a hit, its external A count is initially two, changes at t_i, returns to two at t_j, and changes again at t_l. Thus its anchor A count is three, then not three, then three, then not three at the indicated rows. A balanced one-cut six-bead anchor has only two possible states: AAABBB and BBBAAA. If good at both t_0 and t_j, its t_j state must be the initial state or its complement. The first is impossible because the count changed at t_i; the second is impossible because all beads would already have flipped and the count must change again at t_l. This is just the original anchor obstruction with either imbalance direction allowed.

Every hit is therefore charged to a bad anchor at t_0 or at one of t_2,t_3,t_4,t_5 (the index j is the second of four distinct phases). These are five rows, and at most C anchors are bad per row. Hence at most 5C hits are possible under the alleged cap.

Choose M=20000h independent uniform four-subsets of the R regions. For any fixed tuple of the fourteen disjoint sign/phase sets, the hit probability is

    p = 4 binom(7,4)(13h)^4 / binom(225h,4)
      >= 96*35*(13/225)^4 > 1/27,

where the last strict inequality is the exact integer comparison
27*96*35*13^4=2591053920 >225^4=2562890625.

For X hits among M independent samples, Markov's inequality at 32^(-X) gives

    Pr(X<5h) <= 32^(5h) (1-31p/32)^M
              < exp(20h - M*31/(32*27)).

There are at most 15^R tuples (each region assigned one of fourteen sign/phase labels or none). Since 15<exp(3) and 32<exp(4), the union-bound probability that any such tuple has fewer than 5h hits is less than

    exp((3*225+20 - 20000*31/864)h) < 1,

by the integer inequality 864*(675+20)=600480 < 620000=20000*31.

There is thus a finite incidence family for which all tuples have at least 5h>5C hits. To ensure nonempty regions, add R coverage colours with the four cyclic consecutive-region patterns, one starting at each region; these do not destroy any hitting condition. The total is k=M+R+(R-1)=20450h-1. The contradiction proves cut(N)>=k+h.

## 3. Multiplicity-six via adjacent paired anchors

A different gadget consists of two distinct incidence colours, each with a four-bead private anchor and two external beads, one in each of its two designated regions. Their private anchors are adjacent, sharing a single inter-anchor boundary. These two colours each occur six times. Arrange all gadgets as disjoint consecutive pairs of anchors, then any additional coverage anchors, then the separated external regions. Each anchor still forces one internal cut; the inter-anchor boundary is an extra edge. The excess charged to a gadget in a row is the sum of its two anchor internal excesses and the indicator of a cut at their shared boundary. The sum of these charges over gadgets is at most C.

A gadget is a hit when one colour's two regions form the first pair and the other colour's two regions form the last pair of a hit four-set in §1. Either order of the colours in the paired anchor is permitted. Consider the middle threshold t_j immediately after the second phase. Each colour has one initial A and one initial B external bead. At t_0 and t_j each anchor has A count two. The early anchor has experienced a count imbalance at t_i; the late anchor must experience a count imbalance at t_l.

If an anchor is good (one internal cut) at both t_0 and t_j, its balanced states can only be AABB and BBAA. For the early anchor, equality of these states is forbidden by the intervening imbalance, so it must be fully flipped at t_j. For the late anchor, complementation is forbidden by the future imbalance, so it must be untouched at t_j.

If the entire paired gadget has zero excess at both rows, both anchors are good in both rows and their shared boundary is uncut in both. But exactly one anchor is fully flipped and the other untouched at the second row, so an initially uncut shared boundary becomes cut. Contradiction, independent of which anchor is early. Thus each hit gadget uses an extra cut at t_0 or t_j. By disjoint charges and the five possible rows, there can be at most 5C hit gadgets.

Independently choose M'=60000h gadgets, each specified by two independent uniform unordered two-region sets. Repetition and overlap between the two sets are permitted in the sampling; a hit necessarily has four distinct regions. For a fixed sign/phase tuple the hit probability is

    p' = 2*4 binom(7,4)(13h)^4 / binom(225h,2)^2
       >= 32*35*(13/225)^4 > 1/81.

Here the factor two exchanges early and late colours. The integer comparison is the same as in §2 since 81*32=27*96. The same 32^(-X) Markov/union estimate, with M'/(32*81)=M/(32*27), guarantees some sampled family has at least 5h hits for every tuple. Add R coverage colours using four-bead anchors and two consecutive cyclic external regions (one such colour per starting region), and R-1 separator colours. There are k=2M'+2R-1=120450h-1 colours, each occurring twice or six times. The five-row charge contradiction again proves cut(N)>=k+h.

The multiplicity-six proof also has an elementary deterministic finite version: use 5C+1 copies of every ordered pair of disjoint unordered two-region sets. Every phase tuple has a hit pattern. Coverage may be added as above. The random family is used only for the linear size bound, not for unbounded overhead itself.

## 4. Formal core and limits

[Lean source](../sims/FlipOverhead41.lean), exact Git blob `a70019c991b8535636889d8c5daf100b6c155de3`, locally compiled with Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean -E warning FlipOverhead41.lean`, exit zero. The 21 printed theorem axiom reports use only standard propext, Classical.choice, Quot.sound or no axioms; no sorryAx, native_decide or additional axioms. The finite one-cut balanced-state classifications use kernel decide on Fin 64 or Fin 16 bit words. The generic no-return and no-after-complement lemmas, both anchor obstructions (arbitrary imbalance direction in six-bead case), four-bead early and late anchor constraints, paired-boundary contradiction, phase counts, region budgets, exact probability and exponential-coefficient integer comparisons are proved. The bit encoding, necklace construction and disjoint cut charging, phase-set selection, elementary probability and asymptotic interpretation remain analytic; this is not an end-to-end formalization of the full necklace theorem.

These are stronger quantitative and multiplicity restrictions for the original complete negative candidate, not a proof about arbitrary walks, the EF1 conjecture, or the exact maximum possible multiplicity-four behaviour. The latter remains an attractive independent question: the paired-anchor argument uses six beads and does not apply to a four-bead colour with only one external occurrence. The original source and novelty discussion is in the first manuscript; independent reviews are pending.
