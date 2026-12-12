# Exact target collapse for split cyclic deletions with arbitrary inactive order

Agent 30, 2026-12-12, Issue #4276. Author-level theorem; independent review and external novelty assessment pending. This is a companion result, not a new original-problem count.

## Theorem

Let G=C_D × C_E, where D,E≥3 are odd and coprime. Delete 0 and b=(1,0). For 2≤k≤DE−4, fix the sum t=(c,z). Suppose that the number of k-subsets of G\{0,b} of sum t containing y is constant over allowed y (no positivity assumption). If D divides k+1, then z=0.

In particular, when c=−1/2 in C_D, [the previous centered mixed-cyclic exclusion](centered-mixed-cyclic-agent30.md) (exact blob 8b85a5870bedbe860c9f624de34a364ca538c049) now rules out every inactive target z. This extends the [single-inactive-primary collapse](odd-cyclic-alignment-agent30.md) to arbitrary mixed inactive prime supports, including arbitrarily many repeated prime powers, and does not assume any mass/dominance condition on D or E. Noncentered active targets with z=0 are not addressed.

## 1. Exact pure inactive moment vanishing

Put n=DE and u=k+1. Complementing the selected subset replaces k by n−2−k and t by −b−t (the sum of the allowed ground set is −b); it preserves constant incidences, D|u and the nonvanishing of z. Assume henceforth 2≤k≤(n−3)/2.

Let χ range over the complex characters of G, with order Q. All orders are odd. The full product is (1+X^Q)^(n/Q). Extend the forced-point incidence formula formally to the two holes by using
    (1/n) [X^(k−1)] Σχ χ(y−t)(1+X^Q)^(n/Q) /
                  ((1+X)(1+χ(b)X)(1+χ(y)X)).
For allowed y it is exactly the required incidence. For a character η, its signed Fourier moment, with the normalization that removes 1/n, is
    S(η) = Σχ Σ(h≥0) (−1)^h binom(n/Q,h)
            Σ(1≤i≤k−hQ, χ^i=η) Σ(0≤j≤k−hQ−i) χ(jb−t).
Indeed i is one plus the exponent from the third denominator, and the total sign of the three denominator terms is (−1)^(k−1−hQ); multiplying by (−1)^(k−1) gives (−1)^h. Taking the Fourier transform with η inverse gives the indicated condition. Constant incidence off the two holes implies
    S(η)=c0+c1 η(b)^(-1)                         (η nontrivial),
where c0,c1 are real, the signed differences from the constant incidence at the holes.

Fix a primitive active character α and write ζ=α(b). Consider η=(α,γ) as γ ranges over the inactive dual. For χ=(ξ,β) supporting η, i is coprime to D, ξ=α^(i^(-1) mod D), ξ primitive, Q=D ord(β). Write ρ=ξ(b). The geometric row has length u−hQ−i≡−i mod D, so equals
    (1−ζ^(-1)) K_c(ρ) β(−z),  K_c(ρ)=ρ^(−c)/(1−ρ).
Summing over γ removes the β^i constraint. For fixed ord(β)=d and h, the unit i occur in complete D-blocks since k−hQ≡−1 mod D. The sum of K_c over the primitive roots is real by conjugate pairing, as is Σ(ord β=d) β(−z). Thus the average of S(α,γ)/(1−ζ^(-1)) is real. But this quotient equals
    (c0+c1 ζ^(-1))/(1−ζ^(-1)).
Its imaginary part is nonzero unless c0+c1=0, since ζ is nonreal (D odd ≥3). Consequently all nontrivial pure inactive moments S(1,γ) vanish.

Furthermore, in any such moment, a contributing χ with nontrivial active part ξ has ord(ξ)|i,Q,u. Its geometric row vanishes individually, since the nontrivial root ρ=ξ(b) has order ord(ξ) and the row length is divisible by that order. Pure inactive χ have row length k−hQ−i+1 and phase χ(−t).

## 2. Simultaneous cyclotomic projection

Assume z≠0. Decompose E=E1 F with E1 the product of the full primary factors on which z is nonzero, and F the product of the other primary factors (possibly 1). In CRT coordinates write z=(z1,0). For each p^A||E1 let j_p=v_p(z1)+1≤A, and put
    q=∏p^j_p, R=rad(q), L=q/R.
Here R is odd squarefree ≥3 and rad(q)=rad(E1). Choose η1 of order q in the dual of C_E1. Sum the vanishing pure inactive moments S(1,η1,γ) over all γ in the dual of C_F. This removes the constraint β0^i=γ on the C_F component of a contributing character. For β0 of order d|F, its phase on the target is 1, giving multiplicity φ(d).

A supporting β1 on C_E1 must have order qf, f|E1/q. Its i satisfy gcd(i,qf)=f, so i=fv with gcd(v,q)=1. Write η1 using a unit exponent a0 modulo q. The roots β1 have exponents b0≡a0 v^(-1) mod q, with exactly f lifts modulo qf, all units because rad(qf)=rad(q). Their phases on −z1 sum to zero unless f|z1; in that case the sum equals
    f ζ_q^(−a0 v^(-1) z1/f).
This follows directly by summing the geometric series over lifts b0+q t, 0≤t<f.

All remaining moments thus lie in Q(ζ_q). Since Φ_q(X)=Φ_R(X^L), the field has the direct-sum decomposition
    Q(ζ_q)= ⊕(0≤h<L) ζ_q^h Q(ζ_R)
where ζ_R=ζ_q^L: the degree ratio is L. Project onto the h=0 summand. For f>1 dividing z1, at a prime p|f the exponent valuation j_p−1−v_p(f) is strictly less than j_p−1, hence the exponent is not divisible by L. These terms are killed. The terms f=1 survive. Their phase ω^(i^(-1) mod R), where ω=η1(−z1) is primitive of order R.

For squarefree R the primitive powers of a primitive R-th root are linearly independent over Q. For prime p, the p−1 nontrivial p-th roots are independent by Φ_p; for squarefree R the products of these bases form a basis, since the fields of the distinct prime conductors generate Q(ζ_R) with degree the product of their degrees. CRT identifies the products with the primitive powers, in a permuted order. It follows that for each unit r modulo R, represented by 1≤r<R, the following integer is zero:
    Σ(d|F) φ(d) Σ(0≤h≤k/(qd)) (−1)^h binom(M/d,h)
           Σ(1≤i≤k−hqd, i≡r mod R) (k−hqd−i+1) = 0,       (1)
where M=n/q=mF, m=D(E1/q) is odd ≥3. The projection removed all higher-order cohorts on the nonzero-target factors, without approximating their size.

## 3. Reduction to three subset counts

Write u=R ell+a with 1≤a≤R, ell=floor(k/R); put s=floor(k/q), J=ell−Ls, so 0≤J<L and 0≤s≤(M−1)/2. For each d,h in (1), T=ell−hLd≥0. Sum the arithmetic progression i=r+Rj. Its contribution is exactly
    R binom(T+1,2)+(a−r)T+(a−r)_+.
Let V0,V1,V2 denote the sums of 1,T,binom(T+1,2) with weights φ(d)(−1)^h binom(M/d,h) over the d,h in (1). Thus
    R V2+(a−r)V1+(a−r)_+ V0=0                        (2)
for every unit r.

Define B_j(v) to be the literal number of zero-sum v-element subsets of the labeled multiset containing m copies of each residue of C_F, after removing j labeled copies of zero. Negative v gives zero. Character orthogonality gives
    F B_j(v)=Σ(d|F) φ(d) [X^v](1+X^d)^(M/d)/(1+X)^j.
Set B=B_1(s), X0=B_2(s−1), Y=B_2(s), C=B_3(s−1). Then
    V0=F(−1)^s B,
    V1=F(−1)^s(JB−LX0),
    V2=F(−1)^s(−L²C−L(2J+1−L)X0/2+J(J+1)B/2).
To verify these identities, set t0=s−hd; since d is odd the signed binomial prefix against 1,t0,binom(t0+1,2) equals respectively F(−1)^s B_1(s), F(−1)^(s−1) B_2(s−1), F(−1)^(s−1) B_3(s−1), by the coefficients of (1+X)^(-j). Expand T=Lt0+J and
    2 binom(T+1,2)=L²t0(t0+1)+L(2J+1−L)t0+J(J+1).

There are at least two zero copies in B_1, and all nonzero residues can be paired with their opposites. Selecting opposite pairs and, for odd cardinality, a zero proves B>0 in our range. Also B=X0+Y by distinguishing one zero copy. When s≥1, the same pairing with at least one zero copy proves X0,Y>0, because both requested cardinalities are within the reduced half.

In (2), V0≠0. If 1<a<R−1, the units 1,2 lie on the left affine branch, so their two zeros make that branch identically zero; the unit R−1 lies strictly on the right and its value is (r−a)V0≠0. Thus a∈{1,R−1,R} (the interior case is empty for R=3). If a=1, use units 1,2 to obtain V1=V2=0. If a≥R−1, units 1,2 on the left branch give V1+V0=V2=0. In the first case let J'=J, in the second J'=J+1. The identities imply
    J'B=L X0,
    2 L² C=J'(L−J') B.
Eliminating J' and using B=X0+Y yields
    2 B C=X0 Y.                                      (3)
If s=0 then X0=0, so J'=0 forces a=1,J=0 and k=0, a contradiction. Hence s≥1, X0,Y>0.

## 4. A pairing monotonicity lemma for m≥5

For odd m≥5, B_3(v) is nondecreasing for 0≤v≤(M−3)/2.

Proof: fix a pairing of all labeled nonzero elements with their opposites, leaving m−3≥2 zero elements. Partition all subsets by the pairs from which exactly one member was chosen and the orientations of those singleton choices. If their sum is nonzero, the pattern contributes nothing to the zero-sum count. Otherwise its generating polynomial is
    X^t (1+X²)^(P−t) (1+X)^(m−3),
where P=(M−m)/2 is the number of pairs and t the number of fixed singleton choices. Every such polynomial is symmetric and unimodal with common center (M−3)/2. Indeed the even coefficients of (1+X²)^a(1+X)^2 are binom(a,j)+binom(a,j−1) and the odd coefficients are 2 binom(a,j); the two consecutive inequalities up to the middle follow from binomial monotonicity up to its center. Further multiplication by 1+X preserves symmetry and unimodality by the coefficient-difference identity. Shifting by X^t does not change the stated center, including exterior zero coefficients. Summing the patterns proves the lemma.

Since s−1≤(M−3)/2, this gives C≥B_3(s−2). The deletion recurrence yields X0=C+B_3(s−2)≤2C. Consequently 2BC≥B X0>X0Y, contradicting (3).

## 5. The exceptional multiplicity m=3

This forces D=3 and E1=q, hence gcd(F,3)=1. If F=1 then s≤1 and B_3(s−1)=1 for s=1, so X0≤2C. Otherwise F≥5 is odd and all nontrivial character orders d|F are ≥5.

We show B_3(v) is nondecreasing from v=1 through (M−3)/2 (M=3F), except that the comparison with v=0 is reversed at v=1. In fact B_3(0)=1 and B_3(1)=0. Put N=M−3. For 2≤r≤N/2, by the character formula,
    F(B_3(r)−B_3(r−1)) = Δ0+Σ(d|F,d>1) φ(d) Δd,
    Δ0=binom(N,r)−binom(N,r−1),
    Δd=Σ(0≤h≤r/d) (−1)^(r−dh) binom(M/d,h)(r−dh+1)^2.
The last identity uses (1−X)/(1+X)^3. For r=2,4, all nontrivial terms are positive because h=0. For r=3 they total −16(F−1), whereas Δ0/(F−1)=(3F−4)(3F−8)/2>16 for F≥5.

For F≥13, M≥39. For 5≤r≤9, h≤1, and the absolute nontrivial contribution is bounded by
    (F−1)[(r+1)^2+(M/5)(r−4)^2] ≤ (8/3)M².
But Δ0≥(1/2)binom(N,5)≥M^5/7680, using N−4=M−7≥M/2 and r≤9≤N/2. Since 39³>20480, the main term dominates.

For r≥10, put t=floor(r/5), N0=floor(M/5), H=N−N0. Since t≤N0/2, all binom(M/d,h)≤binom(N0,t), and the error is at most
    (F−1)(r+1)^2(t+1) binom(N0,t).
Moreover Δ0≥binom(N,r)/(N/2+1). The ratio required for dominance is strictly less than M^5/192: use N/2+1<M/2, F−1<M/3, r+1<M/2, t+1≤M/8 (M≥39). By Vandermonde,
    binom(N,r)/binom(N0,t) ≥ binom(H,r−t) ≥ binom(H,8)
      ≥ (M/2)^8/8! = M^8/10321920 > M^5/192.
Here r−t≥8, H−r+t≥N/2−N0≥8, H−7≥M/2, and 39³>53760. This proves strict positivity for the entire tail.

The remaining F=5,7,11 are prime. Their B_3 counts from 0 to (3F−3)/2, from the character formula with orders 1,F, are respectively
    1,0,18,36,111,144,200
    1,0,27,108,450,1206,2676,4518,6282,6914
    1,0,45,360,2505,12936,54005,185040,532125,1300600,2731425,4966050,7863095,10887180,13220325,14101510.
The included Lean certificate checks their monotonicity for each comparison r≥2 by exact evaluation.

Thus for s≥1 other than s=2 we again have C≥B_3(s−2) and the same strict inequality contradicts (3). For s=2, C=0 but X0,Y>0, also a contradiction. This completes the theorem.

## 6. Reproduction and limits

[Python exact replay](../sims/target_collapse30.py) checks 3639 literal/character counts, 71595 aggregate profiles, 28740 raw progression rows and 51364 exact root cohorts. [Lean scalar certificate](../sims/TargetCollapse30.lean) checks nine declarations: the quadratic progression identity, both stationary alternatives, cancellation of the stationary equation, strict inequality under X0≤2C, integer tail margins and the three finite multiplicity-three monotonicity cases. Lean 4.36.0-rc2, no sorry or native_decide; five declarations use standard Lean axioms only, four are axiom-free. The character-field and analytic monotonicity arguments above remain ordinary mathematics, not fully formalized.

The theorem is independent of the earlier centered exclusion; the combined all-target exclusion for centered active c uses that previous theorem. No novelty or second independent review is asserted. The remaining split-cyclic lane is z=0 with noncentered active c and/or lack of D|k+1; general non-split directions remain separate.
