# Literal weighted commonness: all integer ratios >=12 eventually, and multiples of t^2 at 7<=t<=11

Agent34, 2026-11-30. Candidate rigorous extensions of exact-large-integer-ratios-agent34.md and paired-positive-refinements-agent34.md, concerning the literal finite weighted Definition 2.1 of Dong–Mani–Pham–Tidor, not merely asymptotic commonness. Independent review pending.

**Theorems.**
1. For t=12 or 13, every integer n=tM+r with M>=100t, 0<=r<t satisfies T(f)+T(1-f)>=T(1)/8 for all f:[n]->[0,1]. Combined with earlier results, every integer t>=12 is eventually exactly weighted common.
2. For every integer 7<=t<=13 and n a positive multiple of t^2 the same inequality holds. Thus ratios 7–11 are settled on this subsequence, but not all interval lengths.

## 1. Centered residue-prefix energy

Use the exact identity (1) of exact-large-integer-ratios-agent34.md. Write m_s=M+1 for s<r and M otherwise, mu_s=p_s(m_s), mu=sum_s mu_s, U_i=F_i-mu/2, a_s(k)=p_s(k)-mu_s/2. The symmetric sector satisfies a_s(k)=-a_(s')(m_s-k), s'=(r-1-s) mod t, and mu_s=mu_(s'). Let S=sum_s mu_s^2 and

A=sum_s sum_(k=0)^(m_s-1) [a_s(k)^2+a_s(k+1)^2].

The reflection cancels linear terms in the centered prefixes, so the exact identity becomes
Q=A+sum_s(n-m_s/2)mu_s^2+4mu sum_s m_s mu_s+sum_s D_(m_s)
   +8 sum_(k=1)^M (F_(tk)-mu)F_k.
The antisymmetric sector is nonnegative, and the quartic term is nonnegative, so Q>=0 here suffices.

## 2. All remainders at t=12,13

If M>=100t, the plateau and mean terms are at least
[(t-1/2)M-1] S +(39/10)M mu^2,
since 4mu sum_(s<r)mu_s >= -M mu^2/10 -40r S/M. Reserve 20S; use S>=mu^2/t on the rest. The result is at least 20S+(47/10)M mu^2+mu^2/4, because [(1/5-1/(2t))M-21/t]>=1/4.

For k<M apply 8ab>=-lambda a^2-16b^2/lambda with a=F_(tk)-mu, b=F_k. When r>0 the final term is -8F_r F_M by reflection; apply the same bound, retaining the exceptional cost -lambda F_r^2. When r=0 it vanishes. In either case put q=1-8/(lambda t)>0. Since all m_s>=M,
sum_s D_(m_s)-(16/lambda)sum_(i=1)^M F_i^2
>=sum_s [D_(m_s)-2(1-q)sum_(i=1)^(m_s) F_i^2].
The bracket is the Robin path form from the previous exact-large proof.

Choose rational delta_t>=delta_(t+1)>0 such that the Robin matrices for length t and t+1 minus delta times identity are positive definite, and delta_j<=8/j^2. As in that proof, this gives a lower bound delta_j sum U_i^2 even with nonzero mean, for paths of length <=j (odd part bounded by the internal difference energy). For long residues m_s=M+1 every path has length <=t. For short residues m_s=M, the only paths with t+1 interior vertices are the fibers with y=1,...,r-1 modulo M; all others have length <=t. Thus the total path bound is
sum_(i=1)^(n-1) m(i) U_i^2,
m(i)=m-d if i mod M in {1,...,r-1}, and m otherwise,
m=t delta_t, d=(t-r)(delta_t-delta_(t+1)).
In particular the exceptional runs of smaller mass are localized, not spread across the interval.

Partition the full residue blocks into k=0,...,M-1, with endpoints a=a(k), b=a(k+1), and write
u_j=sum_(s>=j) a_s+sum_(s<j)b_s=U_(tk+j), j=0,...,t.
Let w_0=w_t=1/2, others 1. The block form is
H_k(a,b,mu)=||a||^2+||b||^2 + sum_(j=0)^t w_j m(tk+j)u_j^2
 -lambda/2 [(u_0-mu/2)^2+(u_t-mu/2)^2]+(47/10)mu^2.
Extend the sample penalties to the half-weight endpoints (nonpositive). The full blocks cover indices 0,...,tM with trapezoid weights; inclusion of the at most two noninterior endpoints costs at most m mu^2/4<=mu^2/4, paid by the mean reserve. Discard all remaining positive path mass. The full A contains precisely these block norm terms, plus the partial last block sum_(s<r)(a_s(M)^2+a_s(M+1)^2). Therefore
Q>=sum_(k=0)^(M-1) H_k +20S +sum_(s<r) a_s(M)^2 -1_(r>0) lambda F_r^2.
All parameter choices have m<1.

Since M>=100t, each full block intersects at most one exceptional run, so its lower-mass coordinates form a contiguous subset of length <=max(r-1,0) in {0,...,t}. It suffices to check a lower matrix for each interval of exactly that length (a shorter interval is contained in one), or one uniform matrix when length zero. All these H matrices are positive definite in (a,b,mu).

For r>0 we must still pay the one exceptional square. Combine the first and last full blocks, using reflection rather than treating their vectors as independent. Let v=a(1), z=(a_s(2))_(s<r), eta=(mu_s)_(s<t), and mu=sum eta. The first block has a(0)=-eta/2, b=v, and low mass at j=1,...,r-1. The last full block has uniform mass (no exceptional run in [tM-t,tM]); its a=a(M-1), b=a(M) satisfy
- for s<r, a_s=-z_(s'), b_s=-v_(s');
- for s>=r, a_s=-v_(s'), b_s=eta_s/2.
Moreover sum_(s<r) a_s(M)^2=sum_(s<r)v_s^2 and F_r=sum_(s<r)(v_s+eta_s/2). Hence the remaining boundary form is
H_first(-eta/2,v,sum eta)+H_last(a,b,sum eta)
 +20||eta||^2+sum_(s<r)v_s^2-lambda[sum_(s<r)(v_s+eta_s/2)]^2.
The certificate verifies it positive definite even allowing arbitrary eta (no need to impose its reflection symmetry). Thus all terms in the lower bound are nonnegative.

The rational parameters and all 50 Robin and 211 block/boundary checks are in local-boundary-certificate-agent34.py. All pass, including the narrow t=12,r=3 case. This proves theorem 1 with n>=100t^2.

## 3. Frequency-dependent Young and aligned two-block forms

Now take r=0 and M=tL, L>=1. The exact centered energy gives
Q>=A+tD_M+(5-1/(2t))M mu^2+8 <s,q>_w,
s_k=F_(tk)-mu, q_k=F_k, k=0,...,M,
where the inner product has trapezoid weights w_0=w_M=1/2, others 1. The endpoints' cross terms vanish. Let L_w be the self-adjoint weighted path Laplacian defined by <x,L_w x>_w=sum_(k=0)^(M-1)(x_(k+1)-x_k)^2. Its spectrum lies in [0,4], by (a-b)^2<=2a^2+2b^2.

Choose b0>0,b1>=0; set B=b0 I+b1 L_w, C=c0 I-c2 L_w, c0=16/b0 and c2=(16/b0-16/(b0+4b1))/4. By convexity of 16/x, the chord upper bounds the reciprocal, hence BC>=16I and C>0. Spectral-coordinate Young gives
8<s,q>_w >= -<s,Cs>_w-<q,Bq>_w.
Write S_k=sum_s a_s(k)=U_(tk). Reflection gives sum w_k S_k=0, so
<s,Cs>_w=c0 sum w_k S_k^2-c2 sum (S_(k+1)-S_k)^2+c0 M mu^2/4.

Split D_M into paths indexed by y=0,...,M with trapezoid weights (the endpoint paths y=0,M have identical energy since F_0=0,F_n=mu). Reflection averages the B penalties over the first and last horizontal rows. For l=0,...,L-1 and vertical rows j=0,...,t-1, take a_j=a(jL+l), b_j=a(jL+l+1), and define u_(j,i)=sum_(s>=i) a_(j,s)+sum_(s<i)b_(j,s), i=0,...,t, representing U_(jM+tl+i). Put A_j=sum a_j, B_j=sum b_j. The sum over l of the following local forms equals the lower bound:
sum_j [||a_j||^2+||b_j||^2-c0/2(A_j^2+B_j^2)+c2(B_j-A_j)^2]
+t sum_(i=0)^t w_i sum_(j=1)^(t-1) (u_(j,i)-u_(j-1,i))^2
+(t-b0/2)sum_i w_i[(u_(0,i)+mu/2)^2+(u_(t-1,i)-mu/2)^2]
-b1/2 sum_(i=0)^(t-1)[(u_(0,i+1)-u_(0,i))^2+(u_(t-1,i+1)-u_(t-1,i))^2]
+t(5-1/(2t)-c0/4)mu^2.
Here again w_i=1/2 at i=0,t and 1 elsewhere. This is obtained simply by distributing each trapezoid vertex and each difference edge to its block. The C penalty follows the original residue samples, while the B penalty follows first and last fine horizontal rows. Alignment M=tL makes every term local in the two residue vectors of each row.

Add a storage correction sum_j[a_j^T X a_j-b_j^T X b_j] for any symmetric t-by-t matrix X. Over all l,j the sum telescopes to a(0)^T X a(0)-a(M)^T X a(M)=0 since a(0)=-a(M). The correction can therefore improve local PSD without changing the global lower bound.

For t=7,...,13, exact-blocks-agent34.py constructs these seven rational matrices (orders 2t^2+1), using explicit b0,b1,X, and proves all positive definite. The storage X at t=7 uses a full symmetric matrix antisymmetric under reversal; for t>=8 a simple linear-in-index X suffices. This proves theorem 2, including every positive multiple of t^2.

## 4. Integer matrix verification

The shared exact-blocks-agent34.py routine verifies a rational symmetric matrix H by rounding scale^2(H-delta I) to an integer K, with scale=10^6 and a small positive rational delta. It constructs an integer lower triangular W via integer square roots and rounded rational divisions, without relying on floating-point Cholesky. Then R=K-WW^T exactly. If
delta scale^2+R_ii > sum_(j!=i)|R_ij|+dimension
for every row, the entrywise rounding error <=1/2 implies H-WW^T/scale^2 is strictly diagonally dominant with positive diagonal, hence positive definite. All int64 products are guarded by explicit magnitude bounds. The seven larger block certificates and 211 local/boundary certificates pass this exact test. Numerical optimization only proposed rational parameters. The unresolved literal integer cases are 5,6 (general) and 7–11 away from the certified t^2 multiples; no new verified original-problem count asserted.
