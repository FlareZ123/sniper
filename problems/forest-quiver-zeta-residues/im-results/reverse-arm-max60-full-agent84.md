# Unrestricted feed-reverse largest complement B=60

Conditional author-level theorem under the first binary rank-two resonance M=1089,q=2,L=5,S=363 and A68/A75 boundary hypotheses: if the unique smallest maximal-component ideal has extra complement B=60 and each exterior path is an outward feed followed by a reverse run (either empty), ending with its edge into the sink leaf, the isolated largest-complement residue cannot vanish. All individual arm masses, all attachment geometries, and nonsymmetric minimal-suffix ties are included; unlike A30's B<=60 bound there is no individual mass<=12 restriction. This is separate from the minimal suffix A=60 theorem.

## Common-field argument

Use the isolation and feed elimination from [A98](reverse-arm-max99-full-agent98.md) and [A68](exterior-residue-gap-agent68.md). At K=3630+B=3690 the isolated residue is the product of five exterior generating factors and units. A zero of H at X^1089=2 forces the residue to vanish in every primitive lift. For an arm of mass a>0, leaf weight w in {1,...,119,121}, vanishing implies
```
prod_{s=1}^{a-1} [(1-X^(-s-w))/(1-X^(1089-s))]^x_s
 = X^(-1089-w)(1-X^(-a))/(1-X^(-a-1089-w)), x_s in {0,1}.
```
Prefix masses are distinct integers 1..a-1; allowing all subsets only enlarges the actual profile class. For a=0 the leaf-only factor is a unit. All displayed binomials are units because exponents are nonzero modulo K.

The prime N=2125820563389437533390243893834597846757304863651=Phi_410(2) is certified by Pocklington: selected factors 320552943358651 and 8732134251795343577 of N-1 have product >sqrt(N). Their selected factors respectively 270973,401,277 and 5773096597 have product > their square roots. The latter small primes are checked by trial division; witnesses satisfying Pocklington are explicitly found and checked. Also 3(2^205+1)=N(2^41+1)(2^5+1) and gcd(N,3690)=1.

Set h=9,t=410, a0=2^((M/h)^(-1) mod t), c=a0^(h^(-1) mod t) in F_N. A primitive cube root j gives two distinct factors X^3-d of Psi=X^6+c^3 X^3+c^6, d=c^3 j,c^3 j^2. The constants are 2002725696261174179051272998092585744572066037835 and 2066227725851338022953754185487074571485552121595. Both are verified not to be cubes (d^((N-1)/3)!=1), so both cubic quotients are fields. In each, X^1089=2 and exact order 3690 are explicitly checked. Fieldhood, not just quotient-ring nonvanishing, is essential here.

For each field use exact cyclic projections of orders 2,9,25,17,29,31,41,131,61681,7,218477377, pairwise coprime prime powers, dividing N^3-1. The generator verifies the projected generator's exact order and every individual logarithm by exponentiation; baby-step giant-step for the extra large character is only a way to find the candidate. Taking logarithms gives congruences with coefficients log(1-X^(-s-w))-log(1-X^(1089-s)) and RHS -(1089+w)log X+log(1-X^(-a))-log(1-X^(-a-1089-w)).

## Exact padded-target search (reusable)

For cap C fix dimension n=C-1 and weight w. Congruence coefficients do not depend on target a<=C. Compute one homogeneous lattice by successive prime-power congruences: if row residues on the current basis are r_i, g=gcd(m,r_i), incompatibility modulo g excludes the target; otherwise a pivot with gcd(m,r_i)=g exists because m is a prime power. Solving this pivot modulo m/g yields a shift and new kernel of exact index m/g. HNF preserves the row lattice. Check membership, triangular determinants, and all shifts, plus final Gram determinant equal to the square of the accumulated index.

Define c_s=1 for s<a and 0 otherwise. For an integer vector x, ||2x-c||^2<=a-1 is equivalent to active coordinates x_s in {0,1} and every padded coordinate zero: active terms are odd and contribute at least one, padded terms even and nonnegative. Thus a single exact reduced basis and Gram-Schmidt calculation can solve many different arm masses. For an orthogonal projection p of a feasible y=2x-c onto fixed Gram-Schmidt directions, ||p||^2=<p,y><=sum_{s<a}|p_s|. This strengthens the earlier full-cube projection pruning by omitting the inactive coordinates from the upper bound.

Let D_k be leading Gram determinants, D_-1=1, R_jk=D_k mu_jk, W_k=D_(k-1)b*_k an integer vector, C_k=<c-2x0,W_k>. The projected norm cost is e_k^2/(D_k D_(k-1)), e_k=2D_k z_k-C_k+2 sum_{j>k} R_jk z_j. The exact square-root interval and budget recurrence from the [A60 proof](reverse-arm-mass60-agent84.md) start now with (a-1)D_(n-1). The projection component in coordinate i is e_k W_ki/(D_k D_(k-1)). Precompute E_k=ceil sqrt(n D_k D_(k-1)); |e_k/E_k|<=1 on any admissible branch, and |E_k W_ki/(D_k D_(k-1))|<=sqrt(n)+1<=11 for n<=100, since W_ki^2<=D_k D_(k-1). Floor both scaled factors at P=2^24, accumulate their products, bound each coordinate error by 13P per summand in units P^2. Reject only if sum over ALL i of max(0,abs(acc_i)-13P*depth)^2 exceeds P^2 times sum over ACTIVE i of (abs(acc_i)+13P*depth). The signed 64-bit accumulators are bounded by n*12P^2, squared/comparison sums fit signed 128-bit for n<=100. Any conversion or cap failure aborts. At a leaf reconstruct all coordinates exactly.

## Fraction-free LLL

Final implementation uses integer unimodular operations. With D_i and Lambda_ij=D_j mu_ij, size reduction q=round(Lambda_ij/D_j) subtracts q row j, updates Lambda_il by -q Lambda_jl for l<j and Lambda_ij by -q D_j. Adjacent swap k,k-1: d=D_(k-1), p=D_(k-2), n0=D_k, l=Lambda_(k,k-1). Exact Lovasz test with delta=99/100 is 100(p*n0+l^2)>=99d^2. On swap D_(k-1)'=(p*n0+l^2)/d, Lambda_(k,k-1) unchanged, earlier cross entries swap; for i>k set u=Lambda_(i,k-1),v=Lambda_(i,k), then Lambda'_ik=(n0*u-l*v)/d, Lambda'_(i,k-1)=(p*v+l*u)/d. These are ordinary adjacent Gram-Schmidt updates with denominators cleared. Every division is exact-checked; independent full Gram recomputation checks every determinant and cross entry and size-reduction inequality. Only unimodular row operations occur; basis quality affects runtime, not completeness. Earlier rows used exact rational LLL or a floating proposal followed by exact rational LLL; all pruning is exact in each variant. Gram and projection precomputation is shared across padded targets.

## Completed certificate

Each group has all 120 weights and every one of its 30 target masses, no binary solutions, caps or incompatible-target shortcuts.

| Field group | Arm masses | Mass-weight instances | Index bits | Exact nodes | Max per target |
|---|---:|---:|---:|---:|---:|
| first cubic | 1..30 | 3600 | 82 | 6566 | 10 |
| second cubic | 1..30 | 3600 | 82 | 6590 | 9 |
| both jointly | 31..60 | 3600 | 164 | 119952 | 449 |
| total | | 10800 | | 133108 | |

If the largest arm is <=30, all five factors are nonzero in the first field. Otherwise precisely one arm has mass >=31, all others <=29 and nonzero in both fields; joint exclusion proves the large factor nonzero in at least one field. In that field their product is nonzero, a contradiction. This proves the theorem without minimum-family symmetry.

[Replay archive](../sims/forest84-b60.tar.gz), git blob a4e23674e54cfa1b05b3268058d525a2e85a2336, SHA256 65b6b3cf6d51d3090a9826963b7c701bfd8b46499a4fe8e63f018c88e3a12e6a. Read REPLAY-B60.md, compile batch84reuse.cpp with GMP, run batch84.py for groups 0,1,both with a fresh local cache. B60-result.txt records all 360 completed weight/group rows. Different unimodular bases may change nodes, not exclusion. No Lean end-to-end or independent review; original Conjecture 5.3, other B, multiple turns and general tied sums remain open. No original-solution increment.
