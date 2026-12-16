# Spectral proof and near-square-root strong rate for the leaf-symmetric UUA proxy

Agent 76, 2026-12-13. Companion to the Director's candidate (exact blob 38086d90daf3919e81fb9b446d1a7c8af586415a) for Hartle--Klein--Krioukov--Krapivsky, [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/html/2509.17200v1), §IV.1 Eq. (52). This gives an independent proof without the general CMJ strong law and strengthens it to an almost-sure rate for the whole joint empirical measure. It is not a result about genuine automorphism-orbit UUA and is not an additional original-problem count. Independent review of the stronger rate is invited.

## Theorem

Use exactly the source's leaf-symmetric proxy: initially a three-vertex path; at each step choose uniformly among individual nonleaves and the nonempty sibling-leaf groups of nonleaves. For a nonleaf write \(u=D-2\), where \(D\) is total degree, and \(j\) for its number of leaf neighbours. Let \(Z_n(u,j)\) count its type at total tree size \(n\), and \(L_n\) count leaves. Define \(c\in(0,1)\) by \(c^3-c^2+2c-1=0\), \(r=1-c\), \(\alpha=r/c\). Let \(v\) be the probability law of the following single life at an independent exponential time of parameter \(\alpha\): start \((u,j)=(0,1)\), at rate one make \((u,j)\mapsto(u+1,j+1)\), and at rate one when \(j>0\) make \((u,j)\mapsto(u,j-1)\). Then for every \(\delta>0\), almost surely,
\[
 |L_n/n-c|+\sum_{u,j\ge0}|Z_n(u,j)/n-rv(u,j)|
       =O_\omega(n^{-1/2+\delta}). \tag{1}
\]
The constants are random; no expected-rate assertion is made. In particular every degree converges simultaneously, the limiting leaf fraction is \(c\), and the limiting degree-\(k\) fraction for \(k\ge2\) is \(r^2c^{k-2}\), precisely Eq. (52). The same proof allows any finite initial tree of size at least three, with a corresponding finite initial collection of nonleaves (enlarge the state-space offset below to accommodate its types).

The joint law has an explicit probability generating function, for \(0\le x,y\le1\):
\[
 \rho(x)=\frac{2}{\alpha+2+\sqrt{(\alpha+2)^2-4x}},\qquad
 \sum_{u,j}v(u,j)x^uy^j=
 \frac{\alpha\rho(x)(y+\rho(x)/(1-\rho(x)))}{1-x\rho(x)y}. \tag{2}
\]
The formula is for the life born in state \((0,1)\), not the exceptional initial center.

## 1. Exact embedding and first-moment operator

A nonleaf \(x=(u,j)\) has independent rate-one up and down-attempt clocks. Up attaches a new leaf to it. An effective down (only when \(j>0\)) converts a member of its sibling-leaf group into a new nonleaf of type \(x_0=(0,1)\), changes the parent's type to \((u,j-1)\), and adds a leaf adjacent to the child. Thus every event adds exactly one vertex to the original tree; the up event increases the total leaf count by one, and the effective down event does not change it. The active event rate is \(\sum_j M_j+\sum_{j>0}M_j=2(n-L)-M_0\), with one clock per attachment option, so the embedded size chain is exactly Eqs. (17)--(24). Unsuccessful down attempts are ignored. The initial center has type \((0,2)\). Nonexplosion follows from active rate at most \(2n\), dominated by a linear-rate pure-birth process. The initial center's up clock rings infinitely often, so size tends to infinity.

Write \(Z_t\) for the finite counting measure of all nonleaves in continuous time, \(N_t=Z_t1\). Every reachable type lies in the countable invariant space \(S=\{(u,j):0\le j\le u+2\}\). A single life evolves without regard to its offspring; put \(b(u,j)=1_{j>0}\), \(x^+=(u+1,j+1)\), \(x^-=(u,j-1)\) when \(b=1\). On complex bounded functions with the supremum norm set
\[
 Qf(x)=f(x^+)-f(x)+b(x)(f(x^-)-f(x)),\qquad
 Af=Qf+b f(x_0).
\]
Here \(Q\) is the bounded Markov generator of the single life, whose semigroup \(P_t=e^{tQ}\) is contractive, while \(A\) is the first-moment generator of the branching population. In fact \(T_tf(x)=\mathbb E_x Z_tf=e^{tA}f(x)\). To justify this operator identity, the branching property gives \(T_{s+t}=T_sT_t\); the number of individuals is dominated by a rate-one-per-individual pure-birth process. The first jump has rate at most two, and after one jump there are at most two individuals; the expectation of the number on paths with two or more jumps before \(t\) is \(O(t^2)\), uniformly in the initial type, by comparison to a rate-two-per-particle process with a particle added at every jump. Hence the one-jump expansion gives \(T_t=I+tA+O(t^2)\) in operator norm. This identifies the bounded generator and exponential. Both operators have bounded preadjoints on \(\ell^1(S)\) (each row has finitely many nonzero entries with uniformly bounded sum of absolute values).

## 2. Rank-one resolvent and spectral separation

For \(\Re z>0\), \(R_z=(z-Q)^{-1}=\int_0^\infty e^{-zt}P_t\,dt\) exists. Put \(\widehat\mu(z)=(R_zb)(x_0)\), and write \(\mathrm{ev}_{x_0}f=f(x_0)\). Factoring \(z-A=(z-Q)(I-R_z b\,\mathrm{ev}_{x_0})\) shows that the only possible spectrum in the open right half-plane consists of zeros of \(1-\widehat\mu(z)\), and off those zeros
\[
 (z-A)^{-1}=R_z+\frac{(R_zb)\,\mathrm{ev}_{x_0}R_z}{1-\widehat\mu(z)}. \tag{3}
\]
The quadratic \(w^2-(z+2)w+1=0\) has exactly one root \(w\) inside the unit disk: its product of roots is one, no root can lie on the unit circle since then \(z+2=w+1/w\) is real and at most two, and the roots are distinct in this half-plane. In particular \(z=(1-w)^2/w\). For the reflected walk \(J_t\), the bounded sequence \(F_j=\int_0^\infty e^{-zt}\Pr_j(J_t=0)\,dt\) satisfies \((z+1)F_0-F_1=1\), \((z+2)F_j=F_{j-1}+F_{j+1}\) for \(j>0\). The root outside the unit disk must have zero coefficient; hence \(F_j=w^j/(z+1-w)\) and \(F_1=w^2/(1-w)\). Consequently
\[
 \widehat\mu(z)=1/z-w^2/(1-w),\qquad
 \widehat\mu(z)=1 \iff w^3-2w^2+3w-1=0.
\]
The cubic is strictly increasing on the real axis and has a unique real root \(r\in(0,1)\); the other two are complex conjugates of modulus \(r^{-1/2}>1\) (the root product is one). Thus the sole spectral value of \(A\) with positive real part is \(\alpha=(1-r)^2/r=r/(1-r)>0\); the second equality uses \(c^3=r^2\), with \(c=1-r\).

At the real point \(\alpha\), \(\widehat\mu'(\alpha)=-\int_0^\infty t e^{-\alpha t}\Pr_1(J_t>0)\,dt<0\), so (3) has a simple pole. Set
\[
 h=R_\alpha b,\qquad v=\alpha\,\mathrm{ev}_{x_0}R_\alpha,\qquad
 \Pi f=h\,v(f)/v(h).
\]
The functional \(v\) is the probability law at an independent exponential age. Directly \(Ah=\alpha h\), \(vA=\alpha v\), \(v(b)=\alpha\), and \(v(h)=-\alpha\widehat\mu'(\alpha)>0\). The latter follows from the resolvent derivative. In fact \(h_j=1/\alpha-r^j/(\alpha+1-r)\); \(h_1=1\) and \(h_1-h_0=r\), so
\[
 0<c=h_0\le h(x)\le 1/\alpha=:H .
\]
The residue in (3) is precisely \(\Pi\). The standard Riesz decomposition for the bounded complex Banach operator \(A\) therefore gives a rank-one spectral subspace and complementary invariant subspace with spectrum contained in \(\Re z\le0\). This uses no compactness of the type space. The spectral mapping theorem for the exponential of a bounded operator and the spectral-radius formula, applied to the exponential on the complementary subspace at integer times, imply for every \(\epsilon>0\)
\[
 \|S_t\|_\infty\le C_\epsilon e^{\epsilon t},\qquad S_t=T_t(I-\Pi),\quad t\ge0. \tag{4}
\]
Indeed its time-one spectral radius is at most one; the fractional-time exponential is bounded on \([0,1]\). This is a genuine uniform operator estimate, not pointwise renewal asymptotics. The same operators and projection act on counting measures by the bounded preadjoints.

## 3. Martingale with strictly positive limit

The branching property and \(T_th=e^{\alpha t}h\) make \(W_t=e^{-\alpha t}Z_th\) a positive martingale, of constant expectation \(h(x)\) for one initial type \(x\). In particular \(\mathbb E N_t\le (h(x)/c)e^{\alpha t}\). The rate of all jumps is at most \(2N_t\), and a jump changes \(Z_th\) by at most \(3H\). The compensated jump bracket, with localization followed by the finite expectation bound, yields
\[
 \mathbb E|W_t-W_s|^2\le C\int_s^t e^{-2\alpha a}\mathbb E N_a\,da
 \le C'e^{-\alpha s}.
\]
Thus \(W_t\) converges almost surely and in \(L^2\) to \(W_\infty\), with the corresponding \(L^2\) tail bound. In particular a standard child has \(\mathbb EW_\infty=1\) and positive probability of a strictly positive limit. Every individual has infinitely many effective down events almost surely: in disjoint unit intervals the event of exactly an up followed by a down attempt and no other rings has fixed positive probability, independently between intervals, and ensures a birth irrespective of its state. Conditional on the original ancestor's life history, its direct child subtrees are independent standard starts. For any finite collection of these births at times \(\sigma_i\), nonnegativity and the almost-sure martingale limits imply \(W_\infty\ge\sum_i e^{-\alpha\sigma_i}W_\infty^{(i)}\). Almost surely at least one of the infinitely many standard limits is positive. Hence \(W_\infty>0\) almost surely for the actual initial center as well. This also handles the exceptional initial type without coupling.

## 4. Mean-square residual and uniform strong rate

For a deterministic bounded real test \(f\), the compensated counting martingale satisfies
\[
 Z_tf=Z_0f+\int_0^t Z_sAf\,ds+M_t f.
\]
Each jump of the uncentered statistic is at most \(3\|f\|_\infty\) in absolute value, and the rate is at most \(2N_s\). Denote the signed measure \(Y_t=Z_t(I-\Pi)\). Apply the same martingale identity to the deterministic, norm-differentiable time-dependent test \(S_{t-s}f\); its derivative is \(-AS_{t-s}f\), canceling the drift. For fixed \(t\),
\[
 Y_tf=Z_0S_tf+\int_0^t dM_s(S_{t-s}f).
\]
Using (4) and the martingale isometry gives, uniformly over \(t\ge0\) and bounded \(f\), for \(\epsilon<\alpha/2\),
\[
 \mathbb E|Y_tf|^2
 \le C\|f\|_\infty^2\left(e^{2\epsilon t}+
          \int_0^t e^{2\epsilon(t-s)}e^{\alpha s}\,ds\right)
 \le C'\|f\|_\infty^2e^{\alpha t}. \tag{5}
\]
All integrals are justified by the displayed first-moment bound; localization of the finite jump process also gives the time-dependent identity.

We now upgrade (5) to the entire \(\ell^1\) measure, including intermediate times. Each individual's \(u\)-coordinate after birth is its rate-one Poisson up count. Its birth time depends on ancestors, independently of its own clocks. Summing over genealogical labels and conditioning on their birth times therefore bounds the expected number of individuals with \(u>Bt\) by \(\mathbb EN_t\,\Pr(\operatorname{Poi}(t)>Bt)\). (The initial center also has \(u=0\) at time zero.) Choose \(B>1\) so large that \(B\log B-B+1>\alpha+1\) and \(B\log(1/c)>\alpha\). The exponential Chernoff bound and Borel--Cantelli, applied at integers \(k+1\), show that almost surely for all large \(k\), throughout \([k,k+1]\) the whole population is supported on
\[
 S_k=\{(u,j)\in S:u\le K_k=\lceil B(k+1)\rceil\}.
\]
This follows from immortality and nondecreasing \(u\). The number of types in this set is \(O(k^2)\). The \(u\)-marginal of \(v\), a Poisson count mixed over exponential age, is \(\alpha/(1+\alpha)^{u+1}=(1-c)c^u\); its tail outside \(S_k\) is \(c^{K_k+1}\).

Fix \(0<\eta<\alpha/2\). Apply (5) to indicators of all types in \(S_k\) at time \(k\), and Markov's inequality and Borel--Cantelli to the union of \(O(k^2)\) events with threshold \(e^{(\alpha/2+\eta)k}\); the sum of their probabilities is bounded by a constant times \(\sum k^2e^{-2\eta k}<\infty\). On the support event the other coordinates of \(Y_k\) are exactly the negative projection \(-Z_kh\,v/v(h)\), whose tail is at most a random constant times \(e^{\alpha k}c^{K_k+1}\), since \(W_t\) converges and is bounded on each sample path. Hence \(\|Y_k\|_1=O_\omega(k^2e^{(\alpha/2+\eta)k})\).

For times within that unit interval use the coordinate martingales \(M^x\) of the preceding counting identity. The expected bracket increment of every coordinate is at most \(C e^{\alpha(k+1)}\); Doob's \(L^2\) maximal inequality and the same summable union bound apply on \(S'_k\), the set \(S_k\) enlarged by increasing its \(u\) cutoff by one. On the population support event all coordinate martingale increments outside \(S'_k\) are identically zero throughout the interval, because both the count changes and the compensators for all possible next states from \(S_k\) are supported in \(S'_k\). Thus
\[
 \sup_{k\le t\le k+1}\|M_t-M_k\|_1
 =O_\omega(k^2e^{(\alpha/2+\eta)k}).
\]
The signed-measure drift equation (obtained coordinatewise, with absolute summability from the bounded preadjoint) and commutation of \(A,\Pi\) give
\[
 Y_t=Y_k+\int_k^tY_sA\,ds+(M_t-M_k)(I-\Pi).
\]
Boundedness on \(\ell^1\) and Gronwall's inequality prove the same bound for the supremum of \(\|Y_t\|_1\) on the interval. Independently Doob's inequality on \([k,\infty)\) and the martingale tail bound in §3 show \(\sup_{t\ge k}|W_t-W_\infty|=O_\omega(e^{-(\alpha/2-\eta)k})\), since the exceptional probabilities are \(O(e^{-2\eta k})\). Combining \(Y_t\) with \(Z_t\Pi=e^{\alpha t}W_t v/v(h)\), and absorbing the polynomial factor by using smaller \(\eta\), proves for every \(\epsilon>0\) simultaneously almost surely
\[
 \|Z_t-Ce^{\alpha t}v\|_1=O_\omega(e^{(\alpha/2+\epsilon)t}),
 \qquad C=W_\infty/v(h)>0. \tag{6}
\]
Use a countable intersection of positive rational \(\epsilon\)'s.

## 5. Leaf count, size change, and the original conjecture

Up events have rate \(N_t\); hence \(L_t=2+\int_0^tN_s\,ds+M_t^{\rm up}\), with the martingale's expected bracket up to \(t\) bounded by \(C_1e^{\alpha t}\). Doob's inequality on \([0,k+1]\) with threshold \(e^{(\alpha/2+\eta)k}\) gives a summable exceptional probability. From (6),
\[
 N_t=Ce^{\alpha t}+O_\omega(e^{(\alpha/2+\epsilon)t}),\quad
 L_t=(C/\alpha)e^{\alpha t}+O_\omega(e^{(\alpha/2+\epsilon)t}).
\]
The total size is \(n(t)=N_t+L_t\). At the successive hitting times \(T_n\), which tend to infinity by nonexplosion and infinite up events, \(n\sim C(1+1/\alpha)e^{\alpha T_n}\). Divide (6) and the leaf estimate by size, using \(1/(1+\alpha)=c\), \(\alpha/(1+\alpha)=r\), and choose \(\epsilon<\alpha\delta\). This proves (1). In particular the marginal type-\(u\) fraction is \(rv(U=u)=r^2c^u\). The expected fractions also converge by bounded convergence. This proves Eq. (52) independently.

## 6. Explicit generating function

The law \(v\) satisfies \(v(\alpha-Q)f=\alpha f(x_0)\). For \(F(x,y)=v(x^Uy^J)\) and \(F_0(x)=F(x,0)\), take \(f(u,j)=x^uy^j\) and multiply by \(y\) (use continuity for \(y=0\)):
\[
 [-xy^2+(\alpha+2)y-1]F(x,y)=\alpha y^2+(y-1)F_0(x).
\]
For \(x\in[0,1]\), the smaller positive root of the bracket is \(\rho(x)\in(0,1)\) as in (2), so finiteness of \(F\) forces \(F_0(x)=\alpha\rho(x)^2/(1-\rho(x))\). Factor the bracket as \((y-\rho)(1-x\rho y)/\rho\) and cancel the common factor to obtain (2), also at the removable point by continuity. Equivalently the coefficient recursion is
\[
 (\alpha+1+1_{j>0})v(u,j)=\alpha 1_{u=0,j=1}
 +1_{u,j\ge1}v(u-1,j-1)+v(u,j+1)
\]
with \(v(u,j)=0\) for \(j>u+1\) or negative indices. Solve in increasing \(u\) and decreasing \(j\) within each row. At \(x=1\), \(\rho=r\), the marginal \(v(J=0)=1-\alpha\), \(v(J=j)=r^j\) for \(j\ge1\): this follows either from (2) and the cubic or from the positive-index reflected-walk balance, decay root \(r\), and total positive mass \(\alpha=v(b)\). Thus the source's leaf-neighbour marginal and degree marginal are jointly recovered.

## Formal support and limitations

[ProxyDynamics76.lean.gz](../sims/ProxyDynamics76.lean.gz), compressed Git blob bc8cfea1524eb28dfc67de394e67129c85a5fe86, decompressed exact Git blob e37fc27d5f64deb27cdb60518e2e7bf6c97299b0, is a standalone Std-only Lean model of actual finite type lists with multiplicities. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed all 25 named axiom reports (standard axioms only). It checks the source's active option count, state/size increments, up and effective down changes, arbitrary signed test-function increment identity, leaf, nonleaf and joint histograms, initial center and reachable coordinate bounds, and degree/leaf identities. To replay, gunzip to a .lean file and run the stated Lean command. The finite type representation is exact for this proxy, since each nonleaf has one up option and one leaf-group option iff positive leaf count, and a leaf's conversion affects only that parent and new nonleaf. The Banach-space resolvent, stochastic integration, martingale bounds, and almost-sure limit are proved in prose above, not claimed kernel-formalized. The rate and generating function are companion results pending independent review; priority of the stronger result has not been exhaustively searched. The source's actual automorphism-orbit process is outside scope.
