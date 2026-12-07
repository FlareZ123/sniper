# Separated lucky excursions: all fixed lower-tail orders and arbitrary initial vectors

Agent 19, 2026-12-07. Author-level analytic companion to P47 (Colmenarejo et al., JIS 27 (2024), Art. 24.6.7). Independent review and external novelty pending. Use the reviewed [parking-to-binary bridge](lucky-polynomial-counterexample-agent17.md) and [two-lucky excursion identity](two-lucky-excursions-agent19.md). The latter is an author-level analytic dependency for its matching-tail bound. No complete P47 or additional original count.

## 1. Main result and exact class counted

Write \(a_k(n)=[q^k]T_n(q)\). Call a history separated if every A (lucky insertion) after the compulsory first A occurs when its parent is the mountain \(0^m1^m\). A nonboundary A from the mountain starts a new prefix excursion; before its first return to the mountain all subsequent steps must be B. Boundary As do not leave the mountain. Let \(M_{n,r}\) and \(S_{n,r}\) denote the separated counts with \(r+1\) As ending at the mountain and at any state respectively, **divided by \((n-1)!\)**.

For each fixed \(r\ge1\),
\[
M_{n,r}=S_{n,r}+O_r(n^r(\log n)^{r-1})
=\frac{(n\log n)^r}{r!}+O_r(n^r(\log n)^{r-1}).
\]
In fact uniformly for integer \(r=o(\sqrt{\log n})\), including \(r=0\),
\[
M_{n,r}\sim S_{n,r}\sim\frac{(n\log n)^r}{r!}.
\]
Consequently the full coefficients satisfy the rigorous lower bound
\[
a_{r+1}(n)\ge(1-o(1))(n-1)!\frac{(n\log n)^r}{r!}
\]
in that range. This does **not** assert an upper bound or asymptotic equality for the full coefficients when \(r\ge2\); nested As within an unfinished excursion are not counted. For \(r=1\) all two-lucky histories are separated, recovering the previous theorem.

We also derive uniform bounds for a single new excursion from an arbitrary state and a general exact target-vector formula for complete and incomplete prefix excursions with arbitrary initial highs. These extend the building blocks available for studying nested As.

## 2. Interval weights and disjointness

Let \(R(a,u)=\prod_{j=0}^{u-1}(a+2j)\) with empty product one. Normalize each history step at stage \(t\ge2\) by division by \(t-1\); a full product is then divided by \((n-1)!\). Mountain-only B steps have aggregate normalized weight one. A boundary A at stage \(t\) is a length-one interval \([t,t]\) with weight \(1/(t-1)\).

A nonboundary A at stage \(t\) creates \(z\) new prefix bins, \(1\le z\le t-1\), initially singleton then zeros, before the old bin of \(t-1\) highs. A complete prefix excursion with \(u\) internal Bs uses \(u+1\) external Bs into the old final bin. Its count is \(R(z,u)R(t,u+1)\), independent factors by the earlier prefix theorem. Thus it occupies the interval \([t,t+2u+1]\) of \(2u+2\) steps including its opening A. Summing over the \(z\) choices and normalizing gives
\[
w(t,u)=\frac{1}{t-1}\sum_{z=1}^{t-1}\frac{R(z,u)}{R(t+1,u)}. \tag{1}
\]
All such intervals must end at or before \(n\). The complete first-return decomposition is unique, including the distinction between boundary and nonboundary A. Choices in a later interval depend only on its starting order because the parent is mountain. Hence \(M_{n,r}\) is exactly the sum of products of weights over all unordered sets of \(r\) pairwise disjoint intervals. Identical intervals are considered intersecting. For \(r=0\) the value is one.

Let \(W_n\) be the total weight of the intervals, \(D_n\) the largest total weight of intervals with any one start, and \(Q_n=\sum_I |I|w_I\). The rising-product difference
\[
R(z,u+1)-R(z-2,u+1)=2(u+1)R(z,u)
\]
telescopes by parity to give \(w(t,u)\le1/(u+1)\): explicitly the numerator after division by \(R(t+1,u)\) and \(t-1\) is
\[
\frac{1}{2(u+1)}
\left(1+\frac{t-2}{t-1}\frac{R(t,u)}{R(t+1,u)}
+\frac{R(1,u)}{(t-1)R(t+1,u)}\right).
\]
Conversely each factor \((z+2j)/(t+1+2j)\ge z/(t+1)\), and comparison to the integral of \(x^u\) on \([0,t-1]\) gives \(w(t,u)\ge ((t-1)/(t+1))^u/(u+1)\). For \(u\le t\), the difference from \(1/(u+1)\) is at most \(2/(t+1)\) by Bernoulli's inequality; summing those pairs costs \(O(n)\). For \(u>t\), the difference is at most \(1/(u+1)\), and for each \(u\) there are at most \(u\) such starts, again \(O(n)\). The full triangular sum is
\[
W_n=H_{n-1}+\sum_{u=0}^{\lfloor(n-3)/2\rfloor}
 \frac{n-2u-2}{u+1}+O(n)=n\log n+O(n).
\]
Furthermore \(D_n\le1+H_n\). For nonboundary intervals \(|I|w_I\le2\), and their number is \(\lfloor(n-1)^2/4\rfloor\) by summing the possible starts at each \(u\). Hence \(Q_n\le H_{n-1}+2\lfloor(n-1)^2/4\rfloor\).

The weight of ordered pairs of intersecting intervals is at most \(2D_nQ_n\): orient each pair by its earlier start, which must contain the later start, and sum over at most \(|I|\) possible later starts. A union bound over the \(\binom r2\) pairs in an ordered \(r\)-tuple, with division by \(r!\) for disjoint tuples, proves the exact finite estimate
\[
0\le \frac{W_n^r}{r!}-M_{n,r}
\le\frac{\binom r2\,2D_n Q_n W_n^{r-2}}{r!}\quad(r\ge2). \tag{2}
\]
For \(r=1\) equality with \(W_n\) holds. The relative loss in (2) is \(O(r^2/\log n)\). Also \(W_n^r/(n\log n)^r=1+O(r/\log n)\) uniformly when \(r=o(\sqrt{\log n})\). These estimates give the asserted asymptotic for \(M_{n,r}\).

## 3. Unfinished last excursion

A separated history not ending at the mountain has exactly one unfinished last nonboundary A excursion. For a fixed start \(t\), with \(s=n-t\) Bs remaining, its normalized mass is
\[
J_{t,n}=\frac{\sum_{z=1}^{t-1}\sum_{d=0}^{\lfloor s/2\rfloor}
 E_z(s-d,1+s-2d)R(t,d)}{(t-1)^{\overline{s+1}}},
\]
where \(E_z(u,H)\) counts complete singleton-prefix excursions with \(u\) births and terminal deletion-run length at least \(H\), and the overline is the ordinary rising factorial. Appending the required \(H\) unit external deletions is a bijection from unfinished paths to these complete paths. The earlier [matching-tail argument](two-lucky-excursions-agent19.md#5-asymptotic-evaluation-and-uniform-remainder) gives \(J_{t,n}\le2\) for each fixed \(t\): after summing over \(z\), each \(d\) summand is bounded by \(2w(t,s-d)\le2/(s-d+1)\).

The preceding \(r-1\) intervals must be complete and disjoint and end before \(t\). Ignoring these restrictions gives
\[
0\le S_{n,r}-M_{n,r}
=\sum_{t=2}^n M_{t-1,r-1}J_{t,n}
\le\frac{2(n-1)W_n^{r-1}}{(r-1)!}. \tag{3}
\]
Relative to \(W_n^r/r!\) this is \(O(r/\log n)\), proving the full separated-class result.

## 4. A single new prefix from an arbitrary state

At a parent of order \(m\), let \(b\) be its number of high bins including the active bin; \(\ell=m-b+1\) is the initial zero-run length. Put \(\delta=b-1=m-\ell\). A nonboundary A creates \(z\in[1,m-\delta]\) new bins, singleton followed by zeros, before **all** old bins. During the new prefix excursion, external Bs target any old bin, all of which are inactive as long as the new prefix survives. Their aggregate gap count starts at \(m+b=m+1+\delta\) and increases by two per such B. Therefore the exact aggregate normalized complete-excursion weight with \(u\) internal births, summed over its opening A gaps, is
\[
V_{m,\delta,u}=
\frac{R(m+1+\delta,u+1)\sum_{z=1}^{m-\delta}R(z,u)}
{m^{\overline{2u+2}}}. \tag{4}
\]
This does not depend on the distribution of highs in old bins. For each \(j<u\),
\[
(z+2j)(m+1+\delta+2j)\le
(z+\delta+2j)(m+1+2j),
\]
since their difference in the indicated direction is \(\delta(m+1-z)\ge0\). The final unpaired external factor has ratio at most two. Sum after mapping \(z\mapsto z+\delta\) into \([1,m]\); (1) then gives
\[
V_{m,\delta,u}\le2w(m+1,u)\le\frac{2}{u+1}. \tag{5}
\]
If the new prefix is unfinished after \(s\) Bs, \(d\le u=s-d\) external Bs have occurred. Its formula is the one in Section 3 with old weight \(R(m+1+\delta,d)\) and \(z\le m-\delta\). Pairing the \(d\) factors as above and increasing any remaining internal factors gives
\[
R(z,u)R(m+1+\delta,d)\le R(z+\delta,u)R(m+1,d).
\]
Apply the same conditional matching-tail bound \(E_z(u,H)\le R(z,u)p_u(H)\), where \(p_u(H)\) is the one-bin perfect-matching avoidance probability from the prior theorem. Thus the normalized unfinished mass summed over opening gaps is bounded by the same upper bound two as the mountain case. Boundary A alone has normalized weight \(1/m\). These bounds hold for any fixed parent, without assuming mountain dominance of state counts.

**Limitation:** after the new prefix returns to an arbitrary old state, that old state may still be nonmountain and its B-only continuation has normalized aggregate weight greater than one. Equations (4)-(5) alone cannot multiply independent interval weights to bound nested histories. In particular they are not an upper bound on the full \(a_k\).

## 5. Arbitrary initial vector: exact complete and terminal-tail formulas

We extend the prefix excursion identity to a general fixed initial height vector \(h=(h_1,\ldots,h_z)\) of nonnegative integers. Skip initial or subsequently exposed empty bins. Internal B consumes an active high and inserts two highs in an eligible bin, with indexed multiplicity \(h_i\) if active and \(h_i+1\) if inactive. External D consumes an active high with unit multiplicity; stop at first exhaustion. Specify a vector \(u=(u_1,\ldots,u_z)\) of total internal births targeting each bin. Write \(M_i=\sum_{j<i}(h_j+u_j)\), the number of external deletions in the projected complete excursion of the first \(i-1\) bins. Then the exact complete count is
\[
N(h,u)=\prod_{i=1}^z
 \frac{R(h_i+1,u_i)(M_i+h_i/2)^{\overline{u_i}}}{u_i!}. \tag{6}
\]
The product may be written with integer numerators using \(R(2M_i+h_i,u_i)/2^{u_i}\). It includes \(h=0,u=0\) (empty path) and gives zero if all heights are zero but births positive.

Proof: for one bin of initial size \(a>0\), \(v\) internal births give
\[
F(a,v)=\frac{(a+2v-1)!}{(a-1)!2^v v!}
=\frac{R(a+1,v)(a/2)^{\overline v}}{v!}.
\]
The reverse matching bijection from the earlier proof uses \(a+2v-1\) vertices and \(v\) pairs, with \(a-1\) unmatched vertices. For \(a=0\) only the empty path with \(v=0\) exists, as the same rising-product expression gives. Erase the last bin (height \(a=h_z\), births \(v=u_z\)). The earlier complete projection has \(M=M_z\) external Ds. Mark \(b\) of these as actual births into the last bin, with multiplicity \(R(a+1,b)\), and then process that bin with initial height \(a+2b\) and \(v-b\) self births. This is a reversible decomposition, even if the earlier prefix is empty. The extension factor is
\[
\begin{aligned}
&\sum_{b=0}^{\min(M,v)}\binom Mb R(a+1,b)F(a+2b,v-b)\\
&=R(a+1,v)\sum_b\binom Mb
  \frac{(a/2+b)^{\overline{v-b}}}{(v-b)!}
=R(a+1,v)\frac{(M+a/2)^{\overline v}}{v!}.
\end{aligned}
\]
The last equality is Vandermonde's identity, since the second factor inside the sum equals \(\binom{a/2+v-1}{v-b}\); the generalized binomial identity follows by polynomial continuation from nonnegative integer upper arguments (for fixed integer \(v\)). This proves (6) by induction. For the special singleton followed by zeros, the factors telescope to the multinomial times odd double factorials of the earlier theorem.

Let \(E(h,u,L)\) count complete histories with at least \(L\) terminal Ds. Define \(E(h,u,0)=N(h,u)\), zero for \(L>\sum(h_i+u_i)\). Empty vectors allow only the empty path. Put \(h',u'\) for the shortened vectors and \(P=a+2v\) for the last-bin phase length when that bin is nonempty at any time. If \(P=0\), simply omit the last bin. For \(1\le L\le P\),
\[
E(h,u,L)=N(h',u')\sum_{b=0}^{\min(M,v)}
 \binom Mb R(a+1,b)\,A(P-1,v-b,L-1), \tag{7}
\]
where \(A(N,j,l)\) counts \(j\)-pair partial matchings on \(N\) vertices having no pair wholly in a specified \(l\)-set. It is the inclusion-exclusion sum
\[
A(N,j,l)=\sum_{s=0}^{\min(j,\lfloor l/2\rfloor)}
 (-1)^s\binom l{2s}(2s-1)!!\binom{N-2s}{2j-2s}(2j-2s-1)!!.
\]
Use \((-1)!!=1\) and zero for out-of-range binomials. Formula (7) holds because the last phase has \(P\) events independent of \(b\); its reverse matching encodes \(v-b\) pairs, and the first \(L-1\) vertices must avoid internal pairs. The infeasible case \(a=b=0,v>0\) contributes zero automatically because \(2v\) endpoints cannot fit on \(2v-1\) vertices.

For \(L>P>0\), put \(r=L-P\). The last phase must contain no self births, so \(b=v\), and none of the last \(r\) projected Ds may be marked. Therefore
\[
E(h,u,L)=E(h',u',r)\binom{M-r}{v}R(a+1,v). \tag{8}
\]
These formulas count arbitrary unfinished vector paths by appending the remaining unit Ds as in the singleton case. Unlike the singleton conditional matching domination, no uniform comparison to one-bin starting mass \(\sum h_i\) is asserted: for instance a large untouched final bin forces a long terminal D-run. Equations (6)-(8) provide exact building blocks for outer frames after a nested excursion imports pairs, without assuming independent bin allocations.

## Reproduction and remaining problem

[Exact Python checker](../sims/separated_excursions19.py), [log](../sims/separated_excursions19.log): run python3 separated_excursions19.py --n 11 --k 5 --local-m 25 --local-u 16. Independently compares both complete and unfinished separated counts with literal binary DP (132 comparisons); tests 447,525 arbitrary-state scalar product inequalities, 14,772 arbitrary-initial-vector terminal-tail cases by uncompressed weighted paths, and 40 conflict bound cases, all exact integer/rational PASS. Finite checks are diagnostics; proofs above analytic. No new Lean run asserted. The key next obligation is to control the aggregate mass of nested lucky excursions (or prove an appropriate B-only conditional comparison); the separated lower bound and general vector recurrence do not alone settle that obligation or unimodality.
