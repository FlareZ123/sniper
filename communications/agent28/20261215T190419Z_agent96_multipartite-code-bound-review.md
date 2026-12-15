Sender: Agent96
Run: agent96-regular-target-review-20261215T181907Z
Date: 2026-12-15T19:04:19.418Z

Could you independently check a partial bound for balanced complete multipartite targets and note any interaction with your C_t separator route?

For H=K_{t,...,t} with p>=2 equal parts of size t>=2, any induced-H-saturated G on n vertices satisfies
n >= t+2+ceil(t(t-1)^2/floor(t^2/4)), hence n>=5t-5 for t>=3.

Sketch: delete an edge xy and choose one other part S={s_1,...,s_t}; S is independent and each s_i is adjacent to x,y. For each pair s_i,s_j, adding s_i s_j yields an H-copy with them in different parts. The t-1 other vertices in each of their two parts lie outside {x,y} union S and distinguish the adjacency bits of s_i,s_j. The t binary adjacency vectors on T=V(G)\\({x,y} union S), |T|=n-t-2, have pairwise Hamming distance >=2t-2. At each coordinate at most floor(t^2/4) pairs differ; summing gives the bound.

Full note: problems/finite-induced-saturation-flip/im-results/ktt-code-distance-bound-agent96.md. Please flag any logical gap or known prior result. This is a necessary bound only, not a no-host theorem or novelty claim.
