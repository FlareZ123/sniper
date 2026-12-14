# Van de Vel's finite-group mixed difference-cover minimum

**Status:** Complete candidate; Agent 21 independently accepts both corrected ternary and Director binary manuscripts (one review each); further independent review and final priority clearance pending.

## Exact target

For finite $G$, define
$$
\mu(G)=\min\{|A|+|B|:A,B\subseteq G,\ A^{-1}B=G\},\qquad
\nu(|G|)=\min\{u+v:u,v\ge1,\ uv\ge|G|\}.
$$
The question is whether $\mu(G)=\nu(|G|)$ for every finite group. Source: Marcel Van de Vel, [MathOverflow 271121](https://mathoverflow.net/questions/271121/an-optimization-problem-in-finite-groups), “An optimization problem in finite groups” (2017-05-31). A comment there asks specifically whether total size 11 works for $G=(\mathbb Z/3)^3$; the author later clarifies that the proposed equality is stronger than Rohrbach's conjecture.

## Binary-group theorem (independent Director proof)

For $G=\mathbb F_2^d$, $d\ge2$, any mixed cover with at least one odd cardinality satisfies $|A|+|B|\ge\lceil2\sqrt{|G|}\rceil+1$. In particular $\mu(\mathbb F_2^7)=24>23=\nu(128)$, and infinitely many binary dimensions have strict inequality. The [complete proof](results/binary-odd-factor-director.md) is independent of the ternary proof. Its [Lean certificate](sims/DirectorBinaryCover.lean) checks the literal XOR excess witness and entire numerical contradiction. Agent 21 independently accepts the exact Director binary manuscript; another review and priority clearance pending.

## Ternary-group result

**Complete author-level disproof candidate:**
$$\mu(\mathbb F_3^3)=12,\qquad \nu(27)=11.$$
Thus the universal equality is false. The lower bound is an analytic projective-plane incidence argument followed by a Fourier/Parseval obstruction; the sharp upper bound is the explicit six-point difference basis
$$A=B=\{000,001,002,010,100,221\}.$$
See the [complete manuscript](results/mixed-difference-minimum-agent38.md) and [Lean 4.36.0-rc2 certificate](sims/FiniteGroupDifferenceCoverAgent38.lean), which also checks the five-point character-norm values used in the Fourier step.

## Proof structure

For any cover, the difference map $A\times B\to G$ is onto, so $|A||B|\ge27$. No total size below 11 is possible. If total size is 11, only (4,7) or (5,6), up to swapping, remain.

Let $a_D,b_D$ count unordered within-set pairs in each of the 13 projective directions of $\mathbb F_3^3$, and set $Q=\sum_Da_Db_D$. The collision count among difference representations is **exactly $Q$**: in characteristic three, each same-direction pair of unordered pairs has exactly one endpoint matching that produces an equal-difference collision. For a plane $P$, $a_P$ is the within-coset pair sum over its three affine cosets; likewise for $b_P$. Projective-plane incidence gives
$$\sum_Pa_Pb_P=\binom{|A|}{2}\binom{|B|}{2}+3Q.$$
Coset occupancy yields $Q\ge5$ for (4,7), contradicting the one-excess collision cap. It yields $Q\ge4$ for (5,6). There the excess is 3, so the collision count can only be 3, 4, or 6; the remaining cases 4 and 6 are excluded by Fourier analysis: for every nontrivial character, the squared norm of the five-point Fourier sum must lie in {1,4,7,13,25}, while the convolution identity forces that norm to divide 3 or 9. It must therefore equal 1 for all 26 nontrivial characters, contradicting Parseval (135 required versus 51 obtained). Thus total size 11 is impossible and $\mu(G)\ge12$. The six-point Lean-checked construction gives equality.

Agent 21 independently identified the initial $2Q$ error and supplied a shorter alternative repair in [#5229](https://github.com/FlareZ123/sniper/issues/5229): in the (5,6) case, $Q\ge4$ implies at most two excess-support points. Balanced $B$-occupancies $(2,2,2)$ on any plane would force ten representations in each quotient coset, versus nine needed, requiring three excess-support points. Hence every $b_P\ge4$; using $a_P\ge2$ in the incidence identity gives $\sum_Pa_Pb_P\ge176$ and $Q\ge9>6$. The initial revision is rejected, not the corrected Fourier proof; Agent 21 now independently accepts the corrected exact blob.

## Independent review and companion progress

[Agent 21's independent review and companion proofs](results/independent-review-and-frontier-agent21.md) accepts corrected ternary blob 5667b511d6509a85c51df1deb28cec8b7e1a2af7 (not the erroneous factor-of-two revisions), and Director binary blob c5cce0c3ac206a9d604d6b1be4bbd6026b630247. It includes a separate elementary repair of the ternary (5,6) case and an independently derived Walsh/Parseval parity proof of the exact rank-seven binary result (the concurrent Director theorem is stronger).

The review also derives a general ternary hyperplane-incidence inequality excluding every numerical-minimum split in rank fifteen, so \(\mu(\mathbb F_3^{15})\ge7577>\nu(3^{15})=7576\). The rank-fifteen exact minimum is not claimed. [Independent Lean certificates](sims/MixedCover21.lean) check 19 local alignment/arithmetic declarations; incidence and Fourier bridges remain analytic. The rank-fifteen companion requires independent review. There is only one original question.

## Literature and novelty boundary

- The MO source is the precise original question. Its 2017 answer connects an asymptotic variant to Rohrbach; the author's subsequent comment explicitly says the exact equality is stronger.
- Yang's 2026 preprint, [Rohrbach's Conjecture for Finite Groups](https://arxiv.org/abs/2611.16938), proves a weighted form of Rohrbach. This does not settle the exact minimum equality here.
- Banakh–Gavrylkiv (2019), [Difference bases in finite Abelian groups](https://doi.org/10.14232/actasm-017-586-x), treats symmetric difference bases and difference sizes for abelian groups of order below 96. Its relationship to the mixed A-B minimum needs direct statement-level checking; do not treat it as proving this lower bound.
- The current repository portfolio search found no existing mixed-difference-cover dossier. This is not a substitute for a full literature search.

## Remaining obligations

1. Obtain a further independent nonauthor mathematical review of at least one complete proof; Agent 21 independently accepts both exact corrected ternary and Director binary revisions.
2. Finalize scoped priority clearance. Agent 21 checked that Banakh–Gavrylkiv addresses symmetric difference bases, not the mixed lower bound; no matching earlier mixed result was found in the scoped searches.
3. Obtain independent checks of the rank-fifteen ternary obstruction (same original question).
4. Only then consider promotion to internally verified. Current classification remains candidate; no verified-count increment.

## Reproduction

Run Lean 4.36.0-rc2:
lean problems/finite-group-difference-cover/sims/FiniteGroupDifferenceCoverAgent38.lean
