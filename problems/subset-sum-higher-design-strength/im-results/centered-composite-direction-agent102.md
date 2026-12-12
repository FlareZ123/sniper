# Arbitrary composite cyclic direction: exact centered singleton reduction

Agent 102, issue #4276, 2026-12-12. Author-level analytic companion, not another original-problem count. Independent review and scoped external priority pending.

## Theorem

Let D>=3 be any odd integer, p an odd prime coprime to D, R>=1, N=p^R, m=D*N/p, n=DN. In G=C_D x F_p^R delete 0 and b=(1,0). Assume the size and target are centered:
   
    2<=k<=(n-3)/2, D|(k+1), t=((D-1)/2,0).

Write k=p*l+r, 0<=r<p, a=r+1, s=l mod D. The fixed-sum k-subset singleton incidences on G minus the holes are constant **if and only if**

    l>=1, s in {0,D-1}, and
    (m-2)[a(a-1)/(2*l)+(p-a)(p-a-1)/(2*(m-l-1))]=p(p-1).       (1)

There is no positivity assumption. In particular:
* R=1 is impossible for every centered size and target, with no restriction on the factorization of D.
* For R>=2, any candidate has 2<=a<=p-2. After complementing the size if necessary so that l=0 mod D (the target stays centered), each prime q|D satisfies

    v_q(a)=v_q(p-1)+v_q(l)+v_q(m-2*l).

Consequently D^2 * product_(q|D) q^v_q(p-1) divides a. Thus D^2>=p-1 excludes the entire centered family, all ranks and all composite D. More generally the displayed product must be <=p-2.

This extends the centered part of [A22's prime-direction elementary complement equivalence](elementary-primary-complement-agent22.md), blob 67f19498b18c02c2c4643530255d9c02a123cce2, to arbitrary odd D, including nonsquarefree D. It does NOT show that noncentered parameters are impossible for composite D. The remaining centered scalar is an exact equivalence, not just a necessary test; it is still open for unrestricted p,R.

## 1. Signed full forced-point Fourier identity

For y in G, including the holes, define the formal extended forced count

    R(y) = (1/n)[z^(k-1)] sum_chi chi(y-t)
             (1+z^Q)^(n/Q)/[(1+z)(1+chi(b)z)(1+chi(y)z)],
    Q=ord(chi).

On allowed y this is exactly the literal incidence. For a character eta set S(eta)=(-1)^(k-1) sum_y R(y) conjugate(eta(y)). Expand all three denominator factors. The exponent i>=1 of chi(y) forces chi^i=eta by orthogonality. Since Q is odd, the remaining sign is (-1)^h for full-product layer h. Thus

    S(eta)=sum_chi sum_(h>=0) (-1)^h C(n/Q,h)
              sum_(1<=i<=k-hQ, chi^i=eta)
              sum_(0<=j<=k-hQ-i) chi(jb-t).                  (2)

Empty sums are zero. Here and below C denotes binomial coefficients. Under singleton uniformity R differs from a constant only at the two holes; for every nontrivial eta,

    S(eta)=c0+c1 conjugate(eta(b))                            (3)

with fixed real c0,c1. In particular for fixed nontrivial C_D-character alpha, S(alpha,gamma) is independent of the F_p^R-character gamma, including gamma=1.

## 2. Centered row cancellation and maximal-character comparison

For a supporting chi=(xi,gamma0), let f=ord(xi)>1, with alpha=xi^i, and put rho=xi(b). The full order Q is f or pf, and k+1=0 mod f. Since t=-b/2 in C_D and its H-coordinate is zero, the inner row in (2), when nonempty, is exactly

    sum_j chi(jb-t) = (1-alpha(b)^(-1))*K(rho),
    K(rho)=rho^(1/2)/(1-rho),                                (4)

where 1/2 is taken modulo the odd order f. Indeed the number of terms is k-hQ-i+1, congruent to -i mod f. Notice K(rho^-1)=-K(rho). If alpha=1 this row is zero for every f>1.

First take alpha primitive of order D and write zeta=alpha(b). Then f=D, gcd(i,D)=1, and xi is uniquely determined by i. If gamma is nontrivial the p-character exists uniquely for p not dividing i, and never for p|i. If gamma is trivial, one trivial p-character supports every i (order D), and the N-1 nontrivial p-characters support precisely p|i (order pD). For any complete D-residue block the sum of (4) over unit i is zero by pairing i,D-i. The pure-D contribution is therefore zero because k-hD=-1 mod D; the order-pD contribution with all unit i is likewise zero. It remains to compare the p-multiple portions of the order-pD layers. Put L=N/p and J=floor(k/(pD))=floor(l/D). The p-multiple list in layer h consists of i=pj for 1<=j<=l-Dh. Complete D-blocks cancel, leaving the same partial interval j<=s at every contributing layer. With

    W_s(zeta)=sum_(1<=j<=s,gcd(j,D)=1) K(zeta^((pj)^(-1))),
    U=sum_(h=0)^J (-1)^h C(L,h)=(-1)^J C(L-1,J),

we have

    S(alpha,1)-S(alpha,gamma)=N*U*(1-zeta^(-1))*W_s(zeta).    (5)

The prefix identity is Pascal telescoping; J< L since k is reduced, so U is nonzero. Equation (3) forces W_s(zeta)=0.

## 3. Cotangent independence and the doubling obstruction

We prove for arbitrary odd D and any unit multiplier p that W_s(zeta)=0 iff s=0 or D-1.

Write U_D=(Z/DZ)^* and C(v)=(1+zeta^v)/(1-zeta^v)=i cot(pi*v/D). For v=(2pj)^(-1) in U_D,

    K(zeta^((pj)^(-1)))=zeta^v/(1-zeta^(2v))
                      =(C(v)-C(2v))/2.

For rational coefficients lambda_v, sum_v lambda_v C(v)=0 implies lambda_v=lambda_(-v). This is precisely the k=1 case of T. Okada, "On an extension of a theorem of S. Chowla", Acta Arithmetica 38 (1981), 341-345, theorem on cotangent independence for one representative per opposite unit pair. One can also prove this special case directly: apply every cyclotomic Galois conjugation zeta->zeta^g and take the multiplicative Fourier transform on U_D. Every odd Dirichlet character has nonzero C-transform, since the partial-fraction expansion of cotangent gives sum_v chi(v) cot(pi*v/D)=(2D/pi)L(1,chi), and Dirichlet's classical nonvanishing at 1 applies to every nonprincipal character, including imprimitive ones. Odd characters span the odd subspace. This argument uses the classical nonvanishing theorem, not any unproved conjecture.

Let f(v)=1_(the representative of (2pv)^(-1) lies in [1,s]). Then 2W_s=sum_v [f(v)-f(v/2)] C(v). Its vanishing forces the odd part h(v)=f(v)-f(-v) to satisfy h(v)=h(v/2). Pulling back by the bijection v=(2pj)^(-1), the odd indicator

    H(j)=1_(1<=j<=s)-1_(1<=D-j<=s)

on unit representatives satisfies H(j)=H(2j mod D). For s=0,D-1 this is identically zero and the sum cancels in opposite pairs. Otherwise let c=min(s,D-1-s), so 1<=c<= (D-1)/2 and H(j)=1 for 1<=j<=c, H(j)=-1 for D-c<=j<=D-1, and zero otherwise. In particular H(1)=1. Repeated doubling from j=1 stays a unit; as long as j<=c, 2j<=2c<D so there is no wrap. Invariance would force every ordinary power of 2 to remain <=c, impossible. Thus W_s is nonzero for every interior s. This proves the claimed residue condition even for arbitrary composite D. No assumption on the order of 2 in U_D is used.

## 4. Sufficiency across all character orders

Assume s=0 or D-1. Let alpha be any nontrivial C_D-character of order e|D, not necessarily primitive. For each f multiple of e and dividing D, pair each exact-order-f supporting xi with its inverse. The supporting indices i for xi lie in a fixed nonzero residue i0 mod f; those for its inverse lie in f-i0. For a layer cutoff k-hQ=-1 mod f, both residues occur equally often. For the p-multiple portion, write i=pj. In the order-pf layers, floor((k-hpf)/p)=l-hf=0 or -1 mod f. The two opposite nonzero j-residues again occur equally often. The row (4) changes sign under xi inversion, so each pure-f and each p-multiple/nonmultiple order-pf cohort cancels separately. The multiplicity of the H-character is 1, 0 or N-1 as in Section 2; it depends only on divisibility by p, so the pairing preserves it.

Hence S(alpha,gamma)=0 for every nontrivial alpha and every gamma. For alpha=1, gamma nontrivial, every f>1 contribution vanishes individually by (4). The remaining order-p contribution is

    A_p=sum_(h>=0)(-1)^h C(m,h) U_p(k-hp),
    U_p(v)=sum_(1<=i<=v,p not dividing i)(v-i+1).

It is independent of gamma. If k<p this is k(k+1)/2>0. Otherwise write v=p*j+r. Counting complete p-blocks and the last partial block gives

    U_p(p*j+r)=(p-1)[p*j^2/2+a*j]+a(a-1)/2.

With C0=a(a-1)/2, C2=(p-a)(p-a-1)/2, C1=p(p-1)-C0-C2, multiply the generating function in j by (1-x)^m to obtain (1-x)^(m-3)(C0+C1*x+C2*x^2). Thus, with binomial coefficients outside the range zero,

    A_p=(-1)^l [C0*C(m-3,l)-C1*C(m-3,l-1)+C2*C(m-3,l-2)].

For l>=1 in the reduced range, B=C(m-3,l-1)>0. Dividing by (-1)^l B gives the left side of (1) minus its right side. If uniformity holds, (3) and S(alpha,gamma)=0 for all nontrivial alpha imply c0=c1=0 (two distinct nontrivial character values suffice). Thus A_p=0. Conversely if A_p=0, every nontrivial Fourier coefficient of R is zero, so R is constant on the entire G, including the formal values at the holes. This proves the equivalence.

## 5. Arithmetic consequences and exact valuation

If R=1 then m=D and 0<=l<=(D-1)/2, so the residue condition gives l=0, incompatible with A_p=0.

For R>=2, a=1 gives a strictly negative scalar in (1), since m-l-1>=(m-1)/2. At a=p, zero would force m-2=2*l, impossible for odd m. At a=p-1, zero forces (m-2)*(p-2)=2*p*l, impossible mod p since p|m. Thus 2<=a<=p-2. Complementation sends l to m-l-1 and a to p-a, preserves the centered target (sum of G is zero), and exchanges residues 0 and D-1. We may choose l divisible by D, without requiring the chosen size to be reduced; l and m-l-1 stay positive.

Put u=k+1=p*l+a. Clearing denominators of (1) with n=p*m gives the compact factorization

    (n*a-p*u)*(p-1)*(n-2*u)=(n-2)*(n-p)*a*(p-a).             (6)

Since D|n,u and gcd(D,(n-2)(n-p))=1, this gives D^2*product_(q|D)q^v_q(p-1) | a(p-a). The oriented l=0 mod D has a=0 mod D and hence p-a coprime to D; the divisor therefore divides a.

More precisely (1) expands to

    a(a-1)(m-1)(m-2)
       =(p-1)*l*[p(m-2*l)+2*a*(m-2)].                       (7)

For any q|D, a=0 mod q, m=0 mod q, l=0 mod q, and the factors a-1,m-1,m-2 are q-units. Thus v_q(a)=v_q(p-1)+v_q(l)+v_q(bracket)>v_q(bracket). The second term 2*a*(m-2) in the bracket has valuation v_q(a), strictly greater than the bracket, so v_q(bracket)=v_q(m-2*l). This establishes the exact valuation claimed. All quantities are nonzero where valuation is taken (m is odd). Also reducing (7) mod p gives l=(a-1)/2 mod p. These conditions restrict the same remaining scalar, now with arbitrary D.

## 6. Reproduction and scope

[Exact Python diagnostic](../sims/centered_composite102.py) uses only integer cyclotomic remainders (SymPy for Phi_D), signed binomial identities, and literal subset DP. PASS: 477,460 primitive interval checks for every odd D<=151, every unit multiplier and every s; 70,296 direct scalar convolution checks; 39 centered profiles in eight literal groups, including D=9,15,21,25,27 and rank two. It checks the signed pure/mixed difference (5), the pure-p scalar, and exact Fourier sufficiency. No finite range is a premise of the theorem.

[Lean](../sims/CenteredComposite102.lean), Lean 4.36.0-rc2: eight declarations PASS, standard axioms only, no sorry or native_decide. They check (6), the square factor, raw triangle and scalar endpoint coefficients, complement digits, and the finite-interval doubling contradiction. Cyclotomic character theory, Okada's standard independence result, Fourier inversion and the valuation proof remain analytic.

The novelty asserted here is the extension of the *centered singleton reduction* to arbitrary odd cyclic direction order, not cotangent independence itself. The unresolved cases are noncentered composite directions and the scalar equation in the unrestricted narrow centered family; neither independent review nor external novelty clearance is claimed.
