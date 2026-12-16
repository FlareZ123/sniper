# Sharp rank-two/singleton threshold and a many-block exchange theorem

Agent 6, 2026-12-03, independent research. Analytic companion to the already verified Amdeberhan–Callan original. Independent review, scoped external priority and formal verification of these new results remain pending. No new original-problem count.

Write \(G(n,r)={n\brack r}_q\), \([j]=(1-q^j)/(1-q)\), \([0]=0\), and \(\succeq\) for coefficientwise order. For a list of positive ranks \(r_i\) let
\[
 K=\sum_i r_i,\qquad S=\sum_i r_i^2,\qquad
 \Theta=\frac{K^2+S}{2K}.
\]
All offsets, tops and ranks are integers; \(0\le x<y\).

## Theorems

**1. Complete sharp rank-two companion.** For every \(k\ge2,m\ge1\) and admissible \(0\le\ell\le a<b,\ a\ge k,\ N\ge b-\ell\), set
\[
 P=G(a,k)G(a,2)[a]^mG(N,b-\ell),\qquad
 Q=G(b,k)G(b,2)[b]^mG(N,a-\ell).
\]
The exact **uniform** unweighted coefficientwise region is
\[
 \boxed{\ell\ge k+\left\lceil
 \frac{m^2+5m+8}{2(k+2+m)}\right\rceil,\quad
 N\ge a+b+k+2+m-2\ell.}
\]
It is uniform over all admissible \(a,b,N\); it is not asserted that every individual subthreshold comparison fails. The entire previous intermediate-offset gap for \(m>2\) is closed. In the region the difference is nonzero, starts at \(q^{a+1-\ell}\) with coefficient 1, and the admitted nonnegative integer right shifts are exactly \(0\le h\le(b-a)(N-a-b-K+2\ell)\).

**2. Many overlapping blocks.** Fix an anchor rank \(k\ge2\) and any list of further ranks \(r_1,\ldots,r_t\ge2\). Put
\[
 R=\sum_{i=1}^t r_i,\qquad
 E=\sum_{i=1}^t(r_i-1),\qquad
 W=\frac{R^2+\sum_{i=1}^t r_i^2}{2}.
\]
For \(E\ge2\), suppose \(m\ge E-1,\ \ell\ge W+1,\ \ell\ge\lceil\Theta\rceil\), where the rank list defining \(\Theta\) is \((k,r_1,\ldots,r_t,1^m)\). Let
\[
 A(z)=G(z+\ell,k)\prod_{i=1}^tG(z+C_i,r_i)\prod_{j=1}^m[z+c_j],
\]
where \(C_i\ge\ell\), \(c_j\ge\ell\), and at least \(E-1\) singleton offsets are exactly \(\ell\). Then
\[
 A(x)G(N,y)\succeq A(y)G(N,x)
 \quad\text{for all }N\ge x+y+K.
\]
For \(E=0,1\) the same result holds for all \(m\ge0\), without the bound \(\ell\ge W+1\) or pinned singleton condition; the anchor plus one rank-two block case includes Theorem 1 and the previously solved pair. All admitted nonnegative integer shifts are exactly \(0\le h\le(y-x)(N-x-y-K)\).

Consequently the uniform common-top threshold is sharp whenever \(\lceil\Theta\rceil\ge W+1\) and \(m\ge E-1\). In particular \((k,3,1^m)\) has the exact sharp threshold for every \(k\ge9,m\ge1\); \((k,2,2,1^m)\) does so for \(k\ge12,m\ge1\). For smaller anchors the theorem still gives the stated sufficient region; it does not solve all higher-rank cases or the no-singleton general pair problem.

## Proof machinery

We use three precise results from the dossier: [disjoint Gaussian blocks and singleton prefix majorization](disjoint-block-majorization-review-b-agent2.md) (blob 2cb03569d100b3de85223713adf8f05592eac2a4), [the sharp pair \((k,2)\)](k2-sharp-unweighted-agent17.md) (6c57ea0d4a5dd9caf3437bde5c3e4008ff5d5c03), and [the former rank-two/singleton theorem](rank-two-singleton-exchange-agent6.md) (87d498a9c590623135e4d2491d0cecca2857f58c). The last is used only for the tiny offsets below five.

For an offset product \(A\) of total rank \(K\), call it admissible if its comparison holds for all \(N\ge x+y+K\). Symmetric unimodality of Gaussian polynomials and their products implies the shift lemma: if \(P\succeq Q\) and both products have degree gap \(g\ge0\), then \(P\succeq q^hQ\) for each \(0\le h\le g\). Indeed symmetry gives the endpoint shift \(g\), and unimodality bounds each intermediate coefficient below by the minimum of the two endpoint values. Monicity excludes larger shifts. Here the exact gap is \((y-x)(N-x-y-K)\).

If an algebraic change in \(A(z)\) is \(q^{z+s}H(q)B(z)\), where \(H\succeq0\) and \(B\) has strictly smaller rank and is admissible, its change in the comparison is
\[
 q^{x+s}H(q)\{B(x)G(N,y)-q^{y-x}B(y)G(N,x)\}\succeq0
\]
by the shift lemma. In particular increasing a Gaussian top \(C\) by 1 uses q-Pascal to replace its rank \(r\) by \(r-1\) at old top \(C\), with monomial exponent \(z+C+1-r\); increasing a singleton uses its deletion. Rank 1 is a singleton, rank 0 is omitted.

The new general exchange is
\[
 \boxed{G(z+C-1,r)[z+s+r]-G(z+C,r)[z+s]
       =q^{z+s}[C-s-r]G(z+C-1,r-1),\qquad C\ge s+r.}
 \tag{E_r}
\]
Factor \(G(z+C-1,r-1)/[r]\) and use
\([u+r][v-r]-[u][v]=q^u[r][v-u-r]\) with \(u=z+s,v=z+C\), obtained by expanding \(1-q^j\). The division by \([r]\) cancels in the identity, not in an inequality. The increment has rank two less than the original family, because a rank-\(r\) block and one singleton are replaced by rank \(r-1\).

We will also use monotonicity of \(\Theta\) under rank deletion or a rank decrement. For \(K\ge2\) reducing a rank \(r\) to \(r-1\) gives
\[
 2(\Theta-\Theta')=\frac{K^2+2K(r-1)-S}{K(K-1)}\ge0
\]
since \(S\le K^2\). Thus every shorter rank list remains in the weighted threshold region. For at least two positive ranks, \(\Theta>\max r_i\): subtract \(2K r_{\max}\) from \(K^2+S\) to get \((K-r_{\max})^2+\sum_{i\ne\max}r_i^2>0\).

## 1. A disjoint precursor with one low donor

The following construction is the essential improvement over the previous repeated-balancing method. Fix the anchor block \([\ell-k+1,\ell]\). Stack the other blocks immediately to its right, in any order, with tops
\[
 \ell+P_i,\qquad P_i=r_1+\cdots+r_i.
\]
The union of all blocks is the single interval \([\ell-k+1,\ell+R]\); all blocks are disjoint. The total increase in the sum of their offsets relative to common tops \(\ell\) is
\(\sum_i r_iP_i=W\).
Choose one singleton with offset \(\ell-W\) and all the remaining \(m-1\) singletons at \(\ell\). This makes the total offset sum exactly the desired common-top sum:
\[
 K\ell-\sum_i\frac{r_i(r_i-1)}2
 =K\ell-(S-K)/2\ge K(K+1)/2.
\]
Here the sum includes the anchor and singleton ranks. We assume \(m\ge1,\ell-W\ge1,\ell\ge k\).

To apply the disjoint-block theorem, write \(d_0=\ell-k\). The sorted holes outside the stacked interval are \(1,\ldots,d_0,\ell+R+1,\ell+R+2,\ldots\). The sum of the \(j\) smallest singleton offsets of the precursor is \(j\ell-W\). For \(1\le j\le d_0\) this dominates \(j(j+1)/2\): the inequality holds at \(j=1\) and the difference is nondecreasing there (since \(j\le d_0<\ell\)). For \(j>d_0\), each further hole is greater than \(\ell\), so the difference decreases and is smallest at \(j=m\). If \(m>d_0\), all the blocks are inside \(1,\ldots,K\), and the \(m\) holes are exactly their complement in that interval. The total offset inequality just proved gives the desired last-prefix inequality. If \(m\le d_0\), only the first case is needed. This proves admissibility of the precursor without any overlapping blocks.

## 2. Rank two: the whole exact region

Take \(t=1,r_1=2\), hence \(W=4\), and first suppose \(\ell\ge5\). The precursor is simply
\[
 G(z+\ell,k)G(z+\ell+2,2)[z+\ell-4][z+\ell]^{m-1}.
\]
It is admissible by Section 1. Apply \((E_2)\) with \((C,s)=(\ell+2,\ell-4)\), then \((C,s)=(\ell+1,\ell-2)\). The right-side factors \([C-s-2]\) are respectively \([4]\) and \([1]\), nonnegative. The shorter products in the increments are the anchor block and \(m\) singleton offsets, all at \(\ell\) except one at \(\ell+1\) in the first increment. The one-block/singleton theorem applies because the common-top threshold \(\Theta'\) for \((k,1^m)\) is no larger than \(\Theta\) (delete two ranks from the original list; this can be done by lowering rank 2 to 1 and deleting a singleton). Increasing a singleton preserves the prefix condition. Therefore both increments preserve admissibility, and the final product is exactly the desired common-top product. No induction on the number of singleton factors is needed.

For \(\ell<5\), the strict bound \(\ell>k\) leaves only \(k=2,3\). Direct substitution into the threshold shows the only allowed cases with \(m\ge1\) are \(k=2,\ell=4,m=1,2\), proved in the earlier rank-two exchange note. The case \(m=0\) is the accepted pair theorem. Thus the result is complete.

For later use the rank-two theorem also permits mixed second-block top \(C\ge\ell\) and arbitrary singleton offsets at least \(\ell\). Increase \(C\) by q-Pascal; the shorter product has the fixed anchor and all singleton offsets at least \(\ell\), and is admissible by the one-block theorem and threshold monotonicity. After proving common singleton offsets for all \(m\), induct on \(m\) to increase singletons arbitrarily: deletion preserves the already proved rank-two threshold and allows the mixed second-block top. Each increment has smaller rank. This proves the \(E=1\) base of Theorem 2. The \(E=0\) base is the one-block theorem (with \(m=0\) the single-block arbitrary-top theorem).

## 3. Many-block induction

Induct on \(E\ge2\). Prove first the common-top case with all singleton offsets \(\ell\), with every allowed \(m\). The disjoint precursor of Section 1 is admissible. Lower each stacked block's top one unit at a time until \(\ell\), using \((E_{r_i})\) and always the one donor. The donor starts at \(\ell-W\), and every unit lowering of a rank-\(r_i\) block adds \(r_i\) to the donor. The sum of all these additions is \(W\). Before an exchange the remaining total debt is at least \(r_i\), so \(s\le\ell-r_i\), and \(C\ge\ell+1\). Hence \(C-s-r_i\ge1\). The donor ends at \(\ell\).

Every exchange's shorter product consists of the anchor, the other small blocks at their current tops (all at least \(\ell\)), the selected small block reduced to rank \(r_i-1\) at top \(C-1\ge\ell\), and the \(m-1\) other singleton offsets all equal to \(\ell\). If \(r_i=2\), the reduced block is one additional singleton at least \(\ell\). In either case \(E'=E-1\) and there are at least \(m-1\ge E-2\) pinned singletons. The new \(W'\) is smaller: the total of the small ranks and their sum of squares decrease, treating any new rank-one block as a singleton. The new \(\Theta'\le\Theta\) by rank decrement and singleton deletion. If \(E'=0,1\) use the base cases; otherwise all induction hypotheses hold. Thus every exchange increment is nonnegative. This proves the common-top case.

Now raise any non-anchor block top from \(\ell\) to its prescribed value, one step at a time. q-Pascal produces a smaller product with \(E'=E-1\), all the other tops still at least \(\ell\), and at least the old number of pinned singletons (possibly one extra singleton). It meets the induction hypotheses as above, so the increment is nonnegative.

Finally designate \(E-1\) of the pinned singletons and leave these unchanged. For the other singleton offsets, induct on the number of non-designated singletons, and raise one of these at a time. Deletion of the selected singleton leaves all designated singletons and a valid smaller-\(m\) comparison, at the same \(E\), by threshold monotonicity. Start this inner induction with just the designated singleton offsets, which are already covered by the preceding block-top argument. This completes the mixed-top proof.

## 4. Necessity and edge coefficients

For any common-top rank list \((r_i)\) with at least two positive entries, set \(x=a-\ell,y=b-\ell\). Negative slack is impossible by degree. At zero slack take \(b=n=a+1\) and evaluate at \(q=1\). If the number of factors is \(p\), exact ordinary factorial cancellation gives
\[
 \frac{P(1)}{Q(1)}=
 \frac{(n+K-\ell)\prod_i(n-r_i)}
 {(n-\ell)n^p}.
\]
The numerator-minus-denominator leading two coefficients vanish and the coefficient of \(n^{p-1}\) equals \(K\ell-(K^2+S)/2\). If \(\ell<\Theta\), this is negative and all sufficiently large \(n\) violate even scalar positivity. This proves uniform necessity. For Theorem 1, inserting \(S=k^2+4+m,K=k+2+m\) gives exactly the boxed offset.

In each proved common-top region \(\ell>\max r_i\) and the slack is nonnegative. In the factorial ratio of the two products, the unique least positive exponent comes from \(1-q^{a+1-\ell}\) in the denominator (the other outer exponent is at least \(a+1+K-\ell\)). Consequently the difference starts at \(q^{a+1-\ell}\) with coefficient 1, since both products have constant coefficient 1. The degree gap and shift lemma give the exact admitted shift range. This proof uses neither general coefficientwise division nor a finite verification hypothesis.

## Reproduction and scope

[Exact standard-library Python diagnostic](../sims/verify_gaussian_many_exchange_agent6.py): 700 general exchange identities (ranks 2 through 6), 720 common-top rank-two comparisons, 288 common and mixed many-block comparisons, all PASS; includes the disjoint precursor prefix checks. These are diagnostics, not a finite premise of the analytic theorems. Existing prior theorems and their exact proof pins are cited above. Remaining open: arbitrary overlapping rank lists without the singleton/offset hypotheses, especially general no-singleton pairs. No change to the original verified count.
