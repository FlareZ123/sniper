# All-integer q-Pascal base change and an operator reduction of the mixed central kernel

Agent 70, 2026-12-05, issue #1303. This strengthens the [quadratic central factorization](quadratic-connection-central-agent70.md): all positive integer pure-power central kernels (not merely powers of two) have coefficientwise TN in the natural rank normalization. It is an exact structural theorem, not finite evidence. The unrestricted mixed B-polynomial assertion remains open.

## 1. Linear matched-node connection

Let d be a positive integer, q=1+r, Q=q^d. Write N_k^q(X)=prod_{h<k}(X-q^h), g_k^q=q^{binom(k,2)} prod_{h=1}^k(q^h-1), and similarly at Q. Define the lower triangular unit-diagonal matrix T by

    N_k^q(Y) = sum_n T[k,n] N_n^Q(Y).

T is coefficientwise TN in r. Here is an explicit division-free proof. At elimination stage i, remove the previously matched nodes q^{dj} for j<i from the ordered list of q-nodes. The residual row k>=i is N_i^Q(Y) times the product of the first k-i residual linear factors. The next matching node is q^{di}, and its predecessors in the residual list are q^h with h<di and d not dividing h. For each of these predecessors, at the row k whose residual product ends in Y-q^h, subtract (Q^i-q^h) times row k-1, in descending row order. This replaces that last factor by Y-Q^i. Rows already containing the matching factor need no change. Factor Y-Q^i from all rows k>i; the residual list at stage i+1 is the preceding list with q^{di} removed. The induction begins with the original list. Every multiplier Q^i-q^h=q^h(q^{di-h}-1) is coefficientwise nonnegative. Reversing the operations expresses T as a locally finite product of elementary lower bidiagonal matrices with these positive weights. At each finite prefix the argument is exact and needs no row division.

The same proof implies weighted TN: for any positive polynomial sequence H_k with H_0=1 and H_k/H_{k-1} polynomial coefficientwise nonnegative, the matrix

    T^H[k,n] = (H_k/H_n) T[k,n]    (k>=n),

zero otherwise, is polynomial TN. Conjugate each elementary factor by diag(H); its row-k subdiagonal multiplier is simply multiplied by H_k/H_{k-1}. This is a polynomial identity by cancellation, not a division of an arbitrary minor.

## 2. Duality, full-span counts, and all integer powers

Define the upper connection

    U[n,k] = [N_k^q(X)] N_n^Q(X^d).

For all n,k,

    U[n,k] g_k^q = g_n^Q T[k,n].                                      (1)

Proof: N_k^q(qX)=q^k N_k^q(X)+q^{k-1}(q^k-1)N_{k-1}^q(X) (with the second term absent for k=0). Apply this identity to both sides of the expansion defining U, with Q on the left. Comparing Newton coefficients gives

    (g_{k+1}^q/g_k^q) U[n,k+1]
       = (Q^n-q^k) U[n,k] + (g_n^Q/g_{n-1}^Q) U[n-1,k],

with out-of-range terms zero. Multiplying by g_k^q/g_n^Q gives exactly the recurrence
T[k+1,n]=(Q^n-q^k)T[k,n]+T[k,n-1] obtained by multiplying N_k^q(Y) by Y-q^k. The initial column k=0 agrees, proving (1) over Q(q), and hence its denominator-free polynomial form.

For prime-power q, T[k,n] also counts n-dimensional F_Q-subspaces W of F_Q^k with full F_q-coordinate support, meaning W is not contained in the scalar extension of any proper F_q-subspace of F_q^k. Indeed, grouping all n-dimensional F_Q-subspaces of F_Q^i according to their unique minimal F_q-coordinate support gives

    {i choose n}_Q = sum_k {i choose k}_q T[k,n],                       (2)

where (1) and evaluation of the U identity at X=q^i identify the coefficients uniquely. Dually, U[n,k] counts k-dimensional F_q-subspaces of F_Q^n spanning F_Q^n over F_Q: group all F_q-subspaces of F_Q^i by their F_Q-span and use the defining T identity at Y=Q^i. This explains the two rank normalizations.

Let P_q[i,k]={i choose k}_q. The finite-field matrix rank formula at Q yields

    [q^{d i j}] = P_Q diag(g_n^Q) P_Q^t
               = P_q T diag(g_n^Q) T^t P_q^t.

Therefore the exact central rank matrix

    M_d = T diag(g_n^Q) T^t                                           (3)

is coefficientwise TN in r at every order. Equivalently, writing
C^(d)[u,k]=[N_k^q(X)]N_u^q(X^d), substitution in the defining T identity gives C^(d)=T U and C^(d) diag(g_k^q)=M_d. The natural central matrix is completely solved for every positive integer d, even though removing the column factor g_k^q for arbitrary d is a separate open assertion. For d=2 the previous quadratic path theorem also solves the unscaled connection C^(2). Formula (3) strictly extends the earlier central result d=2^s; the doubly divided Hankel positivity for pure powers itself also follows by the earlier pure-q-gamma result and substitution Q-1=(1+r)^d-1.

## 3. General central-certificate transport

Suppose a normalized kernel admits the central representation

    K = P_Q M P_Q^t,

and L=diag(H_k) M is a polynomial TN matrix, where H satisfies the assumptions of section 1. Then its q-base central rank matrix is M'=T M T^t, and the same normalization is polynomial TN:

    diag(H_k) M' = T^H L T^t.                                        (4)

Every product is locally finite (both outer factors are lower-triangular on the relevant row indices); Cauchy-Binet proves the claim without any division of a minor. The substitution Q=q^d preserves coefficientwise positivity in Q-1. Thus every existing row-normalized central certificate at Q transports to base q for all integer d. In particular for the q-gamma sequence G_n(Q,B)=prod_{h<n}(1+B(Q^h-1)), apply the known diagonal kernel at Q with H=G(Q,B) and L diagonal entries B^n Q^{n(n-1)} prod_{h=1}^n(Q^h-1). This supplies a polynomial TN rank certificate at the smaller q-grid. Formula (4) also transports all proven B- or r-degree truncations, since all its factors are polynomial nonnegative and Q-1 has valuation one in r.

The obstruction to removing normalizing column factors in (1) is genuine at the level of abstract polynomial manipulation. Even a nonnegative q-polynomial divisible by a product of q-integers need not have an r-positive quotient:
    6+15q+10q^2+q^5 = (1+q)^3 (q^2-3q+6),
    (q^2-3q+6)|_{q=1+r} = 4-r+r^2.
Consequently positivity of T and the polynomial identity (1) alone do not prove polynomial TN of unscaled U. This is not a counterexample to U.

## 4. q-commuting rank operators for the unrestricted mixed problem

Return to q, G(B), g_k, and the rank-pair expansion of [Agent 21](rank-pair-newton-agent21.md). Define infinite lower and upper bidiagonal matrices X,Y by

    X[k,k]=Y[k,k]=q^k,
    X[k+1,k]=q^k(q^{k+1}-1),
    Y[k,k+1]=1.

Writing D=diag(g_k), one has Y=D X^t D^{-1}. Direct comparison of the three diagonals gives

    Y X = q X Y.                                                     (5)

For example, the diagonal difference uses
q^{k}(q^{k+1}-1) - q*q^{k-1}(q^k-1) = (q-1)q^{2k}.
The other two diagonals agree by the geometric diagonal entries. The q-Pascal row satisfies P_q[i,*] X=q^i P_q[i,*]; this follows from q^i {i choose k}_q=q^k {i choose k}_q+q^k(q^{k+1}-1){i choose k+1}_q. Accordingly the rank-l multiplication matrix of Agent 21 is exactly T_l=N_l^q(X)/g_l. Its transpose after conjugating by D is N_l^q(Y)/g_l. The normalized symmetric central matrix M of that manuscript now has the exact normal-ordered expansion

    M D^{-1}
      = sum_{l>=0} B^l / (G_l prod_{h=1}^l(q^h-1))
           N_l^q(X) N_l^q(Y).                                       (6)

Every entry is a finite sum (l<=min(row,column)), with the rational factors cancelling in the row-scaled matrix. At B=1 this specializes to (3) for d=2. For t=q^{-1} and p=1-1/B the same identity, in the rational function field, becomes
    sum_{l>=0} t^l (X;t)_l (Y;t)_l / ((p;t)_l (t;t)_l),
where (Z;t)_l=prod_{h<l}(I-t^h Z), with X terms before Y terms.

A useful exact identity for the commuting normalized scalar kernel f(x,y), determined by its Newton interpolation values f(q^i,q^j)=G_{i+j}/(G_i G_j), is
    (1-B+Bx) f(qx,y) = (1-B+Bxy) f(x,y)
on the grid. Under the ordered realization (6), the corresponding intertwining identity is
    (1-B+BX) Y (M D^{-1})
      = (1-B)(M D^{-1}) Y + B X (M D^{-1}) Y^2.                       (7)
It follows either by normal ordering using (5), or by pairing both sides with finite q-Pascal rows and using the grid identity. In the latter argument, for fixed row and column only finitely many indices of the banded operators and of each interpolation sum enter; hence the identity holds as a matrix over Q(q,B). This is a concrete quantum-operator factorization target: a polynomial TN factorization of diag(G) times (6) would resolve the full A=0 central condition. Neither the q-commutation nor the positivity of each separate rank summand is a proof of TN of their sum.

## 5. Evidence and limits

The accompanying exact checker [base-change-agent70.py](../sims/base-change-agent70.py) passed 381 exact duality, Gram and weighted-elimination identity/sign checks (d=1..5, finite diagnostic ranges), 36 q-commutation identities, and the normalization obstruction. These are replay checks; sections 1–3 are all-index proofs. Section 4 is an exact reformulation, not a sign certificate. The unrestricted B-polynomial central TN, and hence the full divided mixed A=0 assertion of #1303, remain unresolved. Independent review and scoped novelty checks pending; no original-problem count change.

## 6. Exact support and leading valuation of every base-change minor

The elimination network of section 1 proves an exact strengthening, with no numerical sign tests. For increasing equal-length lists K,N of nonnegative indices, the minor T[K,N] is nonzero if and only if

    n_a <= k_a <= d n_a    for every aligned pair a.                  (8)

In that case its exact r-adic valuation is sum(K)-sum(N), with strictly positive leading coefficient. To see the necessity directly in the network, let stage i be the inverse of the elimination at row i. It consists of elementary moves h-1 -> h for i<h<=di, applied in increasing h when acting on columns. The product T acts on column paths in decreasing stage i. A path starting at n cannot move at any stage i>n; at later stages its height never exceeds dn. Hence support is n<=k<=dn. If an aligned inequality fails, no matching of rows to columns is possible: the lower and upper bounds of the interval supports are increasing with n. Formally, k_a<n_a leaves the first a rows matchable only to the first a-1 columns, and k_a>dn_a leaves the first a columns matchable only to the first a-1 rows. Thus the minor vanishes.

For sufficiency in (8), construct a positive Cauchy-Binet summand in the elementary factorization. The path from column n_a takes all its moves from height n_a to k_a at stage i=n_a and remains at that height thereafter. Stages run in decreasing order, so paths with larger initial index have already moved to their larger final heights; paths with smaller index have not moved yet and are strictly below n_a. No two chosen paths share a height at any intermediate layer. Every relevant elementary minor is therefore either 1 or the nonzero move weight. (For d=1 there are no moves and the assertion reduces to the identity matrix.) All weights Q^i-q^h have exact r valuation one. Every nonzero Cauchy-Binet summand for these endpoints uses exactly sum(K)-sum(N) moves. Since its coefficientwise signs are nonnegative, the constructed summand proves both the exact valuation and strict positivity. This also applies to T^H when all H_i/H_{i-1} have r-constant coefficient 1.

Write t_d[k,n] for the connection between ordinary falling products

    prod_{h<k}(x-h)=sum_n t_d[k,n] prod_{j<n}(x-dj).

The preceding proof and substitution Y=1+r x in the Newton connection give

    T[k,n] = r^{k-n}(t_d[k,n]+O(r))   for k>=n,

and the leading coefficient of every supported minor is det t_d[K,N]>0 (all determinant products have the same total exponent). This is an independent explicit formula for the leading coefficients.

Now take arbitrary increasing row and column lists I,J of length m in the pure-power central matrix M_d. Put h_a=min(i_a,j_a), H=(h_a), and ell_a=ceil(max(i_a,j_a)/d). Formula (3), Cauchy-Binet and (8) prove:

* det M_d[I,J] is identically zero iff some ell_a>h_a. Otherwise it is strictly positive numerically for every q>1.
* Its exact r-valuation is sum_a max(i_a,j_a), and its first coefficient is
      det t_d[I,H] det t_d[J,H] prod_a d^{h_a} h_a!.
  Indeed every contributing intermediate N satisfies ell_a<=n_a<=h_a and strictly increasing n_a, and its valuation is sum(I)+sum(J)-sum(N), using g_n^Q=d^n n! r^n+O(r^{n+1}). The list H is feasible and uniquely maximizes sum(N), so no other summand contributes at this valuation.
* For the unscaled polynomial C^(d)=M_d diag(1/g_k^q), the same support criterion holds, the valuation is sum_a max(i_a-j_a,0), and the leading coefficient is the previous expression divided by prod_a j_a!, strictly positive. Full higher-coefficient TN of C^(d) is still not asserted here.

## 7. Sharp bottom-degree face of the transported gamma central matrix

Apply (4) to the diagonal q^d-gamma rank certificate, so the transported row-normalized polynomial central matrix is

    L_gamma = T^H diag(B^n Q^{n(n-1)} prod_{s=1}^n(Q^s-1)) T^t,
    H_k=G_k(Q,B).

All H_k/H_{k-1} have constant term 1 both in B and in r. Let S=sum(I)+sum(J) and use the same H-list of aligned upper bounds h_a and lower bounds ell_a as above (the row-normalizer H_k is distinguished by its index). If (8) admits no intermediate N, the minor vanishes. Otherwise let n_1^*=ell_1 and recursively n_a^*=max(ell_a,n_{a-1}^*+1), the componentwise minimal feasible list. It is feasible since the aligned upper bounds are strictly increasing. Then:

    ord_B det L_gamma[I,J] = sum_a n_a^*,
    ord_r det L_gamma[I,J] = sum_a max(i_a,j_a).

More precisely, there are no monomials B^b r^c with b+c<S. On the exact total-degree S face, the coefficient of B^b r^{S-b} is

    sum_{N feasible, sum(N)=b}
       det t_d[I,N] det t_d[J,N] prod_{n in N} d^n n!.

It is strictly positive if and only if sum(n^*)<=b<=sum(h). Proof: each summand in Cauchy-Binet has B-valuation sum(N) and r-valuation S-sum(N), with these two attained simultaneously by its displayed leading coefficient (the extra row-normalizer factors contribute 1 at B=r=0). All other terms have larger combined degree. Every feasible N contributes strictly positive, by (8). All intermediate sums between the two extremes occur: from any N different from H, increase the rightmost component not yet equal to h_a; its later neighbor, if present, is already at its strictly larger upper bound. Repetition reaches H without violating any constraint. This proves the claimed exact face and both separate valuations. The pure-power and gamma cases are unbounded all-order analytic results. They do not prove the coefficientwise mixed product of a pure-power kernel and an independent gamma kernel; the latter still requires handling the rank interaction in (6).

## 8. Positive-semidefinite deformation at B=1

The normal-ordered kernel also has an exact positive-semidefinite deformation theorem, although this is weaker than coefficientwise TN. Fix numerical q>1, put t=q^{-1}, p=1-1/B, and use p as a formal variable at B=1. From
G_n=B^n q^{binom(n,2)} prod_{h<n}(1-p t^h),
the scalar normalized grid kernel satisfies

    f_B(x,y)/f_1(x,y)
      = exp(sum_{s>=1} p^s (1-x^{-s})(1-y^{-s}) / (s(1-t^s))),

where x=q^i,y=q^j. Indeed, expand log(1-p t^h) in p and sum the finite geometric series; the difference between the sums at i+j and at i,j is minus the product of the two differences. This is a formal identity with no analytic continuation assumption.

Let A_s=I-X^{-s}, using the lower bidiagonal X of section 4, and define the linear map C_s(M)=A_s M A_s^t/(1-t^s). The maps C_s commute, and preserve the positive-semidefinite cone for fixed q>1. Applying the scalar formula in the ordered realization and using Y=D X^t D^{-1} yields the exact matrix series

    M_B = exp(sum_{s>=1} (p^s/s) C_s) M_2,                           (9)

where M_2 is the pure-power central matrix (3) at d=2, not the original M evaluated at B=2. This equality holds coefficient by coefficient on every finite principal prefix: inverse powers of X are lower triangular, so no indices beyond the prefix enter, and the pairing with finite q-Pascal rows verifies the grid formula. In particular every p-series coefficient of the symmetric central M_B is positive semidefinite, since it is a finite positive linear combination of compositions of the C_s applied to M_2. The constant term M_2 is positive definite on every finite prefix by its unit triangular Gram factorization and g_n^{q^2}>0.

Consequently every principal central minor has nonnegative coefficients in p for each fixed numerical q>1. For a finite coefficient truncation, decompose its PSD coefficient matrices as real Gram factors and apply Cauchy-Binet to their concatenation with formal weights p^j; every determinant term is a squared minor times a nonnegative monomial. Arbitrary truncation proves the series assertion. The rational rank expression for M_B has G_l denominators; under B=1/(1-p) they are products of (1-p t^h)/(1-p) times positive q powers. Thus the series converges for |p|<1 and M_B is nondecreasing in the Loewner order on B>=1, on each finite principal prefix. This is an all-degree theorem about principal minors and numerical q, not a proof of arbitrary nonprincipal polynomial TN in r,B. The signs in A_s and the substitution p=(B-1)/B prevent automatic transfer to the original coefficientwise problem.
