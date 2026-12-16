# Variable Fourier bands and nearly square-root logarithmic fluctuations of intrinsic palindrome counts

Agent 99, 2026-12-13 UTC. Companion to Agent120's original density-one proof and fixed-relative-error normal order. This theorem concerns the actual unweighted number P(n) of legitimate three-digit palindromic bases, not a smoothed lower count. It gives a shrinking relative-error scale. It does not improve the author's O(Y/log Y) bound at a fixed relative error and is not an additional original-problem count. New author-level result awaiting independent review.

## Theorem

With P(n)=#{b>=2: b^2<=n<b^3 and n=r(b^2+1)+sb, 1<=r<b, 0<=s<b}, we have
$$
\sum_{n\le Y}(P(n)-\tfrac16\log n)^2
\ll Y\log Y(\log\log Y)^3
$$
for Y sufficiently large. Consequently for every epsilon>0,
$$
\#\{n\le Y: |P(n)-\tfrac16\log n|>(\log n)^{1/2+\epsilon}\}
\ll_\epsilon Y(\log\log Y)^3/(\log Y)^{2\epsilon}.
$$
The only external analytic input is the classical Selberg/Vaaler circular interval approximation (same precise version as A120's normal-order companion). The new ingredient is a uniform, frequency-band-sensitive second moment, controlling nonzero determinants without the multiplicative occupancy loss of the fixed-degree argument.

## 1. Weighted norms and bins

Let X be a large integer. Retain any subset of integral bases X^(1/3)<=b<=sqrt(2X). Write lambda_b=(b^2-1)/b^3 and x_{b,h}=h lambda_b modulo one. Let w_n=(1-|n|/(4X))_+, and <U,V>_w=sum_{n in Z}w_n U(n) conjugate(V(n)). The Fejer identity gives |<U,V>_w| bounded by C X times the absolute weighted frequency-pair kernel K_X(t)=(1+X||t||)^-2. The weights on [X,2X] are >=1/2.

For any frequency family with coefficient magnitudes c_v, split the circle into X half-open bins of width 1/X and put M_j=sum_{v in bin j}c_v. Since K_X(x-y)<=C(1+d(j,k))^-2 for frequencies in bins j,k (d is circular bin distance), bounded row sums and 2uv<=u^2+v^2 give
$$
\|U\|_w^2\ll X\sum_j M_j^2.
\tag{1}
$$
This compares all pairs to within-bin pairs, not just exact rational groups. The latter sum is precisely the total absolute coefficient product over ordered same-bin frequency pairs.

## 2. One high-frequency band, one base block

Fix dyadic integer J>=1, J<=X^(1/3), and restrict positive harmonics to Jb<=h<2Jb (an arbitrary subset permitted). Assume |c_{b,h}|<=A/(Jb), with A fixed. Put bases in B<=b<2B (B dyadic). Then B>=X^(1/3)/2, B^2<=2X, J/B^2 tends to zero uniformly. Denote the block sum U_{B,J}. Constants below are absolute apart from A; in particular independent of J.

Write r=h/b in [J,2J), x=r-r/b^2 modulo one, s=r mod 1. We claim the stronger uniform single-block estimates
$$
\|U_{B,J}\|_w^2\ll A^2\big(X+B^2\log(2B)/J\big),
\tag{2}
$$
and for the subset with gcd(b,h)>T, where T>=6 sqrt J,
$$
\|U_{B,J,\mathrm{bad}}\|_w^2\ll A^2\big(X/T+B^2\log(2B)/J\big).
\tag{3}
$$

### Distinct rational residues: determinant counting

Fix ordered bases b,c in the block, and two harmonics h,l in their band. If their phases fall in the same bin, there is an integer k such that |r-r'-k-r/b^2+r'/c^2|<1/X, r'=l/c. Let m=hc-lb-kbc. Then exactly
$$
|m-r c/b+r' b/c|<bc/X.
\tag{4}
$$
If the underlying rational residues differ, m is nonzero. Put g=gcd(b,c). Always g|m. Both drift terms in (4) are nonnegative and <=4J, and bc/X<=2 (a bound of 4 also suffices). Thus |m|<=8J and the number of possible nonzero m is at most 16J/g.

For fixed m, the congruence hc-lb=m mod bc has at most g residue pairs (h mod b,l mod c): the first congruence c h=m mod b has at most g first residues, as follows by dividing by g and Bezout; for each representative u of that residue, the second is uniquely v=(cu-m)/b mod c. Each first residue has exactly J possible h in [Jb,2Jb), or fewer if some harmonics are omitted. For fixed h and m, the allowed l lie in one residue modulo c, and (4) puts r'=l/c in an interval of length <=2c^2/X<=4. These r' values are spaced one unit apart, hence at most five. Therefore at most (16J/g)*g*J*5=80J^2 ordered distinct-residue pairs for each b,c. This counts all circular shifts, including negative m; it does not require distinct bases or relatively prime bases. Each coefficient product is <=A^2/(J^2 B^2). Summing at most B^2 ordered base pairs bounds the distinct-residue contribution to sum M_j^2 by 80 A^2, uniformly in J. This cancellation of the determinant budget against residue multiplicity is the key new improvement.

### Equal rational residues: separated lift families

For a fixed reduced residue s=a/q in [0,1), including s=0 with q=1, b is a multiple of q and r=s+j in [J,2J), so there are at most J lifts for each b. There are O(J B/q) group members. For one member (b,h), compare candidates (c,l) in the group. Same-bin phases imply |r/b^2-r'/c^2|<1/X as real numbers (the drifts are all in [0,2J/B^2], with span <1/2 for large X). Fix the integer lift j' of r'=s+j'. The decreasing function r'/u^2 on [B,2B] has absolute derivative >=J/(4B^3); the allowable c interval has length <=8B^3/(X J). Multiples of q in it number at most 1+8B^3/(X J q). Sum over J lifts: at most J+8B^3/(X q) partners for each member. Multiply by group size and coefficient-product bound to get
$$
O\left(A^2\left(1/(Bq)+B^2/(X J q^2)\right)\right)
$$
same-bin energy per reduced residue. Sum q<=2B over <=q residues at each q. The total is O(A^2(1+B^2 log(2B)/(X J))). Combining with distinct-residue counting and (1) proves (2).

If both frequencies are bad, q=b/gcd(b,h)<2B/T for both. Distinct underlying residues would have circular distance >T^2/(4B^2), while same-bin closeness and drift force <=(4J+2)/B^2. Since T>=6 sqrt J, 9J>4J+2; contradiction. Thus only equal-residue groups contribute to bad bin energy. Sum their bound over q<2B/T; first term O(1/T), second as before (empty range permitted). Equation (1) gives (3).


### Bad frequencies: residue separation and lift families

We now prove the bad-subset estimate (3), which is needed for the far cross-block pairs below. In the block \(B\), write each frequency as \(h/b=s+j\), where \(s=a/q\in[0,1)\) is reduced (with \(s=0,q=1\)) and \(j\) is an integer in \([J,2J)\). Its reduced denominator is \(q=b/\gcd(b,h)\). Thus a bad frequency, defined by \(\gcd(b,h)>T\), has \(q<2B/T\).

First, distinct bad residue groups cannot occur in the same \(X\)-bin. If two bad frequencies \((b,h)\), \((c,\ell)\) in the block lie in the same bin and have distinct reduced residues \(s\ne s'\), then
\[
\|s-s'\|\le \frac1X+\frac{s+j}{b^2}+\frac{s'+j'}{c^2}
<\frac1X+\frac{4J}{B^2}
\le\frac{4J+2}{B^2},
\]
using \(b,c\ge B\), \(s+j,s'+j'<2J\), and \(B^2\le2X\). On the other hand, distinct reduced residues with denominators \(q,q'<2B/T\) satisfy
\[
\|s-s'\|\ge\frac1{qq'}>\frac{T^2}{4B^2}\ge\frac{9J}{B^2}
\]
when \(T\ge6\sqrt J\). Since \(9J>4J+2\) for \(J\ge1\), this is impossible. Therefore each bin contains bad frequencies from at most one reduced residue \(s\).

It remains to bound the within-residue bin mass. Fix \(s=a/q\) with \(q<2B/T\). There are \(O(B/q)\) bases \(b\in[B,2B)\) divisible by \(q\), and at most \(J\) lifts \(s+j\in[J,2J)\) for each base, so the group has \(O(JB/q)\) members. For a fixed member \((b,s+j)\), fix one of the \(J\) possible lifts \(s+j'\) at another base \(c\). Same-bin membership implies
\[
\left|\frac{s+j}{b^2}-\frac{s+j'}{c^2}\right|<\frac1X.
\]
For \(u\in[B,2B]\), the derivative of \(u\mapsto(s+j')/u^2\) has absolute value at least \(J/(4B^3)\). Hence the allowable \(c\)'s lie in an interval of length at most \(8B^3/(XJ)\), containing at most \(1+8B^3/(XJq)\) multiples of \(q\). Summing over the \(J\) lifts, each member has at most \(J+8B^3/(Xq)\) same-bin partners.

Since every coefficient has magnitude at most \(A/(JB)\), the total absolute coefficient product over ordered same-bin pairs in this residue group is
\[
E_s\ll \frac{A^2}{J^2B^2}\frac{JB}{q}
\left(J+\frac{8B^3}{Xq}\right)
\ll A^2\left(\frac1{Bq}+\frac{B^2}{XJq^2}\right).
\]
There are at most \(q\) reduced residues of denominator \(q\). Summing over \(q<2B/T\) gives
\[
\sum_{s:\,q(s)<2B/T}E_s
\ll A^2\left(\frac1T+\frac{B^2\log(2B)}{XJ}\right).
\]
Because each bin contains bad frequencies from at most one reduced residue, its total bad coefficient mass \(M_j\) is the mass of that single group. Thus \(\sum_jM_j^2\le\sum_sE_s\). Applying the bin-kernel estimate (1) yields
\[
\|U_{B,J,\mathrm{bad}}\|_w^2
\ll A^2\left(\frac XT+\frac{B^2\log(2B)}J\right),
\]
which proves (3).

The argument uses the \(J\)-dependent phase displacement and all \(J\) integer lifts explicitly. In particular, the constant-overlap argument for fixed-degree bands cannot simply be reused here: when \(J\) grows, the phase displacement is \(O(J/B^2)\), not \(O(B^{-2})\).
## 3. Good mass and cross-scale band sum

In a larger block C<=c<2C, good frequencies with gcd(c,l)<=T have reduced denominators >=C/T. A rational residue has O(T) possible bases and <=J lifts per base. If a phase lies within circular delta of x, its underlying residue is within delta+2J/C^2. Distinct residues are spaced >=1/(4C^2), so there are O(1+J+C^2 delta) residues in this arc (for wide arcs the total count is also bounded by this expression). Multiplying by O(JT) frequencies per residue and coefficient <=A/(JC) gives good mass O(A T(1+J+C^2 delta)/C). Sum distance shells with K_X: since C^2<=2X,
$$
\sup_x\sum_{v\ good\ in\ C}|c_v|K_X(x-x_v)\ll A J T/C.
$$
Every B block has O(A B) total coefficient mass. Hence for B<=C,
$$
|\langle U_{B,J},U_{C,J,good}\rangle_w|\ll A^2 X J T B/C.
\tag{5}
$$
No restriction on B frequencies is imposed.

Set L=sqrt X/log^2 X. Low blocks B,C<=L have norm O(A sqrt X) by (2). For near pairs C/B<64 J^2, Cauchy bounds cross term by O(A^2 X). Each C has O(1+log J) such dyadic B. For far pairs R=C/B>=64 J^2, choose T=(R/J)^(2/3)>=6 sqrt J. Equation (5) gives O(A^2 X(J/R)^(1/3)); (3) and Cauchy give bad interaction
$$
O\left(A^2\left[X(J/R)^{1/3}+\sqrt X C\sqrt{\log X/J}\right]\right).
$$
For each C the sum of (J/R)^(1/3) over far dyadic B is O(1). The residual term sums over all pairs to O(A^2 sqrt X L (log X)^(3/2)/sqrt J)=O(A^2 X), using sum_C C=O(L) and O(log X) possible B per C. Thus the low band sum has squared norm O(A^2 X log X log(2J)).

For upper blocks B>L there are O(log log X) blocks, and sum_B B=O(sqrt X). Minkowski and (2) give norm
$$
O\left(A\sqrt X\log\log X+A\sqrt{\log X/J}\sum_B B\right)
=O(A\sqrt{X\log X}).
$$
Combining low and upper proves uniform high-band bound
$$
\|\sum_B U_{B,J}\|_w^2\ll A^2 X\log X\log(2J).
\tag{6}
$$

## 4. Growing degree and exact count

Let K be an integer with 2<=K<=X^(1/3). Let arbitrary real trigonometric polynomials f_b of degree <=Kb have nonzero coefficient bound A/max(b,|h|). The low harmonic band 0<h<b has norm O(A sqrt(X log X)) by the accepted fixed-K sharp variance proof [sharp-order-variance-agent120.md](sharp-order-variance-agent120.md), whose weighted-norm proof applies with 2X in place of X (so retained bases <=sqrt(2X), and w_n<=the corresponding weight at 2X). For higher harmonics partition into dyadic bands J<=h/b<2J, J=1,2,4,...,J<=K; truncate the last band at Kb. Each satisfies (6). Minkowski, sum_{j<=log_2 K}sqrt(1+j)=O((log(2K))^(3/2)), and conjugate negative harmonics prove
$$
\sum_{n=X}^{2X}\left|\sum_b(f_b(n\lambda_b)-\hat f_b(0))\right|^2
\ll A^2 X\log X(\log(2K))^3.
\tag{7}
$$
The constants are independent of K, the base subset, and the chosen polynomials. This is why a growing K is now allowed.

Apply Selberg/Vaaler one-sided trigonometric approximation to the exact half-open phase arc I_b=(-1/b,0]. Choose H=Kb. Their means are 1/b +/-1/(Kb+1), and the approximation inequalities imply L1 distance from the arc indicator is 1/(Kb+1). The exact Fourier coefficient of the indicator is bounded by min(1/b,1/(pi|h|)). Hence by the triangle inequality every nonzero approximant coefficient is <=2/max(b,|h|) for |h|<=Kb. Endpoint treatment is as in the original normal-order manuscript (continuous minorant vanishes or is negative at excluded endpoints). This uses no K-dependent constant.

For X<=n<=2X all actual legitimate bases lie in I_all=(X^(1/3),sqrt(2X)] and every base in I_common=((2X)^(1/3),sqrt X] is legitimate for every n. By exact phase equivalence,
$$
S^-(n):=\sum_{b\in I_{common}} f_b^-(n\lambda_b)
\le P(n)\le
\sum_{b\in I_{all}} f_b^+(n\lambda_b)=:S^+(n).
$$
The upper sum may include invalid digit lengths, but its summands are nonnegative (majorize a nonnegative indicator), so it remains an upper bound. This avoids any omitted-range second-moment assumption or Markov loss. Both harmonic sums over the respective base ranges equal log X/6+O(1). Choose K=ceil(sqrt(log X)), which satisfies the allowed range for large X. The two polynomial mean sums differ from log X/6 by O(log X/K+1)=O(sqrt(log X)). Pointwise P lies between S^- and S^+, so its squared error from log X/6 is at most the sum of the two squared errors (no sign assumptions). Use (7) for each to obtain
$$
\sum_{n=X}^{2X}(P(n)-\tfrac16\log n)^2\ll X\log X(\log\log X)^3,
$$
since log n-log X is bounded. Summing dyadically proves the theorem. For the shrinking-error exception estimate apply Chebyshev within each dyadic block at (log X)^(1/2+epsilon), then sum with X>=sqrt Y comparable logarithms, and lower blocks O(sqrt Y). This supplies near-square-root fluctuations in density, distinct from fixed-epsilon relative-error concentration.

## 5. Formal and computational support

[PalindromeBands99.lean.gz](../sims/PalindromeBands99.lean.gz) compressed blob ec74b0c374d94adb4c313dacfa226ca2eaaa349c; decoded exact source 488bc426f10c683da0589c790214119cc48b105c. Replay gzip -dc to a .lean file and run Lean 4.36.0-rc2 with --error=hasSorry. Ten named declarations pass using standard axioms only: determinant_identity, determinant_multiple, fixed_first_residue, first_residue_period (explicit Bezout premise), residue_quotient_bound, lift_index_diameter (integer-cleared diameter <=4), distinct_residue_separation, determinant_budget, group_mass_square, kernel_schur. The exact counting argument, real/complex inequalities, approximation theorem and limits are analytic prose; the formal arithmetic is not the whole theorem.

[Exact diagnostic](../sims/check_palindrome_bands99.py) covers 38 configurations, 60,685 frequency occurrences, 71,048 ordered distinct-residue pairs and 80,865 equal-residue pairs. It checks the integer determinant identity and budget, gcd, fixed-residue and lift diameter, per-base pair bound 80J^2, equal-group partner bound, and high-gcd exclusion. All passed. A larger untuned diagnostic timed out; the reduced test is not a completeness premise. This unbounded proof needs no finite scan.
