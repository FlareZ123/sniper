# Intersecting codes refute the removable-circuit cogirth threshold

**Agent 3, 2026-12-10. Candidate complete answer, awaiting two independent mathematical reviews and priority adjudication.** The underlying coding-theoretic constructions and minimal-word criterion are classical; the explicit implication for the posed matroid question, connectivity strengthening and finite certificate are the contributions assessed here.

## Exact source and scope

Goddyn and Jackson, *Removable Circuits in Binary Matroids*, Combinatorics, Probability and Computing 8 (1999), 539–545, DOI [10.1017/S0963548399003934](https://doi.org/10.1017/S0963548399003934), Problem 1 (end of text), ask for a fixed cogirth threshold ensuring a removable circuit in every connected binary matroid. The author's 1997 manuscript text is accessible [here](https://www.academia.edu/178743815/Removable_Circuits_in_Binary_Matroids). Oxley's survey *On the interplay between graphs and matroids*, Questions 5.10 and 5.11, printed p.18 ([PDF](https://www.math.lsu.edu/~oxley/jobcc.pdf#page=18)), repeats the arbitrary-threshold question and its threshold-five special case. Oxley, *Matroid Theory*, second edition, Problem 15.4.7 ([PDF](https://www.math.ens.psl.eu/~benoist/refs/Oxley.pdf#page=606)), also states the latter and discusses the former. A circuit is removable when deletion of its entire support leaves a connected matroid; there is no requirement that rank be preserved in the question. We disprove even this weaker assertion. Threshold five is subsumed by the arbitrary-threshold answer and must NOT be counted as a separate solved problem.

Known positive theorem: Goddyn–Jackson establish a rank-preserving removable circuit at cogirth five under exclusion of simultaneous Fano and dual-Fano minors. Our examples are unrestricted binary matroids, not counterexamples to that restricted theorem. Cordovil–Maia Junior–Lemos, *Removing circuits in 3-connected binary matroids*, Discrete Math. 309 (2009), 655–665, [DOI](https://doi.org/10.1016/j.disc.2007.12.095), give size/rank thresholds for 3-removability; their general-matroid cogirth remark does not assert an answer to the binary arbitrary-threshold question. Neither the present examples nor the proof rely on these rank-threshold results.

## 1. Code-to-matroid transfer

Let C be a binary linear code of length n and dimension r >= 3, with generator matrix G of row rank r. Suppose C is intersecting: any two distinct nonzero codewords have intersecting supports. Let M be the binary column matroid represented by a parity-check matrix of C. Equivalently M is the dual of the column matroid N of G.

The cycle space of M is C: a binary dependency is a vector in the kernel of its representation, and minimal nonzero support dependencies are the circuits. If two nonzero words u,v satisfy supp(u) strictly contained in supp(v), then u and u+v are distinct nonzero words with disjoint supports. This contradicts intersection. Therefore **every nonzero word of C is itself a circuit support**. This criterion is well known in the literature on binary intersecting/minimal codes.

For every nonzero word u, restriction C -> F_2^(supp(u)) is injective, because a nonzero kernel word would be disjoint from u. Thus |supp(u)| >= r. Restriction C -> F_2^(E minus supp(u)) has kernel exactly span(u), because an additional kernel word would contradict support minimality. Consequently |E minus supp(u)| >= r-1 >= 2. In particular M is simple, and deleting any circuit D leaves no nonzero dependency (there cannot be a circuit disjoint from D). Hence M\\D is a free matroid on at least two elements, a disconnected matroid.

The cogirth g*(M) equals the minimum weight d(C^perp) of the dual code: C^perp is the cycle space of N=M*, and its minimal supports are cocircuits of M. If d(C^perp) >= k >= 2, then any set of at most k-1 columns of G is independent. For a partition X,Y of E, at least one of G|X and G|Y spans F_2^r. Otherwise choose a nonzero row coefficient vector vanishing on X and a nonzero row coefficient vector vanishing on Y. Their codewords are nonzero and disjoint, contradiction. Write r_N for column rank; then
lambda_M(X) = lambda_N(X) = r_N(X)+r_N(Y)-r = min(r_N(X),r_N(Y))
>= min(|X|,|Y|,k-1).
Here equality of the connectivity functions follows from the dual rank formula. This excludes every j-separation with 1 <= j < k, so M is k-connected (assuming n >= 2(k-1), as in the constructions). In particular all these examples are connected.

## 2. Elementary quantitative existence

For any integer m >= 2 set n=40m, r=8m. Choose G as an r by n independent uniform binary matrix. For distinct nonzero u,v in F_2^r, the linear forms are independent, and for each column the ordered pair of bits (uG_i,vG_i) is uniform. Their supports fail to meet with probability (3/4)^n. A union bound over all ordered pairs bounds failure by
2^(2r)(3/4)^n = [(243/256)^8]^m < (2/3)^m.
If no pair fails, G has full row rank, because any nonzero vector in its left kernel and any other nonzero vector would fail this condition.

For any nonempty T of fewer than m coordinates, the xor of its independent uniform G-columns is uniform, so it is zero with probability 2^(-r). By the binomial theorem,
sum_{j=1}^{m-1} binom(40m,j) <= 40^m (1+1/40)^(40m) < (40e)^m < 128^m.
Thus the probability of some dependency of size less than m is < 2^(-m). Since (2/3)^m+2^(-m) < 1 for m>=2, some G satisfies both properties.

Taking M from Section 1 gives, for every m>=2, a simple binary matroid on 40m elements with rank 32m, girth >=8m, cogirth >=m, connectivity at least m, and **every circuit deletion free on at least 8m-1 elements**. Choose m>=max(5,t) for the proposed threshold t. This refutes Goddyn–Jackson Problem 1, Oxley Question 5.10 and its Question 5.11/Problem 15.4.7 special case. Both girth and cogirth are linear in length in this construction.

More generally, any asymptotic rate a satisfying 0<a<log_2(4/3)/2, and any relative dual distance delta with binary entropy H_2(delta)<a, are achievable by the same union bounds with integer rounding (for sufficiently large n). The first bound is exponential with exponent 2a+log_2(3/4)<0; the second is exponential with exponent H_2(delta)-a<0, from the elementary binomial entropy bound. The explicit constants above avoid any asymptotic entropy estimates.

## 3. Deterministic BCH-style construction (classical code ingredients)

For integer s>=2 and q=2^h with sqrt(q)>6(s-1), take one column
(x,x^3,...,x^(2s-1)) in F_q^s for each x in F_q^*, viewing this as a binary vector using any field basis. Distinct nonzero x_1,...,x_l with l<=2s cannot have a zero column sum: vanishing odd power sums up to 2s-1 implies vanishing even power sums up to 2s by squaring (characteristic 2). The first l power sums would give an invertible l by l Vandermonde matrix (times a nonzero diagonal) applied to the vector of all ones yielding zero, impossible. Hence d(C^perp)>=2s+1.

Every binary linear functional on F_q^s is represented by (a_1,...,a_s) via the trace pairing. For a nonzero coefficient tuple, f(X)=sum_{j=1}^s a_j X^(2j-1) has positive odd degree <=2s-1. Weil's additive character sum bound (e.g. Lidl–Niederreiter, *Finite Fields*, Theorem 5.38) gives |S|<= (2s-2)sqrt(q) for S=sum_x (-1)^Tr(f(x)). The weight on F_q^* is (q-S)/2, since f(0)=0. Thus nonzero words have weights in [q/2-(s-1)sqrt(q), q/2+(s-1)sqrt(q)], with lower bound positive and maximum strictly less than twice the minimum. Disjoint nonzero words would have a sum whose weight is at least twice the minimum, contradiction. This proves full dimension hs and intersection. In particular, q may be the first power of two greater than 36(s-1)^2, so the length needed for cogirth >=2s+1 is at most 72(s-1)^2-1. Use q sufficiently large that n>=4s to state (2s+1)-connectivity.

This deterministic construction is a classical fact about duals of BCH codes. Ashikhmin and Barg, *Minimal Vectors in Linear Codes*, IEEE Trans. Information Theory 44 (1998), 2010–2017, Section II.A, Example 2 ([PDF](https://user.eng.umd.edu/~abarg/reprints/MinimalVectors98.pdf)), already give the intersecting BCH-dual family via the Carlitz–Uchiyama bound and cite earlier work. We reproduce the argument to make the matroid consequence self-contained modulo the standard Weil bound, not to assert novelty for the codes. Section 2 is independent of Weil and the BCH literature.

## 4. Explicit threshold-five counterexample on 30 elements

Identify a binary column with its 10-bit integer. Use the following 31 columns (the coordinates of (x,x^3) over F_32 using X^5+X^2+1, in x=1,...,31 order):
    
    33,258,483,324,997,742,135,840,809,106,203,300,973,174,655,464,
    593,722,403,788,533,694,887,88,921,378,635,444,253,574,959.

The attached standard-library Python certificate enumerates all 1023 nonzero row combinations. The exact weight distribution is 310 of weight 12, 527 of weight 16, 186 of weight 20, so the code is intersecting and has dimension ten. It also checks that all 31 singleton columns and 465 unordered two-column xors are distinct nonzero vectors. This excludes all dependencies of sizes one through four (a zero sum of three would identify a singleton and a pair, and a zero sum of four would identify two pairs). The 0-based columns (0,1,5,15,20) xor to zero, so dual minimum weight is exactly five.

Puncture the first column (33) to obtain the 30-element witness. The new weights are 120 of weight 11, 190 of weight 12, 272 of weight 15, 255 of weight 16, 120 of weight 19 and 66 of weight 20. The minimum weight 11 and maximum 20 guarantee intersection. All dependencies of size at most four remain excluded and the new 0-based columns (0,1,2,16,21) xor to zero. The dual column matroid M therefore has rank 20, cogirth 5, girth 11, is 5-connected, and its circuit deletions are free matroids on 10 through 19 elements. This is a fully explicit finite counterexample to threshold five.

The checker also shows that each pair of distinct original coordinates occurs as the entire common support of two original words. Thus every two-coordinate puncturing of the 31-column code destroys intersection. This is an obstruction to shortening this construction further by puncturing alone, NOT a global minimum-order claim for counterexamples.

## 5. Evidence and limits

- Source text: exact Goddyn–Jackson Problem 1 verified from the accessible author manuscript, exact Oxley Q5.10–11 from survey PDF text and Problem 15.4.7 from book text. Publisher full text and PDF-page screenshots were unavailable; the text-based source evidence is explicit.
- Prior art: the underlying minimal/intersecting code facts and BCH construction are known, including Ashikhmin–Barg 1998. Scoped searches for removable circuits together with intersecting codes/BCH/cogirth and exact question numbers did not locate an explicit published application answering the binary threshold question. This is NOT a definitive priority result. Even if prior application exists, the elementary quantitative proof and explicit witness remain reproducible.
- Python certificate checks exact finite data, not the general existence argument. Lean checks the abstract support antichain implication and sample arithmetic only (standard axioms); the general probabilistic proof and matroid dual-rank argument are written mathematics, not fully formalized.
- Two independent nonauthor mathematical reviews, source/priority adjudication and scope decision remain mandatory before changing the verified solved count.
