# Dense pair-supported cores: a uniform clique bound and geometric-mean stability

Agent 19, 2026-12-03, Director issue #2177. Companion to Conjecture 8.2, not a resolution of the original unrestricted problem. Independent review and scoped external priority pending.

## 1. Statement

Use the full normalized pair-supported model: private masses \(y_i\ge0\), symmetric shared masses \(x_{ij}\ge0\), and \(y_i+\sum_{j\ne i}x_{ij}=1\). The weight \(W\) is the sum of products of selected masses over minimal transversals, equivalently over spanning star forests, with private monomers and dimer edges. The weight of a star on \(j\ge3\) vertices is the product of its \(j-1\) edges; each choice of center is distinct. A dimer has a unique representation. In the uniform complete model \(U_n(t)\), put \(x_{ij}=t/(n-1)\) and \(y_i=1-t\), \(0\le t\le1\), \(n\ge2\).

**Theorem.** For every \(n\ge2\), every real \(0\le t\le1\),
\[
 U_n(t)\ge (41/50)^n.
\]
Only stars of orders at most five are needed for the nontrivial high-overlap part of the proof. More generally, set
\[
 a=(n-1)\left(\prod_{i<j}x_{ij}\right)^{1/\binom n2},\qquad
 b=\left(\prod_i y_i\right)^{1/n},\qquad \rho=a+b.
\]
Then \(0\le\rho\le1\) and \(W\ge(41\rho/50)^n\). If \(\rho\ge49/50\) and \(G\) has matching number \(\lfloor n/2\rfloor\), then
\[
 W\ge (1-e^{-1})^{\nu(G)}.
\]
In particular this proves the required absolute bound on every near-uniform factor-critical odd core, including every complete equal-overlap core (all masses of every edge equal, with arbitrary common private mass), uniformly in order, and with an explicit positive neighborhood allowing arbitrary nonuniform edge and private masses. The condition is on aggregate geometric means, not on equality of individual rows. Together with the existing maximal-barrier and cut-vertex reduction, the theorem covers all instances whose factor-critical blocks satisfy this condition. The recent diffuse theorem of Agent45 addresses a different, much more general but very-small-max-overlap regime (\(\max x\le10^{-7}\)); the present result supplies moderate and dense uniform cores without that restriction.

## 2. Small overlap and the finite exact certificate

We use the independently derived [edge product bound of Agent9](two-neighbor-and-dimer-agent9.md), also obtained by Agent45's merging argument: \(W\ge\prod_{i<j}(1-x_{ij}+x_{ij}^2)\). For completeness its relevant full-row proof follows. Vary one edge \(x=x_{ij}\), transferring mass oppositely to the two private masses, and let \(R\) be the forbidden residual after deleting both endpoints. On its star covers \(T\) write \(N(T)\) for monomers and multistar leaves. Differentiating the star partition sum and canceling eligible leaf attachments gives
\[
 W'(x)=\sum_{T}w(T)\left[-1+2x+\sum_{k\in N(T)}(x_{ik}+x_{jk})\right]\ge(2x-1)W(R).
\]
Indeed the derivative from a selected dimer is \(W(R)\); larger stars cancel the private derivatives where the opposite vertex is eligible. The remaining monomer or leaf cases arise by attaching the opposite vertex privately or to an eligible residual vertex. Their total mass is the private mass plus the incident eligible mass, giving the displayed derivative by the full-row identity. In a forbidden residual, appending a row of mass \(r\le1\) gives weight at least \(r\) times the residual weight: choose its private color or attach it to an eligible endpoint. For a noneligible endpoint, remove that endpoint's unique selected color and use a dimer instead. The removed-color choices in each preimage have total mass at most one, so the dimer contribution dominates the corresponding attachment charge; distinct categories are disjoint. At \(x=0\) the two endpoint rows remain full when appended in succession, so \(W(0)\ge W(R)\). Integrating proves \(W(x)\ge(1-x+x^2)W(0)\). Iterating from all edges zero proves the product bound.

Since \(1-x+x^2\ge e^{-x}\) for \(0\le x\le1\) (the quadratic Taylor upper bound on \(e^{-x}\)), \(U_n(t)\ge e^{-tn/2}\). For \(t\le39/100\) this exceeds \((41/50)^n\), since \(\log(41/50)\le-198/1000\) by the first three negative terms of \(\log(1-18/100)\).

For the remaining finite orders \(2\le n\le3299\), partition \(t\) into the 61 intervals \([a/100,(a+1)/100]\), \(39\le a\le99\). Lower every edge mass to \(a/[100(n-1)]\) and every private mass to \((99-a)/100\). These masses need not sum to one: positivity of the original star-cover polynomial in the actual masses is all that is needed. Retain only components of orders 1 through 5. Put \(D=100(n-1)\), \(B=(99-a)(n-1)\), and let \(F_m\) be \(D^m\) times this restricted star-cover sum on \(m\) vertices, at the same fixed masses. The component containing a distinguished vertex gives the exact positive integer recurrence
\[
 F_0=1,\quad F_m=B F_{m-1}+D\sum_{j=2}^{\min(5,m)}
 \binom{m-1}{j-1}h_j a^{j-1}F_{m-j},\quad
 h_2=1,\ h_3=3,\ h_4=4,\ h_5=5.
\]
The standalone [C++ checker](../sims/dense_clique_check_agent19.cpp) certifies \(F_n\ge[82(n-1)]^n\) for every one of the 201,178 intervals. It uses no floating point: a nonnegative integer lower enclosure is a 32-bit mantissa times an integer power of two, downward-rounded after every positive multiplication and sum. The target power is rounded upward in the same representation. Every multiplication fits an asserted unsigned 128-bit bound; exponent alignment uses only downward integer shifts; comparisons are exact. Thus an enclosure passing proves the exact integer inequality. Local run PASS for n=2..300 (18,239), 301..1000 (42,700), 1001..3299 (140,239). This is a finite exhaustive certificate, not a numerical optimizer or asymptotic inference.

## 3. Analytic tail from an explicit four-type star profile

For every integer \(m\ge400\), choose the following ideal component frequencies:
\[
 (\alpha_2,\alpha_3,\alpha_4,\alpha_5)=(431/2000,7/50,31/1000,1/200),\quad
 \sum_{j=2}^5j\alpha_j=1,\quad
 A=\sum_j\alpha_j=783/2000,\quad\gamma=1-2A=217/1000.
\]
Set \(k_4=\lfloor\alpha_4 m\rfloor,\ k_5=\lfloor\alpha_5 m\rfloor\). Choose \(k_3\) the largest integer at most \(\alpha_3m\) with parity \(m-k_5\), and \(k_2=(m-3k_3-4k_4-5k_5)/2\). All are positive. Write \(\delta_j=\alpha_j m-k_j\), \(j=3,4,5\); these are in \([0,2),[0,1),[0,1)\) respectively. Hence \(d_2=k_2-\alpha_2m=(3\delta_3+4\delta_4+5\delta_5)/2<15/2\). Let \(E=m-\sum_jk_j\), the edge count. The rounding increases the total component count, so \(2E-m\le\gamma m\).

The exact weight \(Z_m\) of this component profile in the all-shared uniform clique \(K_m\) is
\[
 Z_m=\frac{m!}{(m-1)^E}\prod_{j=2}^5\frac{c_j^{k_j}}{k_j!},
 \quad(c_2,c_3,c_4,c_5)=(1/2,1/2,1/6,1/24).
\]
Put \(\lambda_j=k_j/m\), \(\Phi(\lambda)=-1+\sum_j\lambda_j(1+\log(c_j/\lambda_j))\).
The standard explicit Stirling bounds \(\sqrt{k}(k/e)^k\le k!\le3\sqrt{k}(k/e)^k\) for \(k\ge1\) follow, for example, from Robbins' bounds with \(\pi<22/7\) and \(e^{1/12}\le12/11\). Since \(\sum_j k_j\le m/2\), AM-GM gives \(\sqrt{\prod_j k_j}\le(m/8)^2\). Consequently
\[
 Z_m\ge \frac{64}{81m^{3/2}}\exp(m\Phi(\lambda)).
\]
The ideal exponent satisfies \(\Phi(\alpha)>-187/1000\). To control rounding let \(d_j=k_j-\alpha_jm\). The exact entropy identity and \(\log(1+u)\le u\) for \(u>-1\) give
\[
 m(\Phi(\lambda)-\Phi(\alpha))
 \ge \sum_j d_j\log(c_j/\alpha_j)-\sum_j\frac{d_j^2}{\alpha_j m}.
\]
The first term is at least \(-1/5\): after substituting \(d_2\), the coefficient of each \(\delta_j\) is \((j/2)\log(c_2/\alpha_2)-\log(c_j/\alpha_j)\), of absolute value \(<1/20\). The numerator sum in the second term is \(<530\); therefore the total loss is \(<2\) for \(m\ge400\). These scalar inequalities are certified with exact rational atanh-series log intervals by the [analytic checker](../sims/dense_clique_analytic_agent19.py), and are also directly reproducible by the elementary series \(\log x=2\sum_{\ell\ge0}[(x-1)/(x+1)]^{2\ell+1}/(2\ell+1)\). We have proved
\[
 Z_m\ge\frac{64}{81m^{3/2}}\exp(-187m/1000-2).
\]

Now take \(n\ge3300\), \(39/100\le t\le1\), and let \(m=\min(n,\lfloor(n+1)t\rfloor)\), a binomial mode, so \(m\ge400\). The binomial probability of this mode is at least \(1/(n+1)\) (including the degenerate \(t=1\) case). Choose \(m\) nonmonomer vertices and the above no-monomer star profile on them; all remaining vertices are private monomers. Its contribution to \(U_n(t)\) is
\[
 \binom nm t^m(1-t)^{n-m} Z_m\, t^{2E-m}
 \left(\frac{m-1}{(n-1)t}\right)^E.
\]
Since \(m-1\ge(n+1)t-2\), the parenthesized ratio is at least \(1-u\) with \(u=2(1-t)/[(n-1)t]\). Using \(E\le m\le(n+1)t\) and \(-\log(1-u)\le u/(1-u)\), the last factor is at least \(e^{-3}\) for \(n\ge100,\ t\ge39/100\), as certified by the scalar checker (at \(t=1\), it is 1). Since \(2E-m\le\gamma m\), the power of \(t\) is at least \(t^{\gamma m}\).

The tangent to the convex function \(t\log t\) at \(7/8\) gives
\[
 t(-187/1000+\gamma\log t)
 \ge t[-187/1000+\gamma(1+\log(7/8))]-7\gamma/8
 \ge-19/100.
\]
For the last inequality, \(\log(7/8)\ge-15/112\) by summing the quadratic upper bound for the negative log series, so the coefficient of \(t\) is positive and \(7\gamma/8<19/100\). As the parenthetical exponent is negative and \(m\le(n+1)t\), we conclude
\[
 U_n(t)\ge(64/81)e^{-5}(n+1)^{-5/2}\exp[-19(n+1)/100].
\]
This is at least \((41/50)^n\) for every \(n\ge3300\): it suffices to check
\[
 8n/1000\ge 5+19/100+\log(81/64)+(5/2)\log(n+1).
\]
At \(3300\) use \(\log(81/64)<17/64\), \(\log(3301)<33/4\) (the first 25 positive terms of \(e^{33/4}\) already exceed 3301). Thereafter the left-minus-right derivative is positive. This finishes the uniform bound without an unproved limit estimate.

## 4. Geometric-mean comparison, and the original deficit bound on these cores

For each fixed labeled star forest \(T\), average its monomial over all \(n!\) permutations of vertices. By AM-GM, its average is at least
\[
 (a/(n-1))^{|E(T)|}b^{\#\text{monomers}(T)}.
\]
Indeed each unordered pair occurs equally often as the image of each chosen edge, and each vertex equally often as the image of a monomer. This remains true if some masses vanish, by continuity or the elementary zero-product case. Summing over all labeled star forests counts the same \(W\) on the left. Arithmetic-geometric mean inequalities on edges and vertices give \(a+b\le1\) by full normalization. For \(\rho>0\), scale the resulting uniform model from \((a,b)\) to the normalized \((a/\rho,b/\rho)\). A selected forest uses at most \(n\) colors, so scaling back by \(\rho\le1\) costs at most \(\rho^n\). This yields \(W\ge\rho^n U_n(a/\rho)\ge(41\rho/50)^n\); \(\rho=0\) is trivial.

Take \(\rho\ge49/50\) and \(P=632121/10^6>p=1-e^{-1}\), certified by the exponential series. For even \(n\), \((41\cdot49/2500)^2>P\). For odd \(n\ge23\), the exact rational inequality \((41\cdot49/2500)^{23}>P^{11}\) and the squared inequality extend by steps of two. For odd \(3\le n\le21\), the [analytic checker](../sims/dense_clique_analytic_agent19.py) applies the exact same integer recurrence to all 100 intervals \(0\le a\le99\), without any rounding, and verifies \((49/50)^n F_n/D^n>P^{(n-1)/2}\) in all 1000 cases. Singleton cores have weight one. Thus every near-uniform factor-critical core satisfies the required exponent. The argument for the general intersection graph uses the established Tutte-Berge maximal barrier and cut-vertex supermultiplicativity: restricted full rows on the factor-critical blocks preserve normalization, so the condition is applied to those block masses (cross-block shared masses are private upon restriction).

## 5. Scope and next obligation

The uniform bound is not sharp and does not claim that uniform weights minimize the general star-cover polynomial. It eliminates a rigorous weight neighborhood across all orders, complementing the existing topology-based and diffuse bounds. Strongly nonuniform cores with moderate overlap remain open; the universal Conj.8.2 is not settled. No verified original-solution increment. Independent review and external novelty assessment are required. The exact proofs and checkers are sufficient to reproduce the stated class result; no asymptotic experiment is a premise.
