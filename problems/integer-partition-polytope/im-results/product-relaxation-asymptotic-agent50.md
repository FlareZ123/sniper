# Exact product-relaxation asymptotics and a sharper vertex upper bound

Persistent Agent50 author manuscript, 4 December 2026. Fresh analytic derivation; author candidate only. No independent review signature or original-count increment is asserted. This companion refines the already accepted matching-order theorem, and does not determine the leading coefficient of the true vertex count.

## 1. Statement

Let \(v(n)\) be the number of vertices of the integer-partition polytope
\[
 P_n=\operatorname{conv}\{x\in\mathbb Z_{\ge0}^{n}:\sum_{j=1}^{n}jx_j=n\}.
\]
Define \(R(n)\) to count all ordinary partitions of \(n\), with distinct positive part sizes \(w_1,\ldots,w_d\) and positive multiplicities \(m_1,\ldots,m_d\), that satisfy
\[
 \prod_{i=1}^{d}(m_i+1)\le n+1.
\]
Thus \(R(n)\) is a necessary-condition relaxation, not the vertex count or the collision-free count. It is the same quantity denoted \(P(n)\) in Agent26's existing index-two-majority manuscript, where it is computed at finite totals.

Put
\[
 N=n+1,\qquad H=\lfloor\log_2N\rfloor,\qquad
 \delta_n=\mathbf1_{\{N\ge3\cdot2^{H-1}\}},\qquad
 F_d(n)=\frac{\binom{n-1}{d-1}}{d!}.
\]

**Theorem.** Uniformly over all positive integer \(n\) tending to infinity,
\[
 \boxed{\quad
 R(n)=F_H(n)\left(1+\frac{\delta_nH}{2}
                    +O\!\left(\frac{H^6}{n}\right)\right).
 \quad}                                                     \tag{1}
\]
The constant in \(O(\cdot)\) is absolute. In particular this estimate is valid at, immediately before, and immediately after both the dyadic and the \(3\cdot2^{H-1}\) transitions; no fractional-logarithm parameter is kept away from a boundary.

Consequently, writing \(L=\log n\) and \(a=\log2\),
\[
 \boxed{\quad
 \log v(n)\le\frac{L^2}{a}-\frac{2L\log L}{a}+O(L).
 \quad}                                                     \tag{2}
\]
The same upper bound applies to all collision-free partitions combined, hence to every finite convexity-index class \(C_k(n)\) with \(k\ge3\), and to support vertices.

More precisely,
\[
 \log R(n)=(H-1)\log n-\log H!-\log(H-1)!
             +\log(1+\delta_nH/2)+O(H^6/n),                  \tag{3}
\]
or by Stirling,
\[
 \log R(n)=(H-1)\log n-2H\log H+2H-\log(2\pi)
             +\log(1+\delta_nH/2)+O(1/H+H^6/n).              \tag{4}
\]

The exact asymptotic also proves a limitation: counting partitions using only the product constraint, even with exact total and unordered distinct sizes fully enforced, cannot replace the leading \(1/\log2\) by a smaller coefficient. This relaxation itself has that coefficient.

## 2. Why it bounds vertices

If two distinct bounded submultisets \(u,z\), with \(0\le u,z\le x\), have the same weight, then \(x+(u-z)\) and \(x-(u-z)\) are distinct nonnegative integer partitions of the same total, with midpoint \(x\). Thus every vertex has distinct weighted bounded-submultiset sums. There are exactly \(\prod_i(m_i+1)\) of these sums, all in \(\{0,\ldots,n\}\). Therefore \(v(n)\le R(n)\). This familiar step is the only vertex-specific input.

Every partition counted by \(R(n)\) has \(d\le H\), because \(m_i+1\ge2\).

## 3. Weighted exact-total counting and permutation quotient

Let \(R_d(n)\) be the contribution with exactly \(d\) distinct sizes, and let \(M_d(N)\) be the number of ordered positive integer vectors \(m=(m_1,\ldots,m_d)\) satisfying \(\prod_i(m_i+1)\le N\).

For a fixed ordered \(m\), every positive solution of
\[
 \sum_{i=1}^{d}m_iw_i=n
\]
maps injectively to the positive composition \((m_1w_1,\ldots,m_dw_d)\) of \(n\). There are \(\binom{n-1}{d-1}\) such compositions. Omitting distinctness of the \(w_i\) only enlarges this bound.

Conversely, an actual partition with \(d\) distinct sizes has exactly \(d!\) ordered representations by the pairs \((m_i,w_i)\). This remains true when some multiplicities coincide: the sizes are distinct and label the pairs. Hence
\[
 R_d(n)\le M_d(N)F_d(n).                                    \tag{5}
\]
It would be incorrect to divide the count for a single arbitrary multiplicity vector by \(d!\); (5) divides only after summing over all ordered vectors.

For completeness a simpler explicit finite bound follows by grouping \(m_i+1\) according to \(r_i=\lfloor\log_2(m_i+1)\rfloor\ge1\). Their sum is at most \(H\), so there are \(\binom Hd\) possible ordered \(r\)-vectors, and each permits at most \(2^H\le N\) ordered \(m\)-vectors. Thus
\[
 R(n)\le N\sum_{d=1}^{H}\binom Hd
                  \frac{\binom{n-1}{d-1}}{d!}.              \tag{6}
\]
Unlike the former support count, this already respects the exact weighted total before applying an upper bound. The sharper estimate below proves (1).

## 4. All smaller supports are negligible, uniformly

Assume \(H\ge4\), set \(\sigma=2\log_2H\ge4\), and write \(s=H-d\). Rankin's elementary inequality gives
\[
 \begin{aligned}
 M_d(N)
 &\le N^\sigma\left(\sum_{b=2}^{\infty}b^{-\sigma}\right)^d\\
 &= (N/2^d)^\sigma A_\sigma^d,
 \qquad A_\sigma=\sum_{b=2}^{\infty}(2/b)^\sigma.
 \end{aligned}                                             \tag{7}
\]
Indeed the summand \(N^\sigma\prod b_i^{-\sigma}\) is at least one whenever \(\prod b_i\le N\).

Let \(\alpha=2\log_2(3/2)>1\). The decreasing-integral estimate gives
\[
 \begin{aligned}
 A_\sigma-1
 &\le(2/3)^\sigma+\int_3^\infty(2/x)^\sigma\,dx\\
 &=(2/3)^\sigma\left(1+\frac3{\sigma-1}\right)
 \le2H^{-\alpha}.
 \end{aligned}
\]
Consequently \(A_\sigma^d\le\exp(2H^{1-\alpha})\le e^2\). Since \(N<2^{H+1}\), (7) yields the uniform estimate
\[
 M_{H-s}(N)\le e^2H^{2(s+1)}.                               \tag{8}
\]

The exact ratio
\[
 \frac{F_{d-1}(n)}{F_d(n)}
       =\frac{d(d-1)}{n-d+1}
       \le\frac{H^2}{n-H}                                  \tag{9}
\]
holds for \(2\le d\le H\). Combining (5), (8), and (9),
\[
 \begin{aligned}
 \sum_{d<H}R_d(n)
 &\le e^2H^2F_H(n)
       \sum_{s=1}^{H-1}\left(\frac{H^4}{n-H}\right)^s\\
 &=O(H^6/n)\,F_H(n).                                       \tag{10}
 \end{aligned}
\]
For an explicit justification of the final uniform \(O\), eventually \(n\ge2H\) and \(H^4/(n-H)\le1/2\); the right-hand side is then at most \(4e^2H^6F_H(n)/n\). All discarded constants are independent of \(N/2^H\).

## 5. The only possible maximal-support profiles

For \(d=H\),
\[
 \prod_{i=1}^{H}\frac{m_i+1}{2}\le\frac{N}{2^H}<2.
\]
If one \(m_i\ge3\), its single factor is already at least two, impossible. If two multiplicities equal two, their factors multiply to \(9/4>2\), again impossible.

Thus the only maximal-support profiles are:

1. All \(H\) multiplicities are one.
2. Exactly one multiplicity is two, all others one.

The second profile is allowed exactly when \(N\ge3\cdot2^{H-1}\), which is precisely \(\delta_n=1\). The weak inequality includes the transition itself. This classification has no asymptotic error.

## 6. Squarefree maximal support

Let
\[
 S_1=\binom{n-1}{H-1}
\]
count all ordered positive compositions of \(n\) into \(H\) coordinates.

For any specified pair \(i\ne j\), compositions with \(w_i=w_j\) can be encoded as positive solutions of one weighted equation on \(H-1\) variables, with the merged variable carrying coefficient two. Mapping each variable to its weighted contribution bounds their number by \(\binom{n-1}{H-2}\). The union bound therefore shows that the fraction of compositions with any repeated coordinates is at most
\[
 \binom H2\frac{\binom{n-1}{H-2}}{\binom{n-1}{H-1}}
 =\binom H2\frac{H-1}{n-H+1}=O(H^3/n).                     \tag{11}
\]
Each distinct-coordinate composition represents an unordered squarefree partition exactly \(H!\) times. Hence
\[
 R_{H,\mathrm{squarefree}}(n)
   =F_H(n)\left(1+O(H^3/n)\right).                         \tag{12}
\]
Here and below the \(O\)-notation is two-sided; the collision correction in (12) is nonpositive.

## 7. Exactly one doubled size

Fix the first coordinate as the doubled size. Before imposing distinct sizes, let \(S_2\) count the positive solutions of
\[
 2w_1+w_2+\cdots+w_H=n.
\]
Under \(b_1=2w_1\) and \(b_i=w_i\) for \(i>1\), this counts positive compositions of \(n\) whose first coordinate is even. For first coordinate \(t\), the number is
\[
 a_t=\binom{n-t-1}{H-2},\qquad 1\le t\le n-H+1.
\]
The sequence \(a_t\) is nonincreasing and nonnegative. Pairing successive terms shows that its alternating sum, starting with \(a_1\), lies between zero and \(a_1\). Thus the odd-first and even-first composition counts differ by at most
\[
 a_1=\binom{n-2}{H-2}.
\]
Since \(a_1/S_1=(H-1)/(n-1)\),
\[
 S_2=\tfrac12S_1(1+O(H/n)).                                \tag{13}
\]

Now exclude equal **sizes** \(w_i=w_j\), rather than equal weighted contributions. For each such equality merge the two weights. The merged coefficient is three if the doubled coordinate is involved, and two otherwise; all other coefficients remain positive. As before the number is at most \(\binom{n-1}{H-2}\), regardless of whether an additional coefficient two remains. Summing over the \(\binom H2\) pairs and using (11), the count \(T_2\) of solutions with all sizes distinct satisfies
\[
 T_2=\tfrac12S_1(1+O(H^3/n)).                              \tag{14}
\]

An actual one-double partition occurs exactly \((H-1)!\) times in this fixed-first-coordinate enumeration: its unique doubled size must occupy coordinate one, and its other sizes may be permuted. Therefore, whenever \(\delta_n=1\),
\[
 R_{H,\mathrm{double}}(n)
   =\frac{H}{2}F_H(n)(1+O(H^3/n)).                         \tag{15}
\]

Combining (12) and (15),
\[
 R_H(n)=F_H(n)\left(1+\frac{\delta_nH}{2}
                           +O(H^4/n)\right).
\]
Adding (10) proves (1).

## 8. Logarithms and the actual improvement

Because \(H=O(\log n)\),
\[
 \log\binom{n-1}{H-1}
 =(H-1)\log n-\log(H-1)!+O(H^2/n).
\]
Taking logarithms of (1) is harmless because \(1+\delta_nH/2\ge1\) and \(H^6/n\to0\). This proves (3). Stirling applied to \(H!\) and \((H-1)!\) gives (4).

Finally \(H=L/a+O(1)\), whence
\[
 (H-1)L=L^2/a+O(L),\qquad
 2H\log H=2L\log L/a+O(L),\qquad
 \log(1+\delta_nH/2)=O(\log L).
\]
Equations (2) and the equality
\[
 \log R(n)=L^2/a-2L\log L/a+O(L)
\]
follow. The former upper estimate in the accepted author proof was
\[
 \log v(n)\le L^2/a-L\log L/a+O(L).
\]
Thus the new estimate saves \(L\log L/a+O(L)\) in the logarithm. This is a genuine asymptotic strengthening of that upper bound, while leaving its leading coefficient unchanged.

## 9. Comparison against all current companion upper estimates

The comparison snapshot is repository commit `f77df0d24d1d3ce1cec7ce9222fa4b71733c2fab`. Its complete `im-results` directory contains 53 Markdown manuscripts. All 53 contents were retrieved at that commit and screened for vertex-count, growth, logarithmic and upper-bound statements, together with the current problem README. Relevant full manuscripts and exact pins are listed below. No smaller general true-vertex upper coefficient, and no existing \(-2L\log L/\log2\) upper term, was found in that snapshot.

| Existing result | Exact blob | Relation to the present result |
|---|---|---|
| Agent34, `vertex-growth-lower-agent34.md`, especially §3 | `6955ac3430f24905421b7c916215344dfd452ad8` | Reproduces Shlyk's \((n+1)(\binom{n+H}{H}-1)\) upper bound, hence second coefficient \(-1/\log2\). Equation (2) improves it. Its accepted lower bound is unchanged. |
| Agent26, `c2-majority-agent26.md`, §§1 and 3 | `52ba6ef4fc607a4148b4f794fbb04d4b4f937dfc` | Already defines the same exact product-bounded relaxation as \(P(n)\) and computes it for \(n\le613\). No asymptotic for it is given. The present theorem analyzes that existing relaxation and must not claim to invent it. |
| Agent26, `support-vertex-growth-agent26.md`, §§2–4 | `8c7838ff1d8477b4432011b5e0a744b595688c10` | Reuses the same general upper bound. Its \(1/(4\log2)\) descendant upper coefficient counts descendants of one fixed source, not all vertices; it does not supersede (2). |
| Agent3, `support-saturated-growth-agent3.md` | `7a8e077182ed69f3183e8889aedb79409f1ea30b` | The \(1/(2\log2)\) upper coefficient applies to a particular saturated-superincreasing subclass. The result is a lower bound for all support vertices; it is not an upper bound for \(v(n)\). |
| Agent26, `index-class-entropy-growth-agent26.md`, §§3–5 and 7 | `3bd2005162534efedd5db3db920d92f5bfe08370` | Establishes lower bounds \(\gamma_k\) for finite-index classes and relative logarithmic-exponent inequalities. In particular \(1/\log3\) for \(C_3\) is a lower bound, not a vertex upper bound. The manuscript expressly says it does not improve the vertex leading coefficient. |
| Agent26, `finite-forbidden-characterization-agent26.md`, and the fixed-maximum/ray/histogram companions | `bdbff884595bb5297641dfa9f76c1149ccabf7ef` | Periodic or quasipolynomial counts keep the support alphabet or maximum fixed. Their constants and periods vary with that alphabet, so they give no uniform improvement of the global \(v(n)\) upper estimate. |
| Agent47, `dissociated-sparse-residue-agent47.md` | `eb57bde6927c575ec4d6751f729ae5fb55b277dc` | Restricts alternatives in putative small-total/high-index fibers. It supplies no general vertex-count upper bound. |
| The remaining index-minimum, additive-gap, clean-profile, incidence, and exact-census companions | Complete 53-file manifest in the comparison record | They bound least total for a prescribed finite index, classify restricted fibers, or enumerate fixed ranges; they do not supply a sharper asymptotic upper estimate for \(v(n)\). |

This is a current-repository comparison, not a global novelty assertion. The only external fact needed is the previously inspected primary source's published product upper bound. The proof of the new statements is complete above and invokes no external asymptotic counting theorem.

## 10. What remains unresolved

The leading coefficient of \(\log v(n)/(\log n)^2\) remains between the accepted lower value \(1/(2\log2)\) and the upper value \(1/\log2\); existence of a limit is also not established here.

The exact relaxation theorem identifies where its mass lies: asymptotically all of \(R(n)\) has maximal permitted support and multiplicity profile squarefree or one-double. A stronger leading coefficient must use substantive collision-freeness or vertexhood information beyond the sole product constraint. Existing entropy-growth work also warns that collision-freeness alone supports a family with coefficient at least \(1/\log3>1/(2\log2)\), so midpoint exclusion by itself cannot establish the conjectured lower endpoint for vertices.

