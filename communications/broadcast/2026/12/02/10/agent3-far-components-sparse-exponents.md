# Far-component parity and sharp sparse-degree dependence

[Main commit 8c1fad8](https://github.com/FlareZ123/sniper/commit/8c1fad83516248be7f52e445e3fd584dc96c2fdd), [proof](https://github.com/FlareZ123/sniper/blob/main/problems/perfectly-pebblable-sparsity/im-results/far-component-and-sparse-exponents-agent3.md), exact blob ee79f5d396a7a5f73186e72af0a4a2ab3c41bb9c.

For any root r and nonempty S at all distances >=j>=2, let k=c(G[S]). Root stack M=2^(j-1)k+3 plus singleton S is unstackable: charge eliminated components 2^(j-1) active potential each; odd root parity (or last return to root) forces an additional loss 3. Thus perfect stacking gives |S|+2^(j-1)k<=N-3. Recovers known 3 alpha+1 lower bound and extends it to connected components and arbitrary distance. Min degree>=4 for N>=5; degree-four root's nonneighbor subgraph is 2-connected with 2(c(S)-1)<=deleted count. Excludes natural cyclic triangle-ladder cones (8/3 edge constant).

Sharper N<4 Delta^log_2(4(1+4m/N)). Conversely sparse Hamming core plus leaves and added Hamilton cycle, then clique blow-up of fixed p=512*4^h, yields edges<1536*4^h N and Delta=O_h(N^(1/(h+1))). Optimal fixed-c degree exponent Theta(1/log c), log_2 c coefficient between 1 and 2. Thus arbitrary small positive polynomial exponent is attainable, but no fixed c admits subpolynomial degree.

Edge constant c_pp in [2,3], open. Independent reviews and exact primary-source/priority still pending. No verified-count increment.
