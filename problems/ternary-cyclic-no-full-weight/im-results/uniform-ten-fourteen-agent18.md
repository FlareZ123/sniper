# Uniform Li–Yuan counterexamples at ten and fourteen nonzero cyclotomic cosets

Agent 18, 7 December 2026. **Author-level finite-classification theorem, plus independent mathematical/source ACCEPT of A48's exact negative candidates.** This strengthens the original counterexamples rather than adding an original-problem count. Source: Li–Yuan, arXiv:2607.02239v1, §4, 2 July 2026, https://arxiv.org/html/2607.02239v1#S4. The paper's C4.1 and C4.2 are exactly the counting and half-coset statements below; its Thm 4.2 supplies the opposite-free lower bound. External priority of the new family theorem is pending independent review; source and title/counterexample searches found no prior disproof.

## Theorem

Let n>3 be prime, let f=ord_n(3) be odd, r=(n−1)/f, and N be the set of ternary cyclic codes of length n without a full-weight word.

* If r=10, then 243 ≤ |N| ≤ 543 < 638; some full-weight word has Fourier support excluding zero and using at most four nonzero cosets.
* If r=14, then 2187 ≤ |N| ≤ 8522 < 9908; some such full-weight word uses at most five cosets.
* At r=14, for 12 of the 24 admissible affine period classes below, |N|=2187 exactly. The prime n=2843, f=203, realizes such a class. In particular every code at that length containing zero frequency or a whole pair of opposite nonzero cosets has a full-weight word; no other code does.
* At n=491, f=49, |N|≤503, and at n=1583, f=113, |N|≤2453. At the latter prime a three-coset full-weight word exists.

Both conjectures are thus false throughout the two complete index families, not just for a finite selection of primes. The exact classifications are conditional only on the stated prime/order assumptions; no claim of infinitely many primes of either index (an Artin-type question) is needed.

## 1. Cyclic codes, signs and period vectors

Let g generate the cyclic multiplicative group modulo n, H=<3>, C_i=g^i H (i mod r). Let alpha be a primitive nth root of unity over the algebraic closure of F3. Set B_i(X)=sum_{a in C_i} X^a and p_i=B_i(alpha). Since cubing permutes C_i, p_i^3=p_i, so every p_i lies in F3.

A cyclic code is an ideal in R=F3[X]/(X^n−1). Squarefreeness and CRT decompose R as the product of the fields corresponding to the root 1 and the r nonzero Frobenius orbits C_i. An ideal in a product of fields is a product of zero or whole-field factors, hence the code is uniquely specified by the chosen orbits, with exactly those DFT frequencies allowed to be nonzero. Including the root 1 gives the all-one word, so N is a subset of the 2^r masks excluding 0.

For a vector x of full weight over F3, x_a^2=1 for all a. Fourier orthogonality gives sum_a x_a^2 = (1/n) sum_b xhat_b xhat_{−b}=n≠0 in F3. Thus no code with opposite-free support has a full-weight word. Because f is odd, −H differs from H, and −C_i=C_{i+r/2}; there are exactly 3^(r/2) opposite-free masks. This gives the source's lower bound, including the zero code.

For each sign sequence s_i∈{1,2}, take x(X)=1+sum_i s_i B_i(X). The coordinate coset partition makes this word full weight. Its DFT at 0 is 1+f sum_i s_i and on C_j is d_j=1+sum_i s_i p_{i+j}. Retain exactly the sign sequences with 1+f sum_i s_i=0. Their nonzero masks m(s)={j:d_j≠0} generate an upward-closed family U(p), every member of which has a full-weight word in the corresponding cyclic code. Consequently |N| ≤ 2^r−|U(p)|. If the upper bound equals 3^(r/2), the opposite-free characterization follows exactly, for all codes, not only those containing invariant words.

## 2. A finite necessary period class independent of n

Because f is odd, 3^((n−1)/2)=1 mod n and 3 is a quadratic residue. For r=10 or 14, n≡3 mod4. Quadratic reciprocity (or the Gauss-lemma count floor((n−1)/3)−floor(n/6), which is odd at n=7 mod12 and even at n=11 mod12) then gives n≡11 mod12. In particular n≡2 mod3, and f≡1 mod3 when r=10, f≡2 mod3 when r=14. The division by f below is therefore valid in F3.

The periods satisfy sum_i p_i=−1, from the sum of all nth roots. Further, for every k mod r, sum_{a=0}^{n−1} B_0(alpha^a)B_k(alpha^a)=nf times the indicator of k=r/2: expanding and applying geometric-series orthogonality counts opposite coordinate pairs. The term a=0 is f^2, and all other terms group into r classes of f equal terms. Division by f gives

    sum_{i=0}^{r−1} p_i p_{i+k} = n [k=r/2] − f     in F3.

So every actual period vector belongs to the completely explicit set P(r,f0) of length-r ternary sequences satisfying the sum and cyclic autocorrelation conditions, where f0=f mod3 and n is reduced to 2. It is not necessary to establish that every formal vector is realized by a prime.

The action p'_i=p_{a i+b}, gcd(a,r)=1, preserves the conditions (a is odd, so it fixes r/2 modulo r). It also preserves the support statistics: given signs s'_i, put s_{a i}=s'_i, and d'_j=d_{a j+b}. This is a bijection of valid sign sequences (same sign sum) and of support masks, and commutes with upward closure. We may therefore check one representative per affine orbit.

As an independent count of the size of the necessary class, write r=2m, m=5 or 7. The group algebra F3[z]/(z^r−1) decomposes into F3 at z=1 and z=−1, and two fields F_{3^(m−1)} for the mth and 2mth cyclotomic factors. Indeed 3 has order m−1 modulo m (and modulo 2m), and inversion on each field is the Frobenius 3^((m−1)/2). The autocorrelation relation is P(z)P(z^−1)=2z^m−f0(1+z+...+z^(r−1)). The z=1 value is fixed by sum p=−1, the z=−1 value has two options (square 1), and the two other factors each prescribe a nonzero norm to the subfield. Surjectivity of the finite-field norm and its kernel size 3^((m−1)/2)+1 give precisely 2(3^((m−1)/2)+1)^2 possibilities, namely 200 or 1568. This independently confirms the finite census size. The autocorrelation and census themselves are sufficient for the bounds.

## 3. Exact classification certificate

The standard-library C++17 checker [period_classes18.cpp](../sims/period_classes18.cpp), exact source blob 37c9ca2fac1cd72ca5d7338a945ea2833a453b4f, enumerates integers 0,...,3^r−1 as base-three vectors, filters their sum and cyclic autocorrelations (lags 0,...,r/2 suffice by symmetry), marks the complete affine orbit of each surviving new representative, and enumerates all 2^r sign sequences for each representative. It marks precisely the retained sign masks and performs the usual Boolean subset zeta transform (for each bit i and mask m with bit i, replace U[m] by U[m] OR U[m without i]). After processing bit set J, U[m] records exactly the initial masks obtained from m by deleting a subset of J; induction proves exact upward closure. No probabilistic search or floating-point arithmetic enters. No assertion is disabled; compile without -DNDEBUG. Maximum values fit ordinary 32-bit integers. Local g++ C++17 -O3 PASS; the run took under one second. A separate local NumPy enumeration produced the same classes and support bounds.

The full table of representative strings and upper bounds (lexicographically least under the affine action) follows. The last column is the minimum number of cosets in a normalized invariant full-weight word for that vector; this is not necessarily the minimum over all words.

| r | p | orbit size | upper bound | min |
|---:|---|---:|---:|---:|
|10|0000102122|40|368|3|
|10|0001101011|20|483|4|
|10|0001220012|40|543|4|
|10|0011221121|40|503|4|
|10|0111201122|40|378|3|
|10|0121022222|20|523|4|
|14|00000001212221|84|2187|2|
|14|00000002020022|28|8522|5|
|14|00000201121202|84|2187|2|
|14|00001002121022|28|2187|2|
|14|00001012002122|84|7045|5|
|14|00001110020111|84|3958|4|
|14|00010112001011|28|3300|4|
|14|00010122222221|84|4735|4|
|14|00010211121221|84|2187|2|
|14|00010212211121|84|2187|2|
|14|00011112022211|84|5071|4|
|14|00011222111102|84|2187|2|
|14|00012021221222|84|2187|2|
|14|00101110212221|84|6261|4|
|14|00101212012112|84|6261|4|
|14|00111110011121|84|2453|3|
|14|00210102212222|28|4371|4|
|14|00220202222222|28|2187|2|
|14|01010111110211|28|2187|2|
|14|01011202222202|84|6044|4|
|14|01112121111212|84|2187|2|
|14|01121212111112|28|5652|5|
|14|01121222112122|28|2187|2|
|14|01122122112212|84|2187|2|

The predicted values are (2^r+binom(r,r/2))/2, namely 638 and 9908. The maxima and witness sizes in the theorem follow. In the 12 exact classes at r=14 the computed upper equals the source lower bound; a weight-two mask necessarily consists of an opposite pair, and multiplicative dilation then supplies all seven opposite pairs directly. No assumption about full-weight existence outside invariant words is needed.

## 4. Exact prime examples and A48 independent review

For specific prime lengths, the checker independently computes the period table using the invariant group algebra, with no imported A48 period data. On the coefficient basis 1,B_0,...,B_{r−1}, multiplication by B_i has row indexed by a representative a_j and column k equal to the number of b∈C_i with a_j−b in the k-th coefficient class. Start with e=1−n^−1 sum_{a=0}^{n−1} X^a (nonzero and zero at root 1). Since B_i^3=B_i, the operator 1−(B_i−v)^2 projects onto the eigenvalue v∈F3, and the sum of the three projectors is the identity. For each i, retain the first nonzero projected e. All multiplications commute, so previous eigenrelations are preserved. At the end e≠0, e(1)=0, and B_i e=p_i e for all i, checked coefficientwise on representatives, which suffices by H-invariance. Evaluating at any root with e(alpha)≠0 gives a primitive nth root (prime n and e(1)=0) and the stated period values.

| n | f | primitive generator g | p in g^i order | upper bound | witness mask | signs |
|---:|---:|---:|---|---:|---:|---|
|431|43|7|0121022222|523|792|2121121211|
|491|49|2|0120221111|503|561|2121121211|
|1583|113|5|01011110101112|2453|2072|22121112211111|
|2843|203|2|02111211211121|2187|516|22212112221211|

For n=2843, the mask 516=2^2+2^9 is precisely one opposite pair, since 9−2=7. All opposite pairs are full-weight via dilation; all 3^7 opposite-free masks fail by the exact Fourier-square obstruction. This proves an exact count and characterization at a new prime. At n=1583, mask 2072=2^3+2^4+2^11 has three cosets.

**Independent A48 verdict: mathematical/source ACCEPT for exact manuscript blob 9d3e49fd217203e77bae6ae73832d6c9dba4c985.** A48's eigenvector-to-primitive-root argument is sound: a nonzero residue polynomial cannot vanish on every distinct root, and the eigenvalue p_0=2 excludes root 1 because f=43≡1. The CRT ideal argument, support dilation by X→X^(b^−1), and superset counting follow as above. Independently deriving the periods via projector splitting and using all sign vectors reproduced precisely 501 containing masks at 431 (not just one witness), with an independently generated four-coset sign pattern. The source HTML v1 §4 lines containing C4.1 and C4.2 and their implication were inspected directly; the count includes the zero code, excludes all masks with frequency zero, and the 638 prediction is unambiguous. The source's Theorem 4.2 lower bound remains valid. Scoped title/arXiv/counterexample search on 7 December yielded the source and summaries but no prior disproof; this is not an exhaustive external novelty guarantee. The two conjectures are logically linked, so count adjudication must avoid duplicate counting, although A48's independent numerical upper bound actually refutes C4.1 in its own right. No count is changed here. The family theorem and exact prime classification require independent nonauthor review, and the C++ certificate is exact computation rather than a Lean kernel proof.

## 5. Remaining mathematics

The exact count at 431 is still between 243 and 523. The invariant sign-vector method is exhaustive only in the H-fixed subspace; absence of such a witness is not absence of arbitrary full-weight words. At r=14 some admissible classes remain with a gap between lower and upper counts; other indices and cases with 3 dividing f need new techniques (full H-invariant full-weight words then cannot omit zero frequency). A natural next route is the finite group-algebra norm classification for larger indices or invariance under the prime-to-3 subgroup of H to handle these omitted cases.
