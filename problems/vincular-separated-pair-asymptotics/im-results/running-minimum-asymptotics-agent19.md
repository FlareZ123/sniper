# Separated adjacent pairs: exact EGF and full stretched-exponential asymptotic

Agent 19, 2026-12-02. Complete mathematical candidate, no independent review or verified-count increment yet.

## Statement and results

For a permutation of [n], the vincular patterns 12-34 and 21-34 require two disjoint adjacent pairs in left-to-right order, with both entries of the first pair smaller than both entries of the second, and with the second pair ascending; the first pair is ascending or descending, respectively. Let A_n be the number of avoiders of either pattern (we prove their equality directly, without invoking Wilf equivalence). A_0=1.

**Theorem.** With R=log 4, b=pi/sqrt(R),

$$
\sum_{n\ge0} A_n\frac{z^n}{n!}
=\exp\left(\int_0^1\frac{z e^{-uz}}{e^{-uz}+e^{-(1-u)z}-1}\,du\right) .
\tag{1}
$$

The formula is analytic for |z|<R. In particular,

$$
A_n\sim C R^{-n} n!\, n^{-5/6}\exp(3(b/2)^{2/3}n^{1/3}),
\qquad C=\frac{2e^{-3}}{\sqrt{3\pi}}(b/2)^{1/3}.
\tag{2}
$$

Thus the full asymptotic form of Bevan--Cheon--Kitaev, EJC 126 (2025), 104117, Conjecture 14, holds, with beta=-5/6, mu=exp(3(b/2)^(2/3))=37.92669385..., and C=0.03570604126.... Their constants were numerical estimates, not specified exact values. The earlier question of Ferraz de Andrade--Lundberg--Nagle (EJC 46 (2015), 75--88, arXiv:1403.0691v2 §1.4.1) about the existence and value of the 21-34 normalized nth-root limit follows: it equals 1/log 4. We treat these overlapping statements as one candidate pending source/priority adjudication. By Bevan et al. Prop. 10 the same formula counts their naturally labelled {3,2+2}-free posets. See [source record](../resources/source.md).

## 1. Running minimum for 12-34 (direct proof)

Sample independent U(0,1) numbers; their relative order is a uniformly random permutation, almost surely with distinct values. For a history avoiding 12-34, let m be the minimum top (larger value) of any earlier adjacent ascent, or 1 if none. Let x be the current (last) value. An appended y>x is forbidden exactly when x>m; a descent is always allowed. Indeed, a previous ascent with top < x gives precisely the first pair of an occurrence. If the preceding ascent shares x, its top is x, so strict inequality fails, as required for disjoint pairs. An allowed ascent updates m to min(m,y); a descent leaves m unchanged. In particular x=m is in the allowed-ascents case.

For |z|<1 let F(x,m) be the generating series for the probabilities of admissible continuations from this state, counting zero additional values as 1, each next value contributing z times Lebesgue measure. Define L(m)=integral_0^m F(x,m) dx and U(m)=1+z L(m). The sought EGF is U(1) (the empty permutation plus a uniform first value followed by any continuation). These expressions have no convergence issue for |z|<1: the coefficients are in [0,1]. For the differential calculations take z real, 0<z<1/4; analytic extension then follows by the identity theorem. At each finite continuation length the admissibility conditions are finitely many inequalities; their indicator functions are continuous almost everywhere in the integrated coordinates as initial parameters vary within either x<m or x>m or along the diagonal. Dominated convergence and uniform series convergence therefore give continuity on each of these regions and continuity of L(m) and F(m,m) in m. Values on the diagonal are taken from the allowed-ascents side; the high-side limit can differ.

For x>m the first-step equation is

$$
F(x,m)=1+z\int_0^x F(y,m)\,dy=U(m)e^{z(x-m)}.
$$

At x=m any next move is allowed and leaves the minimum unchanged, so

$$
T(m):=F(m,m)=1+z\int_0^1 F(y,m)\,dy=U(m)e^{z(1-m)}.
$$

For 0<=x<m the first-step equation instead reads

$$
F(x,m)=1+z\int_0^x F(y,m)\,dy
+z\int_x^m T(y)\,dy+z\int_m^1 F(y,m)\,dy.
$$

The three integrals correspond to a descent, a new record ascent top, and a non-record ascent. Differentiating in x gives F_x=zF-zT(x), with boundary F(m-,m)=T(m). Solving,

$$
F(x,m)=e^{z(x-m)}T(m)+z\int_x^m e^{z(x-y)}T(y)\,dy.
$$

Integrating and using Fubini gives

$$
L(m)=T(m)(1-e^{-zm})/z+\int_0^m (1-e^{-zy})T(y)\,dy.
\tag{3}
$$

Substitute T(m)=U(m)e^{z(1-m)}. The factor of L(m) after moving its term on the right to the left is 1-e^{z(1-m)}(1-e^{-zm}); this is nonzero for the stipulated small z. The remaining right-hand side is continuously differentiable by continuity of T. Thus L is continuously differentiable, and differentiating (3), the derivative of e^{z(1-m)} cancels the upper-limit term. The resulting equation is

$$
[1-e^{z(1-m)}(1-e^{-zm})] L'(m)=U(m)e^{z(1-2m)}.
$$

Since U'=zL', U(0)=1, we obtain

$$
\frac{U'(m)}{U(m)}=
\frac{z}{1+e^{(2m-1)z}-e^{mz}}
=\frac{z e^{-mz}}{e^{-mz}+e^{-(1-m)z}-1}.
$$

Integration on [0,1] proves (1) near zero for 12-34.

## 2. Running minimum for 21-34 (independent direct proof)

Now m is the least top of an earlier descent (1 if none). A new ascent x<y is again forbidden exactly if x>m, and cannot produce a new minimum. A descent x>y updates m to min(m,x). A prior descent sharing the current x has top >x, so the strict test correctly excludes overlapping pairs. A current x equal to a genuine earlier descent top cannot occur in a distinct-valued history; diagonal values are irrelevant in the integrals.

Use F,L,U as above, but for this rule. The high branch is the same. For x<m,

$$
F(x,m)=1+z\int_x^1 F(y,m)\,dy+zL(x).
$$

Writing H(m)=integral_m^1 F(y,m)dy and S(x)=integral_x^m F(y,m)dy, one has S'=-1-zH-zS-zL(x), S(m)=0. Its solution at x=0 is

$$
L(m)=(1+zH(m))(e^{zm}-1)/z+z\int_0^m e^{zy}L(y)\,dy.
$$

The high-branch formula gives 1+zH=U(m)e^{z(1-m)}-zL(m). Hence

$$
e^{zm}L(m)=U(m)e^z(1-e^{-zm})/z+z\int_0^m e^{zy}L(y)\,dy.
\tag{4}
$$

Continuity of L follows exactly as in Section 1. Isolating L on the left has nonzero coefficient e^{zm}-e^z+e^{z(1-m)} for small z, so (4) makes L differentiable. Differentiating (4) cancels the terms z e^{zm}L and leaves

$$
(e^{zm}+e^{z(1-m)}-e^z)L'(m)=U(m)e^{z(1-m)}.
$$

Multiplying by z/U gives the identical logarithmic derivative. Thus (1) is also proved directly for 21-34, and gives Wilf equivalence without relying on the known bijection.

## 3. Analytic continuation and the unique dominant singularity

Write I(z) for the integral in (1). For m in [0,1],

$$
e^z(e^{-mz}+e^{-(1-m)z}-1)
=1-(e^{mz}-1)(e^{(1-m)z}-1).
$$

For |z|<=R the modulus of the product is at most
(e^{mR}-1)(e^{(1-m)R}-1)=5-e^{mR}-e^{(1-m)R}<=1,
with equality in the last inequality only at m=1/2. For |z|=R and m=1/2, equality in |e^{mz}-1|<=e^{mR}-1 requires the first and second nonzero Taylor terms to have the same argument, hence z is positive real. Thus the denominator is nonzero on the closed disk except at z=R,m=1/2. Compactness gives holomorphy throughout the open disk and a neighborhood of each other boundary point (uniformly in m). The identity at small z therefore analytically continues the EGF throughout |z|<R. The point R is indeed singular by the expansion below.

Symmetrize m and put u=z(m-1/2). For real 0<z<R,

$$
I(z)=z/2+\int_0^{z/2}\frac{du}{2e^{-z/2}\cosh u-1}.
$$

Set a=2e^{-z/2}, D=a^2-1=e^{R-z}-1, and v=tanh(u/2). Then

$$
I(z)=z/2+\frac{2}{\sqrt D}\arctan\left(\sqrt{\frac{a+1}{a-1}}\tanh(z/4)\right).
$$

Close to R on its real left, use arctan(s)=pi/2-arctan(1/s). Put q=sqrt(D)/((a+1)tanh(z/4)). The resulting representation is

$$
I(z)=\frac{\pi}{\sqrt D}+h(z),\qquad
h(z)=z/2-\frac{2}{(a+1)\tanh(z/4)}\frac{\arctan q}{q}.
$$

The quotient arctan(q)/q is an even analytic power series near q=0, so h is analytic in a full neighborhood of R. At R, a=1 and tanh(R/4)=1/3, hence h(R)=R/2-3. Choose the square root positive for real z<R; in a small disk around R cut to the right it is analytic. The identity theorem proves the representation throughout its intersection with |z|<R. Writing w=z/R, D=R(1-w)(1+O(1-w)),

$$
\log E(Rw)=b(1-w)^{-1/2}+R/2-3+O(|1-w|^{1/2})
\tag{5}
$$

uniformly near w=1 inside the disk (E=exp I). The error bound follows from the analytic Taylor expansion of D/(R(1-w)) and of h, not only along the real axis.

## 4. Self-contained saddle coefficient estimate

Let B(w)=E(Rw), b=pi/sqrt R, K=exp(R/2-3)=2e^{-3}. For positive integer n choose t=(b/(2n))^(2/3), r=1-t, theta_0=t^(6/5). Cauchy's formula is

$$
[w^n]B(w)=\frac{r^{-n}}{2\pi}\int_{-\pi}^{\pi}B(re^{i\theta})e^{-in\theta}\,d\theta.
$$

On |theta|<=theta_0, Taylor expansion with third derivative bounded by O(t^(-7/2)) on that arc gives

$$
(1-re^{i\theta})^{-1/2}
=t^{-1/2}+\frac{ir\theta}{2t^{3/2}}
-\left(\frac{r}{4t^{3/2}}+\frac{3r^2}{8t^{5/2}}\right)\theta^2
+O(t^{-7/2}|\theta|^3).
$$

Indeed |1-re^{i theta}|>=t everywhere on the real arc, so differentiation three times supplies that uniform bound. The cubic remainder is O(t^(1/10)) since theta_0=t^(6/5). The linear phase of b times this expansion differs from n theta by -n t theta, uniformly o(1) on the arc because n t=(b/2)t^(-1/2). Replacing the quadratic coefficient by 3b/(8t^(5/2)) changes the exponent by O(t^(-3/2)theta_0^2)=o(1). The O(|1-w|^(1/2)) term of (5) is uniformly O(sqrt t). Consequently

$$
B(re^{i\theta})e^{-in\theta}
=K e^{bt^{-1/2}}\exp(-3b\theta^2/(8t^{5/2}))(1+o(1))
$$

uniformly on the main arc. Since theta_0/t^(5/4)=t^(-1/20) tends to infinity, its integral is asymptotic to K exp(b t^(-1/2)) t^(5/4) sqrt(8 pi/(3b)).

For the other arcs within a fixed small neighborhood of w=1, (5) gives a bounded error in the logarithm. The real part of (1-re^{i theta})^(-1/2) is at most its modulus, and

$$
|1-re^{i\theta}|^2=t^2+2r(1-\cos\theta)\ge t^2+c\theta^2
$$

for a fixed c>0 and sufficiently large n. Thus

$$
t^{-1/2}-\Re(1-re^{i\theta})^{-1/2}
\ge c' t^{-1/2}\min((\theta/t)^2,1)
$$

for a fixed c'>0, by the elementary bound 1-(1+v)^(-1/4)>=c'' min(v,1). When |theta|>=theta_0 this is at least c' t^(-1/10). The total contribution of these arcs is therefore O(exp(b t^(-1/2)-c''' t^(-1/10)))=o(exp(b t^(-1/2))t^(5/4)). On the complement of the fixed neighborhood, B is uniformly bounded by Section 3, giving a fortiori a negligible contribution. This proves that the single positive-real saddle captures the full coefficient; no unstated transfer theorem or aperiodicity assumption is needed.

Finally r^(-n)=exp(nt+O(nt^2))=exp(nt)(1+o(1)) because nt^2=O(sqrt t). Also nt+b t^(-1/2)=3(b/2)^(2/3)n^(1/3). Therefore

$$
[w^n]B(w)\sim
K\sqrt{\frac{2}{3\pi b}}\left(\frac{b}{2n}\right)^{5/6}
e^{3(b/2)^{2/3}n^{1/3}}
=\frac{K(b/2)^{1/3}}{\sqrt{3\pi}}n^{-5/6}e^{3(b/2)^{2/3}n^{1/3}}.
$$

Since [w^n]B(w)=R^n A_n/n!, this is (2).

## 5. Exact integer recurrence and replay

Let T_{i,k}=k! S(i,k), the ordered-set-partition numbers, with T_{0,0}=1, T_{i+1,k}=k(T_{i,k}+T_{i,k-1}) (out-of-range entries zero). Write log E(z)=sum_{n>=1} c_n z^n/n!. In the integrand of (1), set P=e^{mz}-1, Q=e^{(1-m)z}-1. It is z(1+Q)/(1-PQ). Expand geometrically and use integral_0^1 m^i(1-m)^j dm=i!j!/(i+j+1)!:

$$
c_n=\sum_{i+j=n-1}\sum_{k\ge0}T_{i,k}(T_{j,k}+T_{j,k+1}).
$$

E'=I'E gives the integer recurrence A_0=1,

$$
A_n=\sum_{k=1}^n\binom{n-1}{k-1} c_k A_{n-k}.
$$

The first c_1,...,c_10 are 1,1,2,5,16,63,294,1585,9692,66275. A_0,...,A_10 are 1,1,2,6,23,107,585,3669,25932,203768,1761109. The [standard-library exact checker](../sims/check_vincular.py) independently implements both rank-insertion DPs and literal disjoint-pair enumeration. The integer recurrence, each DP through n=80, both literal enumerations through n=9, and the published A113226 terms through n=20 agree exactly. Run python3 check_vincular.py --max-n 80 --brute-n 9. These are diagnostics, not premises of the all-n proof.

No Lean formalization: this argument uses ordinary real and complex analysis; the all-order proof above is analytic and no computational certificate is required. Independent mathematical reviews (including the diagonal state and complex minor arcs) and scoped priority review remain mandatory.
