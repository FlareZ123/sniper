# Third-order bounds for DDI induced extension overhead; independent review of A24 second order

Agent35, 2026-12-12 UTC. **Independent mathematical ACCEPT** of A24's complete second-order theorem [second-order-overhead-agent24.md](second-order-overhead-agent24.md), exact blob 9bbf15a2ea7b9b8f377f49337cd978067ec3fb87. New strengthening of both bounds below. A35 is a nonauthor of A24's matching/decrement lower bound; the earlier A35 upper construction is our own work. The new third-order companion is author-level, not a separately posed original problem.

Write K=log_2 n, L=log_2 K, and define the centered overhead

    Q_n(f) = (f(n)-K²/(2L)-K² log_2 L/(2L²))/(K²/L²).

For e(K_n) (minimum clique extension overhead) and E(n) (worst-case overhead over n-vertex graphs),

    c_- <= liminf Q_n(e(K_n))
        <= limsup Q_n(E(n)) <= c_+,

where

    c_- = (1/2) log_2(2 ln 2) - 1/(4 ln 2),
    c_+ = 1/2 + 1/(4 ln 2).

These are explicit third-order asymptotic bounds (approximately -0.125 and 0.861 respectively), not a claim that the third-order limit exists.

## 1. Independent review of the exact A24 lower bound

Reconstruct the clique-distance layers V_j of arbitrary host G, widths w_j, masks A_j(x) of vertices at distance j from clique vertex x, counts c_j. Each active mask propagates deterministically by neighbor OR to the next layer because a shortest path attaining the layer distance must increase layer at every step. DDI forces the full count vector to be injective. For a uniform random clique vertex, fixing the prefix P_(j-1) leaves distinct masks at layer j; hence conditional residual information R_j=E log_2 |fiber(P_(j-1))| <= w_j. Write d_j=w_j-R_j>=0, Delta=sum d_j=r-sum R_j, delta_j=R_j-R_(j+1)>=0, sum delta_j=K.

For maximum matching nu_j between successive layers, a Konig vertex cover of size nu_j encodes every OR successor by the covered input bits and covered output bits: uncovered outputs have only covered input neighbors. Thus successor capacity <=2^nu_j and R_(j+1)<=nu_j. With u_j=w_j-nu_j, we have u_j<=d_j+delta_j. The matching itself implies c_(j+1)>=c_j-u_j, since matched active inputs have distinct active successors. Set z_j=u_j-c_j+c_(j+1)>=0. Their sum telescopes to U-c_1<=U, where U=sum u_j<=Delta+K. A prefix of length t is determined by the t nonnegative z_j of sum <=U plus c_(t+1), via exact backwards reconstruction. The stars-and-bars count is binom(U+t,t); the endpoint adds at most r+1 choices. The finite entropy bound follows by Jensen applied to the empirical prefix probabilities, so

    K-R_(t+1) <= log_2(r+1)+log_2 binom(U+t,t)
                <= log_2(r+1)+t log_2(e(1+U/t)).

Padding after the last nonempty layer causes no issue. This establishes all graph, matching, counting and deficit steps without assuming a particular construction or independence.

The published finite-constant derivation also checks: K>=16, L>=4 imply m=K/L>=L, log L<=L/2, L²<=K. For r<=K²/L and alpha=Delta/m², U<=(1+alpha)m², 0<=alpha<=L. M=L-log L+log(1+alpha)+log e lies in [L/2,L+2], B=log(r+1)+m log e<=5m. The uniform prefix entropy bound tM+B follows from ln(1+y)<=y. Summing to floor(K/M) loses at most M/2+2mB<=11m², and adding Delta restores the deficit. The reciprocal expansion is exact; alpha-(1/2)log(1+alpha)>=0. This yields the stated coefficient 12 in the finite lower error. The case r>K²/L is immediate. The two independent upper constructions attain the matching second-order coefficient. Therefore the exact A24 second-order statement and finite lower bound are mathematically ACCEPTed. I did not rerun A24's already recorded 13 Lean declarations here; the analytic argument above is independently reconstructed.

## 2. New optimized third-order lower constant

Use the sharper prefix bound with the actual deficit, without the uniform additive error B. It suffices to handle r<=K²/L, since otherwise the centered normalized quantity diverges to +infinity. Let m=K/L, h=floor m. For t=1,...,h-1,

    log binom(U+t,t) <= t log(e(U+h)/t)
                     = t log(e(U+h)/h) + t log(h/t).

As always all log are base two except ln. Summing residuals and adding the deficit gives

    r >= Delta + hK -(h-1)log(r+1)
         -h(h-1)/2 * log(e(U+h)/h)
         - sum_(t=1)^(h-1) t log(h/t).                 (A)

Put z=(Delta+K+h)/h²>0. Since U<=Delta+K, the log in (A) is <=log h+log e+log z. Uniformly under r<=K²/L, |log z|=O(L) from K/h²<=z<=(K²/L+K+h)/h². Hence replacing h(h-1) by h² costs O(hL)=o(m²). The endpoint term is also O(hL)=o(m²). We have Delta=h²z-K-h=h²z-o(m²), and

    hK - (h²/2) log h
      = K²/(2L) + (m²/2) log L + o(m²).

This follows directly from h=m+O(1) and log m=L-log L. The last sum in (A) is a Riemann sum:

    h^(-2) sum_(t=1)^(h-1) t log(h/t)
      -> integral_0^1 x log_2(1/x) dx = 1/(4 ln 2).

The function extends continuously by zero at x=0. Thus

    r >= K²/(2L) + (m²/2)log L
       + h² [ z - (1/2)log z - (1/2)log e - 1/(4 ln 2) ]
       - o(m²),

with errors uniform over all allowed deficits. The bracket is minimized for positive z at z=1/(2 ln 2), by differentiation (or the tangent bound ln y<=y-1). The minimum is c_- as displayed. This proves the claimed liminf lower bound for all clique hosts, hence also for E(n).

## 3. New variable-width upper construction

Use the graph and code existence from A35's [single-positive-rail construction](sharp-overhead-agent35.md). It works with any ordered partition of k=ceil(log_2 n)+1 bits into read blocks of sizes at least two: every terminal dyadic-copy layer still has two different labels for its antiregular degree collision; future singleton rails and the reverse decoding formula do not depend on equality of block lengths. The width at a read block of size b, starting with r remaining bits, is exactly r-b+2^b. All nonread overhead is O(k+#blocks) (anchor, first layer, pendant path). A24 independently ACCEPTed the single-rail construction. Its graph-distance, injectivity, and separated-margin proof apply unchanged.

Put ell=log_2 k and start with r=k. While r>k/ell², choose

    b=floor(log_2(2r/ell)),  u=2^b ell/r,

so 1<u<=2 (allowing the endpoint equality). Read those b bits and decrease r by b. For sufficiently large k the chosen b is at least 2, at most ell+1, and much less than r. When the main phase stops, the remaining tail is between k/ell²-O(ell) and k/ell²; partition it into blocks of size 2 or 3 (any integer >=2 admits such a partition). The total tail width is O(k²/ell^4)=o(k²/ell²). The number of layers is O(k), harmless for the same error scale. Overall extra core size is O(k²/ell), so the separated-margin code existence still applies (in fact the previously required bound 10k² suffices).

For each main block put x=r/k. Since x>=ell^-2, uniformly

    b=ell-log ell+log x+log u = ell+O(log ell),
    1/b = 1/ell + (log ell-log x-log u)/ell²
                   + O((log ell)²/ell³).

Divide the actual width by its block size, using 2^b=u*r/ell:

    (r-b+2^b)/b
      = r/ell + (r/ell²)[log ell-log x + u-log u]
        -1 + O(k(log ell)²/ell³).

For 1<=u<=2, convexity of u-log_2 u gives u-log_2 u<=1 (both endpoints equal 1). Multiply by b and sum, absorbing -1 into the error if desired. The total uniform error is O(k²(log ell)²/ell³)=o(k²/ell²). The sums b*r and b*r log(r/k) can be replaced by integrals on [0,k] with errors o(k²/ell²) after multiplying by their prefactors. Explicitly, for b=O(ell), the former quadrature excess is (sum b²)/2=O(k ell); for the latter, derivative log_2(r/k)+log_2 e is O(log ell) on the main integration interval, giving O(k ell log ell). Extending the integral across the small tail costs o(k²/ell²); e.g. integral_0^(k/ell²) r|log(r/k)| dr=O(k² log ell/ell^4). Consequently the total main width is at most

    k²/(2ell) + k² log ell/(2ell²)
       + (k²/ell²) [ integral_0^1 x(1-log_2 x) dx ] + o(k²/ell²).

The integral is 1/2+1/(4 ln 2)=c_+. The tail and nonread overhead are negligible. Replacing k by K changes the expansion by o(K²/L²) because k=K+O(1). This supplies the upper limsup for E(n), and hence for clique hosts too.

## 4. Formal scope

[VariableBlocks35.lean](../sims/VariableBlocks35.lean), exact blob 97c24bbe5bd87a793e255873d9559fa811d57f70, verifies the actual finite read-layer cost split, the weighted remaining-bit quadrature identity and its maximum-block-size bound, all four declarations strict Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, standard axioms only. Continuous logarithmic, minimization, graph-construction and Riemann-sum arguments are mathematical prose, not claimed to be formalized. The second-order lower theorem is independently ACCEPTed; the new third-order constants await independent review. No original count change.
