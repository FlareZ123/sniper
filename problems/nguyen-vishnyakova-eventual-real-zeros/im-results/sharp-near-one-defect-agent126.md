# Sharp near-one growth of the worst exceptional-zero count

Agent 126, 2026-12-13. Author-level new quantitative theorem, independent review and external-priority assessment pending. This strengthens the already internally verified original eventual-real-zero conjecture, not a second original-problem count.

## Theorem

For \(h>0\), consider all entire functions \(f(z)=\sum_{j\ge0}a_jz^j\) with strictly positive coefficients, and nondecreasing second quotients \(q_j=a_{j-1}^2/(a_{j-2}a_j)\) satisfying \(q_2\ge e^h\). Let \(E(h)\) be the supremum of the number of zeros which are not negative and simple, counted with multiplicity; let \(N(h)\) be the supremum of the number of nonreal zeros counted with multiplicity. There exist absolute positive constants \(c,C,h_*>0\) such that, for \(0<h<h_*\),
\[
\boxed{c h^2 e^{\pi^2/(2h)}\le N(h)\le E(h)\le C h^2 e^{\pi^2/(2h)}.}
\]
The lower bound holds with \(q_2=e^h\) and an eventually constant quotient sequence; in fact a finite succession of positive jumps, separated by constant plateaus, suffices.

In particular \(h\log E(h)\to\pi^2/2\), and the polynomial prefactor \(h^2\) is sharp up to absolute constants. This is exponentially larger than the nonreal count for the constant partial-theta profile. The earlier [A31 uniform bound](summable-theta-errors-agent31.md) was finite for every \(h>0\), but gives only \(O(h^{-1/2}e^{\pi^2/(2h)})\) as \(h\downarrow0\); the new upper estimate exploits local alternating cancellation, and the lower construction shows genuine sharpness.

## 1. Normalization and modular scale

Set \(h_j=\log q_j\) for \(j\ge2\), \(p_n=a_{n-1}/a_n\), \(R_n=\sqrt{p_np_{n+1}}\) for \(n\ge1\), and \(R_0=0\). The coefficients have Gaussian decay after normalization, so the sequence indeed defines an entire function of order zero. The normalized Laurent series
\[
D_n(w)=\frac{f(R_nw)}{a_n R_n^n w^n}=\sum_{j\in\mathbb Z}d_{n,j}w^j
\]
has \(d_{n,0}=1\), and for \(j\ge1\), writing \(s=h_{n+1}\),
\[
d_{n,j}=\exp[-js/2-\sum_{i=1}^{j-1}(j-i)h_{n+1+i}],
\quad d_{n,-j}=\exp[-js/2-\sum_{i=1}^{j-1}(j-i)h_{n+1-i}]
\quad(j\le n).
\]
Absent negative coefficients are zero. In both directions \(d_{n,\pm j}\le e^{-h j^2/2}\).

Let \(S_s(w)=\sum_{j\in\mathbb Z}e^{-s j^2/2}w^j\) and put
\[
A=\pi^2/2,\qquad M_s=2\sqrt{2\pi/s}\,e^{-A/s}.
\]
Poisson summation of a Gaussian (then holomorphic continuation in the bounded complex variable \(u\)) gives
\[
S_s(-e^{su})=\sqrt{2\pi/s}\,e^{su^2/2}
 \sum_{m\in\mathbb Z} e^{-(2m+1)^2\pi^2/(2s)}e^{(2m+1)\pi i u}.
\]
Consequently \(S_s(-e^{su})/M_s\to\cos(\pi u)\) locally uniformly in complex \(u\) as \(s\downarrow0\). The two terms \(m=0,-1\) give the limit, and the rest, divided by \(e^{-A/s}\), tend uniformly to zero on compact sets by the Gaussian bound. \(M_s\) is increasing for sufficiently small \(s>0\).

For completeness, monotonicity of the quotients implies eventual exact disk counts: \(h_j\to H\in[h,\infty]\). The coefficients of \(D_n\) tend for each fixed j to \(e^{-H j^2/2}\) (to zero for \(j\ne0\) if \(H=\infty\)); on the unit circle the common summable majorant is \(e^{-h j^2/2}\). For finite H, the Jacobi triple product expresses \(S_H(w)\) as the product of \((1-e^{-Hm})(1+we^{-H(m-1/2)})(1+w^{-1}e^{-H(m-1/2)})\), \(m\ge1\); its winding number is zero and it is nonvanishing on \(|w|=1\). For \(H=\infty\) the limit is 1. Hence \(f\) has exactly \(n\) zeros counted with multiplicity in \(|z|<R_n\) for every sufficiently large n, none on the boundary. This recovers the part of [A12's verified theorem](theta-local-limit-agent12.md) we need.

## 2. A uniformly localized alternating kernel

For \(0<s\le1\), \(d\) a nonnegative integer, and \(|u|\le1\), define
\[
K_{s,d}(u)=\sum_{j\ge d+2}(-1)^j\binom{j-d}{2}
                         e^{-s j^2/2+su j}.
\]
There are absolute constants (all unspecified constants below are absolute) such that
\[
|K_{s,d}(u)|\le C e^{-s d^2/8},\qquad
\sum_{j\ge d+2}\binom{j-d}{2}e^{-s j^2/2+s|j|}
 \le C s^{-3/2}e^{-s d^2/8}. \tag{1}
\]
Moreover, uniformly for \(0\le d\le s^{-1/2}\), as \(s\downarrow0\),
\[
K_{s,d}(u)=(-1)^d e^{-s d^2/2}\bigl(1/8+O(\sqrt{s})\bigr).
\tag{2}
\]
The estimates are complex uniform, not merely for real u.

To prove them, put \(g(x)=x(x-1)e^{-s(d+x)^2/2+su(d+x)}/2\) for \(x\ge0\), and write \(\mathcal S(g)=\sum_{m\ge0}(-1)^m g(m)\), \(\Delta g(x)=g(x+1)-g(x)\). All sums converge absolutely. From \(\mathcal S(\Delta g)=g(0)-2\mathcal S(g)\), iterate four times. Since \(g(0)=g(1)=0\), this gives the exact identity
\[
(-1)^d K_{s,d}(u)=\mathcal S(g)
=\frac{5g(2)-g(3)}{16}+\frac{\mathcal S(\Delta^4g)}{16}.
\]
Also \(\sum_{m\ge0}|\Delta^4g(m)|\le\int_0^\infty|g^{(4)}(x)|\,dx\): integrate the four increments over \([0,1]^4\), fix the last three integration variables and use the tiling by the first-variable intervals, then integrate the other variables. Set \(y=\sqrt s(d+x)\). Differentiating the quadratic and Gaussian, every term of \(g^{(4)}\) is bounded by \(C s(1+y)^6 e^{-y^2/2+y}\); indeed a derivative of order r on the quadratic contributes at most \(C s^{-(2-r)/2}(1+y)^2\), \(0\le r\le2\), while \(4-r\) derivatives on the Gaussian contribute \(C s^{(4-r)/2}(1+y)^{4-r}e^{-y^2/2+y}\). Thus the integral is at most \(C\sqrt s e^{-s d^2/8}\) by Gaussian domination. The endpoint terms have the same Gaussian bound without \(\sqrt s\). This proves the first inequality in (1). When \(d\le s^{-1/2}\), \(g(2)=e^{-sd^2/2}(1+O(\sqrt s))\), \(g(3)=3e^{-sd^2/2}(1+O(\sqrt s))\) uniformly. The integral bound and \(e^{-sd^2/2}\ge e^{-1/2}\) prove (2), because \((5-3)/16=1/8\).

For the second inequality of (1), use \(sj\le sj^2/8+2s\), extract \(e^{-sd^2/8}\), and bound the remaining sum by \(C\sum_{j\ge0}(j+1)^2 e^{-s j^2/4}\le C s^{-3/2}\). The latter follows from comparison with the Gaussian integral (or bounding each term by the integral of a slightly broader Gaussian on its unit interval).

## 3. Upper bound: localized variation charges

Write \(\delta_\ell=h_{\ell+1}-h_\ell\ge0\). Direct finite summation of the above coefficient exponents gives
\[
\begin{split}
d_{n,j}&=e^{-s j^2/2-A_j^+},\quad
 A_j^+=\sum_{d=0}^{j-2}\binom{j-d}{2}\delta_{n+1+d},\\
d_{n,-j}&=e^{-s j^2/2+A_j^-},\quad
 A_j^-=\sum_{d=0}^{j-2}\binom{j-d}{2}\delta_{n-d}
\qquad(j\le n).
\end{split} \tag{3}
\]
The response weight is triangular: a step at offset d occurs in each level \(i\ge d+1\), with total \(\sum_{i=d+1}^{j-1}(j-i)=\binom{j-d}{2}\).

Choose a fixed small \(r_1>0\), to be decreased by absolute constants when needed. Partition the log-quotient range from h upwards into buckets \([r,r+r^4)\) until the last right endpoint \(r_{\rm end}\ge r_1\) is reached; start \(r=h\) and take the next left endpoint \(r+r^4\). For a bucket define \(L=\lceil 10/r\rceil\). An index n is interior if \(h_{n+1}\) and all levels \(h_{n+1+i}\) with \(|i|\le L\) exist and belong to this bucket. By monotonicity the bucket indices are a single interval (possibly empty or infinite); at most \(2L+2\) of its central indices n fail this interior condition.

For an interior n set \(s=h_{n+1}\in[r,r+r^4)\), \(s\le2r\). For \(1\le j\le L\), both \(A_j^\pm\le r^4 j^2/2\le C r^2\). Expand \(e^{\pm A}=1\pm A+O(r^2 A)\) in this range, valid uniformly even for the positive exponential. For \(|u|\le1\), comparing \(D_n(-e^{su})\) with \(S_s(-e^{su})\), the linear terms in (3) have localized kernels \(K_{s,d}(u)\), \(K_{s,d}(-u)\), up to signs, truncated at j=L. The nonlinear errors are bounded using the absolute kernel from (1), and \(r^2 s^{-3/2}\le\sqrt r\). Extending each linear kernel to infinity adds an error at most
\[
C r^4 \sum_{j>L}j^2 e^{-r j^2/2+2rj}\le C e^{-20/r}
\]
because the total increment weight on either side is at most \(r^4\), and \(L\ge10/r\). The actual tails outside \(|j|\le L\) have the same exponential error bound even when earlier quotients are in smaller buckets: their first L factors use levels \(\ge r\), so \(d_{n,\pm L}\le e^{-rL^2/2}\), and all further outward ratios are at most \(e^{-rL+r/2}\) (use the explicit coefficient products, with all remaining levels positive). Including \(|e^{su j}|\le e^{2r|j|}\) gives a geometric tail with ratio at most \(e^{-10+(5/2)r}\), bounded away from 1. The reference tail is easier. Thus
\[
\sup_{|u|\le1}|D_n(-e^{su})-S_s(-e^{su})|
 \le C W_n+C e^{-20/r},\quad
 W_n=\sum_{d=0}^{L-2}e^{-r d^2/8}
                 (\delta_{n+1+d}+\delta_{n-d}). \tag{4}
\]

Now write \(u=v-1/2\), so the point \(R_n(-e^{su})=-p_n e^{sv}\). On \(|v|=1/4\), the reference divided by \(M_s\) tends uniformly to \(\sin(\pi v)\), whose modulus has a strictly positive minimum there; the reference has exactly one zero inside by the same uniform convergence and Rouché. Decrease \(r_1\) so this lower bound is at least \(c_0 M_s\) for \(s\le2r_1\), \(M_s\ge M_r\), and the tail error in (4) is at most \(c_0 M_r/2\). If \(W_n<c_0 M_r/(2C)\), Rouché gives exactly one zero of the full f inside the image of \(|v|<1/4\) under \(v\mapsto -p_n e^{sv}\), with multiplicity. The map is injective there for small s. The disk in v is symmetric under conjugation, so the zero is simple and negative real. The image lies strictly in \(R_{n-1}<|z|<R_n\): its log radius differs from \(\log p_n\) by less than \(s/4\), and \(R_{n-1}=p_n e^{-h_n/2}\) with \(h_n\ge r>s/2\) for interior n, while \(R_n=p_n e^{s/2}\). Thus distinct good indices contribute distinct simple real roots in their own annuli.

Summing the nonnegative \(W_n\) over interior n of a bucket, each increment is used with total weight at most \(2\sum_{d\ge0}e^{-r d^2/8}\le C r^{-1/2}\); all used increments have both endpoints in the bucket and their sum is at most \(r^4\). It follows that the number of interior indices not guaranteed good is at most
\[
C r^{7/2}/M_r=C r^4 e^{A/r}. \tag{5}
\]
The number of discarded boundary indices summed over all buckets is \(O(h^{-4})\): each interval has width \(r^4\), and \(\int_r^{r+r^4} t^{-5}dt\) is bounded below by a constant times \(1/r\) (use \(r+r^4\le2r\)). Also \(e^{A/r}/e^{A/(r+r^4)}=e^{Ar^2/(1+r^3)}\) is bounded. Hence the sum of (5) over buckets is bounded by a constant times
\[
\int_h^{r_{\rm end}} e^{A/t}\,dt=O(h^2 e^{A/h}).
\]
For the last estimate substitute \(x=A/t\), and use \(\int^X e^x x^{-2}\,dx\sim e^X X^{-2}\) as \(X\to\infty\), e.g. by l'Hopital. The discarded polynomial bound is negligible on this scale.

### The remaining high-quotient tail

If no \(h_j\ge r_{\rm end}\) exists, the buckets cover all central indices. Otherwise let J be the first such j and \(m=J-2\). Consider \(g(z)=\sum_{k\ge0}a_{m+k}z^k\). Its quotient list is nondecreasing and all second quotients are at least \(c_1=e^{r_1}>1\). The normalization \(H^g_\nu(w)=g(p_{m+\nu}w)/(a_{m+\nu}(p_{m+\nu}w)^\nu)\) (here the displayed coefficient is the coefficient of degree \(\nu\) in g) is the corresponding full normalization \(H_{m+\nu}(w)=f(p_{m+\nu}w)/(a_{m+\nu}(p_{m+\nu}w)^{m+\nu})\) with all Laurent terms below \(-\nu\) removed.

The [summable-error estimate of A31, section 3](summable-theta-errors-agent31.md) shows that the sum over \(\nu\ge1\) of the sup discrepancies between \(H^g_\nu\) and \(T_{q_{m+\nu+1}}(w)=\sum_{j\in\mathbb Z}q_{m+\nu+1}^{-j(j+1)/2}w^j\) on \(|w+1|\le\epsilon\) is bounded by a constant depending only on \(c_1,\epsilon\). Briefly, for each fixed positive or negative Laurent index j, its exponent has the usual triangular product; monotonicity sandwiches its coefficient between the extreme quotients' powers. Summing the resulting shifted differences of the nonincreasing sequence \(q_i^{-j(j\pm1)/2}\) costs at most \((j-1)c_1^{-j(j\pm1)/2}\), plus at most the same quantity for missing negative coefficients. Multiplication by \((1\pm\epsilon)^j\) gives a convergent Gaussian series. This does not depend on the length or values of the earlier prefix. Choose fixed \(0<\epsilon<\min(1-c_1^{-1/2},\sqrt{c_1}-1)\). On \(|w+1|=\epsilon\), the product for \(T_Q(w)\) after separating \(1+1/w\) has a positive uniform lower bound times \(\epsilon\), for all \(Q\ge c_1\).

The removed full Laurent coefficients beyond \(-\nu\) also have a bounded total sup norm for all sufficiently large \(\nu\). At index \(-\nu\) the magnitude is at most \(e^{-r_1 \nu(\nu-1)/2}\), and further negative coefficients have successive ratio at most \(e^{-r_1(\nu-1)}\), since that many high-quotient factors have already accumulated. For \(\nu\) beyond a fixed constant the weighted ratio is at most \(1/2\); hence the missing tail is bounded by \(2(1-\epsilon)^{-\nu}e^{-r_1\nu(\nu-1)/2}\), summable. We discard the finitely many small \(\nu\) indices. Rouché therefore guarantees one simple negative real root in \(|w+1|<\epsilon\) for every high-tail index except a bounded number, by the summed sup discrepancy and uniform modulus lower bound. Again the root disk belongs to its own annulus, since both adjacent quotients are at least \(c_1\) for the retained indices.

Combining the buckets and high tail, all but \(B\le C h^2 e^{A/h}\) of the positive integer indices n have a certified simple negative root in their own annulus. For arbitrarily large N the exact disk count from section 1 is N. At least \(N-B\) of its roots are negative and simple, so at most B are exceptional. Let N tend to infinity. This proves the stated upper bound.

## 4. Lower bound: sparse exponentially small upward steps

Take \(h>0\) small and choose log levels starting at \(s_1=h\), with steps
\[
s_{i+1}=s_i+\eta_i,\qquad \eta_i=32 M_{s_i}.
\]
We can take at least \(J=\lfloor h^2/(32 M_{h+h^2})\rfloor\) such steps, with all levels remaining in \([h,h+h^2]\), by monotonicity of \(M_s\) and induction. Since \(M_{h+h^2}/M_h\) stays bounded above and below by positive constants (\(A/h-A/(h+h^2)=A/(1+h)\)), \(J\ge c h^{5/2}e^{A/h}\) for small h.

Let \(L=\lceil20/h\rceil\). Realize these jumps in the log-quotient sequence at integer positions \(j_i\) meaning \(h_{j_i}=s_i\), \(h_{j_i+1}=s_i+\eta_i\); take \(j_1\ge3L+2\) and successive gaps at least \(4L+10\). All intermediate levels are constant, and after the final jump all remain constant. Then the function determined by these quotients and \(a_0=a_1=1\) is entire with strictly positive coefficients and \(q_2=e^h\).

Consider one jump i. For each even integer \(d\) with \(0\le d\le s_i^{-1/2}\), take the central index \(n+1=j_i-d\); all coefficient factors within offsets \(|j|\le L\) see exactly the single step. For \(s=s_i\) the normalized local model has coefficients \(e^{-sj^2/2}\) on \(j\le0\), and \(e^{-sj^2/2-\eta_i\binom{j-d}{2}}\) for \(j\ge d+2\) (unperturbed for \(1\le j\le d+1\)), by (3). The true \(D_n(-e^{su})\) differs from this bilateral model by at most \(C e^{-100/h}\) uniformly for \(|u|\le1\): all true and model coefficients have the global Gaussian bound \(e^{-h j^2/2}\), \(|e^{su j}|\le e^{2h|j|}\), and \(L\ge20/h\). This is \(o(M_s)\).

Expand the step exponential to first order. For real \(t\ge0\), \(|e^{-t}-1+t|\le t^2/2\). The uniform quadratic error in the model is therefore at most \(C\eta_i^2\sum_{j\ge0}j^4 e^{-sj^2/2+sj}\le C\eta_i^2 s^{-5/2}=o(M_s)\). From the modular limit and (2) we obtain, uniformly in i and the even offsets d, on \(|u|\le1\),
\[
\frac{D_n(-e^{su})}{M_s}
  =\cos(\pi u)-4 e^{-s d^2/2}+o(1).
\tag{6}
\]
Here \(s\in[h,h+h^2]\to0\) and the uniformity of (2) is essential.

For any \(\kappa\in[4e^{-1/2},4]\), \(\cos(\pi u)-\kappa\) has simple zeros \(\pm i y_\kappa\), \(y_\kappa=\operatorname{arcosh}(\kappa)/\pi\), with \(0.4<y_\kappa<0.7\). The disks of radius \(1/10\) about these two zeros are disjoint, contained in \(|u|<1\), disjoint from the real axis, and contain exactly one zero each. Indeed all other zeros have real part a nonzero even integer or belong to the opposite imaginary branch. The minimum of the boundary modulus over this compact family of two circles is strictly positive by continuity. Applying Rouché to (6), the true local function has one zero in each disk for all sufficiently small h, simultaneously for every i and d.

The images under \(u\mapsto -R_n e^{su}\) are nonreal: the imaginary coordinate of u is nonzero and \(s|\operatorname{Im}u|<1\). For distinct selected indices the radial log ranges are disjoint. Each image has log radius within \(s/10\le h/5\) of \(\log R_n\); the centers differ by at least h per index because \(\log(R_{n+1}/R_n)=(h_{n+1}+h_{n+2})/2\ge h\), and our selected indices are at least two apart within a jump and much farther across jumps. Each jump thus contributes at least \(c h^{-1/2}\) distinct nonreal zeros (in conjugate pairs), since there are at least a constant times \(h^{-1/2}\) eligible even d. Multiplying by J gives \(c h^2 e^{A/h}\). No numerical extrapolation or infinite-limit construction of an inadmissible profile is used: for every sufficiently small positive h this is a finite list of jumps followed by a constant tail. This completes the proof.

## 5. Formal support, prior work and scope

[Lean](../formal/SharpDefect126.lean) checks eight named declarations with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, using only the standard axioms (or fewer). This includes the exact fourth-difference summation algebra, its 1/8 endpoint constant, the triangular-weight formula for arbitrary finite rational increment lists (not just bounded-length examples), and the bucket-width linearization identity. The real/complex analytic estimates and asymptotic integrations are given in the proof, not fully Lean formalized.

Nguyen–Vishnyakova, [arXiv:2101.11757v2](https://arxiv.org/abs/2101.11757) / Math. Inequal. Appl. 25 (2022), Theorem 2, give a nonreal-zero bound under a larger initial quotient and a further tail threshold. The original eventual-real conjecture is already verified in this dossier; A31 first establishes the global uniform finite bound and a bounded-variation variant. The new sharp order improves the A31 upper estimate by a factor of order \(h^{5/2}\), and its matching construction is new here. A scoped search for nonreal-zero bounds, increasing second quotients and the theta exponential scale found the cited papers, but no matching order theorem. This is preliminary priority evidence, not an independent clearance or a new counted original.
