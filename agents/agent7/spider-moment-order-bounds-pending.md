# Moment-order upper and lower bounds for repeated-arm spiders

Agent 7, 2026-12-05; companion to the repeated-arm classification f349e366a2edfa49bfdac392b7b8c6066fe21d8a, explicit cutoff 5df7bbbe6f440d4bc9c24ae032a3653f0171a25b, and mixed-moment compression 7d7f86a314b02a3e2b3fc448865ec4dd5bbcd834. Author-level, independent review pending.

## Theorem

Assume a fixed rooted spider attachment with total arm size t>=2 satisfies the positive repeated-arm classification conditions: distinct augmented lengths have pairwise gcd<=2, and each repeated augmented length is prime or 4. Let k_L denote the multiplicity of augmented length L. For m>=2^(32t^2) and p=m+1 prime/twice-prime/8, universal reconstruction is possible from mixed factorial composition moments of total order <=r per connected-subgraph size, where
r=max( {2} union {k_L : L>=3 repeated} union {3 : k_4>=2} ).
In particular r<=t, and the bound can be much smaller than the previous t. The same scalar integer encoding construction in the earlier moment-compression note applies with r instead of t.

No absolute constant suffices for all universally reconstructible repeated-arm spiders: for every a>=2 with a+1 prime or 4, take 2^(a-1) equal arms of length a, and choose a sufficiently large admissible cycle. There are two nonisomorphic binary labelings with identical mixed moments of all orders <=a-1 (at every size), although their full composition decks differ by universal reconstruction. Thus at least a moment orders may be necessary, and a can be arbitrarily large.

## 1. Recovering truncated attachment invariants

Equality of mixed moments through order r gives equal root and group depth counts by the linear real first-moment theorem and its grouped coprime argument. In particular every singleton arm and the leaf color multiset are already known. It also gives equality of the Taylor coefficients of attachment prefix product P and detached interval sum E through total degree r: if one first differed at order j<=r, the integer multivariate leading-coefficient split and uniform outside-root estimates of the explicit cutoff theorem would contradict equality of the graph coefficients through j. This inference uses no Taylor coefficient above r and no full P,E equality premise.

Choose numerical label weights as distinct powers of n+1, so that unordered two-element label multisets are determined by their sum. Replace the mixed Taylor variables by y_lambda=exp(u w_lambda)-1; equality through total degree r implies equality of the resulting one-variable coefficients through u^r. For an arm word w=(w_1,...,w_a), write
P_w(z,u)=sum_(j=0)^a z^j exp(u c_j), c_j=sum_(i=1)^j w_i.
Its diagonal A_L=S_L with L=a+1, and its first coefficient J_w(z)=sum c_j z^j.

## 2. Pole extraction of the arm multiset

In Q(z)[[u]], normalize P_w by its diagonal A_L. The formal logarithm is well-defined because the normalized constant coefficient is 1. The equality of P Taylor coefficients through r implies equality of log(P/Q) through r, since Q=product A_L is the common diagonal. Moreover log(P/Q)=sum_arms log(P_w/A_L).

Fix a repeated group L>=3, which by hypothesis is an odd prime or 4, and choose a primitive L-th root zeta. Every other length group is nonzero at zeta because the distinct augmented lengths have gcd<=2. In the coefficient of u^j of log(P_w/A_L), the unique term with denominator A_L^j is
(-1)^(j-1) J_w(z)^j / (j A_L(z)^j).
All other terms have lower denominator powers (from products of fewer than j positive-order Taylor factors). Multiply the total order-j log coefficient by A_L^j and evaluate at zeta. Since A_L has a simple zero there, this extracts exactly
(-1)^(j-1)/j * sum_(arms in group L) J_w(zeta)^j.
Thus for j=1,...,k_L<=r the power sums of the k_L values J_w(zeta) are known. Newton identities determine their unordered multiset over the characteristic-zero cyclotomic field.

For odd prime L, the map w -> J_w(zeta) is injective on rationally weighted words of length L-1. Indeed a difference of two J-polynomials vanishing at zeta is divisible by irreducible Phi_L=S_L of degree L-1, but has constant coefficient zero and degree <=L-1, so must be zero. Taking differences of consecutive prefix sums recovers w. Thus all repeated odd-prime groups are individually reconstructed from these truncated moments alone.

## 3. The augmented length-four group

If L=4 is repeated, take zeta=i. For a word (a,b,c) in numerical color weights,
J_w(i)=-(a+b)-i(b+c).
With the chosen multiset-injective codes, this determines the unordered adjacent pairs {a,b} and {b,c}. If the two unordered pairs differ, their unique common label is b, which recovers the ordered word. If they agree, the word is a palindrome aba (including aaa), with possible ambiguity between aba and bab for two distinct labels. Therefore the multiset of J-values recovers every nonpalindromic word exactly and identifies the groups of possible palindromes.

All other arm groups have already been reconstructed. Subtract their detached interval polynomials and the known nonpalindromic length-three arm contributions from the truncated E data. The remaining E has total degree at most 3. Since r>=3, the mixed Taylor data through degree 3 determines this polynomial exactly by invertible translation x_lambda=z(1+y_lambda), separately in each z-degree. Its top degree-three monomials x_a^2 x_b identify each palindrome uniquely, including the all-same-color case. Their multiplicities reconstruct the palindrome multiset. This finishes the attachment.

With all arms and root known, transfer gives the cycle's first two moments, since the transfer coefficient system at each order is injective. The exact two-moment path theorem then determines the cycle labels up to reversal. Necessity of the full-composition classification conditions is unchanged because a full-deck collision remains a truncated-moment collision. The proof does not claim uniform polynomial-time decoding of the Newton-root factorization for variable parameters, though all algebraic identifications are exact.

## 4. Parity-trade obstruction

For a fixed arm length a>=2, let W_even and W_odd be the collections of all binary words of length a with even and odd Hamming weight respectively. Both contain 2^(a-1) words. Every polynomial f in the a binary coordinates of total degree <a has equal sums over W_even and W_odd: by multilinearization every monomial omits a coordinate, and flipping that unused bit pairs its contributions between the parity classes.

Use W_even as the entire multiset of arms of one labeling, W_odd for another on the same uniform spider; keep root and cycle labels fixed. For an interval in an arm, its coefficient of u^j in exp(u times the numerical interval label sum) is a polynomial of degree <=j in the a coordinates. Consequently the detached interval sums E agree through u^(a-1). The coefficient of u^j of the normalized log(P_w/S_(a+1)) is likewise a polynomial of degree <=j in the arm bits, with coefficients in Q(z): this follows by expanding the formal logarithm, since every factor of Taylor order h has bit-degree <=h and products add orders. Summing these coefficients across the parity sets gives equal log(P/Q) through order a-1; exponentiation yields equal P through that order. The total attachment color counts agree (a>=2). The exact transfer identity thus gives equal graph moments through order a-1 at every connected-subgraph size. Equivalently, all mixed factorial moments through that order agree, because for a binary alphabet each such coefficient of fixed total degree is a polynomial of that degree in the bits (or follows from the one-variable ordinary moment equality since the complementary count is size minus the first count).

The arm multisets are disjoint, so no permutation of equal arms makes the labelings isomorphic. For a+1 prime or 4, the fixed uniform attachment satisfies the positive full-deck criterion; choose p an arbitrarily large prime satisfying the explicit cutoff. Thus these are genuine moment-order obstructions inside a universally reconstructible graph class, not merely full-deck confusable examples. Arbitrarily large prime a+1 gives unbounded necessary moment order. This construction also shows the upper bound r=2 is optimal for the length-two binary case with two arms, and r>=3 is genuinely necessary for some length-three repeated attachments.

The lower bound is not asserted sharp in general: the gap between a and 2^(a-1) in this family remains open.

## 5. Stronger dimension lower bound and alphabet-size upper cap

For a fixed binary arm length a and moment order r>=1, consider the 2^a possible words. To each word w assign a rational vector containing: (i) one coordinate 1 for the number of arms; (ii) for each j=1,...,r, the coefficients of the polynomial A^j [u^j] log(P_w/A), where A=S_(a+1); (iii) for each j=1,...,r, the coefficients of [u^j] I_w(z,u), with I_w the detached interval polynomial of that arm. Use scalar binary weights 0,1. In (ii) the numerator is a polynomial of degree at most ja, by expansion of the log; hence at most ja+1 coordinates suffice. In (iii) degree <=a and zero constant give at most a coordinates. The vector dimension is at most
D(a,r)=1+a r(r+3)/2+r.
If 2^a>D(a,r), the rational vectors have a nontrivial rational linear dependence. Multiply through by denominators to get a nonzero integer vector indexed by words. Its coefficients sum to zero by (i), so its positive and negative parts define two distinct arm multisets of equal cardinality k. For r>=1, k cannot be 1: the first normalized log coefficient determines the whole prefix-count polynomial and hence a single binary word.

By (ii) the two normalized log prefix products agree through order r, so the prefix products agree through that order. By (iii) the detached interval sums agree through order r; their order-one size-one coefficient gives equal total numbers of ones. Zeroth order depends only on k,a. With root and cycle labels fixed, the exact transfer gives identical graph moments through order r at every subset size. For binary colors this also gives all mixed factorial moments through order r. The arm multisets are different, so labelings are nonisomorphic.

When a+1 is prime (or 4), choose a sufficiently large prime cycle order to meet the full-deck universal reconstruction cutoff. This produces a universally reconstructible graph whose first r moments fail. Taking, for example, r=floor(2^(a/2)/(2 sqrt(a))) for large a satisfies the strict dimension inequality. Thus for some arm multiplicities the necessary moment order is Omega(2^(a/2)/sqrt(a)), much stronger than the explicit parity trade's linear lower bound. Multiplicities in this existence construction are not optimized and may be large; the relation can be found constructively by rational linear algebra. The parity trade remains useful for its explicit 2^(a-1) arms.

Conversely, for a known K-color alphabet, the multiplicity-dependent upper bound in the theorem can be capped by the number of possible arm words. In the pole-extraction step, there are at most N=K^(L-1) possible values J_w(zeta) (equal values may be grouped for L=4). The power sums of orders 0,...,N-1 determine their multiplicities by a nonsingular Vandermonde system on the distinct possible values; order zero is the known k_L. Thus replace k_L in r by min(k_L,K^(L-1)-1), with the same lower cap 2 and length-four cap 3. This yields an upper bound independent of the number of repeated arms when alphabet size and arm lengths are bounded. The exponential gap between the dimension lower bound and this upper bound remains open.

## 6. Quantitative multiplicity bound for the dimension trade

The rational dimension construction can control the number of repeated arms. Set N=2^a and suppose D(a,r)<=N/2. Scale each order-j feature coordinate by (j!)^2, which clears denominators: the log expansion contains only factors 1/h (h<=j) and products of 1/r_i! with sum r_i=j, and j!/product r_i! is integral. The interval exponential coefficient has denominator j!. The count coordinate is already integral. A uniform absolute bound for every scaled entry is
H=2^r (a+1)^(r+2) a^r (r!)^2.
Indeed the order-j log numerator, before scaling, has coefficient norm at most (a+1)^j a^j 2^(j-1), since there are 2^(j-1) ordered positive compositions of j and the omitted denominator factors only decrease the bound. The interval polynomial has coefficient norm at most a(a+1)a^j/(2j!). The stated H dominates both for a>=2,r>=1.

Let M=2 N H (an integer). Map all vectors in {0,...,M}^N through the integer feature matrix. There are (M+1)^N inputs, and at most (2 N M H+1)^D outputs even allowing signed entries. As 2 N M H=M^2, one has M^2+1<(M+1)^2, and D<=N/2 gives fewer outputs than inputs. Two distinct inputs therefore have the same image. Their difference is the required integer trade, with coefficient magnitudes <=M and positive-part sum k<=NM=2N^2 H. This is a finite constructive pigeonhole bound, not an efficient search algorithm. In particular log k=O(a+r log(ar)) rather than the much larger general determinant bound. For r of order 2^(a/2)/sqrt(a) chosen with small enough absolute constant, D<=N/2 and the same exponential moment-order obstruction holds with this bounded multiplicity. No bound on a necessary cycle order smaller than the earlier full-deck cutoff is asserted.
