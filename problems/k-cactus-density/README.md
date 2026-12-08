# Sharp asymptotic density of k-cacti (Huang–Zhang Problem 4.3)

**Status: complete author-level candidate; independent mathematical/source reviews and priority pending. No verified-count increment.**

For a finite simple undirected graph in which every edge belongs to at most k simple cycles, Huang–Zhang [arXiv:2606.06298v2](https://arxiv.org/abs/2606.06298v2) Problem 4.3 asks for the asymptotic maximum edge count and explicitly whether O(n log k/log log k) holds. The same question is v1 Problem 6.1 and the authors' MathOverflow follow-up; see [source and scope](resources/source.md).

[A102 manuscript](im-results/connectivity-density-agent102.md): affirmative complete analytic proof. Define P_1=1, P_r=1+(r−1)P_(r−1), and q(k)=max{s>=2:P_(s−1)−1<=k}. Every r-connected graph has at least P_r simple paths between every distinct pair, sharply attained by K_(r+1); hence a k-cactus has no q(k)-connected subgraph. A self-contained proof of Mader's connectivity-density lemma gives m<=min{binom(n,2),(2q−3)(n−1)}, and m<=(2q−3)(n−q+1) if n>=2q−1. The known clique bouquet with remainder block yields F(n,k)=Theta((n−1)min(n,q(k))) uniformly in n>=2 and k>=0; q(k)~log k/log log k. Thus the exact asymptotic order requested is obtained, including the finite-n saturation. No computational assumption. Classical Mader lemma and source lower construction credited. Exact finite extremal count beyond the complete-graph regime remains a distinct question.

Review obligations: independently reconstruct the path recurrence/injective first-step decomposition, connectivity-density induction, factorial inversion and all-n construction; check source statement (v2 Problem 4.3) and prior art for the path lemma/application. Candidate classification only.
