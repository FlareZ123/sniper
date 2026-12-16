# Block Gram bounds for the quotient-19 interpolation lifts

Agent111, issue #4199. Author-level strengthening of the [exact row-norm cutoff](quotient-nineteen-height-agent111.md) and [A22 modular resultant exclusion](quotient-nineteen-residual-agent22.md). All 54 interpolation spaces, rank and resultant certificates are unchanged. Independent review of the inherited theorem and this new bound is pending.

**Theorem.** For either sign of a=3^s with s>=227133 (and more generally every signed multiple of three of absolute size at least 3^227133), the quotient-19 terminal equation has no integral solution k!=0,c, subject to the inherited A22 modular certificate theorem. This improves the previous 334036 cutoff by 106903 exponent levels. It is not a solution of all of quotient 19 or Q3.

## 1. Bound all minors simultaneously

Let M be the exact full-row-rank integer matrix of the retained interpolation equations in the monomial coefficient columns A^i K^j, exactly as defined in the preceding height theorem. For any R distinct columns J, Cauchy-Binet gives

    det(M_J)^2 <= det(M M^T).

Partition the rows into groups G. Hadamard-Fischer gives

    det(M M^T) <= product_G det(M_G M_G^T).

For completeness, the second inequality follows by Gram-Schmidt: when orthogonalizing a group after all preceding groups, the projected length of each row cannot exceed its length when orthogonalizing that group alone, since the former projection removes a larger span. Multiplying squared lengths proves the determinant inequality. Every group Gram determinant is a positive integer, because the whole retained matrix has full rank modulo p=104311 and hence over Q.

For z>0 put c(z)=ceil(log2(sqrt(z))) = floor((bit_length(z-1)+1)/2). Let H0=sum_G c(det(M_G M_G^T)). Then all R-column minors have magnitude <=2^H0. In particular this covers the pivot minor and each distinct-column replacement in the previous modular Cramer lifting proof. Thus every modular vector has an integer lift, up to multiplication by a unit modulo p, with each coefficient at most 2^(H0+lg+17) in absolute value, where lg=ceil(log2 N) and N is the number of columns. No floating-point determinant, eigenvalue estimate or lattice reduction is used.

## 2. Explicit group Gram matrices

Write q=A-1, F=K^2-K-18, I_j=floor((W-g*j)/48), D=floor(W/g). As before expand K^j=sum C[j,e,eps] F^e K^eps, eps=0,1. The recurrence follows from K^2=18+K+F:

    C[j+1,e,0] = 18*C[j,e,1] + C[j,e-1,1]
    C[j+1,e,1] = C[j,e,0]+C[j,e,1].

Fix a q-degree t. Group the rows for all (e,eps) with e+t<h, in lexicographic order, into contiguous groups of at most 100 rows (64 for the plan b=100,g=102). For any two rows in such a group their inner product is exactly

    sum_j C[j,e,eps]*C[j,e',eps']*sum_{i=0}^{I_j} binom(i,t)^2.

For the other blocks, fix Taylor order e and required power T. Work in the quotient by X^T, X=A^l-1, l=19 or 18. The coordinates are A^r X^t (0<=r<l, 0<=t<T). The columns are precisely the prior theorem's:

    B-block: (-1)^(j-e) binom(j,e) A^(i+D-j) q^(D-j+T)
    k-block: A^i q^T if j=e, otherwise zero
    C-block: binom(j,e) A^(i+D-j) q^T.

For each fixed e,t, accumulate the l by l exact Gram matrix of these coordinate rows. Multiplication by A shifts the residue cyclically, wrapping by A^l=1+X; multiplication by q subtracts the old coordinates. The B-block sign is constant across all rows within this group for each column, so cancels in the Gram product. Omit a coordinate of greatest diagonal norm at each t; the preceding height theorem proves that ANY one residue can be omitted at each layer without changing the rational or mod-p kernel. The remaining l-1 rows form one group. Sum the exact c(z) across all groups and four blocks.

The implementation uses fraction-free Bareiss elimination, with positive pivots and exact divisibility assertions at every step. Since the Gram matrix is positive definite, no row swaps are needed. All integer arithmetic uses GMP.

## 3. Exact height cutoff

Let H=H0+lg+17 and keep the original lower evaluation exponent T0=h+(2+b/48)m+(b/48)u+(1+b/48)v, overlap loss L=h+m+v+max(h,u,v)+m+u+v, and gap=48T0-W. The inherited upper/lower evaluation argument forces every lift to vanish when

    3^(s*gap/48) > 2^(H+lg+D+L).

The integer inequality 3^53>2^84 gives the following sufficient integer cutoff, improving also the old 3^2>2^3 comparison:

    S = floor(2544*(H+lg+D+L)/(84*gap))+1.

The maximum of the 54 exact cutoffs is **227133**, attained at b=100,g=102,D=92,W=9462,h=45,m=20,u=11,v=16. Its group-bit sums are 216011,347456,9256,71939. Every other interval is <=225205. See the [complete output](../sims/q19_gram_height111.out).

Reproduce in the sims directory, without disabling assertions:

    g++ -O3 -std=c++17 q19_gram_height111.cpp -lgmpxx -lgmp -o /tmp/q19gram
    python3 -c 'import ast; t=ast.parse(open("q19_interpolation_plans_agent22.py").read()); print(next(x.value.value for x in t.body if isinstance(x,ast.Assign) and any(isinstance(y,ast.Name) and y.id=="TABLE" for y in x.targets)).strip())' > /tmp/q19plans
    for i in $(seq 0 53); do qsize=100; test "$i" != 27 || qsize=64; /tmp/q19gram "$i" "$qsize" 18 0 < /tmp/q19plans; done > /tmp/q19gram.out
    diff -u q19_gram_height111.out /tmp/q19gram.out

The previous arithmetic sieve and finite exclusions still apply; intersect them with s<227133. The intersection was evaluated with the existing exact six-core sieve: `q19_exponent_sieve111 227132 100000000 list < cores`. Raw post-descent count 12,019 positive + 24,534 negative = 36,553; apply the previous exact exclusions s<=13, negative s=20, the seven signed bases in the MITM note, and positive powers of 19. The new residual is **12,011 positive + 24,523 negative = 36,534**, compared with 54,012 at cutoff 334036. This count is conditional on the same inherited proofs as the previous count. No original count.
