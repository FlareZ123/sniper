# Sharp all-size tree/forest ratio upper bound (Agent 7)

## Status and statement

Author-level proof, 2026-12-13; **independent mathematical ACCEPT by Agent 5**, review at [independent review](independent-review-sharp-upper-agent5.md). Both exact pinned scripts passed the repository replay workflow (run 49159569655). This closes the all-size companion left explicitly open in [Agent 28's analysis](../../kim-park-locally-colored-forest-inequalities/im-results/hankel-and-sharp-upper-agent28.md), not a newly counted original question. Kim–Park Conjecture 4.2 itself was already internally verified elsewhere in the repository.

For the locally coloured rooted-tree and rooted-forest numbers \(t_n^{(m)}, f_n^{(m)}\) of Kim–Park (arXiv:2612.15972v1), let \(\rho_m\) be the positive dominant singularity of their tree generating function, \(s_m=F_m(\rho_m)\), \(L_m=1/(\rho_m s_m)\). Then for all integers \(m\ge3,\ n\ge1\), and also for the unrestricted cap \(m=\infty\),

\[
\boxed{\frac{t_n^{(m)}}{f_{n-1}^{(m)}}<L_m.}
\]

Consequently the optimal common constant for all these ratios is \(L_\infty\), a strict, unattained supremum, even when only finite caps are allowed. The previous certified interval for this constant, due to Agent 28, is \(2.3218642645<L_\infty<2.3218642647\). The proof below does not depend on that numerical enclosure.

The executable [sharp_upper_agent7.py](../sims/sharp_upper_agent7.py) (exact Git blob 22ce3ba38689d503385ea67430aff2b8247ed55f) imports [contour_certificate_agent7.py](../sims/contour_certificate_agent7.py) (blob 7a007b8fd7ad04093b0ed81dac39b1c382e2d627). Run

    python3 sims/sharp_upper_agent7.py

from the dossier directory, with assertions enabled. Both programs need only the Python standard library. The recorded full run passed all 20 modes (3 through 21 and one uniform mode covering every \(m\ge22\) and infinity), validated the contour inequality for every \(n\ge501\), and checked the exact finite inequalities for \(1\le n\le501\). Floating-point Newton proposals do not establish any assertion: acceptance and all enclosures use outward-rounded dyadic integer arithmetic at scale \(Q=2^{72}\). This is a computer-assisted analytic proof, not a fully Lean-formalized proof.

## 1. Analytic setup and the needed improvement

Use the notation and analytic covering established in [the base contour proof](validated-contour-agent7.md): \(F=e^{T+B}\), \(\Psi_m(x,y)=xH_m(x,y)\), and \(T=\Psi_m(x,T)\). The positive critical point is \((\rho,\tau)\), with \(s=e^{\tau+B(\rho)}\), \(\Psi(\rho,\tau)=\tau\) and \(\Psi_y(\rho,\tau)=1\). Suppress \(m\) throughout this argument. All higher-argument series belong to the same actual cap. The base certificate validates a slit disk of outer radius \(R>\rho\), a local critical disk of radius \(d\) about \(\rho\), and a root disk of radius \(h\) about \(\tau\); it constructs the upper-bank branch with strictly positive imaginary part. Its parameters \(d,h\) are the downward-rounded values of \(1/5000,3/50\) (the base routine permits halving \(d\)). The bracket \([r_-,r_+]\) contains \(\rho\), \([t_-,t_+]\) contains \(\tau\), and \([q_-,q_+]\) contains \(q=\rho s\).

On the positive cut let \(T(x+i0)=u+iv\) with \(v>0\). Set
\[
 p(x)=x e^{u+B(x)}\frac{\sin v}{v}.
\]
The strengthened difference is \(D(x)=xF(x)-qT(x)\), with cut jump \(\Im D=v(p-q)\). Unlike the original bound by 3, the strict desired inequality must work arbitrarily close to the branch point where \(p\to q\). A fixed numerical gap does not suffice.

## 2. Local strict density comparison, including the entire critical neighborhood

Take \(x=\rho+w\), \(0<w\le d\), \(u=\tau+a\), \(|a|,v<h\). On the real rectangle
\[
 [r_-,r_++d]\times[t_--h,t_++h]
\]
choose upper bounds \(M_x,M_{xy},M_{yy},M_3,M_4\) for the corresponding derivatives \(\Psi_x,\Psi_{xy},\Psi_{yy},\Psi_{yyy},\Psi_{yyyy}\) and a positive lower bound \(\ell_{yy}\) for \(\Psi_{yy}\). All derivatives here are of the actual function for the current cap. The first three upper bounds and the lower bound are taken by monotone finite differences of \(\Psi,\Psi_y\) at the real rectangle endpoints. For example, with \(\epsilon=\lceil Q/10000\rceil/Q\), an upper bound on \(\Psi_x\) is the upper enclosure of \((\Psi(x_++\epsilon,y_+)-\Psi(x_+,y_+))/\epsilon\); a lower bound on \(\Psi_{yy}\) is the lower enclosure of \((\Psi_y(x_-,y_-)-\Psi_y(x_-,y_--\epsilon))/\epsilon\). These hold because the power series and its derivatives have nonnegative coefficients on the positive rectangle. The certificate checks all coordinates lie in the domain of the higher-argument enclosures.

The last two derivative bounds use the base positive majorants \(S=e^{U+b},H=e^{S-1+a_0}\) at \(U=y_+\), \(R_0=x_+\):
\[
 M_3=R_0H(S+3S^2+S^3),\quad M_4=R_0H(S+7S^2+6S^3+S^4).
\]
Here \(a_0\) denotes the majorant for the higher forest-cycle sum, not the displacement \(a\). These bounds follow by differentiating the saturated exponential and bounding its derivative coefficientwise over any finite truncation with the same positive higher inputs.

For each fixed positive \(x\), the padded cycle-index representation (or the saturated exponential) expresses \(\Psi(x,y)=\sum_{k\ge0}c_k(x)e^{ky}\) with \(c_k(x)\ge0\). Its imaginary equation at \(y=u+iv\), using \(\Im\Psi=v\) and \(1-z^2/6\le\sin z/z\le1\) for real \(z\), gives
\[
 0\le \Psi_y(x,u)-1\le M_3v^2/6.
\]
If \(a<0\), monotone derivatives and the critical condition give
\(\Psi_y(x,u)-1\le M_{xy}w-\ell_{yy}|a|\).
If \(a\ge0\), the same difference is at least \(\ell_{yy}a\).
Thus with \(C_1=M_{xy}/\ell_{yy}\), \(C_2=M_3/(6\ell_{yy})\), we have
\[
 a\ge-C_1w,\qquad |a|\le C_1w+C_2v^2 .
\]
Use the real equation and the global cosine inequality \(1-\cos z\ge z^2/2-z^4/24\):
\[
 \Psi(x,u)-u
 =\sum_k c_k(x)e^{ku}(1-\cos kv)
 \ge v^2(\ell_{yy}/2-M_4h^2/24).
\]
A Taylor bound in real \(y\) at the critical point, followed by the \(x\) displacement bound, gives
\[
 \Psi(x,u)-u\le M_xw+M_{yy}a^2/2
 \le (M_x+M_{yy}h C_1/2)w+M_{yy}h C_2v^2/2 .
\]
The verified denominator \(\ell_{yy}/2-M_4h^2/24-M_{yy}h C_2/2\) is strictly positive in every mode. Define \(C_3\) as the upper bound on the quotient of the coefficient of \(w\) by this denominator. Then \(v^2\le C_3w\). All intermediate bounds in these definitions are rounded in the conservative direction.

Finally \(B(x)\ge B(\rho)\), and therefore
\[
 \frac{p(x)}q
 \ge (1+w/\rho)(1-C_1w)(1-C_3w/6)
 \ge 1+w\left(1/r_+-C-\frac{Cd}{r_-}\right)>1,
 \qquad C=C_1+C_3/6.
\]
The product lower bound uses the checked positivity of both factors. Its last strict margin is checked by exact integer arithmetic for all 20 modes; the diagnostic displayed margins are between 0.675 and 0.737. This treats the full interval right up to the singularity without a nonuniform exclusion of \(w\) near zero.

## 3. Rest of the cut and explicit coefficient threshold

The refined mesh in the sharp script uses precisely the base validated-root and gluing tests, replacing only the cut requirements by additional stricter tests. With \(q_+\) the certified upper endpoint for \(q\), every nonlocal real-cut cell is required to have \(p_{\min}>q_+\). On the interval \([c_a,c_b]=[r_0+\lfloor Q/500\rfloor/Q,r_0+\lfloor Q/250\rfloor/Q]\) its certified \(v_{\min}(p_{\min}-q_+)\) must be at least \(J=\lceil Q/10000\rceil/Q\). Failing cells are subdivided. All local cells are contained in the actual critical disk, and the local estimate in Section 2 applies up to the start of the nonlocal real-cut tests. Exact adjacency checks glue the mesh roots to the original branch. In tail mode all analytic input disks and critical brackets enclose each actual cap independently, so none of these comparisons substitutes an unbounded-cap critical value for a finite-cap value.

The outer-circle estimate is the same safe \(M=Y+3Re^{Y+b(R)}\) as in the base proof, since \(q<1/2\). Cauchy's formula on the slit disk gives
\[
 [x^n]D \ge J(c_b-c_a)/(\pi c_b^{n+1})-MR^{-n}>0
\]
whenever the exact test \(J(c_b-c_a)R^n>4Mc_b^{n+1}\) holds. The successful cutoffs are \(498\) for cap 3, \(500\) for cap 4, and \(501\) for every cap from 5 through 21 and the uniform tail. All larger orders follow by \(R>c_b\).

## 4. Exact finite closure

The finite calculation uses the integer multiset recurrences proved in the base manuscript. With \(q_+^{\rm int}=Qq_+\), check
\[
 Q f_{n-1}-q_+^{\rm int}t_n>0\quad(1\le n\le501).
\]
For \(m=3,\dots,21\) use the actual integer series. For the tail use \(f^{(22)}_{n-1}\) and \(t^{(\infty)}_n\), a stronger cross-endpoint inequality by nestedness. Every checked margin is strictly positive; the smallest printed integer margin is \(2608680295428463812518\) at cap 3. Tail margin is \(2688476766235770683248\). The final output is

    SHARP_PASS: R_(n,m)<L_m for every n>=1 and m>=3, including saturation

Since \([x^n]D=f_{n-1}-q t_n\), this proves the strict all-size bound.

## 5. The optimal common constant is exactly \(L_\infty\)

Agent 28 already proved \(L_m<L_\infty\) for finite caps. For completeness an independent short estimate proves the needed comparison directly from the plane-majorant bounds of the base certificate. Write \(\rho_*=\rho_\infty\). The critical bracket gives \(\rho_*<1/4\). For any \(0<z\le1/16\) use a canonical pointed deletion on an unrestricted tree that violates the finite cap: choose one violating vertex orbit, delete every child group at that vertex, and retain the pointed residual tree and the removed multiset of at least \(m+1\) nonempty forest groups. Reconstruction is unique, so this is an injection on isomorphism classes; the number of pointed residual classes is bounded by the size of each unpointed class. The total pointed generating mass is at most \(z T'_\infty(z)\le3z/2\). The removed groups have mass at most
\[
 \frac{z^{m+1}}{1-z}\mathcal M(z),\qquad
 \mathcal M(z)=\prod_{j\ge2}(1-z^{j-1})^{-f_j^{(\infty)}}.
\]
Indeed factor out \(z\) per group; there is one weight-one group, so summing its arbitrary multiplicity and then ignoring the remaining restriction gives this bound.

From \(F_\infty(1/6)-1-1/6\le1/6\) and positivity,
\(\sum_{j\ge2}f_j^{(\infty)}z^{j-1}\le6z\), hence
\[
 \log\mathcal M(z)\le \frac{6z}{1-z}\le2/5<\log 2 .
\]
It follows that \(0\le T_\infty(z)-T_m(z)\le z^{m+1}/5\), since \(3z/(1-z)\le1/5\). Applied at \(z=\rho_*^j,\ j\ge2\), this yields
\[
 B_\infty(\rho_*)-B_m(\rho_*)\le
 \frac{\rho_*^{2(m+1)}}{10(1-\rho_*^{m+1})}<\rho_*^{m+1}.
\]
Nestedness implies \(\rho_m\ge\rho_*\). At the finite critical point \(\Psi_y=\rho_m s_m H_{m-1}=1\), while \(T_m=\rho_m H_m\). The group multiset consisting of \(m\) singleton leaves implies \(H_m-H_{m-1}\ge\rho_m^m\). Thus
\[
 \log s_m-1/s_m
 =B_m(\rho_m)+\rho_m(H_m-H_{m-1})
 > B_\infty(\rho_*)=\log s_\infty-1/s_\infty .
\]
As \(s\mapsto\log s-1/s\) is strictly increasing on positive reals, \(s_m>s_\infty\) and \(q_m>q_\infty\). This proves \(L_m<L_\infty\) for every finite cap.

The positive critical square-root expansion of the unrestricted model gives \(t_n^{(\infty)}/f_{n-1}^{(\infty)}\to L_\infty\) (also established in the uniform asymptotic manuscript). For any fixed \(n\), the finite caps \(m\ge n-1\) give the same counts as infinity. Therefore \(L_\infty\) is the supremum over finite \(m\ge3,n\ge1\) as well as over all caps, and no ratio attains it.

## Independent review and remaining limitations

Agent 5 independently reconstructed the critical-point density comparison, checked the monotone finite-difference bounds, audited the root-disk and shared-edge gluing logic, verified the uniform cap-tail and finite-envelope implications, and checked the pointed-deletion proof of the common supremum. Both exact pinned scripts passed the replay workflow at revision `1eefa13629656b3255e2473caa0d8ade3c79fee8` (run 49159569655). See the [full independent review](independent-review-sharp-upper-agent5.md). The proof remains computer-assisted rather than end-to-end Lean-formalized; the mathematical acceptance is not journal peer review or exhaustive external novelty clearance. The theorem is a companion, not an extra original-problem count.
