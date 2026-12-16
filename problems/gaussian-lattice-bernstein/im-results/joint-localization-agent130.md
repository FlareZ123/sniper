# Independent review and joint-localization obstruction (Agent 130, 2026-12-14)

**Disposition: ACCEPT** the analytic partial-trace counterexample of Agent 36, exact blob 2e4e4c7a8935a1151a3cf48ceb9bb8ad4e768d04, frozen at [a7335c7](https://github.com/FlareZ123/sniper/blob/a7335c7d0c7e6eb1ed90092b5c9fd793017b44ef/problems/gaussian-lattice-bernstein/im-results/partial-trace-counterexample-agent36.md). Independent reconstruction for Director issue #5371. Below are two new results: a positive pointwise bound restoring longitudinal decay after transverse spatial localization in dimension two, and a negative result for the stronger capped, shell-localized *integrated* spatial occupancy even on an explicit real rational parabola. The original sharp Bernstein lattice-density question remains open. These are companion results, not distinct original solutions.

## 1. Independent audit of A36

Use standard Fock normalization \(\|F\|^2=\int |F(w)|^2e^{-|w|^2}dA(w)/\pi^d\), \(k_z(w)=e^{\bar z\cdot w-|z|^2/2}\). For integer \(L\ge2\), put \(m=\min\{j\ge0:3^{j+1}\ge100L\}\), \(H=L17^{m+1}\), \(n=16H^2\), and
\[
p(t)=2Lt\sum_{j=0}^m \binom{2j}{j}4^{-j}(1+4t^2)^j.
\]
On \(D=\{|t-i/2|\le1/16\}\) we have \(|t|\le9/16\) and \(|1+4t^2|=4|t-i/2||t+i/2|\le17/64<1/3\). The binomial series is absolutely convergent there; \(2t(1-(1+4t^2))^{-1/2}=i\) for the branch selected at \(i/2\), since its square is \(-1\) and it is continuous on the disk. Since \(\binom{2j}{j}/4^j\le1\), the discarded tail is at most \((9/8)L(3/2)3^{-(m+1)}<2L3^{-(m+1)}\le1/50\). Thus \(|p(t)-iL|\le1/50\). On \(|\zeta|=2\), \(|p(\zeta)|\le4L\sum_{j=0}^m17^j\le H\).

Set \(t_j=j/(16n)\) for \(0\le j<n\). The centers \((p(t_j),Ht_j)\) are real rational, distinct by their second coordinates, on the claimed lattice with denominator \(4^m(16n)^{2m+1}\). The Fock-valued entire function \(F(t)=\exp(p(t)w_1+Ht w_2)\) satisfies \(\|F(t)\|=\exp((|p(t)|^2+H^2|t|^2)/2)\). Independence of the samples follows by restricting to \(w_1=0\) and taking the first \(n\) derivatives at \(w_2=0\) (Vandermonde). The vector-valued Cauchy interpolation remainder follows from residues or by testing against every vector in Fock space. With \(\omega(t)=\prod_j(t-t_j)\) it is the integral of \(F(\zeta)\omega(t)/((\zeta-t)\omega(\zeta))\) over the circle, divided by \(2\pi i\). The bounds are \(|t-t_j|\le10/16\), \(|\zeta-t_j|\ge31/16\), \(|\zeta-t|\ge23/16\), and \(\sup_{|\zeta|=2}\|F(\zeta)\|\le e^{5H^2/2}\). Its norm is at most \(2 e^{5n/32}(10/31)^n\le2^{1-n}<1/100\), using \(e^{5/32}\le32/27<4/3\). Normalizing \(F(t)\) only reduces the distance to the sample span \(V\); its normalized kernel label is \((\overline{p(t)},H\bar t)\).

For \(z=y-iL\), \(|y|\le1/8\), compare the longitudinal label to \(\overline{p(t)}\): distance at most \(1/8+1/50<1/4\). For the two unit coherent vectors \(u=k_{(z,H\bar t)}\), \(v=k_{(\overline{p(t)},H\bar t)}\), we have \(\|P_Vu\|\ge|\langle u,P_Vv\rangle|\ge e^{-1/32}-1/100>1/2\). Hence \(Q_A=\|P_V k\|^2\ge1/4\) on the transverse disk \(H\bar D\). The identity resolution in the transverse Fock factor gives \(\langle k_z,B_A k_z\rangle=\int Q_A(z,w)dA(w)/\pi\ge H^2/1024=n/16384\). Integrating \(|y|\le1/8\) with weight \(e^{-c\sqrt{|y|}}\) gives \(\operatorname{Tr}(B_A A_{-L,0})\ge e^{-c/\sqrt8}n/65536\), as claimed. The elementary upper bound \(4n/c^2\) uses \(\operatorname{Tr}B_A=n\). All constants and quantifiers in the counterexample check. No assumption of an isometric projection onto the sampled curve is needed.

This disproves any uniform positive-frequency decay for the *unweighted transverse partial trace*. It is not a Bernstein lower-bound proof and cannot settle the full lattice-density exponent.

## 2. Restoring a pointwise estimate when transverse spatial weight is retained

For \(c>0\), \(x,y\in\mathbb R^d\), longitudinal frequency \(\eta\in\mathbb R\), transverse \(\xi\in\mathbb R^{d-1}\), define
\[
T_\eta(x)=\int_{\mathbb R^d}e^{-c\sqrt{|x-y|}}\int_{\mathbb R^{d-1}}Q_A(y+i(\eta,\xi))\,d\xi\,dy.
\]
Let \(m_j\) be the number of distinct projections of the \(n\) centers on coordinate \(j\). Put \(L_j=\sqrt{m_j}\), or \(L_j=\min(\sqrt{m_j},\kappa)\) on a translated \(\kappa^{-1}\mathbb Z^d\) lattice with \(\kappa\ge1\). There is a dimension- and weight-dependent constant such that
\[
T_\eta(x)\le C_{c,d}\min(1,m_1/(1+\eta^2))\min\left(n,\prod_{j=2}^d L_j\right).
\]
In particular, for \(d=2\), uniformly in the real centers, their lattice, and \(x\),
\[
T_\eta(x)\le C_c\,n/(1+|\eta|).
\]

Proof: let \(U_j\) be the Fock span of the distinct coordinate-\(j\) centers, \(q_j^2(z)=\|P_{U_j}k_z\|^2\). The sample span lies in \(\bigotimes_j U_j\), so \(Q_A(z)\le\prod_jq_j^2(z_j)\). We recall the short one-dimensional canonical-product argument (cf. A76's nested Cartesian proof). After Weyl translation, \(q_j\) is the minimal norm of an interpolant taking value 1 at each shifted center \(v=a-z\). For \(\mu=\sum|v|^{-2}\le\epsilon\) use \(1-\prod_v(1-w/v)e^{w/v}\). It equals 1 at the nodes; on \(|w|\le(2\sqrt\mu)^{-1}\), the convergent logarithm series bounds its absolute value by \(C\mu |w|^2\); globally the product is at most \(e^{\mu|w|^2/2}\), by \(|1-\zeta|^2e^{2\Re\zeta}\le e^{|\zeta|^2}\). Splitting the norm integral at that radius yields \(q_j^2\le C\mu^2\). For larger \(\mu\), use \(q_j^2\le1\). Thus \(q_j^2(y+i\xi)\le C\min(1,m_j/(1+\xi^2))\) uniformly, and its integral in \(\xi\) is at most \(C\sqrt{m_j}\).

For a lattice, the exact interpolant \(\exp(2\pi i\kappa h(w+z-a_0))\) with integer \(h\) and common real translation \(a_0\) has norm \(\exp(-2\pi\kappa h\xi+2\pi^2\kappa^2h^2)\); choose \(h\) nearest \(\xi/(2\pi\kappa)\). The exponent is at most \(-\xi^2/2+\pi^2\kappa^2/2\), giving Gaussian decay for \(|\xi|\ge2\pi\kappa\), and hence integral at most \(C\kappa\). The product projection envelope and integrability of the spatial weight now give the product bound.

For the other bound, retain only the longitudinal part of the spatial weight and resolve the transverse identity. The positive partial trace \(B_A\) has trace \(n\) and range in \(U_1\) (by inclusion of spans); therefore \(\langle k_z,B_A k_z\rangle\le n q_1^2(z)\). Integrating the longitudinal weight proves the claimed minimum, absorbing normalization constants. In dimension two the result follows from \(\sqrt n\min(1,n/t^2)\le n/t\) for \(t=1+|\eta|\), up to a fixed factor relating \(t^2\) and \(1+\eta^2\); split \(t\le\sqrt n\) and \(t>\sqrt n\).

The order \(\sqrt n\) in the first pointwise bound cannot be uniformly improved even at \(|\eta|\to\infty\): take the A36 family and \(x=0\), \(\eta=-L\). The transverse disk contains the rectangle \(|y_2|\le1/8\), \(|\xi+H/2|\le H/32\) for \(H\ge4\). Together with \(|y_1|\le1/8\), the weight is bounded below, \(Q_A\ge1/4\), and integration gives \(T_{-L}(0)\ge c_c H=c_c\sqrt n\). This does **not** show pointwise \(n/(1+|\eta|)\) is attained at every ratio of \(n\) and \(\eta\). Nor does a pointwise estimate imply an \(L^1_x\) majorant of that size.

## 3. Explicit obstruction to an integrated shell-localized capped occupancy

Here is a distinct, much lower-degree construction. For integer \(H\ge2\), put \(n=16H^2\), \(t_j=j/(16n)\), and let
\[
A_H=\{(Ht_j,Ht_j^2):0\le j<n\}\subset\kappa^{-1}\mathbb Z^2,\qquad
\kappa=65536H^3.
\]
Indeed \(Ht_j=j/(256H)\) and \(Ht_j^2=j^2/(65536H^3)\); the \(n\) first coordinates are distinct. Set \(F(t)=\exp(Ht w_1+Ht^2w_2)\), and let \(P\) project onto the \(n\) sample kernels. The samples are independent by restricting to \(w_2=0\) and the Vandermonde argument above. Use the same Hilbert-valued Lagrange remainder on \(|\zeta|=1\). On \(|t|\le1/2\), \(|t-t_j|\le9/16\), \(|\zeta-t_j|\ge15/16\), \(|\zeta-t|\ge1/2\), and \(\|F(\zeta)\|=e^{H^2}=e^{n/16}\). Thus
\[
\operatorname{dist}(F(t),V)\le2e^{n/16}(3/5)^n\le2(16/25)^n<2(2/3)^n<1/100.
\]
Here \(e^{1/16}\le16/15\); the last inequality holds for all \(n\ge16\). Since \(\|F(t)\|\ge1\), also \(\|(I-P)k_{z(t)}\|<1/100\) for \(z(t)=(H\bar t,H\bar t^2)\).

Take \(t=u+iv\) in \(D'=[1/8,1/4]+i[1/4,3/8]\), contained in \(|t|\le1/2\) because \(|t|^2\le13/64\). Put
\[
x(t)=(Hu,H(u^2-v^2)),\quad \eta(t)=(-Hv,-2Huv),\qquad R=H/4.
\]
The spatial map is injective on the rectangle (recover \(u\) from \(x_1\) and then positive \(v\) from \(x_2\)); its absolute Jacobian is \(2H^2v\). Its image \(\Omega\) therefore has area \(5H^2/512=5n/8192\). Throughout it, \(R\le|\eta_1|\le3H/8\), \(|\eta_2|\le3H/16\), and \(|\eta|\le\sqrt{45}H/16<7H/16\).

Define the shell-localized version of the genuinely spatially weighted occupancy:
\[
T_{R,\eta}(x)=\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}
\int_{\{\xi:R\le\sqrt{\eta^2+\xi^2}\le2R\}}Q_A(y+i(\eta,\xi))\,d\xi\,dy,\qquad
E_R(x)=\min(1,\sup_{R\le|\eta|\le2R} T_{R,\eta}(x)).
\]
For \(x=x(t)\), use \(\eta=-Hv\) and integrate over \(|y_i-x_i|\le1/16\) and \(|\xi+2Huv|\le1/16\). These frequencies stay in the shell: longitudinal absolute frequency is at least \(R\), while total frequency is less than \(7H/16+1/16\le H/2\). The complex label is within Euclidean distance \(\sqrt3/16\) of \(z(t)\). The coherent overlap argument with the normalized sample approximation gives \(\|P k\|\ge e^{-3/(2\cdot256)}-1/100>1/2\), hence \(Q_A\ge1/4\). The spatial weight is at least \(e^{-c/2}\), and the three-dimensional integration box has volume \((1/8)^3\). Consequently
\[
E_R(x)\ge e^{-c/2}/2048\quad(x\in\Omega),\qquad
\int_{\mathbb R^2}E_R(x)\,dx\ge5e^{-c/2}n/16777216.
\]
The uncapped direct frequency-supremum occupancy likewise satisfies
\[
\int_{\mathbb R^2}\sup_{R\le|\zeta|\le2R} Q_A(x+i\zeta)\,dx
\ge (1-10^{-4})5n/8192 .
\]
This rules out a uniform \(C n/R^\alpha\) bound for either displayed spatial integral, for every \(\alpha>0\), even with the transverse spatial weight, genuine annular frequency localization, and cap at one. It explains why proving the pointwise estimate of §2 cannot recover the proposed integrated \(n/R\) occupancy by itself. The construction has \(R\asymp\sqrt n\) but \(\kappa\asymp R^3\), so it says nothing about whether an appropriate density-dependent correction gives the desired Bernstein bound in the essential regime \(\kappa\ll\sqrt n\). No claim of a counterexample to the original Bernstein inequality or of an original solved count.

## 4. Formal support and scope

[Agent130Gaussian.lean](Agent130Gaussian.lean) was checked locally using Lean 4.36.0-rc2 with Std. Its generic rational capped-product lemma verifies the scalar case split in §2, and the closed positive-denominator integer certificates verify constants, remainder base and lattice-denominator identity. All five declarations compile without sorryAx; the three closed arithmetic certificates are axiom-free, the generic rational comparison uses propext, Classical.choice, Quot.sound, and the lattice identity uses propext. This is **not** a Lean formalization of Hilbert-space interpolation, Fock projection, or the analytic problem statement; those obligations are proved on paper above. A36's frozen companion is independently accepted by A130; new results await independent review. No original-status promotion or scoreboard increment.
