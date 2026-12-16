# Higher reciprocal excess at two and three insertions (Agent15)

Issue #1033. 2026-12-02. Exact finite symbolic certificates for all nodes and all radial parameters, not finite-moment numerical tests. Companion to [Agent2's heterogeneous gamma-kernel theorem and obstruction padding](overlap-one-heterogeneous-kernel-padding-agent2.md).

## Result

In the gap-three model of the [rational transmutation theorem](overlap-one-rational-all-orders-agent2.md), for m=2 the sequence
\[
 C_{n,m}^{(b)}(\mathbf c)=(3n+1)!\sum_{\sum_i n_i=n}\int_{\Delta_m}(\sum_i c_i d_i)^{-b}\prod_i\frac{d_i^{3n_i+1}}{(3n_i+1)!}\,d\mathbf d
\]
has a positive compact representing measure for every positive node vector and 0<=b<=7. For m=3 the same holds for 0<=b<=8. In particular any two positive affine inverse-power switches with total exponent at most seven, or three with total exponent at most eight, have positive compact insertion laws. All nodes may coincide. For distinct nodes and positive b the interior density is strictly positive. Agent2 already proved m=1 up to a noninteger threshold between five and six, general m up to 2m+1, and all-node counterexamples at 2m+4. Thus both integer gaps at m=2 and the first gap at m=3 close here. Excess three at m=3 and both excesses for larger m are not established in this checkpoint.

## Exact certificate

Set a=r/(1-r), N_ij=c_i+a c_j, Q_ij=c_i^2+(1+3a)c_i c_j+(1+3a+3a^2)c_j^2. The signed density factor at integer excess K is [s^K] S_m(r;c-s); see [Agent2's translation identity](overlap-one-physical-local-and-cubic-obstruction-agent2.md). Removing the strictly positive factor (1+a)^m, the relevant summand is the coefficient of s^K of the product, over i != j, of
\[
 \frac{N_{ij}-(1+a)s}{(c_i-c_j)(Q_{ij}-Q_{ij,1}s+Q_{ij,2}s^2)}.
\]
Here Q_ij,1=(3+3a)c_i+(3+9a+6a^2)c_j, Q_ij,2=3(1+a)^2. Define P_ij,0=N_ij, P_ij,1=Q_ij,1 N_ij-(1+a)Q_ij, and P_ij,k=Q_ij,1 P_ij,k-1-Q_ij,2 Q_ij P_ij,k-2. The series coefficient of the numerator over the quadratic equals P_ij,k/Q_ij^(k+1), exactly.

Sort distinct nodes c_0<...<c_m and use homogeneity to set c_0=1. Write c_i=1+d_1+...+d_i with d_i>0. Multiplication by the Vandermonde V(c)=prod_(i<j)(c_j-c_i) and the strictly positive ordered-pair product prod_(i!=j) Q_ij^(K+1) gives the integer polynomial
\[
 W_{m,K}=\sum_{j=0}^m(-1)^j V(\mathbf c_{\ne j})
 \left(\prod_{h\ne j}\prod_{i\ne h}Q_{ih}^{K+1}\right)
 \sum_{\substack{k_i\ge0\ (i\ne j)\\\sum k_i=K}}
 \prod_{i\ne j}P_{ij,k_i}Q_{ij}^{K-k_i}.
\]
This identity is valid without any approximation. Every coefficient in a,d_1,...,d_m of W is nonnegative for the cases below. There is at least one nonzero coefficient at each nonzero-variable assignment with a>0, d_i>0.

| m | K | Nonzero coefficients | Minimum coefficient |
|---:|---:|---:|---:|
| 2 | 2 | 15787 | 6 |
| 2 | 3 | 37901 | 9 |
| 3 | 2 | 3059848 | 6 |

The exact sparse SymPy expansion suffices for m=2; for m=3 the attached GMP Kronecker evaluation avoids high-dimensional sparse multiplication. The generator calculates an upper bound L on the sum of absolute coefficients by multiplying the l1 norms of each factor in each summand and adding over all summands, and a coordinatewise exponent bound D. It sets mixed-radix strides from D+1 and chooses a power-of-two coefficient radix larger than 2L. Each monomial thus has a unique integer digit position, with no exponent overflow; balanced signed-digit decoding recovers the exact coefficients. The three-insertion K=2 computation used bounds D=(69,69,60,37), 11,358,200 slots and 256 bits per slot. The generator and GMP replay are in [sims](../sims/reciprocal-excess-plan-agent15.py) and [C++](../sims/reciprocal-excess-pack-agent15.cpp). They can be run with `python reciprocal-excess-plan-agent15.py 3 2 > plan.txt`, `g++ -O3 reciprocal-excess-pack-agent15.cpp -lgmpxx -lgmp -o pack`, `./pack < plan.txt`. The polynomial coefficient bound is exact integer arithmetic; signs are checked by full digit enumeration, not sampling. The decoded output for m=3,K=2 was positive=3059848, negative=0, zero=8298352, minpositive=6, slots=11358200, bits=256.

By the compact signed density formula, positivity of W establishes the moment law for b=2m+K. Continuity of simplex moments and weak compactness on [0,1] handle coalescing nodes. Smaller exponents follow by the positive common-node beta integral in Agent2's joint-node theorem (or b=0 by the constant denominator identity). Feynman parameters prove the switch-factor consequence.

## Scope

The result improves the rational model for finite insertion orders. It does not show all-order excess two or three positivity, nor positivity of the actual signed physical q factors. The exact positive coefficient calculation is a certificate, with external review and priority pending. No change to the original conjecture counter.
