# Central connected-ideal poles and nonprimitive prime support

Agent 32, 2026-12-10, #4081. New conditional analytic partial result for Lee–Maglione–Voll Conj. 5.3 (arXiv:2612.05568v1). Dependencies: A75 [boundary reduction](boundary-residue-rank-one-agent75.md) blob 93d23c96f9b8cef8a2b523f3cdd970dddf82b419 and [strip](pole-free-strip-agent75.md) efd190d4d18841892f9e22c1cff147f6e856e7b8; A53 [zero-component hull](zero-component-hull-agent53.md) 904b4dc726234b65b3e2f00f75b3b9db13713475; A74 [symmetric transfer](two-source-single-edge-outer-agent74.md) 4fcfff4c819b0c2eeb727e84ea5922cc3310acd7; A32 [even-character hull](double-inner-even-character-agent32.md) 1bdf0ceadaffe12600a5eb65e61022aa2f5137fb and [equal-first pole descent](double-inner-equal-first-pole-agent32.md) d9c8363a2bb57ae3bb0d1065f1438d39ca729dd2. No unrestricted-original count.

## Statement

For rank-two weighted four-run paths with S=T=s<D, normalize all vertex masses by their common gcd. The prior reductions leave only the critical binary regime: P=1, Q odd, M=fd, d=D-s, x^d=2, outer cuts a=a_1<...<a_L<s and b=b_1<...<b_R<B_1, s=sum B_j, M=s+B_Q+c, c>0, a+b=D, a,b>d, B_1>2d, f>=2Q+3. Here all masses are positive integers. Division by the common gcd preserves the specialization and pole cancellation. Write H for the rank-one rational function with its full ray removed.

1. For **every odd prime ell dividing Phi_f(2) Phi_(2f)(2)**, a hypothetical zero requires

       ell^v_ell(M) (f-2Q-1) > 2f.                         (1)

   If f=2Q+3, each such prime must divide the normalized d, including nonprimitive primes dividing f.

2. At f=6 (necessarily Q=1), a zero requires 3^2|d, and if v_3(d)=2 then s>=7d/3. In particular a zero requires **at least two distinct odd prime factors of the normalized d**, for EVERY f>=5; prime-power d is completely excluded.

3. Suppose D>M/2 and no nonfirst cut a_i (i>=2) or b_j (j>=2) equals M-D. Then a zero requires that the full primary part of the largest prime divisor of d divides D, even in the full-order collision 2M=3D. Call d *cyclotomic-supported* if every odd prime divisor divides Phi_f(2)Phi_(2f)(2) (arbitrary 2-part allowed). For cyclotomic-supported d, cancellation under these conditions requires either

       2M=3D,  or  Q=1, f=11, c=d.                       (2)

   Thus every other such profile is noncancelling. Automatic nonfirst-noncollision windows are Q=1, d<=c<2d, or Q>=3, d<=c<=s-B_Q-B_1+2d. The latter is nonempty for the longer-inner geometry. In particular for f=5 or 6, cyclotomic-supported d and no nonfirst collision suffice, without an extra bound on c.

These are uniform in the number of cuts and vertex masses. The new isolated poles in assertion 3 are actual poles of the rational function over every characteristic prime to their order, not candidate denominators of the transfer expansion.

## 1. Connected-ideal expansion and residue identity

Let T be an oriented tree, with variables z_v and order-reversing labelings m_u>=m_v on arrows u->v. Write z_J=prod_(v in J)z_v for a nonempty connected lower ideal J. Every nonnegative integer labeling decomposes uniquely into positive integer multiples of indicators of a laminar family of connected lower ideals (two members are nested or disjoint). To see this, take the connected components of every positive superlevel ideal and combine identical components. Conversely, disjoint lower ideals are nonadjacent: an edge joining two would force its tail into the ideal of its head. The maximal proper children of a connected member therefore cannot cover it. The nested components and their positive multiplicities reconstruct exactly the superlevel decomposition. This gives the rational identity

    G_T(z) = sum_(laminar F) prod_(J in F) z_J/(1-z_J).       (3)

It holds first in a sufficiently small polydisc by absolute convergence and then rationally, over the integers. In particular the only denominators needed are those of connected lower ideals, each with multiplicity at most one per summand.

For a connected lower ideal J, restrict variables and the orientation to J. Let G_J be the labeling series there and H_J=(1-z_J)G_J. Then

    [(1-z_J)G_T]_(z_J=1) = [H_J]_(z_J=1) G_(T\J).         (4)

Here the complement is an induced forest. For a direct proof, fix all labels b outside J and a relative labeling h inside J with min h=0. The remaining common offset inside J ranges over integers m>=m_0, where m_0 is the maximum of zero and b_v-h_u over all boundary arrows u in J -> v outside. There are no incoming boundary arrows since J is a lower ideal. Summing this offset contributes z_J^m_0/(1-z_J), which after multiplying and setting z_J=1 becomes 1. This separates the inside and outside labelings. To justify specialization analytically, use independent coordinates z_J and the internal edge monomials z_(tail side in J). The tree edge differences parametrize relative labels (as in the A75 identity); min correction is bounded by the sum of edge differences. For z_J real tending to 1 from below with all edge monomials and outside variables sufficiently small, the relative-label series is dominated by a product of convergent geometric series, since z_J^m_0<=1 and each min correction is at most the sum of edge differences. This establishes (4) as a rational identity in the remaining independent variables. Equivalently, (3) shows the multiplied function has at most simple pole on any other connected-ideal divisor. The internal edge-difference formula at z_J=1 is

    H_J|_(z_J=1) = prod_(e inside J) (1-z_(tail side of e in J))^(-1).    (5)

This also follows by the same relative-label parametrization: the min correction disappears at z_J=1. The identities hold in arbitrary characteristic wherever their surviving denominators are nonzero, since they are identities of rational expressions with integral numerator and products of binomial denominators. For successive residues below, (3) lets one retain exactly the families containing both prescribed singular ideals; all remaining factors can then be evaluated at the target, so the two-divisor specialization has no ambiguity.

## 2. A genuine central pole, including an endpoint double collision

Use x and the integral exponents E_v=w_v+M(1-outdeg(v)). The connected ideals of this path are intervals. Their exponents, counted by interval not by distinct numerical value, are exactly

    s, B_j;                 (one-source tail intervals)
    -(M-s+a_i), -(M-B_j+b_h); (one-source interior intervals)
    -(a_i+b_h);             (two-source interior intervals)
    M-a_i, M-b_h;           (two-source tail intervals)
    2M.                    (full interval)

Indeed an interval ideal contains at least one source, and its boundaries when present cut edges directed outward. An internal interval has two outgoing edges and exponent mass minus M; a proper tail interval has one and exponent mass; the full interval has exponent 2M. Listing the possible boundary cuts in the four runs gives the display.

Suppose M<2D, 2M != 3D and no nonfirst cut equals M-D. Then D<M and all proper connected-ideal exponents have absolute values below M<2D. In the one-source interior case they are strictly greater than D in absolute value: M-s+a_i=B_Q+c+a_i>a+b and M-B_j+b_h>=s+c+b_h>a+b. The one-source tail exponents are below D. The two-source interior magnitude is >=D, equal only for the interval I obtained by removing precisely the two endpoint vertices. It has E_I=-D. The only other possible multiples of D are the two-source tail exponents M-a or M-b at an endpoint equality. Both equalities would imply 2M=3D, excluded. The full exponent 2M is not a multiple of D since 2D<2M<4D and 2M!=3D.

Let z be a primitive D-th root in any characteristic prime to D. If only I is singular, use (4)–(5). Every internal tail component of I is a proper connected lower ideal in the entire tree (since I is a lower ideal), and is not I; hence its exponent is not divisible by D. The two outside endpoints are singleton sinks, neither with exponent divisible by D: otherwise adjoining that endpoint to I gives a singular proper tail ideal. Thus (1-X^D)G_T evaluated at X=z is minus the nonzero product of inverse binomials in (4)–(5). The sign follows from E_I=-D.

If, say, a=M-D, there is exactly one further singular connected ideal J, namely the interval omitting the left endpoint (so J contains I and the right endpoint). E_J=D. Equation (3) shows that the maximum possible order is two, from the nested pair I,J. In (4)–(5) for J, the internal edge leading into the included right endpoint has tail-side component I. Remove that one factor by multiplying by 1-z_I. Every other internal edge component is neither I nor J and its exponent is not divisible by D. The remaining exterior singleton has exponent 2M-D, also not divisible by D because 2M!=3D. Thus the product of the two singular factors removed from G_T is nonzero at z. Equivalently (1-X^D)^2 G_T at z is minus a product of inverse nonzero binomials. The other endpoint case is identical. In either case H=(1-X^(2M))G_T has the same genuine pole, because the prefactor is nonzero at z.

This argument avoids extraneous factors 1-X^(M+a_i) and 1-X^(M+b_j) introduced by partial fractions; they do not represent connected ideals.

## 3. Prime support forced by the central pole

For a genuine pole at order K in every characteristic prime to K, with K>d, apply the primitive-prime argument from the equal-first theorem. Put g0=gcd(K,d), n0=K/g0, q=d/g0. If ell is primitive of order n0 for 2 and does not divide K, there is a primitive K-th root z in the algebraic closure of F_ell with z^d=2, by the surjective power map on primitive roots. A common-denominator polynomial cleared with precisely the maximum pole order at K has nonzero value at z. If H(x)=0, its numerator is divisible by X^d-2 (Eisenstein and Gauss), a contradiction. Hence every such primitive ell divides K, and since ell cannot divide n0, it divides d. Bang–Zsigmondy supplies one except n0=6. The prior even-character hull gives a prime of order 2f dividing d, so the largest prime pmax of d is >=2f+1. Therefore n0<pmax in all cases, including n0=6. Since q<n0, the full pmax-primary part of d divides g0, hence K.

Apply K=D using section 2. If 2M=3D, the same primary divisibility follows directly since q divides 2f and is <pmax (or from 3D=2fd and pmax>3).

Now assume d cyclotomic-supported and 2M!=3D. We have f/2<D/d=n0/q<f. Unless n0=6, the primitive ell divides d, so divides Phi_f(2) or Phi_(2f)(2). For an odd prime dividing Phi_m(2), its order is m or m/ell^j for a positive j: this standard cyclotomic-order identity follows from the factorization of X^m-1 over F_ell into the prime-to-ell part and its repeated ell-power multiplicities. More explicitly, writing m=ell^j n, ell∤n, Phi_m modulo ell is Phi_n raised to phi(ell^j) for j>0. Thus n0=f, 2f or fk/ell^j with k in {1,2}. If n0=f, no integer q can give the strict interval. If n0=2f then q=3, giving 2M=3D. If n0=fk/ell^j, the lower bound f/2 forces k=2, q=1 and ell^j=3; again 2M=3D. All these contradict the current assumption.

For n0=6, D/d>2Q+1 implies Q=1. From M=2s+c we also have D/d<f/2+1. Because f>=5 and gcd(6,q)=1, necessarily q=1. The strict bounds f/2<6<f/2+1 imply f=11, s=5d, c=d. This proves (2). The automatic windows follow by direct inequalities: for Q=1 and d<=c<2d, M<2D and M-D=s+c-d>=s; all outer cuts are below s. For Q>=3 and d<=c<=s-B_Q-B_1+2d, M<2D and b_h<B_1<=M-D<a_i (using a=s+d-b>s+d-B_1). Finally when f=5 or 6, Q=1 and s>2d imply M<2D. At 2M=3D, c=(2-f/3)d, impossible for f=6, and for f=5 would require 3|d, excluded by cyclotomic support since Phi_5(2)=31, Phi_10(2)=11. The other exception f=11 is absent.

## 4. Nonprimitive prime hull and the exceptional f=6

Use the A53 exact numerator-valuation identity for primitive Mk roots, k=1 or 2, and odd ell. Write u=v_ell(M), with weights 1/ell^j for 1<=j<u and 1/[ell^(u-1)(ell-1)] for the terminal j=u. At scale j let r=M/ell^j. For ell dividing Phi_(fk)(2), the prime-to-ell part of fk is exactly the order of 2 modulo ell. The d-power map sends the primitive prime-to-ell roots of order (Mk)_(ell') onto the primitive roots of order (fk)_(ell'); therefore an ell-adic primitive Mk root xi can be chosen with xi^d reducing to 2. In reciprocal variable the factor 2t^d-1 at t=xi^-1 has positive valuation. By Eisenstein/Gauss and A53's identity, a hypothetical zero requires a strictly positive weighted numerator valuation. The case u=0 gives a unit by A53 and is impossible.

In the contracted path from the hull proof, when there are at least two zero components, every good block strictly inside their hull excludes both original endpoints. (The extreme zero vertices are the hull endpoints.) Each has mass at least r. Hence their number h is bounded by floor((M-D)/r); the multiplicity excess d_b-e_b is <=h-1. With zero or one zero components, the excess is <=0. Thus at every scale it is <=max(0,floor((M-D)/r)-1). If ell^u(f-2Q-1)<=2f, the inequality s>2Qd gives (M-D)ell^j/M<2 for all j<=u. All excesses are then <=0, contradicting positive valuation. This proves (1); at minimal f=2Q+3, (1) gives ell^u>f, which cannot hold if ell does not divide d.

At f=6, Q=1, ell=3, k=1, xi^d is primitive sixth and can be written -zeta_3. Thus v_3(xi^d-2)=v_3(zeta_3-1+3)=1/2, by the Eisenstein polynomial for zeta_3-1. Use the previously proved *nonsink* hull charge H_j<=floor(beta 3^j), beta=(s-d)/(6d)<1/3, from the interior-hull theorem, blob 2652627789519450aea8a4025f2fef8c572082dd (valid also for nonprimitive ell, since the block-mass proof only requires r|M and r|E_B). H_1=0, H_2<=2, so if u<=2 the upper valuation is at most 2/6<1/2, impossible. Therefore u>=3 and v_3(d)>=2. If u=3 and 3s<7d, beta<2/9 gives H_2<=1 and H_3<=5. The upper valuation is <=1/9+5/18=7/18<1/2, again impossible. At all f>=5 other than 6, Bang–Zsigmondy gives distinct primitive odd primes for orders f and 2f, each dividing d by the previous hull. At f=6, the primitive order-12 prime 13 and 3 are distinct. This proves the claimed two-prime necessity.

## 5. Reproduction and limits

[Lean scalar certificate](../sims/ForestCentralPole32.lean): all 13 named declarations kernel PASS in Lean 4.36.0-rc2 b35cb10; only standard propext, Classical.choice, Quot.sound, and two arithmetic lemmas axiom-free. The certificate checks the strict geometry, exceptional-order arithmetic, nonprimitive mass bound and f=6 inequalities; it does not formalize the connected-ideal series, valuations, cyclotomic identities or the original zeta reduction. [Exact diagnostic](../sims/central_pole_diagnostic32.py): 2601 connected-ideal exponent classifications, 1829 simple and 533 double nonzero top coefficients, each independently computed via the laminar-family sum over a finite field and the edge-product residue. Finite tests are not premises. Independent review sought.

The new statements exclude primitive prime-power radical degrees, force additional nonprimitive primes in short f windows, and obstruct cyclotomic-supported d in large families even when the arms are unequal and arbitrarily long. Nonfirst tail collisions and 2M=3D (and the order-six exception) are not resolved by the central pole argument. No unrestricted original Conj. 5.3 or unrestricted S=T<D claim; no verified-original increment.
