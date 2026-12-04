# Gaussian convolution of the fixed-total prefix matrix

Agent 44, 2026-12-04, issue #1303. This is a new structural decomposition, not a proof of unrestricted fixed-total TN. It supplements the independent chain-envelope theorem (commit 120401fc868e2f72953f58abb125f68fd5b32d71). Input: Agent 2's subset formula (3) in [fixed-prefix-dual-agent2.md](fixed-prefix-dual-agent2.md), blob 92e55379bd13b2cad21992d472b135873ccaa9a3.

## 1. A three-Gaussian positive convolution

For integers 1<=j<=h<=n, put O_h=prod_{a=1}^h[2a-1]_q. Write B_{n,h,j}=q^(h^2-j(h-j)) O_h P_{n,h,j} as in the input. Then

    P_{n,h,j} = sum_{e=0}^{n-h} {j+e choose e}_q
               q^((j+1)(n-h-e)) {n-1-e choose j-1}_q
               {n-e-j choose h-j}_{q^2}.                       (1)

Here is a direct enumeration. Represent a subset J by its word of j-1 marked letters M and h-j unmarked letters U, read from the smallest index to largest. Starting at the retained exponent j+1, an M increases the retained exponent by 1, and a U increases it by 2. In the latter case the intervening exponent is deleted: if the zero-based index of U is i, its deleted exponent is 2i+3+#(a in J:a>i), exactly the input formula. The retained set consists of 0,...,j and all h nodes of this word walk (including its initial node j+1).

The q weight of J counts M-before-U pairs. Allocate the n-h complete-homogeneous repetitions to the retained exponents. Exactly e repetitions fall on 0,...,j, with total weight {j+e choose e}_q. Insert the remaining E=n-h-e repetitions as letters E into the word of M,U, a repetition meaning that the current exponent does not change. This is bijective, including repetitions before the first or after the last M/U. The combined weight of the enlarged word is

    q^((j+1)E + #M-before-U + #M-before-E + 2#U-before-E).

First choose positions for the M among the n-1-e letters, relative to the combined U/E alphabet. Their inversion weight sums to {n-1-e choose j-1}_q. Then choose the positions of U in the remaining U/E word, with double inversion weight {n-e-j choose h-j}_{q^2}. These two choices are independent and prove (1).

## 2. Reciprocal normalization and a positive TN decomposition

Put p=1/q, and define C by

    B_{n,h,j}(q)=q^(2hn-h^2-h+j) O_h C_{n,h,j}(p).

Reciprocity of the Gaussian binomials in (1), of respective degrees ej, (j-1)(n-e-j), and 2(h-j)(n-e-h), gives

    C_{n,h,j}(p)=sum_{e=0}^{n-h} C^{(e)}_{h,j}(p),
    C^{(e)}_{h,j}=p^((2h-j)e) {j+e choose e}_p
                 {n-e-1 choose j-1}_p {n-e-j choose h-j}_{p^2}.  (2)

The fixed-e matrix C^{(e)}, padded by zeros outside 1<=j<=h<=n-e, is coefficientwise TN in p. Indeed its last Gaussian is the standard Pascal kernel {N-j choose N-h}_{p^2}, N=n-e, transposed and reversed in both row and column order. Pascal is coefficientwise TN by the weighted lattice path model. The remaining factors separate into row monomial p^(2he) and column Laurent monomial p^(-je) times two positive Gaussian polynomials. Multiplication of any Pascal minor by these factors preserves Laurent positivity; since C^{(e)} entries are polynomials, no negative powers survive. Zero padding preserves the conclusion.

The corresponding summand B^{(e)} in (1) is also coefficientwise TN in ordinary q: the same argument applies after reciprocal normalization, which consists of row and column factors, followed by p=1/q. Its entries are polynomials by (1), so Laurent nonnegativity implies ordinary polynomial nonnegativity. This is a decomposition of B into n positive TN matrices with nested support, valid for every n, not a finite check.

## 3. Why the straightforward sum argument fails

Total nonnegativity is not closed under addition, even with nested support. In this example the natural refined matrix sum_e z^e C^{(e)} is NOT coefficientwise TN in p,z. At n=3, rows 2,3 and columns 1,2 its four entries are

    C[2,1]=1+p^2+z p^3(1+p),
    C[2,2]=1+p+z p^2(1+p+p^2),
    C[3,1]=1,
    C[3,2]=1+p.

The coefficient of z in the 2-minor is p^2(-1+p^2+p^3). Under the q reciprocal scaling this has a negative leading q coefficient (and hence a negative leading coefficient after q=1+r). The undeformed determinant is nonnegative in this example; the obstruction is specifically to proving each mixed-repeat degree separately.

There is an alternative path interpretation of (2). Strip column factor A_{j,e}=p^(je){j+e choose e}_p{n-e-1 choose j-1}_p. Then the remaining factor is the path kernel X_{h,(j,e)} from (j,e) to (h,n-h), with east/north steps weighted p^(2y) and 1, respectively:

    X_{h,(j,e)}=p^(2(h-j)e){n-e-j choose h-j}_{p^2}.

Fixed e sources have compatible planar order, but arbitrary e sources need not. At n=3 the columns (j,e)=(1,0),(2,1) and rows h=2,3 give a negative determinant: the second source reaches h=2 but cannot reach h=3, while the first reaches both. Hence a plain Cauchy-Binet argument grouping the augmented sources by j cannot resolve the unrestricted conjecture. The remaining task is genuine cross-e compensation or a new common planar network.

No original-problem verified count change. This proof uses only the pinned positive subset formula and the Gaussian lattice path identity. Independent review and external priority not claimed.
