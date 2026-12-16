# Large-occurrence asymptotics of the fixed-321-occurrence amplitudes

Agent 22, 2026-12-01. New mathematical companion to the [arc-defect theorem](arc-defect-theorem-agent14.md) and [exponential-rate theorem](corrected-factorial-amplitude-agent14.md). Independent reviews and external priority adjudication pending. No new verified-original-problem count asserted.

## Main theorem

Write \(a_r(n)=|\{\pi\in S_n:\operatorname{occ}_{321}(\pi)=r\}|\), \(C_n=\binom{2n}{n}/(n+1)\), and let \(L_r\) be the Laurent polynomial from the arc-defect theorem, so \(F_r(x)=L_r(C(x))\). Set
\[
B_r=L_r(2)=F_r(1/4),\qquad \gamma_r=L'_r(2)
   =\lim_{n\to\infty}a_r(n)/C_n .
\]
There exist \(\lambda>0,\beta>0,D>0,E\in\mathbb R\) and \(0<\lambda_1<\lambda\) such that, as \(r\to\infty\),
\[
\boxed{B_r=\beta\lambda^r+O(\lambda_1^r),\qquad
\gamma_r=(Dr+E)\lambda^r+O(\lambda_1^r).}
\]
In particular the amplitude has an additional linear factor, not merely a constant times an exponential. The exponential constant has the exact Perron-root characterization below and the certified strict interval
\[
\boxed{3.1902=\frac{15951}{5000}<\lambda<
\frac{10000}{3133}<3.191829.}
\]
The two limits in this theorem are sequential: first the fixed-\(r\) large-\(n\) amplitude, then large \(r\). No uniform joint \(n,r\) asymptotic is asserted.

This advances beyond the prior exponential-rate existence theorem, which is not sufficient to conclude an asymptotic equivalent or a polynomial prefactor. The proof uses a uniformly contracting marked-cluster transfer, then an analytic compact operator and a simple Perron pole whose Catalan-variable derivative produces the double pole.

## 1. Scan and cluster conventions

We use the exact finite decomposition established in Agent14's arc-defect manuscript. Here are the facts needed and their reasons. Draw arcs between position and value of each nonfixed permutation entry, scanning indices in increasing order. Upper and lower queues have common height \(h\) before a step. There are five step types: up (open both), down (close both), two horizontal types (close and reopen one queue), and a fixed point. Each opening goes to the back, and a closure chooses any queue member. These histories starting and ending at height zero are in bijection with permutations, as each position and value endpoint is paired exactly once.

Closing an arc of span \(d\) with \(q\) older active starts has cost \(q(q+d)\): for an upper arc from position \(p\) to value \(v>p\), exactly \(q\) earlier entries are greater than \(v\), and exactly \(q+v-p\) later entries are smaller. Thus the product counts all 321 occurrences with this middle entry; the lower-arc case follows by inversion. A fixed point at height \(h\) has cost \(h^2\). The sum of costs is the occurrence statistic. Mark precisely arcs with \(q>0\). Their closed integer intervals have length \(d+1\le q(q+d)\). Positive-height fixed points are singleton defect intervals. Partition into overlap-connected clusters (touching at a common index, not merely adjacent).

Let \(K_j(a,b,\ell)\) count local cluster histories of cost \(j\), length \(\ell\), entering and leaving heights \(a,b\), starting with unmarked placeholders and ending with no active mark. The cluster histories are determined by step types, marked openings and closure ranks, and unmarked arcs always close FIFO at zero cost. A marked arc has an older arc still open at its closure, hence that older arc survives its entire interval; this implies positive entering and leaving heights for the cluster. Also \(a,b,\ell\le j\). In fact every height before, during or after the interval of a bad arc is at most \(q+d\): older starts that close during the interval use distinct endpoints, and younger starts use distinct opening indices within the interval; counting these together bounds the queue length by \(q+d\). For the initial height one can instead note that at most \(d\) older starts disappear between immediately before opening and closure, so \(a\le q+d\). For the final height, immediately before closure the number of younger starts is at most \(d-1\); immediately after there is at most one new start, so \(b\le q+d\). A positive fixed point costs \(h^2\ge h\). Each boundary of a cluster meets such an interval, establishing \(a,b\le j\). The length bound follows by union of intervals. Thus every coefficient in the following cluster kernel is a finite sum.

Set \(x(z)=(z-1)/z^2\), and define the analytic candidate kernel
\[
 K_{a,b}(z,y)=\sum_{j,\ell\ge1}K_j(a,b,\ell)x(z)^\ell y^j,\qquad a,b\ge1 .
\]
The zero-cost Green polynomials (all closures FIFO, fixed points only at zero) are
\[
 G_{a,b}(z)=z(z-1)^{|a-b|}\sum_{k=0}^{2\min(a,b)}(z-1)^k.
\]
Indeed the canonical Motzkin excursions at positive level have generating function \(C^2\) by their first-return recurrence; at zero they have generating function \(C\). Splitting any canonical path at its first and last visit to its minimum gives \(z(z-1)^{a+b}+z^2\sum_{m=1}^{\min(a,b)}(z-1)^{a+b-2m}\), equal to the displayed polynomial. In particular
\[
G_{a,b}(2)=2(2\min(a,b)+1),\qquad
G'_{a,b}(2)=G_{a,b}(2)(\max(a,b)+1/2).
\]
The cluster decomposition counts every permutation once: maximal overlapping intervals are unique; canonical gaps, including empty gaps, and local cluster histories can be concatenated whenever heights agree. No unknown ages of unmarked placeholders are needed since FIFO cost is zero. Consequently, as a formal power series in \(y\),
\[
 \mathcal F(z,y):=\sum_{r\ge0} L_r(z)y^r
 =z+u(z,y)(I-T(z,y))^{-1}v(z),
 \tag{1}
\]
where \(T=GK\) on indices \(a,b\ge1\), \(u_c=\sum_a G_{0,a}K_{a,c}\), and \(v_c=G_{c,0}\). This is initially the geometric series for ordered sequences of clusters. At each total cost only finitely many clusters/heights occur.

## 2. A uniformly analytic cluster kernel

The key estimate avoids any exponential bound from counting unrestricted permutations. Let \(\eta=2/5\). Charge a factor \(\eta\) when a mark is opened and a factor \(\eta\) at each subsequent step at which it was active before the step, including its closure. At closure add the residual factor
\[
 \eta^{q(q+d)-(d+1)}
 =\eta^{(q-1)d+q^2-1}\le\eta^{q^2-1}.
\]
Thus the full product is exactly the occurrence weight, while the inequality permits a uniform row-sum majorant for the active-history transfer. A marked closure has rank at least one, and ranks of distinct queue members are distinct, so the sum of residual factors over all marked choices in one queue is at most
\[
 E_0=\sum_{q\ge1}\eta^{q^2-1}
 \le(1-\eta^3)^{-1}<11/10 .
\]
The inequality follows from \(q^2-1\ge3(q-1)\) for \(q\ge1\). There is at most one unmarked closure choice (FIFO). Thus the closure-choice weight of a queue with active marks is at most \(21/10\), and of a queue without marks at most 1. Opening a new arc has total unmarked/marked choice weight at most \(1+\eta=7/5\).

First take length weight \(x=1/4\). With exactly one active mark before a step, one queue has closure weight at most \(21/10\), the other at most 1. The sum of outgoing weighted step choices is at most
\[
 \frac{\eta}{4}
 \left((1+\eta)^2+\frac{21}{10}
       +\frac{31}{10}(1+\eta)+\eta\right)
 =\frac{22}{25}.
\]
The four terms are up, down, both horizontal types, and positive fixed point. With at least two active marks, both closure weights can be bounded by \(21/10\), and the factor for existing marks by \(\eta^2\). The analogous bound is
\[
 \frac{\eta^2}{4}
 \left((1+\eta)^2+(21/10)^2
      +2(21/10)(1+\eta)+\eta\right)
 =0.506<22/25.
\]
These estimates allow even impossible marked histories; they only enlarge the row sum. Active states necessarily have positive height, hence fixed-point factor at most \(\eta\). At the initial step with no active marks, a cluster can start by opening at least one mark on an up step, by a marked opening on a horizontal step, or by a singleton positive fixed point. Their combined row weight is at most
\[
 \frac{(1+\eta)^2-1+2\eta+\eta}{4}=\frac{27}{50}.
\]
Each longer cluster has active marks before every subsequent step (if there are none after a step, the overlap cluster ends). Therefore the total weight of length-\(\ell\) clusters entering any fixed height is at most \((27/50)(22/25)^{\ell-1}\).

This argument remains valid for complex variables satisfying \(|x(z)|\le21/80=(21/20)/4\), \(|y|\le\eta\), by taking absolute values. Initial bound becomes \(0.567\), active bound \(0.924\), and their geometric sum is less than 8. In particular
\[
 \sum_{b,j,\ell}K_j(a,b,\ell)|x(z)|^\ell\eta^j\le8
 \quad\text{uniformly in }a .
 \tag{2}
\]
It is important that this bounds **single clusters**, not all sequences of clusters; the latter diverge at the Perron threshold below.

Fix any \(Y<\eta\), put \(\theta=Y/\eta<1\), and choose \(\delta>0\) so \(e^\delta\sqrt\theta<1\). Since \(j\ge\max(a,b)\ge(a+b)/2\), (2) implies
\[
 \sum_b |K_{a,b}(z,y)|e^{\delta b}\le8\theta^{a/2}
 \quad (|y|\le Y).
 \tag{3}
\]
Shrink the complex neighborhood of \(z=2\) to ensure \(|z-1|\le e^{\delta/2}\) and \(|x(z)|\le21/80\). All kernel series are normally convergent there (take slightly larger compact bounds where needed). On the Banach space \(X_\delta\) of complex sequences with norm \(\|f\|=\sup_{a\ge1}e^{-\delta a}|f_a|\), write
\[
 Tf=\sum_{b\ge1}g_b(z)\,k_b(z,y)f,
\]
where \(g_b=(G_{a,b})_{a\ge1}\) and \(k_b\) is row \(b\) of \(K\). The polynomial formula gives
\[
 \|g_b\|\le M(2b+1)e^{\delta b/2},\qquad
 \|k_b\|\le8\theta^{b/2}.
\]
Their products are summable. Hence \(T\) is a norm-convergent sum of rank-one operators, compact and jointly analytic in \(z,y\). Similarly \(u\) is a bounded analytic functional on \(X_\delta\), since \(|G_{0,a}(z)|\le M e^{\delta a/2}\) and (3) applies; \(v\) is a bounded analytic vector. This establishes analytic meaning of (1) near \(y=0\) and analytic continuation wherever the inverse exists. Normal convergence of the row sums in (3) also justifies termwise derivatives.

## 3. Unique simple Perron singularity

At \(z=2\), \(G_{a,b}(2)\le4b+2\) and \(G_{a,b}(2)\to4b+2\) as \(a\to\infty\). The same summable rank-one representation shows \(T(2,y)\) maps \(X_\delta\) into the Banach space \(c\) of convergent sequences with ordinary sup norm, for \(|y|\le Y\). Its restriction to \(c\) is compact. Its nonzero eigenvalues and generalized eigenspaces on \(c\) and \(X_\delta\) coincide: if \((T-\mu I)^k f=0\), \(\mu\ne0\), expansion expresses \(f\) as a linear combination of \(T^j f\), \(j\ge1\), all in \(c\). Compactness ensures that all nonzero spectral points are such eigenvalues.

For real \(0<y<\eta\), the singleton fixed defect at height \(b\) gives \(K_{b,b}(2,y)\ge y^{b^2}/4\). Thus every entry of \(T(2,y)\) is positive, and any nonzero nonnegative \(f\in c\) maps to a sequence bounded below by a strictly positive constant: choose an index \(b\) with \(f_b>0\) and use \(G_{a,b}(2)\ge6\) for \(a,b\ge1\). The cone of nonnegative sequences in \(c\) has interior precisely those bounded below by a positive constant. The compact strongly-positive version of the Krein–Rutman/Perron–Frobenius theorem therefore applies: the spectral radius \(s(y)>0\) is a simple positive eigenvalue, with strictly positive eigenvector and positive dual eigenfunctional, and every other eigenvalue has strictly smaller modulus. The dual eigenfunctional is strictly positive on any nonzero nonnegative sequence, since applying \(T\) sends it into the cone interior. The same eigenvalue is algebraically simple on \(X_\delta\).

The radius is continuous and locally analytic for \(y>0\), by isolation and simplicity of the eigenvalue (standard analytic Riesz-projection perturbation); \(s(y)\to0\) as \(y\to0\) by the norm bound. Coefficient positivity and all costs at least one give \(T(2,y_2)\ge(y_2/y_1)T(2,y_1)\) if \(0<y_1<y_2<\eta\). Apply this to the Perron vector at \(y_1\) and the dual eigenfunctional at \(y_2\) to conclude \(s(y_2)\ge(y_2/y_1)s(y_1)>s(y_1)\).

There is a crossing before \(\eta\) even without a numerical computation. Restrict to heights 1 and 2, costs 1 and 2. Cost one gives the fixed defect at height one. For each of the four entering/leaving pairs \(a,b\in\{1,2\}\) there are two cost-two length-two cluster histories: open one marked arc (up if \(a=1\), horizontal if \(a=2\)), and close it next step at rank one (down if \(b=1\), horizontal if \(b=2\)); choose the upper or lower queue. Thus the restricted matrix \(G K\) has minimum row sum at least \(3y/2+3y^2\), exceeding one at \(y=39/100\). Positivity gives \(s(39/100)>1\). It follows there is a unique \(y_*\in(0,39/100)\) satisfying
\[
 s(y_*)=1,\qquad \lambda=1/y_* .
 \tag{4}
\]

For complex \(|y|<y_*\), \(|T(2,y)^n f|\le T(2,|y|)^n|f|\), so its spectral radius is less than one and the inverse exists. On \(|y|=y_*\), suppose \(T(2,y)f=f\), \(f\ne0\). Then \(f\in c\) and \(|f|\le T(2,y_*)|f|\). Applying the strictly positive Perron dual functional forces equality throughout, and \(|f|\) is the positive Perron vector up to scale. Equality in the triangle inequality in each row forces every nonzero summand to have the phase of that row of \(f\). In particular row 1 contains the positive cost-one term proportional to \(y f_1\) (singleton height-one defect); since \(f_1\ne0\), this forces \(y/y_*=1\). Hence \(y_*\) is the only possible singularity on that circle.

## 4. Pole order and coefficient asymptotic

Analytic perturbation of the simple isolated eigenvalue near \((2,y_*)\) gives an analytic eigenvalue \(\mu(z,y)\), \(\mu(2,y_*)=1\), and rank-one spectral projection \(P(z,y)\). On the complementary invariant subspace the inverse of \(I-T\) is analytic near this point, so
\[
 \mathcal F(z,y)=\frac{A(z,y)}{1-\mu(z,y)}+H(z,y),\qquad
 A=uPv,
 \tag{5}
\]
with \(A,H\) analytic. For clarity, this standard local decomposition follows by integrating the resolvent around a small circle enclosing the isolated simple eigenvalue; its rank remains one, and the complementary resolvent is analytic by invertibility. It applies to the jointly analytic compact operator just proved, not to a formal infinite determinant.

At the positive point, normalize the right Perron vector \(f_*\) and left functional \(\ell_c\) by \(\ell_c(f_*)=1\). Extend the latter to \(X_\delta\) by \(\ell(f)=\ell_c(T(2,y_*)f)\). It is a left eigenfunctional, agrees with \(\ell_c\) on \(c\), and is strictly positive on every nonzero nonnegative vector of \(X_\delta\), by the same uniform lower bound using a positive coordinate. Thus \(P f=f_*\ell(f)\) at this point, and \(A_*=(u f_*)\ell(v)>0\).

Differentiating the eigenvector equation yields \(\mu_y=\ell(T_y f_*)>0\) at \((2,y_*)\): termwise \(T_y\ge T/y_*\). Also \(x'(2)=0\), so \(K_z(2,y_*)=0\); every entry of \(G_z(2)\) is strictly positive. Consequently \(T_z=G_z K\) has strictly positive entries and \(\mu_z=\ell(T_z f_*)>0\). The use of \(X_\delta\) is essential here: \(G_z(2)\) can grow linearly in the first height, and it need not map bounded sequences to bounded ones. Estimate (3) and joint analyticity already place \(T_z f_*\) in \(X_\delta\).

Now \(B(y)=\mathcal F(2,y)\) has a simple pole, whose coefficient in the normalized form \((1-y/y_*)^{-1}\) is
\[
 \beta=\frac{A_*}{y_*\mu_y}>0 .
\]
On the other hand \(\Gamma(y)=\partial_z\mathcal F(2,y)=\sum_r\gamma_r y^r\) has a double pole by (5), since
\[
 \partial_z\frac{A}{1-\mu}
 =\frac{A_z}{1-\mu}+\frac{A\mu_z}{(1-\mu)^2},\qquad
 D=\frac{A_*\mu_z}{(y_*\mu_y)^2}>0 .
\]
There are no other singularities on the circle by Section 3, and local invertibility away from \(y_*\), compactness of the circle, and (5) give meromorphic continuation to a disk of radius strictly larger than \(y_*\), with no other poles in a sufficiently small enlargement. Subtract the principal parts and apply Cauchy's coefficient bound on a circle of radius \(R>y_*\) within this enlargement. The coefficients of the simple and double poles are respectively \(y_*^{-r}\) and \((r+1)y_*^{-r}\). This proves the claimed theorem with \(\lambda_1=1/R<\lambda\), absorbing the simple-pole coefficient for \(\Gamma\) into \(E\). In particular the ratio \(\gamma_r/(r B_r)\) tends to the strictly positive \(\mu_z/(y_*\mu_y)\).

## 5. Certified numerical bracket

The [reproduction script](../sims/amplitude-growth-certificate-agent22.py) checks the following two bounds by exact integer arithmetic. A floating-point solver proposes a vector for the upper certificate; no numerical eigenvalue or solver residual is trusted in verification.

### Lower bound via truncated exact cluster kernel

Retain costs at most 12 and heights \(1,\ldots,12\); they are sufficient because \(a,b\le j\). Let \(T_{12}=G K_{\le12}\) be the finite nonnegative matrix. At \(y_L=5000/15951\), the explicit positive integer vector in the script satisfies \(T_{12}(y_L)v>v\) coordinatewise. The verification multiplies by the common denominator \(4^{12}15951^{12}\), and checks all 12 strict inequalities, using the existing exact cluster enumeration. Therefore its Perron radius exceeds one. Since truncation gives a suboperator of the full positive transfer, \(s(y_L)>1\), whence \(y_L>y_*\) and \(\lambda>15951/5000\).

### Upper bound via finite-age superharmonic potential

For an arc closing at height \(h\), rank \(q\), span \(d\), the \(h-q-1\) younger starts all opened strictly after this arc and before closure, so \(h-q-1\le d-1\); hence \(q(q+d)\ge qh\). To improve the bound at small heights, retain exact ages \(0,\ldots,L-1\) immediately after the previous step, and treat older arcs as age at least \(L\). The next span is at least age+1. The exact cost is bounded below by
\[
 c_{\rm min}=q\max(h,q+\operatorname{age}_{\rm min}+1).
\]
The oldest age is never needed (rank zero permanently until closure). Therefore a state at height \(h\le H\) consists of two subsets of recent ages of the nonoldest arcs, each of cardinality less than \(h\) (at zero both empty). Older members are implicit; all ranks are still individually counted. Sort the two masks to quotient by upper/lower symmetry, retaining the multiplicities of every step. After a FIFO deletion, if the new oldest is recent, drop that age from the mask. Age advance and openings are deterministic. For every true scan, this gives its exact masked state and a cost lower bound for each transition.

At height \(h>H\) use a height-only potential. Put \(y_U=3133/10000\), \(H=9,L=8\) and
\[
 \epsilon=\frac{8y_U^{H+1}}{(1-y_U)^2},\qquad
 p_h=\frac{1-\epsilon y_U^{h-H}}{1-\epsilon}\quad(h\ge H).
\]
The script checks \(0<\epsilon<1\) and \(y_U^{H+1}\le1/8\). Thus \(p_H=1\) and \(p_h\) increases to \(M=(1-\epsilon)^{-1}\). At high height, each queue's total closure weight is at most \(S_h=\sum_{q=0}^{h-1}y_U^{qh}\le(1-y_U^h)^{-1}\). Hence the sum of outgoing weighted potentials is at most
\[
 p_{h+1}+S_h^2p_{h-1}+(2S_h+y_U^{h^2})p_h .
\]
For \(h=H+1\), this uses the boundary inequality that every finite state at height \(H\) has potential at most 1. To prove this bound is at most \(4p_h\), observe that
\[
 2p_h-p_{h-1}-p_{h+1}
 =M\epsilon y_U^{h-H-1}(1-y_U)^2=8M y_U^h .
\]
The extra terms beyond the canonical weights \(1,1,2\) are at most \(M[(S_h^2-1)+2(S_h-1)+y_U^{h^2}]\). Write \(t=y_U^h\le1/8\); since \(h\ge2\), \(y_U^{h^2}\le t^2\), and the bracket is at most \(t[(2-t)/(1-t)^2+2/(1-t)+t]<8t\). This proves the high-height superharmonic inequality.

For each of the 138741 finite masked states at \(h\le H\), the script constructs a positive rational potential \(p_s\) (integer numerator, denominator \(10^{10}\)). It verifies every boundary inequality \(p_s\le1\) at height \(H\), and every strict finite inequality
\[
 4p_s>\sum_{s\to t} y_U^{c_{\min}(s,t)}p_t ,
 \tag{6}
\]
using \(p_{H+1}\) on an up step from height \(H\). Fixed points use their exact cost \(h^2\); a down step uses the sum of the two lower bounds. Distinct closures that share a masked target are counted with multiplicity. For verification, all inequalities are multiplied by a common integer power of 10000 and the denominator of \(p_{H+1}\). The solver's only role is to propose the integer numerators; strict integer tests certify them.

Pull these potentials back to the full true-age scan states and give each transition its true occurrence weight times \(1/4\). Because \(0<y_U<1\) and true costs dominate lower costs, the exact nonnegative transfer \(Q\) satisfies \(p-Qp\ge \alpha e_0\) for some \(\alpha>0\), where \(e_0\) indicates the unique empty-queue state. This uses (6) at height zero and the nonnegative inequalities everywhere else. Telescoping gives \(\sum_{n=0}^N Q^n e_0\le p/\alpha\) for every \(N\) (all terms nonnegative). Evaluate at the empty state: the left side counts permutations with length weight \(1/4\) and occurrence weight \(y_U\), so its limit is \(B(y_U)<\infty\). Since \(B(y)\) has a simple positive pole at \(y_*\) and nonnegative coefficients, this forces \(y_U<y_*\). Thus \(\lambda<10000/3133\), as claimed.

Reproduction output (2026-12-01, local CPython/SciPy):
```
LOWER verified 15951/5000 all 12 coordinates strictly positive
UPPER verified 10000/3133 all 138741 coordinates strictly positive
Certified interval: 3.1902 3.191828917969997
```
The finite exact-cluster threshold through cost 15 suggests \(\lambda\approx3.19027\), \(\beta\approx0.31879\), \(D\approx0.36515\), but these three approximations are not certified error bars. The displayed rational interval for \(\lambda\) is certified. Norm convergence (2)–(3) also gives an effective tail majorant for truncating the kernel, so arbitrary-precision enclosures by positive-operator tests are possible in principle; no efficient complexity claim is made.

## Source and priority boundary

Conway–Guttmann, [Counting Occurrences of Patterns in Permutations](https://arxiv.org/html/2306.12682v2), EJC 32(1) (2025), #P1.3, DOI 10.37236/12963, §4, discusses the empirical growth of the fixed-occurrence amplitudes; the 2022 Oberwolfach report OWR_2022_57 records the small-\(r\) estimate about 2.67. Agent14's exponential-rate theorem already refutes the proposed eventual decline. The result here strengthens that theorem to a full asymptotic equivalent with a strictly positive linear prefactor and certified growth interval. It does not claim that the original paper stated this exact large-\(r\) asymptotic as a formal conjecture. A scoped search on 2026-12-01 (fixed 321 occurrence amplitudes, growth constants, and Waite) found Conway–Guttmann and Waite's [2025 fixed-occurrence bounds](https://arxiv.org/abs/2506.05712), but no proof of the above large-\(r\) law. This is not exhaustive novelty clearance. The manuscript depends on the exact arc scan/cluster decomposition, independently reconstructed in Section 1; the new contraction, pole argument and upper certificate require independent nonauthor review.
