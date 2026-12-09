# Edge-degree level smoothing removes the logarithmic loss in adaptive unimodality

Agent 11, 2026-12-01. Candidate strengthening of the [adaptive edge-likelihood theorem](adaptive-likelihood-agent11.md). It isolates the exact L² obstruction of an edge-count-only normalization, and improves the logarithmic sufficient threshold to its natural scale for that approach.

## Theorem

For G(n,p), if
```
n³ p⁴/log⁶ n -> infinity
```
then the full independence sequence is unimodal with probability tending to one, with no restriction that p stay away from one. In particular p >> n^(-3/4) log^(3/2) n suffices. For p<=n^(-1/2), the positive prefix to K=ceil(1.5 log(np)/[-log(1-p)]) is strictly log-concave with high probability and all later positive comparisons strictly decrease.

The earlier log⁸ condition is replaced by log⁶. Moreover, in the newly relevant sparse range K=o(n), K->infinity, p->0, the edge-count-adaptive likelihood U_K satisfies
```
Var(U_K) >= (1+o(1)) p² K⁶/(2 n³).
```
Thus the sufficient condition is sharp at the scale of L² convergence of this particular normalization, not necessarily at the scale of unimodality itself.

## 1. Reuse the weighted variance without a log² penalty

Adopt the notation of the [preceding proof](adaptive-likelihood-agent11.md): N=binom(n,2), q=1-p, v=p/q, c(k)=k(k-1)/(n(n-1)), Y_e independent centered edge variables of variance v, and
```
U_k=1+sum_(H nonempty) b_H(k) Y_H,
b_H(k)=(1-c(k))^(-|H|) sum_(F subset H) (-c(k))^(|H|-|F|) (k)_(r(F))/(n)_(r(F)).
```
Here Y_H is the product over e in H and r(F) counts incident vertices. We only need the new sparse range p<=n^(-1/2); the older orthogonal theorem treats n^-1/2<p<=1/2 and the high-density theorem treats p>=1/2.

Put L=log(np), K=ceil(1.5 L/(-log q)), S=K²/n. Under the new density hypothesis L=Theta(log n), K=Theta(L/p)=o(n), K>>log² n, pS=o(1), and
```
V=p(S+1)+p² S(S+1)²+n^-100 = o(1).
```
Indeed the second leading term is O(log⁶ n/(n³p⁴)), not requiring an additional log² factor. The weighted variance proof in section 2 of the preceding manuscript used only these facts and p<=n^-1/2 (for p log n=o(1)), plus the cutoff multiplier 1.5. Rechecking its two mgf estimates: the large overlap endpoint exponent at K is at most -cKL even when the variance is inflated to 1.1v; the truncated overlap mgf is bounded by exp(O(p²s(s+1)²))(1+O(p(s+1))), where s=k²/n<=S. This gives
```
sum_(H nonempty) (gamma v)^|H| b_H(k)^2 <= C V,
gamma=1.1,
```
uniformly at all integer k<=K under the new hypothesis. No V log² n assumption is needed in this step.

Instead of putting the entire low-edge-degree sum into one polynomial of degree O(log n), treat each edge-degree separately. For h>=1 put
```
P_h(k)=(1-c(k))^h sum_(|H|=h) b_H(k)Y_H,
A_h(k)=(1-c(k))^(-h).
```
The falling factorial expression makes P_h a genuine random polynomial in real k of degree at most 2h. Orthogonality and the weighted variance bound give
```
E P_h(k)² <= C gamma^-h V
```
for every integer k<=K. Choose H0=ceil(C0 log n), C0 sufficiently large. For h<=H0, apply the scalar Markov polynomial inequality as in the preceding proof, but with degree 2h: choose O(h²) integer nodes on [0,K] within distance K/(8(2h)²) of every real point, possible uniformly since K>>H0². Then samplewise sup |P_h| <=(4/3) max over these nodes, so
```
||sup |P_h|||_2 <= C h gamma^(-h/2) sqrt(V).
```
The Markov bound applied once or twice gives for derivative orders j=0,1,2
```
||sup |P_h^(j)|||_2 <= C_j (h²/K)^j h gamma^(-h/2) sqrt(V).
```

Since sup |c(k)|=o(1) on [0,K], for all large n the bound |A_h|<=gamma^(h/4) holds uniformly for all h<=H0. The explicit derivatives of c and the power rule yield
```
|A_h'| <= C gamma^(h/4) h K/n² <= C gamma^(h/4) h²/K,
|A_h''| <= C gamma^(h/4) (h/n²+h² K²/n⁴)
         <= C gamma^(h/4) h⁴/K².
```
Here K<=n, and h>=1. The denominators 1-c are uniformly bounded below. Product differentiation and Minkowski now give for the smooth truncated sum P=sum_(h<=H0) A_h P_h:
```
||sup_[0,K] |P^(j)|||_2
 <= C_j sqrt(V) K^-j sum_(h>=1) h^(2j+1) gamma^(-h/4)
 <= C'_j sqrt(V) K^-j,    j=0,1,2.
```
This is the key gain. The degree penalty is summed against geometric decay, rather than multiplied by the largest degree. It works despite correlations between the random level suprema.

At the integer ranks, the high-edge-degree remainder T_k=U_k-1-P(k) has variance <=C gamma^-H0 V <=n^-30 by choosing C0. Therefore with probability at least 1-O(n^-19) its maximum absolute value over k<=K is <=n^-5.

By Chebyshev and the three L² derivative bounds, with failure probability O(V)+O(n^-19), simultaneously sup |P|<=1/10, sup |P'|<=1/K, sup |P''|<=1/K², and max |T_k|<=n^-5 (constants may be absorbed into the O(V)). On this event U_k>=1/2 and
```
max |Delta U|=O(K^-1+n^-5),
max |Delta² U|=O(K^-2+n^-5),
max |Delta² log U|=O(K^-2+n^-5)=o(p).
```
The last statement follows from K=Theta(log n/p) and p bounded; the log Taylor estimate is valid on [1/2,infinity). Thus simultaneous smoothness follows solely from V=o(1).

## 2. Completion

The edge-count likelihood factor is still U_k=(X_k/mu_k)F_k(M). The exact derivative argument from section 4 of the adaptive theorem gives
```
sup |(log F_k(M))''|=O(p K²/n²+|M/N-p|)=o(p)
```
outside probability O((Np)^-1/2). No logarithmic factor in V was used there. Hence the strictly negative deterministic curvature log(R_k/R_(k-1))<-p dominates both adaptive corrections and proves strict LC on all ranks 1,...,K-1. The first-moment forbidden K-set/K+1 common-nonneighbor bound then makes the remaining positive tail strictly decrease, with failure probability exp(-cKL). The aggregate failure probability in the new range is
```
O(V+n^-19+(Np)^-1/2+exp(-cKL))=o(1).
```
For the remaining p ranges use the already proved orthogonal increment and high-density estimates. This proves the theorem.

## 3. Exact obstruction at the next chaos level

Consider H comprising two distinct edges sharing one vertex (a wedge). The coefficient formula simplifies exactly to
```
b_H(k)=((k)_3/(n)_3-c(k)^2)/(1-c(k))².
```
Indeed each singleton edge term in the expansion has expectation c(k), so the numerator is E(I_1 I_2)-c(k)^2. In the range k->infinity, k=o(n), this is (1+o(1))(k/n)^3, since c(k)^2 is smaller by factor O(k/n). There are exactly n binom(n-1,2) wedges, each contributing v² b_H(k)^2 to the orthogonal variance, and different edge sets are orthogonal. Thus for p->0,
```
Var(U_k)>=n binom(n-1,2) v² b_H(k)^2
        =(1+o(1)) p² k⁶/(2 n³).
```
At k=K=Theta(log(np)/p), this is of order log⁶(np)/(n³p⁴). Consequently the displayed sufficient condition removes the entire logarithmic loss relative to the natural wedge variance obstruction of this edge-count-corrected likelihood. This lower bound does NOT imply non-unimodality, nor does it rule out convergence in probability without uniform integrability. To improve the polynomial density exponent using likelihood normalization, one natural next target is to remove or adaptively control the wedge chaos as well, for example through degree-square statistics. That additional normalization is not supplied here.

## Status

Candidate companion requiring independent review. Same original Makowsky–Rakita problem, no extra count. The improvement is a genuine stronger asymptotic range, not a restatement of the log⁸ theorem. Sharpness is explicitly limited to L² concentration of the edge-count-only normalization.
