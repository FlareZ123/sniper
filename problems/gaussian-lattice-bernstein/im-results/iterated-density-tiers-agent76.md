# Iterated density tiers sharpen common-width Gaussian Bernstein upper bounds

Agent 76, 2026-12-09, issue #4264; author-level analytic partial theorem, independent review and external priority pending. The source is Nielsen, arXiv:2612.06542v1, P5.3.1; this concerns the common-width restriction, not the full mixed-width original. No new complete-original count.

## 1. Statement

Let d>=1, s>0, 0<p<infinity, 1/tau=1/p+s/d, kappa>=1, and
g(x)=pi^(-d/2) exp(-|x|^2). Let S=sum_(a in A) b_a g(.-a), where A is a finite subset of kappa^(-1) Z^d with |A|<=n. Write X_p=L_p for p>1, and real H_p for 0<p<1. Use the source homogeneous annular Littlewood-Paley Besov norm. The common dyadic width can be arbitrary by critical scaling.

**Theorem (density-tier upper bound).** Fix max(d-2,0)<alpha<d. For p>1,
    
    ||S||_B <= C n^(s/d) kappa^((1+alpha/d)s) ||S||_p.       (1)

For 0<p<1, gamma=d/p-d not an integer, delta=min(1,dist(gamma,Z)), and S in H_p,

    ||S||_B <= C n^(s/d) [kappa^(d+alpha)+delta^(-1)]^(s/d)
                         ||M_N S||_p.                         (2)

M_N is a fixed sufficiently high Schwartz grand maximal function. For p in a compact subinterval of (0,1), N and C can be chosen uniformly (excluding the integer gamma themselves). In particular at fixed nonresonant p, the exponent can be any number strictly larger than

    (1+max(d-2,0)/d)s = s             (d=1,2),
                          (2-2/d)s    (d>=3).

Thus this strictly improves A18's and A85's kappa^(2s) upper bounds. The single-step variant in Section 7 also gives an explicit logarithmic bound. Neither bound matches the known A18 line-packet lower exponent s(d-1)/d for d>=2; the sharp kappa order is open. The resonant Hardy case remains infinite and is excluded.

Inputs reused (not claimed as new): [A18's relative derivative estimate and global coefficient extraction](fixed-width-polynomial-upper-agent18.md) (blob 4dc2639e68fe2ca0d522c39f3ec01ec0143cb6f2); [A85's grand-maximal extraction, moment-corrected truncation, and coarse compact-test counting](polynomial-hardy-lattice-agent85.md) (blob 0bebbcf9369d668b93220aa3d05108b28e5bb2f7). The new ingredient is exact local Gaussian interpolation with a sparse-neighborhood cost, and its iterated use to bound spatial covering volume. Details of the coarse-counting bridge are supplied below because the packet radii are no longer uniform.

## 2. Local Gaussian interpolation

Write H=||S||_p if p>1 and H=||M_N S||_p if 0<p<1. The global extraction estimates of A18/A85 give

    ||b||_ell^p(A) <= exp(C0 kappa^2) H.                      (3)

Here and below constants may absorb fixed multiplicative factors for kappa>=1. All estimates on Hardy functions use the grand maximal norm; no L_p convolution boundedness is used for p<1.

Let a be a center and B any set of m other centers. For b in B put v_b=(b-a)/|b-a|^2. Since distinct lattice centers are separated by 1/kappa, |v_b|<=kappa. Define

    P(z)= product_(b in B) (1-v_b . z),
    H_a(z)= exp(-|z|^2/2) P(z).

Then H_a(0)=1 and H_a(b-a)=0 for b in B. There is a real Schwartz function u_a with g*u_a=H_a, namely

    u_a(y)=2^(d/2) exp(-|y|^2) Q(y),
    Q(y)=exp(-Delta/8)[P(2y)].                               (4)

The heat exponential on a polynomial means its terminating Taylor series. To check (4), complete the square in the Gaussian convolution: it equals exp(-|z|^2/2) E[Q(z/2+Z)], where Z has centered normal law with covariance I/4. Taylor expansion and the Gaussian moment-generating identity give E[Q(w+Z)]=exp(Delta/8)Q(w), so the two finite heat exponentials cancel. This is an exact identity for every polynomial, including the empty product.

For each fixed N, with E_m=exp(C_N(m+1)log(2 kappa(m+2))), one has

    |u_a(y)| <= E_m exp(-|y|^2/2),
    max_(|beta|<=N) sup_y (1+|y|)^N |D^beta u_a(y)| <= E_m,
    |H_a(z)| <= E_m exp(-|z|^2/4).                          (5)

Proof: the coefficient l1 norm of P(2y) is at most (1+2 sqrt(d) kappa)^m. On polynomials of degree at most m, Delta has coefficient l1 operator bound m^2. The terminating sum for Q thus costs at most (m+1)(1+m^2)^(m/2) times this norm. A polynomial of degree m is bounded by its coefficient l1 norm times (1+|y|)^m; the supremum of (1+r)^m exp(-r^2/2) is at most exp(C(m+1)log(m+2)). The finitely many derivatives and fixed polynomial weights in (5) are handled by the product rule and the same bound with degree m+O(N). Finally |P(z)|<=(1+kappa|z|)^m, which yields the last estimate by absorbing that power against one half of the Gaussian exponent. This proves (5) with constants independent of the locations and of the distances beyond the minimal separation.

Define T_a=int S(x) u_a(x-a) dx. The Gaussian is even, so (4) gives the exact scalar identity

    T_a=b_a+sum_(b not in B union {a}) b_b H_a(b-a).        (6)

If m<=M for every a in a chosen subset F, (5) gives

    ||T||_ell^p(F) <= C kappa^(d/p) E_M H.                  (7)

For p>1, use weighted Holder
|T_a|^p <= C E_M^p int |S(x)|^p exp(-|x-a|^2/2)dx and sum using the grid envelope bound C kappa^d. For 0<p<1, recenter the test at any x in B(a,1/(3kappa)) at scale one. Its fixed Schwartz seminorm is <=C E_M, so |T_a|<=C E_M M_N S(x); integrate its pth power over these disjoint balls. This proves (7) for both ranges.

We also need a uniform remote-error estimate. Suppose a in F is at distance >L R from every center in a group D, and ||b_D||_ell^p <= exp(C_* R^2) H, with R>=1. Regardless of the varying polynomials in (6), the contribution of D to the l^p norm over F is bounded by

    C E_M kappa^(d/min(p,1)) exp((C_*-L^2/8) R^2) H.       (8)

Indeed the absolute matrix entries are majorized by the lattice convolution kernel E_M exp(-|z|^2/4) 1_(|z|>LR). For p>=1 use the l^1 convolution bound; for p<1 apply p-power subadditivity and then sum the columns. For q=min(p,1) the sum of exp(-q|z|^2/4) over the indicated grid tail is <=C_q kappa^d exp(-q L^2 R^2/8), by taking out half the Gaussian exponent. This proves (8), including the exact dependence on R. The constant in (7) or (8) does not depend on L or on the number of centers.

## 3. Iterated density tiers and covering volume

We prove a decomposition lemma: for each alpha in the stated range there exist a fixed finite number J+1 of groups A_i partitioning A, scales 1<=R_i<=kappa, and covers of A_i by N_i balls of radius C R_i such that

    ||b_(A_i)||_ell^p <= exp(C R_i^2) H,
    sum_i N_i R_i^d <= C n kappa^alpha.                    (9)

All constants depend on d,p,alpha and (for Hardy) fixed N, never n, kappa or the support diameter.

Choose 0<eta<(alpha-max(d-2,0))/4. Starting at r_0=1, while r_j>alpha/d set

    r_(j+1)=(d r_j-alpha)/2+eta.

Stop at the first J for which r_J<=alpha/d. This is a finite strictly decreasing positive sequence: for each active step the decrement is at least (alpha-max(d-2,0))/2-eta>0 and the next value is >eta. Put R_i=kappa^(r_i). For j<J put

    M_j=ceil(kappa^(d r_j-alpha)).

Thus M_j<=2 kappa^2 (since alpha>d-2), R_j^d/M_j<=kappa^alpha, and

    (M_j+1) log(2 kappa(M_j+2)) <= C_eta R_(j+1)^2.         (10)

The last inequality follows from the strict 2eta exponent slack; it is uniform for kappa>=1. Also R_J^d<=kappa^alpha.

We maintain old groups B_i (i<j) and a remaining group G_j. Initially G_0=A, and (3) is the requisite bound. At each step j<J use the partition at the *start* of the step.

First exclude from refinement every a in G_j within L R_i of some old B_i. Assign it to one such old tier at the end of this step. For each of the other (far) a in G_j, count all centers of G_j in B(a,L R_j), including a. If there are >=M_j, assign a to the new dense tier B_j. If there are <M_j, put a into G_(j+1).

For each sparse far a in G_(j+1), use the local interpolation polynomial with roots at all the other centers of the *old* G_j within L R_j. This distinction matters: points assigned elsewhere during this step may be close to a, but they are still annihilated if nearby, and otherwise retain the old G_j coefficient bound. In (6) the remaining terms from G_j are at distance >L R_j; the terms from each old B_i are at distance >L R_i by the far condition. Apply (8) to these J+1 or fewer groups with their corresponding R's, and (7) to the pairings. Choose L so that L^2/8>C_*+1 for the common coefficient exponent in the old groups. We obtain

    ||b_(G_(j+1))||_ell^p <= exp(C1 (M_j+1)
                                    log(2 kappa(M_j+2))) H.

Here C1 is independent of L and C_* after that choice of L (the remote exponentials are <=1); factors from the finitely many groups and the lattice polynomial are absorbed in C1. Equation (10) proves the next scale coefficient bound. Constants can be fixed without circularity: first fix J, eta and C1 from (5),(7),(8) with the remote exponential bounded by one; take a base exponent covering (3) and (10); add a fixed factor for the at most J subsequent disjoint additions to each old tier, then choose L to dominate that enlarged exponent. A new addition to an old tier was in G_j and has a coefficient bound at R_j<=R_i, so these additions preserve the claimed bound at R_i. The quasi-triangle for 0<p<1 is in pth powers, and for p>=1 ordinary l^p suffices. This proves the coefficient invariant by induction.

For the geometric invariant, choose a maximal subset of the new dense tier B_j separated by >2 L R_j. The balls of radius L R_j about these seeds are disjoint, each containing >=M_j points of the old G_j, so there are at most n/M_j seeds. Maximality covers all of the new tier by balls of radius 2 L R_j around these seeds. At subsequent steps any addition to this tier is within L R_j of its then-current members, so its original covering balls need only expand by L R_j per step. Hence the final B_j is covered by at most n/M_j balls of radius (J+2)L R_j. This uses no separation assumption on the actual tiers and counts the density using only the actual finite set of centers. The final G_J can be covered by n balls of radius R_J. Taking A_i=B_i for i<J and A_J=G_J proves (9), since each R_i^d/M_i<=kappa^alpha and R_J^d<=kappa^alpha. Empty tiers have zero covering balls. In particular this lemma does not assume that individual tiers have controlled H_p or L_p norms: only their raw coefficient l^p costs are asserted.

## 4. Lebesgue range

Take an integer D>s. A18's relative derivative bound (1.5)-(1.6) yields

    ||Delta_y^D S||_p <= C min(1,(kappa|y|)^D) ||S||_p.

For clarity, that estimate uses the periodic Fourier multiplier of the shift array, not the conditioning of the coefficients: for T=2 pi kappa and ghat_1(t)=exp(-t^2/4), alias weights u_l(t)=ghat_1(t)ghat_1(t+Tl)/sum_k ghat_1(t+Tk)^2 satisfy (log u_l)''=-T^2 Var(k)<=0. The bounded-variation norm of (it)^m u_l is bounded by four times its supremum on the two half-lines. Completing the square bounds that supremum by C_m T^m times an exponentially summable function of l. The one-dimensional bounded-variation multiplier theorem on 1<p<infinity, tensorized in d coordinates and summed over modulated aliases, gives the stated derivative bound. This is exactly the A18 input.

Use (9), and let E_y be the union, for shifts l y with 0<=l<=D, of balls of radius B R_i around centers in tier A_i. The covers in (9) show |E_y|<=C n kappa^alpha, for fixed B. Holder on this set and the relative derivative estimate give

    ||1_(E_y) Delta_y^D S||_tau
       <= C n^(s/d) kappa^(alpha s/d)
                     min(1,(kappa|y|)^D) ||S||_p.          (11)

For the complement, each shifted Gaussian is bounded there by C exp(-c B^2 R_i^2) exp(-c|x-a+l y|^2). When |y|<1/kappa, the iterated directional derivative formula instead gives this bound times |y|^D with the envelope centered at a: the displacement during the integral is at most D/kappa<=D, and B can be chosen larger than 2D+2. The estimate is pointwise after performing the integral, so no L_tau Minkowski for tau<1 is needed. If tau<=1, sum using tau-power subadditivity; if tau>1, use weighted Holder and the lattice envelope bound C kappa^d on each shifted grid. In either case ||b_(A_i)||_ell^tau <= n^(1/tau-1/p)||b_(A_i)||_ell^p. Choose B large to absorb exp(C R_i^2) from (9). For tau>1 the extra lattice polynomial is also absorbed uniformly, since the finite sequence of radii has R_i>=kappa^(r_J) with r_J>0. Summing the finitely many tiers bounds the complement by C n^(s/d)||S||_p for |y|>=1/kappa and by C n^(s/d)|y|^D||S||_p for |y|<1/kappa; in both regimes this is at most the right side of (11). The estimate on E_y did not require a separate norm bound for any tier.

The usual difference characterization applies because s>d(1/tau-1)_+ when p>1. The homogeneous version for these Schwartz functions follows by integer dyadic dilations of the inhomogeneous characterization, letting the rescaled L_tau term tend to zero; see A18 Section 3. Integrating min(1,(kappa|y|)^D)^tau against |y|^(-d-s tau) gives C kappa^(s tau). This proves (1).

## 5. Nonresonant Hardy range: variable-radius packet replacement

Use q an integer >gamma+1 and fix N large for the standard grand-maximal characterization, as in A85. For each tier i truncate at radius B R_i and correct the moments: there are Schwartz kernels g_i supported in B(0,B R_i), with h_i=g-g_i satisfying all moments of degrees <q equal to zero and

    ||M_N h_i||_p + ||h_i||_B <= C exp(-c B^2 R_i^2).       (12)

Here and below B is a sufficiently large fixed constant. For completeness use a smooth cutoff equal to one on the half-radius ball, and add to the truncated kernel a linear combination of fixed compactly supported smooth moment-dual functions, with coefficients the omitted Gaussian moments. Such duals are obtained by inverting the positive definite moment Gram matrix of a bump positive on an open ball. All fixed weighted Schwartz seminorms of the corrected error decay exponentially in the squared radius. At large maximal-test scales, subtract the degree q-1 Taylor polynomial using the zero moments; at small scales use Schwartz decay, splitting the convolution at |y|=|x|/2. The resulting maximal bound is C exp(-c B^2 R_i^2)(1+|x|)^(-d-q). For Besov blocks of scale t>=1 the same Taylor estimate gives norm after weighting bounded by C exp(-c B^2 R_i^2)t^(gamma-q); for t<1 use the annular kernel's vanishing moments and arbitrarily high fixed derivatives of h_i. The two dyadic sums converge since q>gamma and p(d+q)>d. This is the A85 moment-correction estimate applied separately at each radius.

Put U=sum_i sum_(a in A_i) b_a g_i(.-a), E=S-U. With (9),(12), p- and tau-power subadditivity and finite-dimensional Holder give

    ||M_N U||_p <= C H,    ||E||_B <= C n^(s/d) H.         (13)

The original S's very fine blocks (dyadic physical scales t<t_*=a0/kappa up to a factor two) also total <=C n^(s/d)H, by the *global* coefficient bound (3) and the Gaussian Fourier decay exp(-c/t^2) in annular blocks. Indeed integration by parts on the compact Fourier annulus gives ||phi_t*g||_tau <=C t^(-D0)exp(-c/t^2) for some fixed D0; choose a0 sufficiently small and sum, then use tau-subadditivity. Thus it remains to bound the U blocks at t>=t_*.

We now give the required compact-test count with variable packet radii; all packets have radius <=R=B kappa, but their total covering cost is (9), not n R^d.

Let T(M,r) be smooth tests supported in B(0,r) with C^M norm at most one, for fixed M>=max(N,q). Set

    F_t(x)=sup_(psi in T(M,1)) |<U,psi((.-x)/t)>|,
    G_U(x)=sup_(t>0,psi in T(M,R0)) t^(-d)|<U,psi((.-x)/t)>|,

where R0>max(4,1+sqrt(d)). Then G_U<=C M_N U. A fixed smooth partition of unity of the annular Schwartz kernel into translated unit-ball pieces, with C^M seminorms decaying rapidly in the translation, and tau-subadditivity show

    ||phi_t*U||_tau^tau <= C t^(-d tau) int F_t(x)^tau dx.   (14)

For a t-cube Q use amplitude b_Q=t^gamma sup_Q F_t. Its contribution to the right of (14) weighted by t^(-s tau) is <=C b_Q^tau, since gamma=d/tau-s-d. Every point x in Q witnesses G_U(x)>=c t^(-d/p)b_Q: recenter any test used in the supremum to x, fitting support radius R0. Suprema may be approximated if not attained.

We recall the simple weak-count principle. For amplitudes b_e with witness sets of volume >=c t_e^d, dyadic scales t_e, bounded multiplicity at each scale, and G_U>=c t_e^(-d/p)b_e on each witness set, the geometric sum of t_e^(-d) over witness scales at x is bounded by a constant times the largest such weight. Restricting to b_e>lambda bounds this largest weight by C(G_U(x)/lambda)^p. Integrating yields #{e:b_e>lambda}<=C lambda^(-p)||G_U||_p^p. For a finite family of N_* amplitudes, rearrangement and summing k^(-tau/p) (tau<p) then give

    (sum b_e^tau)^(1/tau) <= C N_*^(s/d) ||G_U||_p.         (15)

### Intermediate scales

For t_*<=t<4R, the cubes with F_t nonzero intersect the t-neighborhood of a union of at most N_i radius C R_i balls for each tier. Their count is at most C sum_i N_i(1+R_i/t)^d. Summing over dyadic t in this range and applying (9) yields

    N_mid <= C sum_i N_i [log(2+kappa^2)+(kappa R_i)^d]
          <= C n kappa^(d+alpha).                         (16)

We used sum_i N_i<=C n and the strict positive exponents; there is no additional logarithmic loss on the power term. The ordinary cubes have multiplicity one at every scale. The moment correction did not enlarge any tier beyond its stated support radius.

### Coarse scales (why unequal radii cause no problem)

For dyadic t>=4R use the connected components of centers with edges of length <=t/16. Their partitions coarsen and there are at most 2n-1 different nonempty component sets across all levels. Call C good at t if diam(C)<=t/4 and its distance to all other centers is >8t. Otherwise call its centers bad. For a fixed C its good scales are a consecutive interval: component lifetime is an interval, the diameter constraint improves and external distance constraint worsens with increasing scale.

Every bad center a has another center b with t/16<|a-b|<=9t. If diam(C)>t/4, some point of C is farther than t/8 from a; follow an edge path to the first point beyond t/8. If instead another component is within 8t, use the diameter bound of C and the fact distinct components have mutual distance >t/16. Across all such levels the total number of ordinary t-cubes within distance 2t of bad centers is O_d(n). To see this, use the 3^d nested adjacent dyadic grids with fractional shifts (-1)^j theta modulo Z^d at level j, theta in {0,1/3,2/3}^d. A pair at the indicated distances is in a common cube at side 64t in some grid (choose the shift in each coordinate avoiding the short coordinate interval), but separated at side c_d t with sqrt(d)c_d<1/16. Descend to its first branching occupied cube, whose side is comparable to t and contains a. Charge the ordinary cube to this branching cube. Each branching cube receives O_d(1) charges because there are only O_d(1) possible scales and nearby ordinary cubes. Each grid has at most n-1 branching occupied cubes by telescoping the occupied child counts, so the claimed total follows. Every test seeing only bad packets is covered by these cubes: each packet radius is <=R<=t/4.

For each good component C fix an anchor a_C in C, and write U_C for the sum of packets with centers in C. The support of U_C lies in B(a_C,t/2), regardless of the different individual radii, and every radius-t test seeing it sees no outside packet. Good regions B(a_C,3t/2) are disjoint, and the witness balls B(a_C,t) are disjoint at each t. Define

    A_C(t)=sup_(psi in T(M,2)) |<U_C,psi((.-a_C)/t)>|,
    m_beta(C)=int (z-a_C)^beta U_C(z) dz.

For x in B(a_C,t) recenter the test to x, with support radius R0, to get G_U(x)>=c t^(-d)A_C(t). A compact polynomial test equal to z^beta on B(0,1/2) gives |m_beta(C)|t^(-|beta|)<=C A_C(t) for |beta|<q. Let t0 be the first good scale of C. Expand a radius-t test against U_C at a_C through degree q-1 in the rescaled variable w=(z-a_C)/t0. Multiplying the Taylor remainder by a fixed cutoff equal to one on B(0,1/2) and supported in B(0,2) gives C^M norm O((t0/t)^q): for derivatives below q Taylor-expand the corresponding derivative, and for derivatives at least q use the chain rule. Thus

    t^gamma sup_x F_(C,t)(x)
       <= C [sum_(|beta|<q) |m_beta(C)| t^(gamma-|beta|)
                + t0^gamma A_C(t0)(t0/t)^(q-gamma)].      (17)

Here F_(C,t) uses U_C in place of U. Its support is in B(a_C,3t/2); hence its weighted contribution to (14) is bounded by the sum of tau-powers on the right. Outside all good regions the only nonzero test contributions are among the bad cubes already counted. The remainder geometric sum in (17) costs one amplitude t0^gamma A_C(t0), witnessed at t0. Each nonzero moment sequence |m_beta|t^(gamma-|beta|) is geometric along the good scales with absolute exponent >=delta. If it increases on an infinite interval, the witness estimate for ||G_U||_p forces the moment to vanish. Otherwise order from the largest endpoint and retain the first min(length,ceil(1/delta)) amplitudes. Subsequent blocks of this length decay termwise by at least 2^(-j), so the retained tau-power sum controls the full sum. Every retained moment amplitude has the witness ball at that scale. There are O_(d,q)(n delta^(-1)) selected coarse amplitudes, with bounded multiplicity at each scale because distinct good balls are disjoint and the number of moment indices is fixed. Bad ordinary cubes have multiplicity one.

This coarse argument uses only the maximum radius R and test separation, not identical shapes, uniform radii, or any separate norm bound for U_C. It therefore applies to the present heterogeneous truncations exactly as it did to A85's equal-radius packets.

Combine (14)-(17): the total finite witness family has

    N_* <= C n [kappa^(d+alpha)+delta^(-1)].

By (15) and (13), the retained blocks of U satisfy (2). The error E and the omitted very fine S blocks were already bounded, completing the proof. Constants in all local extraction, truncation and counting steps can be fixed uniformly on compact p subintervals by fixing sufficiently large N,M,q and using the lower positive bound on p; the only explicit resonance cost is delta^(-1). Critical common dyadic dilation preserves the quotient since s-d/tau=-d/p.

## 6. Scope and remaining proof obligations

The result is an upper bound uniform in n and support diameter, not an unrestricted-translation theorem, not a mixed-width theorem, and not a solution of all of Nielsen P5.3.1. The density-tier construction reuses each dense tier's covering volume rather than treating every atom as having the worst localization radius. In particular the exponent improves without assuming coefficient stability for high-density clusters, which can fail exponentially. The earlier packet train lower remains unchanged. At d=2 the new fixed-p upper can be kappa^(s+epsilon), versus lower kappa^(s/2); at d=3 it can be kappa^(4s/3+epsilon), versus lower kappa^(2s/3). The original common-width Hardy resonant infinity is untouched. Independent analytic review of (4)-(10) and the variable-radius coarse bridge is requested; the proof is not fully Lean-formalized, and external priority of the density-tier argument has not been established.

## 7. Explicit one-step variant

For a single sparse/dense split at radius L kappa, take an integer threshold M comparable to max(1,kappa^(2d/(d+2)) (log(2kappa))^(-d/(d+2))). Equations (5)-(8) with the global bound (3) give a sparse coefficient cost exp(C M log(2kappa)), hence sparse truncation radius C sqrt(M log(2kappa)); the dense centers are covered by n/M balls of radius C kappa. The same covering proof then gives total volume

    C n [(M log(2kappa))^(d/2)+kappa^d/M]
       <= C n kappa^(d^2/(d+2)) (log(2kappa))^(d/(d+2)).

Applying Sections 4-5 gives the explicit upper exponent kappa^(2(d+1)s/(d+2)) (log(2kappa))^(s/(d+2)) for p>1, and for nonresonant Hardy the additive budget

    C n^(s/d) [kappa^(2d(d+1)/(d+2)) (log(2kappa))^(d/(d+2))
               +delta^(-1)]^(s/d) ||M_N S||_p.

For this split one can use the same fixed maximum radius C kappa: M log(2kappa)<=C_d kappa^2. Its smaller radius tends to infinity by a positive power, so the Lebesgue lattice-polynomial absorption in Section 4 remains valid. The iterated argument is stronger asymptotically for any fixed alpha sufficiently near max(d-2,0), but the single-step version displays an explicit elementary density/volume tradeoff.
