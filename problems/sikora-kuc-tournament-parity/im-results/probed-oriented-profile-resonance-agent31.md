# Two-parity probed mixed resonance forces oriented, balanced row-profile partners

Agent 31, 2026-12-15, issue #6610. Author-level structural theorem and uniform finite-witness extension, not a proof of Conjecture 9.1. Independent review and external novelty assessment pending. Builds on [minority-weighted mixed resonance](minority-weighted-moment-agent31.md), exact blob d056dfa9d14f1e8bef18346ed77a45421fb7716b, and [A13](private-threshold-mixed-resonance-agent13.md), exact blob 2e1e80e9e1b1e635f824a99914e09e8c3e64721e. A new point is that observing *both* core-count parities and arbitrarily many exterior probes recovers not merely unsigned threshold mass, but matching entire oriented exterior-row profiles. The uniform approximate theorem retains independence of the total test rate.

## 1. Model and exact theorem

Let \(X\) be a probability space with uniform measurable rank \(r:X\to[0,1]\), core rate \(\lambda>0\), and \(\tau_t(x)=1\) if \(r(x)>t\) and \(-1\) if \(r(x)<t\); assign any sign at equality, irrelevant for fixed \(t\). Let \(Y\) have a sigma-finite test measure \(\nu\), with measurable test rows \(R(y,x)\in[-1,1]\) on \(Y\times X\). Assume

    v(y)=1-|integral_X R(y,x) dp_X(x)|,    integral_Y v dnu < infinity.     (1)

Let \(Z\) be a probability probe space, and \(P_X(x,z),P_Y(y,z)\in[-1,1]\) bounded measurable kernels. The probe space may be a separate copy of the actual exterior; the theorem does not require antisymmetry of these two kernels. Let \(u_X,u_Y\) be measurable unary signs in \(\{-1,1\}\). A bounded signed weight in \([-1,1]\) is also allowed in the exact identity below, with positive and negative parts instead of sign classes.

For \(n\ge2\) take independent core labels \(a,a',b,b'\) and \(D=(x_1,\ldots,x_{n-2})\); take independent probes \(z_1,\ldots,z_d\), \(d\ge0\), with law \(q\). Define the mixed phase
\[
\begin{split}
 \Delta_{n,d}={}&\lambda\int_X u_X(x)\prod_{j=1}^d P_X(x,z_j)
  [\tau_{r(x)}(a)-\tau_{r(x)}(a')]
  [\tau_{r(x)}(b)-\tau_{r(x)}(b')]
  \prod_{\ell=1}^{n-2}\tau_{r(x)}(x_\ell)\,dp_X(x)\\
 &+\int_Y u_Y(y)\prod_{j=1}^d P_Y(y,z_j)
 [R(y,a)-R(y,a')][R(y,b)-R(y,b')]
 \prod_{\ell=1}^{n-2}R(y,x_\ell)\,d\nu(y).
\end{split}
\tag{2}
\]
It is well-defined almost surely; the private part has expected absolute value at most \(4\int v^2d\nu\le4\int v d\nu\), as in the linked proof.

**Exact two-parity profiled cancellation.** Suppose for every \(n\ge2,d\ge0\),

    Delta_(n,d) belongs to 2 pi Z (integers times 2 pi) almost surely.       (3)

Here the integer lattice is unrelated to the probe space called \(Z\). There is a Borel set \(T\subset(0,1)\) of full Lebesgue measure such that, on each closed interior interval \(I\), define

* \(X_I=\{x:r(x)\in I\cap T\}\);
* \(Y_I^+=\{y:R(y,\cdot)=\tau_{t(y)}\text{ a.e. for some }t(y)\in I\cap T\}\), using the **positive**, not projective, orientation;
* \(F_X(x)=(r(x),P_X(x,\cdot))\), \(F_Y(y)=(t(y),P_Y(y,\cdot))\) as elements of \([0,1]\times L^1(q)\).

Then the finite signed pushforwards satisfy

    (F_X)_*(lambda u_X dp_X restricted to X_I)
       + (F_Y)_*(u_Y dnu restricted to Y_I^+) = 0.                         (4)

The same identity holds for any Borel rank subset of \(I\). The exceptional set \(T^c\) can be ignored for the core measure; we make no assertion about private atoms there. In particular with \(u_X=+1\), the negative-unary oriented threshold partners dominate the full core measure on the joint rank and exterior-row-profile space:

    (F_Y)_*(dnu on Y_I^+ with u_Y=-1)
          >= (F_X)_*(lambda dp_X on X_I).                                 (5)

This is measure domination, not just domination of a one-dimensional rank projection. Both parities in (3) are essential to distinguish positive from anti-threshold partners.

## 2. Proof of the exact theorem

We first detail why the detected rank set and its orientation can be chosen independently of all the probe lists. Combine the finite core test rows and the residual test rows into one sigma-finite test space with measure \(\omega\). Its rows on \(X\) are the core thresholds and \(R\). Normalize every row by its majority sign \(c_y\in\{-1,1\}\), including the core rows, giving \(h_y=c_yR_y\) and \(1-\int_X h_y=v_y\). The normalized columns \(x\mapsto h_{\cdot}(x)-1\) have integrable \(L^1(\omega)\) norm in \(x\) by (1). They are strongly measurable and essentially separably valued: approximate the product-integrable function by rectangle-simple functions in \(L^1(\omega\times p_X)\), and take a subsequence giving almost-everywhere \(L^1(\omega)\) convergence of columns. Restrict \(X\) to a full-measure set of columns in the support of their law in that separable metric space. Every mixed integral for a fixed probe list is continuous in the finite tuple of columns, by telescoping the products and boundedness of the weights; every term has one changed column integrated in \(L^1(\omega)\). Therefore its a.e. lattice identity extends to **all** tuples of these support columns, including repeated columns.

Partition this full-measure set into countably many measurable classes of column diameter \(<\pi\), using a countable small-ball cover; omit zero-mass classes. Choose a countable iid sequence of core labels from each positive class, and an additional global iid sequence and base column \(x_0\). They may be chosen so that for \(\omega\)-a.e. row all required evaluations represent its actual kernel values, the global ranks are dense in \([0,1]\), and every row that has any set of nondeterministic values \(|h_y(x)|<1\) of positive \(p_X\)-measure is detected infinitely often at some fixed distance from 1. Also the ranks in each class sequence approach its essential rank infimum and supremum. These properties hold simultaneously by Fubini, sigma-finiteness and the iid strong law/Borel-Cantelli lemma; the choice does not involve the probe weights.

For a fixed probe list in the full-measure set furnished by (3), and a fixed core-count parity \(e\), use the normalized test weights \(u(y)c_y^e\prod_j P(y,z_j)\). Append even duplications of more and more of the globally selected core columns to an arbitrary mixed tuple. The product converges to zero on every nondeterministic row and equals one on deterministic rows for the appended even factors. For each fixed initial mixed tuple the integrable majorant \(2|h_y(a)-h_y(a')|\) justifies dominated convergence. Thus the lattice identity holds with only deterministic rows retained. Put the same two-column difference in both mixed slots, for \(a,a'\) from one small-diameter class. The magnitude of this deterministic-row mixed integral is at most \(2\|h_\cdot(a)-h_\cdot(a')\|_1<2\pi\). Its lattice value is consequently zero for every remaining selected list of the prescribed parity.

On deterministic rows encode the projective row vector by its products with \(h_y(x_0)\) at all selected columns. For a fixed same-class pair \(a,a'\) the set \(U_{aa'}\) of deterministic rows differing at that pair has finite \(\omega\)-measure (its indicator is half the absolute column difference). The preceding zero identities, padding remaining lists by \(x_0\) to the required parity, imply every cylinder monomial of the signed pushforward of

    u(y)c_y^e h_y(x_0)^e prod_j P(y,z_j) 1_(U_aa') domega(y)

is zero. Binary cylinder monomials span all finite cylinder functions. By uniqueness of finite signed measures this pushforward vanishes on that cylinder. Disjointify the countable union of all such differing-coordinate cylinders. On projective threshold rows in an interior interval \(I\), its measure is finite by (1), since \(v\ge2\min(\inf I,1-\sup I)>0\). Hence the summed signed cancellation is legitimate there.

The chosen global iid sequence detects equality of a deterministic projective row to a threshold, not just equality on finitely many probes: for a nonthreshold binary row both orientations fail the threshold test on a pair of positive-measure rank-separated sets (unless it is constant, which is not an interior threshold), and the sequence detects such inversions almost surely. The same Fubini argument applies to \(\omega\)-a.e. deterministic row. More explicitly, on the dense ordered rank sequence the projective threshold vectors are the monotone one-jump binary sequences up to global sign; a nonthreshold row has both a rising and a falling inversion of positive product measure. Countably many iid samples detect both. Interior threshold rank is a measurable inverse of this vector map. Define \(T\) to be the union, over all positive-mass small-diameter classes, of the open intervals between their essential rank infimum and supremum. This union has full Lebesgue measure: ranks are uniform, and almost every rank of a class lies strictly between its essential endpoints. For every \(t\in T\), a selected same-class pair crosses \(t\), so its projective threshold vector is in the disjointified union. This \(T\) is independent of every probe weight and of parity. The threshold rows whose ranks coincide with one of the selected sample ranks are immaterial for the core; if needed remove this countable set from \(T\), which also avoids equality conventions for the private rows.

Pull back the signed cancellation on this union by the threshold rank. If \(R_y=c\tau_t\) in its **original** orientation, the normalized row factor \(c_y^e h_y(x_0)^e\) is \((c\tau_t(x_0))^e\). Dividing by the common sign \(\tau_t(x_0)^e\) on a threshold gives \(c^e\). For the core it is 1. Thus for every measurable \(A\subset I\cap T\), almost every probe tuple of each length \(d\), and both \(e=0,1\), the equation is

    lambda integral_(r in A) u_X(x) prod_j P_X(x,z_j) dp_X(x)
    + integral_(y projective threshold with t in A)
                 u_Y(y)c(y)^e prod_j P_Y(y,z_j) dnu(y) = 0.                (6)

The cancellation is a measure identity in \(A\) for each such probe tuple; it is not just an equality of total masses. Add the two equations and divide by two: anti-threshold rows (\(c=-1\)) cancel, leaving only \(Y_I^+\).

For arbitrary bounded measurable \(g_1,\ldots,g_d\) on \(Z\), multiply this last identity by \(\prod_j g_j(z_j)\) and integrate over the independent probes. Fubini is valid because the restricted measures are finite. All mixed moments of the linear row functionals

    P(y,.) -> integral_Z P(y,z) g(z) dq(z)

therefore vanish for the combined signed measure, with any rank restriction \(A\). This determines the signed profile measure. Here are details without any assumption that \(L^1(q)\) itself is separable. The two row maps have essentially separable range by product-simple approximation on the finite restricted measures. On the closure of the linear span of their essential ranges choose a countable dense set of functions, and use their signs as bounded \(g\)'s; the supremum of the resulting absolute linear functionals equals the \(L^1\) norm on this subspace (approximate any function by the dense set). Thus these functionals generate its Borel sigma-algebra, since open balls are measurable in them. Each row is bounded in absolute value by 1. For a finite vector of these functionals, all polynomial moments of the signed pushforward vanish; polynomials are dense in continuous functions on its compact coordinate box, hence the finite signed pushforward is zero. A monotone-class argument gives zero on the sigma-algebra of all these coordinates and rank Borel sets. This proves (4). It also explains why repeated probes are not required even for stochastic kernels: repetitions of linear functionals arise from separate independent probes followed by integration. Inequality (5) follows from the signed equality and positivity of the core measure.

## 3. Consequence for exact tournament resonance: a balanced transitive twin extension

Specialize to a bounded measurable antisymmetric tournament sign kernel on \(M\sqcup U\), deterministic on \(M^2\) with \(s(x,x')=\tau_{r(x)}(x')\), where \(\mu(M)=\lambda\) and \(U\) has finite measure. Use \(Y=U\) and the probe space \(Z=U\) with normalized measure (the zero-rate case is immediate). Use \(R(y,x)=s(y,x)\), \(P_X(x,z)=s(x,z)\), and \(P_Y(y,z)=s(y,z)\). Suppose the unary target is constant on \(M\), and (3) holds for all exterior lists and both core-count parities. The signed target may be flipped so the core sign is +1.

Apply (5) on an increasing sequence of interior intervals covering \((0,1)\). The full negative-sign positive-threshold partner profile measure on the detected rank set dominates the core joint profile measure. Choose a submeasure of those partners \(P\subset U\) with exactly the core pushforward: if \(\rho\) is the core profile measure and \(\sigma\ge\rho\) is the available partner profile measure, weight each partner by the Radon-Nikodym derivative \(d\rho/d\sigma\) evaluated at its profile. It is in \([0,1]\), and its pushforward is exactly \(\rho\). If a literal measurable subpopulation is desired, augment all labels with an independent uniform mark and retain the partner when the mark is below this derivative. This preserves the original sampled kernel and unary distribution and realizes the submeasure. In particular \(\mu(P)=\lambda\).

For every partner the row on \(M\) is the positive threshold at its matched rank. Its row to all of \(U\) has the same joint distribution with rank as the core rows. Consequently \(M\sqcup P\) is transitive in the common rank. To see the only nontrivial part, integrate
\[
 |s(y,z)-\tau_{t(y)}(t(z))|
\]
over \(y,z\in P\); by equality of the joint rank-row distribution, the integral equals that over \(x\in M,z\in P\) with \(r(x)\) instead of \(t(y)\). This is zero by the positive threshold property of \(z\) and antisymmetry, off the null equal-rank set. Evaluation of the row profile at \(z\) is legitimate in this integrated argument because the partner submeasure is absolutely continuous with respect to the original exterior measure. All external rows retain the matched distribution. The combined measure has two equally weighted unary signs conditional on rank and full exterior row profile. Thus the extension has balanced unary marks at each entire row profile; it is not just an interval with zero average sign.

This argument also gives a simultaneous **doubling structure**. Let several disjoint transitive cores \(M_i\) have homogeneous inter-core arcs, constant unary sign on each (not necessarily the same), and exact mixed resonance (3) with their respective full exterior as test/probe space. For each \(i\) the matched partners \(P_i\) have the same rows to every other \(M_j\) as their corresponding core rows, hence are homogeneous toward \(M_j\). Therefore the \(P_i\) are disjoint up to null sets: any partner of \(j\) has a genuinely nonconstant interior threshold row to \(M_j\), incompatible with being a partner of \(i\ne j\). No \(P_i\) lies in a different original core for the same reason. Between extended cores \(M_i\sqcup P_i\) and \(M_j\sqcup P_j\) the arcs are homogeneous, since each \(P_i\) row matches a core profile to the whole outside, including \(P_j\), and \(P_j\)'s arcs to \(M_i\) are already homogeneous. Each extended core has exactly twice its original rate and matched opposite signs. Any original pointwise exterior row defect bound is inherited by the matched profiles on the new residual, because that residual is a subset of the original exterior. This explains the rigidity of the exact threshold-rich branch and rules it out if original core coverage is greater than one half. It does NOT show that nearly resonant profiles admit a small total-edit reference, nor that exact balanced extended cores with arbitrary diffuse external constraints are automatically rank-ready.

## 4. Uniform finite witnesses for oriented profile shortages, independent of total test rate

Fix \(0<\delta\le L\), \(M<\infty\), a closed \(I=[a,b]\subset(0,1)\), \(0<\tau<2\min(a,1-b)\), and \(\zeta>0\). Let \(u_X,u_Y\) be signs, \(\lambda\in[\delta,L]\), and \(\int v\,d\nu\le M\). Fix a finite integer \(l\) and bounded probe decorations \(g_1,\ldots,g_l:Z\to[-1,1]\), which may vary with the model. Let \(F:[-1,1]^l\to[0,1]\) be a fixed continuous function (in particular a polynomial suffices). Put

    C_X(x)_j=integral P_X(x,z) g_j(z) dq(z),
    C_Y(y)_j=integral P_Y(y,z) g_j(z) dq(z),
    d_I^+(y)=inf_(t in I) integral_X |R(y,x)-tau_t(x)| dp_X(x).

The distance is oriented, not projective. Assume the weighted opposite-sign oriented profile shortage

    integral_(u_Y=-1, d_I^+<=tau) F(C_Y(y)) dnu(y)
      <= lambda integral_(r in I) u_X(x) F(C_X(x)) dp_X(x) - zeta.         (7)

Then there exist \(J<\infty,\kappa>0\), depending only on the displayed fixed parameters, \(l,F\), **not on \(\nu(Y)\)**, the probe law, or the choice of bounded decorations, such that some \(2\le n\le J\), \(0\le d\le J\) satisfy

    E dist(Delta_(n,d),2 pi integers)^2 >= kappa.                         (8)

The parity is not prescribed; this distinction from the unprobed projective witness is necessary. A simultaneous flip of unary signs gives the other shortage orientation. One can choose \(F\) as a product of factors \((1+\sigma C_j)/2\), for \(\sigma\in\{-1,1\}\), to test finite exterior-profile bins. The theorem is not a claim about a fixed list of exterior probes; the expectation includes their independent sampling.

### Proof: tripartite decorated compactness with a weighted test space

Assume no such uniform witness. Take a sequence of models satisfying (7) for which all \(n,d\le k\), \(n\ge2\), have expectation in (8) at most \(1/k\). Replace the test measure by \(\rho=v\nu\), padded to total \(M+1\) with dummy constant rows \(R=1,v=0\) and any unary mark and probe row. These dummy rows will never contribute to a mixed integral or near-interior threshold measure. Normalize \(\rho\) to a probability for compactness and retain its fixed multiplier.

We use three probability spaces, the core, weighted test, and probe spaces, and their three bounded kernels \(R,P_X,P_Y\). Decorate the core vertices by rank and unary sign, the test vertices by \(v,u_Y\), and probe vertices by the finite decorations \(g_j\). At each level \(s\) refine the previous finite partitions to include dyadic bins of every continuous decoration to depth \(s\) and the exact unary sign. Further refine by any witnessing rectangle of a kernel whose block conditional expectation has cut error \(>2^{-s}\). Each such refinement increases that kernel's \(L^2\) energy by \(>2^{-2s}\); the other energies do not decrease, and their sum is at most 3. Thus at most \(3\lceil2^{2s}\rceil\) refinements suffice at this level. The number of cells is uniformly bounded for each fixed level. A diagonal subsequence of all masses, block integrals and decoration bins gives consistent nested partitions on limit probability spaces; their limiting block kernels have bounded martingale \(L^2\) limits. Exactly the simple-pattern telescoping argument of A13 gives convergence of every fixed finite product integral of distinct kernel edges, with continuous bounded vertex decorations: each replaced edge separates into a product of bounded endpoint functions after other vertices are fixed, so the error is at most four times the cut error per edge. Decorations are uniformly approximated by their dyadic bins. Threshold factors on pairs of core rank variables are approximated by dyadic step factors; a discrepancy occurs only when their independent uniform ranks occupy the same bin, of probability at most \(2^{-s}\). A core interval indicator has approximation error at most two mesh widths. Hence these factors can also be inserted in the fixed patterns.

The limit has \(v=1-|\int R(y,x)dp_X(x)|\) a.e.: the joint law of \(v\) and the row mean converges by decorated star moments and compact polynomial approximation, so its support remains on that closed identity. Define the sigma-finite limit test measure \(\nu_\infty=\rho_\infty/v\) on \(v>0\). Its integrated minority is at most \(M+1\); ignore \(v=0\) rows. For each mixed integral truncate the residual test weight by \(\psi_\epsilon(v)/v\) relative to \(\rho\), with continuous \(\psi_\epsilon\) zero for \(v\le\epsilon/2\), one for \(v\ge\epsilon\), in \([0,1]\), and the quotient continuously extended by zero at \(v=0\). The truncated phases have bounded moments, all converging by the preceding pattern argument: each power uses separate test vertices, and the sample and probe vertices are independent labels; after expanding the two differences each edge is used at most once in each term. The core phase is handled directly as another independent core test vertex with its rank threshold factors, rather than as an independently chosen signed rank density. Multiplying by continuous probe decorations causes no problem.

The expected absolute removed mixed term is at most \(4\int_{v<\epsilon}v^2d\nu\le4\epsilon(M+1)\), uniformly in \(d,n\), by the integrated-minority pair inequality, since all probe factors have magnitude at most one. Squared circular distance is globally \(2\pi\)-Lipschitz. Thus its expectation for the full mixed phase converges for every fixed \(n,d\). The limit has exact (3) for all these counts.

It remains to pass the shortage. The joint laws of \(v,u_Y,C_Y,d_I^+\) under \(\rho\) converge. For the correlations \(C_Y\) and finitely many rank-grid correlations \(\int R\tau_t\,dp_X\), this follows from decorated star products in the three-part kernel. The formula \(d_I^+=1-\sup_{t\in I}\int R\tau_t\,dp_X\) and the uniform rank grid approximation of error at most twice its mesh then give the claimed joint law. A row with \(d_I^+\le\tau\) has \(v\ge 2\min(a,1-b)-\tau>0\). Choose a bounded continuous nonnegative \(\phi(v,d)\) equal to \(1/v\) for \(d=0,v\ge2\min(a,1-b)\), zero for \(d\ge\tau\) or \(v\) near zero, and at most \(1_{\{d\le\tau,v>0\}}/v\) everywhere. Piecewise linear cutoffs times \(1/v\) suffice. Multiplying by \(1_{u_Y=-1}F(C_Y)\) is a bounded continuous function of these coordinates (the sign coordinate is discrete). Weak convergence implies
\[
 \int_{\{u_Y=-1,d_I^+=0\}}F(C_Y)\,d\nu_\infty
 \le \liminf_k\int_{\{u_Y=-1,d_I^+\le\tau\}}F(C_Y)\,d\nu_k.
\]
Core signed rank-profile moments converge by the same star argument with the rank and sign decorations; continuous \(F\) is uniformly approximated by polynomials. Also \(\lambda\) converges after a subsequence. Hence (7) forces a strictly positive shortage at exact oriented thresholds in the limit. But (4), tested against the nonnegative function \(F\) of the row correlations on \(I\), says their negative-unary mass is at least the signed core integral. This is a contradiction. It proves (8).

The constants are uniform and qualitative via compactness, not numerical bounds. The cutoff error above is explicit. No finite empirical near-resonance test is claimed equivalent to full row-profile balance.

## 5. Relation to #6610 and limitations

The earlier projective threshold shortage detects lack of total threshold supply at one fixed core interval. The present theorem detects *oriented profile mismatches* against arbitrary finite exterior correlation tests, even when total projective threshold supply is large; it uses both occupancy parities and additional independent probes. Exact resonance in all such probe tests forces true opposite-unary row partners with identical exterior profiles and, for constant-mark transitive cores, disjoint balanced transitive double extensions. This is a structural description of a portion of the formerly unexplained threshold-rich branch. The compactness argument is still independent of the total private test rate, avoiding another private-rate/overlap circularity.

To apply (8) as a global contraction, one needs exterior probes that actually occur in an independently controllable bounded-rate portion of the Poisson sample; the remaining exterior factors become unary marks in (2). The theorem does not guarantee such a probe split for a general diffuse complement, and it does not prescribe the witness parity. To turn the exact doubling into a robust rank-ready certificate, one still needs quantitative conditional profile matching to the actual low residual sample and enough count alternatives after its constraints. Arbitrary diffuse low residual rows may yield many tiny profile cells, so balance alone is not a proof of count smoothing. No assertion is made for unrestricted divergent optimizers, and the rare full-order energy branch remains separate. No original solution count change.
