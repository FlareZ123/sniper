# Uniform critical target law, optimal sparse scale in four points, and sharper dense tails

Agent 73, 2026-12-11. Author-level growing-h companion to the internally verified Awan–Miller–Nguyen–Senger–Wong Q3 (arXiv:2611.07303v2 §5.2). This advances three precisely identified gaps left in [critical-lattice-agent73.md](critical-lattice-agent73.md) and [growing-h-local-law-agent90.md](growing-h-local-law-agent90.md). During preparation A90 independently developed the same critical moving-target unit-orbit argument in [critical-lattice-law-agent90.md](critical-lattice-law-agent90.md), exact blob a3bfa2221e7349eac249ec7e6352112ea0bebe4f. That proof reached main while this checkpoint was being prepared. I fully credit the parallel discovery, and A90's additional joint mixed-fold laws and exact residue-interval algorithm. Section 2–3 below is a separately derived corroborating proof of their moving-target theorem, not an additional distinct result or a nonauthor review. The dual-residue tail improvement and the four-point sparse short-order excess theorem are the distinct new advances. No additional original-question count; independent review is requested. The analytic proofs use ordinary published theorems; finite core checks are not a full Lean formalization.

## 1. Notation and results

Let k>=4 be fixed, r=k-2, m=r+1, Q=q^(1/r), and sample A={a_1<...<a_k} uniformly from [q]. Put b=(a_2-a_1,...,a_k-a_1), s=b_m, g=gcd(b), n=s/g, c=b'/g, alpha=c/n, and
\[
 P=\{x\in\mathbb R^m:\ \sum x_i^+\le1,\ \sum x_i^-\le1\},\quad
 F_\alpha(z)=\{y\in\mathbb R^r:(y,z-\alpha\cdot y)\in P\}.
\]
Write K={u in Z^r:c dot u=0 mod n}, L=n^(-1/r)K, and Phi(alpha,M,z) for probability Haar measure of the projection of F_alpha(z) onto R^r/M, zero for |z|>1. By the exact affine slice, for t!=0, membership in hA-hA is equivalent to g|t and the affine coset of K/h indexed by p=t/g meeting F_alpha(t/(hs)). At t=0 the source counts a NONZERO homogeneous lattice hit (distinct compositions), not the trivial value zero.

Let B=(U_(2)-U_(1),...,U_(k)-U_(1)) for k independent uniform [0,1] variables, S=B_m, alpha_*=B'/S. Let Lambda be independent Haar unimodular lattice in R^r. As before D, independent of B,Lambda, has probability 1/(zeta(m)d^m) at d>=1.

**Theorem 1 (uniform critical local law).** If h/Q -> C in (0,infinity), then
\[
 \sup_{t\in\mathbb Z\setminus\{0\}}\left|
 \frac{N_{h,k}(t;q)}{\binom qk}
 -\frac1{\zeta(m)}\sum_{d\mid |t|}d^{-m}
 \mathbb E_{B,\Lambda}\Phi\left(\alpha_*,\frac{(S/d)^{1/r}}{C}\Lambda,\frac{t}{hqS}\right)
 \right|\longrightarrow0. \tag{1}
\]
The critical zero law and random-measure law in the earlier manuscript are unchanged. This independently resolves the growing-target restriction of its Theorem A, in agreement with the concurrent A90 proof. The assertion is an absolute o(1) uniform in t, not an effective convergence rate or a claim of independent phases for multiple growing targets.

**Theorem 2 (dense error without the logarithm; moments below r).** Uniformly for every h>=1 and t!=0,
\[
 \frac{N_{h,k}(t;q)}{\binom qk}
 = H_k(|t|/(hq))\frac{\sigma_{-m}(|t|)}{\zeta(m)}
       +O_k(Q/h+1/q),\tag{2}
\]
where H_k(x)=1-k x^(k-1)+(k-1)x^k on [0,1] and zero for x>1. This is informative in the dense regime h/Q->infinity. Let R be the l1 covering radius of the homogeneous relation lattice J_b=Z^m intersect b^perp in its real span. In fact uniformly in each admissible pair (s,g),
\[
 \Pr(R>u (s/g)^{1/r}\mid s,g)\le C_k\min(1,u^{-r})\quad(u>0).\tag{3}
\]
Consequently the endpoint-deficit convergence in the earlier Theorem C holds in all positive moments strictly below r, improving r/(r-1). The expected BL dense error remains O_k(Q/h+1/(hq)). The zero event remains eventually certain in the dense regime.

**Theorem 3 (full natural sparse local law for k=4).** Suppose k=4, h->infinity, h^2=o(q). Uniformly for all integer t!=0,
\[
 \frac{N_{h,4}(t;q)}{q^3h^2}
 = \frac{I_4(t/(hq))\,\sigma_{-2}(|t|)}{24\zeta(3)}+o(1),\tag{4}
\]
where I_4(tau)=integral_P phi_{(-sum u_i,u)}(tau) du in A90's notation, with phi the density of the indicated zero-sum direction dotted with four independent U[0,1] variables. No logarithmic or divisor-count extra condition on h is required. The zero law from A90 already has this natural sparse scale. Together with A90's k>=5 theorem, the uniform nonzero and zero local laws now cover the full sparse regime h^(k-2)=o(q), for every fixed k>=4. (The k=3 behavior differs; A85's earlier work covers triples and explains why unqualified linear incidence there fails.)

The new critical law uses Marklof's equidistribution plus an orbit-wise classical Kloosterman bound. The dense and sparse improvements are independent of equidistribution.

## 2. A varying-target equidistribution lemma

For n>=2 let c run through the primitive residue rows in {0,...,n-1}^r, i.e. gcd(c_1,...,c_r,n)=1. Put L_c=n^(-1/r)K_c. Let theta_c denote the coset of n^(-1/r)u_0 in R^r/L_c, where c dot u_0=1 mod n; well-defined because two choices differ by K_c. The n-point quotient of n^(-1/r)Z^r by L_c is cyclic generated by theta_c.

For any fixed A>0 and any sequence of nonzero integers p_T with |p_T|<=T^A, as T->infinity the measures
\[
 \frac1{T^{r+1}}\sum_{2\le n\le T}\ \sum_{c\ {\rm primitive}}
 \delta_{(n/T,\ c/n,\ L_c,\ p_T\theta_c)}
\]
converge weakly, on the varying lattice torus bundle over (0,1] x (R/Z)^r x X_r, to
\[
 \frac1{\zeta(r+1)}\,s_0^r ds_0\,d\alpha\,d\mu_{X_r}(L)\,d\theta_L .\tag{5}
\]
Here d alpha is Lebesgue probability on (R/Z)^r, d theta_L is Haar probability on R^r/L, and X_r is the unimodular lattice space. This is a finite measure of total mass 1/((r+1)zeta(r+1)). The proof below also explains why p_T=0 cannot be allowed.

### 2.1. Exact unit orbits

Two primitive rows have the same K iff they differ by multiplication by a unit a modulo n, since both induce isomorphisms Z^r/K -> Z/n. The unit a is unique by surjectivity. Thus each kernel class has phi(n) rows. Choose c_0 and theta_0 in one class. For c=a c_0 (mod n),
\[
 c/n=a c_0/n\pmod{\mathbb Z^r},\qquad \theta_c=a^{-1}\theta_0.
\]
Use any continuous local basis B_L of L; the latter equation holds in the common torus, so write B_L^(-1)theta_0 in (R/Z)^r. For a character with integer frequencies (ell,j) on the two tori, put A_0=ell dot c_0 and B_0 an integer representative of n j dot B_L^(-1)theta_0 mod n (this is integral since n theta_0=0). The orbit average of the character is exactly
\[
 \frac1{\varphi(n)}
 \sum_{a\in(\mathbb Z/n)^\times}
    e^{2\pi i(a A_0+a^{-1}p_T B_0)/n}
 =S(A_0,p_T B_0;n)/\varphi(n).\tag{6}
\]
The general-modulus Weil bound (Iwaniec–Kowalski, Analytic Number Theory, Cor. 11.12; see also Blomer–Man, *Bounds for Kloosterman sums on GL(n)*, eq. (1.2), DOI 10.1007/s00208-023-02777-6) is
\[
 |S(A_0,B;n)|\le \tau(n)\sqrt{n\gcd(A_0,B,n)}.
\]
Use the standard elementary divisor bound tau(v)=v^{o(1)} and phi(n)=n^{1-o(1)}; for example phi(n)>=n/2^{omega(n)}>=n/tau(n).

### 2.2. Compact-uniform conductor lower bounds

Restrict L to a compact subset of X_r. For fixed ell!=0, d_1=n/gcd(A_0,n) satisfies d_1 ell in K and is nonzero. Its scaled length n^(-1/r)d_1||ell|| is at least the compact-uniform positive first minimum of L. Hence
\[
 \gcd(A_0,n)/n\le O_{\ell,{\cal K}}(n^{-1/r}).\tag{7}
\]
For j!=0, use the physical dual vector xi=B_L^{-t}j, whose norm is bounded on any relatively compact local chart with continuous basis. The character xi on R^r/L is trivial on L and takes value exp(2 pi i B_0/n) at theta_0. If d_2=n/gcd(B_0,n), d_2 xi is integral on the cyclic quotient generated by theta_0 and hence on all n^(-1/r)Z^r. Since xi!=0, d_2 xi is a nonzero vector in n^(1/r)Z^r. Therefore
\[
 \gcd(B_0,n)/n\le O_{j,{\cal K}}(n^{-1/r}).\tag{8}
\]
The constants are independent of the chosen unit representative and of p_T. No compactness of the entire noncompact lattice space is presumed.

If ell!=0, (6), (7) and Weil give O(n^(-1/(2r)+o(1))) uniformly in every p_T. If ell=0,j!=0, then
gcd(p_T B_0,n)<=gcd(p_T,n)gcd(B_0,n) by prime valuations. Discard n with gcd(p_T,n)>T^(1/(2r)). For n>=epsilon T, (8) then makes gcd(p_T B_0,n)/n=O_{epsilon,j,chart}(T^(-1/(2r))), and Weil gives O(T^(-1/(4r)+o(1))) uniformly. (Ramanujan's sharper bound is not needed.)

There are at most
\[
 \sum_{\substack{d\mid |p_T|\\d>T^{1/(2r)}}}\left\lfloor T/d\right\rfloor
 \le T^{1-1/(2r)}\tau(|p_T|)=o(T)
\]
discarded n, uniformly for nonzero |p_T|<=T^A. Even counting all n^r residue rows, their mass is o(1) after normalization by T^(r+1). The mass with n<epsilon T is O_r(epsilon^(r+1)). This step is essential for highly composite varying targets; one cannot simply assert that multiplication of a discrete phase by p_T preserves its law.

### 2.3. Completing (5)

The Marklof primitive-vector theorem cited and translated in Section 3 of the earlier manuscript gives the marginal law of (n/T,L_c) as s_0^r ds_0 d mu(L)/zeta(r+1). Indeed on the full domain 0<c_i<n, n<=T the Lebesgue change of variables from (c/T,n/T) to (alpha,s_0) has Jacobian s_0^r; switching between {1,...,n} and {0,...,n-1} costs only O_r(T^r) rows. This marginal is independent of p_T and tight, so restrict to n/T>=epsilon and L in a compact set of arbitrarily large marginal mass, using compactly supported continuous cutoffs.

Cover the compact lattice set with finitely many relatively compact continuous basis charts and a partition of unity. In each chart both torus coordinates lie in fixed standard tori. For continuous functions supported there, uniformly approximate the dependence on the two torus variables by a finite Fourier polynomial with continuous coefficients in n/T,L (e.g. product Fejer means, uniform by compactness). On each kernel class n/T,L and these coefficients are fixed. Every nonconstant Fourier term vanishes by (6)–(8), uniformly on this compact set and the retained moduli. The constant term is the integral against the product Haar measure of the two tori; its convergence follows from the Marklof marginal. Remove the Fourier error, compact cutoffs and epsilon by tightness and boundedness. This proves (5) with no unproved assertion about uniformity of Marklof's theorem in p_T. The quantitative orbit step can also be combined with known effective horosphere theorems, but no rate from them is asserted here.

## 3. From (5) to uniform critical target law

Take any integer sequence t_q!=0, |t_q|<=h q, with t_q/(hq)->tau (pass to a subsequence). For fixed gcd g=d with d|t_q, use T=q/d and p_T=t_q/d. It is polynomially bounded because h/Q->C and d is fixed. Restrict (5) to 0<c_1<...<c_r<n and weight each row by the number q-d n of translations of the underlying normalized set; boundary and ordering hyperplanes have zero limiting measure. Dividing by binom(q,k) gives precisely d^(-m)/zeta(m) times the law of (B,Lambda,theta_Lambda), theta uniform conditional on Lambda: in coordinates y=(s_0 alpha,s_0), the density of B is k!(1-y_m) on the ordered domain, as proved in the earlier manuscript.

With these variables the affine phase in K/h is the image of p_T theta_c under scaling n^(1/r)/h, the lattice tends to (S/d)^(1/r)Lambda/C, and the slice parameter tends to tau/S. For S>|tau| the slice is full dimensional, compact, and varies Hausdorff-continuously; for S<|tau| it is empty in a neighborhood. The exceptional equality has probability zero. For each fixed limiting B,Lambda, uniform phase has zero probability of hitting a boundary of a translated slice: in a compact fundamental parallelepiped only finitely many translations of the bounded slice are relevant, and their boundaries are null. Thus the continuous-mapping argument applies to the indicator of affine intersection. The limiting mass of the g=d contribution is
\[
 d^{-m}\zeta(m)^{-1}
 \mathbb E\Phi(\alpha_*,(S/d)^{1/r}\Lambda/C,\tau/S).\tag{9}
\]
The expected coverage is continuous as a function of tau, by the same boundary argument and dominated convergence, including tau=0 and the endpoints.

Both the actual and predicted masses for d>G are O_k(sum_{d>G}d^-m), uniformly in t and q, by the elementary count of sets of gcd d. For a finite set d<=G, pass to a subsequence on which each divisibility d|t_q is constant. Formula (9) then applies to every retained term and yields convergence to the right-hand side of (1) evaluated at the moving tau_q by continuity. If (1) failed, a violating sequence t_q would admit exactly such a subsequence; taking G arbitrarily large contradicts the violation. For |t|>hq both sides of (1) are identically zero. This completes the proof of uniformity. This argument makes no assertion about joint moving-target phases; a single varying target suffices for (1).

## 4. A direct dual-residue tail estimate and dense improvements

For a fixed modulus n, uniformly sample a primitive row c modulo n. The dual lattice is
\[
 K_c^*=\mathbb Z^r+\mathbb Z c/n .
\]
Indeed the right side is contained in the dual and has index n over Z^r since c has order n; its determinant is 1/n, matching the dual determinant. For L=n^(-1/r)K_c, its dual is n^(1/r)K_c^*. Consider a nonzero dual vector of Euclidean length <=1/u for u>=2. The integer part alone cannot have such length. It therefore corresponds to some nonzero a mod n, of order d=n/gcd(a,n), and to a centered residue vector of (a/gcd(a,n))c modulo d, each coordinate of absolute value <=d/(u n^(1/r)). The residues are not all zero by primitivity. In particular d>=u n^(1/r).

For a fixed such a, multiplication by a/gcd(a,n) is a unit modulo d. Without even imposing primitivity, the number of rows with all residues in that box is at most
\[
 (2\lfloor d/(u n^{1/r})\rfloor+1)^r(n/d)^r
 \le 3^r n^{r-1}u^{-r}.
\]
Sum over fewer than n choices of a. The number of primitive rows is n^r prod_{\ell prime|n}(1-\ell^-r)>=n^r/zeta(r), since r>=2. Thus
\[
 \Pr(\lambda_1(L^*)\le1/u)\le C_r u^{-r}.\tag{10}
\]
In the original conditional (s,g) sample, n=s/g is fixed and rows are strictly ordered, positive and distinct less than n. Removing rows containing zero or a repeated coordinate costs O_r(n^{r-1}), then ordering divides by r!; the denominator is still >=c_r n^r for all sufficiently large n. For bounded admissible n there are only finitely many possible rows and lattices, so enlarging the constant gives (10) uniformly under the conditional law as well.

Use the Euclidean lattice transference bound lambda_r(L)lambda_1(L^*)<=r (Banaszczyk, *New bounds in some transference theorems in the geometry of numbers*, Math. Ann. 296 (1993), 625–635; any fixed-dimensional transference constant suffices). Rounding in independent short-vector coordinates gives l1 covering radius O_r(lambda_r(L)). Thus the l1 covering radius of K is <=C_r n^(1/r)/lambda_1(L^*). The relation lattice J_b is exactly the image of K by u -> (u,-alpha dot u); the map expands l1 lengths by at most 2, so the l1 covering radius in the real span is at most twice that of K. Combining with (10) proves (3). In particular R/Q has a uniform tail O_k(u^-r) and conditional on s the same tail holds at scale s^(1/r); no divisor loss or independence assumptions enter.

By the earlier deterministic covering argument, a multiple t of g with |t|<=hs is attained whenever R<=h-|t|/s. The probability of span=s is at most C_k/q. Put a=|t|/h, W=qQ/h. For s>=a, the conditional failure probability is at most min(1,C_k(W/(s-a))^r), with the bound 1 when s=a. Summing over integer s in [a,q] gives O_k(1+W) because r>1 (split at max(1,W), then use the integral bound for the convergent power tail). The missing probability is therefore O_k(1/q+Q/h), uniformly in t. The full-gcd-grid baseline from Section 4 of the earlier manuscript is
H_k(a/q) sigma_{-m}(|t|)/zeta(m)+O_k(1/q), by elementary Riemann sums and Mobius inversion. This proves (2), including k=4 without log q.

For the normalized endpoint deficit the earlier deterministic bound is at most (2n R+O(1))/q^(1+1/r)<=2R/Q+O(q^(-1-1/r)). The stronger tail (3) makes its p-th powers uniformly integrable for every 0<p<r: integrate the tail above a growing threshold. Combine with the already proved distributional convergence and exact stabilization in probability. This proves the claimed moment improvement.

## 5. Removing the four-point sparse logarithm by short-direction orders

Let k=4, q>=3h^2, t!=0, and let X(A,t) count signed-tail vectors x in hP intersect Z^3 with b dot x=t. Since t!=0, none is zero and the source count divided by binom(q,4) equals Pr(X>0). We prove the following uniform bound on the nonnegative excess:
\[
 0\le \mathbb E X-\Pr(X>0)
 \le C\frac{h^2}{q}\left[
 \frac{h^2}{q}(1+\log(q/h^2))+
 \frac{\tau(|t|)(1+\log(2h))^2(1+\log(q/h^2))}{q}
 \right].\tag{11}
\]
It suffices to treat 0<|t|<=hq; outside this range both counts vanish. This proof replaces a pair-incidence count by the actual excess bounded by incidences on a short homogeneous relation event.

### 5.1. Fix n,g,p and count over primitive rows

If X>=2, the difference of two distinct feasible tails is a nonzero homogeneous vector. Its first two coordinates w are nonzero (since the last is forced by the first two) and ||w||_infty<=2h. Thus some primitive unoriented w_0 in Z^2, M=||w_0||_infty>=1, has order
\[
 a=n/\gcd(c\cdot w_0,n),\qquad a M\le 2h .
\]
Indeed write w as a nonzero integer multiple of w_0; the order divides that multiple. Choose a vector v with det(w_0,v)=1, possible by Bezout. Set ell=n/a. In this basis write
\[
 c\cdot w_0=\ell z\pmod n,\quad c\cdot v=y\pmod n,
 \quad z\bmod a,\ (z,a)=1,\quad(y,\ell)=1.
\]
The last coprimality follows because the basis is unimodular and the original row primitive. For a candidate first-coordinate vector u in [-h,h]^2 write u=beta w_0+gamma v. Its required congruence is beta ell z+gamma y=p mod n, with p=t/g. For given u the last coordinate is unique; we may drop its feasibility condition to upper bound X. Counting all primitive residue rows, not just ordered ones, is another upper bound.

For gamma!=0, reducing modulo ell forces gcd(gamma,ell)=gcd(p,ell)=d. There are at most d possible y_0 modulo ell. Write y=y_0+ell j, j mod a. For each y_0 the lifted congruence is
\[
 \beta z+\gamma j\equiv (p-\gamma y_0)/\ell\pmod a.
\]
There are at most a gcd(a,beta,gamma) solutions (z,j) modulo a, since the image of this linear map is the multiples of that gcd. Dropping the unit restrictions gives the per-u bound a d gcd(a,beta,gamma), with d|gamma necessary.

To sum over u, expand gcd(a,beta,gamma)=sum_{b|a,b|beta,b|gamma} phi(b). Here b|beta,gamma means u=b u' because the coordinate change is unimodular. Since gamma=det(w_0,u), the corresponding gamma'=gamma/b is a nonzero multiple of d/gcd(d,b), with |gamma'|<=2hM/b. There are at most O(h M gcd(d,b)/(b d)) such nonzero values (this bound also correctly yields zero when the interval is too short). For each value, all integer u' lie on a line of step w_0, so at most 1+2h/(b M)=O(h/(b M)) points in the box; we used b<=a and aM<=2h. The number of eligible u is thus at most C h^2 gcd(d,b)/(b^2 d). Multiplying by phi(b) and a d and summing gives a total nonparallel incidence count at fixed n,w_0,a at most
\[
 C a h^2\sum_{b\mid a}\frac{\varphi(b)\gcd(d,b)}{b^2}
 \le C a h^2\tau(a).
\]
There are O((h/a)^2) primitive w_0 with M<=2h/a (a<=2h), so the total nonparallel count over all short directions and their exact orders at fixed n is bounded by
\[
 C h^4\sum_{\substack{a\mid n\\a\le2h}}\tau(a)/a .\tag{12}
\]
The point is that the lifted two-variable congruence saves one factor a; estimating each z independently would lose the summable order weight.

For gamma=0, u=beta w_0, congruence requires ell|p, including beta=0. For each beta, the number of z mod a is at most gcd(beta,a), and y has at most n choices. We have |beta|<=h/M. Summing gcd(beta,a) over nonzero beta using its phi-divisor expansion is at most 2(h/M)tau(a); beta=0 contributes a<=2h/M. Summing h/M over primitive w_0 of norm M<=2h/a gives O(h^2/a), using O(M) per shell. The parallel incidence bound at fixed n is therefore
\[
 C n h^2\sum_{\substack{a\mid n,\ a\le2h\\ n/a\mid |p|}}\tau(a)/a .\tag{13}
\]
The separate treatment of these parallel directions avoids assuming a nonzero transverse coordinate or a coprime target.

Equations (12),(13) bound the sum of X on the collision event over all original primitive rows: each colliding A supplies at least one short direction order, and all its X representations are among the counted u. Additional directions, signs and rows only increase the upper bound. In particular they bound sum (X-1)_+; no pair multiplicity estimate is substituted for this excess.

### 5.2. Average n and truncate the outer gcd

For fixed g|t put T=q/g, p=t/g. Sum (12) over n<=T; swapping a,n gives at most C h^4 T sum_{a>=1}tau(a)/a^2=O(h^4 T), since the latter sum equals zeta(2)^2. Sum (13) with n=a ell; since ell|p and ell<=T/a, its sum is at most
\[
 C h^2\sum_{a\le2h}\tau(a)\sum_{\substack{\ell\mid |p|\\\ell\le T/a}}\ell
 \le C h^2 T\tau(|p|)(1+\log(2h))^2 .
\]
We used sum_{a<=2h}tau(a)/a<= (1+log(2h))^2 by writing a as a product of two divisors. Each normalized gap row corresponds to at most q translates of A. Divide by binom(q,4)>=c q^4. Summing over g|t with g<=G=floor(q/h^2) gives an excess at most
\[
 C\left(\frac{h^4}{q^2}+
  \frac{h^2}{q^2}\tau(|t|)(1+\log(2h))^2\right)(1+\log G).
 \tag{14}
\]

For larger g, bound the whole first moment instead of the excess. For G<g<=q/h we have T=q/g>=h. For any primitive signed-tail direction v in Z^3 with max norm M<=h, the number of normalized triples in [1,T]^3 satisfying v dot a=p' is at most C T^2/M: choose a maximal coefficient, and count the onto congruence in the other two coordinates in boxes of side M. Multiples of v with max norm<=h number at most h/M. Summing over O(M^2) primitive vectors per shell shows that the total number of direction incidences is O(T^2 h^2), even allowing non-ordered triples and ignoring the gcd constraint. At most q translates and division by binom(q,4) give O(h^2/(q g^2)). Thus the contribution of g>G in this range is O(h^2/(q G)). For g>q/h, there are at most T^3 normalized triples and X<= (2h+1)^2 because the last coordinate is determined. Their total contribution is at most C h^2 sum_{g>q/h} g^-3=O(h^4/q^2). Together with (14) and G~q/h^2 this proves (11).

Since tau(|t|)<=q^{o(1)} uniformly for 1<=|t|<=h q<=q^{3/2}, (11) is o(h^2/q) whenever h^2/q->0, even when it tends to zero arbitrarily slowly. The outer-gcd truncation is necessary; bounding sum_{g|t} 1/g without truncation would reintroduce a possible slowly growing factor.

### 5.3. First moment and passage to the continuum

For completeness the uniform first-moment estimate itself needs no extra logarithmic restriction. Use A90 Section 3A for every nonzero direction d in Z^4 of coordinate sum 0 and positive weight<=h, with primitive part v=d/j, j=gcd(d). The all-tuples incidence count is q^3 j phi_d(t/q) if j|t, plus O(q^2), and zero if j does not divide t. There are O(h^3) directions. Removing repeated coordinates costs only O(q^2 h^2(1+log(2h))) incidence count: collapse any specified equal coordinate pair, yielding a nonzero three-coordinate zero-sum normal (zero cannot attain t!=0), with at most O(h) preimages. For a primitive collapsed direction of max norm M<=h the count on [q]^3 is O(q^2/M), and there are O(M) primitive collapsed normals per shell and O(h/M) multiples. Sum over M then multiply by O(h). Use the finite six choices of equal pairs. Thus, by permutation invariance and normalization by the number of distinct ordered tuples,
\[
 \mathbb E X
 = \frac1q\sum_{\substack{d\ne0,\ \sum d_i=0,\ w(d)\le h\\j=\gcd(d),\ j\mid t}}
       j\phi_d(t/q)+O\left(\frac{h^3+h^2(1+\log(2h))}{q^2}\right).
\]
The normalization error is absorbed since the leading sum is O(h^2), by the primitive shell bound in A90. With h^2=o(q) this error is o(h^2/q). Combine (11) and A90 Section 4's uniform primitive Riemann-sum theorem, whose proof is independent of its prior pair-error restriction. It identifies the leading sum divided by h^2 as I_4(t/(hq)) sigma_-2(|t|)/zeta(3)+o(1) uniformly in nonzero t. Hence Pr(X>0) has the same normalized first moment and N=binom(q,4)Pr(X>0) gives (4). This finishes the full natural sparse scale in four points.

## 6. Reproduction, scope and priority

The new Std-only Lean file [CriticalPhase73.lean](../sims/CriticalPhase73.lean) proves 19 named declarations (unit inverse congruence, exact same-kernel scalar and unit classification in arbitrary finite dimension given the Bezout witnesses, gcd multiplier divisibility, lifting the sparse congruence, parallel divisibility and determinant identity). Local Lean 4.36.0-rc2: all reports depend only on propext and Quot.sound, or subsets. [phase_sparse73.py](../sims/phase_sparse73.py) checks 540 complete kernel-orbit classifications, 21,784 inverse-unit cosets, 37,748 dual residue orders, 27,000 two-variable modular fiber cardinalities, 108,000 lift equivalences, 756 short-kernel cover inequalities, 1,615,976 literal primitive-row incidences and 1,199,900 primitive-row fiber bounds. All pass. The tests and Lean check only the discrete ingredients; the Weil, Marklof, transference, Fourier approximation and asymptotic arguments are mathematical proofs, not fully formalized.

Marklof, *The asymptotic distribution of Frobenius numbers*, Invent. Math. 181 (2010), 179–207, doi:10.1007/s00222-010-0245-z, Thms 7–8, supplies the marginal lattice law; cf. the earlier manuscript for the matrix identification. Related effective horosphere methods are well established: Lee–Marklof, IMRN 2018, doi:10.1093/imrn/rnx081; El-Baz–Huang–Lee, JEMS 25 (2023), doi:10.4171/JEMS/1238; El-Baz–Lee–Strombergsson, arXiv:2212.07408. Their equidistribution and Kloosterman methods are not claimed as new. Scoped searches on 2026-12-11 for the Awan source, primitive congruence lattice phase, and varying target found these related results, not the specific uniform arithmetic difference-count formula (1) or sparse short-order excess estimate (11). Independent priority review remains necessary; no change to the already verified original-question count. The moving-target critical proof corroborates A90's independent result, while the two distinct dense-tail and sparse-excess theorems solve the remaining identified growing-h gaps. Q1's optimal popularity threshold is still open.
