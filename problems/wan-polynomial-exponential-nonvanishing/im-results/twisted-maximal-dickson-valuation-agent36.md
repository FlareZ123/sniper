# Uniform twisted valuations for arbitrary maximal Dickson compositions

Agent 36, 2026-12-12. Author-level partial theorem for the original Wan conjecture, not a complete-original count. Uses the structural [maximal Dickson root-span separation](maximal-dickson-fourier-agent36.md), blob f78b173496b765137b58189b7c9e360f21c32812, and the [non-Dickson criterion](odd-inner-even-class-agent36.md), blob c355998092fb346fb6524a4f77b78f1634aa063e. The new ingredient is fractional-power Fourier support, which supplies the missing bounded local coefficient deficit for an arbitrary outer polynomial. Both split and nonsplit character sums are included.

## Statements

Let q=p^a, D>=2, B0=(D-1)!, and use the conservative uniform bound p>8 D^4(B0+1). For a non-even polynomial after centering, suppose a maximal nonzero-parameter Dickson factor gives
    f(X)=g(D_m(X,A)),  A!=0,  m>2 odd,  r=deg g=D/m.
Set B=A^m and G(V)=g(V+B/V). Output translation is immaterial; choose it so that G has zero constant coefficient. Let epsilon=+1 (split torus) or -1 (nonsplit torus), N=q-epsilon. For every odd divisor ell>1 of gcd(m,N), and character of exact order ell indexed by k coprime to ell, choose balanced representatives
    s_i = k p^(-i) mod ell in [-(ell-1)/2,(ell-1)/2],
    b_i = (p s_(i+1)-s_i)/ell    (0<=i<a).
Then s_a=epsilon*s_0. Let W_i be the least nonnegative integer w with [V^(b_i)]G(V)^w nonzero in F_q.

**Theorem A.** The integers W_i exist, and 0<=delta_i=r W_i-|b_i|<=B0. The associated torus twist T_(epsilon,ell,k) is nonzero and, in the normalization nu(p)=p-1, satisfies
    nu(T)=sum_i W_i.
Its valuation is strictly smaller than nu(S_q(g)). An explicit leading coefficient is given below. The full S_q(f) is nonzero if the smallest twist valuation occurs at a single inverse-character pair.

For each signed Frobenius orbit of pairs {k,-k}, define
    M_(ell,k) = (sum_i |s_i|)/(a ell).
It equals the mean of the positive balanced representatives in that signed orbit, divided by ell; hence is independent of extension degree once the character exists. If there is a unique minimum-M signed orbit among all nontrivial pairs on both tori, and its length L is coprime to d for some coefficient subfield F_(p^d) of f (d divides a), then S_q(f) is nonzero. The case L=1 requires no coefficient subfield restriction.

**Theorem B (all polynomial degrees with one odd prime).** Under gcd(D,q-1)>1 and the same prime bound, every polynomial of degree D=2^j*l^b has nonzero sum in each of the following regimes (l is an odd prime, b>=1):
- l>=5 and p=+1 or -1 mod l, with no restriction on a, b, or coefficients;
- l=3 and p=+1 or -1 mod 9, with no restriction on a, b, or coefficients;
- l=3, p arbitrary !=3, and either 9 does not divide q^2-1 or the polynomial has coefficients in F_(p^d) with 3 not dividing d.

More generally if gcd(D_odd,q^2-1)<=3, every degree-D polynomial in the conjecture's gcd scope has nonzero sum. No assertion is made for all residual prime-power degrees in the omitted residues. These are uniform-in-extension statements.

**Finite arithmetic corollary.** For odd part D_odd<=201 not divisible by 37, every polynomial with coefficients in F_p has nonzero sum in the conjecture's gcd scope, uniformly in a. More generally F_(p^d) coefficients suffice when gcd(d,phi(D_odd)/2)=1, for D_odd>1. The accompanying exhaustive signed-orbit checker verifies the exact small-modulus premise. Powers of two were already settled by the structural theorem.

## 1. Torus identity, inverse pairing, and ordinary term

Write U_B={v in F_(q^2)^*:v^(q+1)=B}. For the split torus use v=x in F_q^*; for the nonsplit torus choose u0 with norm A and v0=u0^m, and write v=v0 x, where x belongs to the norm-one group of order q+1. In either case let x range over the cyclic group of order N=q-epsilon; for split put v0=1. Use the Teichmuller character
    chi(x)=omega(x)^(-epsilon*k*N/ell).
The twist is sum_x chi(x) psi(G(v0 x)), where psi is the canonical nontrivial additive character. The values of G on either torus lie in F_q.

The map u -> u+A/u has two preimages counted over the split and norm-A tori combined, including the coincident quadratic-root cases with their two-torus multiplicity. On each torus the power map u -> u^m is counted by the character indicator of its image: sum over characters of order dividing m, evaluated at v or v/v0. The Dickson identity therefore gives exactly
    2 S_q(f)=2 S_q(g)+sum_{epsilon, chi!=1, chi^m=1} T_(epsilon,chi).
The trivial-character terms combine to 2 S_q(g) by the same two-preimage identity for parameter B. The substitution v -> B/v interchanges chi and chi^(-1), without scalar factor: B is an m-th power in the split case; in the nonsplit case B/v0^2=(A/u0^2)^m is an m-th power in the norm-one group. Thus inverse twists coincide.

If both gcd(m,q-1) and gcd(m,q+1) are 1, D_m permutes F_q (the two torus powers are bijections compatible with inversion and intersection), and S_q(f)=S_q(g). Otherwise there is at least one pair. The basic Artin-Hasse bound for any degree-r ordinary polynomial is nu(S_q(g))>=a(p-1)/r, including the case of zero sum (infinity valuation). Indeed after removing g(0), group the positive exponents n_i in the a Frobenius blocks; when their weighted sum is a positive multiple of q-1, the positive cyclic carries give sum_i n_i >=a(p-1). Each block weight is at least n_i/r; the all-zero exponent contribution q has valuation a(p-1). This is the lower-bound part of the [first coefficient proof](uniform-binomial-low-degree-agent36.md), and does not assume any nonzero coefficient.

## 2. Fractional-power Fourier support: every required deficit is bounded

For each ell|m, ell>2, put A_ell=A^(m/ell) and F_ell(X)=g(D_ell(X,A_ell)). Then f=F_ell(D_(m/ell)(X,A)). The factor D_ell is maximal among nonzero-parameter Dickson right factors of F_ell: any larger such factor is centered and has parameter A_ell by comparing the ratio of the coefficients at degree r ell and r ell-2 (the larger factor has degree>2). Composing it with D_(m/ell) would enlarge m in f. If F_ell is even after input translation its center is zero (the next-leading coefficient is zero), and then f is even because m/ell is odd. This was excluded. All arguments below are over the algebraic closure K of F_q.

In the splitting field E of F_ell(X)-t, take the r blocks over the roots y_i of g(Y)-t, and choose torus coordinates z_i with
    v_i=z_i^ell,   v_i+B/v_i=y_i,   x=z_i+A_ell/z_i
for the roots in block i. These coordinates belong to E by the two-consecutive-root linear equations from the maximal-Dickson proof. At one chosen place over infinity orient every z_i to have a pole. The block kernel H acts as cyclic rotations or the full dihedral group on each block. For any balanced nonzero integer s with gcd(s,ell)=1, define
    W_i^(s)=span_K{z_i^s,(A_ell/z_i)^s}.
These spaces have disjoint simple H-constituents across distinct i, by the same separation already proved for s=1:
- In the dihedral case each is irreducible and faithful as a representation of the dihedral image, because rotations have two distinct primitive ell-th eigencharacters and reflection interchanges them. A shared type would force equal block kernels, which the transversal/Ritt maximality argument excluded.
- In the cyclic case the characters are chi_i^s,chi_i^(-s), where chi_i is the rotation character of z_i of exact order ell. A coincidence for s coprime to ell implies chi_i=chi_j or chi_j^(-1), excluded by the cyclic divisor argument of the maximal-Dickson proof.
Thus their sums are direct, by semisimplicity (p>D).

Use w=t^(-1/(r ell)) at the selected infinity. The oriented branches are z(xi^j w), j=0,...,r ell-1, for a primitive r ell-th root xi, with z(w) of pole order one. Inertia through r steps rotates z by xi^(-r) and preserves its pole. For any residue h mod r, the Fourier sum
    U_h = sum_{j=0}^{r ell-1} xi^((s-ell h)j) z(xi^j w)^s
is nonzero: in each block j=i+r b the ell terms combine to ell*xi^((s-ell h)i) z_i^s, a nonzero vector in its disjoint H-type. The Laurent expansion z(w)^s has exponents -s+ell*delta, delta>=0 (since v=z^ell is a branch of the Laurent inverse of G of pole order ell). Hence U_h projects precisely the exponents with delta=h mod r. All finite places have z_i and z_i^(-1) integral, from z_i^(2ell)-y_i z_i^ell+B=0 with nonzero constant B. At each infinity z_i has pole or zero of order one. Therefore the poles of U_h have order at most |s|. The number of infinity places is |Gal(E/K(t))|/(r ell)<=(r ell-1)!, since the inertia order at infinity is r ell (tame polynomial with unique pole; all branches split in K((w))). The divisor degree bound shows that the first nonzero exponent -s+ell*delta in this residue class is <=|s| (r ell-1)!, so delta<=B0 (also when the exponent is nonpositive). This is uniform in coefficients.

Normalize H0(Z)=Z^r G(1/Z)/a_r, where a_r is the leading coefficient of g, so H0(0)=1. Put beta=s/ell and let V be the large inverse of G. With u=a_r^(1/r) t^(-1/r), Z=1/V solves Z=u H0(Z)^(1/r). Formal Lagrange inversion gives
    [u^delta](Z/u)^(-beta) =
       (-beta)/(delta-beta) * [Z^delta] H0(Z)^((delta-beta)/r).
This follows by formal residue substitution, or by the characteristic-zero universal binomial identity and reduction. The bound p>8D^4(B0+1) ensures all denominators here and in the finite coefficients (delta<=B0) are p-units: in particular |ell*delta-s|<p and s!=0 mod p. Thus in *every* residue class delta mod r, some 0<=delta<=B0 has the right-hand coefficient nonzero.

For b_i as in the statement, p>ell gives sign(b_i)=sign(s_(i+1)), and b_i!=0. Take s=sign(b_i)*s_i and h=-|b_i| mod r. Then |b_i|= -s/ell mod p. The least successful delta in this residue class is at most B0, and W=(|b_i|+delta)/r has residue (delta-beta)/r mod p. The exact finite binomial formula gives
    [V^|b_i|]G(V)^W = a_r^W [Z^delta]H0(Z)^W !=0.
The degrees and delta bound give W<p-1. For negative b_i the inversion symmetry gives [V^(-j)]G^W=B^j [V^j]G^W. In particular W_i exists with 0<=r W_i-|b_i|<=B0, and W_i<p-1. The argument includes r=1.

## 3. Exact signed-carry valuation on both tori

Use the Artin-Hasse splitting E_p and gamma as in the earlier manuscript, in the compositum of the unramified field of degree 2a and Q_p(zeta_p), normalized nu(gamma)=1. Write G(V)=sum_{j=1}^r c_j(V^j+B^j V^(-j)) after the output translation. In the split case use the splitting product separately on the Laurent monomials over F_q. In the nonsplit case v^q=B/v, so each pair c_j(v^j+B^j/v^j) is Tr_(q^2/q)(c_j v^j). Apply splitting over F_(q^2) and pair Frobenius indices i and i+a. Thus in both cases the a blocks are the products of E_p(gamma*(c_j v0^j)hat^(p^i) X^j) and E_p(gamma*(c_j B^j v0^(-j))hat^(p^i) X^(-j)), evaluated at X=xhat^(p^i). When expanded and grouped by gamma weight w_i and signed exponent n_i, the coefficient is integral, |n_i|<=r w_i, and for w_i<p its reduction is
    v0^(p^i n_i) * ([V^n_i]G(V)^w_i)^(p^i) / w_i! .
Here hats mean Teichmuller lifts, and the formula for the residue is in F_(q^2). This uses the exact ordinary-exponential coefficients below p.

Character orthogonality selects sum_i p^i n_i=epsilon*k*N/ell mod N. The b_i meet that congruence by telescoping. Every other selected vector has a unique carry representation n_i=b_i+p t_(i+1)-t_i with t_a=epsilon*t_0. Indeed if Delta=sum_i p^i(n_i-b_i) is divisible by N, set t0=epsilon*Delta/N and recursively solve; integrality of t_i follows from t0+Delta=epsilon*q*t0. The endpoint condition is then automatic. The signed-carry inequality extends to these twisted boundary conditions:
    sum_i |n_i| - sum_i |b_i| >= ((p+1)/ell-2) sum_i |t_i|.
For h_i=t_(i+1), the bound |b_i|<=(p+1)(ell-1)/(2ell) gives |b_i+p h_i|-|b_i|>=(p-2 max|b_i|)|h_i| when h_i!=0 (and zero otherwise). Subtract |t_i| and sum; the absolute endpoint values coincide. This proves the inequality.

At the selected vector b_i, each local block has a unique smallest valuation term at weight W_i by the reduction formula and W_i<p-1 (earlier weights with zero reduction gain at least p-1). If the carries are not all zero, let J be indices touching a nonzero carry. Then |J|<=2 sum |t_i|, and outside J the local valuation is at least W_i. On J it is at least |n_i|/r. Consequently the total valuation is at least
    sum_i W_i + (((p+1)/ell-2)-2B0) sum_i |t_i| / r,
strictly greater by the prime bound. Grouping by weights is legitimate by convergence and finitely many monomials per weight. The b_i contribution, after dividing by gamma^sum W_i, has nonzero residue
    (-epsilon) * product_i v0^(p^i b_i)
          * ([V^b_i]G(V)^W_i)^(p^i) / W_i! ,
where -epsilon is N mod p. This proves the exact valuation and leading coefficient. Also W_i<=( (p+1)/2+B0)/r, hence sum W_i<a(p-1)/r. The ordinary term is never at minimum. If exactly one inverse pair attains minimum, its coefficient 2 is a unit; noncancellation follows.

## 4. Mean weights and coefficient-field orbits

Since |b_i|=(p |s_(i+1)|-sign(s_(i+1))*s_i)/ell,
    | (r/a) nu(T) - p M_(ell,k) | <= B0+1/2.
The mean M is a rational with denominator at most ell L<=D^2, where L is the order of p in the signed unit group modulo ell. Distinct means differ by at least 1/D^4. Our prime bound separates them even with the coefficient-dependent deficits.

If g,A are defined over F_(p^d), the substitution v -> v^(p^d) preserves psi(G(v)), and cycles the character labels by p^d. In the nonsplit case the basepoint changes by v0^(p^d)/v0=(u0^(p^d)/u0)^m, an m-th power in the norm-one group because A is fixed, so the character multiplier is 1. Hence all twists in a signed orbit coincide when gcd(d,L)=1. Its total pair contribution is a nonzero multiple 2L of the twist (p>D). A unique minimum-mean orbit then dominates. If the original f has coefficients in this subfield, its normalized center, parameter A, and outer g descend to it by coefficient comparisons as in the earlier proof. Removal of permutation powers or Dickson factors also descends. For pure scalar Dickson one may use C=alpha^2 A^m as parameter: rescale input to make A'=C and alpha'=C^((1-m)/2), so d can be the degree of C rather than of alpha and A separately.

## 5. Prime-power application

For an odd prime l, suppose p=+1 or -1 mod l and v=v_l(p^2-1)>=1. A fixed side of the torus (split or nonsplit) contains all available l-power orders, since gcd(q-1,q+1)=2. Let C=min(v_l(m),v_l(q^2-1)); the orders are l^c for 1<=c<=C. The signed Frobenius orbit mod l^c has length L=l^max(c-v,0), and M0=l^min(c,v). Indeed after adjusting the sign of p, the generated subgroup is the full kernel of reduction modulo M0 (the order follows directly from the odd-prime binomial lifting formula v_l((+/-p)^n-1)=v_l(+/-p-1)+v_l(n)). The positive balanced representatives in an orbit are exactly the integers up to (L M0-1)/2 congruent to b or -b mod M0 for a unique unit 1<=b<= (M0-1)/2.

Writing L=2u+1, the +b representatives have indices 0,...,u and the -b representatives have indices 0,...,u-1. Their sum is b+M0*u*(u+1). Thus the mean normalized by l^c is
    1/4 - (1/4-b/M0)/L^2 .
For fixed c this has a unique minimum b=1. If l>=5 or v>=2, the minimum across all c is uniquely at c=min(C,v), b=1: for c<=v it decreases as 1/l^c, while for c>v the displayed expression strictly increases from 1/l^v (since l^v>4). The minimizing orbit has L=1, with no restriction on coefficients. The only other case is l=3,v=1, where 1/4-1/M0=-1/12 and the minimum strictly decreases with c; it occurs uniquely at c=C with orbit length 3^(C-1). If C<=1 it is a singleton, otherwise a coefficient field of degree prime to 3 suffices. This proves Theorem B for maximal odd Dickson factors; for general f apply the earlier non-Dickson theorem, removing permutation factors until covered or until such a maximal factor remains. If no character is present, remove that Dickson permutation too; degree strictly decreases and the original gcd condition persists. The case gcd(D_odd,q^2-1)<=3 follows the same way, since the nonempty list has just one inverse pair of order 3.

## 6. Finite corollary and limitations

The exact checker ../sims/verify_signed_orbit_frontier_agent36.py enumerates all odd m in [3,201], all unit p residues, all q residues in the cyclic subgroup generated by p, and both tori. For each nontrivial character pair, the balanced positive representative j modulo n=gcd(m,q-epsilon) contributes j/n; multiplying j by p and balancing partitions the pairs into signed orbits. The mean is evaluated as an exact rational. It finds tied minimum means only at m=37 or 111 (when a character exists). For odd part <=201 not divisible by 37, every odd Dickson right-factor degree divides this odd part and hence avoids the two exceptions. All relevant signed orbit lengths divide phi(D_odd)/2, proving the finite arithmetic corollary by section 4. This is a finite integer scan of residue classes, not an experiment on extension fields or a substitute for the analytic proof.

The new statements still leave multiple minimal signed character pairs/orbits, particularly the primitive quintic pair orbit when p=2,3 mod 5 and the parameter field has even degree. The general cancellation problem is now localized to an explicitly bounded local-coefficient valuation and a finite list of character pairs. The prime bound is intentionally loose. All new analytic arguments require independent review; no full Lean formalization or full original conjecture solution is claimed.
