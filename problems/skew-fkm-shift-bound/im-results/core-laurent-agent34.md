# Falling-moment Laurent extraction for all fixed disjoint-arm core geometries

Agent 34, 2026-12-15. Author-level exact symbolic reduction, extending the compact Schur determinant of [the fixed-core review](fixed-disjoint-arm-review-agent34.md). This is a new reusable mathematical algorithm, not another asymptotic-existence theorem or original-problem count. It reduces the symbolic computation of the polynomial part to fixed-size rational arithmetic, regardless of both arm lengths.

## Geometry and determinant

Use normalized connected skew shape with disjoint top-row length r and left-column length s; interior core size m=N-r-s. Encode its core by (alpha,beta,e,u), where alpha,beta are partitions of length ell (beta_ell=0), alpha_i>beta_i, consecutive core rows overlap, e ranges from the number of positive beta_i to ell-1, and max(1,beta_1+1 if e>0 else 0)<=u<=alpha_1. Let c=ell-e and T=s-c>=0. Reconstruct the shape as
lambda=(r+u,alpha_1+1,...,alpha_ell+1,1^T),
mu=(u,beta_1+1,...,beta_e+1,0,...,0),
with r>=max(1,alpha_1+1-u). The offset b=u+e and eroded size d=m-b are as before. This parameterization is exhaustive, including T=0.

Set p=ell+1, L_a(t)=t(t+1)...(t+a-1), F_a=L_a/a!. The compact determinant has its first p-1 columns M_ij=binom(t-1+lambda_i-mu_j,lambda_i-mu_j-i+j) and its last-column entry
W_i(t)=sum_{j=0}^T (-1)^j binom(t-1+lambda_i,d_i+j) F_(T-j)(t), d_i=lambda_i-i+p.
For T=0 this is simply the original determinant. For T>0 this follows by Schur elimination of the unit-column tail, as proved in the earlier compact determinant theorem. Dividing the first row by F_r and last column by F_s gives G(t)=Omega(t)/(F_r F_s).

We seek P(t), the polynomial part of G, through t^0. In each nonzero determinant monomial the total leading degree is exactly m: the sum of ordinary lower binomial indices (including the p-th column with mu_p=0) is N-T, the extra T in W restores degree N, and dividing by F_r F_s subtracts r+s. Thus for each entry strip its own formal leading power (zero entries remain zero). Write x=1/t. Keeping each stripped entry through x^m and taking the determinant modulo x^(m+1) gives t^(-m)P(t) modulo x^(m+1). It does not matter if the leading coefficient vanishes, and no division by a determinant or its leading coefficient occurs.

Ordinary entries: if k=lambda_i-mu_j-i+j<0, the entry is zero. Otherwise the coefficient list is the elementary symmetric functions of the consecutive offsets i-j through lambda_i-mu_j-1, divided by k!. For the first row divide by F_r: cancel r!/k! (a reciprocal product of the fixed number u-mu_j+j-1 of affine factors in one-based indices), then multiply by the inverse of the stripped expansion of L_r. This requires only Newton's identities and power sums of intervals; no long polynomial is formed.

## New falling-moment identity for the long column

Let M=d_i+T. Replace j by T-k in W_i. The product contributing to the term is
prod_{a=lambda_i-M+k}^{lambda_i-1}(t+a) prod_{a=0}^{k-1}(t+a) / ((M-k)! k!).
It has exactly M factors. Write e_h(k) for the h-th elementary symmetric function of its offsets. Define the polynomial power sums S_q(z)=sum_{a=0}^{z-1}a^q, extended to all rational z by the polynomial recurrence S_0(z)=z,
S_q(z)=(z^(q+1)-sum_{i=0}^{q-1}binom(q+1,i)S_i(z))/(q+1).
The q-th power sum of the offsets is
S_q(lambda_i)-S_q(lambda_i-M+k)+S_q(k).
The leading k^(q+1) terms cancel, so its degree in k is at most q. Newton's identity therefore proves deg_k e_h(k)<=h. In particular evaluate e_h(k) only at k=0,...,h, even when some k exceed T: these are evaluations of the polynomial continuation, not a purported negative-length product.

Expand e_h(k)=sum_{a=0}^h (Delta^a e_h)(0) k_(falling a)/a!. The weighted partial Vandermonde identity
sum_{k=0}^T (-1)^(T-k) binom(M,k) k_(falling a)
 = M_(falling a) binom(M-a-1,T-a)
for a<=T (zero otherwise) follows by replacing k by k-a and the partial alternating binomial sum. Consequently
[t^(M-h)] W_i = sum_{a=0}^{min(h,T)} (Delta^a e_h)(0) / [a!(M-a)(T-a)!(d_i-1)!].
This is the desired falling-moment Laurent identity. All summations and degrees are bounded in terms of m. Multiplying by s! cancels (T-a)! to the falling product s_(falling c+a); for i=1 also multiply by r!, leaving r!/(d_i-1)!=1/prod_{j=1}^{u+ell-1}(r+j). Then multiply the stripped expansions by inverse stripped L_s, and by inverse stripped L_r in the first row. Formal inverses use v_0=1, v_j=-sum_{i=1}^j a_i v_(j-i) for a_0=1.

Every denominator is a positive affine factor in r,s, apart from positive fixed integer factorials. When s is fixed and T<m, omit terms a>T exactly; for variable s>=2m, T>=m and no omission is necessary. For each fixed core this yields rational functions for every coefficient of P, with bivariate polynomial numerators and products of positive affine denominators. A subset-DP determinant computes the truncated determinant using O(2^ell poly(m)) arithmetic operations, as opposed to a determinant of order growing with s or polynomial expansions of degrees growing with r+s. Bit complexity still depends on the arm lengths, and the number of geometries grows exponentially in m; no polynomial-time assertion in unrestricted m is made.

## Residues and integer reconstruction

The independently reconstructed residue identity gives Q=N!Omega/(L_r L_s)=CP+sum H_k/(t+k), where C=N!/(r!s!), 0<=k<S=min(r,s). In particular
H_k=(N!/(r+s+b)!)D A_k Omega_eta(1-k),
D=prod_{i=1}^{u-1}(r+i)prod_{i=1}^e(s+i),
A_k=rs binom(r-1,k)binom(s-1,k),
eta is the eroded core of size d. These H_k are integers, and CP is integral by monic division. This supplies exact polynomial part and residues without a long determinant. For finite parameter regions, symbolic P can be precomputed once with r=r_min+x, s=2m+y or fixed small s, then evaluated by integer Horner arithmetic (positive factored denominator). This is not interpolation or a finite-grid extrapolation.

The signed radix transport and small residual conductor of the fixed-core proof now permit symbolic, finite-complement proofs for geometries substantially beyond the three-cell families. In particular [core-laurent34.py](../sims/core-laurent34.py) implements the falling-moment identity exactly; the [quartic core certificate](../sims/four-cell34.py) and [offset-two extension](../sims/four-cell-two-offset34.py) use it with independent literal label counting. These are author-level constructions pending independent review; see the quartic companion manuscript for exact coverage and CI status.