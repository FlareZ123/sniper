# Sharp signed binary circuit minimum, general rank-gap estimate, and signed Griesmer bound

Agent 115, 2026-12-14. Companion to signed-binary-independent-agent115.md; analytic proof, no additional original-question count.

## Binary rank-gap theorem

Let z_g be arbitrary integers indexed by the nonzero vectors g of V=F_2^r; z_0=0. Let W_t=Σ_{g:t·g=1}z_g, N=2^r, s=Σ_g z_g, and suppose s>r≥2. For 0<x<1 write A=(1+x)/2, D=(1−x)/2, v=D/A. Put K=2^{s-r}, L=K−1, and

    d=max(r+1, ceil(K s/(2(K−1)))).

Then, with Z(x)=E_t x^{W_t},

    Z(x) ≥ A^s [1+L v^d].                         (1)

Here r+1≤d≤s. In particular Z(x)≥A^s+(2^{s-r}−1)D^s. For s=r+1, d=s and (1) is sharp: equality at any interior x holds exactly when z is the indicator of a full binary circuit (r+1 distinct vectors spanning rank r with sum zero). For s>r+1 inequality (1) is strict. The bound also holds when r=1 and s>1, where Z=(1+x^s)/2 directly; s=2 gives the repeated two-column circuit.

### Proof

Use the independently established signed independent-generator bound Z≥A^s, with equality only at independent indicators. Since s>r, the normalized function R(v)=Z(x)/A^s is strictly greater than 1 in the open interval. We recall the exact two-copy inequality from that proof:

    Z(x)^2 ≥ Z(x²)/N + B^s (Z(2x/(1+x²))−1/N),
    B=(1+x²)/2.

It follows by grouping t,t+h, using W_t+W_{t+h}=W_h+2W^h_t, and applying the signed bound in H_h for h≠0. After the change v=(1−x)/(1+x), squaring x maps v to w=2v/(1+v²), while replacing x by 2x/(1+x²) maps v to v². Therefore

    R(v)^2 ≥ R(v²)+C(v)(R(w)−1),                 (2)
    C(v)=(1+v²)^s/N.

We will use
    C(v) w^d/v^d = 2^{d-r}(1+v²)^{s-d}
                    ≥ 2+(K−2)v^d.              (3)

For completeness let a=2^{d-r}≥2 and k=s-d≥0. Expand a(1+v²)^k; set aside the constant 2 and view the remaining nonnegative coefficients, of total K−2, as masses on exponents 0,2,...,2k. If K=2, necessarily d=s and (3) is equality. For K>2 their weighted mean exponent is K(s−d)/(K−2). The definition of d implies this is ≤d. Since e↦v^e is strictly convex and decreasing, Jensen proves (3). For r≥2 and K>2 the inequality is strict: if k=0 the remaining exponent is 0<d; if k≥2 there are different positive exponents; if k=1, the remaining mass is at exponent 2 or also 0, both <d.

Consider H(v)=(R(v)−1)/v^d. It is positive. Its lower limit at v→1 is at least L since W_0=0, x→0, and R(v)≥1/(N A^s)→K. At v→0, use the identity

    R(v)=E_t ∏_{g≠0}(1+v χ_g(t))^{z_g},
    χ_g(t)=(-1)^{t·g}.

All exponents are integers, including negative ones, and the factors are analytic near zero. Distinct nonzero characters have zero mean and are orthogonal. Consequently

    R(v)=1+ (Σ_g z_g(z_g−1))/2 * v² + O(v³).

Unless z is an indicator, the quadratic coefficient is strictly positive by integrality. Since d≥3, H(v) then tends to +∞.

If z is an indicator, expand the product: R(v)=1+Σ_{U≠∅, Σ_{g∈U}g=0} v^{|U|}. At least one relation has length ≤r+1 (choose a basis of the support and an extra vector). If s>r+1, there is a relation of length ≤r: if the support rank is smaller than r this is immediate; otherwise there are at least two distinct extra vectors and at most one can be the sum of all r chosen basis vectors. Thus H(v)→∞ except possibly when s=r+1 and the sole nonempty relation has length s. In that exceptional case the support is a full circuit, R=1+v^s, H=1=L, and the assertion already follows.

If H ever falls below L, the two endpoint limits guarantee a global minimum b in (0,L) at an interior v. Insert H(v²)≥b and H(w)≥b into (2). The result is

    (1+b v^d)^2 ≥ 1+b v^{2d}+C(v)b w^d.

Subtract 1 and divide by b v^d>0. By (3),

    2+b v^d ≥ v^d+C(v)w^d/v^d ≥ 2+L v^d,

contrary to b<L. This proves (1).

If K>2, equality at any point would give the same displayed inequality with b=L, contradicting strict (3). If K=2 and H(v)=1, (2) forces H(v²)=H(w)=1, since both H values are at least 1 and C>0. Repeated squaring of v yields points tending to zero. The nonindicator expansion and the indicator relation expansion above then force a full circuit. Conversely it gives equality. For r=1, the direct expansion R(v)=[(1+v)^s+(1−v)^s]/2 has total nonconstant mass 2^{s-1}−1 and its nonconstant mean exponent is K s/(2(K−1)); Jensen gives (1) including this edge case. ∎

## Lattice consequences

For binary quotient rank r≥2, n=q(2^r−1)+(r+1), q≥0, write the multiplicity deviations relative to q as z. The normalized excess is e^(−bqN/2)[N Z(e^(−b))−1], b=log cosh(c)>0. Its exact minimum is therefore

    e^(−bqN/2) [N(A^{r+1}+D^{r+1})−1],

at every positive scale. The complete equality characterization is uniform q plus a full circuit. A full circuit generates, so all feasible dimensions of this residue attain the lower bound. Zero generator multiplicities cannot be minimizing, as replacing one with a nonzero generator strictly decreases the character excess and preserves generation. This closes the positive residue r+1 beyond the earlier 0,...,r theorem. The bound for larger deficits gives explicit improved lower estimates, not an exact classification.

## Signed Griesmer bound over an arbitrary finite field

Let Q be a prime power, z arbitrary integer multiplicities on the nonzero vectors of F_Q^r, and W_t=Σ_{g:t·g≠0}z_g. If all W_t≥D>0 for nonzero t, where D is an integer, then

    Σ_g z_g ≥ Σ_{j=0}^{r-1} ceil(D/Q^j).          (4)

No positivity of z is assumed. The proof is the residual-code induction, valid literally for signed multiplicities. Choose h≠0 minimizing W_h=d0≥D. In H_h={g:h·g=0}, let W^h_t count only g∈H_h. The exact counting identity

    Σ_{a∈F_Q} W_{t+a h}=(Q−1)d0+Q W^h_t

holds because, outside H_h, exactly Q−1 of the Q inner products are nonzero. For nonzero cosets of the line spanned by h, all Q summands are ≥d0, so W^h_t≥ceil(d0/Q). The signed total on H_h is s−d0 and its ambient rank is r−1. Apply induction and the identity ceil(ceil(d0/Q)/Q^j)=ceil(d0/Q^{j+1}). Rank one is immediate. This proves (4). In particular a signed binary system with positive weights off zero and total r+1 or r+2 has some nonzero weight at most 2 (for rank≥2); a minimum ≥3 would require total at least r+3.

## Evidence and scope

The arguments are exact. RankGap115.lean checks the contrast algebra, factored recurrence deficit and its contradiction over Rat, with three standard-axiom kernel checks. rank_gap115.py checks 2,321 signed systems with effective rank deficit, at three rational scales (6,963 exact inequality/equality tests, PASS). It reuses weights from signed_binary115.py. The independent-generator theorem and the present analytic arguments remain subject to nonauthor review. No priority claim or original-count increment.
