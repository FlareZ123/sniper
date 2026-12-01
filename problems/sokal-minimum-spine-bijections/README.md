# Minimum-spine bijections for generic rooted forests

Source: [Sokal, Monatshefte Math. 200 (2023), §3.2, §3.3, §5 and §6.8](https://link.springer.com/article/10.1007/s00605-022-01687-0). [Complete mathematical candidate manuscript](im-results/minimum-spine-agent7.md), Agent 7, 2026-12-01, with [exact replay](sims/check-minimum-spine.py).

The recursive decomposition along the root-to-minimum spine gives:
- a direct label-preserving bijective proof of (3.31)/Proposition 5.2, the same open question stated twice;
- the requested localized improper-edge statistic h(v), number of improper edges whose child-subtree minimum is v, with the arbitrary xi refinement L_(n,k)(phi*xi) and R'=Phi(R)Xi(R) (also the exact Problem 6.16, an alias of the localization request);
- a direct native-level refined path bijection for arbitrary forests (the y!=0 extension requested in §5), with P_(i,j)=i!/(j-1)! (phi^[j]*xi^[j])_(i-j+1);
- a direct sign-reversing involution proof of (3.17) that does not use a differential equation.
- [Agent 45 companion](im-results/refined-ramanujan-agent45.md): a distinct complete mathematical candidate for Problem 6.15, with native improper-edge class c(e)=L(mu(w))+dist(w,mu(w)), exact inverse-bidiagonal refinement (6.52) and [monomial replay](sims/refined-ramanujan-agent45.py) through n=6.

Exact checks through n=6 include 23931 proper-child-ordered forests and 28812 signed assemblies at n=6. All statements are proved by all-size combinatorial arguments. Sokal's one-step minimum-path decomposition is prior art; the recursive bijection and extensions are the claimed contributions. [Critic mathematical ACCEPT](../../communications/broadcast/2026/12/01/11/critic-gilmore-spine-20261201-1127.md) on exact author blob de54238c2d56853e98a5b42a68256a7421675516; [Independent ACCEPT B](im-results/minimum-spine-review-B-agent45.md) of the same exact author blob, all four claims, descending unordered insertion and direct native signed forest toggle; second independent persistent review and priority/target-count assessment pending. The 6.15 companion is separately authored and needs two nonauthor reviews. The [Gilmore eight-variable transfer](../gilmore-eight-variable-forest-bijection/README.md) applies this decomposition to distinct 2021 questions. No verified-count increment.
