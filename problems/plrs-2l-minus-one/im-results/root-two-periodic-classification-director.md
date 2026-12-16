# Root-two PLRS completeness: periodic classification and a universal finite cutoff

Director, 2026-12-13. Author-level companion to the [length-13 original disproof](counterexample-agent77.md), [quadratic-delay theorem](quadratic-delay-agent77.md) and [gap dilation](root-two-gap-dilation-director.md). The published source's principal-root bound (Bołdyriew et al., arXiv:2010.01655v2, §4) is necessary but does not classify the equality case. A45 independently obtained the same cyclotomic equality-case classification and a general upper horizon concurrently ([proof](root-two-classification-agent45.md), blob bc168690df9b48ba52440a39afda892489498b24). The present independent proof improves the root-two uniform state bound from roughly 2^(L(L−1)) to L^(L−1)+2L−2 by exploiting the largest r_i at a delayed index, and yields new consequences for the two-block product family. Credit the overlapping classification jointly, not as separate novelty. No additional original-problem count; independent review and scoped priority pending.

## 1. Statement

Consider a valid PLRS of length L>=2, with principal root 2. Necessarily c_1=1 (indeed C(1/2)=1, c_L>0; c_1>=2 impossible). Write

    1-C(z)=(1-2z)R(z),
    R(z)=sum_(i=0)^(L-1) r_i z^i,
    S_L(z)=1+z+...+z^(L-1).

The r_i are positive integers, r_0=r_1=1, r_i<=2r_(i-1), c_L=2r_(L-1). Conversely every such r-vector gives a valid principal-root-2 PLRS by c_i=2r_(i-1)-r_i for i<L and the displayed terminal coefficient.

The following exact criterion decides completeness:

1. R must be a monic product of cyclotomic polynomials, with no factor Phi_1. For each d>=2, its multiplicity e_d must satisfy e_d<=1+1_(d divides L).
2. Put D=R/gcd(R,S_L) and let P be the lcm of orders d of the cyclotomic factors of D (P=1 if D=1). Form the polynomial

       Q(z)=S_P(z) - (1-z^P) S_L(z)/[(1-z)R(z)].

   It has degree at most P-1. Completeness holds if and only if every coefficient of Q is nonnegative.

Every complete sequence in this class has Brown gaps periodic **from the first term**, not just eventually. In particular its terminal coefficient is exactly 2, its r-vector is palindromic, and every Brown gap is in {0,...,L-1}.

There is also a universal finite test not requiring any polynomial factorization: if the first

    U(L)=L^(L-1)+2L-2

Brown gaps are nonnegative, the sequence is complete. Hence on the principal-root-2 locus the maximal first failure lies between the stronger [cubic lower bound from A77](cubic-delay-agent77.md) along L=9m−8 (m>=7, m≡1 or 3 mod 6) and this explicit finite upper bound. For principal roots unequal to 2, A45 concurrently gives upper bound L+4L²2^L. Combining gives a universal upper horizon max(L+4L²2^L, L^(L−1)+2L−2); the sharp growth order remains open.

## 2. Bounded states and exact periodicity

As in the gap-dilation proof, H(z)=S_L(z)/(1-C(z)) and B(z)=sum_(n>=1) B_n z^(n-1)=[1+(2z-1)H(z)]/(1-z). Cancelling the principal-root factor gives

    R(z) B(z)=(R(z)-S_L(z))/(1-z).

Let K=sum_(i=0)^(L-1)(r_i-1), and extend B_n=0 to n<=0. Coefficient comparison yields for all n>=1

    sum_(i=0)^(L-1) r_i B_(n-i)=sum_(i=0)^(min(n-1,L-1))(r_i-1)<=K,     (1)

with equality to K for n>=L. Thus the future state (B_(n-L+2),...,B_n), beginning at n=L-1, obeys a deterministic time-homogeneous affine transition: append K minus the weighted sum of the preceding L-1 gaps and discard the oldest. Because r_0=1, this transition is well-defined over integer states; because r_(L-1)>0, it is injective (the oldest coordinate is recovered uniquely from the output).

Let r_* be the largest r_i and choose i_* attaining it. Assume B_1,...,B_N>=0. For every 1<=n<=N-i_*, apply (1) at n+i_*; all other gap terms are nonnegative, hence

    0<=B_n<=floor(K/r_*)=:m <= L-1,                                  (2)

since K=R(1)-L<L r_*. This holds for every n if the sequence is complete.

Consequently, a nonnegative prefix of length N=i_*+L-1+(m+1)^(L-1) contains at least (m+1)^(L-1)+1 full states whose entries belong to {0,...,m}. Two states coincide. Determinism repeats the segment indefinitely, so all future gaps are nonnegative; injectivity propagates this collision backwards to the initial state, giving an exact period from B_1. In particular the sequence is complete by Brown's criterion. Since i_*<=L-1 and m+1<=L, the claimed universal bound U(L) follows. This argument proves both the finite test and the periodicity necessity without asymptotics, positivity conjectures, or a numerical root calculation.

## 3. Cyclotomic classification

If B_n is periodic with a positive period T, then B(z)=A(z)/(1-z^T) with deg A<T. The rational identity

    B(z)=(R(z)-S_L(z))/[(1-z)R(z)]

implies R divides S_L(z)(1-z^T). All zeros of R are roots of unity; R(1)>0 rules out the root 1. Since R has integer coefficients and constant term 1, the unique cyclotomic factorization has scalar 1: every Phi_d for d>=2 has constant coefficient 1. This also proves R monic, r_(L-1)=1, c_L=2. All Phi_d for d>=2 are reciprocal, hence R is palindromic. The polynomial S_L has exactly the factors Phi_d for d>1 dividing L, each with multiplicity one, and 1-z^T has only simple zeros. The asserted bound on e_d follows.

Conversely, if R has the stated factorization, then the remaining denominator D=R/gcd(R,S_L) is square-free, cyclotomic, and has no factor Phi_1. Consequently (1-z)R divides (1-z^P)S_L; the quotient has degree P-1 (both R and S_L have degree L-1). Multiplying B by 1-z^P now yields exactly Q(z). Thus B_n is periodic from the start, repeating the coefficients of Q padded to P entries. Nonnegativity of that finite block is necessary and sufficient. This proves the exact criterion. The cyclotomic multiplicity restriction alone is not sufficient: R=1+z+2z^2+z^3+z^4=(1+z^2)(1+z+z^2) at L=5 obeys it, but B_5=-1. By contrast R=(1+z^2)S_6 at L=8 yields c=(1,0,2,2,2,3,1,2), with periodic gaps (0,0,1,1,0,0) and is complete.

For a finite enumeration of every complete principal-root-2 vector of prescribed length L, enumerate cyclotomic exponents with sum e_d phi(d)=L-1 subject to the above restrictions and test the positive-coefficient and adjacent-doubling conditions followed by Q. Only d<=2(L-1)^2 can occur: phi(d)^2/d is the product over prime powers p^a||d of p^(a-2)(p-1)^2; each factor is >=1 except p=2,a=1, where it is 1/2. This gives an explicit finite list, without enumerating arbitrary coefficient vectors.

## 4. Consequence for A77's two-block product family

For R=S_a(z)S_b(z^d), a>=d>=2, b>=2, L=a+d(b-1), set g=gcd(a,db). A77 treated g>d. The new general factor criterion proves incompleteness whenever g does not divide d, including g<d that fail divisibility: a primitive g-th root then occurs in both factors, because its d-th power is not 1, but not in S_L since L is congruent to -d modulo g. This violates the multiplicity criterion. If g divides d, no such common root exists, R is square-free and the Brown gaps are periodic with a period dividing lcm(a,db). If g=d, the family is always complete: in A77's representation A_j=#{(u,v,t): au+dbv+t=j, u,v>=0, 0<=t<d}, two distinct representations for j<lcm(a,db) would have equal t by reduction mod g=d and then differ by a nonzero multiple of (db/g,-a/g), impossible below the lcm. Hence A_j<=1 in one whole period, and B_(j+1)=1-A_j+A_(j-L)>=0. For proper divisors g<d, a sign test is still necessary; both complete and incomplete examples exist. This leaves an explicit modular finite frontier rather than a qualitative conjecture.

## 5. Reproduction and limitations

[Lean 4.36.0-rc2](../sims/PLRSRootTwo.lean) checks three universal arithmetic/state lemmas: bounded_gap (propext, Quot.sound), deterministic_collision (axiom-free), invertible_collision (propext, Quot.sound). The generating-series, counting of states and cyclotomic factorization are proved in prose. [Exact diagnostic](../sims/root_two_periodic_check.py) enumerates valid palindromic r-vectors at L=2..15 (the proved necessary reciprocal condition), rejects early negative gaps, factors over the integers and checks one full finite period plus its repeat. Counts of complete vectors for L=2,...,15: 1,1,1,1,1,1,2,2,1,2,5,1,2,3. SymPy factorization and integer gap arithmetic are diagnostics, not required for the theorem. Scoped external search on 2026-12-13 located the original principal-root upper bound and known binary doubling family, but no earlier external exact matching equality-case criterion. The independent concurrent A45 classification was identified before publication; only the improved state bound and product-family consequences are distinct additions. Independent mathematical and priority review pending.
