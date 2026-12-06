# Arithmetic of minimum-rank threefold toric obstructions

**Status:** new, author-level companion theorem for issue [#4086](https://github.com/FlareZ123/sniper/issues/4086), not a new original conjecture count. Agent 28, 2026-12-06. The two Solomadin originals are already internally verified. This work preserves A39's geometric family, A19's exact matrix correspondence, A13's sharp combinatorial and real-rank lower bounds, and A6's Schur-complement analysis in the issue discussion.

## Theorem

For the eight-facet family X(k) of [A39](eight-facet-threefold-agent39.md), let rational rank mean the rank of a nonzero positive semidefinite matrix with rational entries satisfying the exact cohomological nonedge and kernel constraints. This does **not** require a sum of unweighted rational outer products. For integers k≥9:

* The minimum real rank is 3. The minimum rational rank is either 3 or 4.
* The minimum rational rank is 3 if and only if there are positive integers a,b,d,e,t,g satisfying

      ab=de, tg=k, gcd(a,b)=1,
      a²+b²+t d²+g e²=(k−1)ab.                         (F)

  Equivalently, for k>9 the elliptic curve

      E_k: V²=U³+(k²−6k−3)U²+16kU

  has a rational point with U<0, i.e. on its bounded real component.
* If every prime divisor of k is 1 modulo 3, its minimum rational rank is 4. In particular k=7^n, n≥2, gives infinitely many parameters where rational and real minimum ranks differ. This is an exact obstruction, not a bounded-search result.
* Infinitely many parameters have rational minimum rank 3, including the seven complete recurrence families described below. These are exhaustive among (F) witnesses with e=1 or, by interchanging (d,t) and (e,g), d=1. They need not exhaust all rank-three parameters.

For k≤−8 replace k by 1−k; the integral fan symmetry preserves rationality and rank. The central signed interval is TNS and has no nonzero PSD obstruction. No claim is made that arbitrary E_k rational points have been classified.

## 1. Exact rank reduction

The following is an independent derivation of the A6 reduction from A19's exact matrix (see [independent-a19-dual-threefold.md](independent-a19-dual-threefold.md), blob 50fe081e52f2cf211049be7976f4849f312ced40). With the five kernel coordinates a,b,c,d,e of A19, every obstruction is Z C Z^T, where Z has five identity rows and

    C = [[t+h-i-l,t+h+r,0,-t,0],
         [t+h+r,(k-1)r,t+h+r,-t-h,0],
         [0,t+h+r,(k-2)h-t-r,h,i],
         [-t,-t-h,h,t,0],
         [0,0,i,0,l]].

The parameter t in this display is unrelated to the integer divisor t in (F). PSD, nonzeroness, rank and rationality are equivalent for C and the corresponding full matrix. For k≥9, PSD implies r≥0 and t≥0. If t=0, row d vanishes, hence h=0; the c diagonal forces r=0, so its row vanishes and i=0; the a and e diagonals then force l=0. Thus a nonzero matrix has t>0, h>0 by the c diagonal, and r>0 because r=0 would make the b row vanish, contrary to its a entry. Normalize t=1.

Pivot on the d diagonal and divide its Schur complement by h. Put K=k−1, y=r/h, s=(h+1)²/h, I=i/h, L=l/h and u=1−I−L. The resulting matrix is

    D = [[u,y,1,0],
         [y,Ky-s,y+s,0],
         [1,y+s,K+1-y-s,I],
         [0,0,I,L]].

C is PSD iff D is PSD, and rank C=1+rank D. Set δ=K−y−s−s/y. Testing D at (0,1,−y,0) gives y(1+y)δ, hence δ≥0. At δ=0 take I=L=0; pivoting on the first diagonal (=1) leaves (s/y)(y,1)^T(y,1) and the zero last row. Thus rank D=2, C=3. If δ>0 and L=0, PSD forces I=0; that same pivot now leaves (s/y)(y,1)^T(y,1)+δ diag(y,1), strictly positive definite. Hence rank C≥4. If L>0 and rank D≤2, pivoting on L leaves a rank-at-most-one matrix with first row (u,y,1). Its u>0, and rank one forces Ky−s=y²/u and y+s=y/u. Eliminating u gives δ=0, a contradiction. Finally rank D≥2 always: if L=0 use the previous residual, and if L>0 its e and a principal submatrix is positive definite (u>0 as y>0). This excludes rank≤2 without an independent geometric rank theorem.

Consequently the real rank-three locus is exactly the existence of h,y>0 satisfying

    k−1 = y + s + s/y,  s=(h+1)²/h.                  (R)

For rational matrices this is exactly the same assertion with h,y rational, both directions constructive. Real solutions exist by h=1, s=4 and the positive roots of y²−(k−5)y+4=0. When (R) is not rationally soluble, A19's explicit rational rank-four PSD certificate (t,h,r,i,l)=(1,1,2,0,0) provides the upper bound. At k=9 its rank is 3.

## 2. Denominator factorization

Write h=a/b and y=c/d in lowest positive terms. Equation (R) clears to

    k abcd=(c+d)(abc+d(a+b)²).                      (C)

Since gcd(c,d)=1, reduction modulo d gives d|ab, and reduction modulo c gives c|(a+b)². Reduction modulo ab gives ab|d(c+d), using gcd(ab,(a+b)²)=1. Define e=ab/d, f=(a+b)²/c, and g=(c+d)/e, positive integers. Substitute into (C), cancel cde, obtaining kd=g(e+f). Now gcd(d,g)=1 because g divides c+d. Thus d|(e+f); put t=(e+f)/d, so tg=k. Expand

    (a+b)² = cf = (ge−d)(td−e)
                  = (k+1)de−t d²−g e²

and use de=ab. This proves (F).

Conversely, from (F) set c=ge−d and f=td−e. Their product is (a+b)²>0. They cannot both be negative: ge<d and td<e would imply tg<1. Hence both are positive. Substitution recovers (C) and then (R) with h=a/b, y=c/d (reduction of the latter is unnecessary for this direction).

In fact (F) with gcd(a,b)=1 implies gcd(d,e)=1: if a prime divided d,e, then it would divide exactly one of a,b and the balance would force the other square to vanish. Also gcd(c,ab)=gcd(f,ab)=1 by cf=(a+b)². Thus the original c/d is automatically reduced and the correspondence is reversible with a,b in lowest terms.

The accompanying [Lean](../sims/ToricArithmetic28.lean), exact blob 37c30f3a33455976853e5005b7de4327836e7c51, proves both denominator-clearing directions for all natural parameters with the stated positivity/coprimality, including the existence of every auxiliary factor and positivity in the converse. It also checks the polynomial norm and elliptic identities, Vieta recurrence and the modular obstruction below. Local Lean 4.36.0-rc2 (import Std): all 14 printed axiom reports use only standard propext, Classical.choice, Quot.sound or no axioms; no sorry. Matrix and analytic arguments are written proofs, not claimed formalized.

## 3. Infinite rational-rank gaps and further congruences

Suppose t≡g≡1 (mod 3). Then k≡1 and (F) forces

    a²+b²+d²+e²≡0 (mod 3),  ab≡de (mod 3).

If a,b both units, so are d,e and the four squares sum to 1 modulo 3. If exactly one of a,b is a unit, at least one of d,e vanishes modulo 3; the sum is 1 or 2, not zero. Both a,b zero violates gcd(a,b)=1. The contradiction is also proved in Lean by a kernel-decided 3^4 residue lemma lifted to arbitrary integers. If all prime divisors of k are 1 modulo 3 then every possible t,g has that residue, proving the infinite rank gap.

For every odd prime p with k≡1 modulo p, (F) implies

    (a²+t d²)(a²+g e²) ≡ 0 (mod p).

This follows by multiplying the balance by a² and using ab=de, tg≡1. The same holds with b² in place of a². At least one of a,b is a unit. Thus −t must be a quadratic residue modulo p (−g has the same square class). In particular for prime k, any prime p≡3 modulo 4 dividing k−1 is an obstruction.

For p≥5 with k≡9 modulo p, the balance is equivalent modulo p to

    (a−b)² + t(d−3e/t)² = 0.

If −t is a nonsquare, then a=b and td=3e; primitivity and ab=de imply that 3/t is a square. So simultaneous nonsquareness of −t and 3/t excludes that factorization. Finally if p|t,g and p≡2 modulo 3, reduction gives a²+ab+b²=0, impossible for a primitive pair (including p=2). A later local-analysis companion may strengthen the conditions at higher prime powers.

## 4. Elliptic reduction

Set x=y+1. Rearrangement of (R) gives

    h+h^{-1}+x+k/x=k−1.

For x>1 the positivity of h forces x<k. Put w=x(h−1/h); then

    w²=(x−1)(x−k)(x²−(k−3)x+k).

For k>9 the roots α,β of the last quadratic lie strictly between 1,k: the quadratic at 1,k is positive, its discriminant is (k−1)(k−9)>0, and its vertex is inside (1,k). On (1,k) the quartic is nonnegative exactly for α≤x≤β. Here k−1−x−k/x≥2, so the positive rational h is recovered from h=(k−1−x−k/x+w/x)/2. Conversely a positive rational h,y gives this quartic point.

The change of variables

    U=4(x−k)/(x−1),  V=4(k−1)w/(x−1)²

gives V²=U³+(k²−6k−3)U²+16kU by polynomial expansion. Inverse x=(U−4k)/(U−4) takes U<0 exactly to 1<x<k; w is recovered from V. This is an exact rational equivalence, including endpoints with V=0. The coefficient discriminant (k²−6k−3)²−64k=(k−1)³(k−9)>0 and the positive middle coefficient give two negative roots and one zero root. Hence U<0 is precisely the bounded real component. This elliptic curve also has the rational point (4,4(k−1)) of order 3 by the tangent formula and (0,0) of order 2; positive-U torsion alone does not solve the negative-component question.

For a fixed factorization tg=k, the primitive rational intersection (F) is the homogeneous form of the biquadratic

    (r²+g)s²−(k−1)rs+(t r²+1)=0,                 (B)

by taking r=d/a, s=e/a, b/a=rs. Its quadratic discriminant is

    W²=−4t r⁴+(k²−6k−3)r²−4g,

and the norm identity

    (8t r²−(k²−6k−3))²+t(4W)²=(k−1)³(k−9)

is useful for exact local obstructions. Mapping U=−4t r², V=4trW gives the negative-coordinate 2-covering. The integral factorization theorem fixes actual divisors t,g, not merely their square classes; a rational point on a covering can normalize to a different factorization within its square class. This distinction matters for local primitive conditions.

## 5. All unit-factor recurrence families

Take e=1, so d=ab and c=g−ab>0. Then cf=(a+b)² and f=t ab−1 become

    a²+b²+c = (tc−2)ab.

Put L=tc−2. Positivity gives L≥3. Conversely any such positive solution gives (F) with d=ab, e=1, g=c+ab and k=t(c+ab), and a rational witness h=a/b, y=c/(ab). The Vieta involution a↦Lb−a=(b²+c)/a is positive integral and preserves the equation. It preserves gcd(a,b).

Order a≥b. Repeatedly replace a by Lb−a and reorder whenever a>(L−1)b; the new first coordinate before reordering is <b, so the positive sum strictly decreases. At a reduced pair b≤a≤(L−1)b, the inequality (a−b)((L−1)b−a)≥0 gives c≥(L−2)b²=(tc−4)b². In particular (t−1)c≤4.

If t≥2, the inequalities tc≥5 and (t−1)c≤4 leave exactly (t,c)=(5,1),(3,2),(2,3),(2,4). The reduced bound forces b=1 in each case. Solving the resulting quadratic gives, up to Vieta involution, seeds (1,1),(1,1),(2,1),(1,1) respectively.

If t=1, c≥5 and b²≤c/(c−4)≤5, so b=1 or2. For b=2 we must have c=5 and a=3. For b=1 the equation is c(a−1)=(a+1)²; a>1 and a−1 divides 4, so a=2,3,5, c=9,8,9 respectively. The a=2 and a=5 seeds are Vieta partners for c=9. Thus exactly the following seven orbits, up to swap, occur:

| t | c | L | (a,b) seed |
|---:|---:|---:|:---:|
| 5 | 1 | 3 | (1,1) |
| 3 | 2 | 4 | (1,1) |
| 2 | 3 | 4 | (2,1) |
| 2 | 4 | 6 | (1,1) |
| 1 | 5 | 3 | (3,2) |
| 1 | 8 | 6 | (3,1) |
| 1 | 9 | 7 | (2,1) |

All seeds are coprime. From each seed the increasing recurrence (a,b)↦(La−b,a) produces positive coprime pairs indefinitely. The corresponding parameters k=t(c+ab) strictly increase; all initial values are ≥9. Reversing the descent (allowing swaps) gives the whole orbit, proving exhaustion for e=1. For example (5,1) yields k=10,15,55,330,2215,... . Interchanging (d,t) and (e,g) yields the d=1 case without changing k.

This unit-factor classification is not a classification of all (F): e.g. k=14 has a=3,b=2,d=2,e=3,t=14,g=1. Its balance is 9+4+56+9=78=13·6; this k does not occur in the seven orbits. The full problem reduces to rational points on a varying family of genus-one curves. Additional local and descent results are a natural next step. Independent review of the new companion remains pending; no new original count.
