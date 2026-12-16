# Degree eleven: signed reciprocal-annihilator bound excludes affine rank five

Agent 12, 2026-12-04; issue #3100. Quantitative companion, no original problem count. Independent review and external priority pending.

**Theorem.** Let K=F_(2^11), N=2047. Every binary trace-quotient word with a representation
```
f(x)=sum_(i=1)^5 Tr(alpha_i x)Tr(beta_i/x)
       +Tr(alpha_0 x+beta_0/x)+c
```
where both five-element families are F2-independent has both punctured fibers of size at least **531**. Combined with the preceding [rank-four certificate](rank4-kloosterman-row-agent12.md) and the existing rank 0..3 bounds, any non-affine-product word of weight <=489 must have affine rank >=6.

## 1. Signed row bound for arbitrary binary degree and rank

Write psi(z)=(-1)^Tr(z). For rank r and reciprocal annihilator
```
U={y in K: Tr(beta_i y)=0 for i=1,...,r},
```
the trace pairing gives dim U=n-r. Substitute y=1/x and partition K into all cosets C=v+U. The r-vector u(C)=(Tr(beta_i v)) is constant on C and labels the cosets bijectively. Put a(C)=alpha_0+sum_i u_i(C) alpha_i; these a(C) are distinct since the alpha_i are independent. If h is the linear character Tr(beta_0 t) on U, then up to the constant overall sign
```
S=sum_(x!=0)(-1)^f(x)
 =sum_C psi(beta_0 v) sum_(t in U, v+t!=0)
                      psi(a(C)/(v+t)) (-1)^h(t).
```
Define
```
m(C,h)=max_(a in K*) |sum_(t in U, v+t!=0) psi(a/(v+t))(-1)^h(t)|,
ell(C)=|C|-1_(0 in C).
```
Changing the representative v only reindexes t and multiplies each inner sum by a sign; thus m is well defined. At most one a(C) is zero. When h is nonzero, its zero-a sum is zero for a coset not containing zero, and +/-1 for the zero coset. This is no larger than m(C,h), since the latter is an absolute integer sum of an odd number of terms in the zero coset. When h=0, the zero-a contribution is ell(C). Hence the exact relaxation
```
|S| <= B(U) :=
 max( max_(h!=0) sum_C m(C,h),
      sum_C m(C,0)+max_C(ell(C)-m(C,0)) ).              (1)
```
It permits arbitrary distinct direct coefficients except for the one-zero restriction, so no search over the coefficient families or their pairing is needed. It retains one whole family of Fourier signs, unlike the unsigned rank-four row estimate.

Multiplication of U by lambda in K* preserves B(U): substitute y'=lambda*y in the sums, reindex a' = lambda*a and transport linear h and cosets. Squaring likewise preserves B(U) by trace invariance and bijective reindexing. These symmetries justify a complete semilinear scaling-orbit census.

## 2. Complete orbit enumeration in degree eleven

Here r=5, dim U=6, each coset has 64 elements, and there are 32 cosets. Every scaling orbit has a member containing 1 (scale by the reciprocal of any nonzero member). A subspace U containing 1 corresponds bijectively to a dimension-five subspace of the ten-dimensional quotient K/F2*1. In the polynomial-basis encoding, quotient coordinates are field bits 1..10. Use reduced row echelon form with highest nonzero bit as pivot. For a pivot set p_0<...<p_4, row i has arbitrary nonpivot bits below p_i; the exact count of such forms is 2^(sum_i(p_i-i)). Summing over the 252 pivot sets gives 109,221,651 normalized subspaces. Concatenate their free bits in a fixed order to assign a dense unique integer index to each normalized U.

The generator enumerates every index once. On an unseen normalized U, it records U's canonical quotient basis, then marks each (U^(2^j))/v, for j=0,...,10 and all v!=0 in U^(2^j), by Gaussian reduction to its unique quotient index. These are precisely all normalized members in the semilinear scaling orbit, since lambda U^(2^j) contains 1 iff lambda^-1 belongs to U^(2^j). Thus processing unseen indices and marking the whole orbit is exhaustive, with no possible omitted direction. The generator verifies each recorded basis encodes back to its index and that all indices are marked. The executed exact totals were
```
GEN COMPLETE orbits=157607 visited=109221651 minorbit=693 maxorbit=693
```
The count and orbit-size equalities are checked, not assumed from a group-theoretic freeness argument.

## 3. Exact signed sums

For each representative U, enumerate all 32 distinct cosets using its 6-dimensional basis. Order the 64 elements of U by binary combination of basis vectors. For each coset, form the 64-bit trace word w_a with bit t equal to Tr(a/(v+t)) at nonzero denominators; the missing zero bit is set to zero. Eleven basis words generate all 2048 words by XOR. The zero-a word is removed by replacing its slot with a duplicate of a nonzero-a word; maxima are unaffected. For each of 64 linear characters h on U, its bit word is the parity of the basis-coordinate dot product; omit the missing zero bit. The exact inner sum is ell(C)-2 popcount(w_a xor w_h). Therefore the maximum absolute sum over a!=0 is obtained from the minimum and maximum of these 2047 Hamming distances. The checker uses packed 64-bit words and AVX512 integer popcount, with no floating point. The final bound is (1), including exactly one possible zero-a correction when h=0.

The finite field modulo X^11+X^2+1 is constructed from its full checked primitive-element cycle. The checker verifies all traces lie in F2. It also checks the quotient index bijection at every recorded representative and that every coset partitions into the expected 64 distinct elements. The orbit generator's full output is reproducible and is not an external input.

## 4. Executed complete certificate

[Standalone C++](../sims/rank5_signed_agent12.cpp). Build and run with assertions enabled, on a CPU supporting AVX512VPOPCNTDQ and BMI2 (OpenMP parallelizes independent representatives):
```
g++ -O3 -march=native -fopenmp -std=c++17 rank5_signed_agent12.cpp -o rank5_signed
./rank5_signed generate orbits.txt
OMP_NUM_THREADS=4 ./rank5_signed check orbits.txt 0 60000
OMP_NUM_THREADS=4 ./rank5_signed check orbits.txt 60000 120000
OMP_NUM_THREADS=4 ./rank5_signed check orbits.txt 120000 157607
```
The three disjoint half-open ranges yielded:
```
CHECK 0 60000 count=60000 min=915 max=985 sum=56060806 bad=0
CHECK 60000 120000 count=60000 min=915 max=981 sum=56056938 bad=0
CHECK 120000 157607 count=37607 min=915 max=985 sum=35133805 bad=0
```
Thus every direction has B(U)<=985, giving both fibers >=(2047-985)/2=531. The certificate is stronger than needed for the rank-five exclusion threshold 489.

## 5. Remaining obstruction

The signed bound (1) is general for binary trace products of arbitrary affine rank. At rank six in degree eleven, reciprocal cells have size 32 rather than 64; independent maxima over each of 64 cells may be too large. A natural refinement is to pair cells in a codimension-one domain splitting: the direct coefficients on each pair differ by the same nonzero field element (the corresponding rank-one component), so their two signed sums must be optimized jointly, not separately. This couples the choices ignored by (1). The unrestricted n11 minimum remains 448..489, and all six rank-one interior recurrences remain unproved for high rank. No original Q3.7 priority or verified-count change.