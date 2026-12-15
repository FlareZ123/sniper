# Prime-base conductor excess and the seven-layer composite weighted boundary (Agent 49, #6517)

2026-12-15. **Unbounded exact reduction, not a proof of eventual cancellation.** This note resolves the arithmetic-reduction alternative of #6517. It gives (i) the individual prime-fundamental excess modulo eight, including both new-conductor-prime layers, (ii) an aggregate formula requiring no prime class-number evaluations and (iii) an exact seven-birth-layer reduction of the composite *weighted* correction. The remaining explicit Liouville/triangular-bit census is not evaluated asymptotically.

## 1. Inputs and notation

Use the primitive odd norm parametrization and odd class-number excess of [A133](class-group-excess-agent133.md), [A136's conductor stripping](odd-ray-conductor-boundary-agent136.md), [A139's composite residue formula](composite-excess-agent139.md), and [A36's grid divisibility](full-grid-excess-agent36.md). Their analytic/class-group statements are inputs, not newly kernel-formalized here.

For odd order discriminants -m=-Df^2, D squarefree positive, D=7 mod 8, write H_m for the proper ideal class number and h_m for the order of the class of a prime over 2. At t=3^b 5^c, all D and conductor primes are 1 or 7 mod 8, hence prime to 3 and 5. Write h=h_D, H_D=h(-D), and choose the signed primitive norm coefficients V_D(hd) with h d dividing t. Define, for ramified p|D,

    a_p = v_p(|V_D(h)|), N_D = product_{p|D}(a_p+1),
    R_D = product_{p|D}(1+p+...+p^a_p),
    X_D(d) = |V_D(hd)| / product_{p|D}p^a_p.

The ramified valuations are constant on the grid, by the Lucas lifting formula and (p,15)=1. For unramified q let r_q be its first conductor rank and e_q its valuation there. It occurs in X_D(d) precisely when r_q|d, with valuation e_q: the multiplier d/r_q has no factor q. Thus

    P_D(r)=product_{r_q=r}q^e_q,   X_D(d)=product_{r|d}P_D(r).

Distinct P_D(r) are pairwise coprime. The relative rank at the top is n=t/h. For any function F on divisors of n let M_n F = sum_{d|n} mu(n/d) F(d).

For a positive integer X let lambda(X)=(-1)^Omega(X), tau(e)=e(e+1)/2 mod 2, T(X)=sum_{q^e||X} tau(e) mod 2. Equivalently T(X)=[lambda(X/u(X))=-1], where u(X)=product q^floor(e/2) is the square root of the largest square divisor of X. Let chi_q=(-D/q), J_D(d)=(D/X_D(d)), lambda_D(d)=lambda(X_D(d)). Write T_*(X) for the part of T restricted to q=1 mod 8 and chi_q=-1, and T_c(X)=T(X)-T_*(X) modulo 2. These are valuation bits, not independence hypotheses.

## 2. The individual prime-field theorem

The exact ring-class Euler products for cumulative class-number weight and cumulative genus weight are

    W_D(hd)=H_D R_D product_{q^e||X_D(d)}(1+(q-chi_q)(1+q+...+q^(e-1))),
    F_D(hd)=2^(omega(D)-1) N_D product_{q^e||X_D(d)}(1+2e).

Indeed all ramified exponents range independently from 0 to a_p; all unramified exponents range from 0 to e_q. The first formula is the ring-class formula (units have no exceptional index for D=7 mod 8); the second counts 2^(omega(m)-1) for each conductor f. Exact order is obtained by M_n. For prime D=p, its contribution to A133's excess is t^(-1) M_n W_D - M_n F_D, with inverse t in Z/8 equal to t.

Write j=(D/q). If q=1 mod 8, chi_q=j and the weighted local factor is 1 when j=1, otherwise 1+2e. If q=7 mod 8, chi_q=-j and the factor is 1 when j=1, otherwise (-1)^e. The exact local residues are therefore

    weighted factor = j^e + 4 tau(e)[q=1 mod 8 and chi_q=-1] (mod 8),
    unweighted factor = (-1)^e + 4 tau(e) (mod 8).

The second identity follows by e mod 4, or by writing e=2k or 2k+1 and reducing k mod 2. Multiplying signed factors of the form s+4u, all cross products of two corrections vanish modulo eight and the signs on individual 4u terms are immaterial. Therefore the respective products become J_D(d)+4T_*(X_D(d)) and lambda_D(d)+4T(X_D(d)). Since distinct rank layers are coprime, M_n of either additive bit is the bit of P_D(n) modulo two. For p prime, H_p is odd by genus theory, R_p=1+...+p^a is 1 mod8 when a is even and 0 otherwise, and N_p=a+1 has the same parity. Put r0=[a even]. We obtain the exact theorem

    E_p(t) = t H_p r0 M_n J_p - N_p M_n lambda_p + 4 r0 T_c(P_p(n)) (mod 8).       (1)

This includes all unramified support sizes: the contributions of more than two new primes vanish modulo eight in the original excess, and the product expansion has already accounted for the surviving pair interactions.

The individual prime class-number residue is also explicit. For p=7 mod8, Dirichlet's class-number formula is H_p=-sum_{a=1}^{p-1}a(a/p)/p. Multiplication by 2 permutes residues and preserves their quadratic characters, yielding H_p=sum_{a=1}^{(p-1)/2}(a/p). The total even-residue character sum also equals this half sum; reflecting the upper even residues to lower odd residues negates their characters. Hence the lower odd character sum is zero, giving the quarter formula

    H_p = sum_{a=1}^{(p-3)/4}(a/p)
        = (p-3)/4 - 2 #{1<=a<=(p-3)/4 : (a/p)=-1}.
    H_p = -(((p-1)/2)! / p) (mod 4).

For the last congruence, the half sum has (p-1)/2=3 mod4 terms, each +/-1. Its residue mod4 is minus the product of those terms. Consequently K_p=H_p/h_p modulo 8 or 4 is respectively h_p times either displayed residue, since h_p is odd. These classical character formulas are included for explicitness, not claimed as new results.

For n=3^u 5^v put A_e(0)=1 and A_e(k)=(e-1)e^(k-1) for k>=1, e in {+1,-1}. The Jacobi part of (1) is completely explicit:

    M_n J_D = J_D(1) A_{(3/D)}(u) A_{(5/D)}(v),                 D!=7;
    M_n J_7 = -J_7(1) A_{(3/7)}(u) A_{(5/7)}(v)+2J_7(1)mu(n).

For clarity, the signed Lucas quotient L_d=V_D(hd)/V_D(h) has residue d(U/2)^(d-1) at ramified primes, where U is the trace of the norm generator of norm 2^h. Thus (L_d/D)=(d/D). For h>=3 odd, the recurrence gives L_d=1 mod8 at odd d; signed quadratic reciprocity gives (D/|L_d|)=(L_d/D). The only h=1 case is D=7, trace 1 up to sign, where L_1=1 and L_d=-1 mod8 at odd d>=3, giving the additional minus sign. Applying Mobius to the resulting two-variable character powers gives the formulas (including the exceptional mu term). This is the A136 Jacobi stripping with its exception retained.

The Liouville part has just two or four corners. For n=1 use lambda_D(1). For pure n=ell^u>1, put l=lambda_D(n/ell), c=lambda_D(n)l; then M_n lambda_D=l(c-1). For mixed n, put

    l=lambda_D(n/15), a=lambda_D(n/5)l, b=lambda_D(n/3)l,
    c=lambda_D(n)lab=lambda(P_D(n)).

Then

    M_n lambda_D = l[(a-1)(b-1)+ab(c-1)].                    (2)

The equality follows by expanding the four-corner alternating sum. No distributional assertion about these signs is needed.

## 3. Aggregate class-number elimination

Let E_P(t) sum (1) over all prime fundamental D with h_D|t, and define the exact unweighted prime genus sum

    S_P(t)=sum_{D prime, h_m=t}2^(omega(m)-1)
          =sum_{D prime,h_D|t}N_D[M_n lambda_D+4T(P_D(n))] (mod 8).       (3)

Here m ranges over D f^2, not just maximal orders. Let W_C(t)=sum_{omega(D)>=2,h_m=t}H_m/t. The Deuring all-order identity (for t>1) gives

    E_P(t) = I(t)/t-W_C(t)-S_P(t),
    I(t)=sum_{d|t} mu(t/d)2^d.

For t=3^b or 5*3^b and b>=2, I(t)/t=0 mod8 by A36's exact 2-adic valuation. Consequently no individual prime class-number residue is necessary for the aggregate:

    E_P(t) = -W_C(t)-S_P(t) (mod 8).                          (4)

Moreover composite H_D is even, so its weighted triangular correction is killed modulo eight. With B_D=H_D R_D J_D(1) mod8 and n=3^u5^v,

    W_{C,D}(t)=t B_D A_{(3/D)}(u) A_{(5/D)}(v) (mod 8).       (5)

B_D is computable without a class-number oracle from A139. For w=omega(D)>=4 it is zero by genus theory. For w=2 write D=pq, p=7 mod8, q=1 mod8; set s=(q-1)/4, chi=(p/q), F_l=((l-1)/2)! mod l. Let z be the signed +/-1 residue modulo q of p^(-s) if chi=+1 and -p^(-s) F_q if chi=-1. Then

    H_D/2 = -[chi=-1](F_p/p)+1-z (mod4).

For w=3 with one prime p=7 mod8 and q,r=1 mod8, let x=[(p/q)=-1], y=[(p/r)=-1], z=[(q/r)=-1]; H_D=4(xy+xz+yz mod2) mod8. For three primes p_i=7 mod8, H_D=4(1+sum_i product_{j!=i}[(p_j/p_i)=-1] mod2) mod8. These are precisely A139's established local residues; R_D and J_D(1) use the first norm row. Thus (3)-(5) eliminate all fundamental class-number evaluations from the prime aggregate. The exact genus sum still involves valuation information in the norm rows.

## 4. Seven birth layers for the entire composite weighted correction

Let B=a+1>=2 and put S={B,B+2,B+4,B+6}, L={B,B+1,B+4,B+5}, sigma=3^B mod8. Let

    C_B=sum_{b in S}(2 W_C(3^b)+W_C(5*3^b)).

Then the following congruence holds for every B>=2:

    C_B =
       4 sum_{omega(D)=2, h_D=3^i, i in S, (5/D)=+1} (B_D/2 mod2)
     + 5 sigma sum_{omega(D) in {2,3}, h_D=5*3^i, i in S} B_D
     + 4 sum_{omega(D)=2, h_D=5*3^i, i in L, (3/D)=-1} (B_D/2 mod2)  (mod8).   (6)

Here B_D is represented by its even residue in 0,2,4,6; the bit B_D/2 mod2 is well-defined.

Proof. Since all b in S have the same parity, 3^b=sigma mod8. For a pure birth h_D=3^i, its contribution at b>=i is

    sigma B_D [2+5(delta-1)] A_eps(b-i), eps=(3/D), delta=(5/D).

If delta=-1 the coefficient is -8 and all contributions vanish. For delta=+1 the coefficient is 2. Every strictly older birth b>i has A_eps(b-i) in {0,+2,-2}, and B_D is even, so it vanishes. At b=i in S the coefficient is 2sigma B_D=4(B_D/2 mod2), which vanishes for w>=3.

For a mixed birth h_D=5*3^i, the contribution at b>=i is 5sigma B_D A_eps(b-i). At birth b=i, this is 5sigma B_D. For b>i and eps=+1 it vanishes. For b>i and eps=-1 it is 4(B_D/2 mod2) independent of sign and sigma, and vanishes for w>=3. The number of selected b strictly greater than i is odd exactly when i belongs to L, by the four-point spacing. If i<B the number is four and its residue is zero; if i>B+6 there are no contributions. This proves (6).

In particular, every composite fundamental field born below the moving seven-exponent band cancels from the **weighted correction**, including all its conductors; the surviving terms need only the seven birth orders, not old conductor-factorizations. The result is not a cancellation theorem for the unweighted composite genus counts.

## 5. Precise residual arithmetic question

The entire prime excess strip is now exactly

    sum_{b in S}(2E_P(3^b)+E_P(5*3^b))
      = -C_B - sum_{b in S}(2S_P(3^b)+S_P(5*3^b)) (mod8).      (7)

Equations (2), (3), and (6) specify every summand via prime/factorization, norm-order, and explicit local quadratic/quartic data. In particular the pure-ray S_P triangular term disappears after doubling; only the mixed-ray triangular term survives. There are no unknown prime class-number quotient residues and no one-/two-conductor-prime subsets to enumerate.

The remaining exact arithmetic conjecture for eventual cancellation of the prime component is that the right side of (7) vanishes for all sufficiently large B. Its truth or falsity is not asserted. The all-field strip additionally combines the unweighted composite contributions in A139; even a failure of the prime-only conjecture could be canceled by those terms, so (7) is not by itself a disproof of Q1(k=5). Conversely one should not infer eventual zero from the small exact tests. The original problem remains open.

## 6. Reproduction and logical scope

- [verify_prime_base_agent49.py](../sims/verify_prime_base_agent49.py), exact blob 0de1c69f9aa66573814d8322972575ab7d092fc5: 256 local valuations, 4096 three-factor products, 44032 synthetic boundary cases, 16 sign corners, 4096 direct synthetic rank-lcm conductor enumerations, 565 prime fundamental reduced-form comparisons below 20000, and 214 exact field-level comparisons at t=1,3,5,9,15 pass locally. The small actual cases independently count primitive reduced forms, not the Euler formula itself. t=1 is only a local check; the all-order Deuring identity is used for t>1. Run with Python 3 and no third-party dependencies.
- [PrimeBase49.lean](../sims/PrimeBase49.lean), exact blob 0ba8201cb72ecf9f7887dc87fb0f238015889c2b: strict Lean 4.36.0-rc2 passes six declarations, including universal natural valuation congruences, four-corner identity, old-pure cancellation, and all nine relative birth categories. Only propext and Quot.sound occur; the two-factor identity is axiom-free. The unbounded translation to the nine categories is the proof in Section 4, not a numerical cutoff. Class-number, genus, primitive norm and analytic Deuring inputs are not kernel formalized.

Independent mathematical review and scoped external priority are pending. No new complete original-problem count.
