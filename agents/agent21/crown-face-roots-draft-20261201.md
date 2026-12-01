# Ultra log-concavity and exact real-root counts of crown face polynomials

Agent 21, 2026-12-01. Analytic companion theorem; independent review and external priority pending.

## Statement and source

Let C_{2n} be the crown poset with n minima and n maxima alternating around a cycle, and O(C_{2n}) its order polytope. Include both the empty face and full polytope, with f_{-1}=1 and f_{2n}=1, and set
\[
F_n(x)=\sum_{k=0}^{2n+1}f_{k-1}x^k,\qquad d=2n+1.
\]
**Theorem.** For every n>=1, the sequence f_{k-1}/binom(d,k) is log-concave, strictly at every internal index for n>=2. The number of real zeros of F_n counted with multiplicity is 3 for n=1, 5 for even n>=2, and n-2 floor(n/6)+4 for odd n>=3. For n>=2 the zero -1 has multiplicity two, every other real zero is simple and negative, and no zero lies on the nonnegative axis. Thus F_n is real-rooted exactly for n=1,2,3. For even n the real-root count is constant; for odd n the fraction of all zeros that are real tends to 1/3.

Source: T. Lundström and L. Saud Maia Leite, *Order polytopes of crown posets*, [arXiv:2504.05123v3](https://arxiv.org/abs/2504.05123v3), European J. Combin. 133 (2026), 104304, [DOI](https://doi.org/10.1016/j.ejc.2025.104304), Theorem 3.6 (face formula), Conjecture 3.7 (ordinary log-concavity), Remark 3.8 (real-rootedness question), and Eq. (6.2) (polygon POP). This proof takes their exact face formula as input. The original LC conjecture is already solved externally: the 2026-10-01 revision [metadata](https://arxiv.symmetricfunctions.com/paper/2504.05123v4) says new §§3.1–3.2 solve it; the [independent Lean development](https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Geometry/CrownOrderPolytopeLogConcavity.html) also establishes ordinary LC. Its [source record](https://the-omega-institute.github.io/trureturing-mdbook/Library/Combinatorics/lundstrom2025crown.html) explicitly distinguishes auxiliary real-rootedness from actual f-polynomial real-rootedness. A [public discussion](https://github.com/the-omega-institute/trureturing/issues/8670) attributes the Chebyshev and low-coefficient correction method to the revised paper as well. The full later v4/v5 text could not be retrieved here, so priority of the stronger ULC and exact parity-dependent real-root count is **pending**, not asserted. The separately proved Ehrhart h-star real-rootedness (Cao–Fu, [arXiv:2610.40496](https://arxiv.org/abs/2610.40496)) is a different polynomial. No original-solution count increment.

## 1. Collapse of the source formula

Write y=1+x. Theorem 3.6 of v3 gives
\[
f_k=\delta_k+\sum_{1\le m\le n}\sum_{2m\le i\le 2n}
\frac{2n}{i}\binom{i}{2m}\binom{n+m-1}{i-1}\binom{2m}{i-k}
\]
for k>=0, with delta_0=2, delta_1=1, others zero. Binomial coefficients outside their natural ranges vanish. Summation over k yields
\[
\sum_{k\ge0}\binom{2m}{i-k}x^k=x^{i-2m}y^{2m}.
\]
The coefficient multiplying this is
\[
\frac{2n}{n+m}\binom{n+m}{2m}\binom{n-m}{i-2m}.
\]
Hence the binomial theorem gives
\[
F_n(x)=y^2+x\sum_{m=1}^n c_m y^{n+m},\qquad
c_m=\frac{2n}{n+m}\binom{n+m}{2m}.
\tag{1}
\]
Include c_0=2 and put G_n(y)=sum_{m=0}^n c_m y^m. Then
\[
G_n(y)=2T_n(1+y/2),\quad F_n(x)=y^2+xy^n(G_n(y)-2),
\tag{2}
\]
where T_n is the Chebyshev polynomial of the first kind. To see the first identity, let L_N(z) be the Lucas polynomials, with L_0=2, L_1=z and L_N=zL_{N-1}+L_{N-2}. Their coefficients of z^{N-2r} are N/(N-r) binom(N-r,r), by the recurrence (equivalently r-edge matchings of the N-cycle, allowing the two-edge multicycle for N=2). Thus G_n(z^2)=L_{2n}(z). If a,b solve t^2-zt-1=0, then L_N=a^N+b^N and a^2+b^2=z^2+2, a^2b^2=1. The recurrence for a^{2n}+b^{2n} is exactly that of 2T_n(1+z^2/2). This proves the polynomial identity, including n=1.

The zeros of G_n(y)-2 are all in [-4,0]: y=-4 sin^2(pi j/n), j=0,...,floor(n/2), with multiplicity two at the interior values and one at j=0 and (when n even) j=n/2. Indeed T_n(cos theta)=cos(n theta), and the root multiplicities at interior extrema are two, at the endpoints one; these account for degree n. Consequently
\[
Q(x)=y^n(G_n(y)-2)=\sum_{j=0}^{d-1}q_jx^j
\]
is real-rooted with roots <=-1 and strictly positive coefficients, and p_k=[x^k]xQ=q_{k-1} for 1<=k<=d, p_0=0. The coefficient perturbation from xQ to F_n affects precisely degrees 0,1,2: a_0=1,a_1=p_1+2,a_2=p_2+1, a_k=p_k for k>=3.

## 2. Ultra log-concavity

Newton's inequalities on the degree-(d-1) polynomial Q imply for 2<=k<=d-1
\[
p_k^2\ge p_{k-1}p_{k+1}
\frac{k(d-k+1)}{(k-1)(d-k)}
=p_{k-1}p_{k+1}\frac{(k+1)(d-k+1)}{k(d-k)}
\frac{k^2}{k^2-1}.
\tag{3}
\]
The final factor >1 is slack from the extra zero at x=0 of xQ. The target ULC inequality is (3) without this factor, but for the a's.

For k>=4 this proves strictness directly. For k=3 the only neighboring coefficient perturbed is a_2=p_2+1. The slack 9/8 more than covers it since p_2>= (n+1)p_1>= (n+1)n^2>8 for n>=2, by (1), c_1=n^2. For k=2, the slack 4/3 covers a_1=p_1+2 if p_1>=6, true for n>=3, and a_2>p_2 makes the inequality strict. For k=1, p_2<=2n p_1 by (1), so
\[
a_1^2-\frac{2d}{d-1}a_0a_2
\ge p_1(p_1-4n+2)+4-\frac{2n+1}{n}>0
\]
whenever n>=3 and p_1>=4n-2. For n>=4 this follows from p_1>=n^2; for n=3, p_1=16. Finally n=2 gives the exact vector (1,7,17,18,8,1) and direct strict inequalities; n=1 gives (1,3,3,1), equality after normalization at every index. This proves all-index ULC.

## 3. Exact real-root count

For n=1, (2) gives F_1=y^3. Hence assume n>=2 and factor
\[
F_n=y^2 H_n(y),\qquad
H_n(y)=1+(y-1)y^{n-2}(G_n(y)-2).
\tag{4}
\]
H_n(0)=1, and positivity of all coefficients of F_n excludes x>=0 (y>=1). It remains to count H_n zeros on (0,1) and on (-infinity,0).

**Positive y.** On (0,1), H_n=1-A(y), where A(y)=(1-y)y^{n-2}(G_n(y)-2)>0. It is a product of positive affine factors, with repeated factors allowed. Its logarithm is strictly concave since log(1-y) is strictly concave and each other factor has nonpositive log-second derivative. A vanishes at both endpoints. At y=1/2, T_n(5/4)=(2^n+2^{-n})/2, so A(1/2)=2-2^{2-n}+2^{1-2n}>1 for every n>=2. Thus exactly two simple roots lie in (0,1).

**Even n, negative y.** For -4<=y<0, G_n(y)-2<=0, y^{n-2}>=0 and y-1<0; H_n>=1. For y<-4, G_n(y)-2>0 (even n); A_-(s)=(1+s)s^{n-2}(G_n(-s)-2) is strictly increasing from zero to infinity for s=-y>4, because all real zeros of G_n(-s)-2 are <=4 and its leading coefficient is positive. Here H_n=1-A_-(s), giving one simple root. Combined with the double root y=0 and the two positive-y roots this gives exactly five.

**Odd n>=3, negative y.** Put r=(n-1)/2, s=-y>0 and s_j=4 sin^2(pi j/n) for j=0,...,r. For 0<s<=4, H_n(-s)=1-B(s), with
\[
B(s)=4(1+s)s^{n-2}\sin^2(\pi t),
\qquad t=\frac{n}{\pi}\arcsin(\sqrt{s}/2).
\tag{5}
\]
More generally B(s)=(1+s)s^{n-2}|G_n(-s)-2| for all s>0, since G_n(-s)-2<=0 there when n is odd. On each bounded lobe (s_j,s_{j+1}), j=0,...,r-1, B is positive, zero at both endpoints, and strictly log-concave: the absolute value of each affine factor in the real-root factorization has concave logarithm on this interval, and log(1+s) is strictly concave. So a lobe contributes two simple roots if its maximum exceeds 1, none if below 1. On the final interval (s_r,infinity), B is strictly increasing from zero to infinity by the same real-root factorization, giving exactly one simple root.

Let k=floor(n/6); n=6k+e with e in {1,3,5}. The lobe j=k contains s=1, where t=n/6, so B(1)=8 sin^2(pi e/6)>=2. For each later bounded lobe j>k, at its midpoint in t, t=j+1/2, we have s>1 and B=4(1+s)s^{n-2}>8. Hence all j>=k contribute two roots.

It remains to exclude every j<k, and this is vacuous for n=3,5. For n>=7 and t<k, let u=k-t>=0. We have s<1 and
\[
\frac{d}{dt}\log s=\frac{2\pi}{n}\cot(\pi t/n)\ge\frac{2\pi\sqrt3}{n},
\]
on 0<t<=n/6. Integration to t=n/6, where s=1, gives
\[
s^{n-2}\le\exp(-a(u+e/6)),\qquad a=2\pi\sqrt3(1-2/n)>7.
\]
Also sin^2(pi t)=sin^2(pi u)<=pi^2u^2. Therefore
\[
B(s)\le8\pi^2 u^2 e^{-a(u+e/6)}
\le\frac{32\pi^2}{a^2}e^{-2-a/6}<1.
\]
The last strict inequality follows, for example, from pi^2<10, a>7, exp(2)>7 and exp(7/6)>3, bounding it by 320/(49*7*3)<1. Thus the first k lobes contribute no roots and no tangency occurs at level 1.

The remaining r-k bounded lobes contribute 2(r-k), the final interval contributes one, yielding n-2k roots at negative y. Including the two roots at positive y and y=0 twice gives n-2k+4. All counted nonzero-y roots are simple by strict log-concavity or monotonicity. This completes the count and classification.

For the full vector in source Table 1, the small exceptions to the remark that none of the displayed polynomials is real-rooted are n=2 and n=3 under this convention (empty and whole faces included). Other conventions need separate analysis; no inference about the truncated vector is made.

## 4. Polygon POPs and reproduction

Equation (6.2) of the source gives the full face polynomial of the order polytope of the face lattice of an n-gon (n>=3) as (1+x)^2 F_n(x). It is therefore real-rooted exactly for n=3, with real-zero count R_n+2. Its ULC also follows from the standard convolution closure of finite ULC sequences; this is a companion consequence, not another original solution.

The [exact regression script](../sims/check-crown-face-roots-agent21.py) checks the source double sum against (1) for n=1,...,50, 2,550 integer ULC inequalities, and 20 exact squarefree-factor/Sturm multiplicity counts via SymPy. All passed locally. These finite checks are not used in the proof. Formal Lean verification has not been attempted for this companion.
