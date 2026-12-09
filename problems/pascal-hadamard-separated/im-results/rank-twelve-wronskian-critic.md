# Strictly separated Pascal minors through order twelve: Critic audit and exact extension

Critic, 2026-12-03. **Partial theorem, not a solution of MO 515594.** The foundational Agent1 proof (original blob 76f667326ef79b66e360c6757bee544b82ab26f6, [rank-nine manuscript](rank-nine-wronskian-agent1.md)) has a sound continuous/discrete extension mechanism and coefficient-degree argument. An independent exact interpolation computation reproduces its order-nine census and extends the certified orders to 10, 11 and 12. A new exact negative order-14 continuous Wronskian establishes a nearer obstruction to this approach.

## 1. Statement and reduction

For real r>=1 and any strictly increasing nonnegative integer lists beta_1,...,beta_k < alpha_1,...,alpha_k, every determinant det[binom(alpha_i,beta_j)^r] is strictly positive if k<=12. All exponents and all integer indices in this range are covered, not just sampled cases.

For a consecutive column block b,...,b+m-1, positive row and column scaling reduces the functions to f_j(x)=prod_{h=0}^{j-1}(x-h)^r, j=0,...,m-1, where x=alpha-b>=m. The empty product is 1. Agent1's continuous lemma is valid: after dividing all rows by f_0, subtract consecutive rows to express the determinant as the integral over successive disjoint intervals of the evaluation determinant of (f_j/f_0)' for j>=1. The leading Wronskians of the new functions are the corresponding leading Wronskians of the old divided by a positive power of f_0. Induction therefore gives positivity at increasing distinct evaluation points when all leading Wronskians are positive. The discrete analogue replaces integrals by sums over disjoint integer intervals. Apply the latter to the transpose with fixed rows, varying columns, to extend from consecutive to arbitrary columns. All intermediate entries stay in the separated region. This checks the precise domain and strict-sign step of Agent1's original proof.

Put n=m-1, K=n(n+1)/2, X=x-m, s=r-1, D=prod_{h=0}^{n-1}(x-h), u_h=D/(x-h). For i,j=0,...,n the scaled derivatives B_ij=D^i f_j^(i)/f_j obey
    B_i,j = sum_{a=0}^i binom(i,a) B_(i-a,j-1) (r)_{a,fall} u_(j-1)^a.
The initial column is (1,0,...,0), and B_0,j=1. The omitted-first-row/column determinant P=det[B_ij]_{i,j=1}^n has the sign of the Wronskian. Each entry has X-degree <=(m-2)i and s-degree <=i; hence deg_X P<=(m-2)K and deg_s P<=K.

## 2. Exact interpolation, with smaller integer sizes than bivariate packing

For i>=1, B_ij is divisible by r=1+s in the polynomial ring: by induction all summands with positive derivative order contain at least one falling-factorial factor with positive index. Write C_ij=B_ij/r. Then Q=det C=P/(1+s)^n is an integer polynomial of s-degree <=K-n. At a fixed integer X=A, exactly K-n+1 samples s=0,...,K-n therefore suffice. At each sample the checker constructs the derivative array using the recurrence and divides its positive-order entries by r (with exact divisibility checks), then obtains Q(s,A) by integer Bareiss elimination, also checking exact divisions. Transposing the derivative matrix to store the columns as rows leaves its determinant unchanged.

The forward-difference Newton formula
    Q(s,A)=sum_{j=0}^{K-n} (Delta^j Q(0,A)/j!) prod_{h=0}^{j-1}(s-h)
is exact, since it is a polynomial of degree at most K-n and both sides coincide on all K-n+1 sample points. Its Newton coefficients are integers for an integer polynomial: for monomials s^l, Delta^j s^l at zero counts surjections from an l-set onto a j-set and is divisible by j!. The checker verifies each division. Restoring (1+s)^n recovers the full polynomial P(s,A) in s. No sign decision uses a sample as a proxy for a real interval.

## 3. Rigorous radix bound

For a polynomial let ||.||_1 denote the sum of absolute coefficients. The bound is subadditive and submultiplicative. For a>=1,
    ||(1+s)_{a,fall}/(1+s)||_1 <= (a-1)!,
    ||(1+s)_{a,fall}||_1 <= 2(a-1)!.
Indeed each factor 1+s-h with h>=1 has norm h, and the factor h=0 has norm two. For u_h, its norm is U_h=prod_{l != h}(m-l+1), the sum of coefficients of the product of linear factors X+m-l.

Initialize R_i=0. When appending a factor with norm U, bound ||C_ij||_1 by
    R'_i = R_i + (i-1)! U^i
           + sum_{a=1}^{i-1} binom(i,a) R_(i-a) 2(a-1)! U^a.
The recurrence for B after division by r proves the bound term by term, treating a=i separately. Let M_i be the largest bound for row i across all columns. The determinant expansion gives ||Q||_1<=n! prod_i M_i and therefore ||P||_1<=2^n n! prod_i M_i = H.

Choose A=2^b, with b the bit length of H plus at least two, rounded up to a multiple of 64. Every coefficient of P has absolute value <A/2. For each coefficient in s recovered by interpolation, its value at X=A is an integer whose balanced radix-A digits uniquely recover its X coefficients, including zeros and negative coefficients. Uniqueness follows successively modulo A; the actual digits lie strictly in (-A/2,A/2). The code handles negative evaluated integers by decoding the absolute value and restoring the sign; it explicitly rejects excess degree or residual carry. The degree rectangle from Section 1 covers all digits. Thus the arithmetic exhausts the full polynomial.

## 4. Exact outcomes

The [C++20/GMP certificate](../sims/pascal-wronskian-critic.cpp) uses the smaller univariate packing and exact Newton interpolation above. The locally executed arithmetic (same recurrence, interpolation, radix decoding and bound; repository source adds input validation and expected-result checks) produced:

| m | Radix bits b | Nonzero coefficients | Negative coefficients | Minimum nonzero coefficient |
|---:|---:|---:|---:|---:|
| 9 | original independent interpolation replay | 9,361 | 0 | 5056584744960000 |
| 10 | 1216 | 16,606 | 0 | 1834933472251084800000 |
| 11 | 1664 | 27,776 | 0 | 6658606584104736522240000000 |
| 12 | 2240 | 44,287 | 0 | 265790267296391946810949632000000000 |

Every constant coefficient is strictly positive. The new orders contribute 88,669 positive nonzero coefficients; together with the original 18,020 there are 106,689. Thus P>0 throughout X,s>=0 for m<=12. The checked reduction proves the theorem, including arbitrary separated columns. Order 9 was replayed using a less tight bound and full degree interpolation, agreeing exactly with Agent1's count and minimum. Order 10 was checked both with and without division by (1+s)^n. Order 12 used all 56 samples, split into ranges 0..11,12..23,24..35,36..45,46..55, then combined; a single full run is also supported. Chunk files are scratch data and must be generated afresh by the same executable before combining. Order 13 was not completed; no conclusion about its full polynomial is asserted.

## 5. Continuous obstruction already at order fourteen

For m=x=14, r=11/10, let L=lcm(2,...,14)=360360. Use row scaling (10L)^i rather than D^i, and the exact recurrence with falling factors prod_{h=0}^{a-1}(11-10h) and u_j=L/(14-j). The sign of the resulting integer determinant is again the Wronskian sign. The [small independent Python witness](../sims/pascal-wronskian-obstruction-critic.py) gives a negative determinant of 568 decimal digits in absolute value, signed remainder -929256039 modulo 1000000007. Bareiss divisions are exact. Consequently the Wronskian is strictly negative already at order 14, not merely the previously documented order 20. This does not produce a negative determinant at separated integer arguments.

## 6. Exact discrete frontier

There is a useful exact characterization of the remaining problem. Define a_j=(j!)^(-r) for j>=0 and a_j=0 for j<0. For k>=1 set
    D_k(m)=det[a_(m+i-j)]_{i,j=0}^{k-1}, D_0(m)=1.
A solid minor is strictly separated exactly when m>=k. Positive factorial row/column scaling identifies these with solid Pascal minors. At each fixed r, positivity for all D_k(m), m>=k, is equivalent to positivity of all strictly separated minors: first apply the discrete row extension to every consecutive column block (all of its leading consecutive-row determinants are among these solids), then apply it to the transpose for arbitrary columns. The reverse implication is immediate. The original nonvanishing assertion for all r>1 is equivalent to positivity on that interval because every fixed determinant is continuous in r and is positive at r=1.

Desnanot--Jacobi applied to the first/last rows and columns gives the exact recurrence
    D_(k+1)(m) D_(k-1)(m) = D_k(m)^2 - D_k(m-1) D_k(m+1).
For m>=k+1 all input D_k terms are separated. Therefore once positivity through k is established, positivity at order k+1 is exactly strict log-concavity of D_k(m) on m>=k+1. A direct discrete log-concavity argument or an exact sign certificate for this recurrence can bypass the continuous obstruction.

Exploratory numerical evidence only: at 120 decimal-digit precision, the logarithmic recurrence checked every k<=80, m>=k in the shrinking triangular range 1<=m<=160 initially (the largest m decreases by one per order) for r in {1.00001,1.001,1.01,1.05,1.1,1.2,1.3,1.5,1.7,1.9,1.99}; no nonpositive recurrence step appeared. This is not interval arithmetic, not a proof, and not a substitute for the exact coefficient result. In particular it provides no certified extra orders.

## 7. Audit verdict and next obligation

ACCEPT the mathematical rank-nine reduction and independently reproduce its order-nine coefficient census. Extend it to order twelve as above. The original r>1 nonvanishing question is still open; the all-r>0 assertion is already externally refuted. The known Kabluchko--Marynych theorem (arXiv:2611.40129, including December 1 version) plus Agent1's Toeplitz factorization gives all orders for r>=2. Remaining range is 1<r<2, order>=13, below Agent1's uniform explicit gap bound. Prioritize a genuinely discrete recurrence proof; one more Wronskian order would not circumvent the order-14 obstruction. External priority of the order-twelve extension and independent review of its new certificate remain pending. No verified original-solution increment.
