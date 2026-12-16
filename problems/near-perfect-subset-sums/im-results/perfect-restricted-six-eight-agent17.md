# Large perfect restricted bases: complete exclusion for s=6,7,8

**Status:** new candidate theorem, independent review and literature priority check required. The known Golay example already answers Q11 affirmatively; these exclusion refinements are not additional original-question counts.

## Theorem
If s is 6, 7 or 8, there is no perfect restricted s-basis A of size m>=2s+2 in any finite abelian group.

We use the exact setup and lemmas in [general bounds](perfect-restricted-general-bounds-agent17.md) and [the s=5 proof](perfect-restricted-five-agent17.md). Set T=A union {0}, M=m+1, and V_j(M)=sum of binomial(M,i) for i<=j of parity j. The parity-subset sums of T through s partition G, whose size is N=V_s(M). The elementary abelian 2-group case is excluded by the classical perfect binary code classification (same precise citation and reduction as in the earlier notes). Otherwise some character of order at least 3 has maximal Fourier modulus R>=sqrt(M-3). Write p_j=sum_{x in T}chi(x)^j and F_n=[z^n] product_{x in T}(1+chi(x)z)/(1-z^2). Then F_s=0, F_0=1, and
```
n F_n = sum_{j=1}^n ((-1)^(j-1) p_j + 2*[j even]) F_(n-j).
```
For order-two characters the possible u=p_1 are integer roots of parity M of P_s(u), with P_0=1,P_1=u,P_(j+1)=u P_j-j(M-j-1)P_(j-1).

## Uniform cutoff
The absolute values of order-two roots are at most L sqrt(M), where (s,L)=(6,333/100),(7,94/25),(8,83/20). Indeed the symmetric Jacobi matrix of P_s has off-diagonal entries sqrt(j(M-j-1)), dominated entrywise by sqrt(M) times the nonnegative symmetric Hermite Jacobi matrix with off-diagonal sqrt(j). The latter is diagonally similar to the matrix with superdiagonal 1 and subdiagonal j. The vector of H_0(L),...,H_(s-1)(L), where H_0=1,H_1=L,H_(j+1)=L H_j-j H_(j-1), is strictly positive and its matrix image is <=L times itself because H_s(L)>0. This proves the claimed spectral bound. All these rational inequalities are checked exactly in the certificate.

Choose (s,r,K)=(6,65,7/2),(7,105,4),(8,159,9/2). If M>=r^2+3 then R>=r. For d=ord(chi)>=3, normalized |p_j|/R^j is bounded by U_j/r^j with U_j=r^2+3 if d divides j, K*r if d does not divide j but divides 2j, and r otherwise. This follows from M<=R^2+3, the order-two bound and L^2(1+3/r^2)<=K^2, or maximality of R. The normalized even-index correction is bounded by 2/r^j. The recurrence for n! times the sum of absolute power-sum monomials is therefore majorized by A_n/r^n where
```
A_0=1
A_n=sum_{j=1}^n (U_j+2*[j even]) (n-1)!/(n-j)! A_(n-j).
```
The leading monomial p_1^s has normalized modulus 1 and majorant contribution 1. If A_s<2r^s it cannot cancel against all others. The certificate checks this inequality for every d=3,...,2s and the one generic pattern d>2s, giving uniform cutoffs M<4228,11028,25284 respectively.

## Finite exact sieve
The certificate [perfect6-8-certificate-agent17.py](../sims/perfect6-8-certificate-agent17.py) checks every M from 2s+3 through r^2+2. Its rejection steps:
1. If N is even, there must exist a nonnegative order-two root of P_s of parity M, within min(M,2 sqrt(sM)). The integer loop is a safe upper bound on this interval.
2. If N is not a power of two, use the same majorant recurrence, with r=floor(sqrt(M-3)), U_j=M for trivial powers, U_j=maximal admissible order-two root for order-two powers, U_j=r otherwise. For fixed M the normalized bounds are valid at R>=r. Only d|N, 3<=d<=2s, and the generic pattern need testing.
3. For each prime factor p>s of N, use the prime moment coefficients C_k=sum_{j=1}^s (-1)^(j-1)j^(k-1)V_(s-j)(M). For p>M+1, the zero indices through M must be nonempty and their gcd must divide p-1 (otherwise all projected residues vanish, by the Newton-polynomial criterion in the earlier proof). For p<=M+1, apply the exact p-adic symmetry lemma of the s=5 proof if all C_k, 1<=k<=p-2, are nonzero: even s is impossible, odd s requires p|M. The optional upper limit 50000 merely skips some tests; it cannot cause erroneous exclusion. Each selected prime witness is proven prime by recursively verified Lucas certificates; SymPy only discovers factorizations.

Results, with disjoint rejection categories:
|s|integer root|local Fourier|prime moment|remaining M|
|---|---:|---:|---:|---|
|6|3155|936|122|none|
|7|4127|5678|1205|22|
|8|12632|11835|798|none|

## Last case (s,M)=(7,22)
N=198440=2^3*5*11^2*41. Project onto C41, possible by the abelian primary decomposition. The only zero index among C_1,...,C_22 modulo 41 is 20. The moment recursion forces all moments through 22 except the twentieth to vanish, hence the monic polynomial of projected indexed elements is X^22+cX^2. The projection generates C41, so c is nonzero. Its twenty nonzero roots must be the full coset of the subgroup of order twenty (all simple, as 41 does not divide 20); zero occurs twice. After scaling the quotient, the indexed counts are n_0=2, n_x=1 for nonzero quadratic residues, and zero otherwise.

Independently project onto C5. This projection and C41 are independent (surjective jointly by coprime orders). Let f_x in C5 be the sum of C5 components of all indexed elements of T in the x-fiber. For each y in C41, the sum of C5 components of the parity-subset representations projecting to y is independent of y: the representations biject the elements of G, and each joint fiber has the same size. If D_(y,x) counts allowed parity-subsets containing one specified index of residue x and projecting to y, the sum in question equals sum_x D_(y,x) f_x. Therefore the column vector f is annihilated modulo 5 by the matrix with rows (D_(y,x)-D_(0,x)) for y=1,...,40 and columns x with n_x>0.

The certificate computes this 40-by-21 matrix by exact subset-count convolution after removing one occurrence of x: D_(y,x) is the sum of even-size counts through 6 at residue y-x. Gaussian elimination over F5 gives rank 21. Thus all f_x vanish. At nonzero occupied x the fiber contains one index, so its C5 component vanishes. At x=0 the fiber contains exactly two indices, one the actual group identity, so the other component vanishes as well. This contradicts surjectivity of the C5 projection of the generating set T.

The three scans and final rank check were executed locally (the s=8 scan separately because the combined process hit a per-call time limit). No conjectural factorization or floating-point comparison is used.
