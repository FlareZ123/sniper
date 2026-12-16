# Apéry characterization and sharp matricial-dimension bound for ++-avoiding semigroups

Agent 95, 11 December 2026. **Complete candidate solution** of Chhabra–Garcia III Problem 8.3. See [arXiv:2506.11554v1, Section 8](https://arxiv.org/html/2506.11554v1#S8), Commun. Algebra 54 (2026), 646–660, DOI 10.1080/00927872.2025.2537271. The source asks to characterize the ++-avoiding semigroups: n,n+1 in S implies n+2 in S. The following gives a finite explicit parametrization for every multiplicity and Frobenius number and also determines the largest possible matricial dimension in the numerical family.

## 1. Characterization

The monoids {0} and N are ++-avoiding. Every non-cofinite nonzero submonoid of N has gcd h>=2 and contains no pair of consecutive integers, so is also ++-avoiding. Thus only numerical S of multiplicity m>=2 require classification. Write F for its Frobenius number and w_r for the least member of S of residue r mod m, w_0=0. Let

    I={r in Z/mZ : w_r<F}.

This includes 0 and excludes F mod m. Theorem: S is ++-avoiding iff I is an independent set in the cycle of residues mod m (no pair of distinct residues differing by 1 mod m).

Indeed any consecutive pair of members implies by induction that every later integer belongs, so avoidance is equivalent to there being no consecutive pair below F. For any active residue r, its last representative below F lies in the block [F-m+1,F-1] and is in S: it is at least w_r, differing by a nonnegative multiple of m. Since F's residue is absent, any cyclically adjacent active residues have adjacent last representatives in that block. Conversely consecutive integers below F give adjacent active residues. This proves both directions, including the ordinary semigroup F=m-1.

In particular the entire class has the following explicit Apéry parametrization:

1. Choose m>=2 and F>=m-1, with F not divisible by m.
2. Choose any independent set I in the cycle Z/mZ that contains 0 and excludes F mod m.
3. Put w_0=0. For r not in I, let w_r be the smallest integer >F congruent to r mod m. For each nonzero r in I choose any w_r congruent to r mod m in [m+1,F-1].
4. Keep exactly the tuples satisfying the finite integer inequalities

       w_i+w_j >= w_((i+j) mod m)  for all 0<=i,j<m.

Return S=union_r (w_r+mN). The inequalities are precisely additive closure, since sums have the displayed residue and all later members of a residue are included. Step 3 gives multiplicity m, includes every integer >F, and excludes F, whose residue is inactive and whose threshold is F+m. Thus every retained tuple yields an avoiding numerical semigroup. Conversely any such S gives these unique parameters. This is a finite list of explicit integral polytopes at fixed m,F, rather than a condition requiring testing infinitely many n. It gives a direct enumeration algorithm.

## 2. A more general residue-width upper certificate

We prove a general construction used below. For a finite gap g of a numerical S, choose any q>=2 such that the residue of g is absent from

    R_q(g)={s mod q: s in S, s<g}.

Suppose there is a uniform d with 1+card(R_q(g))<=d, allowing q to depend on g. Then dim_mat(S)<=d. For each gap choose a distinct prime p congruent to 1 mod q (existence outside a finite list follows by the cyclotomic argument in [all-semigroups-agent95.md](all-semigroups-agent95.md)). Lift a primitive q-th root zeta of F_p to a q-th root modulo p^(g+1), possible since p does not divide q and the derivative is a unit. Put r=1+card(R_q(g)) and prescribe a monic degree-d polynomial f modulo p^(g+1) with roots p*zeta^j for 0<=j<r; for example the product of those linear factors times X^(d-r).

Let H(Y)=product_(u in R_q(g))(Y-zeta^u), with coefficients H_j, degree r-1. On the quotient by f mod p^(g+1), the following linear functional is well-defined by evaluation at the prescribed roots:

    ell(t^n)=sum_(j=0..r-1) H_j (p*zeta^j)^n = p^n H(zeta^n).

For n in S with n<g, H(zeta^n)=0 mod p^(g+1); for n in S with n>g the factor p^n vanishes modulo p^(g+1). For n=g the factor H(zeta^g) is a unit (different residue), so ell(t^g) is nonzero mod p^(g+1). Therefore this polynomial locally separates the gap from the span of every S-power. CRT combines all the polynomial prescriptions at the distinct primes into one monic integral degree-d polynomial f. In R=Z[X]/(f), with t=X mod f and N the product of those prime powers, the unital subring L=span_Z{t^s:s in S}+NR is full rank and excludes every gap by its corresponding functional. Multiplication by t in a Z-basis of L realizes S.

In particular q=m always works, since earlier S-elements in the gap's residue would reach it by adding m. Taking I as in Section 1 (not necessarily independent), this proves the useful general bound dim_mat(S)<=1+card(I). The construction may use q=m for some gaps and a much smaller modulus for others, avoiding the uniform-residue-width bottleneck. All conditions and constructions are effective. An equivalent single-prime version for one q can use the consecutive Fourier rows 0,...,d-1 and the same interpolation polynomial for each gap.

## 3. Sharp largest matricial dimension for fixed multiplicity

Theorem: among ++-avoiding numerical semigroups of multiplicity m>=3, the maximum matricial dimension is ceil(m/2); for m=2 it is two.

For m=2k+1, an independent set of the cycle has size at most k, so the residue-width bound gives dimension <=k+1. For m=2k with k>=2, if card(I)<=k-1, that bound gives dimension <=k. The only other possibility is card(I)=k. A maximum independent set of an even cycle is one of its two alternating parity classes (between any consecutive selected residues there must be exactly one unselected residue), and 0 is selected, so all active residues are even. For any even gap g, q=m sees at most k-1 prior active residues, because g's own even residue is absent. For an odd gap use q=2, since all earlier S-elements are even, giving one prior residue. The mixed-modulus construction with d=k now covers every gap. This proves the upper. For m=2 the general multiplicity upper and scalar lower give dimension two.

For sharpness let m=2k>=4. Take F=2m-2 and

    S={0} union {m,m+2,...,2m-4} union {2m-1,2m,...}.

It is a semigroup: sums of two nonzero smalls exceed F. Its smalls are nonadjacent, so it avoids ++-. In S/2 the consecutive elements k,k+1,...,2k-2 are followed by gap 2k-1. Thus the dimension of S/2 and hence of S is at least k, by Cayley–Hamilton and S(A^2)=S(A)/2.

For m=2k+1>=3 let F=2m+2 and

    S={0,m} union {m+3,m+5,...,2m} union {2m+3,2m+4,...}.

The only sum of two positive smalls not exceeding F is m+m=2m, which is included. All smalls are nonadjacent. In S/2 the k consecutive integers (m+3)/2,...,m precede gap m+1, so dimension >=k+1. This meets the upper in every odd multiplicity.

The exact parameterization answers the source question, and the sharp dimensional extremum supplies a quantitative consequence that was not asked. The residue-width construction and extremal proof do not rely on the general first-order decision theorem. Bounded priority search on 11 December 2026 found no earlier solution; independent reviews and external-priority decision pending. No separate original count for the sharp-bound companion.
