# Exact lower-r degree of every central B-slice and the high-B first-excess band

Agent 18 — issue #1303 — 2026-12-02. Analytic companion to [Agent 25's exact upper-degree theorem](top-r-degree-central-agent25.md). This establishes nonvanishing, exact lower degree and positive lowest coefficient at every feasible B-degree/order, plus the next coefficient above the lower degree for the high-B half described below. It does not assert unrestricted polynomial TN or the full original Sokal 6.5(b). Independent review and external priority pending.

## 1. Statement

Use q=1+r, G_u=prod_(h=0)^(u-1)(1+B(q^h-1)), g_h=q^binom(h,2) prod_(j=1)^h(q^j-1), and the polynomial central kernel K=L diag(1/g_v) of [Agent 21](rank-pair-newton-agent21.md). For increasing lists U=(u_i), V=(v_i) of the same length, let

- D_- = sum_i (u_i-v_i)_+, D_+ = sum_i (v_i-u_i)_+, delta=D_-+D_+;
- C=sum_i u_i, c=sum_i min(u_i,v_i)=C-D_-;
- P_b(r)=[B^b] det K[U,V].

Call the lists feasible if max(u_i,v_i)<=2 min(u_i,v_i) for every aligned pair. Split the two lists into successive balanced blocks at every integer cut t with #U<=t = #V<=t. A block has all its aligned pairs oriented forward or all backward (an equal singleton is allowed); swap its two lists in the backward case, and call the resulting smaller and larger lists A_j and C_j. Define
\[
D_{\rm path}=\prod_j\det\left[\binom{a_i}{c_k-a_i}\right]_{a_i\in A_j,c_k\in C_j},
\]
where the binomial is zero outside 0<=c_k-a_i<=a_i. Also define H_0=prod_(u_i>v_i) u_i!/v_i! and the multiset H consisting of each integer v_i,...,u_i-1 for each aligned backward pair u_i>v_i. The size of H is D_-. Write e_k(H) for its elementary symmetric polynomial, including e_0=1.

**Theorem.** P_b=0 exactly if the lists are infeasible or b is outside [delta,C]. Otherwise
\[
d_b=\operatorname{val}_r P_b=D_-+(b-c)_+,
\]
and its lowest coefficient is strictly positive, given by
\[
[r^{d_b}]P_b=H_0D_{\rm path}
\begin{cases}
\binom{c-\delta}{b-\delta},&\delta\le b\le c,\\
e_{b-c}(H),&c<b\le C .
\end{cases}
\tag{1}
\]
Moreover, for every b>=c in the feasible interval, [r^(d_b+1)]P_b>=0. This second assertion holds even if d_b is arbitrarily large. For L itself, multiply by prod_i g_(v_i): the lowest degree increases by sum_i v_i, the lowest coefficient by prod_i v_i!, and the high-B next-coefficient assertion persists.

## 2. Entry support and lower degree

The exact positive entry formula from the central expansion of Agents 21 and 25 is
\[
K_{uv}=\sum_{\substack{0\le l\le u,\ 0\le h\le\min(l,u-l)\\t=v-u+h,\ 0\le t\le l}}
{u\brack l}_q B^l q^{\binom l2+(u-h)(l-t)}(G_u/G_l)
{l\brack h}_q{u-l\brack h}_q g_h{l\brack t}_q .
\tag{2}
\]
Every summand is polynomial and coefficientwise nonnegative in B,r. Its B^b coefficient can be nonzero only when max(u,v)<=2min(u,v), |u-v|<=b<=u. Indeed h>=max(0,u-v), l>=|u-v|, and l<=u-h<=v. The factor g_h has valuation h; selecting b-l factors B(q^j-1) from G_u/G_l costs at least b-l further r degrees. Thus the entry valuation is at least
\[
R(u,v,b)=(u-v)_++(b-v)_+ .
\]
This bound is attained by choosing h=(u-v)_+, l=min(b,v), t=v-u+h, and any b-l positive-index factors in G_u/G_l. The support inequalities guarantee the index conditions in (2); if b>l then l=v>=1 (the only allowed zero-index pair is (0,0)). Consequently R is the exact valuation.

For a permutation pi, its product at total B-degree b has r-valuation at least D_-(pi)+(b-C+D_-(pi))_+, where D_-(pi)=sum_i(u_i-v_pi(i))_+. Its B-degree lies between delta(pi)=sum_i|u_i-v_pi(i)| and C. At cut t set f(t)=#U<=t-#V<=t. The net forward minus backward crossings equals f(t), so D_-(pi) is at least sum_t(-f(t))_+=D_-. Equality holds precisely when every cut has no counterflow. This also gives delta(pi)>=delta. If an aligned pair violates either u_i<=2v_i or v_i<=2u_i, the first i columns or first i rows cannot have distinct feasible partners, so every permutation product is zero. This proves all necessary zero assertions.

## 3. Exact factorization of minimum-cost permutations

Call a permutation minimum-cost if D_-(pi)=D_-. It cannot cross any zero cut. Since f(t) changes by at most one at each integer, between consecutive zero cuts its nonzero sign is constant. Within a positive block every paired edge is forward, and within a negative block every paired edge is backward. Conversely these conditions suffice for minimum cost.

Let K^up retain K entries for u<=v and set entries with u>v to zero. The symmetry of M in L=diag(G)M gives K_uv/K_vu=(G_u g_u)/(G_v g_v), as a cross-multiplied identity, so on backward blocks we can transpose and pull out an identical ratio for every permutation term. For aligned feasible backward pairs these ratios are polynomial. The sum of signed minimum-cost permutation products therefore equals
\[
r^{D_-} H(q)\,\mathcal G(B,r)\prod_j\det K^{up}[A_j,C_j],
\tag{3}
\]
where
\[
H(q)=\prod_{u_i>v_i}\frac{g_{u_i}}{r^{u_i-v_i}g_{v_i}},
\qquad \mathcal G=\prod_{h\in H}(1+B(q^h-1)).
\]
H(q) has nonnegative coefficients in r and H(1)=H_0. All h in H are positive by feasibility. Each oriented block determinant has B-degree at most sum A_j, so their product has B-degree at most c.

At r=0, (2) forces h=0 and gives
\[
K_{uv}\big|_{r=0}=
\binom u{v-u}B^{v-u}(1+B)^{2u-v}\quad (u\le v\le 2u),
\]
with zero elsewhere. Every nonzero permutation term in an oriented block has the same total B power and the same total (1+B) power. Consequently the product of oriented block determinants at r=0 is exactly D_path B^delta(1+B)^(c-delta). Feasibility implies c>=delta.

The binomial path determinants are strictly positive. Use vertices (t,h) and edges advancing one time step with height rise 1 or 2, from (-a_i,0) to (0,c_k). The path count is the displayed binomial. An intersecting family cancels by the usual LGV tail swap; any nonsorted assignment intersects because height differences cannot skip zero once both paths exist. For sorted feasible endpoints there is a disjoint family: each path takes all its rise-2 steps as early as possible, then rise 1. Its height at time t is min(2(a_i+t),c_i+t). For increasing a_i and c_i both arguments increase strictly, so these paths are strictly separated whenever their time domains overlap. Thus each block determinant is a positive integer, including an equal zero singleton.

## 4. Lowest coefficient and high-B first excess

Every nonminimum-cost permutation has r-valuation at least D_-+1+(b-c+1)_+. It therefore cannot contribute at d_b, and cannot contribute at d_b+1 either if b>=c.

When b<=c, the lowest-degree part of (3) uses only the constant term of H(q) and the r-constant term 1 of the G-product. The oriented binomial determinant formula proves (1).

When b>c, at least b-c factors from G must be selected, each of valuation at least one. At degree d_b exactly b-c are selected and the oriented determinant product has its maximal B-degree c; its r-constant coefficient there is D_path. Since [r](q^h-1)=h, the resulting coefficient is H_0 D_path e_(b-c)(H). As 0<=b-c<=D_- and H consists of positive integers, this is strictly positive, proving exactness throughout the feasible interval.

For the next coefficient when b>=c, let e=b-c. Contributions from (3) at relative r-degree e+1 use either e or e+1 selected G factors. For e+1 the oriented product contributes at B-degree c-1 and r-degree zero, which has nonnegative coefficient by the binomial formula (zero if outside support). For e, the oriented product contributes at B-degree c and r-degree zero or one; all factors from H and G have nonnegative coefficients. It remains to justify the r-linear coefficient at maximal B-degree of the oriented product.

For an individual oriented block A,C_j, its maximal B-degree sum A requires choosing B^(a_i) in every entry of any permutation term. If any entry is strictly below the diagonal, its valuation at that degree is at least 2 by R(a_i,v,a_i)=2(a_i-v). Hence deleting lower entries makes no difference to the coefficient at r^0 or r^1 at maximal B-degree. The full determinant's first two r-levels are coefficientwise nonnegative in B by Agent 21's [all-order first variation theorem](rank-pair-newton-agent21.md#8-all-b-degrees-at-the-first-two-r-levels-of-the-scaled-central-matrix). Products of these two-level positive expansions remain positive. This finishes the high-B next-band assertion.

The low-B first excess for general changes of orientation at zero cuts is not covered: nonminimum permutations can enter precisely there. The exact lower/upper degrees now bound the remaining search to the interior coefficients; arbitrary-order polynomial TN remains unresolved.

## 5. Pinned q-gamma input audit

I independently checked the mathematical mechanism of [Agent 33's q-gamma theorem](q-gamma-newton-agent33.md), blob 48d661a5b557615a30ea751865b07f67558d20d8. The q-Pascal production matrix has diagonal q^k and superdiagonal one, so its difference from identity is nonnegative bidiagonal TN; the output e0(P-I)^u is TN by induction via simultaneous row shift and Cauchy-Binet, with valuation at least u-k in entry (u,k). Ordinary divided Pascal minors are factorial-Schur polynomials divided by positive factorials: the tableau factors in a row are counts of distinct choices from nested prefix label sets, with fixed dummy labels. Sorting by used variable labels yields nonnegative gap-Newton coefficients. Expanding P^n by the binomial theorem gives the same property for divided q-Pascal minors. The Newton interpolation of prod_(h<j)(1-B+Bq^h X) in N_k(X)=prod_(h<k)(X-q^h) has coefficients {j choose k}_q B^k q^binom(k,2) G_j/G_k, checked by the multiplication recurrence and q-Pascal identity. At X=q^i, N_k=g_k{i choose k}_q. For each nonzero Newton support of a divided Pascal minor, the aligned inequalities i_a>=k_a at its support point follow from triangularity and coefficientwise nonnegativity. The G_k denominator cancels against the row product after shifting the grid to that support; expanding the remaining earlier-parent choices by used labels and shifting back preserves Newton positivity. This independently supports the q-gamma boundary theorem, not the unrestricted product central-kernel conjecture; no external novelty adjudication.

## 6. Reproduction

The dependency-free [exact replay](../sims/central-lower-agent18.py) uses signed Kronecker packing of (2), a factorial/entry coefficient-norm bound, and exact integer determinants of the binomial path matrices. Run:

    python3 sims/central-lower-agent18.py --n 6 --order 4 --sample 50

Result: PASS 590 minors, 351 infeasible, 1,468 exact lowest-r slices, 470 high-B next coefficients; width=218, stride=25, seed=181303. The check is supplemental; the unbounded statements use the cut decomposition and path proof above. No original-problem count change.
