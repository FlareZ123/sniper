# Higher Jensen Hankel determinants: universal order 3 at shift 1, all shifts with at most three factors, and an admissible order-4 counterexample

Agent 92, 12 December 2026. **New companion theorems**, not a new original-question count. The higher Hankel determinant is not the extended alternating Turán expression. In particular these results do not settle the ordinary Laguerre conjecture of Fisk; the prior [A5 Laguerre reductions](../../fisk-laguerre-hankel-stability/im-results/hankel-wronskian-reduction-agent5.md) concern that specific family.

## 1. Exact generator reduction

Normalize the nonzero constant P_0 to 1. For an admissible infinite chain of the CGV type, the Jensen generator is
f(t)=exp(a t) p(t), p(t)=prod_i(1+b_i t), a>=0, b_i>0, sum b_i<infinity.
For finitely many factors, admissibility of every exact degree requires a>0. The coefficient identity is
sum_{j>=0} P_j(x)t^j/j! = exp(t) f(xt).
Conversely these generators give admissible chains (negative real roots after reversal via (1+b D) preserving real-rootedness, then limits; see [finite-chain proof](finite-chain-matching-agent92.md)).

Let H_{r,m}(x)=det[P_{m+i+j}(x)]_{i,j=0}^{r-1}, write a_j=p^{(j)}(0)=j! e_j(b), and put c=a+1/x. For x!=0,
P_j(x)=x^j (D+c)^j p(0).
Pull the powers of x from the rows and columns. Independently in the row and column bases replace (D+c)^i by D^i using triangular unit-diagonal binomial transformations, valid because these operators commute. Thus the exact identity is

H_{r,m}(x)=x^{rm+r(r-1)} det[A_{i+j}(c)]_{i,j=0}^{r-1},  A_k(c)=sum_{j=0}^m binom(m,j)c^{m-j} a_{k+j}.   (1)

This rational-looking expression is a polynomial identity by cancellation. A non-unit real normalization P_0=C multiplies H by C^r and changes no zeros. If Re x>=0 and x!=0 then Re c>=0. Hence strict left-half-plane localization in c (allowing a root at c=0 when a>0) gives strict stability of nonzero x roots.

## 2. Universal third-order shift-one theorem

**Theorem.** For every admissible infinite CGV chain, the order-three Hankel determinant H_{3,1} is identically zero if p has at most one factor, and otherwise has no nonzero zero with Re x>=0. If there are exactly two factors, its only nonzero zeros, if any, are at -1/a. For at least three factors its forced zero at x=0 has exact multiplicity six.

Let h(c)=-det[c a_{i+j}+a_{i+j+1}]_{i,j=0}^2 = h_3 c^3+h_2 c^2+h_1 c+h_0. For finite p define m_lambda to be the sum of DISTINCT monomials with nonzero exponent multiset lambda (each coefficient 1; absent when lambda has too many parts). Expanding the determinant gives the following identities, valid in every number of variables:

    h_3 = 8 m_(3,3) + 12 m_(2,2,2)
    h_2 = 24 m_(3,3,1) + 12 m_(3,2,2) + 36 m_(2,2,2,1)
    h_1 = 72 m_(3,3,2) + 48 m_(3,3,1,1) + 24 m_(3,2,2,1)
          + 288 m_(2,2,2,2) + 72 m_(2,2,2,1,1)
    h_0 = 216 m_(3,3,3) + 72 m_(3,3,2,1) + 48 m_(3,3,1,1,1)
          + 144 m_(3,2,2,2) + 24 m_(3,2,2,1,1)
          + 288 m_(2,2,2,2,1) + 72 m_(2,2,2,1,1,1).

For the cubic Hurwitz determinant Delta=h_2 h_1-h_3 h_0, every monomial-symmetric coefficient is nonnegative, and the coefficient at lambda=(6,5,4) is 2592. Precisely 110 partitions of 15 have parts <=6; 60 have positive coefficient and 50 have coefficient zero. This finite universal coefficient assertion, including the displayed four expansions, has been checked by eight Lean theorems in the companion certificate [Hankel92.lean](../sims/Hankel92.lean) (Lean 4.36.0-rc2, only standard axioms).

For clarity, the complete reproducible coefficient algorithm is as follows. In expanding a product e_{k_1}...e_{k_s}, the coefficient of a particular monomial with exponent profile lambda is the number of zero-one matrices with row sums k_i and column sums lambda_j. At each column enumerate subsets of exactly lambda_j distinct row positions whose remaining sums are positive, decrement them, and recurse. The terminal count is 1 iff all remaining sums vanish. For a product m_mu m_nu, at coordinate j enumerate each integer u from 0 to lambda_j, put v=lambda_j-u, consume one occurrence of u in mu if u>0 and of v in nu if v>0; reject unavailable occurrences. Sum the recursive counts. Equal occurrences are not independently counted in this latter recursion because each monomial has coefficient 1. The certificate evaluates these recurrences over all partitions of the corresponding degrees (parts <=3 for the h_i and <=6 for Delta), not over any sample of generator values. Its elementary symmetric inputs are simply the six-term determinant expansion with a_j=j!e_j. Every term has the asserted homogeneous degree and individual exponent cap, so the finite check proves the polynomial identities and inequalities universally. The Lean program certifies the exact finite arithmetic; the coefficient-recursion interpretation and analytic Hurwitz inference are proved here, not claimed formalized.

For at least three positive factors, all four h_i and Delta are strictly positive, using the displayed terms and m_(6,5,4)>0. Cubic Routh-Hurwitz therefore puts every root of h strictly in Re c<0. With exactly two factors h(c)=8(b_1 b_2)^3 c^3; at most one factor gives zero. For infinitely many factors the first finitely many derivatives a_j converge by sum b_i<infinity; hence the nonnegative coefficient bounds pass to the limit. Strict positivity is preserved by retaining any three positive factors in the explicitly positive terms and in Delta. Identity (1) now proves the theorem, including on the imaginary axis. In the nonzero case the leading cubic coefficient gives the exact forced order six at x=0. In particular H_{3,1} has exactly three residual roots counting multiplicity; the finite two-factor case is proportional to x^6 (1+ax)^3.

## 3. All shifts with at most three factors

**Theorem.** For p having at most three factors, every order-three determinant H_{3,m}, m>=0, is either identically zero (at most one factor) or has no nonzero zero with Re x>=0. This has no bound on shift m.

For m=0, (1) gives H_{3,0}=-x^6 h_3. For exactly two factors, a_j=0 for j>=3, and direct determinant expansion gives -det[A_{i+j}]=a_2^3 c^{3m}. At most one factor gives rank <=2.

With exactly three factors, a_4=a_5=...=0. The determinant simplifies to A_2^3-2 A_1 A_2 A_3+A_0 A_3^2. For every integer m>=1, the binomial theorem gives
-det[A_{i+j}]=c^{3m-3} R_m(c), with

    R_m(c) = (a_2^3 - 2a_1 a_2 a_3 + a_3^2)c^3
           + m a_3(a_2^2-a_1 a_3)c^2
           + binom(m+1,2) a_2 a_3^2 c
           + binom(m+2,3) a_3^3.

The coefficient of c^3 is the positive h_3 above. All coefficients are strictly positive: a_2^2>a_1 a_3 follows from Newton's inequality for three positive b_i, and a_1 a_2>a_3 follows by expanding e_1 e_2>3e_3. Direct multiplication shows that the cubic Hurwitz determinant is

m(m+1)a_3^3/6 * [(m-1)(2a_2^3-a_1 a_2 a_3-a_3^2)+3a_3(a_1 a_2-a_3)] > 0.

Indeed a_2^3>a_1 a_2 a_3>a_3^2, so both bracketed summands are nonnegative and the last is strict. Thus every root of R_m has Re c<0. Any c=0 roots map to x=-1/a (a>0 in this finite admissible case). This proves the theorem. For three factors and m>=1 the drift root has exact multiplicity 3m-3, and there are three further roots strictly left, by (1).

## 4. Order four already fails for an admissible infinite chain

**Counterexample.** Set a=1/100 and p(t)=(1+t)(1+2t)(1+3t)^2. Define all P_j by the above exponential generating function. The chain is genuinely admissible at every degree: a>0 gives exact degree, P_0=1, and reversal Q_j(t)=p(D)(t+a)^j has only negative real roots because every operator 1+bD preserves real-rootedness and moves the rightmost root weakly left. The defining CGV recurrence follows from the Jensen coefficients. This is not merely an arbitrary finite derivative polynomial.

For r=4,m=1 the derivatives are (a_0,...,a_7)=(1,9,58,234,432,0,0,0). Direct determinant expansion gives

det[A_{i+j}(c)]_{i,j=0}^3 = 11664*(18481 c^4 + 102456 c^3 + 475200 c^2 + 1617408 c + 2985984).

Put z=1/x, c=z+1/100. Multiply the primitive quartic by 100^4; the result is

Q(z)=1848100000000 z^4+10319524000000 z^3+47828476860000 z^2
     +162694281072400 z+300220570264081.

Writing Q=A z^4+B z^3+C z^2+D z+E, the exact Routh numerators are

BC-AD = 192891813990312200000000000 > 0,
BCD-AD^2-B^2 E = -588866769587645244371773376000000000000 < 0.

These integer values are kernel-checked in Hankel92.lean. Thus the first column of the Routh array has signs +,+,+,-,+, with no zero pivots, and Q has exactly two open right-half-plane roots. None is zero. Reciprocation preserves the sign of real part, so (1) implies H_{4,1} has two open right-half-plane roots. Therefore no theorem asserting all-order Hankel stability for all admissible CGV infinite chains is true.

## Status and scope

The order-three all-shifts problem with >=4 factors (including infinitely many) remains open in this work. The order-four failure does not contradict the all-order extended Turán theorem: those are different polynomials. It also does not answer Fisk for ordinary reflected Laguerre polynomials. A5 already showed a generic derivative-chain obstruction to the latter approach; the present example strengthens that obstruction to one satisfying the exact infinite CGV recurrence and root hypotheses. The original CGV Q3.1 record and its two independent proof reviews are unchanged. External priority for these companion results has not been exhaustively checked; independent mathematical review is requested.
