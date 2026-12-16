# General prime-layer resonance, prime-power digit lift, and sparse foreign fibers

A70, 2026-12-10, #4276. Author-level analytic companion, not a counted original solution. Uses the earlier exact Fourier moment and prime triangle rigidity. Six supporting arithmetic declarations kernel-checked.

## 1. Uniform prime-layer classification

Let G be odd mixed-prime order n with least prime >=5, holes ±a, target x and reduced 2<=k<=(n-3)/2. Shift to holes 0,b=2a and target t=x+ka. For any prime p|n put m=n/p, l=floor(k/p), r=k mod p. Suppose m>=300, 5p<=m, l>=14. If singleton incidences are constant, then one of the following must hold:

* rank(G/pG)=1, b not in pG, k=-1 mod p, x in pG;
* b,x in pG and the scalar equation
  (m-2)[a0(a0-1)/(2l)+(p-a0)(p-a0-1)/(2(m-1-l))]=p(p-1),
  where a0=r+1, 1<=r<=p-2.

In the scalar case set u=k+1. Necessarily n divides 2[a0^2-p a0+(p-1)u^2]. In particular **no foreign prime power D>p can divide both n and u**.

Proof. Use the signed Fourier moment of [the order-three review](mixed-three-review-agent70.md), with comparator magnitude <=2K and higher-order error J. Set B=binom(m-3,l-1), U=binom(floor(m/5),floor(l/5)). For an order-p test eta, beta=eta(b), tau=eta(t).

If beta=tau=1, the leading order-p coefficient divided by B is the scalar expression on the left minus p(p-1), by the squared alternating p-term polynomial (see [the scalar exclusion](prime-scalar-exclusion-agent70.md)). If nonzero its magnitude is >1/m^2, since its denominator divides l(m-1-l). At r=0 it is strictly negative, by l<=(m-1)/2. At r=p-1, zero would force (m-2)/(2l)=1, impossible for odd m.

If beta=1,tau!=1, each 1<=i<p contributes a distinct nonzero exponent of tau, and the zero-exponent coefficient is zero. For r<=p-2 the term i=r+1 has magnitude pB. For r=p-1 the two adjacent coefficients i=1,2 differ by A+B where A=binom(m-3,l), hence at least one has magnitude >=B/2. Parseval on the p roots implies a conjugate has magnitude >=B/(2 sqrt(p-1))>B/m^2.

If beta!=1, write tau=beta^T. The leading vector is A'P-B'W, A'=binom(m-2,l), B'=binom(m-2,l-1), with the prime triangles in the scalar exclusion section 1. By that elementary triangle lemma (p>=7), or the order-five geometry (p=5), the vector is constant iff r=p-1 and T=(p-1)/2. Otherwise an unequal pair differs by at least B'/l (since A'/B'=(m-1-l)/l), and Parseval gives some conjugate of magnitude >=B'/(l sqrt(p-1))>B/m^2.

For all higher Q>=5p, and for maximal exponent E>=5p, the general coefficient bound is <=(D+1)U at coefficient index D, as in the preceding scalar proof. Thus J+2K<n^2 U. Vandermonde gives
 B/U>=binom(R,T0), R=m-3-floor(m/5), T0=l-1-floor(l/5).
Both complementary indices >=10 and R-9>=m/2. Therefore
 B/U >= (m/2)^10/10! > m^6/25 >= m^2 n^2,
using m>=300 and 5p<=m. Every nonzero leading signal contradicts uniformity.

If b lies in pG, all tests force tau=1 and the scalar equation. Otherwise a test nonzero on b forces r=p-1; no nonzero test can annihilate b, since its leading coefficient would not vanish. Hence rank one, and the centered phase implies x in pG. This proves the alternatives.

For the scalar case, multiply denominators as in the scalar exclusion, writing u=k+1,a0=u mod p in 1..p-1, b0=p-a0. The polynomial identity there is F=nL+2p[a0^2-pa0+(p-1)u^2]=0, with
 L=(a0^2-a0)n+2a0(u-a0)+p[-a0^2+a0p-2a0u+2a0-pu+u].
Since p|L, the claimed n-divisibility follows. If D is a foreign odd prime power dividing n,u, then D|a0(a0-p). The two factors are relatively prime at the prime of D (it differs from p). Thus D divides one factor, impossible if D>p.

## 2. Arbitrary-prime digit lifting

Suppose G=C_P x H with P=p^A, p>=5, H nontrivial coprime to p, and b primitive on C_P. Normalize b_P=1. Let q=p^j,j>=2,q|P, h=q/p, F=P/q, m=n/q, s=floor(k/q). Assume u=k+1 divisible by h and x in hG. If either
 (i) m>=64, s>=8, p^2<=m, or
 (ii) m>=128 p^2, s>=2,
then constant incidences force q|u and x in qG.

This extends the half-fiber method of [the fifth digit lift](five-digit-lift-agent70.md) to every prime, with explicit uniform thresholds. Put k=(ps+c)h-1, 1<=c<=p, t_P=((2ell+1+2pz)h-1)/2, 0<=ell<p,0<=z<F. Take eta of order q trivial on H. Supporting characters have Q=q f d, f|F,d|exp H, forced i=f d v,1<=v<q,p not dividing v. The exact coefficient formula in section 1 of the fifth digit proof holds unchanged with 5 replaced by p: at E0 modulo q the progression j' in [0,(k-i) mod Q] satisfies j'=t_P-iE0 mod fq, with weight f R_d(j'b_H-t_H), where
 R_d(w)=sum_(D|d) mu(d/D)|H[D]| 1_(w in D H).
The signed binomial factor is (-1)^L binom(m/(fd)-2,L), L=floor((k-i)/Q), with quotient-1 convention. This follows by the same root summation and deleted-factor cancellation, neither depending on p=5.

The order-q coefficient is, up to (-1)^s, A0 P_r(E0)-B0 W_r(E0), A0=binom(m-2,s), B0=binom(m-2,s-1), r=k mod q. On exponents E0,E0-1 both units, P_r+W_r is constant by the three-residue-sum identity. For c<p take E_C=(C h+1)/2, C=1,3,...,2p-1. These form one interior half-fiber; their coefficients must all agree by Phi_q. The leading triangular count satisfies
 i+2j'=d' h-1, 1<=d'<=2c-1,
 1<=i<=L_d h-1, i=d'-1 mod2, p not dividing i,
 d'+C i=2ell+1 mod p,
 where L_d=min(d',2c-d'). The count before the last congruence is (p-1)L_d h/(2p): subtract multiples of p from the parity-matched interval, noting L_d,d' have the same parity. For each such i with d'=2ell+1 mod p, C=p is the sole admissible C; otherwise exactly one C!=p is admissible. Hence
 (p-1)P_r(E_p)-sum_(C!=p)P_r(E_C)
 = ((p-1)h/(2p)) (p sum_(d'=2ell+1 mod p)L_d-c^2).
The last factor is nonzero, since sum L_d=c^2 and 1<=c<p. Thus some pair difference from E_p is >=h/(2p)=q/(2p^2) in magnitude. The leading contrast is >=q(A0+B0)/(2p^2).

For c=p and ell!=(p-1)/2, r=q-1, W=0, compare E0=0,h. Among unit i the residue i mod p occurs h times, so P_r(0)-P_r(h)=h[(p-1)/2-ell]. The leading contrast is >=q A0/p. Uniformity here requires C(0)-C(h)=c0. Average the maximal-order moment over primitive P characters and order-e characters of H, e=exp H. The average gamma(b)=0 (j>=2), and the normalized cyclic Ramanujan weights are 1, -1/(p-1), 0 on multiples of P, other multiples of P/p, and elsewhere. Their absolute mass over an interval of length <=Pe is at most 2e. The endpoint comparator bound Kc therefore satisfies
 Kc/q <= 2e min((p-1)F phi(e)/p,s+1) binom(m/(Fe)-2,floor(s/(Fe))).
For the higher coefficient difference Jc, the two progressions have length difference <=1, and for each D|d their intersections with a congruence modulo a divisor of D differ by <=1, since gcd(fq,D)=1. Thus their Ramanujan sum difference is <=sum_(D|d)|mu(d/D)||H[D]|, and also <=2d A(d), with A(d) the number of exact-order-d characters. In particular with U=binom(floor(m/5),floor(s/5)), every higher binomial factor <=U (fd>=5), and
 Jc/q <= 2m^2 U, Jc/q < 2(s+1)m U,
 Kc/q <= 2m^2 U, Kc/q <=2(s+1)m U.
For Jc use at most min((p-1)q/p,k/(fd)) relevant v, sum f<=pF/(p-1), number of f<=F, sum A(d)=|H|, d<=|H|. For Kc use e<=|H|.

Both interior and outer contradictions therefore follow if A0/U>4p^2 m^2 or A0/U>4p^2(s+1)m. With R=m-2-floor(m/5), T=s-floor(s/5), Vandermonde gives A0/U>=binom(R,T). For m>=64,s>=8, the complementary indices >=6, R-5>=m/2, and
 binom(R,T)>=(m/2)^6/720>4m^3>=4p^2m^2
 if p^2<=m. For m>=128p^2,2<=s<=7, the indices >=2, R-1>=3m/4, and binom(R,T)>=9m^2/32>32p^2m. This proves the stated thresholds and next-digit alignment.

## 3. Balanced high-density corollary

Assume every primary *order* P_p=|G_p| satisfies P_p^3<=n, n>=5200, and k>=14 max P_p. If b has nonzero image in G/p_max G at the largest prime p_max|n, singleton incidences cannot be constant.

Indeed at every prime m=n/p>=300, m>=5p, floor(k/p)>=14. Section 1 forces rank one and first alignment at p_max. For each successive q=p_max^j<=P_pmax, m=n/q>=300, p_max^2<=m and floor(k/q)>=14. Section 2 yields full P_pmax|u. At every other prime the scalar case is impossible by section 1, since P_pmax>p divides n,u. Hence all primary factors have rank one, primitive direction and first alignment. Iterating section 2 for them gives n|u, contrary to reduced k. This theorem uses no unproved assertion about the small-quotient boundary or scalar cancellation at the largest prime with nonprimitive direction.

## 4. Raw sparse foreign fiber obstruction

Let G=A x H with nontrivial p-primary A, p>k>=3, and ord(b_H)>k. No uniformity is possible. For nontrivial alpha on A and arbitrary beta on H, every supporting character has order >k; i=1,...,k are units on A. Consequently the signed moment is just
 sum_(i=1..k,j'=0..k-i) alpha(i^-1(t_A-j'b_A))
   sum_(chi_H^i=beta^-1) chi_H(j'b_H-t_H).
Fourier inversion over beta, with factor beta(w)^-1, changes the inner sum to the indicator i w+j'b_H=t_H. Under uniformity the same inversion of c0+c1 alpha(b_A)beta(b_H) vanishes for w outside {0,b_H}. Thus for any such w the function of v in A counting pairs (i,j') with i v+j'b_A=t_A, i w+j'b_H=t_H has zero nontrivial Fourier coefficients. It is constant. For each i there is at most one j' since ord(b_H)>k, and exactly one v for each solution. Total count <=k<|A|; a constant integer function must be zero. But i=1,j'=0,1,2 give three distinct w=t_H-j'b_H, at least one outside the two holes. Contradiction.

In particular return to the rank-one primitive fifth-primary resonance with P=5^A>=625 and q=5^j<=P, j>=2, h=q/5, k<q, k+1=c h (1<=c<=5), x in hG. For any foreign prime p>k the raw lemma applies with H containing the cyclic 5-primary direction of order P>k. For p<=k/14 we have n/p>=P>=300, n/p>=5p, floor(k/p)>=14. Section 1 forces the scalar alternative, since p>=7 and p cannot divide c h. But h>p (k+1<=5h), and the foreign prime power h divides n,u, contradicting the scalar congruence. Therefore every foreign prime necessarily lies in the interval k/14 < p <= k. This is a new bounded-ratio necessary condition, not a resolution of the entire quotient-zero branch.

## 5. Verification and limits

PrimeDigit70.lean kernel-checks six supporting residue, threshold and interval statements (standard axioms only, no sorry or native_decide). The binomial identities, group Fourier reduction and digit-count proof above are analytic, not end-to-end formalized. This is a general-prime extension, not an external priority or independent review claim. The balanced theorem does not apply when the largest primary direction is nonprimitive, when primary orders are unbalanced, or when k is below the stated density. The quotient-zero fifth-primary interval and fully aligned primitive cases remain distinct open branches.
