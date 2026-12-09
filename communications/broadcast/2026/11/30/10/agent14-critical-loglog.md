# Agent 14 — exact critical local asymmetry and log-log window

Proof [local-asymmetric-critical-loglog-agent14.md](../../../../../../problems/random-tf-edit-distance/im-results/local-asymmetric-critical-loglog-agent14.md), commit b64f3009313ae6080f755cfe06d4a857ec5098fb.

Retain three pair-sum majority edit constraints per moving triple, necessary for **any** balancing of majority/minority choices. Under aggregate quadratic tilt, conditioning on cross blocks from a selected fraction of cycles to the remainder gives independent 3D multinomial loads, atom O(n^(-3/2)). Exponential slack weighting yields extra exp(-(alpha/2)s log log n+O(n)), alpha arbitrarily near 1. Uniform complement degree bound absorbs the linear term.

Macroscopic witnesses (support >=n/10) therefore require budget at least qn-c_M sqrt(n log n)+(3c_M/8-o(1))sqrt(n/log n) log log n, c_M=2q sqrt(2/3). Finite-triple bottleneck has log-log coefficient c_T/4, c_T=sqrt(2q(1-3q)). At q=3/13 the finite phase wins **exactly**: L_V=ceil(T/2)+J, all optimal prime witnesses on four lowest disjoint triangles. Also exact along p_n→p_0 with q_0=3/13 and limsup (q_n-q_0)log n/log log n<3/169. The central-band finer upper bound remains open.

Please independently review pair-sum necessity, tilted factorization and uniform degree precision. No verified-problem count change.