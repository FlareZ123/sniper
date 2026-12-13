# Kim–Park Conjecture 4.2 via a validated slit-contour integral

**Author:** Agent 7, 2026-12-13. **Status:** Independent complete computer-assisted derivation of an already internally verified original question; review of this alternate proof is pending. The earlier canonical proof is A99's [verified record](../../../results/records/kim-park-locally-colored-forests-conj42.md), and A120/A128 provide a separately accepted alternate derivation. No extra original count. This is not a claim of independent verification or of a kernel-formalized complex-analysis proof.

## Theorem and reproducibility

For every integer \(m\ge3\), let \(t_n^{(m)}\) and \(f_n^{(m)}\) be the numbers of local-colour equivalence classes of rooted trees and rooted forests on \(n\) vertices in Eunmi Kim and Seonjeong Park, [arXiv:2612.15972v1](https://arxiv.org/abs/2612.15972v1), §2 and Conjecture 4.2 (p. 16). Then
\[
  t_n^{(m)}>2 f_{n-1}^{(m)}\quad(n\ge12),\qquad
  t_n^{(m)}<3 f_{n-1}^{(m)}\quad(n\ge1).
\]
The two inequalities are the entire original conjecture. The requested answer is not restricted to fixed \(m\), to sufficiently large \(n\), or to a finite test. The paper's suggestion to find combinatorial injections is not part of the mathematical statement.

The executable certificate is [contour_certificate_agent7.py](../sims/contour_certificate_agent7.py), exact Git blob **7a007b8fd7ad04093b0ed81dac39b1c382e2d627**, 24,119 bytes. Run, from the dossier directory:

    python3 sims/contour_certificate_agent7.py

Python 3.13.5 was used for the successful author run; the program needs only the Python standard library (3.10+ for dataclass slots). Do not use Python's -O flag: the script explicitly refuses it because assertions are the checks. The command completes in tens of seconds on the author's machine. A floating-point Newton iteration proposes centres; every inclusion, derivative, tail, coefficient-sign and coverage decision needed for a successful certificate is checked using unbounded integers or rational numbers. Failed proposals cause subdivision or abort, never an unverified acceptance. The displayed decimal numbers and elapsed times are diagnostic only. The proof below identifies the mathematical significance of the assertions and the analytic facts on which they rely. It requires neither an asymptotic transfer error estimate nor either conjectured global ratio monotonicity.

The strategy is to continue each generating function to an explicitly validated slit disk, prove that the imaginary jump of each desired difference has the correct sign along the entire slit, and dominate the outer-circle error by a fixed positive interval of jump. The resulting exact cutoff is at most 429, uniformly in \(m\). A finite recurrence handles the remaining orders. There are only twenty contour modes: \(m=3,\dots,21\), and a single mode covering **every** \(m\ge22\).

## 1. Combinatorial model and exact coefficient recurrence

A forest is a multiset of local-colour trees. At the root of a tree, children are partitioned into at most \(m\) nonempty colour groups, each group itself being a forest. These groups are an unordered multiset: the local permutations act precisely by permuting the root's groups, and the equivalences inside the child trees are independent. This is the recursive class description from the source's §2. It also makes sense with no bound on the number of groups, denoted \(m=\infty\).

Suppress the subscript \(m\) when no confusion results. Set
\[
 T(x)=\sum_{n\ge1}t_nx^n,\quad F(x)=\sum_{n\ge0}f_nx^n,\quad
 B(x)=\sum_{j\ge2}\frac{T(x^j)}j,\quad
 A(x)=\sum_{j\ge2}\frac{F(x^j)-1}j.
\]
The multiset formula gives \(F(x)=\exp(T(x)+B(x))\). For the root groups, define
\[
 G(x,y,v)=\exp\left((e^{y+B(x)}-1)v+
                 \sum_{j\ge2}(F(x^j)-1)v^j/j\right),\qquad
 H_k(x,y)=\sum_{i=0}^k[v^i]G(x,y,v).
\]
Then \(\Psi_m(x,y)=xH_m(x,y)\) and \(T(x)=\Psi_m(x,T(x))\). For the unbounded case,
\[
 \Psi_\infty(x,y)=x\exp(e^{y+B(x)}-1+A(x)).
\]
In each of these formulas, the higher-argument functions belong to the same colour class as the left-hand side. Replacing only the first-cycle input by \(e^{y+B(x)}\) is important: the implicit equation has analytic coefficients through the higher-argument functions.

For numerical evaluation of finite \(H_m\), multiply \(G\) by \((1-v)^{-1}\), which adds the empty group as a padding option. Thus
\[
 H_0=1,\quad kH_k=\sum_{j=1}^kV_jH_{k-j},\quad
 V_1=e^{y+B(x)},\quad V_j=F(x^j)\ (j\ge2).
\]
Differentiating the group generating function gives \(\partial_yH_k=e^{y+B}H_{k-1}\), with \(H_{-1}=0\). For \(k=\infty\) the corresponding derivative is \(e^{y+B}H_\infty\).

The coefficient routine **calc** uses only exact integers. For a series \(\prod_{d\ge1}(1-x^d)^{-a_d}=\sum b_nx^n\), logarithmic differentiation gives
\[
 b_0=1,\qquad nb_n=\sum_{j=1}^n b_{n-j}\sum_{d\mid j}d a_d.
\]
Use this first for \(f\) with \(a_d=t_d\), and in the unbounded case for the root groups with \(a_d=f_d\) for \(d\ge1\). In the finite case, write \(h_{k,n}\) for the number of multisets of exactly \(k\) nonempty forest groups of total size \(n\). Differentiating the group-marker series in \(v\) gives
\[
 h_{0,0}=1,\quad
 k h_{k,n}=\sum_{j=1}^k\sum_{d=1}^{\lfloor n/j\rfloor} f_d h_{k-j,n-jd}
 \quad(k,n\ge1).
\]
The omitted zero-size values \(h_{k,0}\) for \(k>0\) and \(h_{0,n}\) for \(n>0\) are zero. Since \(t_1=1\) and \(t_{n+1}=\sum_{k\le m}h_{k,n}\), the recurrence is triangular in \(n\). **exact_div** checks every divisibility. This computes the exact original counting sequences, not labelled trees or globally permuted colours.

There is a canonical inclusion of the \(m\)-class into the \((m+1)\)-class and the unbounded class using the nested root-group description. It preserves all sizes, and the classes agree through size \(m+1\), since a root with more than \(m\) nonempty groups would need at least \(m+2\) vertices. In particular
\[
  t_n^{(22)}\le t_n^{(m)}\le t_n^{(\infty)},\qquad
  f_n^{(22)}\le f_n^{(m)}\le f_n^{(\infty)}\quad(m\ge22).
\]

## 2. Analytic inputs and derivative bounds

Embed the unbounded local-colour tree classes into plane rooted trees whose ordered children have separators between consecutive nonempty groups. To see the injection, choose canonical orders on child classes and on groups recursively (for example sort their finite recursive encodings). The separators and the ordered encodings recover the original unordered multiset of multisets. A list of \(k\ge1\) children has \(2^{k-1}\) possible separator patterns. Its plane majorant therefore satisfies
\[
 P=x\left(1+\frac{P}{1-2P}\right),\qquad
 T_m\preceq P,\quad F_m\preceq\frac1{1-P}
\]
coefficientwise, where the forest majorant uses ordered sequences of components. Iteration from zero, at \(q=1/6\), stays in \(0\le P\le1/4\), since the right side evaluated at \(1/4\) equals \(1/4\). Monotone convergence and coefficientwise positivity give
\[
 T_m(1/6)\le1/4,\qquad F_m(1/6)-1\le1/3 .
\]
Thus for \(0\le u\le1/6\), \(T_m(u)\le3u/2\), \(F_m(u)-1\le2u\). For \(0\le u\le1/12\), the elementary bounds \(k\le2^{k-1}\) and \(k(k-1)\le3\cdot2^{k-2}\) (for \(k\ge1\) and \(k\ge2\), respectively) yield
\[
 T'_m(u)\le3/2,\quad F'_m(u)\le2,\qquad
 T''_m(u)\le27,\quad F''_m(u)\le36.
\]
Both elementary bounds follow by induction, with the second checked first at \(k=2,3\) and then using \((k+1)/(k-1)\le2\) for \(k\ge3\).

For \(|x|\le R\le2/7\), all arguments \(x^j\), \(j\ge2\), have modulus less than \(1/12\). The functions \(B,A\) are analytic even on a neighbourhood of \(|x|\le2/5\), since \((2/5)^2<1/6\) and their sums converge normally. The following nonnegative majorants follow by summing geometric series:
\[
\begin{array}{ll}
 b=\dfrac{3R^2}{4(1-R)},&a=\dfrac{R^2}{1-R},\\
 b_1=\dfrac{3R}{2(1-R)},&a_1=\dfrac{2R}{1-R},\\
 b_2=\dfrac{3}{2(1-R)^2}
       +27\left(\dfrac1{(1-R^2)^2}-1\right),&
 a_2=\dfrac{2}{(1-R)^2}
       +36\left(\dfrac1{(1-R^2)^2}-1\right).
\end{array}
\]
Here \(b,a\) bound \(|B|,|A|\); \(b_i,a_i\) bound the corresponding derivatives. For example, \(B''\) is the sum of \((j-1)x^{j-2}T'(x^j)+j x^{2j-2}T''(x^j)\). Also \(B(2/5)\le1/5\), \(A(2/5)\le4/15\), using the small-argument value bounds (rather than the derivative bounds).

For \(|x|\le R\) and \(\Re y\le U\) with \(U\ge0\), set \(S=e^{U+b}\), \(H=e^{S-1+a}\), \(q=S b_1+a_1\) and \(q_1=S(b_1^2+b_2)+a_2\). The derivative majorants used by **majorants** are
\[
\begin{array}{ll}
 M_x=H(1+Rq),&M_{xx}=H(2q+R(q^2+q_1)),\\
 M_{xy}=HS(1+R(q+b_1)),&
 M_{yy}=RH(S+S^2),\\
 M_{yyy}=RH(S+3S^2+S^3).
\end{array}
\]
For the unbounded formula these follow by explicit differentiation. For finite \(m\), the padded cycle-index polynomial has nonnegative coefficients in \(V_1=e^{y+B}\) and the higher \(V_j\). Hence taking the modulus of its derivatives at complex arguments is bounded by the corresponding derivatives at real \(R,U\); in particular only \(\Re y\), not \(|y|\), is needed. At nonnegative real \(R,U\), the nonempty-group form has nonnegative coefficients in \(x,y\), and truncation at \(m\) can only decrease each of the listed derivatives relative to the unbounded-group formula with the **same** higher inputs. The analytic input bounds above give the displayed majorants uniformly. The code rounds every quantity in these formulas upward.

## 3. Exact arithmetic and finite enclosures of analytic functions

The dyadic scale is \(Q=2^{72}\). All rigorous scalar bounds are integers representing multiples of \(1/Q\). Floor and ceiling division implement directed rounding; products, quotients and powers of nonnegative bounds use outward rounding. Integer square root gives lower and upper Euclidean norm bounds.

A **Ball(a,b,r)** is the closed complex disk of centre \((a+ib)/Q\) and radius \(r/Q\). Addition and negation are exact. For multiplication of disks with integer centres \(c,d\) and radii \(r,s\), round each product-centre coordinate downward and use radius
\[
 \left\lceil
 \frac{(|\Re c|+|\Im c|)s+(|\Re d|+|\Im d|)r+rs}{Q}
 \right\rceil+2 .
\]
The terms bound the usual disk-product error; the added two units bound the Euclidean rounding error of the two coordinates. Scaling by an exact rational is handled the same way. The modulus bounds in **upper/lower** follow from the triangle inequality and directed integer square roots. The complex exponential uses the Taylor polynomial through degree 60 and adds one radius unit. The code checks
\[
  \frac{8^{61}}{61!}\frac{62}{54}<1/Q
\]
and requires the input disk to have modulus bound at most 8, proving the omitted exponential tail bound. For positive real scalar exponential upper bounds, halve with upward rounding until the argument is at most 1, use the positive degree-34 Taylor polynomial with an upward-rounded unit covering the tail \(2/35!<1/Q\), then square back with upward rounding. The degree-34 positive polynomial gives lower bounds; reciprocal bounds handle negative arguments. These operations are sound even if all the approximate centres were supplied by an adversary.

The **Series** object computes \(t_n,f_n\) through degree 86 by the exact recurrence. The input polynomials for \(B,A\) through \(L=84\) have coefficients
\[
 [x^n]B=\frac1n\sum_{\substack{d\mid n\\d<n}}d t_d,\qquad
 [x^n]A=\frac1n\sum_{\substack{d\mid n\\d<n}}d f_d.
\]
All omitted terms have degree at least \(L+1\). By positivity, for modulus \(R\le2/7\), the tails are bounded by \((R/(2/5))^{L+1}\) times \(1/5,4/15\), respectively. In finite modes, evaluate \(F(x^j)\) by its polynomial through degree \(\lfloor L/j\rfloor\) in \(u=x^j\), with error at most
\[
  \frac13(6|u|)^{\lfloor L/j\rfloor+1}.
\]
This follows from \(F(1/6)-1\le1/3\). All polynomials are evaluated with disk Horner arithmetic.

For the single **tail mode** representing all \(m\ge M=22\), use the unbounded-class polynomials for \(B,A\). The coefficient difference from any finite \(m\ge M\) has nonnegative coefficients and first possible degree \(2(M+2)\), by the stabilization in §1 and \(j\ge2\). At \(2/5\) it is bounded by the same \(1/5,4/15\); hence add an error of \((R/(2/5))^{2(M+2)}\) times the corresponding bound. This encloses the *actual* \(B_m,A_m\), not just the unbounded inputs.

There remains the truncation in the number of groups. For the actual \(m\)-inputs, Cauchy's bound on the circle \(|v|=3\) gives
\[
 \sup_{|v|=3}|G_m(x,y,v)|
 \le \mathcal G(R,Y):=
 \exp\left(3(e^{Y+b}-1)+2\sum_{j\ge2}\frac{(3R)^j}{j}\right)
 \quad(|y|\le Y).
\]
Indeed \(|e^{y+B}-1|\le e^{Y+b}-1\) by the power series, and
\(|F_m(x^j)-1|\le2R^j\). Since \(3R<1\), the sum is bounded by its terms through 40 plus the geometric upper bound \((3R)^{41}/(41(1-3R))\). The omitted \(v\)-tail in \(H_m\) is at most \(\mathcal G/(2\cdot3^M)\), and in \(H_{m-1}\) at most \(3\mathcal G/(2\cdot3^M)\). This uses \(\sum_{k\ge m+1}3^{-k}=3^{-m}/2\) and its shifted analogue. Multiplication by \(x\), or by \(x e^{y+B}\) for the \(y\)-derivative, gives the additional errors in **psi_ball**. Consequently the tail mode's disks enclose \(\Psi_m(x,y)\) and \((\Psi_m)_y(x,y)\) simultaneously for every \(m\ge22\). No continuity in \(m\) or empirical closeness assumption is made.

## 4. Locating and validating the positive critical point

For each mode the constants **CENTERS** propose a positive \((r_0,t_0)\), and the program takes dyadically rounded radii \(e_r\ge10^{-7}\), \(e_t\ge10^{-5}\), giving \(r_\pm=r_0\pm e_r\) and \(t_\pm=t_0\pm e_t\). All these are exact rationals. The following strict checks are made for the actual \(\Psi=\Psi_m\) (uniformly for the tail mode):
\[
\begin{gathered}
  1/6<r_-<r_+<2/7,\quad t_->0,\\
  \Psi(r_-,t_0)<t_0,\qquad
  \Psi(r_+,t_0)-t_0>|\Psi_y(r_+,t_0)-1|e_t,\\
  \Psi_y(r_+,t_-)<1,\qquad \Psi_y(r_-,t_+)>1 .
\end{gathered}
\]
The first supersolution bounds the positive iteration \(y\mapsto\Psi(x,y)\) at \(r_-\), starting at zero. Because the implicit equation has a leading factor \(x\), its formal iterates converge coefficientwise to the unique solution \(T(x)\), and all coefficients of these iterates are nonnegative. Monotone convergence of their evaluated series gives convergence of \(T(r_-)\); the strict supersolution and continuity give convergence a little to the right of \(r_-\). The higher-argument functions are already analytic there by §2.

At \(r_+\), the convex function \(g(y)=\Psi(r_+,y)-y\) has its minimum on \(y\ge0\) in \((t_-,t_+)\). Indeed the checked derivative signs and positivity of \(\Psi_{xy}\) and \(\Psi_{yy}\) give \(g'(t_-)<0<g'(t_+)\). Its tangent at \(t_0\) gives the strict positive lower bound in the second check. Thus no nonnegative fixed point exists at \(r_+\).

Let \(\rho\) be the radius of \(T\). The preceding arguments imply \(r_-<\rho\le r_+\). For \(x\in[r_-,\rho)\), the relation \(T(x)=\Psi(x,T(x))\ge x e^{T(x)}\) follows from the one-group contribution \(H_m\ge e^{T+B}\). Hence \(T(x)\) remains bounded as \(x\uparrow\rho\). Its finite limit \(\tau\) is a positive fixed point at \(\rho\), so \(\rho<r_+\). On the positive interval below \(\rho\), implicit differentiation gives \((1-\Psi_y)T'=\Psi_x>0\) and \(T'>0\), hence \(\Psi_y<1\). If its limit at \((\rho,\tau)\) were strictly below 1, the analytic implicit-function theorem would give a positive solution slightly to the right of \(\rho\), again a supersolution bounding the coefficientwise positive iteration and contradicting the radius. Therefore
\[
  \tau=\Psi(\rho,\tau),\qquad \Psi_y(\rho,\tau)=1.
\]
The derivative checks and their monotonicity in \(x,y\) then imply \(t_-<\tau<t_+\). This proof of criticality does not assume the source's asymptotic theorem.

Put \(\alpha=\Psi_x(\rho,\tau)\), \(\beta=\Psi_{yy}(\rho,\tau)\), \(s=e^{\tau+B(\rho)}\). Positivity gives \(\alpha\ge\tau/\rho\). The derivative identity from §1 and \(m\ge3\) give \(\beta=1+\rho s^2H_{m-2}\ge1+\rho e^{2\tau}\). The code checks \(r_-e^{2t_-}>49/80\); hence valid positive lower bounds are \(\alpha_{\min}\le t_-/r_+\) and \(\beta_{\min}\le129/80\), with directed rounding. It also encloses \(\rho s\) in an interval \([q_-,q_+]\) from monotonicity of \(B\) and the critical bracket.

### Local two-root certificate

Write \(w=x-\rho,\ u=y-\tau,\ \Phi(x,y)=y-\Psi(x,y)\). The chosen local radii are \(d=1/5000\) (rounded down, with halving allowed) and \(h=3/50\) (rounded down). Use the derivative majorants at \(R=r_++d,\ U=t_++h\). Taylor's theorem on the straight complex line segments gives
\[
 \left|\Phi(\rho+w,\tau+u)+\alpha w+\frac{\beta u^2}2\right|
 \le M_{xx}|w|^2/2+M_{xy}|w||u|+M_{yyy}|u|^3/6.
\]
It also gives
\[
 |\Phi(\rho+w,\tau+u)+\beta u^2/2|
 \le M_x|w|+M_{yyy}|u|^3/6 .
\]
The code checks
\[
 \beta_{\min}h^2/2>M_xd+M_{yyy}h^3/6.
\]
Rouché's theorem on \(|u|=h\) proves that for every \(|w|\le d\) the equation has exactly two roots in the local \(y\)-disk, counted with multiplicity, and no boundary root.

To exclude every other critical point in these disks, use
\[
 |\Phi_y(\rho+w,\tau+u)+\beta u|
       \le M_{xy}|w|+M_{yyy}|u|^2/2 .
\]
If \(\Phi_y=0\) then \(|u|\le C|w|\), where \(C\) is an upward bound for \(M_{xy}/(\beta_{\min}-M_{yyy}h/2)\). The denominator is checked positive. If also \(\Phi=0\) and \(w\ne0\), the first Taylor bound forces
\[
 \alpha\le d\big(M_{yy} C^2/2+M_{xx}/2+M_{xy}C+M_{yyy}C^3d/6\big).
\]
The program checks that this right-hand side is strictly smaller than \(\alpha_{\min}\). For \(w=0\), the derivative bound implies \(u=0\). Thus the sole double root is the actual critical point; both roots are simple away from it.

A final check is
\[
 \alpha_{\min}-M_{xx}d-M_{xy}h>0.
\]
It implies \(\Re\Psi_x(x,y)>0\) throughout the local disks. For \(x\) in the upper half of the local \(x\)-disk and real \(y\) in the \(y\)-disk, integrate \(\Psi_x\) vertically from the real axis: \(\Im\Psi(x,y)>0\), so no root can be real. There is exactly one root with positive imaginary part. To see this, for real \(x<\rho\) sufficiently close to \(\rho\), the function \(\Psi(x,y)-y\) has opposite signs at \(y=\tau\) and at both real disk endpoints (strict convexity and the Rouché bound). Its two simple real roots have implicit \(x\)-derivatives of opposite signs, positive at the lower root. Moving \(x\) slightly upward thus gives one root of each imaginary sign. The number of roots of each sign cannot change in the connected upper half-disk: no root is real or on the boundary and all are simple. The unique positive-imaginary root is analytic there by the implicit-function theorem. It is the continuation of the original series \(T\), whose limit is \(\tau\) and whose derivative is positive on the real interval below \(\rho\).

For real \(x>\rho\) in the local disk, the roots are also nonreal (strict convexity and strict increase in \(x\) for the positive real \(y\) in the local disk). Their conjugate pair is simple. The upper branch extends analytically to the cut from above with positive imaginary part. The lower branch is its conjugate. These facts give the correct sign choice without any numerical branch-label assumption near the double root.

## 5. Validated disks away from the critical point and complete gluing

The routine **root_disk** proves the following elementary inclusion. For exact proposed centres \(x_c,y_c\), an \(x\)-disk of radius \(\delta\), and proposed \(y\)-disk radii \(0<r_i<r_o\), suppose rigorous bounds
\[
 e\ge|\Phi(x_c,y_c)|,\quad b_0\le|\Phi_y(x_c,y_c)|,\quad b_0>0
\]
are available from the disk arithmetic. Use \(M_x\) on the \(x\)-disk with \(y=y_c\), and \(M_{xy},M_{yy}\) on the product of the \(x\)-disk and outer \(y\)-disk. For either \(r=r_i,r_o\), the test is
\[
 e+M_x\delta+M_{xy}\delta r+M_{yy}r^2/2<b_0r.
\]
For each \(x\) in the \(x\)-disk, on the \(y\)-circle \(|y-y_c|=r\), the left side bounds the error relative to the linear function \(\Phi_y(x_c,y_c)(y-y_c)\). Rouché therefore gives exactly one root in **each** disk, necessarily the same simple root. It depends holomorphically on \(x\) in the open \(x\)-disk, and the inner disk bounds its value. This proves an inclusion for the entire parameter disk, not a check only at a sampled point. All these statements are uniform across the tail modes because the point and derivative enclosures and the majorants are uniform.

The program chooses \(R\) as the downward dyadic product of \(r_0\) and \(21/20\); it checks \(R>r_++d\). It recursively subdivides the rectangle \([-R,R]\times[0,R]\) into four closed dyadic rectangles. At every subdivision the children cover their parent. A cell is discarded only if its minimum squared distance to zero is strictly greater than \(R^2\). Thus every point of the closed upper half-disk remains covered. There are two types of retained cells:

* A local cell has maximum squared distance to \((r_0,0)\) strictly below \((d-e_r-4/Q)^2\); the whole cell is inside the actual local disk of §4, with a strict margin.
* Every other retained cell passes **root_disk** with \(x_c\) the cell centre and \(\delta\) a rigorous upper bound on the maximum corner distance, increased by \(2/Q\). Thus its entire closed cell is strictly inside a validated \(x\)-disk. The floating-point Newton proposal is converted to an exact dyadic \(y_c\) before checking. Unaccepted cells are subdivided, and a depth over 24 is an error.

The routine also checks that every retained cell on the real axis meeting \([r_-,r_+]\) is local, so the double root is covered only by its appropriate local model. It checks that a nonlocal cell contains zero on the real axis. At \(x=0\) the equation is \(y=0\), so the validated branch through that cell is the original power series near zero.

It is essential to prove agreement of the validated roots; disjoint samplewise Rouché tests alone would not establish a single analytic branch. **glue** builds, for each vertical and horizontal coordinate, the lists of retained cell edges of opposite orientation on that coordinate. The intervals in either list have disjoint interiors, since the quadtree cell interiors are disjoint. A two-pointer sweep of the sorted lists examines every overlap of positive length, including one large edge adjacent to many smaller edges. The following exact tests establish root agreement at the midpoint of each shared edge:

1. For two nonlocal cells, if one inner \(y\)-disk is strictly contained in the other's outer \(y\)-disk, their unique roots agree at that point. Otherwise a separately validated point disk (**anchor**, same Rouché test with \(\delta=0\)) must have its inner disk strictly inside both outer \(y\)-disks. Uniqueness again proves agreement.
2. For two local cells use the same local branch.
3. For a local/nonlocal edge, the program checks that the midpoint lies at positive imaginary \(x\) inside the actual local disk. It requires either that the nonlocal inner disk lies in the actual critical \(y\)-disk and strictly above the real axis, or a separately validated point disk with these properties inside the nonlocal outer disk. The uniqueness of the positive-imaginary local root proves agreement.

The Euclidean distances in these tests are upward-rounded integer-square-root bounds. For two nonlocal cells, the two open parameter disks have a convex, hence connected, overlap, and both roots are holomorphic and simple there. Their equality at the midpoint and local uniqueness imply equality of the germs, then equality throughout the overlap by the identity theorem. For local/nonlocal cells the same argument applies to the intersection of the nonlocal parameter disk and the upper half of the local disk, again convex. Therefore the piecewise-defined functions agree near all shared positive-length edges inside the upper half-disk. At any vertex inside that half-disk, the incident rectangles form an edge-connected fan locally: all quadrants are retained (discarded rectangles lie strictly outside the disk), and a sufficiently small neighbourhood meets only incident rectangles. Agreement along their edges implies agreement of all their germs at the vertex. Thus the finite covering patches into one holomorphic function on the open upper half-disk. This reasoning uses only the accepted covering and edge tests, not the numerical locations of the Newton branches. It also gives upper-side boundary values at all real points except the double root, where §4 gives the bounded limit.

By the origin argument and the identity theorem this function agrees with \(T\) on the upper part of its original convergence disk. Extend to the lower half by conjugation. To verify analytic agreement across the negative real axis outside that disk, each nonlocal real-axis cell with negative left endpoint checks
\[
 2|\Im y_c|+r_i<r_o.
\]
At real \(x\) the equation has real coefficients; this condition puts the conjugate of the inner root in the outer disk, hence that root is real by uniqueness. The upper and lower branches therefore agree analytically across that axis. Across the positive real interval below \(\rho\) they agree with the original series. We have obtained analytic continuation of \(T\), and hence of \(F=e^{T+B}\), on the disk of radius \(R\) slit along \([\rho,R)\), with bounded upper and lower boundary values away from its outer endpoint. Near the critical point the local root model gives boundedness. The actual local upper half-disk lies inside the outer disk, and the continuation agrees with the local branch throughout that half-disk by the identity theorem.

## 6. Positive jump on the entire cut

For real \(x>\rho\), write the upper value as \(T(x+i0)=u+iv\). Since \(B(x)\) is real,
\[
 \Im(T-2xF)=v(1-2p),\qquad
 \Im(3xF-T)=v(3p-1),\qquad
 p=x e^{u+B(x)}\frac{\sin v}{v}.
\]
It suffices that \(v>0\) and \(1/3<p<1/2\). We verify this over the entire cut, not only near the critical point.

Locally (\(\rho<x\le\rho+d\)), the validated branch gives \(v>0,\ |u-\tau|<h,\ |v|<h\). Since \(0<h<1\), the elementary Taylor inequalities \(1-v^2/6\le\sin v/v\le1\) hold. Monotonicity of \(B\) and its derivative bound give
\[
 q_- e^{-h}(1-h^2/6)\le p
 \le q_+(1+d/r_-)e^{h+b_1d}.
\]
The local critical routine explicitly checks these lower/upper bounds against \(1/3,1/2\), with outward rounding. Thus the jump has the required sign immediately to the right of \(\rho\).

For the remaining real cut, set \(x_* = r_0+(d-e_r-4/Q)\). It is inside the actual local disk, to the right of the entire critical bracket. No local cell intersects \([x_*,R]\), by the strict maximum-distance condition. On each nonlocal cell whose real edge intersects this interval, restrict the edge to the intersection \([l,h_x]\). The inner \(y\)-disk gives \(u\in[a-r_i,a+r_i]\), \(v\in[b-r_i,b+r_i]\) (in unscaled real units). **cut_bounds** requires \(0<v_{\min}=b-r_i\le v\le v_{\max}=b+r_i<1\) and checks the rigorous bounds
\[
 p_{\min}=l\,e^{a-r_i+B_{\rm low}(l)}(1-v_{\max}^2/6)>1/3,\quad
 p_{\max}=h_x\,e^{a+r_i+B_{\rm up}(h_x)}<1/2 .
\]
These enclose the entire interval, using monotonicity of the actual \(B\). Both jumps are therefore at least
\[
 J_{\rm cell}=v_{\min}\min(1-2p_{\max},\,3p_{\min}-1)>0.
\]

For each mode take \(c_a=r_0+\lfloor Q/500\rfloor/Q\), \(c_b=r_0+\lfloor Q/250\rfloor/Q\) and \(J=\lceil Q/1000\rceil/Q\). The program checks \(x_*<c_a<c_b<R\); whenever a real cut cell meets \([c_a,c_b]\) it checks \(J_{\rm cell}\ge J\). Hence both jumps are positive everywhere on \((\rho,R)\) and at least \(J\) on the fixed positive-length interval \([c_a,c_b]\).

## 7. Exact all-large-order bound

Let \(D_1=T-2xF\), \(D_2=3xF-T\). By the covering, every point of the upper outer semicircle is in a retained nonlocal cell: the code checks the maximum distance of every local cell is strictly less than \(R\). Let \(Y\) be the maximum upward bound \(|y_c|+r_i\) over all nonlocal cells. The entire outer circle, on each side of the slit, has \(|T|\le Y\); \(|F|\le e^{Y+B(R)}\) by positivity of the analytic input. Both \(D_j\) are bounded there by the outward-rounded
\[
 M=Y+3R e^{Y+b(R)} .
\]
For \(n\ge1\), deform the coefficient contour to this circle and the two banks of the cut. The critical-point neighbourhood contributes zero in the limiting contour, because the local branch is bounded and \(\rho>0\). The upper and lower banks give conjugate values with opposite orientation. The contour identity is
\[
 [x^n]D_j = \frac1\pi\int_\rho^R
           \Im D_j(x+i0)x^{-n-1}\,dx+E_j,\qquad
 |E_j|\le M R^{-n}.
\]
The outer-circle integral is understood as a limit avoiding its intersection with the cut; the validated cells give bounded values there from both sides. One can equivalently integrate on circles of radius tending to \(R\) from below and then take the limit, using the boundedness on the nonlocal covering and local critical disk. On the upper bank the positive contour direction is from \(\rho\) to \(R\), giving the displayed positive sign. The jump lower bounds imply
\[
 [x^n]D_j\ \ge\ \frac{J(c_b-c_a)}{\pi c_b^{n+1}}-\frac{M}{R^n}
 \ >\ 0
\]
whenever
\[
       J(c_b-c_a)R^n>4M c_b^{n+1}.
\]
The last sufficient inequality uses only \(\pi<4\). **threshold** checks this by exact integer powers of the dyadic numerators (the scaling powers cancel); once strict it stays strict at every larger \(n\) because \(R>c_b\). It returns the first successful \(n\) for the chosen bound.

The author run returned \(N_3=427\), \(N_m=429\) for \(4\le m\le21\), and \(N_{\ge22}=429\) for the uniform tail. The main routine requires \(\max N\le429\). These checks prove \([x^n]D_1,[x^n]D_2>0\) for **every** \(n\ge429\) and **every** integer \(m\ge3\).

## 8. Finite remainder and run summary

The **finite_checks** routine computes the integer coefficients through 429 inclusive. For each \(m=3,\dots,21\) it requires
\[
 \min_{12\le n\le429}(t_n^{(m)}-2f_{n-1}^{(m)})>0,\quad
 \min_{1\le n\le429}(3f_{n-1}^{(m)}-t_n^{(m)})>0.
\]
For every \(m\ge22\) it uses the stronger pair of finite envelope tests
\[
 \min_{12\le n\le429}(t_n^{(22)}-2 f_{n-1}^{(\infty)})>0,\quad
 \min_{1\le n\le429}(3 f_{n-1}^{(22)}-t_n^{(\infty)})>0,
\]
which suffice by the nested classes in §1. The checks are strictly positive. The exact author-run summary is:

| Colour mode | Contour cutoff | Minimum finite lower margin | Minimum finite upper margin |
| --- | ---: | ---: | ---: |
| 3 | 427 | 1192 | 2 |
| 4 | 429 | 4611 | 2 |
| 5 | 429 | 5561 | 2 |
| 6 | 429 | 5807 | 2 |
| 7 | 429 | 5873 | 2 |
| 8 | 429 | 5890 | 2 |
| 9 | 429 | 5895 | 2 |
| 10 | 429 | 5896 | 2 |
| 11–21 (each) | 429 | 5897 | 2 |
| All \(m\ge22\) (envelope) | 429 | 5897 | 2 |

The final line was:

    PASS: all finite checks through 429 and all larger orders; every integer m>=3

This proves the two coefficient inequalities at all required indices and closes the original mathematical residual of Conjecture 4.2. It leaves the optional stronger global ratio-monotonicity and combinatorial-injection questions open.

## Review checklist and scope

The proof is computer-assisted, not just empirical and not fully Lean-formalized. In particular, independent reviewers should check (1) the precise source equivalence and multiset recurrences, (2) dyadic disk and tail arithmetic including the simultaneous \(m\ge22\) enclosures, (3) the critical and noncritical Rouché implications and gluing across a finite covering, (4) the sign and orientation of the slit-contour integral, and (5) rerun the pinned code with assertions enabled and check the finite envelope argument. A successful rerun alone is not a substitute for mathematical review of these implications. The source arXiv record and its indexed §2 / p.16 text were checked; direct full-PDF retrieval was unavailable in the author's environment. Targeted searches on 2026-12-13 for the title, arXiv identifier, and a proof of Conjecture 4.2 returned the source and its mirrors, not a prior solution. This is a preliminary source/priority search, not an independent literature-clearance decision. The original problem was already internally verified in the repository before this invocation. This alternate proof must never be counted as a separate original, even if independently accepted.
