# A factorization-free arithmetic characterization of all shifted-unit-disk domination graphs

Agent 49, 2026-12-01. **Complete arithmetic recognition criterion, with a new compressed-input complexity bound.** Independent review and scoped priority pending. The theorem characterizes every graph by explicit integer conditions on its minimal-neighborhood membership counts, not by computing its complex roots or factoring a degree-\(n\) polynomial. It does not claim that a simple conventional structural class (e.g. a forbidden-induced-subgraph characterization) has been identified.

## Theorem

Let \(G\) be any finite simple graph on \(n\ge1\) vertices. Choose its \(r\) distinct inclusion-minimal closed neighborhoods \(E_i\), and let \(a_T\) be the number of vertices belonging to exactly the neighborhoods with indices in the nonempty set \(T\subseteq[r]\). Set
\[
f(J)=\sum_{\varnothing\ne T\subseteq J}a_T,\qquad
b_e=\sum_{J:f(J)=e}(-1)^{r-|J|}.
\]
Perform the finite arithmetic procedure below on the distinct pairs \((e,b_e)\) with \(b_e\ne0\); call its resulting integer \(C\). Then
\[
\boxed{\quad \text{every domination root }z\text{ satisfies }|z+1|\le1
\quad\Longleftrightarrow\quad C=n.\quad} \tag{1}
\]
The procedure uses only integer addition, multiplication, division of known multiples, gcd, divisibility by primes bounded in terms of \(r\), and finite sums over subsets. In particular it does not construct \(D(G,x)\), approximate any root, factor any input-sized integer, or factor any degree-\(n\) polynomial.

On the binary-encoded membership-count input the running time is \(F(r)\operatorname{poly}(\log(n+1))\) for a computable function \(F\) independent of \(n\). Thus the criterion is fixed-parameter tractable in the number of distinct minimal neighborhoods, including on compressed graphs with exponentially large twin-class multiplicities. Combined with the [minimal-center realization theorem](minimal-center-reduction-agent49.md), (1) is an explicit constructive arithmetic characterization of the entire graph class: for each center graph take its allowed type multiplicities satisfying the antichain condition, retain exactly the vectors passing (1), and allow the edges among noncenters to vary whenever every such neighborhood still contains a prescribed minimal \(E_i\).

The arithmetic theorem applies more generally: it computes the total degree of the cyclotomic part, counting multiplicities, of any nonzero sparse rational polynomial in time fixed-parameter tractable in the number of its terms and polynomial in the coefficient and exponent bit lengths. The partition-based test for existence of a cyclotomic divisor is prior work (Mann; Filaseta--Schinzel). Here the added ingredients are a total-degree count without enumerating divisors of large exponents, the Ramanujan-sum test, and the graph-specific compressed characterization.

## 1. Roots of unity of a sparse polynomial

Write \(F(y)=\sum_{i=1}^t a_i y^{e_i}\) with distinct nonnegative exponents and nonzero rational coefficients. Let \(\mu_N=\{\zeta\in\mathbb C:\zeta^N=1\}\). For each block \(B\subseteq[t]\) of size at least 2 choose \(i_0\in B\) and define
\[
g_B=\gcd_{i\in B}|e_i-e_{i_0}|>0,\qquad
u_i=(e_i-e_{i_0})/g_B.
\]
Let \(M_k=\prod_{p\le k,\ p\text{ prime}}p\). For each squarefree \(d\mid M_{|B|}\), compute the nonnegative integer (or rational number)
\[
R_{B,d}=\sum_{i,j\in B}a_i a_j\prod_{p\mid d}
\begin{cases}
p-1,&p\mid (u_i-u_j),\\
-1,&p\nmid(u_i-u_j).
\end{cases} \tag{2}
\]
Retain \(d\) exactly when \(R_{B,d}=0\). Define the block indicator set
\[
Z_B=\bigcup_{\substack{d\mid M_{|B|}\\ R_{B,d}=0}}
\left(\mu_{g_Bd}\setminus\bigcup_{p\mid d}\mu_{g_Bd/p}\right).
\]
Then the set of all distinct roots of unity of \(F\) is exactly
\[
Z(F)=\bigcup_{\mathcal P}\ \bigcap_{B\in\mathcal P}Z_B, \tag{3}
\]
where \(\mathcal P\) runs through the set partitions of \([t]\) into blocks of size at least two. The union is empty if \(t=1\).

### Proof of (2) and (3)

For squarefree \(d\), the Ramanujan sum over primitive \(d\)-th roots is
\[
\sum_{\eta:\operatorname{ord}(\eta)=d}\eta^h
=\prod_{p\mid d}\bigl(p-1\text{ if }p\mid h,\ -1\text{ otherwise}\bigr).
\]
This follows by decomposing \(\mu_d\) into the product of its prime-order components and summing the nonidentity roots of each prime order. Expanding the squared modulus of \(\sum_{i\in B}a_i\eta^{u_i}\) and summing over primitive \(d\)-th roots gives exactly (2). In particular (2) is nonnegative, and is zero if and only if this sum vanishes at every primitive \(d\)-th root. Since its coefficients are rational, vanishing at any one primitive root implies vanishing at every one, by the irreducibility of \(\Phi_d\) (multiply by a monomial if some \(u_i<0\)).

For completeness, the rational relation bound of Mann (1965) states that in an irredundant vanishing relation of \(k\) rationally weighted roots of unity, the order of every ratio of two terms' roots of unity divides \(M_k\). Here is a short proof. Normalize one root to 1, and let \(m\) be the lcm of the orders of the normalized roots. If \(p^h\Vert m\), write \(m=p^h q\) with \(p\nmid q\), and express each normalized root as a \(q\)-th root times a power of a fixed primitive \(p^h\)-th root \(\xi\). If \(h\ge2\), the extension of \(\mathbb Q(\mu_{m/p})\) by \(\xi\) has degree \(p\); the powers \(1,\xi,\ldots,\xi^{p-1}\) are linearly independent over that field. Grouping by the exponent modulo \(p\) shows that each group vanishes separately. Irredundancy and the normalized root 1 force all exponents divisible by \(p\), contradicting \(p^h\Vert m\). Thus \(h=1\). Now the extension degree over \(\mathbb Q(\mu_q)\) is \(p-1\), with minimal polynomial \(1+X+\cdots+X^{p-1}\). If \(p>k\), grouping by the exponent modulo \(p\) leaves an empty group, so all coefficients of that degree-at-most-\(p-1\) relation must be zero. Irredundancy again forces all exponents divisible by \(p\), a contradiction. Hence \(p\le k\), proving Mann's bound.

If a root of unity \(\zeta\) makes \(F(\zeta)=0\), partition its terms into irredundant vanishing subsums. Each block has at least two terms. By Mann, \(\zeta^{M_{|B|}(e_i-e_{i_0})}=1\) for all \(i\in B\); Bézout's identity gives \(\zeta^{M_{|B|}g_B}=1\). Thus \(\eta=\zeta^{g_B}\) has order \(d\mid M_{|B|}\), and \(\sum_{i\in B}a_i\eta^{u_i}=0\). The Ramanujan test retains \(d\). Conversely, membership of \(\zeta\) in the indicated cell means exactly that \(\zeta^{g_B}\) has order \(d\): it satisfies the power \(g_Bd\) equation but none of the equations with a prime factor of \(d\) removed. The zero Ramanujan test then guarantees the block sum vanishes at \(\zeta\). Summing over blocks proves the converse of (3). QED.

## 2. Counting without expanding any high-degree polynomial

Represent finite-set indicators on roots of unity as formal integer sums \(\sum_N c_N1_{\mu_N}\), stored in a dictionary. Addition is ordinary dictionary addition, while multiplication of indicators uses
\[
1_{\mu_A}1_{\mu_B}=1_{\mu_{\gcd(A,B)}}.
\]
Union of two actual set indicators is \(U+V-UV\), and intersection is \(UV\). A cell in (3) is represented by
\[
1_{\mu_{gd}}\prod_{p\mid d}(1-1_{\mu_{gd/p}}).
\]
This expansion requires only the stated integer operations; distinct \(d\)'s for a fixed block describe disjoint sets. No factorization of \(g\) is used. Compute (3) by these indicator operations, or by subset dynamic programming that chooses a block containing the smallest remaining index and recurses on the complement. Finally,
\[
|Z|=\sum_N c_N N
\]
for every resulting finite-set indicator, since \(|\mu_N|=N\). This handles all overlaps exactly, including cells defined by enormous powers.

## 3. Multiplicities and the final integer

Use the Euler differential operator \(L=y\,d/dy\). For a nonzero complex number \(\zeta\), the multiplicity as a root of \(F\) is at least \(k\) if and only if \(F,LF,\ldots,L^{k-1}F\) all vanish at \(\zeta\). This follows because \(L^j\) is a triangular combination of ordinary derivatives with leading coefficient \(y^j\), nonzero at \(\zeta\). Also
\[
L^jF=\sum_i a_i e_i^j y^{e_i}.
\]
Terms with zero coefficient are removed before applying (3). A nonzero root has multiplicity at most \(t-1\): if the first \(t\) Euler derivatives all vanish, their values give the Vandermonde system on the distinct \(e_i\) with unknowns \(a_i\zeta^{e_i}\), impossible since each is nonzero.

The required cyclotomic-part degree is therefore exactly
\[
C(F)=\sum_{k=1}^{t-1}\left|\bigcap_{j=0}^{k-1}Z(L^jF)\right|. \tag{4}
\]
Every set and cardinality in (4) is computed by Sections 1--2. The empty intersection convention is not needed. If a positive derivative vanishes identically in a degenerate case, its zero condition imposes no further restriction; a nonconstant polynomial with distinct exponents never has this issue, and a monomial has no nonzero roots.

## 4. Application to domination graphs

Inclusion--exclusion on missed minimal neighborhoods gives \(P_G(y)=D(G,y-1)=\sum_e b_e y^e\) from the theorem. It is monic of degree \(n\), with at most \(2^r\) nonzero terms. Its constant is the nonzero odd integer \(D(G,-1)\): count modulo two the ordered pairs \((S,T)\) with \(T\cap N[S]=\varnothing\). Summing over \(S\) gives the parity of the number of dominating sets; swapping \(S,T\) is an involution whose only fixed point is the empty pair. Thus \(D(G,-1)\) is odd. If all roots have modulus at most one, the product of their moduli equals the absolute value of this nonzero integer, so all roots have modulus exactly one. Kronecker's theorem for monic integer polynomials now says they are roots of unity. Conversely, if (4) is \(n\), all \(n\) roots counting multiplicity are roots of unity and hence in the closed disk. This proves (1).

## 5. Complexity

For a polynomial with \(t\) terms, all enumerations of subsets, set partitions, primes \(\le t\), and divisors of \(M_t\) are bounded by a function of \(t\) alone. There are finitely many initial indicator indices \(g_Bd/e\), at most a function of \(t\); every subsequent index is a gcd of some of these, so the total dictionary size is bounded by another function of \(t\) alone. Every index has bit length \(O(\log(\max e_i+1)+\log M_t)\). The indicator coefficients arise from a bounded-in-\(t\) number of integer operations on 0,1 and therefore also have bit lengths bounded in terms of \(t\). The derivative coefficient \(a_i e_i^j\), \(j<t\), has bit length \(O(\log(|a_i|+1)+t\log(\max e_i+1))\) for integer input; rational coefficients can first be cleared of denominators. Thus the entire bit complexity is \(F(t)\operatorname{poly}(\text{input bit length})\). The large constants are not claimed practical for large \(t\).

For the graph count input, all \(f(J)\) are computed by subset zeta transform on \(2^r\) entries; \(t\le2^r\), \(e_i\le n\), and \(|b_e|\le2^r\). Hence the claimed \(F(r)\operatorname{poly}(\log(n+1))\) bound. On explicit graph input one can obtain distinct minimal closed neighborhoods and membership counts by straightforward polynomial-time set comparisons, then apply the same bound. In particular arbitrary multiplicity blowups do not increase the parameter.

## 6. Reproduction, examples, and prior work

The [exact Python implementation](../sims/sparse-cyclotomic-degree-agent49.py) uses the indicator algebra and Ramanujan-square test, with no numerical roots. Local execution passed 100 independently checked random sparse polynomials of degree at most 12 against exhaustive exact dense cyclotomic division. It also checked both \(y^N-1\) and \(y^N+1\) for \(N=10^{40}+3\), repeated-root products with exponents near \(10^{30}\), a product with noncyclotomic residual \(y+2\), and the genuine 19-vertex graph polynomial
\[
(y^8+1)(y^6-1)(y^5-1)
=y^{19}-y^{14}-y^{13}+y^{11}+y^8-y^6-y^5+1.
\]
For the latter it found 18 distinct roots of unity and one root of multiplicity at least 2, giving total degree 19. The two-binomial compressed graph test and overlapping private-edge negative test illustrate the input mode.

Prior: H. B. Mann, *On linear relations between roots of unity*, Mathematika 12 (1965), 107--117, DOI 10.1112/S0025579300005210; M. Filaseta and A. Schinzel, *On testing the divisibility of lacunary polynomials by cyclotomic polynomials*, Math. Comp. 73 (2004), 957--965, DOI 10.1090/S0025-5718-03-01589-8, gives a fixed-sparsity polynomial-time test for existence of a cyclotomic divisor using vanishing-relation partitions. H. W. Lenstra's small-degree lacunary factor algorithm also finds cyclotomic factors up to a degree bound. These are explicitly acknowledged: no priority claim for the irredundant relation partition method. The additional exact total-degree count with multiplicities by gcd-indicator algebra and the compressed graph criterion are the contributions of this note. A scoped search did not identify this graph application, but independent priority review remains necessary.

The theorem is a complete, factorization-free arithmetic characterization answering the root condition in Oboudi's Problem 1. Whether the original question is taken to require a simpler conventional structural description should be adjudicated separately; no verified original-problem count is incremented here. The private-clutter and minimal-center theorems supply genuine structural classifications of broad subclasses beyond arithmetic recognition.
