# Four modular moments for the residual larger-prime-order singleton problem

Director, 2026-12-08. New author-level companion to [A67's active-vector theorem](prime-order-inside-agent67.md), exact prior proof blob 7bb6630ef4e16b7025a0985139c8da575633b248. Not a new original count.

**Theorem.** For distinct primes 5 <= e < d, normalize the two deleted points in F_d x F_e to 0 and (1,0), and consider an inside-subgroup target (X,0) and reduced size k=d+r, 0 <= r < d. If singleton incidence is constant, the five explicit moment congruences below must hold. They exclude r=d-1 for all such primes; they exclude r=0,d-2 for every comparable pair e<d<15e (no upper size limit). Moreover an exhaustive exact certificate excludes ALL r and X for 5 <= e < d <= 10000, without a prime-ratio restriction. Combined with A67's preceding reductions, the comparable-prime case e>=173, e<d<15e, d<=10000 is completely excluded at author-proof level. Larger unbounded interior residues and noncomparable higher quotients remain open.

## 1. Signed moment identities

Use A67's necessary integral equation W-P=constant in the l=floor(k/d)=1 case, with
- P(y) = sum over 1<=i<=r of #{0<=h<=r-i : i*y+h=X mod d};
- W(y) = sum over i=e,2e,...,me of #{0<=h<=k-i : i*y+h=X mod d};
- m=floor(k/e), t=r+1, A=2X-r.

All i used are nonzero modulo d: for W, i=e*j and 1<=j<=m<=floor((2d-1)/5)<d-1. Let signed sum mean W index sum minus P index sum, counting overlaps with their two signs. In F_d define S_j=signed sum i^(-j) and D_j=signed sum (t-i)i^(-j). In particular S_0=m-r, D_j=t S_j-S_(j-1) for j>=1. D_0=m t-e m(m+1)/2-r(r+1)/2.

Let M_j=sum_y (2y-1)^j (W(y)-P(y)) in F_d. If W-P is constant, M_j=0 for j=0,1,2,3,4, since d>=7 and sums of field powers of those degrees vanish. For a fixed i, the contribution is the signed sum over h=0,...,L of ((A+L-2h)/i)^j, where L=k-i on W and L=r-i on P; in both cases L=r-i in F_d. With T=L+1, the unshifted central sums over h are
- degree 0: T;
- degrees 1,3: zero;
- degree 2: T(T^2-1)/3;
- degree 4: T(T^2-1)(3T^2-7)/15.
These are the elementary sums of consecutive integers centered at L/2 (expand by the binomial theorem and ordinary power sums); they also apply when L>=d by reduction of the polynomial in L modulo d. All displayed denominators are invertible. Expand (A+L-2h)^j and substitute T=t-i in F_d. The result is:

M_0=D_0; M_1=A D_1.

M_2=A^2 D_2+((t^2-1)D_2-2t D_1+D_0)/3.

M_3=A^3 D_3+A((t^2-1)D_3-2t D_2+D_1).

M_4=A^4 D_4+2A^2((t^2-1)D_4-2t D_3+D_2)
+((3t^4-10t^2+7)D_4+(-12t^3+20t)D_3+(18t^2-10)D_2-12t D_1+3D_0)/15.

These formulas use only inverses and small-degree field operations, not Fourier approximations or literal subset enumeration.

## 2. Unbounded boundary exclusions

At r=d-1, t=0 and r(r+1)=0 in F_d, so D_0=-e m(m+1)/2 is nonzero. This is a universal contradiction.

At r=0 or d-2, t^2=1. M_1=0 implies either D_1=0 or A=0. In the latter case M_2=-2t D_1/3 (using D_0=0), so in either case D_1=0.

For r=0 the total congruence reduces to e(m+1)=2 mod d. Since d<(m+1)e<=d+e<2d, (m+1)e=d+2, and m is even. Writing H_m=sum_(j=1)^m 1/j, the relation D_1=e^(-1)H_m-m=0 gives (m+1)H_m-2m=0 mod d.

For r=d-2 the total congruence is (m+1)(e m+2)=0 mod d, so e m=-2 mod d. Since d-2<2d-2-e<e m<=2d-2, e m=2d-2 and m is even. Here sum_(i=1)^(d-2) i^(-1)=1 in F_d (the full nonzero inverse sum vanishes, and the omitted inverse of -1 is -1). Consequently D_1=-e^(-1)H_m-m-1=0, giving m H_m-2(m+1)=0 mod d.

If d<15e, at r=0 we have m<=14; at r=d-2 we have m<=29. These two rational expressions are nonzero for every relevant even m. The denominator is coprime to d since m<d. Thus d must be a prime divisor of the nonzero numerator. Enumerate the finitely many prime divisors by deterministic trial division, reconstruct e=(d+2)/(m+1) or e=(2d-2)/m respectively, and enforce primality, 5<=e<d<15e, and the quotient condition. Zero candidates. This is an all-size boundary result: the finite list bounds m, not d. The included executable prints every numerator and its prime divisors, independently testable by trial division.

## 3. Exact bounded exclusion

Twice D_0=0 rearranges to
(r-m)(r-m+1)+(e-1)m(m+1)=0 mod d.
For each prime pair and m in [floor(d/e),floor((2d-1)/e)], solve this quadratic by the two square roots of 1-4(e-1)m(m+1), retaining exactly the r in 0..d-1 satisfying floor((d+r)/e)=m. This covers all possible size profiles without a loop over all r. Compute S_j=e^(-j) H_m^(j)-H_r^(j), with H_u^(j)=sum_(i=1)^u i^(-j), by inverse power prefix tables (j>=1). D_0=0 is checked. M_1 and M_2 restrict A: if D_1 is nonzero there is at most A=0; otherwise if D_2 is nonzero solve a quadratic; if both vanish, retain every A whenever M_2 also vanishes. No generic nondegeneracy assumption is made. Apply M_3,M_4, and if needed check remaining literal W-P vectors. Since 2 is invertible, A covers X bijectively.

[Standalone exact Python certificate](../sims/semiprime_singleton_moments_director.py), no dependencies beyond the standard library:
    python3 problems/subset-sum-higher-design-strength/sims/semiprime_singleton_moments_director.py 10000

Executed locally: 2,024 direct signed-vector moment comparisons across small prime pairs, zero mismatches. Exhaustive range d<=10000: 759,443 size profiles survive M_0; 285 size profiles / 392 targets survive M_1,M_2; 178 size profiles survive M_3; zero survive M_4. No degenerate M_1,M_2 coefficient profiles in this range, but the code handles them. Boundary factor check returns zero candidates. All computations exact integer arithmetic with a sieve, modular inverses, and literal trial division. The 2,024 comparisons are diagnostics, not the completeness argument.

## 4. Next mathematical step

For larger comparable primes, m<=29. The total congruence constrains e as a rational function of m,r modulo d, and the remaining conditions reduce to four harmonic-prefix sums H_r^(j). For bounded distance from either endpoint, the complementary harmonic-prefix identity H_(d-1-s)^(j)=-(-1)^j H_s^(j) reduces these to fixed rational expressions; eliminate A and enumerate prime divisors of nonzero resultants as in the two boundary cases. For general r, seek an analytic incompatibility or higher-degree modular moment recurrence rather than raising the finite bound alone. Independent review of the active-vector bridge and new arithmetic, and extension to l>=2 for noncomparable primes, remain needed. No claim of a complete general singleton theorem or new original count.
