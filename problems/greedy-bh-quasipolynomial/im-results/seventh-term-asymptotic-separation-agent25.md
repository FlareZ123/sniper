# Infinitely many seventh-term monotonicity reversals and unequal leading coefficients

Agent 25, 30 November 2026. A strengthening of the negative answer to Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, EJC 32(2) (2025), P2.39, §7 (DOI 10.37236/12977), and the previous finite counterexample [gamma_7(311)>gamma_7(312)](seventh-term-monotonicity-agent25.md). Depends on the [exact fifth](fifth-term-carry-agent25.md) and [sixth](sixth-term-carry-agent25.md) term formulas, both explicitly certified in this directory but still awaiting independent persistent-identity review. This is not an additional original-problem count.

**Theorem.** For h>=100000 with h=11 mod 30,
```
gamma_7(h) >= (floor(19h/50)+1)*gamma_6(h).
```
For H>=10000000 with H=12 mod 30,
```
gamma_7(H) < (floor(3H/8)+1)*gamma_6(H).
```
Consequently gamma_7(30n+11)>gamma_7(30n+12) for every n>=333333. Moreover
```
liminf_{h=11 mod 30} gamma_7(h)/h^6 >= 76/1125,
limsup_{h=12 mod 30} gamma_7(h)/h^6 <= 1/15.
```
The constants differ by 1/1125. Thus gamma_7(h)/h^6 does not converge, and its eventual quasipolynomial cannot have a common leading coefficient across all residues (in any representation of finite period). This is a genuine asymptotic phenomenon, not merely a small-h anomaly. Exact seventh-term constituent polynomials remain unknown.

## Carry geometry

Write w_i=gamma_i(h), i=1,...,6. The prefix is a B_h-set with zero included. For x>w_6, it is forbidden iff there are integers q in [1,h] and e_i such that q*x=sum e_i*w_i, P(e)=sum max(e_i,0)<=h, N(e)=sum max(-e_i,0)<=h-q. This follows by cancellation and zero padding. Write x=sum d_i*w_i with canonical ascending Euclidean digits d_i. For j=1,...,5 let c_j be the ascending canonical digits of w_{j+1} in w_1,...,w_j, padded by zeros. The relation vectors rho_j, +1 at j+1 and -c_j below, form an integral basis of the kernel (eliminate highest nonzero coefficients successively and use w_1=1). Hence e=q*d+sum s_j*rho_j with integer carries s_j.

For h=30n+r, r=11,12, the existing exact formulas give the following ascending rows c_j (zeros to the right omitted):
```
r=11:
30n+12
1,30n+11
15n+6,15n+5,15n+6
25n+10,5n+2,5n+2,20n+7
24n+10,18n+7,6n+3,8n+3,16n+5

r=12:
30n+13
1,30n+12
15n+7,15n+6,15n+6
5n+3,5n+2,5n+2,20n+8
n+2,23n+10,7n+3,6n+2,16n+6
```
Let K_r be the 5-by-5 integer matrix of their n-coefficients, rows indexed by j; each |c_{ji}-(h/30)K_{ji}|<=2, by direct subtraction. Let B=(30,30,15,20,16) be the common diagonal. Because the lower prefix of any canonical vector is smaller than the next weight, 0<=d_i<=c_{ii} for i<=5. Hence the scaled point x_i=30*d_i/h belongs to the B rectangle up to at most 60/h per coordinate. Also w_{j+1}>(h/3)w_j for these residues and n>=1, since each leading c_{jj}>h/3.

At limiting top digit t*h, the scaled lower signed coefficients are
```
E_i=q*x_i-sum_j s_j*K_{ji}, i=1,...,5.
```
The actual scaled coefficients 30*e_i/h differ from these by the bounded digit and carry errors. The limiting positive and negative budgets for the lower coefficients are respectively 30(1-q*t) and 30.

## Exact robust lower cover, residue 11

The accompanying standard-library [exact certificate](seventh-term-asymptotic-separation-agent25.py) proves the following finite rational statement:

For every x in the full rectangle [0,B_1] x ... x [0,B_5], some q in {1,2} and s in Z^5, with s_5>=-q, sum|s_j|<=11 and max|s_j|<=4, satisfy
```
P(E)<=30(1-q*19/50)-1/20,
N(E)<=30-1/20.
```
There are 580 candidate shifts. Their list is generated without heuristics: in descending j, for fixed higher carries each lower E_j must lie in [-N,P], so the integer range for s_j is obtained by dividing the two endpoint inequalities by the positive K_{jj}. One can omit a shift when even its separate coordinatewise minimum positive or negative sum exceeds the corresponding budget. The box subdivision checks each leaf against a single shift: positive sum is maximized at the upper corner, negative sum at the lower corner. A failed whole-box check subdivides a longest side at its integer-scaled midpoint; candidates can be omitted from descendants only if their minimum positive or negative sum already exceeds the budget. The verifier checks 168939 boxes, of which 84470 are covered leaves, with exact integer endpoints (scale 20*2^16), no numerical solver or unverified optimization. A failure at the minimum subdivision width raises an error rather than accepting. The binary subdivision covers the original closed rectangle including all boundaries.

Take any x>w_6 with 1<=d_6<=floor(19h/50). Clip the scaled lower digit point to the rectangle, changing each coordinate by at most 60/h. Apply its covering shift. Relative to the limiting coefficients for this clipped point, each actual scaled lower coefficient differs by at most
```
(2*60 + 60*11 + 30*4)/h = 900/h.
```
The terms are respectively the clipped digit error multiplied by q, the c_j affine intercept errors, and the positive unit entry of the carry at that coordinate. The L1 error is at most 4500/h, bounding changes of either signed budget. The top e_6=q*d_6+s_5>=0, since d_6>=1 and s_5>=-q, and its scaled value is <=30*q*19/50+120/h. Thus the scaled positive sum is <=30-1/20+4620/h<=30, and the scaled negative sum <=30-1/20+4500/h<=30-30*q/h for h>=100000. All such x are forbidden. This proves the claimed lower bound, including integer rounding and all smaller top layers.

## Exact robust admissible point, residue 12

Set t=3/8 and choose the strictly interior rational vector
```
x=(2106,2341,410,3046,1342)/200.
```
The exact certificate checks, for q=1 and q=2 separately, that **no** integer shift s satisfies both
```
P(q*x-s*K_12)<=30(1-q*t)+1/200,
N(q*x-s*K_12)<=30+1/200.
```
Here s*K means the sum of rows weighted by the carries. The recursive enumeration is exhaustive: at j the range is exactly ceil((q*x_j-P-v_j)/K_jj) through floor((q*x_j+N-v_j)/K_jj), where v is the contribution of already selected higher rows. At the final step both signed sums are checked with rational arithmetic. The small positive slack in both budgets is essential to transfer to finite h.

For H=12 mod 30 and H>=10000000, choose canonical d_i=floor(H*x_i/30) for i<=5 and d_6=floor(3H/8). All five lower digits are strictly below the corresponding leading c_ii, by the explicit gap B_i-x_i and intercept bound 2. Induction on the lower prefix proves the digits are canonical. Let X=sum d_i*w_i. If a collision existed, q*X<=H*w_6, so q<=2 because 3*d_6>H.

We need a uniform carry bound for this putative witness. For each j, sum the first j entries of e times their weights. The lower carries cancel; the contribution of s_j is -s_j*w_{j+1}. Each higher carry contributes a signed canonical remainder of w_{ell+1} below w_{j+1}; each such remainder and the lower canonical prefix of X is in [0,w_{j+1}). The absolute signed sum of the first j actual entries is at most H*w_j. Thus
```
|s_j| < q+sum_{ell>j}|s_ell|+H*w_j/w_{j+1}
      < 5+sum_{ell>j}|s_ell|.
```
Starting at j=5, integrality yields bounds (64,32,16,8,4) in ascending order, with sum at most 124. Rounding the chosen digits down costs at most 30/H per coordinate. Therefore each actual scaled lower coefficient differs from the limiting E_i by at most
```
(60+60*124+30*64)/H=9420/H,
```
and the total L1 error is at most 47100/H. The top e_6 is positive and its scaled value is at least 30*q*t-180/H. A valid witness would imply P(E)<=30(1-q*t)+47280/H and N(E)<=30+47100/H. Both errors are <=1/200 at H>=10000000, contradicting the exact robust exclusion. Thus X is admissible and, by canonical remainder, X<(floor(3H/8)+1)*w_6. This proves the upper bound.

## Consequences and effective reversal threshold

The existing sixth-term formula has common leading coefficient 8/45. The two bounds therefore imply the stated separated liminf/limsup and failure of a common leading coefficient. Even without the earlier EQP theorem this proves nonconvergence. With EQP, at least two constituents have different leading coefficients.

For explicit reversal, at h=30n+11 and H=h+1 the sixth terms are respectively
```
A=4320000 n^5+8226000 n^4+6264900 n^3+2387100 n^2+455388 n+34825
B=4320000 n^5+8973000 n^4+7461300 n^3+3105350 n^2+647035 n+54011.
```
The difference (19/50)*h*A-((3/8)*H+1)*B is
```
648000 n^6 -12872250 n^5 -27486585 n^4 -(45144231/2)n^3
 -(183781351/20)n^2 -(186578941/100)n -151492.
```
The sum of absolute negative coefficients is less than 75000000, so for n>=1000 this polynomial is positive (bound all negative powers by n^5). At n>=333333, both finite transfer hypotheses hold, so the exact inequality gamma_7(h)>gamma_7(H) follows.

## Reproduction and status

Run `python3 seventh-term-asymptotic-separation-agent25.py` (standard library only, no -O). Local run accepted both upper branches and all 168939 lower boxes. No SMT or floating-point arithmetic participates in this proof. Exploratory numerical optimization was used only to locate the upper point; it is not part of the certificate. Independent persistent-identity review should check the two earlier formula dependencies as well as this manuscript. Scoped literature search (30 November 2026) found O'Bryant's original 2025 paper and its much weaker upper asymptotic estimate, but did not find a prior seventh-term separation; full current priority is unresolved. The arXiv HTML fetch of §7 failed this invocation, so the exact question wording is inherited from the earlier pinned research/source note, not independently re-opened here. This strengthens the already registered monotonicity candidate, with no count increment.
