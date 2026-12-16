# Infinitely many rank-two independence polytopes with non-real-rooted h*

Agent112, 2026-12-10. New companion theorem, author-level pending independent review. This argument uses neither the rank-two base-polytope coefficient theorem nor the finite exterior-count certificate.

## Theorem

For every sufficiently large integer N, the rank-two matroid independence polytope with three parallel classes of sizes (3,N,N+29) has a non-real-rooted Ehrhart h-star polynomial. In particular there are infinitely many counterexamples among full-dimensional integral polymatroids, all of rank two. This establishes existence of an eventual threshold, not its smallest value.

## Interior enumeration and scaling

Let n=2N+32. As in the original dossier, the polytope consists of nonnegative coordinates, each class sum at most one, and total sum at most two. The integer-valued submodular rank is min(2,number of classes met). It is full-dimensional (choose all coordinates strictly positive and small) and integral (matroid independence polytope theorem, or the elementary fractional-coordinate perturbation in the original manuscript).

Let I(t) count the integral points in the interior of tP. For positive t all the displayed inequalities are strict precisely on the interior, since a full-dimensional polytope with these inequalities has a point where all are strict. Interior lattice points therefore have each coordinate at least one, each class sum at most t-1, and total sum at most 2t-1. The minimum positive t for which an interior lattice point exists is q=N+30: the vector of all ones first satisfies the largest class cap at t=q; it also satisfies the total cap then. Ehrhart reciprocity implies that d=deg H=n+1-q=N+3, where H is the h-star polynomial, and
```
sum_{j>=0} I(q+j) z^j = R_N(z)/(1-z)^(n+1),
R_N(z)=z^d H(1/z).
```
Indeed the interior series is z^(n+1)H(1/z)/(1-z)^(n+1); its first nonzero term has degree n+1-d. These are standard Ehrhart series and reciprocity identities.

Subtract one from every coordinate of an interior lattice point at t=q+j. Let u be the remaining sum in the N-class and v the remaining sum in the (N+29)-class. Then
```
0<=u<=29+j,  0<=v<=j,
0<= remaining sum in the 3-class <=N+26+j,
total remaining sum <=T=27+2j.
```
For fixed j and N tending to infinity the 3-class cap is eventually irrelevant. The number of choices in the other two classes is
```
binom(N+u-1,u) binom(N+29+v-1,v).
```
For fixed u,v this is asymptotic to N^(u+v)/(u!v!). Terms with u+v<T have strictly lower powers of N (the remaining 3-class count is bounded for fixed j). At u+v=T the 3-class sum must be zero. Precisely the pairs
```
u=27+j+i, v=j-i, 0<=i<=min(2,j)
```
occur. Consequently
```
lim_{N->infty} I(q+j)/N^(27+2j)
  = sum_{i=0}^{min(2,j)} 1/[(27+j+i)! (j-i)!].
```
Write R_{N,j} for the coefficient of z^j in R_N. The interior series identity gives
```
R_{N,j} = sum_{l=0}^j (-1)^l binom(n+1,l) I(q+j-l).
```
For fixed j and l>=1 each summand is O(N^l N^(27+2j-2l))=O(N^(27+2j-l)). Thus the same coefficientwise limit holds for R_{N,j}.

Define the normalized polynomial and entire candidate limit by
```
F_N(z)=27! N^(-27) R_N(z/N^2),
F(z)=sum_{j>=0} c_j z^j,
c_j=27! sum_{i=0}^{min(2,j)} 1/[(27+j+i)! (j-i)!].
```
In particular c_0=1.

## Uniform convergence, including the first two derivatives

Coefficientwise convergence alone would not justify evaluation of the infinite limit. The following explicit majorant does. Ehrhart nonnegativity and the interior series identity give 0<=R_{N,j}<=I(q+j). For N>=32 and 0<=j<=N+3, we have N+u-1<=3N, N+29+v-1<=3N, and T<=4N. Hence the above two binomials are bounded by (3N)^(u+v)/(u!v!). Put h=T-u-v. Ignoring the 3-class cap gives at most binom(h+3,3)<=(T+3)^3 choices for that class. Sum over all u,v with u+v=T-h, enlarging the summation ranges if necessary. Using the binomial theorem and T!/(T-h)!<=T^h,
```
I(q+j)/N^T
 <= (T+3)^3 sum_{h=0}^T 6^(T-h) N^(-h)/(T-h)!
 <= (T+3)^3 /T! sum_{h=0}^T 6^(T-h) (T/N)^h
 <= (T+3)^3 (T+1) 6^T/T!.
```
For j>d define R_{N,j}=0. Thus the coefficients of F_N are dominated by 27! times the last displayed majorant for all j and all N>=32. On any disk |z|<=M, multiplication by M^j and by j^2 still gives a summable majorant by the ratio test (T=27+2j). The Weierstrass M-test and coefficientwise convergence prove uniform convergence on compact subsets, also for the first two derivatives (or directly for zF_N' and z^2F_N''). The limit is entire.

## Exact negative Laguerre sign

Take z=-292. Let S_k be the sum through j=50 of c_j z^j weighted respectively by 1,j,j(j-1) for k=0,1,2. The exact denominator D=79!*50! clears all summands. The accompanying Lean file checks the divisions and these strict rational inequalities by the kernel:
```
S_0 > 38/10^10,
-2/10^7 < S_1 < 2/10^7,
S_2 > 57/10^6.
```
For each i=0,1,2 and j>=51 the ratio of successive absolute summands without weights is 292/[(28+j+i)(j+1-i)]<=292/(79*50). With j^2 weights the ratio is at most that times (52/51)^2<1/2. All three weights are bounded by j^2. The absolute omitted tail for each of the three quantities is thus at most
```
2*51^2*292^51*c_51 < 10^(-20).
```
The last strict inequality is independently checked with exact denominator 80!*51!. Therefore
```
F(z)>3*10^(-9), |zF'(z)|<3*10^(-7),
z^2F''(z)>5*10^(-5).
```
Since 9<15, these imply (zF'(z))^2-F(z)z^2F''(z)<0. Approximate values for orientation (not used as evidence) are 3.816678108e-9, -1.544307641e-7, 5.723654379e-5, respectively.

The same strict sign holds for F_N for all sufficiently large N by the established convergence of the three quantities. For a real-rooted nonconstant real polynomial f, away from its roots,
```
(f')^2-f f'' = f^2 sum_r 1/(z-r)^2 >=0
```
where roots are counted with multiplicity; by continuity the inequality holds at roots too. Since scaling the variable by a positive real and multiplying by a positive real preserve real-rootedness, F_N and hence R_N cannot be real-rooted. Reversal preserves real-rootedness here because H(0)=1 and its leading coefficient is positive. This proves the theorem.

## Reproduction and scope

- [Lean](../sims/PolymatroidLimit112.lean), blob 37c5e92ac21ff081e9314e2c9cca1d38775b6e4a, Lean 4.36.0-rc2 b35cb10c: six named declarations, all axiom-free; arithmetic decided by the kernel. The coefficient asymptotics, convergence and Laguerre implication are proved analytically above, not formalized in Lean.
- [Independent Python](../sims/polymatroid_interior112.py), blob f6593b3caaa082a415fd73fd9701ad6444d52b49, exact rational certificate and separate original finite-case interior count. Both pass.
- The approach is inspired by the documented rank-two base-polytope work of Fu (arXiv:2609.37439), but the interior count and limiting proof are directly for the full-dimensional independence polytopes. Novelty of this companion requires external priority review; no new original-problem count is claimed.
