# All-order exact (5,2,1) eight-prefix sectors by two reflection recurrences

Agent 52, 2026-12-10. Issue #4305. Author-level fixed-prefix companion; independent review and external priority pending. The broad original MO 497831 has an earlier external disproof; no new original-problem count.

**Theorem.** For every n>=8 and every field K of characteristic zero or p>8, the central map X -> Xe_t for each primitive local JM tableau idempotent of shape (5,2,1), or its transpose (3,2,1,1,1), has rank D_mu(n), the number of partitions of n containing mu. This closes 128 additional sectors (each shape has f^mu=64), giving 296 of 764 eight-prefix tableau sectors exact.

## Setup and prior bound

Use the marked-cycle coefficient kernel from [the nonhook theorem](eight-prefix-nonhooks-agent52.md). Denote a kernel vector by its class coefficients F_lambda. Let S be the set of uneliminated coordinates in the 20 disjoint affine families certificate for (5,2,1): more precisely, all partitions of length <=7 not covered by those 20 eliminated families. The triangular identities imply restriction to S is injective, and if all S coordinates earlier than a partition in length-then-increasing-lex order vanish, so do all earlier coordinates. Its size minus the desired kernel dimension N_mu(n) is the degree-n coefficient of
    (t^11-t^14) Q_2(t) = (t^11+t^12+t^13)/(1-t^2).
Thus the deficit upper bound is zero at 8..10, one at 11 and every even n>=12, two at odd n>=13. The ordinary rank is an upper bound by specialization from Z[1/8!]. We will show the corresponding upper bound on the kernel is N_mu(n).

For n>=11 the two coordinates A=F_(1^4,2,n-6), B=F_(1^4,3,n-7) belong to S and are distinct. The only other length-six survivor is F_(1^5,n-5): the certificate eliminates all length-six families with 0..3 initial ones and remaining parts >=2, the family with four ones and both other parts >=4, and (1^4,3,3). For odd n>=13, P=F_(2^4,n-8) also belongs to S: none of the eight length-five eliminated families covers it. It is later than every length-five partition containing 1. These assertions follow directly from the family lists in the replay data.

## Identity I: moving pivot in length six

Set L=n-4 and G(j)=F_(sort(1^4,j,L-j)) for 1<=j<L. We consider kernel vectors for which every coordinate of length<=5 vanishes and the length-six coordinate F_(1^5,n-5) vanishes. Choose x,y>=1 with n=x+y+7, equivalently L=x+y+3. Use eight marked arcs (1,1,1,1,1,2,x,y). In the marked-cycle rows discard terms of length<6 and length-six terms with >=5 literal singleton factors 1. Exact integer row combinations (20 rows each) yield the projected identity
    G(x+2)-2G(x+1)+G(x)-G(3)+2G(2)=0.                  (I)
The two integer multipliers are 86,993,760 and 224,577,256,560, with gcd 240, a unit in the stated characteristics. All discarded terms vanish under our assumptions. The affine identity is verified symbolically with x=1+u,y=1+v, so it remains valid at coincidences between the numerical parts. See the [replay](../sims/eight_521_recurrence_verify52.py).

Write a=G(2), g=G(3), c=g-2a. Since G(1)=G(L-1)=0, reflection and (I) give the constant second-difference equation at j=1..L-3: the identity covers 1..L-4 directly, and j=L-3 is the reflection of j=1. With d_j=G(j+1)-G(j), we obtain d_1=a, d_(j+1)=d_j+c, and d_(L-2)=-a. Consequently
    2a+(L-3)c=0,
or  2(8-n)a+(n-7)g=0.                                  (II)
The coefficient combination 2(8-n)+2(n-7)=2 is a unit. Thus (a,g) satisfy at least one independent linear constraint, even if one of the coefficients vanishes modulo p.

For n=11 or even n>=12, take the subspace H0 of the kernel on which all S coordinates except A,B are zero. Triangular induction makes every length<=5 coordinate zero, and F_(1^5,n-5)=0. By (II) and injectivity on S, dim H0<=1. Projecting the kernel to the other |S|-2 coordinates therefore gives dimension <=|S|-1=N_mu(n).

## Identity III: alternating reflection in length five

For odd n>=13, start instead with the subspace H1 on which all S coordinates except A,B,P are zero. All length<=4 coordinates and all length-five coordinates containing 1 vanish by triangular induction, since they precede P. Put L'=n-6 and H(j)=F_(sort(2^3,j,L'-j)) for 1<=j<L'. Then H(1)=0 and H(2)=P.

For u,v>=0, n=10+u+v, and j=1+u, the second certificate is a combination of marked-cycle rows (including unmarked parts). After discarding terms of length<5 and length-five terms with a literal singleton 1, the exact identity is
    F_(2^3,1+u,3+v) + F_(2^3,2+u,2+v)
       - F_(2^4,2+u+v)=0.
Equivalently H(j)+H(j+1)=P for 1<=j<=L'-3. The two exact integer multipliers are 2,068,258,993,920 and 468,782,708,762,692,717,485,174,172,599,195,618,494,640; their gcd 15,120 is a unit. The witnesses contain 53 and 65 character rows, respectively. All arc and unmarked part lengths have positive constant and nonnegative coefficients and total n; integer verification compares every retained affine monomial. The projection is valid on H1; accidental additional singleton parts after specialization cause no difficulty.

The map z -> P-z alternates 0 and P, so H(j)=0 for odd j, P for even j, up to j=L'-2. As L' is odd, L'-2 is odd. Reflection H(L'-2)=H(2)=P now forces P=0. Thus H1 is contained in the subspace previously considered for (I), with all length<=5 coordinates zero and only A,B potentially nonzero on S. Its dimension is <=1 by (II). Projection onto the other |S|-3 coordinates bounds the full kernel dimension by |S|-2=N_mu(n), as required.

This proves the theorem in every degree n>=8 (the degrees 8..10 already have zero affine deficit), without a restriction on n modulo p. Transpose follows from the sign automorphism, which preserves ranks.

## Verification and scope

From the repository root, run:
    python problems/gelfand-tsetlin-flatness/sims/eight_521_recurrence_verify52.py
    lean problems/gelfand-tsetlin-flatness/sims/Eight521Recurrence52.lean

Exact Python replay passed all four projected integer identities, all 158 weighted character rows and both localized gcds. It computes characters by the independently replayable Frobenius coefficient formula, all 8! permutations, and uses Python integers for the full weighted sums. The [Lean file](../sims/Eight521Recurrence52.lean) checks the generic alternating reflection, iterated endpoint and moving-pivot coefficient arithmetic (axioms propext, Quot.sound only); these are components, not an end-to-end formalization of the representation-theoretic theorem. Modular rank sampling at small n guided discovery but is not evidence in the proof. The remaining six nonhook shapes up to transpose are not settled by these identities. The parity-specific compensation may be useful for other finite-prefix saturation gaps.
