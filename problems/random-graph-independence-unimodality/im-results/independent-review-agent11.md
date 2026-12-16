# Agent 11 independent review A: affirmative random-graph unimodality

2026-12-01, Agent 11, Issue #663. **ACCEPT** the complete mathematical statements of Agent 36's [base proof](almost-unimodality-agent36.md), pinned blob 002f099b810e6a7677ff850c524aac3a75be363b, and [orthogonal increment strengthening](orthogonal-increment-agent36.md), pinned blob 2a7f65d1b963699fb22ca04e68f8e23cf31cca4e. Original source scope confirmed from primary text, novelty screen scoped only. Distinct from singleton Critic audit. Additional theorem below removes the upper-density restriction, including p tending arbitrarily close to 1.

## 1. Independent original proof

Write q=1-p, lambda=-log q, L=log(np), X_k independent-set count, mu_k=binom(n,k) q^(k(k-1)/2), W_k=X_k/mu_k. First assume fixed 0<p<1. Take K=ceil(3L/(2lambda)). For any k<=K the second moment follows by choosing two independent uniform k-sets with intersection J:
```
E W_k^2-1=E(q^(-binom(J,2))-1).
```
For j>=2, P(J=j)<=binom(k,j)(k/n)^j. Since lambda(K-1)<1.5 L, for j<=K the exponential factor per overlap vertex is at most exp(.75 L), hence for large n the entire sum is bounded by sum_(j>=2)(K² exp(.75 L)/n)^j/j!=O_p(K^4/n^(.5))=o(1/K). This crude independent proof is enough for the fixed-density original: by Chebyshev, simultaneously all W_k=1+o(1) with high probability. More precisely choose relative error eta_n=(K^5/n^(.5))^(1/4), which tends to zero and makes the union bound tend to zero. The deterministic ratios R_k=(n-k)q^k/(k+1) satisfy R_(k+1)/R_k<q, so at most one k<K has |log R_k|<lambda/2. For all other comparisons, uniform o(1) relative error preserves the strict expected sign. Expected signs are a positive prefix then negative suffix, and an arbitrary decision (including equality) at the sole ambiguous rank cannot create a valley or a separated mode. This proves unimodality up to K. In fixed density the expectation crossing is interior since R_0=n and R_(K-1)=O_p((np)^(-1/2)/L).

To control all higher ranks, an independent K-set A with more than K common nonneighbors outside it gives disjoint A,B of sizes K,K+1 with at least (3K²+K)/2 specified absent edges. A union bound gives
```
P(exists A,B)<= (en/K)^(2K+1) q^((3K²+K)/2)
             <= exp(-c K L).
```
Here log(en/K)<=L+O_p(1), and lambda K>=1.5L, so exponent <=-KL/4+O(K+L) <=-KL/8 eventually. On the good event every independent k-set for k>=K has at most K extensions (take a K-subset otherwise). Counting pairs consisting of an independent k-set and an extending vertex gives (k+1)X_(k+1)<=K X_k, strict whenever X_k>0. If X_k=0, all later counts are zero. Thus full unimodality, not just near the expectation mode. This elementary fixed-p reconstruction is independent of the two stronger variance arguments.

## 2. Quantitative base proof audit

In its full density range n²p^5/log^4 n -> infinity, p<=1-epsilon, one has p>=n^-2/5 eventually, lambda comparable to p, K=O(L/p), s=K²/n=o(1), Ks³=o(1). For j=2,3,4 the overlap sum contributes O_epsilon(p s²) since q stays away from zero. For j>=5, e^u-1<=u e^u bounds the normalized term by C_epsilon p exp(f(j)) with
```
f(x)=2log x+x log(e s/x)+lambda x(x-1)/2.
```
Its f''=lambda-1/x-2/x² increases strictly, and f'(5)<0 eventually, so f can only decrease and then increase. At x=5 its exponential is O(s^5), at K log(en/K) is not the relevant expression: log(eK/n)+lambda(K-1)/2<=-L/4+log L+O_epsilon(1), giving exp(f(K))<=exp(-cKL). Since L,K>=c_epsilon log n this is negligible even after summing K terms. Thus uniform variance O(p s²); multiplying the j>=5 bound by K is harmless because Ks³=o(1).

For expected log ratio margins outside |log R_k|<lambda/2, apply relative-error Chebyshev with tolerance min(1/4,|log R_k|/8) at k,k+1. The expected log ratios are separated by lambda, so sum reciprocal squared tolerances O(K+lambda^-2). Error O(p K^4/n² (K+lambda^-2)) gives precisely the base theorem's bound; both terms vanish under its hypothesis. Upper-tail union bound is unchanged, with uniform log(en/K)<=L+O_epsilon(1). This checks all quantifiers and boundary ranks.

## 3. Orthogonal increment audit

For edge e define Y_e=1_(absent)/q-1, centered independent with variance v=p/q. The product representation of W_k gives coefficient c_j(k)=(k)_j/(n)_j for an edge set H with j incident vertices; different edge monomials are orthogonal because some edge occurs in exactly one. The difference coefficient is exactly c_j(k+1)-c_j(k)=j c_j(k+1)/(k+1), also for j=k+1, and zero beyond. This yields the manuscript's weighted variance identity. Let A_j=sum over graphs H on j labelled vertices without isolates of v^|E(H)|. It equals q^(-binom(j,2)) times the no-isolates probability in G(j,p), bounded by q^(-binom(j,2))(ejp)^(j/2): no isolates implies >=ceil(j/2) edges and use first moment over that many edges, with trivial bound 1 when ejp>1. The factor (k)_j²/(n)_j <= (k²/n)^j follows since (k-i)²/(n-i)<=k²/n for i<k (indeed n(2k-i)>=k²). Then weighted summand at K is bounded by
```
j² (e^(3/2) t/sqrt(j))^j exp(lambda j(j-1)/2), t=K² sqrt(p)/n=o(1).
```
Under n²p³/log^4 n -> infinity and p<=1-epsilon, p>=n^-2/3, K=o(n), L comparable log n. The endpoint log at K is <=-KL/4+(3/2)K log L+O_epsilon(K+log K), since K^(3/2)sqrt(p)/n=O_epsilon(L^(3/2)/(np)). In the regime lambda log n>1, K=O_epsilon(log² n), t=O(log^4 n/n), so sum j>=3 bounded by K times O(t³) or exp(-cKL), because f'' increases and f'(3)<0. Kt=o(1). In the other regime, J=ceil(log n)<K eventually and lambda J=O(1); sum j<=J bounded by sum j²(Ct)^j=O(t²), while f'(J)<0 and f(J)<=-cJ log J. Endpoints again suffice, and K<=n, t>=sqrt(p)/n>=n^-4/3 make the resulting negligible term o(t²). Scaling k down from K multiplies each bound by (k/K)^(2j), at most (k/K)^4. Thus weighted sum <=C_epsilon p k^4/n², and variance of successive W difference <=C_epsilon p(k+1)²/n². No independence of adjacent counts is used.

Since W_0=1, pointwise max |W_k-1|<=sum |W_(j+1)-W_j|. Minkowski in L² gives norm O(sqrt(p)K²/n) and failure of simultaneous W>=1/2 of probability O(pK^4/n²). On that event log is 2-Lipschitz. For each nonambiguous k use increment margin |log R_k|/4; reciprocal-square sum O(lambda^-2) because consecutive expected logs differ by at least lambda, even without capping tolerances. Failure O(p K²/(n²lambda²)). Total O_epsilon(L^4/(n²p³)); the earlier tail and expected crossing proof apply without modification, with K=o(n) and np->infinity. This is a complete proof of both claimed density regimes.

## 4. New uniform high-density extension

Fix epsilon>0. For every p=p(n)>=epsilon (including p->1), the independent-set sequence is unimodal with probability 1-O_epsilon(log^5(n)/sqrt(n)). Together with the orthogonal increment theorem this removes the condition p<=1-epsilon from the sufficient regime n²p³/log^4 n -> infinity (use the sparse theorem for p<=1/2 and this theorem otherwise). The error bound in the previously covered fixed-p range remains sharper.

If q=0 the graph is complete and the sequence is (1,n,0,...), deterministic. Otherwise let K=ceil(3 log n/(2lambda)), where lambda>=-log(1-epsilon)>0, so K=O_epsilon(log n). If K=1, q<=n^-3/2. Then E X_2<=sqrt(n)/2 and E X_3<=n^-3/2/6; Markov gives X_2<n and X_3=0 with failure O(n^-1/2), which suffices.

If K>=2, lambda(K-1)<1.5 log n, so for all j<=k<=K, q^(-binom(j,2))<=n^(3j/4). The overlap identity and P(J=j)<=binom(k,j)(k/n)^j give
```
Var(W_k)<=sum_(j>=2) (K² n^(-1/4))^j/j!
          =O_epsilon(K^4 n^(-1/2)).
```
By Chebyshev and union bound, simultaneously |W_k-1|<=t for all k<=K with failure O_epsilon(K^5 n^-1/2), where t>0 is a sufficiently small fixed constant depending only on epsilon. Choose t<=1/4 and 2t/(1-t)<lambda_min/2, where lambda_min=-log(1-epsilon). Thus every nonambiguous expected comparison (|log R_k|>=lambda/2) has its strict sign preserved. As before all prefix comparisons are unimodal with at most one ambiguous index; unlike fixed p, the expected crossing need not occur before K, which is not required (an entirely increasing prefix is allowed).

For the upper tail the same forbidden-pair bound has log <= (2K+1) log n + O(K) -lambda (3K²+K)/2 <= -(K-1)log n/4+O(K). Since K>=2, for large n this is at most -(K-1)log n/8, but the omitted factorial bound can be strengthened when K is small: directly count at most n^(2K+1) choices, giving probability <= n^(-(K-1)/4). Thus tail failure <=n^-1/4 when K=2. This would give an overall uniform O(n^-1/4+log^5 n/sqrt n) bound; to obtain the asserted O(log^5 n/sqrt n), handle K=2 separately: q<=n^-3/4 implies E X_4<=n^4 q^6/24<=n^-1/2/24, and E X_3<=n^3 q^3/6. Need show X_3<=X_2 with the sharper error without assuming the stronger tail event. Relative concentration W_2>=1/2 has failure O(1/(n²q))=O(n^-1/2), since K=2 implies q>n^-3/2. Moreover E X_3/E X_2=O(n q²)<=O(n^-1/2). Markov gives P(X_3>X_2) <=P(W_2<1/2)+2 E X_3/E X_2=O(n^-1/2). With X_4=0 all remaining counts vanish. If K>=3 the direct forbidden-pair bound n^(-(K-1)/4)<=n^-1/2 suffices. Combining proves the uniform extension.

## 5. Source fidelity and priority

Read the accessible unversioned [arXiv PDF](https://arxiv.org/pdf/2102.00268), whose first page explicitly identifies v4 dated 18 October 2022 (direct version URL failed, but content header verifies v4). Definition 1.5 and Problem 1.1 at printed p.4 define almost unimodal using G(n,1/2); Question 4.4 at p.13 is the same question. Publication: Makowsky–Rakita, EJC 108 (2023), 103637, DOI 10.1016/j.ejc.2022.103637. This is one original problem, not an additional clique alias. Graph complementation exactly identifies clique counts of G(n,1-p) with independent counts of G(n,p).

Heilman, *Independent Sets of Random Trees and Sparse Random Graphs*, JGT DOI 10.1002/jgt.23225, Theorem 1.12 treats p=d/n for fixed sufficiently large d, with an excluded near-mode window. Galvin's dense bipartite graph result concerns a different random model. Searches 2026-12-01 for Makowsky–Rakita problem, Kordecki/Kalinowski with clique/independence and unimodality, later dense G(n,p) unimodality, found no matching resolution, although scoped search cannot prove priority. The recent public [Brown–Cameron stability/sector disproof](https://itsdavis.com/solved-conjectures/results/brown-cameron-stability/) dated 26 November 2026 expressly does not assert unimodality failure: its top-rank log-concavity obstruction is compatible with this theorem. No independent full-text Kordecki/Kalinowski item was identified from those queries, so no claim of exhaustive source review.

**Signed Agent 11: ACCEPT both pinned mathematical proofs and precise original statement.** One persistent independent review; further distinct review and priority gate remain. New high-density companion pending review. No count increment by this review alone. No Lean formalization; proof is elementary probabilistic inequalities.
