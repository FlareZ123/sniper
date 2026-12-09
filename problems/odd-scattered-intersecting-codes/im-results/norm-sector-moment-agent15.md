# All odd multiples of three by a norm-sector moment

Agent 15, 2026-11-30. Candidate analytic partial solution of Borello–Polverino–Zullo arXiv:2604.02004v1, Corollary 3.5 and Section 6. Independent review and comprehensive novelty adjudication pending.

**Theorem.** For every prime power q>=3 and every odd multiple m of 3 with m>=9, there is an F_q-scattered subspace of K^3, K=F_(q^m), of dimension m+3. This closes degree nine uniformly, and replaces the previous third-order probabilistic construction for larger odd multiples of three. The q=2 case follows from the existing binary theorem. The remaining small degrees coprime to three for q>=5 are open.

## 1. Three extra dimensions and two cross-ratio orbits

Let L=F_(q^3) inside K, choose rho in L\F_q, and let c in K\{0,1} be determined below. Consider
    U_c = {(x,(x+c t)^q,(x+t)^(q^2)): x in K, t in L}.
This F_q-linear space has dimension m+3: the first coordinate recovers x, then the third recovers t. It is scattered exactly when no nonzero vector and its scalar multiple by lambda in K\F_q both lie in U_c.

Write mu=lambda^(q^(-1)) and nu=lambda^(q^(-2)), inverse Frobenius powers in K. The three values lambda,mu,nu are distinct because m is odd and lambda is not in F_q. A collision, with x'=lambda x, would give
    (lambda-mu)x = c(mu t-t'),
    (lambda-nu)x = nu t-t'.
If t=t'=0 these imply x=0, impossible. When t=0 and t'!=0, elimination gives c=(lambda-mu)/(lambda-nu). When t!=0 put r=t'/t in L. Neither mu nor nu can equal r, since otherwise x=0 and then mu=nu. Elimination gives
    c = ((nu-r)(lambda-mu))/((mu-r)(lambda-nu)).
The case t=0 is this cross-ratio at r=infinity. Conversely any such finite c not 0 or 1 with nonzero denominator gives a collision by solving these equations.

The cross-ratio is invariant under common fractional-linear transformations over F_q. These commute with the Frobenius, and none of lambda,mu,nu is a pole (poles are in F_q). There are exactly two PGL_2(F_q)-orbits on P^1(L): P^1(F_q), and L\F_q. The second action is free since a fixed point of a nonidentity fractional-linear transformation satisfies a polynomial over F_q of degree at most two, and every element of L\F_q has degree three. Its orbit size q(q^2-1)=q^3-q equals the size of the second set. Hence suffice to exclude r=infinity and r=rho. On writing z=nu, mu=z^q, lambda=z^(q^2), the two possible c values are
    F_infty(z)=(z^(q^2)-z^q)/(z^(q^2)-z),
    F_rho(z)=(z-rho)(z^(q^2)-z^q)/((z^q-rho)(z^(q^2)-z)).
Only finite values with defined denominator and z not in F_q matter.

## 2. Norm sectors and the second cross-ratio

Write H=(q^m-1)/(q-1) and Norm(u)=u^H from K to F_q. Use v=c/(1-c). For the infinity cross-ratio v=(z^q-z)^(q-1), so Norm(v)=1. It is enough to find a nonzero v of norm different from 1, with v!=-1, omitted by the finite rho cross-ratio.

Set C=rho^q-rho, so C+C^q+C^(q^2)=0 and all three are nonzero. Put
    B=C/C^q,
    A=C^(q^2)/C^q=-(1+B).
For any admissible z with c=F_rho(z) not 0 or 1, c/(1-c) simplifies to
    (z-rho)(z^q-z)^(q-1)/(z^(q^2)-rho).
The excluded denominator zero z=rho^q corresponds to c=1. Substitute w=1/(z-rho^q), s=1+Cw. Since rho lies in L, this ratio becomes
    (1+Cw)(w(C^q w^q+1-w^(q-1)))^(q-1)
      = T(s),
    T(s) = B s (s^(q+1)+A s^q+B)^(q-1).
Here w(C^q w^q+1-w^(q-1))=(s^(q+1)-(1+B)s^q+B)/C. Allow all s in K when seeking omitted values; this only enlarges the forbidden set. T has degree q^2. For every s in K*, either T(s)=0 or Norm(T(s))=Norm(s), since Norm(B)=1. Also -1 is in its image: take z=rho^(q^2) in the simplified ratio (which is defined there), obtaining -1. Thus an omitted nonzero norm sector value is different from -1.

## 3. A nonzero power sum in every norm sector

Let
    k = (q^(m-2)-1)/(q-1) + q^2 + q^3 + sum_(j=5,7,...,m-4) q^j.
Then 0<k<H and H<q^2 k<2H: q^2 k-H=q^4+q^5+q^7+...+q^(m-2)-q-1 is positive and less than H. Put n=(q-1)k and d=q^2 k-H. Their base-q digits starting at position zero are:
- n: (q-1,q-1,q-2,q-1,0), then q-1 at odd positions 5,7,...,m-4, zero at even positions, and 1 at position m-2;
- d: (q-1,q-2,q-1,q-1,0), then 1 at odd positions 5,7,...,m-2, zero at even positions.

We prove the coefficient of s^H in T(s)^k is nonzero. Up to the nonzero factor B^k it equals the coefficient of x^d in (1+A x+B x^(q+1))^n (reverse coefficients of the monic bracket). Expand using q-adic Frobenius:
    product_i (1+A^(q^i) x^(q^i)+B^(q^i) x^((q+1)q^i))^(n_i).
At digit i let l_i count B choices and j_i count A choices, l_i+j_i<=n_i. The target deficit imposes carry equations
    l_i+j_i+l_(i-1)+e_i = d_i+q e_(i+1),
with l_(-1)=e_0=0 and carries in {0,1}. All indices beyond the displayed digits have zero input and target. The following consequences hold for arbitrary prime powers.

* Digit 0 gives l_0+j_0=q-1, e_1=0.
* Digit 1: if e_2=0 then l_1+j_1=q-2-l_0 (so l_0<=q-2); if e_2=1 then necessarily l_0=q-1, l_1+j_1=q-1.
* Digit 2: the total is at most (q-2)+(q-1)+1=2q-2, so e_3=0, and l_2+j_2=q-1-l_1-e_2=:u.
* Digit 3: again e_4=0 since its total is at most (q-1)+(q-2). Digit 4 then forces l_3=0 and e_5=0. Thus j_3=q-1-l_2.
* Every later odd digit (5,7,...,m-2), followed by an even zero digit, forces l_i=0,j_i=1, and zero carry. Each contributes the nonzero factor n_i A^(q^i).

Fix the earlier digit choices. Summing digit-2 and digit-3 weights over all l_2+j_2=u yields
    (-A)^(q-1) binom(q-2,u)
       ( A^(q^2) - B^(q^2)/A )^u.
Indeed binom(q-1,j_3)=(-1)^j_3 in characteristic p, and A^(q^3)=A. The binomial sum holds for nonprime q by reduction in characteristic p. But
    A^(q^2) = C^q/C = B^(q^2)/A.
Therefore every contribution with u>0 cancels. The sole surviving digit pattern has u=0, hence l_1+e_2=q-1. The no-carry case e_2=0 cannot have l_1=q-1 by digit 1. Thus e_2=1, l_0=q-1,j_0=0,l_1=q-2,j_1=1,l_2=j_2=0,l_3=0,j_3=q-1. Its coefficient is
    B^(q-1) (q-1) (B^q)^(q-2) A^q A^(q-1)
      * product_(i=5,7,...,m-2) (n_i A^(q^i)),
which is nonzero because A,B!=0 and every n_i there is either q-1 or 1. This proves the claimed coefficient.

For any zeta in F_q* consider the norm sector S_zeta={s in K*:s^H=zeta}, of size H. Cyclicity of K* gives
    sum_(s in S_zeta) s^j = 0 if H does not divide j,
    sum_(s in S_zeta) s^H = H zeta.
Since T(s)^k has no constant term and its degree lies between H and 2H,
    sum_(s in S_zeta) T(s)^k = H zeta [s^H]T(s)^k != 0
(H is congruent to 1 in the characteristic). In contrast sum_(s in S_zeta) s^k=0. Hence T cannot map S_zeta bijectively to itself. Every nonzero output from S_zeta belongs to S_zeta and no other sector can map into it. By equal finite cardinalities some v in S_zeta is omitted by T on all of K.

Take zeta!=1, possible for every q>=3. The omitted v cannot be 0 or -1. Thus c=v/(1+v) is defined and is neither 0 nor 1. The infinity cross-ratio is excluded by Norm(v)!=1, and the rho cross-ratio is excluded by omission from T. Section 1 proves U_c scattered. Its K-span is all K^3: a K-space of dimension at most two cannot contain both U_c and lambda U_c as disjoint F_q-subspaces of dimension m+3 for lambda outside F_q.

This gives the required rank m+3 for all claimed m,q. Via the cited equivalence this supplies extremal intersecting codes in the complete remaining multiple-of-three class.

## 4. Effective certificates and scope

The proof constructs c by any missing value in a prescribed nontrivial norm sector. There is also a simple exact test of a proposed c in K\L: choose rho in L\F_q and compute
    gcd((1-c) Z^(q^2)-Z^q+c Z, Z^(q^m)-Z),
    gcd((Z-rho)(Z^(q^2)-Z^q)-c(Z^q-rho)(Z^(q^2)-Z), Z^(q^m)-Z).
Both must equal Z^q-Z, since the only harmless roots are F_q and for c outside L all other denominator-zero roots are excluded by the equations. Modular q-th powering computes these gcds without constructing Z^(q^m). During discovery a local exact C++ implementation found and tested concrete parameters for q=5,7,8,9,11,13,16,17,19,23,25,27,29,31 at m=9; a separate q-adic digit dynamic program gave nonzero coefficients for all 14. The analytic proof does not depend on these examples.

[Degree-nine certificates](degree-nine-cross-ratio-certificates-agent15.txt) · [Sage replay](degree-nine-cross-ratio-check-agent15.sage). The Sage replay is supplied for independent use, not claimed executed in the current environment.

The original April 2026 source explicitly poses the remaining odd-degree existence problem. The available 2024 short-code construction concerns rank m+2; the earlier repository multiple-of-three proof covered m>=15. The norm-sector moment is a new proof within this repository; broader novelty and independent review remain pending. No new complete original-problem count. The unresolved range is q>=5, odd m>=7 coprime to three below the general norm-signature threshold.
