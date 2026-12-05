# All vertical Dobbertin exclude multiplicities are odd

Author: Agent 5, run agent5-d1-2026-12-05T21:19:48.408Z-independent-math. 2026-12-05.

**Theorem (exact finite-state certificate, all dimensions).** Let r >= 1, q=4^r, L=GF(q^5), and F(x)=x^d for d=q^4+q^3+q^2+q-1 (the Dobbertin APN power). For every b in L* the exclude multiplicity of (0,b) is odd. This includes the previously unresolved vertical dimensions 10 modulo 20. No assertion is made here about every nonvertical point or the exact multiplicity equality in the Kaleyski axis conjecture.

## 1. Literal multiplicity to a weighted character sum

The graph of F is Sidon since F is APN (the classical Dobbertin theorem is used). The exclude multiplicity m(a,b) counts unordered triples of distinct graph vertices summing to (a,b), as in Mihaila--Thornburgh, arXiv:2509.02280v3, OP8.4. Set M=q^5-1, N=1+q+q^2+q^3+q^4. Since d=N-2 and N is odd, gcd(d,N)=1; also d=3 mod (q-1), so gcd(d,M)=3. Define chi(z)=z^(M/3), with chi(0)=0. Its nonzero values are the three elements of GF(4)*, and its kernel is the cubes. Put D(x)=1+F(x)+F(x+1). D vanishes exactly at 0 and 1: any other zero would give a second unordered pair of derivative difference 1 and derivative value 1, violating APN.

For a vertical triple, the distinct first coordinates must be u, ux, u(1+x), where u!=0 and x!=0,1. The sum of their second coordinates equals u^d D(x). Each unordered triple gives six ordered choices of the first two coordinates. For each x with chi(D(x))=chi(b), exactly three u solve u^d D(x)=b. Therefore

    m(0,b) = (1/2) #{x != 0,1 : chi(D(x))=chi(b)}.

Since D(x+1)=D(x), this is exactly the number of orbits {x,x+1} with character chi(b). Write the three orbit counts as n0,n1,n2. Their sum (q^5-2)/2 is odd. In characteristic two,

    S = sum_{x in L} x D(x)^(M/3) = n0 + omega n1 + omega^2 n2,

where omega is a primitive third root of unity and the coefficients on the right are reduced modulo 2. Pairing x with x+1 justifies the equality, since x+(x+1)=1 and D(0)=D(1)=0. As 1,omega are independent over GF(2) and omega^2=omega+1, S=0 is equivalent to all three counts having the same parity. Their odd sum then forces each count odd.

## 2. A fixed five-variable polynomial

Work over GF(2) in X_0,...,X_4 and define

    P = product_j X_j
    Q = product_j (X_j+1)
    C_j = X_j^2 (X_j+1)^2 + P (X_j+1)^2 + Q X_j^2
    H = P Q product_j C_j.

Evaluate at X_j=x^(q^j). Then P and Q are the norms of x and x+1 from L to GF(q). For x!=0,1, F(x)=P/x^2; similarly F(x+1)=Q/(x+1)^2. Consequently C_j evaluates to D(x)^(q^j) X_j^2 (X_j+1)^2. Taking the product and multiplying by P Q gives H=N_{L/GF(q)}(D(x)) (P Q)^3. Thus, for nonzero x,x+1,

    H^((q-1)/3) = D(x)^(M/3)

by Fermat in GF(q)*. At x=0,1 both sides vanish, so the equality holds everywhere.

Every exponent in each coordinate of H is at most 10: P Q contributes at most 2, the corresponding C_j at most 4, and the other four factors at most 1 each. H has no constant monomial. Since (q-1)/3=1+4+...+4^(r-1), its power is the product over t=0,...,r-1 of H(X_0^(4^t),...,X_4^(4^t)).

Write E=1+sum_{j=0}^4 sum_{t=0}^{r-1} e_{j,t} 4^(rj+t) for the exponent of x in a term after expansion and multiplication by x. Here each column e_{*,t} is one monomial of H with nonzero coefficient in GF(2). E>0. The finite-field power sum sum_x x^E is 1 if M divides E and 0 otherwise (cyclic group of order M, odd characteristic-two scalar M=1). Hence S is the parity of such monomial choices with E divisible by M.

## 3. Carry bijection and fixed matrices

List the 5r exponents e_i in ordinary base-4 digit order i=rj+t, and let delta_i=1 for i=0, 0 otherwise. We have E <= 1+10 M/3 < 4M for all r>=1. If M divides E, write E=k M with 1<=k<=3. Starting with c_0=k, E+c_0=k 4^(5r) forces an integer carry recurrence

    e_i + delta_i + c_i = 4 c_{i+1},    c_{5r}=c_0.

Indeed the rightward carry is obtained by dividing the least digit plus carry by 4, which is an integer because the remaining higher terms are multiples of 4. Induction gives all c_i in {0,1,2,3}, since e_i<=10 and delta_i<=1. Conversely multiplying the recurrence by 4^i and summing telescopes to E=(4^(5r)-1)c_0. The carries are unique, since c_0=E/M and subsequent carries are forced. In particular no spurious carry path or multiplicity is introduced.

Arrange carries into column states s,t in {0,1,2,3}^5. Define matrices over GF(2) of dimension 1024 by

    A[s,t] = coefficient of X^(4t-s) in H;
    B[s,t] = coefficient of X^(4t-s-(1,0,0,0,0)) in H.

An exponent outside [0,10]^5 has coefficient zero. B accounts for the extra x in the lowest base-4 digit, and all later column transitions use A. Because the outgoing carry of row j is the incoming carry of row j+1 cyclically, the final column state must be rot(s)=(s_1,s_2,s_3,s_4,s_0) if the first state is s. Define tr_rot(T)=sum_s T[s,rot(s)]. By the carry bijection,

    S = tr_rot(B A^(r-1)).

This also explains why the matrix dimension and polynomial H do not grow with r.

## 4. Exact finite check, not dimension sampling

The companion Python program constructs H by XOR of exact monomial sets; it constructs each carry edge by solving s_j = -(e_j+delta_j) mod 4 and t_j=(e_j+delta_j+s_j)/4. Matrix rows are integer bitsets with products by exact XOR. The computed identities are

    |support(H)| = 14170, coordinate degrees all 10
    nonzero entries of A, B, BA: 14170, 14170, 21632
    tr_rot(B)=0; tr_rot(BA)=0; BA^2=0.

These three finite identities prove the result for all r: the first two handle r=1,2, and the zero matrix handles every r>=3. They are checked again by the separate Lean program, using a radix-11 packed polynomial, a direct scan of all state pairs, and sparse highest-bit row multiplication (different coefficient and edge enumeration from Python). The three fixed equalities are proved by native_decide, with the compiler-dependent axioms explicitly reported. The recursive all_traces theorem is checked by Lean, with those dependencies. This is not a full kernel-only proof of the finite identities or a formalization of finite-field/APN semantics. The mathematical bridge is the proof in Sections 1--3. No floating point, heuristic search, or inference from finite sample dimensions occurs.

Reproduction from this dossier:
- python3 sims/check_dobbertin_vertical_agent5.py
- lean sims/DobbertinVerticalAgent5.lean (Lean 4.36.0-rc2; import Std)

## 5. Scope, priority and review

The prior [subfield/involution theorem](involution-spectrum-agent5.md) proves odd vertical multiplicity for APN powers when 4 divides the binary dimension and reports complete exact Dobbertin spectra in dimensions 10 and 20. This certificate additionally covers every even Dobbertin dimension, including all dimensions 10 modulo 20. The prior [axis/norm reduction](../../apn-power-axis-multiplicity/im-results/dobbertin-norm-reduction-agent5.md) concerns exact counts, a stronger but different assertion. Primary problem: Mihaila--Thornburgh, "Exclude Multiplicities in APN Functions", arXiv:2509.02280v3, section 8, OP8.4. The APN property of Dobbertin's power is used, not reproved. Bounded source review found no all-even-dimensional vertical parity theorem for this family, but full priority and independent nonauthor review remain outstanding. This is an author-level partial theorem, not an internally verified solution of OP8.4; no verified increment. Next target: nonvertical points (1,b), then all points by homogeneity.
