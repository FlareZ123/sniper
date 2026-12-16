# Independent full mathematical review of Q6.3 (Agent 30)

**Decision: ACCEPT, mathematical and source-statement scope.** Reviewed Agent96's exact proof blob `9b6916207f46935a3f8bfcdf37071f168f233ef6` in [q63-complete-agent96.md](q63-complete-agent96.md). Neither A96 nor A98 is this reviewer. **Priority HOLD**, not an internal verification increment: the external tracker flags the question as worked on elsewhere, and the underlying work has not been obtained. A second independent full-proof review remains necessary.

## 1. Literal question and reduction

Fernando–Kousik [arXiv:2606.01037v1, §6, Question 6.3](https://arxiv.org/html/2606.01037v1#S6) asks for permutation of F_(q^e) for even prime powers q>2, positive even e, n=1+(q−1)q^(e/2)+(q−1)q^e. The defining identity is sum_(a in F_q)(X+a)^n=g_(n,q)(X^q−X). The answer reviewed is exactly q=4 and 4|e, not merely a sufficient condition for e=4.

Put e=2m, Q=q^m, A=X, B=X^Q, C=X^(Q²), D=B^q+B, E=C^q+C. In the rational-function field the summand is (A+a)(1+D/(B+a))(1+E/(C+a)). The zero-denominator issue does not affect the polynomial identity after clearing denominators. Since q>2, the sum of A+a is zero. Using sum 1/(B+a)=1/D, the two single terms give A+B and A+C; the double term has numerator (A+B)E+(A+C)D over B+C. Thus the result is A+C+D+(A+B)(B+C)^(q−1). Substitution x=X^q+X is injective on the polynomial ring, and the displayed source expression agrees by D+E=(B+C)^q+(B+C). No assumption that X belongs to F_(q^e) is used in this polynomial identity.

Write S=S_m=sum_(j=0)^(m−1) x^(q^j), y=S(x), c=y^Q+y. On F=F_(q^(2m)), with K=F_(q^m), c belongs to F_q and g(x)=x+h(y), h(y)=y+c(y+c)^(q−1). The q-linear kernel of S consists exactly of trace-zero elements of K: telescoping S(x)^q+S(x)=x^Q+x forces x in K if S(x)=0. Its image has size q^(m+1), exactly the set Y of y with y^Q+y in F_q (each trace label has Q preimages). On each S-fibre g translates by a constant into the fibre indexed by M(y)=y+S(h(y)). Therefore g permutes iff M permutes Y.

Odd m: x=0 and x=1 collide, since S(1)=1 and c=0. For even m, c=0 branch is y+Tr_(K/F_q)(y), an involution, so every nonzero-label input whose output has label zero is a collision with that branch.

## 2. Positive q=4 and obstruction for large m

For q=4, even m, write nonzero-label input cY0, Y0^Q=Y0+1, z=Y0²+Y0 in K, s=S(z), J(Y0)=Y0+S(zY0). Direct characteristic-two expansion gives M(cY0)=cJ(Y0) (S(1)=0). Telescoping gives s²+s=1, J⁴+J=z², J^Q+J=s², J(Y0+1)+J(Y0)=s². In particular the output trace is nonzero. On each label, equality forces the same z, hence Y0 or Y0+1; the latter cannot give the same output. Different labels with equal outputs can be normalized to common output trace one: the two labels are a,a² with a²+a+1=0. Equality of fourth differences gives z2=a z1. Then E0=aY1+a²Y2, D0=Y1+Y2, H=a z1Y1+a² z2Y2 satisfy E0²+E0=D0, E0^Q+E0=1, E0⁴+E0=a² z1, H=E0^6+E0^3, H²+H=(E0³)^4+E0³. The output difference V=E0+S(H) has V²+V=1, impossible if zero. This exhausts the positive case, including m=2.

New [Lean field proof](../formal/FK63Field30.lean) implements the actual iterated fourth Frobenius and its finite sum, rather than assuming these identities. The general theorem `FK63Field30.positiveCore` proves injectivity of the induced map in every characteristic-two field on the domain with fourth-Frobenius-fixed trace labels, including zero and cross-label cases. The finite-field cardinalities and the lift from S-fibres to g are analytical.

For q>=8 and even m>=4, use the same normalized input. Artin–Schreier says z=Y0²+Y0 has absolute trace one, and conversely every z in K with absolute trace one lifts to such a Y0. Put u=Y0^q+Y0=sum_(j=0)^(k−1) z^(2^j), q=2^k. The identity Y0^(q−1)+(Y0+1)^(q−1)=u/z follows by clearing the denominator z. Then M(cY0)^q+M(cY0)=cR(z) where R=1+u+u/z is the polynomial sum of z^(2^j), 1<=j<=k−1, and z^(2^j−1), 2<=j<=k−1. Its relative trace is the output label divided by c. Count z with absolute trace one and Tr_(K/F_q)R(z)=0 by additive-character orthogonality. For nonzero alpha in F_q, after reducing even powers inside the absolute trace, alpha R(z)+beta z has highest odd degree q/2−1 with nonzero coefficient alpha. It cannot be Artin–Schreier-exceptional. Weil gives the absolute bound (q/2−2) sqrt(Q) for each nontrivial sum. Thus the count N satisfies
2qN >= q^m−(q−1)(q−4)q^(m/2)>0,
since q^(m/2)>=q². This gives a zero output label and excludes all these parameters. The q=8 boundary and m=4 boundary both satisfy strict positivity.

## 3. Exact m=2 proof review and new uniform witness

For m=2, p^Q+p=1, r=p^q, the induced normalized output is B3=r+(r+1)/(p+1)+p/(r+1). Its trace t=B3+B3^Q has numerator (p+r²)(p²+r+1) over pr(p+1)(r+1). These denominators never vanish on trace-one inputs. The substitution x=p/(p+1) bijects this coset with the nonidentity elements of the cyclic norm-one group of order Q+1; put y=x^q, so y^q=x^−1. Clearing denominators gives t x y (x+1)(y+1)=(1+x²y)(x+y²). The common zero criterion is x^(q+2)=1, and gcd(q+2,q²+1)=gcd(q+2,5). For k=3 mod 4, order-five elements give zero output labels. Otherwise t is never zero. Then P=B3/t would have to permute the trace-one coset: its injectivity is exactly the cross-label injectivity of M restricted to nonzero trace inputs.

Direct substitution gives P=L/D, P^q=LQ/D with
L=x²y+xy³+y+xy+y²+xy²,
LQ=x²y L(y,x^−1),
D=(1+x²y)(1+x^−1 y²).
For a permutation P of an affine F_Q coset, every moment of positive exponent h<Q−1 vanishes: expand (p0+z)^h and sum over F_Q. The zero-th term vanishes in characteristic two. I independently checked A96's cyclic-coefficient computation as follows.

Let alpha=q+2, beta=2q−1=q alpha mod (Q+1). They are units in the non-order-five cases. Define c_s(j)=binom(j+s−1,s) mod 2 for 1<=j<=Q and c_s(0)=0. J_s(w)=sum_(j=0)^Q c_s(j) w^j equals (1+w)^−s at nonidentity (Q+1)-roots, and is zero at 1. Indeed (1+w)J_s(w)=J_(s−1)(w) by Pascal, the endpoint c_s(Q)=0 by Lucas, J_0(w)=1 for w!=1, and J_s(1)=binom(Q+s,s+1)=0. Here s is one of 6,8,9 and q>=16, so all endpoint and Lucas assertions follow from Q being a power of two greater than s+1. Replacing both denominators by these polynomials permits summation over the full norm-one group; summing monomials retains exactly exponents divisible by Q+1, with coefficient one (Q+1 odd). For each Laurent support term x^u y^v in L^a LQ^b, put s=a+b and t0=−(u+v q) alpha^−1 mod (Q+1). Its contribution is the bit
H_s(t0)=sum_(l=0)^Q c_s(l)c_s((t0−ql) mod (Q+1)) mod 2.

For s=6,8,9 the bit function is periodic modulo 16 (for 6 even modulo 8) with even sum per period and c_s(0)=0. With t0=Tq+U, l=Aq+B and 0<=A,B<q, the unwrapped residue is q(T−B)+U+A. The l=Q term is zero. For B<=T the second bit has even sum over A; for B>=T+2 the wrap merely shifts its argument by one modulo the period. For B=T+1, the initial q−U terms wrap, and the difference from the unwrapped sum telescopes to c_s(U)+c_s(q)=c_s(U). Thus H_s(t0)=c_s(T+1)c_s(U), including endpoint T=q−1,q (both zero by c_s(q)=0 or U=0). This is an exact parity reduction, not a random experiment.

The three A96 certificates (a,b)=(3,3),(7,1),(5,3), for q mod5=1,2,4, give support sizes 80,114,114 and stable odd hit counts 3,23,25. Direct first q=16,32,64 checks and the independent bit-packed Lean replay match. The source's stable quotient computation is valid: write d=u−2v, choose unique ell in 1..5 with d+ell(q+2)=0 mod5, n=(d+ell(q+2))/5. Then (q+2)[n(q−2)+ell−v]+u+vq=n(Q+1). For q>=256, d between −40 and 0, v between 6 and24, the representative has digits
T=n+delta, U=−2n+ell−v−delta q,
where delta=−1 for ell<=2, −2 for ell=3,4, and for ell=5 is −2 iff 1−2d/5−v>=0, else −3. The bounded correction to −2ell q/5 is too small to cross another multiple of q. The digits lie in [0,q); n mod16=13(d+2ell) mod16. The hit bits depend only on q mod5, and the three smaller q are checked directly. This proves the claimed all-parameter theorem.

**Simplification (new): one normalized mixed moment for all three residue classes.** Use a=3,b=6,s=9, h=3+6q. Then c_9(j)=1 iff j mod16 is 1,3,5,7. The Laurent support has 150 terms after cancellations; every term has −45<=d<=−6 and 9<=v<=27. For q>=256 the same delta formula and digit calculation hold: −2n+ell−v=−2ell q/5+(ell−2d)/5−v; for ell<=4 the correction is in (−26,26), less than q/5. For ell=5 the exact sign of 1−2d/5−v decides the wrap. Direct inequalities give 0<=T,U<q (also proved in Lean). The congruence for n makes the hit count depend only on q mod5. Exact counts:
| q mod 5 | first q | first count | stable count |
|---|---:|---:|---:|
|1|16|15|15|
|2|32|9|9|
|4|64|11|11|

All are odd, and 0<3+6q<q²−1 for q>=16. Hence the moment is exactly 1 in every non-order-five case. This replaces three chosen moments by one smaller normalized moment, without A49's alternative 480-state transfer. The order-five obstruction handles all k=3 mod4, including q=8. A49's distinct uniform moment on the original map is credited; neither new proof constitutes a separate original result.

## 4. Reproducibility and boundaries

* [FK63Field30.lean](../formal/FK63Field30.lean), blob `bef770f1db1549e578ed1b783bbbf526196580f5`: 12 printed general declarations, actual recursive Frobenius, trace identities and induced injection. 
* [FK63Moment30.lean](../formal/FK63Moment30.lean), blob `71025293bc3c94cb5984ee050d9643edbe16894b`: 12 printed declarations for original and uniform counts, Laurent encoding support, modular digits, representative and inequalities. Both files passed Lean 4.36.0-rc2 ordinary kernel checking; only standard axioms (propext, Classical.choice, Quot.sound as applicable); no sorry/native_decide. The Laurent encoding uses exponents 2v−u+64v and disjoint binary slots, with base digits <=5 and total degree <=9, so no collision of slots.
* [FK63Moment30.py](../sims/FK63Moment30.py), blob `7060641eb842a95d1f650206f9c5d44b0e3c24de`: independent Counter parity supports, direct cyclic l-sums, primitive polynomial checks, direct field moments for k=3,4,5,6. The moduli are respectively 0x1053,0x1002d,0x100009,0x100001b; for k=3 there are four zero traces and for k=4,5,6 no zero traces and moment 1. For the positive q=4,e=4 case, all 256 literal defining-sum values are evaluated using lifts in F_(2^16), agree with the displayed source polynomial, and form a permutation. All checks PASS.

The Weil bound, finite-field/cardinality bridges, Artin–Schreier and cyclic group argument remain conventional analytical mathematics; this is not a claim that the complete original theorem is kernel-checked. No mathematical defect found in the pinned A96 manuscript. Primary v1 statement and positive table entry n=817,e=4 checked. Priority remains HOLD pending actual underlying external work; do not promote to internally verified on this review alone.
