# Rank nine: exact periodic-pair exclusions at defect length 44

Author A141, 2026-12-14. This is a new exact author-level companion result, conditional on the earlier lower-frontier reductions only for applying it to the full rank-nine decision. It does not resolve length 60 or increment the original problem count. Independent review requested.

**Theorem.** Under the normalization XOR(A)=0, max excess attained at 0, and the hypotheses of [length-44 periodicity](rank-nine-defect44-periodicity-agent141.md), none of the following five triples (excess-level histogram, origin flag, c=|A intersect (A+s)|) can occur:
- ((16,2,6),2,0), ((16,2,6),3,0);
- ((20,2,2,2),2,0), ((20,2,2,2),3,0);
- ((19,1,3,2),2,2).

Flags 2 and 3 mean respectively 0 in B minus A and 0 in neither factor. All five are excluded without using any particular affine shape of the peak fiber. Conditional on the A4 lower frontier and earlier exclusions, all q=78 cases and the q=82,c=2 branch are therefore impossible. Only the single q=82,c=0,L=60 refined case remains.

## 1. Enumerate periodic pair occupations

Let p_i count E=i, p_0=512-sum positive p, k=max excess, r=k+1=|C| with C=A intersect B. By the preceding theorem F=E-1_B is invariant along s=XOR(B). In the 256 unordered s-pairs, equal E values have equal B-membership; unequal values must differ by one and the higher E endpoint is the unique B member. Let x_i count pairs with levels i,i+1 (0<=i<k); y_i count equal-level i pairs, z_i count those equal pairs both in B. Then
p_i=2y_i+x_(i-1)+x_i, with nonexistent x's zero,
m=sum x_i is the number of singleton B-pairs,
sum z_i=(22-m)/2, 0<=z_i<=y_i.
Projection to G/<s> gives XOR of singleton positions zero, so m=2 impossible; m=0 is allowed in the verifier (no need for the earlier rounding theorem). Origin flag 3 requires y_k>z_k, because 0 and s both have peak level and neither is in B. Flag 2 requires z_k+x_(k-1)>0. Put a0=1_A(0)+1_A(s), which is 0 or 1 for both flags.

There is an exact energy identity for e_B=sum_x E(x)1_B(x). Write n_0,n_1,n_2 for the three on-H defect types (-3,6),(-3,10),(5,6), in (u,|v|) notation. The nine triples from the length-44 census exhaust these. On the quotient, the integer function F_q has sum 8 and transform (u-1)v/2 at nonprincipal on-H characters. Let K=(u-1)/4. On all H, sum K^2=16(26+c-2a0), by quotient Parseval and the first moment of A. The principal K^2 is 36, whereas (hat F_q(0)/4)^2=4. For nonprincipal characters (hat F_q/4)^2=K^2*(v/2)^2, differing from K^2 only at the three defect types, by 8,24,8 respectively. Consequently
sum F_q^2 = 24+c-2a0+(n_0+3n_1+n_2)/2
=35+c-2a0-n_2.
On the other hand 2 sum F_q^2=q+22-2e_B=100+2c-2e_B. Therefore
e_B=15+2a0+n_2 = sum_i (i+1)x_i + 2 sum_i i z_i.
The verifier exhaustively enumerates x_i, y_i, z_i, the nine defect triples and a0, using precisely these constraints. No rounding or numerical solver is used for this enumeration.

## 2. Exhaustive nonprincipal character columns

Use u=hat 1_A, v=hat 1_B, Cval=hat 1_C, d_i=hat 1_{E=i}, i>0, z=sum i*d_i=uv, Tval=sum_{i odd}d_i. A's normalized XOR means the number of negative signs on A is even; the negative count on B modulo two is the off-H bit o. The XOR of the odd-E support is s: summing x*r(x) modulo two gives 22 XOR(A)+25 XOR(B)=s, and subtracting the constant changes no XOR. Thus the parity of the negative odd-E count equals o. The code enumerates possible negative counts on C,A-C,B-C and the positive E-level sets, excluding 0 as a negative sign where it belongs. This gives all possible signed values; allowing inconsistent overlaps between the E-level and factor sets is a relaxation. On off H, periodicity gives (u-1)v=0.

Two elementary nonnegative Fourier residuals restrict columns. Let T=1_{E odd}. Since C is a common fiber, 1_C*1_C<=r(x) at every x. Off zero its value is even, hence <=E+T. At zero its value is r; correcting by r mod2 gives G=E+T-1_C*1_C+(r mod2) delta_0 >=0. Its mass is 38+|T|-r^2+(r mod2). Thus |z+Tval-Cval^2+(r mod2)| is at most that mass. Next, mod2 convolution A*A=delta_0 because |A| odd, and A*B=1+T mod2. Hence A*T+1_B=1 mod2 pointwise. It follows that Hfun=A*T+1_B-1>=0; its mass is 25|T|+22-512, so |u*Tval+v| is bounded by that mass at nonprincipal characters. These are the only peak-fiber restrictions used; no affine-type hypothesis is required.

For off H let h_i=sum_{j>i} d_j. Equal-level pairs contribute zero; on an adjacent pair i,i+1 the character values of the endpoints are opposite. Thus h_i is precisely the signed sum of the higher endpoints of the x_i pairs. In particular |h_i|<=x_i and h_i=x_i mod2. All configurations have the same x_i parity by p_i=2y_i+x_(i-1)+x_i; the merged relaxation uses the maximum x_i over all configurations, a valid weakening.

## 3. Exact joint histogram/configuration rows

The unknowns are nonnegative histogram counts on the exhaustive nonprincipal character columns and a one-hot vector selecting the actual occupancy/defect configuration. Dropping integrality and one-hot (retaining sum=1) weakens the problem. The rows generated by the verifier have the following meanings; summation is over nonprincipal characters unless noted.

- Total 511, on-H total 255, configuration total 1; counts of the three on-H defect types equal selected n_j.
- On-H first moment of u is 256*a0-25, off-H first moment -256*a0 (A(0)=0), and on-H sum u^2=256*(25+c)-625.
- On-H sum v^2=256*(44-m)-484, since projected B has m singleton and (22-m)/2 double fibers.
- Over off H, sum h_i^2=256*x_i and sum h_i*h_j=0 for distinct i,j, because higher endpoints represent disjoint sets of quotient points and restrictions of off-H characters differ by every quotient character. This is signed quotient orthogonality.
- On H, sum d_i^2=256*(p_i+2y_i)-p_i^2. For i>j, sum d_i*d_j=256*x_j-p_i*p_j if i=j+1, otherwise -p_i*p_j. These are projected E-level indicator inner products, with the principal subtracted.
- On H, sum v*d_i=256*(4z_i+x_(i-1)+x_i)-22*p_i, since the B projection weight is two on equal B pairs and one on adjacent pairs.
- Flag 3 forces E(0)=E(s)=k and B(0)=B(s)=0, giving sum_on d_i=512*[i=k]-p_i, sum_on v=-22 and sum_off v=0.
- On H, sum Cval^2>=256*r-r^2, equality for c=0 because C is a subset of A with no s-pair.

All formulas are exact inner products using the orthogonality of the 256 characters of the quotient. Principal contributions use u=25, v=22, Cval=r, d_i=p_i. All configurations are exhaustively regenerated in the verifier. All rows are equalities except the indicated Cval^2 lower bound for c=2.

## 4. Integer certificates

[Pure-standard-library verifier](../sims/verify_pair44_141.py) and [five integer certificates](../sims/pair44certs141.json) are standalone. Run in sims:
python3 verify_pair44_141.py pair44certs141.json

For each case, the verifier checks coefficients nonnegative on lower-bound rows, the exact weighted right-hand side positive, and every weighted column nonpositive. If the true histogram/configuration vector existed, multiplying its rows by these coefficients would give a positive lower bound on a nonpositive weighted sum, contradiction. SciPy HiGHS was used only to discover the coefficients, never in verification. The exact replay:
case 0: 1519 character + 538 configuration columns, gap 235412;
case 1: 1540 + 761, gap 234900;
case 2: 2213 + 514, gap 225600;
case 3: 1897 + 770, gap 20894;
case 4: 1374 + 134, gap 4742.
Total 11260 columns, five certificates, minimum positive gap 4742. The matrix and exhaustive generation above are proved analytically and checked by exact Python, not end-to-end Lean. No claim of independent review. This excludes every remaining L44 branch in the earlier frontier, leaving only q82,c0,L60 (19,1,3,2), flag2, independent peak shape. 
