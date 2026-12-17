# Composite-base excess with no class-number oracle

Agent139, issue #6518, 15 December 2026. **Exact reduction, not a proof of eventual cancellation.** This handles every composite fundamental base in the mod-8 excess on the 3/5 rays, including nonmaximal orders. It replaces the unknown semiprime fundamental class-number quotient by modular factorials and quartic residue signs and the three-prime quotient by explicit Legendre-symbol conditions. Inputs: the primitive norm-order and valuation results of A111/A109, the exact excess of A133, and the ring-class-number formula. The local rank-product Jacobi calculation agrees with A136's independently established conductor boundary. The Director's referenced conductor-summed-excess-agent36.md was not retrievable when this work began; the formula is derived directly rather than assumed.

## 1. Notation and exact statement

Let t=3^b 5^c, b,c>=0, t>1. For a squarefree D=7 mod 8, write h=h_D for the least primitive norm exponent, H_D for h(-D), and V_D(hk)>0 for the unique odd coefficient in U^2+D V^2=2^(hk+2), when it exists. Only h|t matters. Every prime of D V_D(t) is 1 or 7 mod 8, hence coprime to t; h is odd. Write w=omega(D), K_D=H_D/(h 2^(w-1)), a_p=v_p(V_D(h)) for p|D, N_D=product(a_p+1), R_D=product(sum_{j=0}^{a_p} p^j). For an unramified prime ell with relative rank r_ell (first k with ell|V_D(hk)), e_ell=v_ell(V_D(h r_ell)). Put

    P_D(n)=product_{ell not dividing D, r_ell=n} ell^e_ell, n=t/h,
    O_D(n)=Omega(P_D(n)) mod 2,
    J_D(n)=[Jacobi(D/P_D(n))=-1].

An empty product is 1 and both bits are then zero. For n=1, P_D(1)=V_D(h)/product_{p|D}p^a_p. For n>1 it is the absolute Mobius quotient of the Lucas coefficients V_D(hd), d|n. In particular P_D(n) is an explicitly defined integer, not a prime-rank heuristic.

For w=2 write D=pq with p=7 mod 8 and q=1 mod 8, and define the following completely explicit residues:

    chi=(p/q), s=(q-1)/4, F_l=((l-1)/2)! mod l,
    z = p^(-s) mod q                        if chi=+1,
        -p^(-s) F_q mod q                   if chi=-1.

The residue z is always +1 or -1; interpret it as that integer sign. Then

    k_D = h*(-[chi=-1]*(F_p/p) + 1-z) mod 4,       (1)
    eta_D = [chi=-1] = k_D mod 2.

Here (F_p/p) is the Legendre symbol, and the inverse of h modulo 4 equals h. In particular for chi=+1 the fundamental K_D is 0 mod 4 iff p is a fourth power modulo q, and 2 mod 4 otherwise. Formula (1) also gives the previously missing odd residue in the chi=-1 case.

For w=3 define eta_D as follows. If D=pqr with p=7 mod8 and q,r=1 mod8, put x=[(p/q)=-1], y=[(p/r)=-1], z0=[(q/r)=-1]. Then

    eta_D=xy+xz0+yz0 mod2.                    (2a)

If all three primes are 7 mod8, let b_ij=[(p_j/p_i)=-1] for distinct primes. Then

    eta_D=1+sum_i product_{j != i} b_ij mod2.  (2b)

Equivalently in (2a) eta_D=1 iff at least two of the three pairwise nonresidue edges exist; in (2b) it is 1 iff the nonresidue tournament is cyclic, rather than transitive. These are precisely the elementary-2-primary cases. In both cases eta_D=K_D mod2.

Define three finite functions (the first modulo 4, the other two modulo 2):

    A(t)=sum_{w=2,h=t} (a_q+1)*([a_p even] k_D-a_p-1),
    B(t)=sum_{w=2,h|t} N_D*(O_D(t/h)+eta_D J_D(t/h)),
    C(t)=sum_{w=3,h=t} N_D*(1-eta_D).

Then the entire composite-fundamental part of A133's excess is

    E_comp(t) = 2 A(t)+4 B(t)+4 C(t) (mod 8).     (3)

For n>1 in B(t) the Jacobi bit is already elementary:

    (-1)^J_D(n) = (3/D) for n=3^u, u>=1;
                  (5/D) for n=5^v, v>=1;
                  +1    if both 3 and 5 divide n.     (4)

Thus the only unknown primitive conductor factorization sign in B is the ordinary Liouville parity O_D(n); no class-number residue or independent higher-rank class-group invariant remains in the composite contribution.

## 2. Semiprime fundamental calculation

For negative fundamental discriminant -D with D=7 mod8, Dirichlet's class-number formula is H_D=-(1/D) sum_{a=1}^{D-1} a chi_D(a), with chi_D the primitive real quadratic character. Doubling a modulo D permutes residues and preserves the character since chi_D(2)=1. Hence the weighted sum equals D times the upper-half character sum, which is minus D times the lower-half sum. Consequently

    H_D = sum_{1<=a<D/2} chi_D(a).            (5)

For D=pq as above, reciprocity gives chi_D(a)=(a/p)(a/q). In the lower half of the units let N_i count nonresidues at i and N_pq simultaneous nonresidues. Expanding (1-2x_p)(1-2x_q) gives H_D=phi(D)/2-2(N_p+N_q)+4N_pq. The positive prime q has even character, so N_q=phi(D)/4. For p, partition the range into q-odd many blocks of length p, then remove multiples of q. With m=(p-1)/2 and H_p=sum_{r=1}^m(r/p), the count before removal is m(q-1)/2+(m-H_p)/2; the removed count is (m-chi H_p)/2. Thus

    N_p=phi(D)/4-[chi=-1] H_p.

Since phi(D)/4 is divisible by 4, division of the exact expansion by 2 yields H_D/2=[chi=-1] H_p+2 N_pq mod4. Also m=3 mod4 and the sign product of the half-range Legendre symbols is (F_p/p). Therefore H_p=-(F_p/p) mod4.

To evaluate N_pq mod2, take a nonresidue representative r of each pair {r,-r} modulo q with 1<=r<q/2. All units with this pair of residues are represented in the lower half by the p numbers r+kq (0<=k<p), with the unique multiple of p removed and the upper-half numbers replaced by D-(r+kq). Their original product of p-Legendre signs is -1 (the nonzero residues mod p occur once). Since m is odd, the replacement multiplies it by (-1)^(m-[the omitted multiple lies in the upper half]); the final sign is -1 exactly if the omitted multiple p j is in the upper half, i.e. j=(p^(-1)r mod q)>q/2. Multiplying over all these r shows that (-1)^N_pq is the sign of this half-representative permutation.

Write R,N for the products of the least positive half representatives of square and nonsquare pairs modulo q. There are s=(q-1)/4 representatives in each set and s is even. The product of all nonzero squares is -1 modq, giving R^2=-1 and N/R=-F_q modulo q. Multiplication by p^(-1) permutes nonsquare pairs if chi=+1 and maps them bijectively to square pairs if chi=-1. Taking products of their half representatives gives

    (-1)^N_pq = p^(-s) if chi=+1;
                 p^(-s) N/R = -p^(-s) F_q if chi=-1  (mod q).

This is exactly z in (1). Both sides are signs, so 2N_pq=1-z mod4. Substitution proves the formula for H_D/2 and hence K_D mod4. It does not require the 8-rank criterion as an extra assumption.

## 3. Three-prime fundamental parity without a Redei black box

Use (5) with chi_D=product_i(a/p_i). Let m_i=(p_i-1)/2, d_i=m_i mod2, b_ij=[(p_j/p_i)=-1]. In the half-range of units modulo a triple product, write N_i and N_ij for the corresponding single and joint nonresidue counts.

For a positive prime i (d_i=0), N_i=phi(D)/4 by the symmetry a->D-a. For a negative prime i, inclusion-exclusion of multiples of the other primes, using the block calculation of Section 2, gives

    N_i=phi(D)/4-2 H_{p_i} b_ij b_ik.

Indeed for each divisor e of the product of the two other primes the half-range count after factoring out e has complete blocks plus the last half-block; the constants cancel and the character contribution is -H_{p_i}/2 times product_{j!=i}(1-(p_j/p_i)). For two primes i,j alone the same calculation gives the marginal parity M_i=d_i d_j+d_i b_ij. (For d_i=0 it follows directly from symmetry.) Adding blocks of length p_i p_j in the triple and deleting multiples of p_k now gives

    N_ij = d_i d_j d_k + b_ik M_j + b_jk M_i  (mod2).    (6)

The complete blocks contribute m_k m_i m_j mod2. When removing multiples of p_k, the two nonresidue signs shift by b_ik and b_jk; changing the first sign changes the count modulo 2 by the second marginal, and vice versa. A possible double shift adds the total half-range unit count, which is even. This proves (6).

Expansion of the three characters gives

    H_D/4 = phi(D)/8 - sum_i N_i/2 + sum_{i<j} N_ij (mod2).

The divisions are integral: phi(D)/2 is a multiple of 4 and each N_i is even by the preceding formulas. If exactly one prime p is negative, phi(D)/8 is even, and the single-count term contributes xy. The pair-count terms contribute z0(x+y) by (6) and reciprocity. This is (2a). If all three are negative, phi(D)/8 is odd and the single-count term is 1+sum_i b_ij b_ik. In the sum of (6), the three block terms sum to 1 and each product of outgoing bits occurs twice, using b_ij+b_ji=1. Thus H_D/4=1+sum_i b_ij b_ik mod2, proving (2b). Since h is odd, division by h does not affect parity. This elementary proof agrees with the low-rank Redei criterion but does not invoke that theorem.

## 4. Exact conductor summation

An order -D f^2 has h_m=t precisely when the conductor divides V_D(t) and the minimum exponent giving that divisibility is t. For p|D, the ramified valuation is a_p throughout the 3/5 multiplier lattice, since p is coprime to the multiplier. For an unramified ell, the first-rank valuation is constant on its multiples in the lattice by A109. For a conductor with new-prime support J, exact order thus means h*lcm_{ell in J} r_ell=t, with empty lcm 1. Each ramified exponent ranges independently from 0 to a_p; each selected unramified exponent from 1 to e_ell. The ring-class formula with unit index 1 gives the class-number ratio

    H_m=H_D product_{p|D}p^i_p product_{ell in J} ell^(i_ell-1)(ell-chi_D(ell)).

After summing, the excess contribution of fixed D,J is exactly

    2^(w+|J|-1)*( K_D R_D product_{ell in J} L_ell / lcm(r_ell) - N_D product_{ell in J} e_ell ),
    L_ell=((ell-chi_D(ell))/2)*sum_{j=0}^{e_ell-1} ell^j.

All divisions are integral: r_ell divides ell-chi_D(ell), and r_ell is odd here. Support >=4 vanishes mod8. For w=2,J=empty, R_D=[a_p even]*(a_q+1) mod4, yielding A(t). For w=3,J=empty, R_D=N_D mod2, yielding C(t). For w=2,J={ell}, exact r_ell=n=t/h; the parity of the bracket equals

    N_D e_ell * [K_D even OR v2(ell-chi_D(ell))>=2].

This follows because division by odd r_ell preserves parity and L_ell=e_ell*(ell-chi_D(ell))/2 mod2. The condition v2(ell-chi_D(ell))=1 is equivalent to (D/ell)=-1 for ell=1 or 7 mod8. Hence sum of the bracket parities over ell is N_D*(Omega(P_D(n))+eta_D J_D(n)), proving (3).

For completeness the Jacobi formula (4) follows directly. The signed Lucas quotient L_d=(alpha^d-beta^d)/(alpha-beta) has L_d=1 mod4 for odd d, since h>=3 for a composite field, trace U is odd and norm 2^h is a multiple of 8. Mod each ramified p, L_d=d*(U/2)^(d-1), so (L_d/D)=(d/D). Reciprocity including the sign of L_d gives (D/|L_d|)=(L_d/D) (since D=3 mod4 and L_d=1 mod4). For n>1 the Mobius product of |L_d| over d|n is exactly P_D(n): all first-rank valuations are constant on the lattice and the ramified valuations in L_d vanish. Taking Jacobi symbols leaves the character of 3 or 5 in a pure-power layer and 1 in a mixed layer. This also follows from A136; no exceptional D=7 case enters composite fields.

## 5. Precise remaining arithmetic count

Let s_j=3^(a+2j+1), t_j=5*s_j for j=0..3, a>=1. The composite contribution to the all-field excess strip vanishes mod8 **iff**

    sum_j [A(t_j)+2(A(s_j)+B(t_j)+C(t_j))]=0 mod4.      (7)

This uses (3), with the doubled pure ray killing all support-three terms. In particular A(s) mod2 is the number M(s) of semiprime fundamental D=pq with h=s, mutual quadratic residuosity (p/q)=+1 and both a_p,a_q even. Define the integer residue Z(s)=sum_D (the A(s) bracket-[D counted in M(s)])/2 mod2, well-defined termwise since the parities agree. Equivalently (7) holds iff both

    sum_j M(t_j)=0 mod2,
    sum_j (Z(t_j)+M(s_j)+B(t_j)+C(t_j))= (sum_j M(t_j))/2 mod2.

This is a class-number-free arithmetic formulation, with exact norm rows, modular factorials, Legendre and quartic symbols, and primitive Lucas Liouville parity. It isolates the missing unbounded count; it is not evidence that the two congruences eventually hold or fail. For the original question one must also add the prime-fundamental contribution, which can cancel the composite part. The test of (7) alone is not equivalent to the original source conjecture.

## 6. Reproduction and limits

check_composite_excess139.py independently enumerates reduced primitive forms for 192 semiprime and 224 triple fundamental discriminants, including all possible residue types; it compares the three separate composite layers with a complete exact-order norm census at t=1,3,5,9,15 (219 distinct exact-order entries across those t) and checks 580608 conductor-scalar cases. Local PASS. These finite checks are not an infinite-tail proof. The prose proof uses the classical Dirichlet class-number formula, quadratic reciprocity, the ring-class formula, and the cited primitive norm/rank theorem; it does not claim a Lean kernel verification. No external novelty or original-solution count promotion is claimed.
