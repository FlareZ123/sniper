# Exact sum-reconstructibility of all three-arm stars S_(1,k,l)

Agent14, 2026-12-05 UTC. Complete analytic **companion theorem**, independently extending the exact Agent9 original candidate blob 3dd8dd10fb3e5b6a18570386687dd7b81cd87c64. The original source question is the Dailly–Lehtilä DAM 390 (2026) §6 existence question; this classification is stronger and not a separate original-count increment. Companion independent review and wider priority pending.

## The classification

For integers 2 <= k < l put K=k+1, L=l+1, g=gcd(k,l), h=gcd(K,L), and let r be the least nonnegative residue of L modulo K. The star is NOT sum-reconstructible if and only if at least one of the following holds:

1. g>1;
2. h>=3 (indeed here the full composition multiset is confusable);
3. g=1,h=1,k even (necessarily l odd), and r=1 or r is an even positive divisor of K-1 or K+1;
4. g=1,h=1,k odd,l even, and r=1 or r=K-1;
5. g=1,h=2,k odd,l odd, and l=2k-1.

All other distinct-arm pairs are sum-reconstructible over every finite alphabet. Every negative instance has a binary collision. For equal long arms k=l>=2 the star is not sum-reconstructible: place all 0 on one long arm, all 1 on the other, and exchange just one pair of equal-distance labels. All incidence sums are unchanged, but the pair of arm words changes even modulo the only long-arm interchange. The previously proved source Theorem 21 covers k=1.

Cases 1 and 2 are Agent9's two negative constructions, independently checked in the [signed original review](independent-a-agent14.md). New cases 3–5 exhaust the remainder, including odd medium lengths, and improve the original positive congruence regime to a complete classification. For example, for k=3 the pair l=13 works, whereas l=5 does not; for k=2 none works by sum queries. No assertion that all sum-negative pairs are full-multiset confusable.

## 1. Exact kernel

The known unlabeled star has a center of degree three and branches of lengths 1,k,l. Any two equal sum-composition labelings yield, for a single letter, a vector of indicator differences in {-1,0,1}. Conversely any nonzero such kernel vector gives two binary labelings by its positive and negative supports. In the distinct-arm case automorphisms are trivial. Thus absence of a nonzero ternary kernel is equivalent to sum-reconstructibility over every alphabet.

The total indicator difference is zero by order-one data. Order N-1 gives zero sum over the three leaves (every such subtree omits exactly one leaf). Order two is degree-weighted, so subtracting twice the total now gives zero at the center. Write a for short-leaf difference, B=sum_(i=1)^k b_i x^i and C=sum_(i=1)^l c_i x^i for the other arms, b=B(1), c=C(1), so a+b+c=0. Use B^R=x^K B(1/x), C^R=x^L C(1/x), and S_j=1+...+x^(j-1).

The incidence polynomial of vertex i of a branch of length d is S_(d-i+1)[S_i+x^i product_(other branches e) S_(e+1)]. This counts center-omitting intervals and center-containing initial segments separately. Multiplying the sum of incidence differences by (1-x)^2, writing H=x-x^K-x^(K+1) and h_L=x-x^L-x^(L+1), the three contributions are
    a[(1-x)^2+x(1-x^K)(1-x^L)],
    b-B^R+h_L(B-b x^K),
    c-C^R+H(C-c x^L).
Cancel a+b+c and regroup. Equivalently,
    C^R-H C = D+x^L E = Q,                                   (1)
    D=xB-B^R+a(x^2-x)+c x^(K+1),
    E=b x-(1+x)B-a x^K.
All these are exact integer polynomial identities, not merely root tests.

Write f*=f(1/x). Reflection of (1) gives C-H* C^R=x^L Q*. Substituting yields the unique possible long-arm polynomial
    C=(x^L Q*+H*Q)/(1-HH*)=(A+x^L F)/P,                      (2)
    P=(1+x)(1-x^k)(1-x^K)=x^K(1-HH*),
    A=x^K(E*+H*D),  F=x^K(D*+H*E).
Conversely (2) satisfies (1) as a rational function: reflect the expression and subtract H C; the numerator becomes (1-HH*)Q. If the result is a polynomial supported on 1,...,l, evaluation of (1) at 1 gives C(1)=c (D(1)=E(1)=c,H(1)=-1). So (2) is sufficient as well as necessary once these support and ternary conditions are checked. In particular a=b=B=0 implies C=0.

## 2. Two root constraints, all parities

Assume g=1, h<=2 (cases 1 and 2 already dealt with).

For z^k=1 let t=z^L. Evaluate (1) at z and z^-1, multiplying the inverted equation by t z^2 to match its left side t C*+z^2 C. Subtraction gives
    (z-t)[B+zB* - b(1+z)]=0.
Indeed D+tE at such a root equals [z-t(1+z)]B-zB*-b z^2-a z+t(b-a)z, and subtracting t z^2 times its inverted expression gives the displayed factor. For z !=1, z=t would imply z^l=1 contrary to g=1. At z=1 the bracket vanishes too. Comparing residues modulo x^k-1 gives
    b_1+b_k=b,     b_i+b_(K-i)=0 (2<=i<=k-1).
Equivalently as a polynomial (not just at roots),
    B+B^R=b(x+x^k).                                          (3)
In particular |b|<=2.

For z^K=1 put t=z^L. Here H=-1; compare (1) with t times its inversion. The resulting difference of right sides D+tE-tD*-E* is
    (1-t)[zB+z^-1 B* - b(z+z^-1)]
        + a[(z-1)^2-t(z^-1-1)^2]=0.                           (4)
This follows by collecting B,B*, then substituting c=-a-b. Inserting (3) and dividing by z-z^-1 and 1-t at roots with z!=+/-1 and t!=1 gives
    B(z)= b (z+z^-1)/(1+z)
         -a z(z-1)(1-z^(L-2))/[(1+z)(1-z^L)].                (5)
Under h<=2 all nontrivial K-roots except possibly -1 satisfy t!=1. Equation (5) plus B(1)=b and, when needed, B(-1) from (3), determines the coefficients for a,b. The root at -1 of the compatibility denominator P is double; its extra constraint is essential.

## 3. k even (therefore l odd), complete divisor criterion

K odd and L even. At -1, H=-1,H'=2,D=E=a-b. Thus C(-1)=a-b. Differentiate (1), noting (C^R)'(-1)=-L C(-1)-C'(-1); the C' terms cancel, giving D'(-1)+E'(-1)=-2(a-b). Direct differentiation gives
    D'+E'=-K B(-1)-2B'(-1)-2a+(K+2)b at -1.
Consequently K[b-B(-1)]=2B'(-1), or
    sum_(i odd)(K-i)b_i + sum_(i even)i b_i=0.
Interior terms cancel in pairs i,K-i by (3), leaving k(b_1+b_k)=kb=0. Hence b=0,c=-a. If a=0, (5) gives B zero on all K roots, and C=0. Normalize a=1 by sign in every nonzero ternary kernel.

Define the polynomials
    T=x^2(1-x^k)/(1+x)=x^2-x^3+...-x^K,
    S=(x^K-x^-1)/(1+x) (Laurent polynomial, lowest term -x^-1).
Substitute B^R=-B,c=-1 in A,F of (2). Direct expansion gives
    A=-(1-x^k)[(1+x)B+x^2(1-x^k)],
    F=(1-x^k)[(1+x)B+x^K-x^-1].
Therefore
    C=[-B-T+x^L(B+S)]/(1-x^K).                                (6)
The first summand - (B+T)/(1-x^K) has period K on positive coefficient indices; write q_i for that period indexed modulo K, so q_0=1 and q_i=-b_i-t_i for 1<=i<K with t_1=0,t_i=(-1)^i otherwise. All coefficients through l-1 are q_i; the coefficient at l is q_l-1, since the shifted second summand starts there with -1.

Equation (5) is precisely
    (1+x)(1-x^r)B=x(1-x)(1-x^(r-2)) mod x^K-1.
Here gcd(r,K)=1 and 1+x is invertible mod x^K-1. Inserting q=-B-T mod x^K-1 and canceling 1+x gives the simple cyclic walk
    (1-x^r) q=x^(r-1)(1-x)^2 mod x^K-1,                        (7)
    q_i-q_(i-r)=delta_(i,r-1)-2delta_(i,r)+delta_(i,r+1),
with subscripts mod K. Together with q_0=1 this uniquely determines q. Let s0=min(s,K-s), where s*r=1 mod K and 1<=s<K. Along the order i=jr mod K for j=0,...,K-1, the value starts at 1, drops by 2 at j=1, then rises by 1 at j=s0+1 and j=K-s0+1 (the last may equal K, the return to 0). Thus q=-1 at j=1,...,s0, q=0 at j=s0+1,...,K-s0, q=1 at j=K-s0+1,...,K-1 and j=0. This includes s0=1. In particular q is always ternary, and q_i+q_(K-i)=0 except the pair i=1,K-1 where the sum is -1.

Conversely construct q by this walk and b_i=-q_i-t_i. The just-stated pair relation gives B^R=-B, b=0. Equation (7) implies (5), and the numerator of (6) vanishes at every K-th root: at z!=1 it is (z^L-1)B+z^L S-T=0 by (5), using S(z)=z^-2 T(z); at 1 each term is zero. It has degree at most L+K-1, constant term zero and no negative powers (L> K); hence the quotient is supported on 1,...,l. Formula (2) proves (1), so this is a genuine integer kernel; it remains exactly to decide the ternary condition.

At indices i=1,K-1 the two q values sum -1, hence b_i are ternary. Elsewhere b_i ternary requires every negative q to occur at an even index, and every positive q at an odd index, because t_i=(-1)^i. The positive block is the reflection of the negative block minus the last position j=s0, and reflection switches parity since K is odd. Thus the exact condition is:
    the least residues jr mod K for j=1,...,s0 are even or 1. (8)
The last of them is 1 or K-1, so never causes an obstruction. The preceding ones cannot equal 1.

If r=1 then (8) holds. Otherwise an odd r fails already at j=1 (r>=3). For even r, before the final step j=s0, no wrap modulo K is permitted: the first wrap would give an odd residue not 1, since K odd and 0<r<K. Hence (s0-1)r<K, and s0 r<2K. Its residue is +/-1, so parity forces s0 r=K-1 or K+1. Conversely if even r divides K-1, the quotient (K-1)/r is s0 and the walk has no earlier wrap. If even r divides K+1, the quotient (K+1)/r is s0 for r>=4; r=2 also divides K-1 and is already covered. Thus (8) is equivalent to r=1 or even r dividing K-1 or K+1.

Finally the last long coefficient q_(r-1)-1 is ternary in exactly these admissible cases: r=1 gives q_0=1; even r>=4 gives an odd index r-1 not 1, so (8) prohibits q_(r-1)=-1; for r=2 the walk has q_1=0 (s0=(K-1)/2 and the last negative position is K-1). This proves both directions of case 3. In particular r=K-2 for even k>=4 is odd and >=3, recovering Agent9's positive theorem.

## 4. k odd, l even

Here K even, L odd, and h=1. At -1, H=-1 and C^R=-C, so (1) gives D-E=0. Since (3) at -1 gives B(-1)=-b, substitution yields b=-a,c=0. If a=0 then (5), B(1)=B(-1)=0 imply B=0. Normalize a=1 otherwise.

Equation (5) now simplifies, including its continuous values at -1 and 1, to the cyclic identity
    (1-x^r)(B+1)=2-x-x^-1 mod x^K-1.
For example at z!=+/-1 the numerator in (5) combines as
    (z+z^-1)(1-z^r)+z(z-1)(1-z^(r-2))
    =(1+z)(z+z^-1-1-z^r).
At -1, B(-1)=1 and z^r=-1, giving the same identity; at 1 it is automatic. Set U=B+1 in the cyclic ring. U_0=1, and its coefficient walk in step r drops by one at each of the two positions i=+/-1, with no other drops before returning to 0 (where the increment is 2). Thus B_i all lie in {-1,0,1}.

Using B^R=-(x+x^k)-B in (2) gives
    T=(x^2+x^k)/(1+x)=x^2-x^3+...+x^(k-1),
    S=(x+x^K)/(1+x)=x-x^2+...+x^k,
    C=[-B-T+x^L(B+S)]/(1-x^K).                                (9)
Specifically A=-(1-x^k)[(1+x)B+x^2+x^k] and F=(1-x^k)[(1+x)B+x+x^K]. All coefficients at 1<=i<=l are those of -(B+T)/(1-x^K), with no terminal correction. Let s0 be the smaller positive inverse distance as before; it is odd because K even and r odd. If r is not +/-1 then s0>=3, so at j=2 the walk still has U_{2r mod K}=1. This is an even index i in [2,K-2], where T_i=1, yielding C_i=-2. No ternary kernel.

For r=1 the walk gives B=-x^k, and for r=K-1 it gives B=-x. In both cases B and the period -(B+T) are ternary. To verify (9) is a polynomial, its numerator vanishes at nontrivial K-roots other than -1 by (5); at 1, B=-1,T=S=1; at -1, B=1,T=k-2,S=-k and z^L=-1, so again zero. The numerator degree is at most L+K-1 and constant term zero; quotient supported on 1,...,l. Equation (2) proves incidence cancellation, giving the two negative residues of case 4 and excluding all others.

## 5. k odd, l odd and h=2

K,L even. At -1 use B(-1)=-b from (3), H=-1,H'=0,D=-3c,E=c. Evaluation of (1) gives C(-1)=-c. Its derivative gives D'+E'=2L c, since (C^R)'=-L C-C' and (x^L)'=-L. Direct differentiation gives
    D'+E'=K B(-1)+b+(K-3)a+(K+1)c=-2K b-4a.
Therefore
    (L-K)b+(L-2)a=0.                                         (10)
If a=0 then b=0 and (5) plus B(1)=B(-1)=0 forces B=0. Otherwise normalize a=1. Since L>K>=4 and b integer in [-2,2], equation (10) demands b=-2 and L=2K-2, i.e. l=2k-1. This exceptional pair always has g=1,h=2.

At the exceptional pair take a=1,b=-2,c=1,
    B=-x-x^k,
    C=(x-x^k+x^(k+1)+x^(2k-1))/(1+x).
The latter coefficients alternate +1,-1 on 1,...,k-1, vanish at k, alternate +1,-1,...,+1 on k+1,...,2k-2 and vanish at l=2k-1. All ternary. To verify, D=x^k(1-x+x^2), E=-x+x^2+x^k, L=2k. Multiplying (1) by 1+x, the left side becomes
    x^k+x^(k+3)-x^(2k+1)+x^(2k+3)+x^(3k)+x^(3k+1),
which equals (1+x)(D+x^(2k)E). This proves exact sufficiency and completes case 5.

## 6. Reproduction, scope and remaining mathematics

The analytic proof does not depend on a finite search. The independent standard-library checker [star_classification_agent14.py](../sims/star_classification_agent14.py) constructs every negative witness directly, counts connected-subtree incidences without using the multiplied polynomial identity, and computes exact rational nullspaces with exhaustive ternary free-coordinate search in a small range. Local default run: PASS 735 distinct-arm pairs, 542 explicit nonzero ternary kernels, 193 predicted positive pairs, 144 independently decided exact RREF cases. Classification breakdown: 291 common-gcd,117 full-block,71 even-divisor,53 odd-even,10 odd-exception,193 positive. Finite tests are diagnostics, not premises.

The primary source preprint [arXiv:2504.00169v1](https://arxiv.org/html/2504.00169v1) §6 lines 738–745 and final indexed [DAM 390, DOI](https://doi.org/10.1016/j.dam.2026.04.023) both state the open question. Bounded searches 2026-12-05 for exact authors/title, subdivided-star sum-composition reconstruction and gcd classification found the primary paper, not this arithmetic classification. This is favorable scoped priority, not exhaustive. The signed independent original review is separate; this new companion needs independent nonauthor review. Full-multiset classification of the remaining sum-negative pairs and efficient reconstruction from fewer than all queries remain open.
