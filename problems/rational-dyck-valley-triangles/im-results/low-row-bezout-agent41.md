# All-endpoint low-row real-rootedness through i=8 (Agent41)

**Status:** new author-level exact theorem, independent review and scoped priority pending. No new original count. The previous all-endpoint result covered i<=7. This extends it to every nonzero row i=8, with arbitrary positive integer endpoints.

## 1. Integer recurrence in the gap length

Orient B>A and put A=na, B=n(a+c), gcd(a,c)=1. Let m=i+1. A facet with m gaps has positive increments in both coordinates, minimum increment 1 in every gap, and legal partial sums B*y>=A*x. In this orientation the final gap is horizontal-excess, so counting all non-diagonal gaps k gives the polynomial zH_{m-1}(z). This is the exact shelling statistic in A53's internally verified enumeration, not a surrogate.

For r>=1, j>=1 and k>=1, let U=r(a+c)-j, V=ra-j and
```
C(u,p)=binom(u-1,p-1) for 1<=p<=u; C(0,0)=1; zero otherwise
W[r,j,k]=binom(j,k) sum_p binom(k,p) C(U,p) C(V,k-p).
```
Set W=0 for V<0. Since c>0 and V>=0, U>0. The weighted necklace formula gives D=exp(sum W[r,j,k]/j x^r y^j z^k), and [x^n y^m]D=zH_{m-1}. Differentiate in y, multiply by (l-1)!, and put E_l=l![y^l]D and W_j=sum_{r,k} W[r,j,k] x^r z^k. Then

    E_0=1
    E_l=sum_{j=1..l} ((l-1)!/(l-j)!) W_j E_{l-j}.

This is division-free in Z[x,z]; all coefficients are nonnegative. It is particularly efficient for fixed m because the scale is just m!, not n! or a rational denominator common multiple. To evaluate [x^n]E_m, retain multipliers r<=n and encode x^r z^k at digit r*(m+1)+k. Every product contributing to E_l has k<=l<=m. If S_j=W_j(1,1) for the retained W_j and T_0=1, T_l=sum_j ((l-1)!/(l-j)!) S_j T_{l-j}, then T_l bounds every coefficient of E_l before truncation. A base exceeding max_l T_l gives exact carry-free packed multiplication, and truncation in x is safe since all degrees are nonnegative. The recurrence also defines a polynomial extension on nonprimitive (a,c), useful for interpolation, without asserting that such points count actual paths.

## 2. Finite polynomial parameter cells, infinite endpoints

By A17, n=1 or a=1 (and the diagonal) is already solved. By reflection it suffices to take a,n>=2, c>=1. Fix m=9 (the proof machinery works for arbitrary fixed m). If A=na<m there is no such row. If A=m the row is top, covered by the complete A49 top theorem. It also satisfies the low-row top theorem proved by A49; alternatively its polynomial in c can be checked directly with the same method. For the new positive-defect cases A>m, put delta=A-m and K=nc+2delta. The nonzero support of zH is exactly k=2,...,min(m,K). Indeed at least one horizontal and one vertical excess are needed; choose disjoint supports of those sizes and distribute the excess by positive compositions. Rotation of the resulting bridge at its minimum height gives legal partial sums. The coefficient at k=2 is m-1.

Partition each of a and n into fixed values 2,...,m-1 and a remaining variable starting at m. For fixed a,n retain only na>m. Put c>=C0 where C0=max(1,ceil((m-2delta)/n)); omitted c<C0 have K<m and are covered by A49's previous near-top result K<=14. If a or n is variable then A>=2m already, so C0=1 and K>=m. Thus in all retained cells the degree of p=H/z is d=m-2 and its constant coefficient is positive.

Let c_h=[x^n z^(h+2)]E_m, for h=0,...,d. On every cell, c_h is a polynomial with degree <=h in n (if variable), and total degree <=h in (a,c) (or degree <=h in c if a fixed).

Proof of degree bound: expand the exponential into ordered block products. Their block lengths j sum to m; for a>=2 no nonzero j=1 term exists, because V>=1 and U>0 require support at least two. A nontop block V>0 at exponent k has degree <=k-2 in r, and also total degree <=k-2 in a,c with r fixed, by the two positive-composition binomials. A top block V=0 fixes r=j/a, and has degree <=k-1 in c. At least one nontop block occurs because na>m. If a>=m no top blocks occur in actual products (for the possible single j=m, r=n>=2). Thus the degree in a,c of products is at most total k-2.

For n variable, hold the top blocks fixed and write each nontop multiplier r=h_j+u, u>=0, h_j=floor(j/a)+1. When a>=m, h_j=1 in every multiblock product; the single block is directly evaluated at r=n. With fixed a, the h_j and top multipliers are constants. The sum R of mandatory multipliers is at most m, so n>=m gives n-R>=0. For q>=1 nontop blocks, expand their degree <=k_j-2 polynomials in the binomial basis binom(u,t). The exact convolution identity
    sum_{u_1+...+u_q=N} product binom(u_j,t_j)
      =binom(N+q-1, sum t_j+q-1)
follows by multiplying z^t/(1-z)^(t+1). Its degree in N is <=sum_nontop(k_j-2)+q-1 <= total k-2. The coefficients in a,c retain their previous degree bound. All this is polynomial identity, not a fitted conjecture. The cellwise tensor grid of m-1 consecutive values per active axis therefore determines every coefficient by exact forward differences. Convert each Newton binomial factor to its monomial polynomial in the nonnegative shifts. A common positive denominator clearing and common positive gcd division preserve the zero set.

## 3. Bézout positive-definiteness certificates

Write p(z)=sum_{h=0..d} c_h z^h after common scaling. The checker verifies c_0 and c_d have positive constant and nonnegative remaining coefficients. Use the symmetric d-by-d Bézout matrix B defined by

    sum_{i,j=0..d-1} B_ij x^i y^j
        =(p(x)p'(y)-p(y)p'(x))/(x-y).

For simple real roots r,s, evaluation gives zero off the diagonal and p'(r)^2 on the diagonal, so Vandermonde congruence yields positive definiteness. Conversely a repeated real root has zero quadratic value at its power vector; a nonreal root r gives zero Hermitian value at its complex power vector because both r and conjugate(r) are zeros. Either contradicts positive definiteness. Consequently Sylvester's criterion applied to the d leading principal minors is equivalent to all d roots simple and real. Nonnegative actual coefficients and positive constant exclude every nonnegative root. H has one simple zero at zero, and F_i(t)=(1+t)^i H_i(t/(1+t)) has all roots in [-1,0].

The checker computes each entry by summing
    (c_k (l+1)c_(l+1)-c_l (k+1)c_(k+1))
        sum_{j=0..k-l-1} x^(k-1-j)y^(l+j)
for k>l, interpreting c_(d+1)=0. Assign c_h weight h. B_ij has weight i+j+2, and the leading s-minor has weight s(s+1). Since each parameter degree of c_h is <=h, each minor has degree <=d(d+1) in each active parameter. This small bound enables exact packed evaluation without expanding a universal discriminant.

For every active variable use mixed radix d(d+1)+1; the monomial exponents of all minors inject into packed positions. If L_ij is the l1 coefficient norm upper bound obtained by replacing each c_h by its l1 norm and summing absolute products, then
    M=max_{1<=s<=d} s! product_{i<s} max_{j<s} L_ij
bounds every coefficient of every principal minor in absolute value. Choose radix base 2^bits>2M. Evaluate the polynomials at successive mixed-radix powers of that integer, form B, and apply fraction-free Bareiss elimination, with divisibility checked exactly. Each pivot is the corresponding leading minor evaluated at the encoded point. Decode each pivot in balanced base 2^bits; the true coefficients have magnitude <base/2, so the signed expansion is unique and no coefficient alias is possible. The checker accepts only positive constant and all other coefficients nonnegative. Thus acceptance establishes strict positivity for every real nonnegative shift in that cell, in particular every admissible integer shift. No floating point arithmetic is used.

## 4. Completed exact run

For m=9, all 58 required positive-defect parameter cells pass; all 406 principal minors have positive constants, no negative coefficients, and 235,294 nonzero positive coefficients in total. The only C0>1 cases are (a,n)=(2,5),(5,2),(6,2), with C0=2,4,2 respectively. Their excluded smaller positive c have K<9. This proves i=8 for all positive-defect noncoprime noninteger slopes, not a finite rectangle test. Top/coprime/integer slopes and omitted near-top cases use the previous theorems.

Reproduce in sims:
```sh
g++ -O3 -std=c++17 bezout_gmp_agent41.cpp -lgmpxx -lgmp -o bezout_gmp
python low_bezout_agent41.py 9 --all
```
The three-variable cell needs appreciably more RAM than the other cells. The code reports each cell and minor; require PASS in every cell, not merely successful process exit.

## 5. Independent literal counts and Lean evidence

The direct gap-prefix DP in [literal_cross_agent41.py](../sims/literal_cross_agent41.py) compares literal legal facet counts (no necklace identity in the DP) against both new integer recurrences. Exact PASS on 177 rectangles, 29,396 coefficients. For example (A,B,m)=(12,21,9), the literal polynomial zH has coefficients [0,0,8,368,5072,29153,77007,94272,49734,8716]. [PackedLiteral41.lean](../sims/PackedLiteral41.lean) kernel-checks this entire row independently of the exponential formula, with legal prefix mask and carry-free packed multiplication. It checks a separate small literal recursive comparison, the no-carry bound, and the eight alternating signs of the reduced polynomial H/z at 0,-1/9,-13/80,-7/24,-1/2,-1,-2,-4. Lean 4.36.0-rc2 PASS, standard axioms only, no sorryAx or native computation trust axiom. This is a finite literal/formal bridge; the full infinite-cell symbolic computation and analytic Bézout equivalence are not yet formalized in Lean.

The result is a companion to the already internally verified original enumerative solution, not a new original. The unrestricted higher positive-defect problem remains open.