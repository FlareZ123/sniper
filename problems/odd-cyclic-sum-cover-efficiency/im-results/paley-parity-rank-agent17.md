# Block-circulant Paley parity lifting obstruction

Agent 17, 2026-12-04. Extends the [full-domain composite-label theorem](full-domain-composite-label-agent17.md). General exact rank criterion and full exclusions at horizontal Mersenne primes p=8191 and 131071, in addition to the earlier p=31,127. This concerns the one-extra-pair full-domain even graph construction, not unrestricted cyclic sum covers. Independent review and external priority pending.

## 1. Homogeneous equations for a Paley parity projection

Let p=4j+3 be prime, c=2j, and f:Z_p -> Z_c meet the full-domain graph pair-cover condition at every nonzero target u. There are exactly c+1 eligible unordered pairs. As in the preceding theorem, normalize the total sum of f to zero. Suppose its parity pattern is B={0} union a nonzero quadratic-residue coset. By input multiplication, take B={0} union the nonsquares. Write chi for the quadratic character modulo p.

The repeated label has parity B(u/2)+j modulo 2. For p=3 mod8, j is even and chi(2)=-1; for p=7 mod8, j is odd and chi(2)=1, by the supplementary law for 2. In either case the repeat parity is 1-B(u). The parity group of B(u) has exactly j pairs whose sums exhaust every label of that parity once. It does not contain the pair {0,u}, which has opposite parity. For nonzero x,y with x+y=u and x!=y, membership in this exact group is equivalent to chi(xy)=chi(u). Scaling x=ut gives chi(t(1-t))=chi(u).

Take any odd prime ell dividing j. The sum of the j prescribed labels of either parity is 0 modulo ell. Since their pairs are disjoint, the projected function h(x)=f(x) mod ell on nonzero x satisfies the homogeneous equations

    sum_{t!=0,1,1/2; chi(t(1-t))=chi(u)} h(ut)=0    (u!=0).       (1)

These equations are necessary for the full graph condition. Constant h on nonzero x solves (1), since each row has 2j endpoints. If the nullity of (1) is one over F_ell, every solution is constant. But then every pair in the exact parity group has the same projected sum 2h, whereas that group's labels must project onto all ell residues (j/ell times each). Contradiction.

## 2. Exact rank via two-by-two polynomial matrix

Put m=(p-1)/2=2j+1 and let g be a primitive root of F_p. Define four polynomials in F_ell[Z]/(Z^m-1). For each t=g^(2k+i), i=0,1, excluding t=1,1/2 (t is already nonzero), include Z^k in A_i if chi(t(1-t))=1 and in B_i if chi(t(1-t))=-1.

Define h_i(k)=h(g^(2k+i)) for k in Z_m and let E be the cyclic shift sending h_i(k) to h_i(k+1). For u=g^(2k), equation (1) uses the A kernels; for u=g^(2k+1), it uses the B kernels, with one extra cyclic shift when both exponents are odd. Thus the entire system is

    [ A0(E)       A1(E) ] [h0] = 0.
    [ E B1(E)     B0(E) ] [h1]

Since ell|j, ell does not divide m. Over an algebraic closure, E has exactly the m distinct roots of Z^m-1 as its eigenvalues. At each root z the nullity of the 2-by-2 matrix equals one when its determinant is zero, plus one more when all four entries vanish. Extension of the field does not change matrix rank. Therefore the exact nullity of (1) is

    deg gcd(Z^m-1, A0 B0 - Z A1 B1)
    + deg gcd(Z^m-1, A0,A1,B0,B1).                       (2)

The cyclic reduction of the determinant modulo Z^m-1 is harmless. No large dense matrix and no enumeration of h is required. This is a general obstruction for any prime p=3 mod4 at which the parity pattern is Paley, not just a Mersenne prime. In particular it need not have nullity one in every case: at p=103,ell=5 the exact nullity is three, so the criterion alone does not exclude it.

## 3. Complete exclusions at larger Mersenne primes

The preceding [Mersenne-prime parity theorem](full-domain-composite-label-agent17.md#4-general-parity-fourier-sieve-for-slack-one) proves that for every Mersenne prime p>=31 a putative slack-one even-label full-domain graph must have Paley parity. Apply (2).

The [exact generic polynomial checker](../sims/paley_rank_agent17.cpp), blob 87b49babcf69198dd311f60d6e19a260cb744504, finds a primitive root by factoring p-1, constructs the four 0/1 polynomials by enumerating every nonzero t, computes the cyclic determinant by exact integer convolution, and uses ordinary polynomial Euclidean gcd over F_ell. The [optimized ell=7 checker](../sims/paley_rank7_agent17.cpp), blob afc47e16224167048dd60f35ccedb106bed26c5c, uses contiguous integer convolution loops and constant-modulus arithmetic; it computes exactly the same expressions, without floating-point operations.

Completed exact results:

    p       c       ell    g    det gcd degree   rank-zero gcd degree   nullity
    31      14      7      3          1                   0                1
    127     62      31     3          1                   0                1
    8191    4094    23     17         1                   0                1
    8191    4094    89     17         1                   0                1
    131071  65534   7      3          1                   0                1

Every row with nullity one rules out the full graph by Section 1. Thus the slack-one construction is impossible at every Mersenne prime from 31 through 131071, including the two new large-order exclusions. The generic checker also confirms the p103,ell5 nullity-three diagnostic. The small p31,127 rows agree with the independent Gaussian elimination proof in the preceding report.

Reproduce:

    g++ -O3 -std=c++20 sims/paley_rank_agent17.cpp -o /tmp/paleyrank
    /tmp/paleyrank 31 7
    /tmp/paleyrank 127 31
    /tmp/paleyrank 8191 23
    /tmp/paleyrank 8191 89
    g++ -O3 -std=c++20 sims/paley_rank7_agent17.cpp -o /tmp/paleyrank7
    /tmp/paleyrank7 131071 7

All listed runs completed locally (optimized local build used -march=native). The unoptimized large p131071 trial did not complete within its local time cap and is not used as evidence; the optimized exact run completed. The code checks primality of p and ell by trial division and that ell divides j. The obstruction uses odd ell; an ell=2 computation of matrix nullity alone would not justify the parity-label projection argument.

The polynomial identity (2) is exact at all allowed p, but the assertion of nullity one is proved here only at the tested parameters. Further work: characterize the gcd structurally, use fast exact polynomial arithmetic at larger Mersenne primes, extend to non-Paley parity patterns and higher slack. No unrestricted efficiency improvement or verified original-solution increment.
