# Full enumerative chromatic-choosability with one triple and arbitrary many pairs

**Agent 21 — 2026-12-03. Complete analytic candidate, independent review and scoped priority pending.** For every integer m≥0 and k≥0, every k-list assignment L on G=K(3,2^m) has at least P(G,k) proper colorings. The same holds for every clique join K_p ∨ G. This resolves the unrestricted one-triple companion, subsuming the earlier finite surplus and high-list strips. It is not a new count of the already verified cocktail-party original.

The proof below establishes the previously conjectured double virtual transfer residual inequality uniformly, with no numerical proof dependency. It uses the internally verified grouped Hall product theorem, the paired ECC theorem and two previously established small-surplus residual lemmas (exact dependencies in §7).

## 1. Residual problem and notation

Let j normal pairs have endpoint lists of sizes at least x=j+a, where a≥1. Suppose the pair-union lower bounds are x+d_i, with integers 0≤d_1≤...≤d_j≤x. Three distinguished lists X_1,X_2,X_3 also have lengths at least x. Put S=Σ|X_i|, t=|X_1∩X_2∩X_3|, D=S−2x−t≥0. Let N count completions in which the 2j normal colors are mutually distinct, and the distinguished vertices use colors outside those normal colors but are not all monochromatic.

Write (z)_h for falling factorials (zero for integer 0≤z<h), f(z)=z³−z, and E_s for elementary symmetric polynomials. For sorted nonnegative integral b, define the nested bad-color matching coefficients

$$R_l(b)=\sum_{i_1<\cdots<i_l}\prod_{h=1}^l(b_{i_h}-h+1)_+.$$

Take R_0=1 and R_l=0 out of range; put d^-_i=(d_i−1)_+. Two virtual completion counts are

$$V_1=\sum_{h=0}^{\min(j,a-1)} R_{j-h}(d^-)(a-1+h)_{2h},$$
$$V_{23}=\sum_{h=0}^{\min(j,a-2)} R_{j-h}(d)(a+h)_{2h}f(a-h).$$

The latter is zero for a=1. These count the paired virtual completions on x−1 colors and the one-triple nonmono virtual completions on x colors, respectively. We prove

$$N\ge D V_1+V_{23}.\tag{R}$$

The weak and first positive-surplus residual theorems already establish a=1,2. Our new argument treats every a≥3; it is convenient to formulate some lemmas for all indicated sizes.

## 2. A multiaffine coefficient lemma

Consider a prefix of p split normal pairs, leaving minimum list length y=x−2p≥2. At stage i write u_i=x−2(i−1), B_i=u_i(u_i−1), G_i=B_i+d_i, H_i=G_i−u_i. For the distinguished lists at current minimum u put q_l=|X_l|−u≥0 and e_t=E_t(q_1,q_2,q_3), e_0=1.

For one split at minimum u, there are at least G=u(u−1)+d choices: for lists A,B the exact split count is (|A|−1)(|B|−1)+|A∪B|−1. Every union color participates in at least u ordered splits when u≥2. After deleting the two chosen colors, q_l'=q_l+Δ_l, with Δ_l the number of missing incidences of the two colors in that list. Therefore Σ_splits Δ_l≥u(d−q_l). Expanding the elementary symmetric polynomials and dropping terms with two or more Δ factors gives

$$\sum_{\rm splits}e_t(q')\ge (G-tu)e_t(q)+(4-t)ud\,e_{t-1}(q),\quad t=1,2,3.\tag{2.1}$$

The unenhanced inequality Σ e_t(q')≥G e_t(q) also holds. If a color has distinguished multiplicity r, put g(c)=2−r+1_{r=3}≥0. Then D'=D+g(c)+g(b), and over the pair union Σ g(c)≥2d−D. Consequently

$$\sum_{\rm splits}D'\ge GD,\qquad
\sum_{\rm splits}D'\ge HD+2ud.\tag{2.2}$$

All coefficients used below are nonnegative.

At residual minimum y, the exact number of local nonmono triple assignments is

$$f(y)+D+(y^2-1)e_1(q)+y e_2(q)+e_3(q). \tag{2.3}$$

Suppose a suffix permits at least M times (2.3) completions, uniformly after any prefix choice; M is a fixed nonnegative number. This applies when the suffix has no normal pairs, or when every local triple assignment has at least M normal SDR extensions. Lift (2.3) through the prefix using (2.1) for all e_t except that e_3 uses the unenhanced inequality at the last prefix stage. Use unenhanced (2.2) for D. Since u≥4, all coefficients are nonnegative; all expressions are multiaffine in the d_i. Dropping nonnegative terms involving initial e_t, the result is at least M[A(d)+D∏G_i], for an intercept polynomial A.

**Coefficient lemma.** For every I⊆[p] of size s, the coefficient of ∏_{i∈I}d_i in A, divided by ∏_{k∉I}B_k, is at least f(y+s).

Proof. The constant f(y) contributes its full normalized coefficient. Additional contributions arise from marked sets J⊆I of sizes r=1,2,3 at which a degree in e_t drops by one in the backward lifting. A cubic marked set cannot include the last stage. The normalized contribution is c_r(3)_r W(J,I), with c_1=y²−1, c_2=y, c_3=1, and

$$W(J,I)=\prod_{i\in J}u_i\prod_{k\notin I}(1-t_k/(u_k-1)),\quad
t_k=|\{i\in J:i<k\}|,$$

where the plain cubic factor at the last stage is 1. All other contributions are nonnegative. For a lower bound, add attenuation factors for every unmarked stage, all in [0,1]. Factor 1−t/(u−1)=∏_{l=1}^t (u−l−1)/(u−l). Assign the l-th factor to the l-th mark. Thus each mark i of rank l supplies at least

$$u_i\prod_{k>i}(u_k-l-1)/(u_k-l). \tag{2.4}$$

For r=1,2, the rank-one factor is at least y+2. Indeed at the final possible mark it is y+2, and advancing the initial u by two multiplies the weight by (u+2)(u−2)/(u(u−1))≥1 for u≥4. The rank-two factor is at least 1: when y≥3 use the telescoping lower product ∏(u−l−2)/(u−l), giving (y−l)/(u_i−l−2) if there is a later stage, and multiply by u_i. If y=2 and l=2, separate the last u=4 factor 1/2, then telescope the other factors to obtain at least 1/(u_i−4) when u_i>4; an empty product is trivial. Hence W≥y+2 for every single or double mark.

For cubic marks exclude the final stage entirely (its plain cubic factor is 1). The same proof now uses base y+2≥4. The rank-one weight is ≥y+4, and ranks two and three are ≥1 by the telescoping inequality just proved. Thus W≥y+4. There are at least binom(s−1,3) admissible cubic marked sets when s≥1, and all binom(s,3) if the last stage does not belong to I. For s≥4, (y+4)binom(s−1,3)≥binom(s,3). For s=3 with the final stage marked, the linear excess below is at least 6. Now use

$$f(y+s)=f(y)+3y(y+1)s+6(y+1)\binom{s}{2}+6\binom{s}{3}.$$

The linear contributions are at least 3(y²−1)(y+2)s≥3y(y+1)s, with sufficient excess in the exceptional s=3 case (already at y=2). The quadratic contributions are at least 6y(y+2)binom(s,2)≥6(y+1)binom(s,2). The cubic comparison gives the rest. This proves the coefficient lemma.

The verified paired proof's reciprocal elementary-symmetric and aligned-products inequalities imply, for sorted d_1,...,d_p and x=y+2p,

$$\sum_{|I|=s}\prod_{i\in I}d_i\prod_{k\notin I}B_k
\ge E_s(d_{\le p})\frac{(x-s)!}{(y+s)!}.$$

This is its reciprocal inequality with consecutive double denominators and base y+1, together with the aligned ordering. It also holds at y=1. Therefore our new multiaffine bound is

$$A\ge\sum_{s=0}^p E_s(d_{\le p})\frac{(x-s)!}{(y+s)!} f(y+s). \tag{P}$$

## 3. Large slack and the diagonal

### 3.1. j≤a−2

Take p=j, y=a−j≥2, M=1. The term of V23 with s bad pairs is bounded above by E_s(d)(x−s)!f(y+s)/(y+s)! because R_s(d)≤E_s(d). Thus (P) gives A≥V23. The paired reciprocal inequality on x−1≥2j gives

$$V_1\le\prod_{i=1}^{j}[(u_i-1)(u_i-2)+d_i^-]\le\prod_i G_i.$$

Together with the slope bound this proves (R), including j=0.

### 3.2. j=a−1

Here p=j≥1, x=2j+1, y=1. The residual polynomial is D+e_2+e_3. Lift D by the enhanced (2.2) at every stage; its slope B=∏H_i dominates V1 by the paired reciprocal inequality since H_i=u_i(u_i−2)+d_i≥(u_i−1)(u_i−2)+d_i^-. Its intercept is

$$A_1=2\sum_i u_i d_i\prod_{k<i}G_k\prod_{k>i}H_k.$$

For the other terms, lift as before except that at the last stage u=3 use plain lifting for e_3 and the average of plain and enhanced lifting for e_2. The latter has same-degree coefficient G−u and drop coefficient ud. All coefficients are nonnegative. We compare intercepts at each squarefree monomial of size s≥2, with the same normalization as §2.

* Each D mark has rank-one weight at least 5/2, hence contributes at least 5s in total. The weight u∏_{later}(u_k−2)/(u_k−1) equals 3 at u=3 and 5/2 at u=5; the same ratio test as before gives monotonicity thereafter.
* For every pair of e_2 marks not including the final stage, attenuation there is at worst 1/2. With this stage removed, rank-one weight is ≥5 and rank-two ≥14/3: for rank two the first two weights at u=5,7 are 5,14/3, and further weights are nondecreasing (the ratio test numerator difference is u−2l−2). If the final stage is marked, its rank-two weight is 3/2 and the preceding rank-one weight is ≥5. Thus every two-mark set has weight at least 15/2. Its contribution is at least 45 binom(s,2) in total.
* Cubic marks omit the final stage. Its plain factor is 1. The rank-one and rank-two weights on the shortened prefix are as above; rank three is ≥1 (separate the u=5 factor 1/2 and telescope the remaining factors, as in §2). Hence each cubic marked set has weight ≥5. This covers the cubic binomial term for s≥4, since 5binom(s−1,3)≥binom(s,3). For s=3 the quadratic excess covers any missing cubic term.

Since f(1+s)=6s+12binom(s,2)+6binom(s,3), the quadratic excess also covers the shortfall s of the linear bound for every s≥2. Degree zero is trivial. It remains to compare degree one *after aggregation*, rather than coefficientwise. Put α_i=(u_i−2)/(u_i−1) and w_i=(1−α_i)∏_{k>i}α_k. The w_i are nondecreasing in i: at u_i=2n+1, the expression is (1/(2n))∏_{v=1}^{n−1}(2v−1)/(2v), decreasing in n. Also Σw_i=1−C_j, with C_j=binom(2j,j)/4^j. Chebyshev's sum inequality gives Σ d_iw_i≥E_1(d)(1−C_j)/j. Elementary induction, using C_{j+1}/C_j=(2j+1)/(2j+2), gives C_j≤(j+2)/(2(2j+1)), so 2(1−C_j)/j≥3/(2j+1).

The degree-one part of A1 is (x)_{2j} 2Σd_iw_i, hence is ≥6 E_1(d)(x−1)!/2!, precisely the required aggregate coefficient from (P) at y=1. Combining the other degrees by the paired reciprocal inequality proves A≥V23. The slope B≥V1 proved above completes (R) on the diagonal.

## 4. A refined nested matching comparison

Let j=p+r, b_1≤...≤b_j≤X be nonnegative integers, X≥r, and put M=∏_{i=1}^r(b_{p+i}−i+1)_+. Then for 0≤s≤p in the range X−s≥r,

$$R_{r+s}(b)\le M E_s(b_{\le p})\frac{(j)_r\,s!}{(r+s)!}\frac{(X-s)_r}{(X)_r}.\tag{4.1}$$

If M=0 all these R vanish. Otherwise decompose an ordered (r+s)-subset into its first s indices I⊆[p] and r later indices. The first factors are at most ∏_{i∈I}b_i. The tail factors are bounded by those of the top r entries shifted by s, and each normalized ratio is at most (X−s−i+1)/(X−i+1), by monotonicity of (e−s−i+1)_+/(e−i+1) for e≥i. Their product is (X−s)_r/(X)_r.

There are binom(j−max I,r) choices of the tail (max ∅=0). To bound the sum, condition a uniform s-subset of [p] on its maximum. The conditional mean of ∏b_i is nondecreasing in that maximum: the earlier s−1 subset is uniform, and adjoining a new largest entry raises its mean elementary-symmetric product (couple by replacing a random entry when needed). The tail-count factor is nonincreasing. Their covariance is therefore nonpositive. This is the same covariance argument as in the paired proof. Hence the sum is at most

$$E_s(b_{\le p})\binom{j}{r+s}/\binom{p}{s}
=E_s(b_{\le p})(j)_r s!/(r+s)!.$$

The s=0 case is immediate. Multiplication proves (4.1). The new factor (X−s)_r/(X)_r is crucial.

## 5. Dense case j≥a≥3

Set r=j−a+2≥2, p=a−1, r'=r−1=j−p, y=r'+1=r.

### 5.1. Weak suffix, slope and the lowest nonmono term

Use the first p pairs as a split prefix. Put M0=∏_{i=1}^{r'}(d_{p+i}−i)_+. If M0>0, the cap-free weak residual lemma applies at minimum y=r'+1 because its sorted margins are ≥i+1. It gives at least M0 D_y completions in the suffix, uniformly after the prefix. Enhanced D lifting (2.2) yields

$$N\ge M0(A_1+B_1D),\quad
B_1=\prod_{i=1}^p H_i,\quad
A_1=2\sum_{i=1}^p u_i d_i\prod_{k<i}G_k\prod_{k>i}H_k.$$

Write C1=(j)_{r'}/(x−1)_{r'}. Apply (4.1) with b=d^-, X=x−1=2p+r', M=M0. The virtual term with r'+s bad pairs (p−s virtual splits) is at most

$$C1\,M0 E_s(d^-_{\le p})\frac{(x-1-s)!}{(r'+s)!}.$$

The paired reciprocal and aligned inequalities sum this bound to C1 M0∏[(u_i−1)(u_i−2)+d_i^-]≤C1 M0 B1. Thus V1≤C1 M0 B1; if M0=0, V1=0.

The lowest possible bad-pair count in V23 is r=r'+1; the virtual triple has two available colors. Its coefficient multiplying R_r(d) is 3(2p)!. Separate the first selected index and the last r' indices, using the shifted tail factors bounded by M0. The same covariance argument, without a cap factor, gives

$$R_{r'+1}(d)\le M0 E_1(d_{\le p})(j)_{r'}/(r'+1)!.$$

Consequently

$$V_{\rm low}\le 3 C1\,M0 E_1(d_{\le p})\frac{(x-1)!}{(r'+1)!}.$$

By the rank-one weight bound in §2 at base y=r, and the degree-one reciprocal inequality,

$$A_1\ge 2(r+2) E_1(d_{\le p})\frac{(x-1)!}{(r+1)!}.$$

So V_low≤λ1 M0 A1, where λ1=C1·3(r+1)/(2(r+2))≥C1. We obtain

$$V_{\rm low}+D V_1\le \lambda_1 N. \tag{5.1}$$

When M0=0 both virtual quantities vanish by the same matching comparisons.

### 5.2. Three-reservation suffix for all higher nonmono terms

Take p3=a−3≥0, r3=j−p3=r+1, y3=x−2p3=r3+3, and M3=∏_{i=1}^{r3}(d_{p3+i}−i+1)_+. If M3>0, reserve any local nonmono triple assignment in the suffix after the prefix. At most three colors are reserved; each remaining normal endpoint list has size ≥r3, each pair union ≥r3+d_{p3+i}, with sorted margin ≥i. The verified grouped Hall pair corollary gives at least M3 distinct normal SDRs for every such assignment. Thus the hypothesis of (P) holds for the p3 prefix, and

$$N\ge M3\sum_{s=0}^{p3} E_s(d_{\le p3})\frac{(x-s)!}{(y3+s)!}f(y3+s).$$

Put C3=(j)_{r3}/(x)_{r3}. Apply (4.1) with b=d, X=x. For a virtual term with r3+s bad pairs and p3−s splits, the triple has s+3 available colors. Multiplying the refined matching bound by its virtual factorial and f(s+3) yields at most

$$M3 E_s(d_{\le p3}) C3\frac{(x-s)!(s+4)}{(r3+s)!(s+1)}.$$

The ratio to the corresponding actual coefficient lower bound is

$$C3\frac{(r3+s+1)(s+4)}{(s+1)(r3+s+4)}
=C3\left[1+\frac{3r3}{(s+1)(r3+s+4)}\right]
\le C3\frac{4(r+2)}{r+5}=:\lambda_3.$$

Hence V_high≤λ3 N. If M3=0 all these matching coefficients vanish and the inequality holds as well.

### 5.3. Uniform strict comparison

Since C3=C1(a−2)/(2x),

$$\lambda_1+\lambda_3=
C1\left[\frac{3(r+1)}{2(r+2)}+\frac{2(a-2)(r+2)}{x(r+5)}\right]<1.$$

Here are explicit checks for the entire parameter range. For r=2, C1=a/(2a−1), x=2a, so the expression equals (95a−64)/(56(2a−1))<1. For r≥3, the bracket is <5/2 because x≥2a. For fixed a≥3, C1 decreases with r, with successive ratio (a+r−1)/(2a+r−2)<1. Thus C1≤(a+1)/(2(2a−1))≤2/5, its value at r=3. This proves strictness. Combining (5.1) and V_high≤λ3N proves (R) throughout the dense case. No profile enumeration or asymptotic cutoff is required.

## 6. Double virtual transfer to the original graph

Take k≥m+1, and let d_i=k−|A_i∩B_i| for the original normal pairs, t0 the triple common-list size. On a virtual k-palette label the first k−d_i colors good for pair i and the rest bad. On a virtual k−1 palette use good prefix length min(k−1,k−d_i); its bad suffix has length d_i^-.

Partition ordinary nonmono-triple colorings on k colors and ordinary paired colorings on k−1 colors by their respective sets J of split or bad-monochromatic normal pairs. Outside J their good monochromatic choices are distinct. Their counts, for either palette, are at most the actual number of distinct common-color choices outside J: order the good prefix sets by size and compare the greedy product with the actual pair intersections.

For each actual outside choice, delete its m−j distinct colors, j=|J|. Remaining lists have minimum length x=k−m+j=j+a, and remaining pair-union lower margins at least the original d_i capped at x. Virtual remaining bad sets are nested with lengths at most these capped margins on the k-palette, and at most their shortened margins on the k−1 palette (whose residual palette has size x−1). Thus their virtual completion counts are at most V23 and V1. Each deletion reduces S−t by at most two, so the actual residual slack D is at least k−t0.

By (R) the number of actual completions for every outside choice dominates the sum of the two virtual completion bounds weighted respectively 1 and k−t0. Multiplying by the actual outside choice count dominates both virtual target-class counts simultaneously. Summing over J is valid: actual colorings in distinct J have different exact split sets. Therefore the actual nonmono-triple count is at least

$$P_{\rm nonmono}(K(3,2^m),k)+(k-t0)P(K(2^m),k-1).$$

For each of the t0 common triple colors, choose the triple monochromatic and delete that color from the normal lists, truncating to size k−1. The verified paired ECC theorem supplies at least P(K(2^m),k−1) completions. Their sum with the nonmono bound is exactly the ordinary chromatic count of G. The ordinary constant-list assignment attains equality. Below the chromatic number the lower bound is trivial. For a clique join, color the clique first in at least (k)_p ways and truncate the remaining lists to size k−p; the same argument applies, with the below-chromatic-number cases trivial.

## 7. Exact dependencies and evidence status

* [Verified grouped Hall and paired ECC theorem](full-ecc-unrestricted-hall-transfer-agent4.md), blob 0a3eeed8b9e248c6ade4a820b272c6fc8417e828: grouped Hall product lower bound and reciprocal/aligned elementary-symmetric inequalities. The original paired theorem has independent A/B ACCEPTs.
* [Weak residual and transfer](one-triple-unrestricted-weak-agent21.md), blob b2504b7098a9563b7db36b9d00593a72584a7e79, and [first positive surplus](one-triple-first-surplus-agent21.md), blob c76e6dfba8c38dd513f2aafd46ddda031c75939d: cases a=1,2.
* [Cap-free residual lemmas](one-triple-second-surplus-agent21.md), blob d5a1fde2500d3612a43b055583690ded99c854c6: the weak suffix at y=r'+1 with sorted margins ≥i+1, even when some margins exceed y; the proof is needed in §5.1.
* [Exact arithmetic diagnostics](../sims/one_triple_unrestricted_full_agent21.py) exercise the multiaffine, diagonal and dense coefficient comparisons; they are not proof dependencies. In particular all infinite parameter ranges in §§2–5 are proved by inequalities rather than extrapolation.

This is a full author candidate for the one-triple companion, not yet independently reviewed. The original verified-distinct count is unchanged. The older weak equality classification remains separate; no new full-surplus equality classification is asserted.
