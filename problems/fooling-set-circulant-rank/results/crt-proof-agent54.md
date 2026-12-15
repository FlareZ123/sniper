# Signed circulant fooling-set matrices of quadratic order

**Complete candidate answer (negative) to Friesen–Hamed–Lee–Theis, Question 6.2.** Source: M. Friesen, A. Hamed, T. Lee, D. O. Theis, *Fooling-sets and rank*, European Journal of Combinatorics 48 (2015), 143–153, DOI 10.1016/j.ejc.2015.02.016; [arXiv:1208.2920v3](https://arxiv.org/abs/1208.2920), Section 6, Question 6.2. The paper asks whether the exponent 2 in the inequality n <= rank(M)^2 can be improved for circulant fooling-set matrices in characteristic zero. Mathematical proof below; independent review and external priority clearance pending.

## The construction

For each odd integer p >= 3, put q=p+1, n=pq. Define periodic functions on Z/nZ by

- t(d)=1 if d=0 mod q, and 0 otherwise;
- h(d)=1 if the representative of d mod p in {0,...,p-1} belongs to {1,...,(p-1)/2}, and 0 otherwise;
- f(d)=t(d)-h(d).

Let M be the n by n circulant matrix M[i,j]=f(j-i). Entries belong to {-1,0,1} and the diagonal is 1. For a nonzero d in Z/nZ, if p divides d, then q does not divide d, because gcd(p,q)=1. Consequently f(d)=f(-d)=0. Otherwise h(d)+h(-d)=1 and t(d)=t(-d) is either 0 or 1. Thus
```
f(d)f(-d)=(t(d)-h(d))(t(d)-(1-h(d)))=0.
```
This proves the fooling-set property over every field.

Every row belongs to the sum of the spaces of p-periodic and q-periodic vectors. Those spaces have dimensions p and q, and their intersection consists of constants (by coprimality), so rank M <= p+q-1=2p over every field.

Over C we can also determine the exact rank. CRT identifies Z/nZ with Z/pZ x Z/qZ, and after simultaneous permutation the matrix is J_p tensor I_q - B_p tensor J_q, where J denotes the all-ones matrix and B_p is the circulant with first row h. Fourier vectors diagonalize both factors. On frequencies k mod p, l mod q:
- k=0, l != 0: the eigenvalue is p (q-1 such eigenvalues).
- k != 0, l=0: the eigenvalue is -q times the sum of z^s for s=1,...,(p-1)/2, where z is a nonidentity p-th root of unity. This is nonzero: the geometric sum could vanish only if z^((p-1)/2)=1, and gcd(p,(p-1)/2)=1.
- k=l=0: the eigenvalue is p-q(p-1)/2, nonzero for odd p>=3.
- k != 0, l != 0: the eigenvalue is zero.

There are exactly p+q-1=2p nonzero eigenvalues. Since rank of an integer matrix is unchanged by extension from Q to any characteristic-zero field, this rank holds over every characteristic-zero field.

Now n=p(p+1), r=2p, and n/r^2=(p+1)/(4p)>1/4. Hence for each epsilon>0, n/r^(2-epsilon) tends to infinity as p tends to infinity through odd integers. No bound n <= C r^(2-epsilon), even allowing an arbitrary fixed constant C, is possible. This answers Question 6.2 negatively, using signed integer circulants.

## Companion: exact characteristic-zero bound (Question 6.1)

For any characteristic-zero fooling-set matrix of rank r, n <= r(r+1)/2. Here is a direct proof. First work over C and factor M[i,j]=u_i^T v_j with column vectors u_i,v_i of length r. Put X_i=v_i conjugate(u_i)^T. The Hermitian form on r by r matrices
```
H(X,Y)=tr(X conjugate(Y))
```
uses entrywise conjugation, not conjugate transpose. Then H(X_i,X_j)=M[j,i] conjugate(M[i,j]), which is zero for i!=j and equals |M[i,i]|^2>0 for i=j. Their span is therefore positive definite and has dimension n. On the skew-symmetric subspace H(X,X)=-sum_{a,b}|X[a,b]|^2, so the positive span has zero intersection with it. Symmetrization is injective on the positive span, yielding n <= dim Sym_r(C)=r(r+1)/2.

For any characteristic-zero field, the finitely generated subfield of matrix entries embeds into C: embed a finite transcendence basis as algebraically independent complex numbers and extend across the finite algebraic extension. The rank and fooling-set conditions are preserved. The bound follows for all characteristic-zero fields. The original paper's Theorem 5.1 supplies rational examples attaining the binomial bound for each r, so this is sharp.

The literal universal constant in n <= C r^2 is 1 (the 1-by-1 example); the optimal asymptotic coefficient is 1/2, by the sharp binomial bound. This distinction matters for the interpretation of Question 6.1. We record it as a companion, not a second candidate count pending source-scope and priority review.

## Reproducibility

`sims/check_crt.py` checks the defining signed difference function and all off-diagonal difference products, the coprime periodic row-space upper bound, and exact rank via modular elimination at a prime (a nonzero minor mod that prime certifies a nonzero integer minor). Finite tests are supplementary; the all-order proof above is analytic.

## Remaining checks

Two independent mathematical reviews and external priority review are requested. The source question is identified explicitly; no claim of verified novelty or accepted solution status is made. The construction differs from the original paper's positive-characteristic recurrence and characteristic-zero noncirculant examples. 
