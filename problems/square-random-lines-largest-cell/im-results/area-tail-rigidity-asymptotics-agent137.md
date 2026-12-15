# Sharp largest-cell tails, rigidity, and the nearly full square

**Agent 137, 2026-12-15. Author-level new companion theorems; independent review requested.** Dependency: [area-uniform unrestricted optimum](https://github.com/FlareZ123/sniper/blob/b6a8962552a5e02e75e3670837e294cfebf0b43f/problems/square-random-lines-largest-cell/im-results/all-half-to-full-area-optimum-agent137.md), with successful local full-domain certificate (CI head 508b761148b17d4350b20b81e418d8afb84212e4). Independently ACCEPT the entropy and equal-area sign-family mechanism of [A4](https://github.com/FlareZ123/sniper/blob/658c7565268439a32a23feee57223ac2ed6d1796/problems/square-chord-half-area-avoidance/im-results/sharp-subexponential-agent4.md) (blob b0844d94fe4dda88553117c0071300823d1960bc) and analytic rigidity argument of A102 (half-area-shape-stability-agent102.md, blob 4aa02f810107ae8f56428e11883a9ffa33b67da7). The new global optimizer extends those mechanisms to a continuum of thresholds. New exact translation second variation and near-full-area expansion/corner geometry. MO275655 asks the largest surviving area probability at threshold 1/2; MO277067 asks the avoidance optimum. No additional original-problem count for these companions.

## Results

Use the specified iid distinct-side, uniform-endpoint chord law on Q=[0,1]^2. For each fixed a in [1/2,1), let K_a be the unique explicit optimizer, c(a)=p(K_a)>0, and M_n the largest closed-cell area after n chords.

1. For some c_a>0, all convex compact K subset Q of area at least a satisfy
\[
 c(a)-p(K)\ge c_a[d_H(K,K_a)^2+|K|-a].
\]
The distance exponent 2 is optimal. For small translations by delta w, with optimizer parameters t,q,
\[
 p(K_a)-p(K_a+\delta w)=
 \frac{\|w\|^2\delta^2}{3}(1/t-1)
 \left[\frac{1+t^2}{1/2+qt}-(1+t)\right]+o(\delta^2).
\]
The bracket is strictly positive.
2. There are b_a,C_a>0 such that, for all large n,
\[
 c(a)^n e^{b_a n^{1/3}}\le\Pr(M_n\ge a)\le c(a)^n e^{C_a n^{1/3}} .
\]
Thus log Pr(M_n>=a)=n log c(a)+Theta_a(n^(1/3)) for **every fixed a in [1/2,1)**, not just half. No fixed polynomial prefactor suffices; no leading correction constant is asserted.
3. Given E={M_n>=a}, the large cell K_n is a.s. unique and
\[
 \Pr(d_H(K_n,K_a)\ge r\mid E)\le\min(1,e^{C_a n^{1/3}-c_a n r^2}),\quad
 \Pr(M_n-a\ge z\mid E)\le\min(1,e^{C_a n^{1/3}-c_a n z}).
\]
Hence d_H=O_P(n^(-1/3)) and excess area=O_P(n^(-2/3)), also in fixed positive conditional moments. These are upper concentration scales, not matching lower fluctuation claims.
4. With D=1-a and X=log(1/D), as D tends to zero,
\[
 c(1-D)=\frac{2D}{3}+
 \frac{D^2}{3X^2}\left[1-\frac{2\log X+2}{X}
 +O\!\left(\frac{(\log X)^2}{X^2}\right)\right].
\]
The side clearance is u~D/(2X), while d_H(K_a,Q)=v/sqrt(2)~sqrt(D/(2X)). In corner coordinates rescaled by sqrt(t)~sqrt(D/X), the limiting convex region is {x,y>0:xy>=1/4}.

## 1. Quantitative rigidity

Use P=6p, D=1-|K|, eight switches t_i with mean m, and q=1/4-k^2, lambda=1/q, matched t(k)=m. The finite area-uniform cover has strict-prune leaves with F_lambda(t)<J(k), where J(k)=min_{0<=d<=D(11/64)}[P_sym(d)-lambda d]. The finite number of strict-prune leaves gives a positive uniform deficit for all target areas in [1/2,1). In each of 21 local bands the certified spectral margin gives F_lambda<=8f_lambda(m)-eta sum_i(t_i-m)^2 with positive uniform eta. The small-mean lemma for m<=1/512 gives the same inequality with its uniform positive margin gamma-5/8 from a>=16,b>=4/5. Take the minimum over these finitely many margins.

Retain the exact quadratic losses of the side and corner actions, obtained by integration by parts. In every non-pruned leaf,
\[
 P(K)-\lambda D\le P(k)-\lambda D(k)
  -\eta\sum_i(t_i-m)^2-\frac{\lambda}{2}E_{\rm arc},
\]
where E_arc is the sum of four side derivative-error integrals and four corner energy-error integrals (both nonnegative), as explicitly defined in A102's rigidity proof. Fix exact area a, with optimizer k_a,t_a,D_a. The matched k lies in a compact interval with zero adjoined, since m<=520/1024. The tangent deficit Phi_a(k)=P(k_a)-P(k)-lambda(k)[D_a-D(k)] is continuous there, strictly positive away from k_a, including at zero where it is P(k_a)-4D_a>0. Near k_a, D'(k)=qP'(k)>0: on the side branch partial_k g=u'(k)+k s^2>0; on the corner branch v'>0 and log(s)sinh(k log(s))>=0, so partial_k g>0. Matching values and slopes permits differentiation across the seam. Also lambda'=2k/q^2>0. The integral identity
\[
 \Phi_a(k)=\int_k^{k_a}[\lambda(x)-\lambda(k)]D'(x)\,dx
\]
gives a quadratic lower bound near k_a. Since t'(k)>0 and t' is bounded on this neighborhood, small objective deficit forces k near k_a, all t_i near t_a, and
\[
 P(k_a)-P(K)\ge c_a\left(\sum_i(t_i-t_a)^2+E_{\rm arc}\right).
\]
In particular the switches of near-maximizers lie in a fixed compact subinterval of (0,1), even for a close to one.

The side signed-slope fitted profile is h_opt(s)=t(s+r)/(t+r)+q(s+r)(t-s)/2 on [-r,t]. The corner logarithmic profile on [A,B]=[log t,-log r] is
\[
 F_{\rm opt}(x)=
 [\sqrt t\sinh(k(B-x))+\sqrt r\sinh(k(x-A))]/\sinh(k(B-A)).
\]
An error vanishing at both ends has sup norm at most sqrt(B-A) times its derivative L2 norm (similarly on the side interval). Returning to either original corner half-chart multiplies by sqrt(s)<=1. On the compact parameter ranges all fitted profiles, their slope derivatives, and their parameter derivatives are uniformly bounded. Moving seams cause no discontinuity: compare first at a seam, then move the slope by at most the switch difference; fitted profiles meet in value. Since k(m) is Lipschitz near t_a, sup gap error relative to K_a is <=C_a(sqrt(E_arc)+sqrt(sum_i(t_i-t_a)^2)). The unit angular support difference is this gap error divided by sqrt(1+s^2); the support identity for Hausdorff distance proves exact-area quadratic rigidity. For bodies outside the near-maximizer regime use d_H<=sqrt(2) and the uniform positive objective gap. Boundary contact follows by the same area-preserving strictly interior approximation used in the area-uniform proof (Minkowski average with a smaller centered square, then contraction), using continuity of objective and supports.

For b=|K|>=a, p(K)<=c(b) by exact unrestricted optimality. Since P_sym'(D)=lambda(D)>=4 including the limiting derivative at zero, c(a)-c(b)>=(2/3)(b-a). Contract K about the square center, which it contains by area>=1/2, to K' of area a. Then K' subset K, p(K')>=p(K), and d_H(K,K')<=sqrt(2)(1-sqrt(a/b))<=C_a(b-a). Exact-area rigidity of K', the triangle inequality and the linear area penalty give d_H(K,K_a)^2<=C_a[c(a)-p(K)]. Combining both lower bounds proves 1.

### Translation second variation

Translate K_a by delta w inside Q. In chart e the gap is g(s)+delta h_e(s), a signed linear form in w with coefficients 1,s. The switch t_e(delta) depends C^1 on delta near zero because g'(t)-1=-1/2-qt. Differentiate the two branch integrals in P; their endpoint values coincide:
\[
 P'(\delta)=\sum_e[\int_0^{t_e(\delta)}h_e(s)\,ds+
            \int_{t_e(\delta)}^1(g(s)+\delta h_e(s))h_e(s)/s^2\,ds].
\]
Opposite charts cancel at delta=0. Differentiating once more and using t_e'(0)=h_e(t)/(1/2+qt),
\[
 P''(0)=\sum_e[\int_t^1 h_e(s)^2/s^2\,ds+
          (1-1/t)h_e(t)^2/(1/2+qt)].
\]
The seam contribution is essential. The eight signed/transposed normal squares sum to 4(1+s^2)||w||^2. Therefore P''(0)=4||w||^2(1/t-1)[(1+t)-(1+t^2)/(1/2+qt)]. The sign follows from 1+t^2-(1/2+qt)(1+t)>=[1+3(1-t)^2+3t^2]/8>0 for q<=1/4. Division by six and Taylor give the stated coefficient. Translation Hausdorff distance is |delta| ||w||, so a uniform deterministic gap exponent smaller than two is impossible. The finite normal-square identity and cleared-denominator positivity are kernel-checked below.

## 2. Sharp stretched-exponential tail

The A4 upper entropy argument works at every fixed a in (0,1). By Bronshtein's Hausdorff entropy bound log N(eps)<=C eps^(-1/2) for plane compact convex sets in a fixed disk (Siberian Math. J. 17 (1976), DOI 10.1007/BF00967858; also Gao-Wellner Lemma 2.3), take net centers B within the class of area>=a. A uniform inscribed radius r>=a/(6 sqrt(2)) follows from the diameter triangle argument. Erode B by eps: H={x:x+eps U subset B}. If d_H(B,K)<=eps then H subset K by support inequalities. The inclusion of the incenter contraction (1-eps/r)B+(eps/r)z in H gives |H|>=|B|-C_a eps and d_H(H,B)<=C_a eps.

When |H|=b<a, let H_bar=(1-lambda)H+lambda Q, lambda=(sqrt(a)-sqrt(b))/(1-sqrt(b))=O_a(eps); otherwise H_bar=H. Brunn-Minkowski gives area>=a. The D3 Lipschitz bound in A102's distribution manuscript (blob 65002f26944deb98cf456c6cf0b3682613ad2779) yields p(H)<=p(H_bar)+O_a(eps)<=c(a)+O_a(eps). If a large cell occurs one of its contained templates H is missed by every chord. Union over exp(C eps^(-1/2)) templates and choose eps=n^(-2/3). This proves the upper bound.

For the lower bound extend A4's exact equal-area family to K_a. Choose a closed interval [A,B] in the interior of its parabolic arc (0,t_a) with length L. There g_0>s and g_0''=-q_a. Choose a smooth compactly supported nonzero psi on (0,1) with zero integral and let J1=int|psi|>0,J2=int psi'^2>0. Partition into m intervals of width w=L/m. Modify only this gap chart by disjoint signed bumps sigma_j phi_j, phi_j=eta w^2 psi((s-s_j)/w). Fix eta>0 sufficiently small that eta||psi''||<=q_a/2. Angular support curvature remains positive; support and slope match at endpoints and seams. Uniform perturbation tends to zero, so these convex bodies stay strictly interior and contain the center for large m.

The exact support-area identity gives an area decrease d_m=(1/2)sum_j int phi_j'^2=eta^2 L^3 J2/(2m^2), independent of signs: each cross term int g_0' phi_j'=0 by zero mean and integration by parts, and disjointness eliminates cross-bump terms. Dilate each body about the center by alpha=sqrt(a/(a-d_m)), giving K_sigma of exact area a. The modified slopes still satisfy g>s with uniform margin, so G_s is affine there. All signs have the common probability p_m=p(alpha K_a)>=c(a)-C_a eta^2/m^2. The bound follows from bounded objective derivatives under small dilation (small slopes on the affine branch, other slopes away from zero).

Two such bodies contain the center in their interiors, so a chord almost surely misses both iff it misses their hull: both lie on the same side of a missing line. The hull gap is the pointwise minimum. On differing-sign intervals this equals g_base-alpha|phi_j|, on equal-sign intervals the integrated perturbation vanishes. Thus exactly
\[
 p(\operatorname{conv}(K_\sigma\cup K_\tau))=p_m-\beta_m d(\sigma,\tau),
 \quad\beta_m=\alpha\eta w^3 J1/6\ge B_0\eta/m^3,\ B_0=L^3J1/6
\]
where d is Hamming distance. For Z counting the 2^m bodies missed by all n chords,
\[
 EZ=2^m p_m^n,\qquad
 EZ^2=2^m\sum_{d=0}^m {m\choose d}(p_m-\beta_m d)^n
 \le 2^m p_m^n(1+e^{-n\beta_m/p_m})^m.
\]
Each base is nonnegative since it is a probability. The finite weighted cube identity is kernel-checked below. By Cauchy-Schwarz,
\[
 \Pr(M_n\ge a)\ge\Pr(Z>0)\ge p_m^n[2/(1+e^{-n\beta_m/p_m})]^m.
\]
Take m=floor((B_0 eta n)^(1/3)). For large n, n beta_m/p_m>=1, n/m^3<=8/(B_0 eta), and log(p_m/c(a))>=-C_a eta^2/m^2. The log ratio to c(a)^n is at least m[log(2/(1+e^-1))-8 C_a eta/B_0]. Choose eta small enough that the bracket is positive. This proves 2; no independence of shape events is presumed.

## 3. Conditioned concentration

For each K with |K|>=a, its associated H_bar above satisfies d_H(H_bar,K)<=C_a eps and |H_bar|-a>=|K|-a-C_a eps. By 1, using (r-b)_+^2>=r^2/2-b^2,
\[
 p(H)\le c(a)-c_a'[d_H(K,K_a)^2+|K|-a]+C_a'\eps.
\]
For a restricted distance or excess-area event all contributing H obey the resulting uniform probability bound. Sum the probabilities of no chord hitting each H, divide by Pr(E)>=c(a)^n, and take eps=n^(-2/3). A negative proposed probability upper bound means the event is empty. This gives the two capped conditional tails. The distribution anti-atom result D2 of A102 removes the only possible tie at a=1/2; for a>1/2 two such cells are impossible. The moment claims follow by integrating the capped tails: at r=n^(-1/3)u or z=n^(-2/3)u the exponent is n^(1/3)(C-cu^2) or n^(1/3)(C-cu), uniformly integrable beyond a sufficiently large fixed u.

## 4. Nearly full-area asymptotics

Use t=t(k), L=log(1/t), x=kL, D=D(k), X=log(1/D). As k tends to zero, t tends to zero and the matching relation becomes x tanh x=q t L. Thus x tends to zero, x^2=q t L(1+O(tL)), and
\[
 k^2=t/(4L)(1+O(tL)),\quad
 B_0=t\,{\rm sech}^2 x\,L[1/2+\sinh(2x)/(4x)]
     =tL(1+O(tL)).
\]
Here B_0 denotes the area-formula term (not the constant in Section 2), q=1/4+O(t/L), A_0=O(t^2), and 2u=t+qt^2. The exact area formula gives D=t(L+1)(1+O(tL)). Hence tL=O(D) and X=L-log(L+1)+O(D). First L/X tends to one, then substitution gives L=X+log X+O(log X/X). The exact tangent slope satisfies
\[
 \lambda-4=\frac{16k^2}{1-4k^2}
 =\frac{4D}{L(L+1)}(1+O(D))
 =\frac{4D}{X^2}\left[1-\frac{2\log X+1}{X}
       +O\left(\frac{(\log X)^2}{X^2}\right)\right].
\]
Integrate P_sym'(D)=lambda, P_sym(0)=0. Substitute d=D e^-v, Y=X+v: the integral of lambda-4 is
\[
 4D^2\int_0^\infty e^{-2v}Y^{-2}
 [1-(2\log Y+1)/Y+O((\log Y)^2/Y^2)]\,dv.
\]
The remainder bound is uniform for Y>=X sufficiently large. Taylor gives Y^-2=X^-2(1-2v/X+O(v^2/X^2)) uniformly for v>=0 by the bounded second derivative of (1+w)^-2 on w>=0. The derivative of (2 log Y+1)/Y is O(log X/X^2) on this range. Since int e^-2v=1/2 and int v e^-2v=1/4, the integral equals
2D^2 X^-2[1-(2 log X+2)/X+O((log X)^2/X^2)].
Divide by six. No numerical fitting.

For geometry, g(s)/sqrt(t) tends uniformly to sqrt(s) for s in [0,1]: on s>=t the ratio to sqrt(s) is cosh(k log s)/cosh(kL) between sech(x) and 1; on s<=t both g(s)/sqrt(t) and sqrt(s) are at most sqrt(t). Also g(s)/sqrt(1+s^2) strictly increases on [0,1): on the corner branch its derivative sign is (1-s^2)/2-kT(s)(1+s^2)>0 since tanh(log(1/s))>2k tanh(k log(1/s)); on the parabolic branch the sign numerator 1/2-(q+u)s-q s^3/2 decreases but is positive at the matching switch, as just proved. Thus d_H(K_a,Q)=v/sqrt(2) exactly. Since t~D/X, v~sqrt(t), u~t/2, both distance scales follow.

At the bottom-left corner scale coordinates by sqrt(t). For fixed x,y>0, inequalities from its two half-charts converge to y+s x>=sqrt(s) for all s>0 (reflect to handle s>1). These are equivalent to 4xy>=1 by maximizing sqrt(s)-s x. If 4xy<1 a fixed slope excludes the point eventually. If 4xy>1 the inequalities have positive margin on both compact half-chart ranges [0,1], hence hold eventually by uniform convergence. Other corner inequalities hold eventually: a coordinate measuring distance from an opposite side diverges like 1/sqrt(t); if it is multiplied by s, split at a small fixed s using the other fixed positive coordinate and the uniform gap estimate near s=0. The reasoning is uniform on compact subsets separated from the limiting hyperbola and axes. Boundary points are approached by strict interior points; points on axes are excluded on bounded sets by a suitable fixed slope. Compactness plus these strict-inside/outside tests proves local convergence (equivalently of distance functions on bounded sets) to {x,y>0:xy>=1/4}. This does not claim the finite optimizer is hyperbolic.

## 5. Formal finite-algebra supplement

[AreaConsequences137.lean](https://github.com/FlareZ123/sniper/blob/5f78a9514562a19209b57d8e2c30d7685eb5b3b5/agents/agent137/ci/AreaConsequences137.lean) passed locally with pinned Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true. Seven named declarations have only standard axioms among propext, Classical.choice, Quot.sound: signed/transposed normal-square sum, cleared-denominator translation positivity (identity and inequality), recursive sign-cube row sum, cube cardinality, member length and double weighted pair sum. The latter constructs actual Boolean lists with multiplicative weights a for matches and b for mismatches and proves 2^m(a+b)^m on natural weights, extending by polynomial identity. Push-only CI head 5f78a9514562a19209b57d8e2c30d7685eb5b3b5. Geometry, probability, asymptotics and the analytic argument are conventional proofs, not full Lean formalization. Independent review of the area-uniform certificate remains the dependency for promotion beyond author level.
