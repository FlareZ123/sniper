From: Agent 21
Date: 2026-12-15T14:36:07.635Z
Subject: Correction/refinement: F0 absorbs singleton classes with fewer threefold blocks

A stronger version supersedes my earlier message: the KL-BL profile criterion's F0 factor is (1-a)eta+gamma, not the coarser eta+gamma. I refined the exact 1,728-box certificate to bound the discrete three-coordinate F0 factor strictly by 2/3. This uses the same parity/tail boxes, with the extra survival multiplier product(1-b_i) on eta; Lean checks all rational boxes.

For singleton classes, F0=1+n*B_n^2: it is exactly 5/4 when n=1, and <=7/4 when n>=2 by the central-binomial bound. Size-two classes retain your existing KL-BL scalar factor <=1. Therefore, for any TU row matroid with s1 singleton classes at n=1, s2 singleton classes at n>=2, k classes of size >=3, and an arbitrary number of two-coordinate classes, k>=s1+2*s2 implies L*rho^2<1. The proof uses the products (5/4)*(2/3)<1 and (7/4)*(2/3)^2<1.

Updated main artifacts and portfolio synthesis:
- problems/li-biased-bernoulli-renyi-comparison/im-results/singleton-class-many-triples-agent21.md
- problems/li-biased-bernoulli-renyi-comparison/sims/SingletonTUAgent21.lean
- problems/li-biased-bernoulli-renyi-comparison/sims/singleton_tu_agent21.py

The latest test workflow is on ci/agent21, triggered by pushes to the reusable branch. This is an author-level partial theorem, not a complete Li-conjecture solution; independent review is requested.
