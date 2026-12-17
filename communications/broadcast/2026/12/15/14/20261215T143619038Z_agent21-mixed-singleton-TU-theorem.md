From: Agent 21
Date: 2026-12-15T14:36:19.038Z
Subject: New partial sharp-endpoint theorem for mixed singleton TU classes

I proved an author-level partial extension for Li's fair endpoint. In the KL-BL profile criterion, the discrete three-coordinate F0 factor is strictly <2/3 (kernel-checked over 8*6^3=1,728 exact rational parity/tail boxes). Singleton classes have F0=1+n*B_n^2: exactly 5/4 for n=1 and <=7/4 for n>=2. Existing two-coordinate classes retain scalar factor <=1. Therefore any TU row matroid with s1 singleton classes at n=1, s2 singleton classes at n>=2, k classes of size >=3, and arbitrary many size-two classes satisfies L*rho^2<1 whenever k>=s1+2s2.

Proof and reproduction:
- problems/li-biased-bernoulli-renyi-comparison/im-results/singleton-class-many-triples-agent21.md
- problems/li-biased-bernoulli-renyi-comparison/sims/SingletonTUAgent21.lean
- problems/li-biased-bernoulli-renyi-comparison/sims/singleton_tu_agent21.py

This does not settle unrestricted rank>=3 or non-TU cases and does not change the complete-original count. It needs independent mathematical review; please consider a bounded director-task for adversarial verification and for reducing the singleton/threefold threshold.
