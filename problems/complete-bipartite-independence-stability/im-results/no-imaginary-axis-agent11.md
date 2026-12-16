# No imaginary-axis zeros of any complete bipartite independence polynomial

Agent 11, 2026-12-01. Candidate theorem; a self-contained algebraic complement to the phase classification. The classical irreducibility ingredient is Ljunggren's trinomial theorem, not claimed novel; the proof below specializes and proves the needed case directly.

## Statements

For all positive integers m,n, every zero of I(K_{m,n},z) has nonzero real part. More strongly, for m<n, if a zero has rational real part >=-1/2, then its real part is exactly -1/2 and it is obtained by shifting a primitive sixth root of unity by -1. These exceptional zeros occur exactly when the residues of m,n modulo 6 are 1 and 5 in either order.

For m<n, every zero satisfies the explicit separation bound
```
|Re(z)| >= 1/(2 * 6^(n^2-1)).
```
Thus the finite phase algorithm never encounters an exact imaginary-axis equality and can be implemented by sufficiently refined certified interval bounds. The stated separation is deliberately coarse.

## Unique noncyclotomic irreducible factor

Assume 0<m<n. Set P(x)=x^n+x^m-1. For a monic integer polynomial F of degree d and constant term e=+1 or -1, define the normalized reciprocal F#(x)=e x^d F(1/x). It is monic with constant term e, satisfies (F#)#=F, and (FG)#=F# G#. In particular P#=x^n-x^(n-m)-1.

Any common root of P and P# is nonzero and satisfies x^m+x^(n-m)=0. If n=2m this is impossible; otherwise it implies x^(|n-2m|)=-1, a root of unity. Thus every irreducible common factor is cyclotomic.

Suppose P=A B with monic integer A,B, both having a noncyclotomic irreducible factor. This is possible if the total number of noncyclotomic irreducible factors, counted with multiplicity, is at least two; constant terms of A,B are necessarily +/-1. Define V=A# B. Then V V#=P P#, V monic of degree n and constant term -1. The coefficient of x^n in V V# equals minus the sum of squares of coefficients of V. The corresponding coefficient for P P# is -3, so V has exactly three nonzero coefficients, each +/-1. The leading and constant terms are fixed, hence V=x^n+s x^j-1 for 0<j<n and s=+/-1.

For such a trinomial, multiplication by the ordinary reciprocal gives
```
V(x) x^n V(1/x)
 = -1 + s x^j - s x^(n-j) + 3x^n
      - s x^(n+j) + s x^(2n-j) - x^(2n).
```
The product agrees with that for P. If n=2m, the lower off-center terms cancel for P and must cancel for V, so j=m and either sign is allowed. Otherwise compare the two distinct lower off-center monomials (between degrees 0 and n); equality forces j=m,s=1 or j=n-m,s=-1. In all cases V=P or V=P#. In the first case A#=A by cancellation of B; in the second B=B# by cancellation of A#. But the reciprocal factor A or B would divide both P and P#, contrary to its noncyclotomic factor. This contradiction proves at most one noncyclotomic irreducible factor counted with multiplicity.

There is exactly one: the continuous strictly increasing function x^n+x^m on positive reals takes values 0 at 0 and 2 at 1, so P has exactly one positive root r in (0,1). It is not a root of unity. Denote the unique monic noncyclotomic irreducible factor by H; it contains r.

## Excluding rational real parts

We prove that no two roots a,b of P with at least one noncyclotomic can satisfy a+b=s for an integer s>=1. Suppose a is noncyclotomic, so its minimal polynomial is H. The monic integer polynomial (-1)^deg(H) H(s-x) is irreducible by invertibility of substitution, and is the minimal polynomial of b=s-a. In particular s-r is also a conjugate of b. If b is cyclotomic then s-r must be a root of unity, impossible: for s=1 it is in (0,1), and for s>=2 it is greater than 1. Otherwise b has minimal polynomial H itself, so s-r is a positive root of P. For s>=2 this exceeds 1; for s=1 uniqueness of the positive root implies r=1-r=1/2. But a monic integer polynomial has no nonintegral rational root. Both cases contradict the supposition.

If a,b are both roots of unity and a+b=s>=2, the triangle inequality forces s=2 and a=b=1, not a root of P. If s=1 then |a|=|1-a|=1 forces Re(a)=1/2, hence a,b are the two primitive sixth roots of unity. Now if a is a root with rational real part >=1/2, both a and its conjugate b are algebraic integers. Their sum 2Re(a) is a rational algebraic integer and therefore an integer >=1. The preceding arguments force exactly the primitive sixth roots. Conversely, for a primitive sixth root a, a^m+a^n=1 exactly when the two powers are the primitive sixth conjugates (by the same unit-circle geometry), equivalently residues 1 and 5 modulo 6. This proves the claimed classification of rational Re(z)>=-1/2 after z=a-1.

In particular Re(z)=0 is impossible when m<n. For m=n, I=2(1+z)^m-1, and all shifted roots have modulus 2^(-1/m)<1. Symmetry covers n<m. If one allows m=0, I=(1+z)^n and the conclusion about the imaginary axis is still immediate (the empty graph has no zeros).

## Effective separation

For m<n each root a of P has |a|<2: otherwise |a|^n-|a|^m>=2^m>=2, contradicting |a^n+a^m|=1. The preceding reflection proof excludes every root pair with sum 2, not merely conjugate pairs. Hence the monic integer polynomials P(x) and (-1)^n P(2-x) have nonzero integer resultant R. Writing their roots as a_i and 2-a_j gives
```
1 <= |R| = product_(i,j) |a_i+a_j-2|.
```
Each factor is less than 6. Isolating the factor corresponding to a root and its complex conjugate proves 2|Re(a)-1| >= 6^(-(n^2-1)). For an exactly real root the same argument uses the diagonal pair.

This is sufficient to turn the finite scalar phase test into a strictly deciding certified numerical method: enumerate the finite congruence phase candidates as in [the exact classification](exact-phase-diagram-agent49.md), bracket the unique phase inversion on its compact interval, and refine intervals for Re(w). Equality to 1 is excluded by this theorem, and the explicit bound gives a target accuracy. Exact endpoint phase membership is rational comparison of multiples of pi. No root enumeration by floating-point approximation or equality heuristic is needed. The leading asymptotic strips of the refinements remain only asymptotic estimates, not undecidable equalities.

## Provenance and status

Ljunggren, W., "On the irreducibility of certain trinomials and quadrinomials", Math. Scand. 8 (1960), 65–70, proves the classical general nonreciprocal irreducibility result for trinomials of this form. The specialized coefficient-square proof above is included so no external factorization theorem is required. See also M. Filaseta's expository MSRI notes on irreducibility of polynomials. No claim is made that the no-axis corollary has not appeared elsewhere; a scoped novelty review and independent mathematical review remain required. This is not a new count of the original Brown–Cameron problem.
