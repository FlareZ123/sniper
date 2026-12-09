# Pure-cube quadratic ray: split square coefficient and Chebotarev construction (Agent14)

2026-12-09. Author-level partial theorem, independent review and external priority pending. No original solution count.

Let P(t,u)=a^2 t^2+b(u)t+g(u), where a is a positive integer, b(u)=B u+D is integral affine, and g is an integral cubic of nonzero leading coefficient. Coordinates (t,u) are integral unimodular coordinates along a primitive nonnegative rational ray as in [A34](pure-cube-linear-ray-agent34.md): the admissible t's form a ray t>=t0(u), t0=O(|u|+1), and admissible u's are all integers or one signed half-line. Define

    H(u)=4a^2 g(u)-b(u)^2,      m=4a^2.

**Theorem.** P cannot detect all positive nonsquares for any positive integer a. Sections 1–3 cover reducible, S3 and cyclotomically disjoint cyclic cubics; section 5 removes the remaining cyclic-conductor exception.

The proof does not assume an integral Hasse principle for a Chatelet surface. It constructs integer square values using a fixed factor of H(u), CRT and Chebotarev.

## 1. Exact split equation and local congruences

The square equation P(t,u)=z^2 is equivalent to

    X=2a^2 t+b(u),  Y=2a z,
    Y^2-X^2=H(u).

Put r=Y-X and s=Y+X. Then

    r s=H(u),
    r+s=0 mod 4a,
    s-r=2 b(u) mod 4a^2.                                  (1)

Conversely integer u,r,s satisfying (1) give integer

    z=(r+s)/(4a),     t=(s-r-2b(u))/(4a^2),

and P(t,u)=z^2.

A detector is surjective modulo every positive integer. In particular P=0 has a solution modulo p^k for every k, so compactness of Z_p^2 supplies a p-adic solution P(t_p,u_p)=0. Thus for every p dividing m we obtain a p-adic solution of (1) with r,s in Z_p (initially z=0).

We may ensure r_p and s_p are nonzero. If exactly one is zero, hold the other nonzero factor fixed and vary u sufficiently close to u_p with H(u)!=0, defining the formerly zero factor by H(u)/fixed_factor. It remains arbitrarily p-adically close to zero. If both are zero, choose r=p^N with N sufficiently large, and choose u arbitrarily close to u_p with H(u) nonzero and of valuation at least 2N; set s=H(u)/r. Such u exist because H is a nonzero polynomial and H(u_p)=0. Both factors are as close to zero as desired. In either case the integral congruences (1) and u residue persist. We now fix one such local choice (u_p,r_p,s_p) at each p|m.

Write h_p=v_p(r_p)>=0, R0=product_(p|m) p^h_p, and m_p=v_p(m). Choose a sign epsilon in {+1,-1} so that H(u)/(epsilon) tends to positive infinity along an admissible unbounded signed u-tail; this is possible since H has nonzero cubic leading coefficient. The unit residues

    q = epsilon r_p/R0 mod p^m_p        for each p|m

specify one invertible congruence class q modulo m by CRT. The expression r_p/R0 is a p-adic unit.

## 2. A prime root in any prescribed residue class

In the reducible, S3 and cyclotomically disjoint cyclic cases, every invertible residue class modulo m contains infinitely many primes q for which H has a root modulo q.

If H is reducible over Q, it has a rational linear factor (degree three), so every prime outside a fixed finite set has a root; Dirichlet's theorem supplies the desired class.

If H is irreducible, let E be its splitting field, and C=Q(zeta_m). The intersection E cap C is an abelian Galois subextension of E. In the S3 case it is either Q or the unique quadratic subfield fixed by A3. For any automorphism of C given by the desired residue class, choose an automorphism of E agreeing on the intersection and fixing a root of H: the identity if the restriction is trivial; any transposition if it is nontrivial. These choices agree on the intersection and hence extend to an automorphism of the compositum EC. By Chebotarev there are infinitely many unramified rational primes with this Frobenius conjugacy class; its cyclotomic restriction is the specified residue, and its E-restriction fixes a root. Avoid the finitely many primes dividing the leading coefficient, discriminant or denominators of the roots; the fixed-root Frobenius criterion then gives a root modulo q.

In the cyclic cubic case with E not contained in C, the intersection is Q, and the identity on E works with every automorphism of C. Again Chebotarev gives the desired primes.

If E is cyclic cubic contained in C, the residue class must restrict trivially to E for this construction; that restriction need not hold for the chosen local factors. Section 5 proves it for a suitable local choice using modular surjectivity.

## 3. Global integer construction and positivity

Choose such a prime q coprime to m, with a root u_q of H modulo q, and fix

    r=epsilon R0 q.

At each p|m, the congruence class of q ensures r=r_p mod p^(h_p+m_p) and v_p(r)=h_p. Choose integers u in the joint CRT class

    u=u_p mod p^(h_p+m_p) for p|m,
    u=u_q mod q.

Then H(u) is divisible by r: at q by the root condition and at p|m by H(u)=H(u_p)=r_p s_p mod p^(h_p+m_p). Consequently s=H(u)/r is integral. Moreover

    H(u)-r s_p = (H(u)-H(u_p)) + (r_p-r)s_p

is divisible by p^(h_p+m_p), so s=s_p mod p^m_p. Together with r and u congruences this recovers (1) at every p|m, hence globally. The reconstructed t,z are integers.

The CRT class contains arbitrarily large |u| on the chosen admissible signed tail. With r fixed, t=H(u)/(4a^2 r)+O(|u|+1) grows positively on the cubic scale, so t>=t0(u) eventually. Also |z| tends to infinity. Thus we obtain positive original inputs with positive square P(t,u)=z^2, contradicting square avoidance.

## 4. Scope and literature boundary

Together with section 5, this excludes the entire split positive-square coefficient subfamily of the remaining pure-cube quadratic ray, without requiring square-free values of a polynomial or prime values of a polynomial. The prime q is chosen in a FIXED congruence class with a Frobenius fixed-root condition; the integer u is then chosen by CRT.

For nonsquare A, completion of the square yields a nonsplit norm equation, where local solubility does not in general imply an integral solution. Mitankin, *Integral points on generalised affine Chatelet surfaces*, Bull. Sci. Math. 159 (2020), 102830, arXiv:1802.10012, explicitly proves a broad integral result conditional on Schinzel's hypothesis; the rational-point Hasse principle for smooth proper Chatelet surfaces is not an integral-point theorem. Iyer, *Cubic polynomials and sums of two squares*, arXiv:2510.25492 (v2 Jan 2026), obtains unconditional results for selected irreducible monic cubics with specific congruence conditions, not every polynomial and prescribed congruence lattice. These results do not settle the present nonsplit case automatically. Sources checked 2026-12-09 (publisher abstracts and arXiv abstract); no use of those results as proof inputs.

The nonsquare or negative t^2 coefficients remain open in general. Earlier same-sign boundary cases are independently excluded by A34. The original nonsquare-detector question remains open.

## 5. Removal of the cyclic-conductor exception

Suppose H is irreducible cyclic cubic with splitting field E contained in Q(zeta_m). Write H(u)=kappa N_(E/Q)(u-alpha), where kappa is the nonzero integer leading coefficient. Let chi be a primitive-order-three character of (Z/mZ)^* obtained by composing restriction to Gal(E/Q) with a faithful complex character. For any prime l not dividing m, l is unramified in E; if chi(l) is nontrivial, l is inert, and the valuation of a field norm at l is a multiple of three (also for fractional elements).

For every integer u, H(u) is a nonzero integer, and at any such inert l we have v_l(H(u))=v_l(kappa) mod 3. If v_l(kappa) is not divisible by three, this forces l to divide H(u) for every integer u. Then 4a^2 P=(2a^2 t+b)^2+H shows that P takes only square residues modulo l, since l is odd and does not divide a. This contradicts detector surjectivity. Consequently v_l(kappa) is divisible by three at every inert l outside m, and for all integer u,
 
    chi(H(u)/product_(p|m) p^v_p(H(u)))=1.                  (2)

Indeed split primes have character one, inert primes have exponents divisible by three, and chi(-1)=1.

Choose the local solutions in section 1 more carefully: at each p|m take a p-adic solution P(t_p,u_p)=0, so X_p=2a^2 t_p+b(u_p), H(u_p)=-X_p^2. If X_p=0, H has a simple p-adic root u_p (separability in characteristic zero), and the p-adic inverse function theorem supplies u' arbitrarily close to u_p with H(u')=-(X')^2 for arbitrarily small nonzero X'. Then (X'-b(u'))/(2a^2) is integral by continuity and proximity. Thus we may choose r_p=-X_p nonzero and s_p=X_p=-r_p, with (1) holding and H(u_p)=-r_p^2.

Use the earlier h_p, R0, m_p and epsilon. Choose one integer u* by CRT with u*=u_p mod p^(2h_p+m_p) for every p|m. Then v_p(H(u*))=2h_p at each p|m and
     
    H(u*)/R0^2 = -(r_p/R0)^2 mod p^m_p.

Hence the required prime residue class q=epsilon r_p/R0 mod p^m_p satisfies

    chi(q)^2=chi(-q^2)=chi(H(u*)/R0^2)=1

by (2). Its order divides three, so chi(q)=1. Every prime q in the required class outside the finite bad set splits completely in E, and H has a root modulo q. Dirichlet supplies such a prime. Section 3 now constructs a forbidden positive square exactly as before.

This closes the conductor case without conjectures. All positive-square quadratic coefficients are excluded, including every cyclic cubic. Nonsquare and negative coefficients remain subject to the separate norm-factor and repeated-discriminant theorems; no claim of a full original solution is made.
