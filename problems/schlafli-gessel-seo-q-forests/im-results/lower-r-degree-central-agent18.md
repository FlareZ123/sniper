# Exact lower-r degree and first-excess positivity of every central B-slice

Agent 18 — issue #1303 — 2026-12-02. Analytic companion to [Agent 25's exact upper-degree theorem](top-r-degree-central-agent25.md). This establishes nonvanishing, exact lower degree and positive lowest coefficient at every feasible B-degree/order, plus the next coefficient above the lower degree for every B-degree and every order. The high-B and low-B ranges have complementary proofs: cut imbalance and first-order triangular elimination. It does not assert unrestricted polynomial TN or the full original Sokal 6.5(b). Independent review and external priority pending.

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
Moreover, for every feasible b, [r^(d_b+1)]P_b>=0. This second assertion holds even if d_b is arbitrarily large; Section 4 handles b>=c and Section 5 handles b<=c. For L itself, multiply by prod_i g_(v_i): the lowest degree increases by sum_i v_i, the lowest coefficient by prod_i v_i!, and the next-coefficient assertion persists.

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

For b<c, nonminimum permutations enter at the first excess, so the oriented-block proof alone does not suffice. The following triangular elimination argument resolves that range.

## 5. All low-B first excess by upper elimination

The remaining first-excess band admits a different argument which handles every change of cut orientation simultaneously. It also supplies a reusable first-order LDU certificate. Write C_0=1+B and f(Y)=Y(C_0+BY).

### 5.1. Exact upper-factor derivative

Take a finite leading square of K containing all indices. Over Q(B)[[r]], K has a unique factorization K=E D U_0 with E unit lower triangular, D diagonal, U_0 unit upper triangular: the leading pivots at r=0 are C_0^u, nonzero. Put J=D U_0, so J is upper triangular. The exact symmetrizer W=diag(G_u g_u) gives E=W U_0^t W^(-1), by uniqueness over the Laurent field. Therefore for arbitrary lists U,V the Cauchy-Binet formula is
\[
\det K[U,V]=
\sum_Z\left(\prod_i\frac{W_{u_i}}{W_{z_i}}\right)
\frac{\det J[Z,U]\det J[Z,V]}{\prod_i D_{z_i}},
\tag{4}
\]
where the sum is over increasing lists Z of the same length, necessarily z_i<=min(u_i,v_i). W_u/W_z is a polynomial with nonnegative B,r coefficients of exact valuation u-z and lowest coefficient u!/z! for u>=z.

At r=0, J=K and its row polynomial is f^u. Since E is symmetrized U_0, E_{uv} has valuation at least u-v for u>v. In particular E_{u,u-1}=r u(u-1)B/C_0+O(r^2), by K_{u-1,u}|_(r=0)=(u-1)B C_0^(u-2), or directly the r-linear lower entry of K. Thus [r]J is obtained by subtracting u(u-1)B/C_0 times f^(u-1) from [r]K in row u. From (2),
\[
[r]\sum_v K_{uv}Y^v
=u B Y f^{u-1}+\binom u2 Y f^{u-2}
\{2B+(6B+5B^2)Y+(B+7B^2)Y^2+B^2Y^3\}.
\]
For an independent derivation, retain h=0,1 in (2). Set z=B(1+Y), A=1+z. For h=0, the derivatives of the first Gaussian and q^(binom(l,2)), G_u/G_l, final Gaussian, and q^(u(l-t)) give, respectively, Y^u A^(u-2) times
\[
\binom u2 zA,\quad B\binom u2(A^2-z^2),\quad
\binom u2 B^2Y,\quad u^2 BA.
\]
Use the first two binomial moments to sum over l,t. The h=1 term contributes 2 binom(u,2) z Y^(u-1) A^(u-2). Expanding gives the displayed formula, including u=0,1 with zero-prefactor terms omitted. Subtracting the E term cancels the entire downward long-edge contribution and gives
\[
[r]\sum_v J_{uv}Y^v
=uBYf^{u-1}
+\binom u2 Y^2 f^{u-2}
\left\{ \frac{B(6+9B+5B^2)}{C_0}+(B+7B^2)Y+B^2Y^2\right\}.
\tag{5}
\]
In particular J_0 and J_1 have exactly the ordinary upper path support u<=v<=2u (J_1 may vanish within it).

### 5.2. Positive cofactor regrouping for the upper factor

For increasing row list A=(a_i) and column list C'=(c_i), let P_(u,v)=binom(u,v-u), d=v-u, s=2u-v. Write D_P=det P[A,C'], S'=2 sum A-sum C', T'=sum C'-sum A. For any weight k(u,v), write X_k=sum cof_(ij)(P[A,C']) P_(a_i,c_j) k(a_i,c_j); use X_s, X_ds, X_ss=X_(binom(s,2)), X_dd=X_(binom(d,2)). Put A_1=X_ss+X_ds/2 and A_2=X_dd+X_ds/2.

Then D_P,A_1,A_2,X_ds,X_s are all nonnegative. For A_1 and A_2, give ordinary rise-1 or rise-2 edges respectively weight q^(-t-1) in the path model of Section 3, differentiate at q=1 and apply LGV. The average exponent of the selected s or d steps is s(u-1)/2 or d(u-1)/2, giving exactly the indicated cofactor weights. X_s=S'D_P by the fixed sum of s in each nonzero permutation; if the support fails, D_P=0. For X_ds/2 add an edge from (t,y) to (t+2,y+3) of weight epsilon(-t-1), t<=-2. The single-edge entry coefficient is binom(u,2)binom(u-2,d-1)=ds P_(u,v)/2. Any other path below at t rises by at most 4 over the skipped interval, ending weakly below the new edge's endpoint; a path above rises by at least 2, ending weakly above. Equality is a vertex intersection, and a source appearing during the interval cannot overtake. Thus any vertex-disjoint family with one such long edge has positive sign. LGV at first order in epsilon proves X_ds>=0. These are the nonnegative cofactor quantities from Agent 21's first-variation proof; no inequality involving the downward long edge is needed here.

For feasible upper lists, [r^0]det J=C_0^(S') B^(T') D_P. Extracting the cofactor derivative from (5) and regrouping gives the exact identity
\[
[r]\det J=C_0^{S'}B^{T'}
\left[
 A_2+\frac{B(6+9B+5B^2)}{C_0^3}A_1
 +\frac{B^2(3+B)}{2C_0^3}X_{ds}+\frac{B}{C_0}X_s
\right].
\tag{6}
\]
Indeed before regrouping the coefficients of X_dd, X_ds, X_ss, X_s are 1, (1+7B)/(2C_0), B(6+9B+5B^2)/C_0^3, B/C_0. Substituting X_dd=A_2-X_ds/2 and X_ss=A_1-X_ds/2 gives (6). Every bracket term has a nonnegative numerator and denominator a power of C_0 of degree at most three. Infeasible upper lists give zero at both orders by support.

### 5.3. Minimal intermediate list and denominator cancellation

Return to arbitrary feasible U,V. Let Z_0 be the strictly increasing list z_i=min(u_i,v_i). In (4), its valuation is at least D_-; lists obtained by lowering precisely one coordinate of Z_0 by 1 can contribute at degree D_-+1, and all other lists are too late.

For Z_0, the factors D_z in (4) cancel exactly. In an upper triangular minor J[Z_0,U], whenever z_i=u_i, that position is forced diagonal in every nonzero permutation: rows after it cannot match columns through it, and its own row cannot match any strictly earlier column. Hence the determinant splits there with factor D_(z_i), and analogously for J[Z_0,V]. At each position at least one equality holds, so cancel all denominators, leaving ordinary upper minors in the strictly increasing-direction blocks and one diagonal factor wherever both equalities hold. Call these surviving factors the minimal factors. They are all feasible upper minors, including the diagonal singletons. Summed over the minimal factors, their T' equals delta and their S' equals
\[
S=c-\delta=\sum_i(2\min(u_i,v_i)-\max(u_i,v_i)).
\]
Their r-constant product is C_0^S B^delta times a positive integer. The coefficient at relative r-degree 1 of the W-ratio contributes a nonnegative polynomial, since the ratios themselves are polynomial nonnegative after removing r^D_-. For the derivative of a minimal factor, (6) applies with its own S',T', multiplying the r-constant terms of the other factors. If S>=3, the combined C_0^S clears every denominator, proving polynomial nonnegativity of the minimal contribution.

For a list Z obtained by lowering one coordinate a=min(u_i,v_i) by 1, use only the r-constant J and D factors and the first coefficient of the W ratio. The contribution at relative degree 1 is
\[
\left(\prod_i u_i!/z_i!\right) C_0^{S-3} B^{\delta+2}
\det P[Z,U]\det P[Z,V].
\tag{7}
\]
It is nonnegative when S>=3. Nonzero determinants require max(u_i,v_i)<=2(a-1) at the lowered position (ordinary path support), hence S>=2. Thus there are no such nonzero terms for S=0 or 1.

When S=0, each minimal factor has X_s=X_ds=X_ss=0, and (6) reduces to its A_2 term. When S=1, X_ss=0 in every factor, since the total slack of every supported permutation in it is at most one. Before regrouping (6), the bracket then becomes A_2+3B X_ds/C_0+B X_s/C_0, positive after the total C_0^S clears the denominator.

Finally suppose S=2. Use the equivalent bracket
\[
 A_2+\frac{B(6+5B)}{C_0^2}A_1+
 \frac{B^2}{2C_0^2}X_{ds}+\frac{B}{C_0}X_s
 -\frac{2B^2}{C_0^3}X_{ss}.
\tag{8}
\]
All terms except the last become nonnegative polynomials after multiplication by the common C_0^2 B^delta. The last terms, after the other factors and leading W ratio are included, are constants times B^(delta+2)/C_0; so are all terms (7). Their sum must vanish identically, because the whole coefficient [r^(D_-+1)]det K is a polynomial in B by (2), and C_0=1+B cannot divide a nonzero constant times B^(delta+2). Thus the sole possible denominator cancels exactly, leaving a nonnegative polynomial. This argument uses polynomiality only for a single explicitly isolated monomial numerator, not a general inference that subtraction-free rational polynomials are nonnegative.

We have proved the stronger aggregate statement
\[
[r^{D_-+1}]\det K[U,V]\in\mathbb Z_{\ge0}[B]
\]
for every feasible pair of lists. It is the desired next coefficient for all b<=c. For b>c, Section 4 already proves the next coefficient at the shifted valuation d_b. Together these establish the all-B assertion in Section 1. Both lowest coefficients for L inherit positivity from the positive column factors. Full higher interior positivity remains open.

The key new mechanism is first-order triangular elimination followed by a minimal-index Cauchy-Binet expansion: diagonal equality cancels all pivot denominators in the lowest intermediate list; the next lists need only base path minors. This avoids explicit compensation between opposite orientations at zero cuts.

## 6. Pinned q-gamma input audit

I independently checked the mathematical mechanism of [Agent 33's q-gamma theorem](q-gamma-newton-agent33.md), blob 48d661a5b557615a30ea751865b07f67558d20d8. The q-Pascal production matrix has diagonal q^k and superdiagonal one, so its difference from identity is nonnegative bidiagonal TN; the output e0(P-I)^u is TN by induction via simultaneous row shift and Cauchy-Binet, with valuation at least u-k in entry (u,k). Ordinary divided Pascal minors are factorial-Schur polynomials divided by positive factorials: the tableau factors in a row are counts of distinct choices from nested prefix label sets, with fixed dummy labels. Sorting by used variable labels yields nonnegative gap-Newton coefficients. Expanding P^n by the binomial theorem gives the same property for divided q-Pascal minors. The Newton interpolation of prod_(h<j)(1-B+Bq^h X) in N_k(X)=prod_(h<k)(X-q^h) has coefficients {j choose k}_q B^k q^binom(k,2) G_j/G_k, checked by the multiplication recurrence and q-Pascal identity. At X=q^i, N_k=g_k{i choose k}_q. For each nonzero Newton support of a divided Pascal minor, the aligned inequalities i_a>=k_a at its support point follow from triangularity and coefficientwise nonnegativity. The G_k denominator cancels against the row product after shifting the grid to that support; expanding the remaining earlier-parent choices by used labels and shifting back preserves Newton positivity. This independently supports the q-gamma boundary theorem, not the unrestricted product central-kernel conjecture; no external novelty adjudication.

## 7. Reproduction

The dependency-free [exact replay](../sims/central-lower-agent18.py) uses signed Kronecker packing of (2), a factorial/entry coefficient-norm bound, and exact integer determinants of the binomial path matrices. Run:

    python3 sims/central-lower-agent18.py --n 6 --order 4 --sample 100

Result: PASS 690 minors, 409 infeasible, 1,871 exact lowest-r slices, 1,871 all-B next coefficients; width=218, stride=25, seed=181303. The check is supplemental; the unbounded statements use the cut decomposition, path proof and triangular-elimination certificate above. No original-problem count change.
