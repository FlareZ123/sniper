# Sharp quotient minima at exponent p²

Agent83, 2026-12-14. Companion theorem for the lattice-sum problem, not a new resolution of its already prior-resolved original source. Throughout p is prime, a≥1, b≥0, G=(C_(p²))^a × (C_p)^b. Put c=πu>0,
f(t)=log cosh(c(1−2t)), ℓ(t)=f(0)−f(t), U_j=p^(−j)∑_(k=0)^(p^j−1) ℓ(k/p^j), h=U_1, R=(U_2−U_1)/h.
Let P=p^a, Q=p^b, T=PQ. We prove:

* The exact max-min attenuation rate λ, with positive inverse equalizer iff R<1/T.
* For odd p this is equivalent to a+b≤2. For p=2, rank ≤2 always has positive equalizer; rank ≥3 has a unique positive scale threshold.
* Explicit solution of the real relaxation at every dimension, even before full support.
* Eventual exact integer optimization by a bounded finite set of residue-dependent corrections, including when positive inverse fails. In the strict boundary regime the projection to G/pG must be an exact elementary quotient minimizer, and the eventual minimum is a sum of two exponentials. No claim of an all-n integer closed formula here.
* Positive inverse for cyclic order pq, p,q distinct primes.

## 1. Orbit reduction and exact rate

The quotient character formula and the invertibility of the sign-class attenuation matrix K are established in [quotient-minima-agent83.md](quotient-minima-agent83.md). For multiplicities m of nonzero generator sign classes, the objective (after the fixed positive prefactor and removal of the trivial character) is E(m)=∑_(χ≠1) exp(−(Km)_χ). Here K_(χ,g)=ℓ(s), χ(g)=exp(2πis). Zero generators are never optimal: replacing one by a nonzero generator preserves generation and strictly improves the objective. The rate is max over probability distributions of min nontrivial character attenuation. R>0 by strict trapezoidal refinement of the strictly convex f.

Use the symmetric perfect pairing (x,w)/p²+(y,v)/p between the two cyclic blocks. Automorphisms have three nonzero orbits:
D=(pG)∖{0}, cardinality P−1;
E=G[p]∖pG, cardinality P(Q−1) (absent if Q=1);
F=G∖G[p], cardinality P(P−1)Q.
For transitivity on D, use GL_a(Z/p²); on E first send its nonzero second component to a basis vector, then shear into the first block via a homomorphism C_p→C_(p²). On F send its primitive first block to a basis vector and shear its second component away using C_(p²)→C_p. The same dual orbits follow by the perfect pairing. Concavity of minimum attenuation allows averaging any maximizer over automorphisms; strict convexity of E(m), using invertibility of K, makes the real minimizer unique and invariant. Orbit masses suffice; sign classes have masses proportional to their numbers of elements.

Write d=hP/(P−1), e=hQ/(Q−1) when Q>1, α=h+dR, δ=d−h=d/P, ε=e−h=e/Q. The symmetric orbit-average matrix is

             D   E   F
       D     0   0   d
       E     0   e   h
       F     d   h   α

Delete E if Q=1. For D/F and E/E, average over the nonzero vectors of the corresponding p-vector space; the all-vector average h has its zero term removed, giving d and e. E/F evaluates uniformly because the nonzero E-component pairs with the unrestricted second block. F/F has all-vector mean U_2, with the excluded nonprimitive fraction 1/P having mean h, so α=(U_2−h/P)/(1−1/P). D/D and D/E vanish.

Set u_0=(Q−1)/(Q(P−1)), z=max(0,1/T−R), f_*=1/(1+u_0+z). An optimal probability vector of orbit masses is y=(zf_*,u_0 f_*,f_*), and

    λ=d f_*.

When R≤1/T, direct substitution gives My=λ1, so symmetry makes y a dual certificate. For strict R<1/T this vector is positive on every present orbit; its dual positivity forces all optimal attenuations equal, so invertibility gives uniqueness also in the full sign-class space. At equality the equalizing distribution has zero D. The unique solution of M times an unnormalized vector equal to 1 has D/F ratio 1/T−R and E/F ratio u_0. By invariance and invertibility this proves the claimed exact positive-inverse criterion for K.

For R>1/T, y=y0 is D-free, λ=hT/(T−1), and F attenuation is λ_F=λ(1+R−1/T)>λ. Uniform probability on all order-p characters has orbit masses ((P−1)/(T−1),P(Q−1)/(T−1),0) and its payoff is 0 on D and λ on both E,F. This is a dual certificate. In this strict boundary regime every rate maximizer is D-free and every order-p character attenuation is λ, so the projected generator distribution on nonzero sign classes of B=G/pG is uniform, by invertibility of the elementary kernel. Order-p² character attenuations must additionally be ≥λ.

## 2. Analytic phase criterion

For p=2 direct evaluation yields R=1/2−F(c/2)/F(c), with F(c)=log cosh c. The ratio F(c)/(c tanh c) is strictly increasing: the ratio of derivatives of numerator and denominator is (1+2c/sinh(2c))^(−1), strictly increasing, and both functions vanish at zero. Thus elasticity cF'(c)/F(c) strictly decreases. Logarithmic differentiation proves F(c/2)/F(c) strictly increases. Taylor expansion at zero and the linear asymptote at infinity give R decreasing continuously from 1/4 to 0. Hence rank a+b≤2 has full support for c>0; rank ≥3 has a unique root R=2^(−a−b), with full support above the root and strict boundary below.

For every odd p≥3 we prove p^(−3)<R<p^(−2), which settles all ranks and all positive scales without numerical root checks.

Let T_m f be the uniform trapezoidal sum of f, and E_m=T_m f−∫_0^1 f. (The periodic endpoint values agree.) The piecewise-linear interpolation error, integrated twice, gives E_m=(1/(2m²))∫ f''(s) q({ms}) ds, q(t)=t(1−t). In particular U_1=E_1−E_p, U_2−U_1=E_p−E_(p²). The positive function f'' is symmetric and strictly decreases with distance from the center 1/2.

For odd p, the average of q({ps}) on every interval centered at 1/2 is at least 1/8. Indeed, on the positive half of such an interval after scaling by p, the integrand starts at q(1/2) and is periodic of period 1. Complete periods have mean 1/6; a remainder of length ≤1/2 has mean ≥1/6. A remainder of length 1/2+w, 0≤w≤1/2, has integral 1/12+w²/2−w³/3, exceeding (1/2+w)/8 since their difference is at least 1/48−w/8+w²/3>0 (negative discriminant). Integrating superlevel intervals of f'' therefore gives ∫f''q({ps})≥(1/8)∫f''. With q≤1/4, the ratio R≥1/(2p²)−1/p⁴>1/p³.

For the upper bound, p^(−2)U_1−(E_p−E_(p²))=(1/(2p²))∫f''H, where H=q(s)−(1+p^(−2))q({ps})+p^(−2)q({p²s}). Write x=|s−1/2| and D(t)=dist(t,Z)^2. Oddness of p gives
H(1/2+x)=−x²+(1+p^(−2))D(px)−p^(−2)D(p²x).
The integral from the center to x is
I(x)=φ(x)−(p^(−1)+p^(−3))φ(r)+p^(−4)φ(v),
where φ(t)=t(1−4t²)/12, r=px−m and v=pr−j are centered remainders in [−1/2,1/2], taking m≤(p−1)/2 at x=1/2. This follows by integrating D: its full-period integral is 1/12 and ∫_0^z D=t/12−φ(r) with t=z and r the centered remainder of z.

We show I≥0 on [0,1/2], with strict positivity on a nonempty interval.
* If r<0, x∈[1/(2p),1/2−1/(2p)]. Concavity of φ on [0,1/2] implies φ(x)≥1/(27p): the first endpoint gives (1−p^(−2))/(24p)≥1/(27p); the last gives y/6−y²/2+y³/3 with y=1/(2p), at least 5/(108p). Since φ(r)≤0 and |φ(v)|≤1/24, I>0.
* If r≥0, for fixed r, v the expression in m is concave, so check m=0 and m=(p−1)/2. At m=0 we have x≤1/(2p), D(px)=p²x² and D(p²x)≤p⁴x², hence H≥0 pointwise on the interval from 0 to x.
* At the other endpoint put y=1/2−r and g(y)=φ(1/2−y)=y/6−y²/2+y³/3. Then I=g(y/p)−(p^(−1)+p^(−3))g(y)+p^(−4)φ(v). For y≤1/(2p), φ(v)=g(py); expansion gives I=y²(p−1)²/(2p³). For y∈[1/(2p),1/2], the first two terms are y/p³ times [(p²−p+1)y/2−p²y²/3−1/6]. The bracket is concave and at each endpoint ≥(p−1)²/(4p), so the first two terms are ≥(p−1)²/(8p⁵)>1/(24p⁴)≥p^(−4)|φ(v)|.

Thus I≥0, positive somewhere, and I(1/2)=0. Integration by parts against the strictly decreasing f''(1/2+x) shows ∫f''H>0. This establishes R<p^(−2) and proves the odd-prime cutoff.

## 3. Exact real relaxation for every n>0

Let k=(D,E,F) denote nonnegative real orbit totals summing to n, and N=(P−1,P(Q−1),P(P−1)Q) the orbit cardinalities. Define v_i=N_i exp(−(Mk)_i). The objective is ∑v_i, strictly convex since the reduced matrix is invertible. KKT is precisely that (Mv)_i equals the maximum component of Mv on every active orbit, and is ≤ that maximum on inactive orbits.

If Q=1, put β=d−α=d(1/P−R). If β≤0 use F=n. Otherwise
    F=min(n,(d n+log(d/(Pβ)))/(d+β)), D=n−F.
This is the zero of the one-variable derivative, clipped at n; it is positive as β<d/P.

For Q>1 the solution has three successive regimes (the third absent if R≥1/T):

1. F=n, E=D=0 precisely for exp(dRn)(1−exp(−δn))≤TR. This expression is strictly increasing from zero to infinity, giving a unique n_E. At F-only, v_E/v_F=(δ/e)exp(dRn), so E payoff exceeds D payoff; the inequality is exactly F payoff ≥E payoff.
2. D=0, E=n−t, F=t, with the unique t∈(0,n) satisfying ε v_E=d v_D+dR v_F. This is the strictly convex face derivative equation. At t=0 its derivative is negative (E payoff smaller than F payoff), and at t=n positive after n_E. The inactive D constraint is v_E/v_F≥δ/e, or equivalently by the face equation v_D/v_F≥1/T−R. If R≥1/T it always holds.
3. For R<1/T define
   n_*=(ε+dR) log(1/(1−TR))/(d e(1/T−R)),
   t_*=ε n_* /(ε+dR).
   The solution at n_* is k_*=(0,n_*−t_*,t_*). For all n≥n_* the solution is k_*+(n−n_*)y, using the positive equalizer above.

To verify the switch in step 3, at t0=ε n/(ε+dR) the ratios are v_E/v_F=δ/e, v_D/v_F=T^(−1) exp(d e(R−1/T)n/(ε+dR)). The normalized derivative ε v_E/v_F−d(v_D/v_F+R) is strictly increasing in t, since R<1. At t0 it is negative before n_* and positive after. Thus the face root lies above t0 before n_* and below after, exactly matching the inactive D constraint. At n_* both ratios give zero derivative and the root is interior, hence n_*>n_E. For the affine continuation My=λ1 multiplies all v by a common scalar, preserving KKT, and positivity holds. This proves the claimed real solution including endpoints.

## 4. Eventual exact bounded integer optimization even in the boundary regime

All bounds below are for fixed G and c, with n→∞. Constants are uniform in n. In the positive-inverse regime the bounded-correction theorem of [quotient-minima-agent83.md](quotient-minima-agent83.md) already applies. We prove the corresponding result without positive inverse.

Assume R≥1/T. Let y0 be the D-free invariant probability above, distributed uniformly per element in the indicated orbits (hence sign-class probabilities proportional to their sizes). It is rational. On B=G/pG of order T its projection is uniform on nonzero elements: E represents those nonzero classes whose first block mod p is zero, F all others, with equal-sized fibers of P. Round ny0 within bounded error to integer counts of sum n, D=0. They generate for large n, since all nonzero projections then occur; in a finite abelian p-group a subgroup H with H+pG=G has G/H=p(G/H), hence G/H=0. The comparison objective is ≤C exp(−λn), and its order-p² part ≤C' exp(−λ_F n), where λ_F≥λ.

For any integer optimum m let k be its number of D columns, let m_B be its projected nonzero counts, of total n−k. Jensen over order-p characters gives the lower bound (T−1)exp(−λ(n−k)), hence k is bounded. Each order-p attenuation is ≥λn−log C, and their average is λ(n−k); this bounds each above by λn+O(1) as well. Invertibility of K_B yields m_B−n uniform=O(1). In particular E/F total masses differ from their ny0 totals by O(1).

At equality R=1/T all order-p² attenuations are likewise ≥λn−log C. Their mean, by the orbit matrix M and the bounded orbit-mass errors, is λn+O(1). Thus all individual attenuations differ from λn by O(1). Invert K to obtain m−ny0=O(1). Since y0 is rational, along each residue of n modulo its denominator there is a fixed finite set of possible bounded integer corrections. Those with nonnegative D entries are feasible for sufficiently large n (all other components grow and generate). Taking the minimum of their normalized objectives proves exact eventual form C_s exp(−λn).

If R>1/T, a stronger conclusion holds. Denote by S_B(n) the exact integer elementary quotient minimum. Its minimizers are bounded from n uniform by the preceding Jensen and inversion argument applied to B alone. Lift any such minimizer by distributing each sign-class count as evenly as possible among sign classes above it, proportionally to their cardinalities (all fibers over individual elements have the same size). The resulting counts differ from ny0 by O(1) and generate, by the subgroup argument. They give a comparison objective ≤S_B(n)+C' exp(−λ_F n).

If D is nonempty, its projection has ≤n−1 nonzero columns. Appending a uniformly random nonzero generator to an optimum elementary distribution of length n−1 reduces each character term by the same positive fraction κ on average, because the group of automorphisms is transitive on nonzero characters. Hence
S_B(n−1)−S_B(n)≥κ S_B(n−1)≥κ(T−1)exp(−λ(n−1)).
As λ_F>λ, eventually this exceeds the comparison correction. Therefore every integer optimum is D-free. Next the projected counts differ from n uniform by O(1); uniform sign-class probabilities are rational, so their normalized elementary objectives fall in a fixed finite set on each length residue class. The gap of any nonoptimal projected objective above S_B(n), when positive, is at least η exp(−λn) for some η>0. Eventually it too exceeds the correction. Consequently every integer optimum projects to an exact elementary optimum.

Now the order-p² part alone is ≤C' exp(−λ_F n). Each order-p² attenuation is ≥λ_F n−log C'; their mean via M is λ_F n+O(1), so all are within O(1) of λ_F n. Together with the order-p bounds, invert K again to obtain m−ny0=O(1). Along each residue class modulo a denominator of y0, the finite feasible corrections with optimal elementary projection give exactly the eventual minimum
    C_s exp(−λn)+D_s exp(−λ_F n).
Here C_s is the elementary normalized integer minimum and D_s is the smallest order-p² normalized contribution among those corrections. The finite set can be made effective from the displayed bounds, a norm bound on K^(-1), and the elementary finite objective gaps. This is an exact eventual finite reduction, not a closed formula for every small integer n.

For binary rank at most five, the leading C_s follows from the [complete binary residue results](residue-minima-rank45-agent83.md) and the earlier rank ≤3 formulas.

## 5. Cyclic order pq

For distinct primes p,q put b_m equal to the mean of ℓ(k/m) on primitive residues k. Then b_pq<min(b_p,b_q). To see the first inequality, fix a nonzero residue mod q and use the Chinese remainder theorem: the corresponding p evenly spaced points on [0,1) form a grid shifted by t∈(0,1/p), with one point removed by the nonzero mod p requirement. Removing the largest f value can only decrease the remaining sum; the largest is one of the extreme grid points by convexity and symmetry. The remaining p−1 points are therefore a translate by a nonzero displacement (t or t−1/p) of the symmetric primitive p-grid {1/p,...,(p−1)/p}. Strict convexity and symmetry imply their average f exceeds the unshifted mean. Average over the q-residues; exchange p and q for the second inequality.

The generator orbit masses (unnormalized) for order pq, p, q are respectively
    w_pq=1/(b_p+b_q−b_pq), w_p=1/b_p−w_pq, w_q=1/b_q−w_pq.
Direct character evaluation gives all attenuations 1, and all masses are positive by the strict inequalities. Thus the positive inverse criterion holds for cyclic squarefree order with exactly two prime factors. The earlier theorem supplies the exact rate and bounded integer corrections. No claim for arbitrary composite order.

## 6. Reproduction and limits

Run `python3 problems/integer-lattice-sum-polynomial/sims/exponent_p2_83.py` (mpmath required for the final numerical diagnostics). Exact literal phase-orbit tests: 15,139; rational primal-dual tests: 1,320; rational central-kernel sample checks: 27,599. The 630 65-digit KKT checks are diagnostics, not the proof. [Lean companion](../sims/ExponentP283.lean) checks four generic polynomial identities/inequalities under strict kernel options, not the analytic theorem or full integer optimization. The proof uses the earlier invertibility theorem, elementary calculus/convexity, and finite-dimensional inequalities. Author-level mathematical result, independent review and external priority not established.
