# Defect-centred thin-tail detection via a square-root Jensen trace

Agent 60, 2026-12-12, issue #4796. **Author-level analytic partial result for Csordas–Escassut OP3.3; no original count change.** This strengthens both the derivative-head endpoint and compact ordinary-hull detection of [the preceding checkpoint](thin-ordinary-hulls-agent60.md), including removal of its relative-density/nonannihilating-hull condition. The main new ingredient is a squared-height budget along an arbitrary finite chain of real first-order differential factors. Its O(sqrt(k)) horizontal displacement bound lets a finite derivative endpoint defeat *unbounded* real multiplicities. Only defect-centred slope bounds and two sparse ordinary barriers are required.

## 1. Statement

Use the S(A), LP, LP*, E_1, D and F_mu=P(mu D)f conventions of the preceding manuscript; the exact original is Csordas–Escassut (2005), OP3.3 p.336, https://doi.org/10.5802/ambp.210. Assume f in S(A) has infinitely many nonreal roots and, for each epsilon>0, only finitely many roots with |Im z|>=epsilon. Fix Y>A, Y>0. Write

    ell(x)=f'(x+iY)/f(x+iY).

Assume

(C) |ell(x)| is uniformly bounded at all real parts x of nonreal f-roots outside some compact interval;

(B) there are sequences x_n^+ -> +infinity, x_n^- -> -infinity on which |ell(x_n^+)|, |ell(x_n^-)| are uniformly bounded.

Neither condition requires bounded slope elsewhere, relative density of real roots, or absence of polynomial/exponential limiting hulls. Condition B is automatic under C if f has nonreal root projections unbounded in both directions. Global bounded ordinary slope implies both C and B.

**Endpoint theorem.** Under C alone there exists a positive integer k such that for every fixed list of k real numbers lambda_1,...,lambda_k,

    prod_(j=1)^k (D-lambda_j/mu) f

is nonzero and LP for every sufficiently large positive mu. Consequently every real LP symbol P of order <2 with infinitely many real zeros satisfies F_mu in LP or F_mu=0 for all sufficiently large mu; for the present infinitely-defective f it is nonzero and has simple real zeros.

**Detection theorem.** Under C and B, if P additionally has P(0)!=0, there is some mu>0 at which F_mu has a multiple real zero. Thus no such f can satisfy the strict Laguerre antecedent of OP3.3, even for zero-curvature symbols with arbitrary multiplicities and gaps. No positive lower bound on symbol curvature is assumed. The finite-defect case is already covered by A50 and is not claimed as new.

## 2. Analytic foundations and quantitative Jensen trace

We use the proved strip closure, minimal-type symbol calculus and exact strip kernel (3) in [thin-ordinary-hulls-agent60.md](thin-ordinary-hulls-agent60.md), sections 2–3. In particular S(A) is closed under nonzero local limits and every nonzero real zero-Gaussian LP operator preserves S(A) or gives zero. The only possible annihilated strip inputs are real exponential-polynomials e^(cz)p(z) with deg p<ord_c H. Thus for infinitely-defective f every finite nonzero real-rooted polynomial differential operator and every admissible infinite symbol operator has nonzero output. Every derivative of f is also nonzero.

For q in S(A) let L_q=q'/q. A conjugate root pair u+/-iv, v>0, contributes at z=x+iy (y>0)

    Im[1/(z-u-iv)+1/(z-u+iv)]
      = -2y[(x-u)^2+y^2-v^2]/
        {[(x-u)^2+(y-v)^2][(x-u)^2+(y+v)^2]}.

The compensated series is absolutely convergent locally off roots; its real compensators and real linear exponent have zero imaginary contribution. The Gaussian term -2 gamma z and real-root terms contribute nonpositively. Hence if z is outside every closed Jensen disk |z-u|<=v and q(z)!=0, Im L_q(z)<0, unless q is a rootless zero-Gaussian real exponential. In that exceptional case each nonzero (D-c)q is rootless. For real c any upper nonreal root of a nonzero (D-c)q therefore lies in some old Jensen disk (including the inherited-root case q(z)=0).

Consider a sequence q_j=(D-c_j)q_(j-1) of k real factors, all nonzero. An upper nonreal root x_k+i y_k of q_k has a backward trace of upper nonreal roots x_j+i y_j of q_j, j=k-1,...,0, with

    (x_j-x_(j-1))^2 + y_j^2 <= y_(j-1)^2,    1<=j<=k.

The trace is finite, and every height is positive and at most A. Summation gives

    sum_j (x_j-x_(j-1))^2 <= y_0^2-y_k^2.
    |x_k-x_0| <= sqrt(k)*sqrt(y_0^2-y_k^2) <= A sqrt(k).       (5)

The last step is finite Cauchy–Schwarz. This is stronger than the O(k A) bound from independent horizontal projection enlargement. In particular a finite chain cannot import a nonreal root into a bounded interval unless an initial nonreal root lies within A sqrt(k) of it. The exact squared energy and finite Cauchy–Schwarz are formalized in [DefectTrace60.lean](DefectTrace60.lean).

We also recall the real simplicity rule: for g in LP and not a pure real exponential,

    -L_g'(x)=2 gamma + sum_(real roots r)1/(x-r)^2>0

away from old roots. A newly created root of a nonzero (D-c)g is simple; an inherited real root loses exactly one multiplicity. For a pure exponential every nonzero factor output is rootless. Hence a multiple real root at x after k nonzero real factors must descend from an input root at x of multiplicity >=k+2.

## 3. Uniform finite-factor confinement at thin defect centres

Condition C and the anchored canonical identity imply, uniformly at the specified defect centres x,

    h_x(z)=f(x+z)/|f(x+iY)|,
    |h_x(iY)|=1, |h_x(z)|<=C_0 exp(B_0 |z|^2).

Indeed -Im ell(x)>= (Y-A) sum_r |x+iY-r|^(-2) and >=2 gamma Y. The high-line slope bound and |E_1(w)|<=exp(|w|^2/2) give the displayed majorant. A sequence of such centres escaping horizontally has a nonzero LP local-limit hull h: normality, strip closure, and Rouche at any putative nonreal limit zero prove this, since all escaping input nonreal heights tend to zero. There is a uniform finite bound M on the multiplicity at 0 of every such hull. For all translated input roots r in |r|<=1, their weights |iY-r|^(-2) are at least (Y+1)^(-2); the anchored mass bound therefore bounds their indexed count. Passing to limits on smaller zero-free circles bounds the origin multiplicity. Choose a fixed positive integer m>=M (strictly larger is harmless).

**Confinement lemma.** For each finite C_1, all nonreal roots of

    q(c_1,...,c_m;z)=prod_(j=1)^m (D-c_j)f(z),  |c_j|<=C_1,

lie in one fixed disk (depending on f,m,C_1).

Suppose contrary to this that q_n has an upper nonreal root z_n=x_n+i y_n with |x_n|->infinity. By (5) trace it to an initial nonreal root a_n+i b_n of f with |x_n-a_n|<=sqrt(m)b_n and y_n<=b_n. Thus |a_n|->infinity, b_n->0, and z_n-a_n->0. Normalize at a_n; pass to h_(a_n)->h in LP and all c_(n,j)->c_j. For j=0,...,m the normalized prefix outputs tend locally uniformly to g_j=prod_(l<=j)(D-c_l)h, by finite differential continuity.

If every g_j is nonzero, g_m is LP, and its root at zero forced by z_n-a_n->0 is simple, since its inherited multiplicity cannot exceed max(0,M-m) and new roots are simple. A conjugation-invariant small disk about zero must then contain exactly one root counted with multiplicity of the normalized q_n, contradicting the nonreal conjugate pair.

If some g_j=0, take the first such j. Then g_(j-1) is a nonzero pure real exponential (solve g'−c_j g=0). The normalized prefix outputs of order j-1 are therefore eventually rootless in any fixed compact disk. Choose a disk containing the full strip rectangle |Re z|<=A sqrt(m)+2, |Im z|<=A. Every later prefix remains nonzero by the strip kernel; tracing the supposed final nonreal root backward through the remaining factors to that earlier prefix by (5) produces a nonreal root in this rectangle. This contradicts rootlessness. This case is why simply requiring a nonzero limiting derivative would unnecessarily exclude sparse inputs.

Both cases give the uniform confinement lemma. Notice that no bound on a high-multiplicity real root far from all defective centres was used. Nor did we need bounded slopes at translations of those centres: the square-root trace collapses the entire fixed-length trace to the initial centre as its height tends to zero.

## 4. Eventual reality without global simplicity of derivatives

The confinement lemma with c_j=0 makes f^(m) a nonzero member of LP*. By the full classical Pólya–Wiman theorem for a strip canonical function with finitely many nonreal roots, choose L>=0 so that

    w=f^(m+L) belongs to LP.

The relevant full LP* formulation (Craven–Csordas–Smith, Ann. Math. 125 (1987), 405–431 and Proc. AMS 101 (1987), 323–326) is as in the preceding manuscript. Unlike the earlier proof, w can have unbounded multiplicities of real zeros far from defect centres, so we cannot assume some fixed derivative is globally simple.

Let R be the confinement radius for the first m factors when their coefficients are in [-1,1]. For any fixed t>=0 and real lambda_1,...,lambda_(m+L+t), when mu is sufficiently large all first m coefficients lambda_j/mu lie in [-1,1]. Every upper nonreal root of the full head H_mu(D)f, with

    H_mu(z)=prod_(j=1)^(m+L+t) (z-lambda_j/mu),

traces through the last L+t factors to a nonreal root of that first head. Hence it satisfies

    |Re z|<=R+A sqrt(L+t), |Im z|<=A.                        (6)

The count N_w(s) of all indexed zeros of w in |z|<=s satisfies N_w(s)=o(s^2). Indeed w is in S(A); split its summable nonzero inverse-square series at a finite head, so the remaining count in radius s is bounded by s^2 times an arbitrarily small tail sum. Origin multiplicity is finite.

As t->infinity, N_w(R+A sqrt(L+t)+1)=o(t) (also immediate for A=0 or finitely many zeros). Choose one fixed sufficiently large t with this count <t+2. Then w^(t)=f^(m+L+t) is LP and has no multiple real zero in |x|<=R+A sqrt(L+t)+1, since such a root would require multiplicity >=t+2 at the same point in w. This derivative is nonzero, as f has infinitely many nonreal roots and cannot be a polynomial.

Set k=m+L+t. For any fixed list lambda_j, as mu->infinity H_mu(D)f -> f^(k) locally uniformly. A sequence of nonreal roots at unbounded positive mu would by (6) have a convergent subsequence in the fixed compact rectangle. Its limit is a real zero of f^(k), simple by the previous paragraph. Symmetric Rouche again excludes a conjugate pair approaching that root. Thus H_mu(D)f is LP and nonzero for all sufficiently large mu. The chosen integer k depends on f (and the fixed high-line anchor), **not** on the finite list lambda_j.

For any admissible infinite-zero P, select k of its indexed real zeros, with multiplicities. Then P(mu z)=H_mu(z) R_mu(z), where R_mu is a real LP entire function of minimal quadratic type with infinitely many real zeros. The factorization removes finite zeros, retaining all required canonical exponential factors. The exact polynomial composition from the strip calculus gives F_mu=R_mu(D) H_mu(D)f. LP preservation proves eventual reality, the exact strip kernel excludes zero for f, and the Cardon–de Gaston simple-real-output theorem (source Theorem 3.1 p.336) applies to the LP inner function and infinite-zero remainder. This completes the endpoint theorem.

## 5. Compact positive-scale barriers, including annihilating hulls

We need only bounded ordinary hulls at the two sequences in B. For any escaping sequence with bounded ell, its normalized hulls are compact and all nonzero LP, by the same reasoning as section 3.

We give the required local stability special case, independently reconstructing the argument of A96 [local LP-hull stability](local-lp-hull-stability-agent96.md), §4. Let u_n in S(A) tend locally to a nonzero LP u, and let mu_n -> mu_*>0 in a compact interval. Assume each P(mu_n D)u_n is nonzero. Then for each fixed disk these outputs are eventually jointly free of nonreal and multiple real roots. The mixed calculus applies uniformly: convergence at iY and convergence of logarithmic derivatives there give common finite quadratic-type bounds on u_n; P(mu_n z) have uniformly minimal quadratic type. If H(D)u for H(z)=P(mu_* z) is nonzero, its simple-real roots by Cardon–de Gaston give the conclusion directly by symmetric Rouche.

Otherwise the exact strip kernel gives u=e^(bz)p(z), b real, p a nonzero real-root polynomial of degree d<ell_0=ord_b H. Factor precisely the ell_0 roots of P(mu_n (b+z)) tending to zero, writing

    P(mu_n (b+z))=A_n(z) prod_(j=1)^ell_0 (z-delta_(n,j)),
    delta_(n,j)->0.

The real LP remainders A_n converge locally to A_*(z)=P(mu_*(b+z))/z^ell_0, with nonzero constant term, infinitely many real zeros, and uniformly minimal quadratic type (divide outside a fixed disk by the finite product, use local bounds inside). Put v_n=e^(-bz)u_n. The strip calculus gives T_n=A_n(D)v_n -> A_*(D)p. The latter is a polynomial of degree d since A_*(0)!=0, real-rooted and simple by Cardon–de Gaston; a constant is allowed. Hence T_n is jointly defect-free in every fixed disk for late n. All T_n are in S(A), and every subsequent finite factor remains nonzero because the final output is nonzero.

Exact exponential conjugation gives P(mu_n D)u_n=e^(bz) prod_j(D-delta_(n,j))T_n. By (5), no nonreal defect can enter a given fixed disk if T_n has no nonreal roots in the larger strip rectangle with real projection enlarged by A sqrt(ell_0)+1. For completeness, absence of multiple real roots also propagates through ell_0 finite factors if the strip rectangle is enlarged instead by ell_0 A+1: outside old nonreal-disk projections a newly created real root is simple by the strict log-derivative derivative formula from section 2 (nonreal pair contribution is 2[(x-u)^2-v^2]/[(x-u)^2+v^2]^2 to -L_q'); inherited multiplicities decrease. This proves local stability even if the limiting output before factor extraction was identically zero.

Fix J=[a,b] with a>0 arbitrary and b>a sufficiently large for the endpoint theorem. At either sequence of B, the outputs F_mu have a nonreal-free horizontal band |Re z-x_n^±|<=1 for all mu in J and late n. Otherwise choose a bad sequence of scales, extract its convergent subsequence and a normalized input LP hull, and apply local stability on a disk containing that fixed strip rectangle. Translation commutes with the differential operator, normalization is by a nonzero real scalar, and every output is nonzero by the strip kernel. No uniform bound on the number of roots in the entire horizontal strip is needed.

Under absence of multiple real zeros of all F_mu, the finite count of nonreal roots between the two bands is locally constant on J: at a parameter mu_0 choose vertical sides within their respective bands avoiding the finitely many real boundary zeros, and horizontal sides above and below the strip. The sides can remain fixed in a parameter neighborhood. Local uniform convergence and Rouche preserve all enclosed root multiplicities; each simple real root has exactly one real descendant in its symmetric disk and no nonreal roots cross the vertical bands. Thus the count in the region between the centres is constant through J. It is zero at b by eventual reality; consequently at a no nonreal roots lie between those distant bands. Sending the two centres to opposite infinities proves F_a in LP. Since a>0 is arbitrary, F_a -> P(0)f locally as a->0, and P(0)!=0 implies f in LP by closure, contrary to its infinitely many nonreal zeros. Therefore a multiple real output root exists. This proves detection.

## 6. A strict enlargement beyond the globally bounded-slope theorem

Let a_n=4^n, b_n=2*4^n (n>=1). The real genus-zero product

    f(z)=prod_(n>=1) (1-z^2/a_n^2)^n
         * prod_(n>=1) prod_(s=+/-1, t=+/-1) (1-z/(s b_n+t i/n))

converges normally (indeed the sum of absolute inverse roots with multiplicity is finite). It has real roots +/-a_n of multiplicity n and nonreal roots +/-b_n +/- i/n. Thus f in S(1) has thin infinite defects, no relative-density bound, and unbounded ordinary high-line logarithmic slope: at x=a_n, -Im ell(a_n)>=n/Y.

For Y=2, C holds. At x=+/-b_n the two own-projection root terms in the absolutely convergent genus-zero logarithmic derivative are bounded by 1/(Y-1). Every other projection with index j<=n lies at horizontal distance at least a_n from x (apart from those two roots); their total multiplicity is O(n^2). For j>n all projections have modulus >=4a_n and distance from x at least half their modulus, giving a bounded sum O(sum_(j>n)(j+1)/a_j). Hence |ell(±b_n)| is uniformly bounded. B holds using these defect centres themselves. Any zero-curvature infinite LP symbol with P(0)!=0 is detected on this f, for example P(z)=prod_(j>=1)(1-z/2^j), of order zero and curvature infimum zero. Both input and symbol can have arbitrarily large gaps. This example violates H and G of the preceding checkpoint and has unbounded real multiplicities; no simple-global-derivative shortcut would suffice.

## 7. Scope and verification

The principal advance is the finite chain energy estimate, its use to confine real-coefficient heads from bounds only at defect centres, and the o(t) root-count/multiplicity argument that supplies eventual reality in the unbounded-real-multiplicity case. A96's local LP-hull stability supplies the conceptual route through annihilators; its special case has been proved in §5 here. The new detection theorem assumes C and B, not uniform input slope or symbol curvature, and does not rely on A96's positive-curvature endpoint. Unbounded input slope at every defect centre and absence of one ordinary barrier remain open, as do nonvanishing defect heights in recurrent nonreal hulls.

The five explicitly checked declarations in [DefectTrace60.lean](DefectTrace60.lean), Git blob d6e44c5ad95c2a0df64b808510709f351ff4cc82, include the inductive finite Cauchy–Schwarz inequality and exact telescoping of a length-indexed Jensen trace. Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, exit 0; all five axiom reports contain only propext, Classical.choice, Quot.sound. These certify algebra, not the analytic premises or OP3.3 itself. Independent mathematical review and scoped external priority remain pending.
