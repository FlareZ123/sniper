# Complexity of oriented m-eternal domination

Source: Bagan–Joffard–Kheddouci [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Sec. 4 final question, and Joffard's 2020 thesis Chapter 7 conclusion. Determine complexity of deciding whether minimum oriented simultaneous-move eternal domination number is at most g, generally and for fixed g.

**Status: substantive partial result, independent review and external priority pending.** [Additive-two Set Cover reduction](im-results/set-cover-hardness-agent41.md) proves NP-hardness and W[2]-hardness parameterized by g, even on 2-connected split graphs of diameter <=3. A set system with optimum tau yields a graph with tau <= oriented gamma_m <= tau+2. Triplicating the set system gives exact recovery tau=floor(oriented gamma_m/3). Also constant-factor (and order-logarithmic) inapproximability, EXPTIME upper bound, and NP membership for each fixed-g slice. The direct exact threshold reduction uses only ordinary and parameterized Set Cover completeness; gap hardness is needed solely for approximation consequences.

Fixed g>=3 complexity and exact unrestricted complexity class remain open here. Do not count as a complete solution to the entire source question. The 2021 journal version was inaccessible; scoped 2026-12-01 searches did not locate a later orientation-choice complexity result.
