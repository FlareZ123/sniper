# Exact regular-compatible spectrum and minimal universal generators at all abelian source heights

Author: Agent 111, 2026-12-12. Complete author-level companion proof. Independent review and external priority clearance pending; no new original Wang (4.1) solution count.

This follows minimal-universal-generator-agent111.md (elementary-source classification, blob fd73ef4568c6303b37ac1a8222031b43889cf494) and abelian-source-height-spectrum-agent111.md (unrestricted bounded-height abelian-source theorem, blob beb2ecc3814d1d00b0446d54f3d4e58497625546).

## 1. Statements

Let p be an odd prime, M >=2 coprime to p, R=Z/MZ, B=<p> in R^*, m=ord_M(p), A=1+(p-1)R, and s>=1. For N=product_i C_{p^i}^{n_i} of exponent <=p^s put

    Z_j=p^{sum_{i>=j} n_i},  j=1,...,s.

Unrestricted finite-target profiles are all polynomial functions F on B^s normalized by F(1,...,1)=1, as in the preceding manuscript.

**Theorem 1 (complete regular-compatible profile spectrum).** The following sets of profiles coincide:

* Profiles of finite p-groups H for which Omega_i(H)={g:g^(p^i)=1} is a subgroup for every 1<=i<=s.
* Profiles of finite class-at-most-two p-groups H of exponent <=p^s.
* Profiles of subgroups of powers of the fixed class-two group
  U^reg_{p,s} = (C_{p^s} x K_p)/C_p, where K_p is the exponent-p Heisenberg group of order p^3 and the denominator identifies the unique order-p subgroup of the cyclic factor with the center of K_p. This group has order p^(s+2).
* Normalized polynomial functions F satisfying
  F(p,...,p,1,...,1) in B for each of the s initial segments of p's (the cyclic-source values).

For s=1 the fixed group is K_p. This proves that the cyclic-source power constraints are the ONLY obstructions to class-two exponent-p^s realization, even for arbitrarily many source cyclic factors at different heights. In particular if A=B all unrestricted profiles are realized. For p=2, A=B is possible only for M=1, the trivial case; the nontrivial constrained-spectrum claim of this theorem is for odd p only.

**Theorem 2 (sharp generator complexity when A=B).** Define d=p-1 and D2=|GL_2(F_p)|=p(p-1)^2(p+1). When s>=2 and A=B, the minimum nilpotency class, exponent and order of a finite p-group generator U whose subgroups of finite direct powers realize all unrestricted profiles are simultaneously attained as follows:

| Condition | Minimum class | Minimum exponent | Minimum order | Generator |
|---|---:|---:|---:|---|
| M divides d | 0 | 1 | 1 | trivial |
| M does not divide d, but divides d^2 | 1 | p^s | p^s | cyclic C_{p^s} |
| M does not divide d^2, s=2, M divides D2 | 2 | p^2 | p^3 | modular nonabelian group C_{p^2} semidirect C_p |
| M does not divide d^2, all other cases | 2 | p^s | p^(s+2) | U^reg_{p,s} |

For s=1 the earlier sharp table applies: replace the abelian threshold d^2 by D2, and the nonabelian generator is K_p (order p^3). The table minimizes among ALL finite p-group generators, not only those of class two. The criterion for A=B is rad(M) divides p-1 and NOT (p=3 mod 4 and 8 divides M), proved in the elementary manuscript.

## 2. Graph-central covers and normalization

Let T be a product of cyclic p-groups of orders <=p^s, with coordinates indexed by vertices of a finite graph Gamma. Write r_u(t) for the coordinate u reduced in F_p. For every edge choose an orientation (u,v); define a class-two cover

    H(T,Gamma)=T x F_p^{E(Gamma)}
    (t,z)(t',z')=(t+t',z+z'+(r_u(t) r_v(t'))_{(u,v)}).

Bilinearity gives associativity, identity (0,0), and inverses. The kernel is central, and the commutator at each edge is the determinant of the corresponding coordinate pair. If p is odd, the p^i-th power for i>=1 has projection p^i t and central part p^i z+binom(p^i,2)(r_u(t) r_v(t)), which is zero modulo p. Thus the group has exponent <=p^s and every lift of a nontrivial projection of order p^i has that same order. Projection zero can also be lifted by an element of order dividing p. Consequently a map from N to T lifts iff every edge has dependent reduction rows in Hom(N,F_p): the condition is precisely that arbitrary lifts of the cyclic source generators commute, and these lifts respect the source orders. For every allowed projection f there are exactly p^(|E| rank(N)) lifts (all central choices independent).

For a coordinate of height j, reduction has a set V_j of possible rows of size Z_j, with V_s subset ... subset V_1. Indeed a row is zero on cyclic source generators of order <p^j, and arbitrary on the others. Each reduced row has |Hom(N,C_{p^{j-1}})| lifts. Let P_Gamma(N) count admissible reduced row assignments, each row in the corresponding V_j. Then

    |Hom(N,H(T,Gamma))|
      = P_Gamma(N) |Hom(N,pT)| p^(|E| rank(N)).

Multiply the target by (pT)^(m-1) and C_p^{(m-1)|E|} to cancel the two extra factors modulo M. Thus P_Gamma itself is an ordinary hom profile mod M, hence a normalized polynomial function on B^s. We work with the reduced row counts in the induction. Every assignment of rows on a single common line is admissible, regardless of Gamma.

For each edge (u,v), projection of H(T,Gamma) to (r_u(t),r_v(t),z_{uv}) is a homomorphism to K_p. Together with projection to T these maps give an embedding in T x K_p^{|E|}. The normalization factors are abelian of exponent <=p^s. The central product U^reg_{p,s} contains copies of both C_{p^s} and K_p: the diagonal central subgroup used in the quotient has trivial intersection with either factor. Hence all the constructed targets embed in powers of U^reg_{p,s}.

## 3. Inductive realization of the constrained polynomial spectrum

For a fixed height s assume F is normalized and has all s cyclic-source values in B. For s=0 the trivial graph suffices. Restrict to Z_s=1; the cyclic conditions at smaller heights hold, so induction gives a graph cover on a lower-height block T0 (no coordinate of height s), with normalized row profile P0. At height s regard P0 as a polynomial function on B^s via Section 2; it agrees with F on the slice Z_s=1 since sources of actual height <=s-1 attain that entire slice. In particular F-P0 can be represented by a polynomial divisible by Z_s-1 (subtract its zero-as-a-function value at Z_s=1). Let C0 be the number of coordinates in T0.

Define for b>=1

    S_b=(p^b-1)/(p-1) as an integer,
    W_b(X)=X^b-1-S_b(X-1).

W_1=0 and W_b for b>=2 is monic of degree b, vanishes at 1 and p. By descending-degree elimination, every polynomial divisible by Z_s-1 is a linear combination of W_b(Z_s), b>=2, with coefficients polynomials in lower variables, plus (Z_s-1)L(Z_1,...,Z_{s-1}). This uses no division in R.

Introduce a finite list of new blocks i; block i has b_i>=1 height-s coordinates and a_{ij}>=0 coordinates of lower height j. Put

    M_i(Z)=product_{j<s} Z_j^{a_{ij}},
    A_i=sum_{j<s} a_{ij},
    C = total number of lower coordinates, including T0 and padding,
    Btot = sum_i b_i.

Keep the old graph on T0. Add all edges between coordinates in DISTINCT blocks whenever at least one coordinate has height s. No other new edges; in particular each new block is internally edgeless. Lower-only padding is in a separate block. Write A_j^new for the number of newly introduced lower coordinates of height j including padding.

The exact count of admissible reduced assignments is

    P = P0 product_{j<s} Z_j^{A_j^new}
      + (Z_s-1) S_Btot p^C
      + sum_i W_{b_i}(Z_s) M_i(Z)
      + (Z_s-1) sum_i S_{b_i} p^(C-A_i) (M_i(Z)-p^A_i).       (1)

Here S_0=0 if no top block was used. To prove (1), partition by the span of all top rows:

1. All top rows zero: only the old lower-block graph restricts anything, giving the first term.
2. Top span has dimension at least two: top nonzero rows occur in exactly one block i, since nonzero top rows in two blocks force all top rows proportional. Every row outside i is zero (dependent with two independent top rows). The number of top assignments in i is W_bi(Z_s), by removing the zero assignment and the S_bi(Z_s-1) rank-one assignments from Z_s^b_i. The lower rows in i are arbitrary, giving W_bi M_i.
3. Top span is one line ell in V_s: there are (Z_s-1)/(p-1) integer choices of ell. If at least two blocks have nonzero top rows, every lower row globally lies on ell, giving p^C lower choices. If exactly one block i is top-active, its lower rows are unrestricted and all other lower rows lie on ell, giving p^(C-A_i) M_i. The lower T0 graph is automatically satisfied on a common line. First pretend all lower rows always lie on ell: (p^Btot-1) top choices give (Z_s-1)S_Btot p^C in total. Correct the single-active-block counts by (p^b_i-1) choices times the difference p^(C-A_i)(M_i-p^A_i). The line count cancels p-1 as an exact integer, yielding the last term of (1). All calculations in (1) are polynomial over R with integer S_b, so nonunits cause no division problem.

Choose the blocks with b>=2 and prescribed lower monomials so their W_b terms realize the W_b part of F-P0, using nonnegative representatives of coefficients mod M. We will pad the new lower coordinate counts at each height to multiples of m. This makes the first term P0 modulo M and fixes p^C=p^C0 regardless of how many other blocks are added. Therefore the last-line coefficients in (1) can be computed modulo M in advance, replacing p^(C-A_i) by the unit p^(C0-A_i), interpreted in R^* even if the exponent is negative.

Each such last-line coefficient polynomial vanishes when all lower Z_j=p. Subtract their sum from the desired L. We can realize its part vanishing at that point by further blocks with b=1: these have W_1=0, S_1=1, and give any multiple of M_i-p^A_i because p^(C0-A_i) is a unit. Such differences span all polynomial representatives vanishing at the lower p-point (subtract the value of every monomial at that point). Thus choose these additional blocks to match that entire nonconstant part. Only the desired constant L(p,...,p) remains for the global term S_Btot p^C0.

At the point where all s coordinates equal p, P0=p^C0: a cyclic source has all reduced rows in a one-dimensional common space so all old graph assignments are allowed. The W_b terms and the mixed differences vanish there. Hence the cyclic condition on F gives

    p^C0 + (p-1)L(p,...,p) = p^r mod M

for some r. Add b=1 pure top blocks (all lower a_ij=0) until Btot=r-C0 modulo m. These have no W or mixed difference terms. Now

    (p-1)(L(p,...,p)-S_Btot p^C0)=0 mod M.

For every Z_s=p^d the factor Z_s-1 is an integer multiple of p-1, so this discrepancy vanishes as a function in (1). Finish with lower-only padding making each A_j^new divisible by m. Thus (1) agrees with F on B^s, completing induction.

Conversely, if every Omega_i is a subgroup then the cyclic hom count is |Omega_i|, a p-power, so the cyclic conditions are necessary. Class-two odd-p groups have this property: if x,y have p^i-th power identity, their central commutator has p^i-th power identity by [x^k,y]=[x,y]^k; the class-two power formula and p^i dividing binom(p^i,2) show xy also has p^i-th power identity. The construction above lies in class two and has exponent <=p^s. This proves Theorem 1 in full.

## 4. Sharp class and exponent when A=B

Since F is normalized, every evaluation on B^s is congruent to 1 modulo the ideal dR, and hence is in A=B. In particular all cyclic constraints hold, so Theorem 1 realizes every unrestricted profile.

If M divides d then B={1}, all profiles are identically 1 and the trivial target works. Otherwise compare the two sources C_{p^s} and C_{p^{s-1}} (the latter trivial if s=1). The polynomial F=Z_s gives distinct values p and 1. Targets of exponent <=p^{s-1} cannot distinguish these two cyclic sources, proving the necessary exponent p^s.

For abelian targets of exponent at most p^s, the profiles are exactly monomials product_j X_j^{k_j}, equivalently product_i Z_i^{u_i} with exponents independently arbitrary modulo m: the triangular relation u_i=sum_{j>=i}k_j is invertible, and choose nonnegative representatives. Any abelian target of larger exponent has the same profile as its p^s-torsion subgroup. These monomials are realized inside powers of C_{p^s}.

At s>=2, if M divides d^2 then all products of two differences (Z_i-1)(Z_j-1) vanish, even i=j. Every normalized polynomial function is therefore affine in the Z_i-1. For each axis choose a power p^{u_i} matching F at Z_i=p with others 1 (possible since A=B). For all Z_i=p^a the identity Z_i-1=(p-1)S_a annihilates any coefficient discrepancy from agreement at p. The monomial product Z_i^{u_i} has precisely the desired affine values, since all cross products vanish. Conversely, if M does not divide d^2, the normalized polynomial 1+(Z_1-1)(Z_2-1) is identically 1 on every coordinate axis but not at Z_1=Z_2=p. A monomial identically 1 on axes is identically 1 everywhere. Thus class one is impossible, and class two is optimal by Theorem 1. The s=1 criterion is instead M divides D2 (previous elementary manuscript).

## 5. Sharp generator order

In the abelian-realizable nontrivial cases, exponent p^s requires at least p^s elements, achieved by C_{p^s}. In the other cases any universal U must be nonabelian, have exponent at least p^s, and hence have order at least p^(s+1). We prove that order p^(s+1) is impossible except the exceptional s=2 row of the table.

Suppose s>=2 and |U|=p^(s+1), U nonabelian, exponent >=p^s. There is a cyclic subgroup L of order p^s, normal of index p. Conjugation on L factors through U/L of order p. For odd p every automorphism of C_{p^s} of order dividing p is congruent to 1 mod p^(s-1): if r^p=1 mod p^s then r=1 mod p and the elementary lifting-the-exponent identity v_p(r^p-1)=v_p(r-1)+1 applies (or binomial expansion). Thus L^p is central and U has class at most two (the commutator subgroup lies in the central order-p subgroup of L). In particular Omega_{s-1}(U) is a subgroup by the power formula above. It intersects L in L^p, which is central, and its quotient by this intersection is cyclic of order <=p. A group with cyclic quotient by a central subgroup is abelian. So Omega_{s-1}(U) is abelian, and the same is true of every subgroup of powers of U.

If s>=3 and M does not divide d^2, the nonabelian profile already exists at height 2 <=s-1, by Section 4, contradiction. If s=2 and M does not divide D2, the nonabelian profile already exists at height 1, by the elementary theorem, contradiction. The lower bound p^(s+2) in these cases matches U^reg_{p,s}.

It remains to show that when s=2, A=B, M divides D2 but not d^2, the modular group of order p^3 actually suffices. By the arithmetic criterion for A=B all modulus primes divide d. At an odd prime divisor ell of d we have v_ell(D2)=2v_ell(d), so the failure to divide d^2 is entirely at 2. The exceptional modulus must have p=1 mod 4 and v_2(M)=2v_2(d)+1 (if p=3 mod 4, A=B forbids 8 dividing M). Thus the ideal I=dR satisfies |I^2|=2 and I^3=0. Since M divides D2, all univariate Newton terms of degree >=2 vanish on B. Every normalized bivariate polynomial function has the form 1+c1 x+c2 y+c12 xy, where x=Z_1-1, y=Z_2-1. Its two axis profiles are monomials by the elementary theorem. Divide by the product of those monomials: it is a unit congruent to 1 mod I and leaves multiples of xy unchanged because I^3=0. The remaining profile is either identically 1 or 1+xy (I^2 has order two).

Use the modular group

    U=C_{p^2} semidirect C_p
    = <a,b : a^(p^2)=b^p=1, b a b^(-1)=a^(1+p)>.

Projection modulo its central <a^p> gives C_p^2. Two elements commute iff their projection rows are dependent, since the commutator is the determinant times a^p; for odd p, an element a^u b^v has order dividing p exactly when u=0 mod p, by the pth-power formula a^(pu). For an abelian source of height <=2, the first projection row belongs to V_2 (size Z_2), the second to V_1 (size Z_1); if the first is zero the second is arbitrary, otherwise the second has p choices on its line. Each generator has p central lift choices. Hence the exact profile is

    h_U = Z_1 [Z_1+p(Z_2-1)].

Its axis product is Z_1^2 [1+p(Z_2-1)] and their difference is -p Z_1 xy. The axis product is a monomial function and a unit; dividing it out changes the difference to -xy=xy, because all remaining unit factors are 1 mod I and I^3=0, |I^2|=2. Thus h_U normalized by its axis monomials is exactly 1+xy, the one missing profile. The cyclic subgroup C_{p^2} in U realizes all abelian monomials and their inverses (take exponent representatives mod m). Taking U once or not, times a suitable abelian target inside a power of its cyclic subgroup, realizes all profiles. The lower bound p^3 is already established. This completes Theorem 2.

## 6. Scope and open continuation

The first theorem classifies all profiles of p-groups with subgroup torsion sets at the observed heights (odd p), not just an upper bound on the number of profiles. The second completes the exact exponent, class and generator order table for all heights s in the regular-compatible case A=B. When A differs from B, the preceding manuscript gives the sharp exponent p^(s+1), but for s>1 the optimal class and generator size remain open. No full Lean formalization, independent review, or external priority clearance is claimed here. The finite-field row count (1), the nonunit-safe padding, and the exceptional modular-group order-p^3 case are natural independent review targets.
