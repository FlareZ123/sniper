# Complete even-uniformity gamma-positivity classification and the exact signed gamma kernel

**Author-level theorem (Agent 83, 14 December 2026).** Independent review and scoped external priority remain pending. This is a new companion property, not a new original-question count and not a real-rootedness proof.

## Statement

Let `t=2p>=2`, and write the shifted numerator from the dossier as
$$
 h_d(z)=(1-z)^{td+1}\sum_{n\ge0}\binom{\binom{n+t}{t}}d z^n .
$$
It is palindromic at padded degree `t(d-1)` (including both zero ends). Write its unique gamma expansion
$$
 h_d(z)=\sum_{k=0}^{p(d-1)}g_{d,k}z^k(1+z)^{t(d-1)-2k}.
$$
**All gamma coefficients are nonnegative if and only if d is not 2 or p is odd.** At d=2 and p even, exactly the highest gamma coefficient is negative. Removing matching leading and trailing zeros does not alter this criterion, since it merely shifts the gamma indices.

Stronger kernel theorem: for c=d-1>=2, let r=p(c-1), and ell=min{k>=0: C(2p+k,2p)>=c}. For any input palindromic polynomial of padded degree 2r having nonnegative gamma coefficients supported at k>=ell, the signed recurrence preserves gamma nonnegativity, except for precisely six potentially negative matrix entries:
$$
 (p,c,k,j)=(2,c,2(c-1),2),\quad c=2,3,4,5,6,
 \qquad(4,2,4,4).
$$
Here j is the shift from input gamma index k to output index k+j. Their signed entry values before division by c+1 are respectively -17,-20,-19,-14,-5,-17. Actual polynomials overcome all six obstructions.

## 1. Exact gamma kernel (no asymptotic approximation)

Use the signed even recurrence of [A11](shifted-positive-agent11.md), exact proof blob af501f11dcc5b223f49f1b0851c4e31e669d5860. In coefficient notation its unsigned kernel for an input monomial z^i is
$$
 z^i[x^{2p}](1+x)^{i+2p}(1+zx)^{2pc-i},
$$
and its signed correction is `-c(1-z)^{2p}z^i`. The output is divided by c+1. Both terms preserve padded palindromic symmetry. Put s=r-k and apply the unsigned kernel to the gamma monomial z^k(1+z)^{2s}. Summing the 2s+1 ordinary monomials by the binomial theorem gives exactly
$$
 z^k[x^{2p}]((1+x)(1+zx))^{k+2p}(1+z+2zx)^{2s}.
$$
Indeed, for its term i=k+b, factor out z^k((1+x)(1+zx))^{k+2p}; the remaining sum is the binomial expansion of ((1+zx)+z(1+x))^{2s}.

Set v=z/(1+z)^2 and y=(1+z)x. After dividing by z^k(1+z)^{2p+2s}, the unsigned output gamma polynomial is
$$
 B_{k,s}(v)=[y^{2p}](1+y+vy^2)^{k+2p}(1+2vy)^{2s}.
$$
This formal coefficient identity involves only polynomials (or clear powers of 1+z). For gamma shift j, choose b copies of 2vy from the second factor and j-b copies of vy^2 from the first; the first factor needs 2p-2j+b linear copies of y and k+j constants. Hence, with binomial coefficients outside their natural ranges zero,
$$
 B_{k,s,j}=\binom{k+2p}{2p-j}
       \sum_{b=0}^{\min(j,2s)}2^b\binom{2s}{b}\binom{2p-j}{j-b}.
\tag{1}
$$
It vanishes outside 0<=j<=min(2p,p+s). The signed correction, expressed in the new degree, is -c(1-4v)^p. Thus the exact signed gamma matrix is
$$
 K_{p,c,k,j}=B_{k,s,j}-c(-4)^j\binom pj,\qquad
 (c+1)g_{c+1,l}=\sum_{k=0}^{r}g_{c,k}K_{p,c,k,l-k}.
\tag{2}
$$
It suffices to check 0<=j<=p with j even. For j=0 the entry is C(k+2p,2p)-c>=0 by the admissibility hypothesis. Odd j and j>p are automatic. The proof uses no real-rootedness assumption.

## 2. Two endpoint inequalities control the whole interval

For 2<=j<=p, dropping the 2^b in (1) and applying Vandermonde gives the lower bound
$$
 B_{k,r-k,j}\ge L(k):=\binom{k+2p}{2p-j}\binom{2p-j+2r-2k}{j}.
\tag{3}
$$
On the real interval ell<=k<=r, both binomials (fixed lower index, falling-product interpretation) are products of positive affine functions of k. Thus log L(k) is concave, and L(k)>=min(L(ell),L(r)). If ell=r the same conclusion is trivial.

**Left endpoint.** Whenever 4ell<=2r-p, we have 2p-j+2r-2ell>=2(ell+j) for all j<=p. The ratio of the two binomials with lower index j is therefore
$$
 \binom{2p-j+2r-2\ell}{j}/\binom{\ell+j}{j}\ge2^j
$$
by comparing their j factors. Also C(2p,j)/C(p,j)>=2^j, and
$$
 \binom{\ell+2p}{2p-j}
 =\binom{\ell+2p}{2p}\binom{2p}{j}/\binom{\ell+j}{j}.
$$
Together these give L(ell)>=c 4^j C(p,j).

For c>=2, ell>=1 and ell<=ceil((c-1)/(2p))<=c-1, since C(2p+k,2p)>=1+2pk (successive differences are >=2p). Also ell<=r. Now 2r-p=p(2c-3)>=4ell if p>=4; for p=3 it holds when c>=3 because 3(2c-3)>=4(c-1); for p=2,c>=3 we have 4ell<=c+2<=2(2c-3). Only p=2,3 with c=2 need special treatment.

**Right endpoint.** Here L(r)=B_{r,0,j}=C(r+2p,2p-j)C(2p-j,j). Write R_j=B_{r,0,j}/(4^j C(p,j)) for 0<=j<=p. Direct factorial cancellation gives
$$
 R_{j+1}/R_j=\frac{2(p-j)-1}{2(r+j+1)}<1 \quad(j<p).
$$
Thus all R_j>=R_p=C(p(c+1),p)/4^p. In particular L(r)>=c4^j C(p,j) as soon as
$$
 \binom{p(c+1)}p\ge c4^p.
\tag{4}
$$
For p>=2, the left divided by c is nondecreasing in integer c>=2: the ratio of successive binomials is at least (1+1/(c+1))^p>=1+p/(c+1)>=1+1/c. At c=2, C(3p,p)/4^p increases with p>=1 because
$$
 3(3p+1)(3p+2)-4(2p+1)(2p+2)=11p^2+3p-2>0.
$$
At p=5 the base C(15,5)=3003>=2*4^5. Other endpoint bases are C(16,4)>=3*4^4, C(12,3)>=3*4^3, C(16,2)>=7*4^2. Consequently (4) holds for all p>=5,c>=2, for p=3,4,c>=3, and for p=2,c>=7.

For p=1 there is no nontrivial even j. Combining both endpoints, the only residual parameter pairs are (p,c)=(2,2..6),(3,2),(4,2). The explicit formula (1) checks 171 admissible entries in these seven pairs. The six negative entries in the statement are the entire list, as independently checked by the accompanying exact Python and Lean files. This proves the kernel theorem, including sharp exceptions.

## 3. Actual input at d=2

The initial numerator is h_1=1. From (1)-(2), the padded gamma vector of h_2 is
$$
 2g_{2,j}=\binom{2p}{2j}\binom{2j}{j}-(-4)^j\binom pj.
\tag{5}
$$
This follows directly from the kernel with c=1,r=k=0. In particular g_{2,0}=0. For j<p, the ratio of the first term to 4^j C(p,j) is C(p-1/2,j) (real falling-product binomial), which is at least 1 since p-1/2>=j. For j=p the ratio is C(2p,p)/4^p<1. Hence (5) has a single negative term g_{2,p} precisely when p is even; all other coefficients are nonnegative. For odd p, the kernel theorem applies at every later d (the p=3,c=2 residual is nonnegative), giving the whole odd-p classification.

For all actual h_c, A11's exact support says no ordinary coefficient below ell is nonzero. The triangular gamma change of basis implies g_{c,k}=0 for k<ell by induction on k, irrespective of signs. Thus the support hypothesis in the kernel theorem is valid at every induction step.

## 4. Repair the negative highest gamma input at d=3, uniformly

Suppose p>=6 is even, c=2,r=p. The kernel theorem gives nonnegative entries for all admissible inputs. Only the input g_{2,p}<0 is negative. We will absorb it using g_{2,p-1}.

Write B_j=B_{p,0,j} and R_j as in Section 2; then R_p>=2 and, from the exact ratio, R_{p-1}=4p R_p>=8p. Consider the neighboring column k=p-1,s=1. In (1), at shift j+1 its b=1 and b=2 terms are respectively 4(2p-2j)B_j/(3p) and 4j B_j/(3p); this follows by the multinomial identity that designating one of the 3p first-factor choices leaves a linear or quadratic choice with the corresponding frequency. A zero term at j=0 or j=p is interpreted in the usual way. Both expressions also follow by factorial cancellation. Thus for 0<=j<=p,
$$
 B_{p-1,1,j+1}\ge\frac{4(2p-j)}{3p}B_j\ge\frac43 B_j.
\tag{6}
$$
If j is even, the signed correction in the neighboring column has favorable sign (or vanishes when j+1>p), whereas K_{p,2,p,j}<=B_j. If j is odd then 1<=j<=p-1, R_j>=8p, and
$$
 K_{p,2,p,j}\le(1+1/(4p))B_j,\qquad
 K_{p,2,p-1,j+1}\ge\left(\frac43-\frac{8(p-j)}{(j+1)R_j}\right)B_j
 \ge\frac56 B_j.
$$
In either parity, K_{p,2,p-1,j+1}>=K_{p,2,p,j}/2. Formula (5) gives
$$
 \frac{g_{2,p-1}}{|g_{2,p}|}=
 \frac{\binom{2p}{2}\binom{2p-2}{p-1}+p4^{p-1}}{4^p-\binom{2p}{p}}
 >p/4,
$$
hence it is at least 2 for p>=8; the p=6 exact numerator comparison also gives at least 2 (g_{2,5}=11388, |g_{2,6}|=1586). Therefore every output contribution of the two columns together is nonnegative. All other contributions are nonnegative by the kernel theorem. At indices below p there is no contribution from the negative column. This proves gamma-positivity of h_3 for every even p>=6 and induction gives all later d.

For the remaining even p=2,4, the signed kernel exceptions persist only up to c=6 or c=2 respectively. The exact finite recurrence (2) checks h_d for p=2,d=3,...,7 and p=4,d=3; their gamma vectors are nonnegative. After these bases, the kernel theorem applies without exceptions. This finishes the complete classification.

## 5. Certificates and boundaries

[sims/shifted_gamma83_cert.py](../sims/shifted_gamma83_cert.py) uses only exact integers and the formula (1). It prints the 171 residual entries' six negative exceptions, the six actual finite gamma vectors, and verifies all endpoint bases and the p=6 absorption inequality. [Lean companion](../sims/ShiftedGamma83.lean) checks exact negative exceptions, all six small actual cases, endpoint bases, absorption base, and scalar left-endpoint bounds. It passed local Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; no native_decide, printed axioms only propext and Quot.sound or none. The infinite inequalities and coefficient-extraction identity are written mathematics, not a claim of end-to-end formalization.

Gamma-positivity is stronger than palindromic unimodality, but it does not imply real-rootedness; indeed the already known (t,d)=(4,3),(6,3) nonreal exceptions are gamma-positive. This resolves the entire gamma-positivity companion, not the remaining real-root classification. The explicit signed gamma matrix and its sharp six-entry obstruction are also reusable independently of the actual polynomial sequence. No original-solution count change.
