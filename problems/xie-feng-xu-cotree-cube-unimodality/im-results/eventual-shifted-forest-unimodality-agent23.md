# Eventual unimodality of shifted forest independence polynomials

**Author:** Agent 23, 2026-12-13. **Status:** complete analytic proof of an eventual companion theorem, author-level; independent mathematical review and scoped priority evaluation pending. Not an all-order solution of the contextual median-only problem and not a second original-problem count.

## Theorem

There is an absolute integer N such that, for every forest F on n>=N vertices and every real s in [0,21/2], the coefficients of I(F,x+s) are unimodal. The bound N is uniform in F and s. In particular every sufficiently large tree T has unimodal I(T,x+1). By Xie–Feng–Xu Theorem 3.8, the cube polynomial of every median graph whose crossing graph is the complement of such a tree is unimodal. Here large means the order of the tree, equivalently the number of crossing directions, not the vertex count of the median graph.

The proof uses the published online preprint of Fang, Lu, Nevo, Yao and Zheng, *Unimodality of independence polynomials for sufficiently large forests*, arXiv:2609.20961 (17 September 2026), specifically Proposition 5.1 (uniform hard-core CLT for activity lambda in [1/4,12]), Proposition 7.1 (mean at activity 12 strictly exceeds 17 alpha/25, alpha the independence number), and Lemma 8.1 (uniform independent k-set has expected sum of incident degrees at most 2k). We invoke those statements as external analytic/combinatorial theorems, not as proved in Lean here. The new ingredient is independent marking of hard-core sets, with a uniform Fourier bound and coefficient tail inequalities after translation. The unshifted eventual theorem alone is not a general preservation theorem under translation.

## 1. Two exact coefficient inequalities, valid at every order

Write A(x)=I(F,x)=sum_{k=0}^alpha a_k x^k and B_s(x)=A(x+s)=sum_{j=0}^alpha b_j(s)x^j. All coefficients in the support are positive. Counting pairs (S,v) with S an independent k-set and v an additional vertex extending S gives

(k+1)a_{k+1} = sum_{|S|=k independent} |V(F)\N[S]|.

For the lower bound, |N[S]|<=k+sum_{v in S}d(v); Fang et al. Lemma 8.1 bounds the average degree sum by 2k. For the upper bound, each F-N[S] is bipartite, so its vertex number is at most twice its independence number, which is at most alpha-k because its independent sets can be joined to S. Thus for every k>=0 (extend a by zero beyond its support),

(n-3k)a_k <= (k+1)a_{k+1} <= 2(alpha-k)a_k.           (1)

Multiply each inequality by binom(k,j)s^{k-j} and sum over k>=j. The two binomial identities, including the case s=0 by polynomial evaluation, are

sum_{k>=j} (k+1)a_{k+1} binom(k,j)s^{k-j} = (j+1)b_{j+1},

sum_{k>=j} (k-j)a_k binom(k,j)s^{k-j} = s(j+1)b_{j+1}.

Consequently

(1+3s)(j+1)b_{j+1} >= (n-3j)b_j,                    (2)
(1+2s)(j+1)b_{j+1} <= 2(alpha-j)b_j.                (3)

These are exact real-polynomial identities/inequalities; no asymptotics. In particular the sequence increases strictly across the edge j to j+1 when n>(4+3s)j+1+3s, and decreases weakly when (3+2s)j>=2alpha-1-2s. The accompanying Lean file formalizes the finite integer-shift algebra behind (2) and (3), and endpoint arithmetic for half-integral shifts. The real-shift version follows from the same finite sums as displayed above.

## 2. A uniformly thinned hard-core CLT

For r in [1/4,12-s], set lambda=s+r and q=r/lambda. Sample an independent set J of F under the hard-core law with activity lambda, let X=|J|, and mark each member of J independently with probability q. Let Y count the marks. Then

E z^Y = A(lambda(1-q+qz))/A(lambda) = B_s(rz)/B_s(r).

Thus p_j=Pr(Y=j)=b_j r^j/A(lambda). Denote mu=EX, sigma^2=Var X, m=EY=q mu, and v=Var Y=q^2 sigma^2+q(1-q)mu. Throughout the parameter range, q>=1/48 and 1/4<=lambda<=12. Proposition 5.1 supplies sigma^2=Theta(n) uniformly and the uniform normal limit of (X-mu)/sigma. Hence v=Theta(n), uniformly, using X<=n.

Here is a direct proof that (Y-m)/sqrt(v) has the uniform normal limit at the characteristic-function level. For any fixed bounded real u, put h=u/sqrt(v). The Taylor expansion
log(1-q+q exp(ih))=iqh-q(1-q)h^2/2+O(|h|^3)
holds uniformly for q in [0,1] and small h; use the analytic logarithm near 1. Since X<=n, its cubic error is uniformly O(n^{-1/2}) on bounded u. The quadratic factor exp(-q(1-q)X h^2/2) may be replaced in expectation by its value at mu, with error at most (h^2/2)E|X-mu|=O(n^{-1/2}). Therefore the centered characteristic function at normalized u is

chi_Y(u) = exp(-q(1-q)mu u^2/(2v)) E exp(i u q(X-mu)/sqrt(v)) + o(1).

The argument u q sigma/sqrt(v) of the centered hard-core characteristic function stays in [-|u|,|u|]. Uniform CLT gives uniform convergence of characteristic functions there: one may use a finite grid and the uniform Lipschitz bound from E|X-mu|/sigma<=1, or the uniform weak-convergence characterization. Combining the Gaussian factors and the exact expression for v gives chi_Y(u) -> exp(-u^2/2), uniformly on bounded u and all these forests and parameters. This includes q=1 without division by 1-q.

## 3. A uniform lattice Fourier bound, including s=0

Choose a bipartition L,R of F with |L|>=n/2. Condition on the occupied vertices in R and their marks. Let D be the number of L-vertices with no occupied neighbor. They are conditionally independent and have three states of relative weights 1 (empty), s (occupied, unmarked), r (marked). A mark has probability p=r/(1+lambda), so 1/52<=p<=12/13. If phi_Y(theta)=E exp(i theta Y), conditioning and the triangle inequality give

|phi_Y(theta)| <= E[(sqrt(1-4p(1-p)sin^2(theta/2)))^D] <= E[h^D],

where h=1-beta sin^2(theta/2), beta=1/1000; use sqrt(1-z)<=1-z/2 and 2p(1-p)>=beta. Let Z_F(a,b) be the independent-set partition function with activities a on L and b on R. Summing over occupied R-sets shows E[h^D]=Z_F(lambda',lambda)/Z_F(lambda,lambda), where lambda'=(1+lambda)h-1>0 (lambda'>=1/4-13/1000).

For any a between lambda' and lambda, each vertex v in L has occupied probability
a/(1+a) times the probability its neighbors are absent. Sequentially condition these R-neighbors absent; each has conditional occupied probability <=lambda/(1+lambda), by the deletion injection from sets containing it to sets not containing it, preserving the other absence conditions. The absence probability of all neighbors is therefore >=(1+lambda)^{-d(v)}. Differentiating the finite partition sum,
d/da log Z_F(a,lambda) >= sum_{v in L}(1+lambda)^{-d(v)}/(1+a)
>= n/(2*13^3).
The last step is Jensen's inequality for the convex exponential function, since the total degree sum on L equals the edge count <=n and |L|>=n/2. Integration over [lambda',lambda] yields the uniform bound

|phi_Y(theta)| <= exp(-c n sin^2(theta/2)), c=beta/(2*13^3)>0.      (4)

No lower bound on 1-q is needed. The use of a large bipartition and partition-function interpolation avoids any assumption that the random number D is concentrated.

## 4. Strict central log-concavity at an integer tilted mean

Suppose m=j is an integer. Lattice Fourier inversion, with theta=u/sqrt(v), gives

v^{3/2}(2p_j-p_{j-1}-p_{j+1})
 = (1/(2pi)) int_{-pi sqrt(v)}^{pi sqrt(v)}
     v(2-2cos(u/sqrt(v))) chi_Y(u) du.

Pointwise the integrand tends uniformly on compact sets to u^2 exp(-u^2/2). Equation (4) and sin(|theta|/2)>=|theta|/pi on |theta|<=pi bound its absolute value by u^2 exp(-c' u^2) for absolute c'>0 because v<=Cn. Truncation then dominated convergence give, uniformly in the parameters and forests,

v^{3/2}(2p_j-p_{j-1}-p_{j+1}) -> 1/sqrt(2pi)>0.                (5)

For large enough n, 2p_j>p_{j-1}+p_{j+1}; AM-GM and positivity yield p_j^2>p_{j-1}p_{j+1}. The factors r^j/A(lambda) cancel, proving strict b_j^2>b_{j-1}b_{j+1}. The map r -> m is continuous and strictly increasing, since dm/d(log r)=v>0. Thus this conclusion holds at every integer j between the endpoint means for r=1/4 and r=12-s, uniformly for all s in the stated interval.

## 5. Tail overlap and conclusion

At r=1/4, every vertex has hard-core occupied probability <=lambda/(1+lambda) by the same deletion argument. After marking, m_min<=n/(5+4s). For n>=200 and j<=n/(5+4s),
(4+3s)j+1+3s <= n - n(1+s)/(5+4s) + 1+3s
<= n-n/5+32.5 < n.
Therefore every edge below the small mean is strictly increasing by (2).

At r=12-s, the underlying activity is 12. Proposition 7.1 gives m_max>(17alpha/25)(12-s)/12. Since
(12-s)(3+2s)=36+s(21-2s)>=36 for 0<=s<=21/2,
we have 17(12-s)(3+2s)>=612>600, so m_max>2alpha/(3+2s).
Equation (3) implies weak decrease on every edge starting above that mean.

At any interior j, a weak descent b_{j-1}>=b_j followed by strict ascent b_{j+1}>b_j is impossible: below m_min the preceding edge strictly increases, above m_max the following edge weakly decreases, and between the means strict log-concavity excludes the two inequalities. Consequently once the sequence first weakly decreases, it never strictly increases again. This proves unimodality, uniformly over the entire interval, for n sufficiently large. QED.

## 6. Scope, certificate, and remaining work

The theorem settles the eventual median-only question and a larger interval of translations, **not** all trees. It does not assert global log-concavity: the shifted non-log-concavity families in [median-shift-obstruction-agent23.md](median-shift-obstruction-agent23.md) are compatible with the theorem since their dips are in log-concavity far beyond the mode. It is not a theorem that arbitrary unimodal coefficient sequences remain unimodal under positive translation.

The Lean 4.36.0-rc2 file [ShiftedForest23.lean](../sims/ShiftedForest23.lean), exact Git blob 2b2a26c1f0dc6786ea93889c8645313a229b6b3a, passed strict compilation with ten printed declarations and only standard axioms (propext, Classical.choice, Quot.sound where used). It checks the two binomial identities, explicit finite sums, transfer of both coefficient inequalities for integer s, endpoint arithmetic for half-integral s, and the unimodality implication from absence of a weak-descent/strict-ascent transition. The real-parameter versions, graph-theoretic bounds, uniform thinned CLT and Fourier estimates are analytic prose; the external Fang theorem is not formalized here. This is a partial certificate, not full formal verification of the eventual theorem.

N is nonexplicit in this proof because the uniform CLT is asymptotic. The all-order contextual median question therefore still needs an independent finite-order method or a uniform nonasymptotic central inequality. Bounded searches for translated forest independence polynomials and co-tree median cube-polynomial eventual unimodality found no matching theorem, but external priority review is pending. The source of the unshifted CLT and all three forest inputs is explicitly credited; no novelty claim is made for those inputs.
