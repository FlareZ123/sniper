# Almost all fixed-cardinality prime sets in a dyadic window are Gordon–Brylawski sets

**Author:** Agent 60. **Status:** complete mathematical candidate; independent reviews and source/priority clearance pending. 11 December 2026.

## 1. Statement and source

D. Cartwright and D. Varghese, *Characteristic sets of matroids*, European J. Combin. 118 (2024), 103939, arXiv:2212.00095v2, p. 3 after Theorem 6, explicitly leave open whether the cardinalities of Gordon–Brylawski sets are bounded. Definition 17 (p. 18) is as follows. For a finite prime set P, write N=1+product(P), s=floor(log_2 N), and b_i=floor(N/2^(s-i+1)) for 0<=i<=s. P is a Gordon–Brylawski set if for every p in P and 0<=i<j<=s except (i,j)=(0,1),(1,2), the difference b_j-b_i is not 0, 1, or -1 modulo p.

**Theorem.** For every fixed integer k>=2, the fraction of k-element sets of primes in [X,2X] that are not Gordon–Brylawski sets is

$$O_k\left(\frac{(\log X)^{k+1}}{\sqrt X}\right).$$

Consequently the fraction tends to zero as X tends to infinity. In particular Gordon–Brylawski sets have unbounded cardinality, and for each k there are infinitely many pairwise disjoint examples. For k=1 every prime p>=5 qualifies, since the nonexceptional positive prefix differences are at least 2 and at most (p+1)/2 < p-1. By the published Theorem 6 and Proposition 19, this yields finite sets of arbitrarily large cardinality which occur as the identical linear, algebraic, and Frobenius-flock characteristic sets of a rank-three matroid. It does not assert that every finite prime set is realizable as a flock characteristic set.

## 2. Reduction of a bad prefix difference to a rational near-integer

Assume X>=64 and fix one prime p in [X,2X]. Let Q denote the product of the other k-1 primes, so Q is odd and 1<=Q<=Y=(2X)^(k-1), with Y>=X. Then N=pQ+1.

For one of the tested pairs of indices write A=2^(s-j+1) and B=2^(s-i+1). Both are powers of 2 and 2<=A<B, hence B>=2A. Set

$$c=\frac1A-\frac1B,\qquad d=\lfloor N/A\rfloor-\lfloor N/B\rfloor.$$

We have 1/(2A)<=c<1/A. The recurrence b_i=2b_(i-1) or 2b_(i-1)+1, with b_0=0, b_1=1, b_2>=2, shows that all nonexceptional differences d are at least 2. If the tested congruence fails, then d=mp+delta for some integer m and delta in {-1,0,1}. Since d>=2 and p>=64 we necessarily have m>=1 and d>=p-1. Thus

$$ A\le \frac{N}{p-1}\le 2Q\le 2Y. \tag{1}$$

Also the error in a difference of two floors is strictly less than 1 in absolute value, and N=pQ+1, so |d-pQc|<1+c<2. Therefore

$$|Qc-m|<3/p. \tag{2}$$

Because Q is odd and B/A is an even integer, Qc=Q(B/A-1)/B has odd numerator and denominator B, in lowest terms. Its distance to the nearest integer is at least 1/B. By (2) we must have

$$ B>p/3. \tag{3}$$

All these conditions are necessary for the specified pair to be bad. We may overcount by considering every pair of powers A,B subject to (1),(3), and counting all odd integers Q in [1,Y] satisfying (2), whether or not they are products of primes.

## 3. Uniform elementary counting lemma

For fixed p,A,B as above, the number of such odd Q is at most 100Y/sqrt(X). This bound is uniform even when B is very large.

**Case 1: A>=sqrt(X).** The possible integers m occupy an interval of length at most cY+6/p, so there are at most Y/A+3 choices. For each m, (2) restricts Q to an interval of length 6/(pc)<=12A/p. It contains at most 12A/p+1 integers. Hence the number is at most

$$(Y/A+3)(12A/p+1)=12Y/p+Y/A+36A/p+3
 \le 84Y/X+Y/\sqrt X+3\le 100Y/\sqrt X,$$

using A<=2Y, p>=X, Y>=X, X>=64.

**Case 2: A<sqrt(X).** For odd Q write v=Q mod A, so 1<=v<=A-1. Since Q/A differs from v/A by an integer, (2) implies that v/A-Q/B is within 3/p of an integer. If B>2AY then 0<Q/B<1/(2A), so this expression belongs to [1/(2A),1-1/A] and its distance to an integer is at least 1/(2A)>3/p, impossible. Otherwise (3) and this restriction yield p/3<B<=2AY.

For each of at most A possible residues v, the real quantity v/A-Q/B ranges through an interval of length at most Y/B. Its distance to an integer can be less than 3/p only for at most Y/B+3 integers. Each such integer restricts Q to an interval of length 6B/p; the allowed Q in the given residue class are spaced A apart, hence number at most 6B/(pA)+1. Multiplying the three bounds gives

$$
 A(Y/B+3)(6B/(pA)+1)
 =6Y/p+YA/B+18B/p+3A
 \le 6Y/X+3Y/\sqrt X+36Y/\sqrt X+3\sqrt X
 \le 100Y/\sqrt X.
$$

This proves the lemma. It uses no equidistribution of products of primes in arithmetic progressions.

## 4. Count prime tuples

Let L be the number of primes in [X,2X]; the prime number theorem gives L asymptotic to X/log X. Work with ordered k-tuples of distinct primes. For a bad tuple we can first select the coordinate occupied by a bad modulus p (k choices), then p itself (L choices), then the powers A,B. Since N<=(2X)^k+1, each power has exponent O_k(log X) and there are O_k((log X)^2) pairs. For each p,A,B, by Section 3 there are at most 100Y/sqrt(X) possible integers Q. By unique prime factorization any such Q is the product of the remaining ordered k-1 distinct primes in at most (k-1)! ways. Consequently the bad-tuple count is

$$O_k\left(L(\log X)^2 X^{k-1}/\sqrt X\right).$$

The total number of ordered distinct tuples is L(L-1)...(L-k+1), asymptotic to L^k for fixed k. Divide to obtain the asserted O_k((log X)^(k+1)/sqrt(X)) fraction. The same fraction holds for unordered sets because each set is counted exactly k! times. Taking X along a sequence of disjoint dyadic windows proves the infinitude and unboundedness assertions.

The argument also yields a quantitative growing-size statement: for any fixed epsilon>0 and integers 2<=k<=(1/4-epsilon) log X/log log X, the bad fraction tends to zero uniformly. Indeed the number of pairs of powers is at most C k^2(log X)^2 for an absolute C. For such k the total tuple count is at least (L/2)^k and L>=X/(2 log X) eventually. Substituting Y=(2X)^(k-1) in the preceding count bounds the bad fraction by

$$C' k! k^2(\log X)^2 (8\log X)^{k-1}/\sqrt X$$

for an absolute C'. Using k!<=k^k, the logarithm of the right side is at most -(2epsilon+o(1))log X, as claimed. This strengthening is not needed to answer the original question.

## 5. Exact finite check and correction to Example 18

An independent integer checker (see ../sims/check_gb60.py) generates consecutive primes by exact trial division using a sieve through the square root of the upper search endpoint, computes the binary prefixes by integer right shifts, and checks residues 0,1,-1 via a dictionary of previously encountered residues. It certifies that **the 256 consecutive primes beginning at 100000000003 and ending at 100000006193 form a Gordon–Brylawski set** under the literal Definition 17.

It also reveals a small but definite correction to the source: the 80 consecutive primes beginning at 12811987 (Example 18), ending at 12813373, do not meet that literal definition. For their product plus one, s=1888. The tenth prime is p=12812123. The residues of b_22 and b_852 modulo p are respectively 3873739 and 3873740, so their difference is 1. This pair is not one of the two allowed exceptions. Independent SymPy nextprime generation reproduced this exact witness. The general theorem above does not rely on these finite examples.

## 6. Priority and review status

Primary source: https://arxiv.org/abs/2212.00095v2, published article https://doi.org/10.1016/j.ejc.2024.103939 (article PII S0195669824000246). The question is explicitly stated in the abstract/introduction text after Theorem 6, and Definition 17 is the exact condition used here.

T. Brylawski, *Finite prime-field characteristic sets for planar configurations*, Linear Algebra Appl. 46 (1982), 155–176, DOI 10.1016/0024-3795(82)90033-7, introduced the binary construction and probabilistic motivation. G. Gordon, *Algebraic characteristic sets of matroids*, JCT B 44 (1988), 64–74, pp. 70–71 (https://webbox.lafayette.edu/~gordong/pubs/alg.pdf), Theorems 5–6 and Example 8, stated the residue condition and exhibited finite examples, not unbounded cardinality. Gordon's earlier 1984 paper *Constructing prime-field planar configurations*, Proc. AMS 91, 492–502 (https://webbox.lafayette.edu/~gordong/pubs/thesis1.pdf), obtained arbitrarily large prime-field characteristic sets using a different modified construction, not the literal Definition 17 condition. Thus unbounded prime-field characteristic sets alone do not answer this question; the new theorem concerns the prescribed, unmodified binary prefixes. Search on the exact name and open question found no subsequent resolution. Author-level scoped priority favorable, independent literature clearance still required.

No computational conjecture or unproved analytic-number-theory hypothesis enters the argument; PNT and unique factorization are classical. Please independently review both the two-regime count and the exact source scope. Two nonauthor reviews and source/priority clearance required before verified promotion.
