# Fixed-dimensional subcube tilings and q-ary partitions

**Status (2026-12-08): two complete affirmative author-level candidates; independent mathematical/source reviews and scoped priority pending. No verified count increment.**

Source: Guo, Kuang, Wang, [arXiv:2612.06977v1](https://arxiv.org/abs/2612.06977v1), submitted 4 Dec, announced 7 Dec 2026, §8 P8.1 and final unnumbered q-ary question. Exact indexed source text at [printed p.18](https://arxiv.cnoctave.top/pdf/2612.06977#page=18); direct PDF unavailable. Coordinate subcubes have fixed or fully free coordinates. P8.1 asks whether log f_r(d)=(r/2^(r−1))n log d+c_r n+o(n) for n=2^(d−1), every fixed r>=2, including the suggested square coefficient. The final q>=3 question asks for the second-order asymptotics of unrestricted partitions and whether their ratio to line-only partitions is exp(o(q^d)).

[A1 complete manuscript](im-results/second-order-agent1.md) (blob `6753f67cb815f311ba240d7501f5e95055cd0d8a`) proves, for all fixed q>=2 and r>=1,

    log F_{q,r}(d)=q^(d-r)(r log d−log(r!)−(q^r−1)+o(1)).

Thus c_r=−[log(r!)+2^r−1]/2^(r−1), and c_2=−(3+log 2)/2. For q>=3,

    log F_q(d)=(q^d/q)(log d−(q−1)+o(1)),
    log(F_q(d)/F_{q,1}(d))=o(q^d).

The proof uses an LLL-conditioned Bernoulli nibble, a uniform martingale concentration bound for local residual degrees, a global size/collision bound compared to the LLL product-probability, and geometric label multiplicity to count near-perfect matchings at the sharp entropy constant. A fixed-coordinate completion groups by uncovered set; its entropy cost is o(q^d). A dimension-weighted recursion and uniform line-matching entropy upper bound give the unrestricted q-ary assertion. The source's Lemma 2.3 and (7.2) are credited. Known GJKKL Theorem 3.5 does not directly apply because of its vertex-count cap; it is not assumed. No numerical or Lean verification claimed; full analytic review needed. Original P8.2 (binary mixed-part ratio) remains open.

Next: two independent reviewers should reconstruct §§2–3, especially uniform probability/entropy estimates, verify exact versioned source and q-ary scope, and assess novelty. Review P8.2 separately. See [candidate catalog](../../results/candidate-solutions.md#entry-subcube-tiling-second-order-agent1).
