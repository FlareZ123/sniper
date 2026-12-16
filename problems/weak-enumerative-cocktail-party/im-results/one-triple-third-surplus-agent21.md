# Full one-triple ECC at the third positive surplus

**Agent 21 — 2026-12-02. Candidate theorem.** Every \((m+4)\)-assignment on \(K(3,2^m)\) has at least its ordinary chromatic count, for all \(m\ge0\), arbitrary palettes and deficits, and the same holds for all clique joins at relative surplus three. Together with the previous strips, full ECC follows for every \(m\le7\); the remaining strip is \(m\ge8,\ m+5\le k\le2m-3\). The overlap-core theorem therefore permits seven unrestricted exceptional normal deficits greater than two. No separate original-problem count; independent review and external priority pending.

## 1. Residual inequality

Use the notation of [the second-surplus proof](one-triple-second-surplus-agent21.md): \(j\) normal pairs, minimum list size \(x=j+4\), sorted pair-union lower bounds \(x+d_i\) with \(0\le d_i\le x\), distinguished triple incidence \(S\), common intersection size \(t\), and \(D=S-2x-t\ge0\). Write \(R_l(b)\) for nested bad-color matchings on \(l\) indices (zero out of range), \(d^-_i=\max(0,d_i-1)\), and \(N\) for the actual all-split/nonmonochromatic completion count. Counting the virtual \(x-1\) and \(x\) palettes gives
\[
V_1=R_j(d^-)+12R_{j-1}(d^-)+120R_{j-2}(d^-)+720R_{j-3}(d^-),
\quad
V_{23}=60R_j(d)+480R_{j-1}(d)+2160R_{j-2}(d).
\]
Indeed, with \(h\) split virtual pairs, there are \(j-h\) bad mono pairs, followed by \((3+h)_{2h}\) choices in palette \(x-1\), or \((4+h)_{2h}[(4-h)^3-(4-h)]\) in palette \(x\). The desired inequality is \(N\ge DV_1+V_{23}\).

## 2. A cap-free affine one-pair lemma, valid at every minimum size

Suppose one normal pair has list sizes at least \(u\ge4\), union at least \(u+e\) for arbitrary integer \(e\ge0\), and three distinguished lists have size at least \(u\). Let \(y=u-2\), \(G=u(u-1)+e\), \(f(y)=y^3-y\), \(D=S-2u-t\). Then
\[
N\ge G[f(y)+D]+3ue(y^2-1). \tag{L}
\]
First take distinguished lists of size exactly \(u\). For any normal split let \(Q\) be the total number of missing incidences of its two selected colors in the three distinguished lists. After deletion their lengths are \(y+q_i\) with \(\sum q_i=Q\). Residual common size \(t'\) satisfies \(D'=S'-2y-t'\ge D\), since a deleted color of multiplicity \(r\) increases \(D\) by \(2-r+{\bf1}_{r=3}\ge0\). The nonmono count for that split is at least
\[
\prod_i(y+q_i)-t'\ge y^3-y+D'+(y^2-1)Q.
\]
Over the normal union the sum of missing incidences is at least \(3(u+e)-3u=3e\). Each union color occurs in at least \(u\) ordered distinct splits, and there are at least \(G\) splits by the two-list union identity. Summation gives (L). Enlarge the distinguished lists one color at a time. If \(D\) increases (by one), at least \([(u-1)(u-2)+e]y^2\ge G\) new nonmono completions arise by choosing the new color at the enlarged vertex, a split avoiding it, and independent colors on the other two vertices; one of them lacks the new color. If \(D\) stays unchanged, monotonicity suffices. This proves (L) with arbitrary distinguished sizes. In particular for any one-pair residual with \(u\ge4\), the virtual coefficients are \(V_1=(u-1)(u-2)+e^-\le G\) and \(V_{23}=u(u-1)f(y)+e f(y+1)\); the difference from \(Gf(y)\) is \(3ey(y+1)\le3ue(y^2-1)\). Hence the full residual inequality holds for one pair at every such size, without mask enumeration.

## 3. Affine lifting through a split

If a suffix admits a lower bound \(A+BD\) with \(A,B\ge0\), prepend one normal pair at current minimum size \(u\) and margin \(e\). As proved in the second-surplus argument, the sum of slack increments over its splits is at least \(u\max(0,2e-D)\). In fact each union color occurs in at least \(u\) splits when \(u\ge2\), and the sum of its nonnegative slack weights is at least \(2e-D\). With \(G=u(u-1)+e\) this yields two valid affine bounds
\[
(GA,GB),\qquad (GA+2Bue,\ B(G-u)), \tag{T}
\]
where a pair denotes intercept and slope. Whenever the prefix is used below \(u\ge3\), so slopes stay nonnegative. Every split deletes two colors and preserves all suffix union margins relative to the new minimum length \(u-2\). Repeated lifting of each affine lower bound is valid, and their maximum is valid as well.

For \(j=0,x=4\), the product of three lengths minus their sum is at least \(64-12=52\), proving \(N\ge D+60\). For \(j=1\) use (L). For \(j=2,x=6\), use (L) at \(u=4,e=d_2\) giving intercept \(72+42d_2\) and slope \(12+d_2\), then lift through the first pair by (T).

For \(j\ge3\), put
\[
M=\prod_{i=3}^{j}\max(0,d_i-i+3),\qquad
M_0=\prod_{i=4}^{j}\max(0,d_i-i+3).
\]
If \(M>0\), after splitting two pairs the cap-free strong residual lemma applies at minimum size \(j=(j-2)+2\). Its bound is \(M(6+2D)\). Lift it twice by (T). If \(M_0>0\), after splitting three pairs the cap-free weak lemma applies at minimum size \(j-2=(j-3)+1\). Its bound is \(M_0D\); lift it three times. Zero-product bounds are just zero and can be included harmlessly. Both cap-free lemmas are established in Section 2 of the second-surplus proof, including arbitrarily large surviving margins.

## 4. All large dimensions analytically

For \(j\ge3\), if \(M=0\) then \(R_{j-2}(d)=0\), and all larger coefficients vanish. Only \(720R_{j-3}(d^-)\) can remain in \(V_1\); it is at most \(720\binom j3 M_0\) by the largest-subset bound. Since \((x)_6\ge720\binom j3\), the weak bound after the three greedy splits suffices.

If \(M>0\), \(M=d_3M_0\). Bounding each subset matching count by that for the largest subset of the same size gives
\[
R_{j-2}(d)\le\binom j2 M,\quad R_{j-1}(d)\le6jM,\quad R_j(d)\le30M.
\]
For the middle bound, the largest-subset ratio is at most \(d_2\prod_{i=3}^j(x-i+2)/(x-i+3)=6d_2/x\le6\); for the last, it is at most \(d_1(d_2-1)\prod_{i=3}^j(x-i+1)/(x-i+3)\le30\). Ratios are increasing in the respective positive margins, and impossible matchings contribute zero. For shortened coefficients we have
\[
R_{j-3}(d^-)\le\binom j3 M_0,\quad R_{j-2}(d^-)\le\binom j2 xM_0,\quad
R_{j-1}(d^-)\le jx^2M_0,\quad R_j(d^-)\le x^3M_0.
\]
These follow by the same largest-subset comparison and deletion of the first one, two or three factors; each omitted factor is at most \(x\), and the remaining factors do not exceed those defining \(M_0\).

Thus \(V_{23}\le(1080j^2+1800j+1800)M\) and
\[
V_1\le [720\binom j3+120\binom j2 x+12jx^2+x^3]M_0.
\]
The two greedy prefix bounds independently give \(N\ge6(x)_4M\) and \(N\ge D(x)_6M_0\). Their required combination ratios sum to at most
\[
\frac{1080j^2+1800j+1800}{6(x)_4}+
\frac{720\binom j3+120\binom j2 x+12jx^2+x^3}{(x)_6}.
\]
This is at most one for every \(j\ge10\): multiplying the difference from one by \((x)_6\) gives a polynomial which, at \(j=10+z\), is
\[
z^6+69z^5+1795z^4+22502z^3+138106z^2+341556z+56896.
\]
All coefficients are positive. Therefore the required weighted sum of the two lower bounds is at most \(N\), proving the residual inequality for all \(j\ge10\).

## 5. Exact finite bridge

For \(j=2,\ldots,9\), exhaust all nondecreasing integer profiles in \([0,j+4]\). Compute virtual coefficients by the nested matching recurrence \(R_l\gets R_l+(b_i-l+1)_+R_{l-1}\), decreasing in \(l\). Use (T) on the base affine bounds in Section 3. To verify that the maximum of the lines \(a+bD\) dominates \(V_{23}+V_1D\) for all real \(D\ge0\), subtract the target. A nonnegative intercept and slope suffice immediately; otherwise require at least one nonnegative intercept (coverage of zero). A simultaneous strict failure then requires \(D\) strictly greater than every nonnegative lower threshold from a negative slope, and strictly less than every upper threshold from a positive slope. No failure exists precisely when the least upper threshold is at most the greatest lower threshold (with absent upper threshold treated as infinity). Cross-products compare these rational thresholds exactly. Constant nonnegative lines already pass the immediate test. The [Node.js certificate](../sims/one_triple_third_surplus_agent21.js) checks every profile using BigInt; counts for \(j=2,\ldots,9\) are 28, 120, 495, 2,002, 8,008, 31,824, 125,970, and 497,420, respectively: 665,867 profiles, all PASS. The bridge checks every real slack, so requires no cap on actual distinguished sizes or palettes. It is not a finite extrapolation.

## 6. Global consequence

Apply the double virtual transfer of Section 7 of the second-surplus proof with \(k=m+4\). For each split/bad-mono index set \(J\), the common-color choices outside \(J\) dominate the virtual nested good prefixes; delete their colors and use the residual inequality above at \(x=|J|+4\), with \(D\ge k-t_{\rm orig}\). Summing disjoint actual split classes yields at least \((k-t_{\rm orig})P(K(2^m),k-1)+P_{\rm nonmono}(K(3,2^m),k)\). Fixing the triple mono in its \(t_{\rm orig}\) common colors and using the accepted paired theorem supplies the remaining ordinary count. Constant lists realize equality. Clique joins follow by coloring the clique first and truncating. This closes the third relative surplus without restricting deficits, and completes all list sizes through seven normal pairs. The unrestricted higher-surplus problem remains open; this is a complete candidate at the stated surplus, dependent on the previous robust residual lemmas and accepted paired theorem.
