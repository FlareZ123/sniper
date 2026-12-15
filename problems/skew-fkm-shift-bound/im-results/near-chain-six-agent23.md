# Six-quadratic near-chain cap; four-quadratic with a single external side

Agent 23, 2026-12-15, issue #4441. Author-level quantitative improvement of A34's 12k² theorem, not an original-problem resolution. The unscaled integral normalization is retained. Independent review and external novelty assessment are outstanding.

**Theorem.** A connected skew Young diagram with a marked row of length \(L\) and \(k\ge2\) other cells has exact integral shift cap \(L-1\) if \(L\ge6k^2\). If the marked row is an extreme row (one nonempty external side), \(L\ge4k^2\) suffices. The quotient of \(N!\Omega(t)\), \(N=L+k\), by \((t)_L=t(t+1)\cdots(t+L-1)\) has a nonnegative integer shift-word decomposition with shifts in \([0,3k^2]\) in the two-sided case, \([0,2k^2]\) in the one-sided case. The alphabet includes arbitrary integer radix digits, unlike the restricted three-shift alphabet in the previous 12-quadratic theorem.

For a connected skew diagram of height \(h\) and defect \(k=N-h\ge2\), this gives the sharp cap \(h-1\) whenever \(h\ge6k^2\), also for extreme longest rows/columns at \(h\ge4k^2\). This removes a factor two from the general sufficient length, and factor three from the one-sided sufficient length.

## 1. Exact inputs and a local restoration estimate

We use the exact determinant and flagged-cofactor identities and connected-flag coefficient argument of [A34](near-chain-twelve-agent34.md) (pinned blob 453e32c0f832555812e0077af929d2ce93de65d6), which reconstructs A60 and A70. Here the two outer portions have sizes \(u,v\), with \(u+v=k\), and row counts \(p,q\). We write \(P,S\) for their order polynomials. Since \(L>2k\), they are incomparable, and each nonempty portion is connected. Empty side has size and row count zero and polynomial 1.

Use the notation of A34: \(m=a+b,\ s=s_a+s'_b,\ U_0=P,\ V_0=S\), \(0\le a\le p,0\le b\le q\). Then
\[
Q=\sum_{a,b}D_{ab}H_{ab}J_m U_aV_b,\quad
B=\sum_{a,b}D_{ab}H_{ab}U_aV_b,\quad
J_m=\prod_{i=1}^{m}(1-t/i).
\]
Here \(B\) has nonnegative coefficients,
\[
D_{00}=\prod_{i=1}^{k}(L+i),\quad
D_{ab}/D_{00}=\frac{m!L}{\prod_{i=0}^{m}(L+s+i)},\quad
H_{ab}=\prod_{i=0}^{s-1}(1+t/(L+i)).
\]
The flagged cofactor \(U_a\) is the sum of order polynomials of retained ideals; every omitted suffix consists of \(a\) connected overlapping rows and has at least \(s_a+a\) cells. Thus \(\deg U_a\le u-a-s_a\), and analogously for \(V_b\). In particular \(\deg(H_{ab}U_aV_b)\le k-a-b\). All coefficients of \(U_a,V_b\) are nonnegative. Integrality of \(Q\) follows from the descent expansion with at most \(k\) descents, since the marked row has \(L\) increasing labels.

The connected-flag proof in A34, section 1, applied **inside each actual portion**, gives
\[
t^e H_{a0}U_a\preceq\gamma_u u^{a+e}P\quad(1\le e\le a),\qquad
\gamma_u=(1-u^2/L)^{-1}.
\tag{1}
\]
Indeed the two unweighted extension inequalities there use only the number of cells in that portion: \(t^e U_a\preceq u^{a+e}P\) for \(e\le a\) and \(\binom{s_a}{l}t^{a+l}U_a\preceq u^{2(a+l)}P\). For completeness the former appends \(e\) consecutive groups of omitted rows to a connected flag of the retained ideal, costing at most \(u^a\) in linear block weights and \(u^e\) in the factorial. The latter splits every omitted row into horizontal chains with \(l\) extra cuts; at least \(\binom{s_a}{l}\) choices, each weight at least \(u^{-(a+l)}\), are available. For the degree-\(l\) term of \(H_{a0}\) use coefficient at most \(\binom{s_a}{l}/L^l\). If \(e+l\le a\) use the first inequality and otherwise the second with \(d=e+l-a\), using \(\binom{s_a}{l}/\binom{s_a}{d}\le u^{a-e}\). Each contribution is at most \(u^{a+e}(u^2/L)^lP\). Sum the geometric series. The same holds for \(v\).

A new exact improvement over the previous parent bound eliminates a scalar slack factor:
\[
\frac{D_{ab}}{D_{0b}}
=\frac{(a+b)!}{b!}
 \frac{\prod_{i=0}^b(L+s'_b+i)}
      {\prod_{i=0}^{a+b}(L+s_a+s'_b+i)}
\le \frac{(a+b)!}{b!} L^{-a}.
\tag{2}
\]
The first \(b+1\) denominator factors dominate the numerator factors termwise. Also \(H_{ab}\preceq H_{a0}H_{0b}\). These are coefficientwise inequalities; when restoring only one side, the unchanged side remains exactly in its parent.

We use the adjacent coefficient inequality for a \(d\)-cell skew poset \(T\), including disconnected unions,
\[
(d-j)[t^j]\Omega(T)\le \binom d2[t^{j+1}]\Omega(T).
\tag{3}
\]
This is the connected-flag refinement inequality of A34, section 1. It follows by splitting a connected block of size at least 2 at an extremal non-cut vertex, with outgoing weighted charge at least \(2(d-j)\) and incoming charge at most \(2d-j-2\). The factorial conversion gives \(2(d-j)c_j\le(j+1)(2d-j-2)c_{j+1}\). The empty and constant cases are immediate. We rely on these exact flagged-cofactor and flag identities, not on the diagnostic as a proof.

## 2. Two-sided signed perturbation at L >= 6k²

Put \(z_u=u^2/L,\ y_u=(k+u)u/L\), and analogously for \(v\). Then \(z_u+z_v\le1/6,\ y_u+y_v\le1/3,\ \gamma_u,\gamma_v\le6/5\). For every nonconstant monomial of \(J_m\), split its denominators \(1,\ldots,m\) into the initial block of length \(\max(a,b)\) (assigned to the side with that larger row count, fixed tie rule) and the remaining block (other side). Charge to the parent restoring exactly the side(s) whose factors contribute positive powers. Odd total power contributes to the negative perturbation, positive even power to the positive perturbation. Use (1), (2).

**Full parent.** For a single contributing side of size \(u\) and count \(a\), when the other count is zero the total absolute charge is bounded by \(\gamma_u z_u\) at \(a=1\) and by \(\gamma_u(2z_u)^a\) at \(a\ge2\). This uses \(a!\prod_{i=1}^a(1+u/i)\le(2u)^a\) since \(a\le u\); at \(a=1\) only the nonconstant term is charged. With both counts positive and both sides contributing, the charge is at most \(\gamma_u\gamma_v y_u^a y_v^b\): the weighted product times \(m!\) is at most \((k+u)^a(k+v)^b\). Summing the single-side bounds with \(z_u+z_v\le1/6\) gives at most \(2/5\); the mixed bound sums to at most
\[
(6/5)^2\frac{y_u y_v}{(1-y_u)(1-y_v)}\le36/625,
\]
because the product ratio is maximized at \(y_u=y_v=1/6\) under their sum bound. The total is less than \(1/2\), separately bounding either sign.

**Parent retaining a positive count \(b\) on the other side.** Let \(a\) be the restored count, \(u\) its portion size, \(b\le k-u\). If the restored side is assigned the trailing denominators (in particular if \(a<b\)), its full absolute charge, including constant for the bound, is at most
\[
\gamma_u (u/L)^a\prod_{i=1}^a(u+b+i).
\tag{4}
\]
For \(a<b\) this is at most \(\gamma_u6^{-a}\), since \(u(u+2b)\le(u+b)^2\) and \(L\ge6(u+b)^2\). At \(a=1\) the nonconstant charge is exactly bounded by \(\gamma_u z_u\). The same \(a=b\) case can be treated by the initial-denominator bound below regardless of the tie assignment: placing the denominators at the start only increases the elementary symmetric sums at fixed \(m,a\).

If \(a\ge b\), the absolute charge divided by \(\gamma_u\) is at most
\[
F_{a,b}=\binom{a+b}{a} z_u^a\prod_{i=1}^a(1+i/u).
\tag{5}
\]
For \(a\le u-1\), \(F_{a+1,b}/F_{a,b}\le4z_u\le2/3\), so any tail starting at an admissible index \(d\ge b\) sums to at most \(3F_{d,b}\). No nonexistent \(a>u\) terms are needed. Write \(z=1/6\) for the universal upper bound on \(z_u\). At \(a=1\) the negative charge in (5) is \((b+1)z_u\) and positive charge zero. At \(a=2\), the negative and positive parts of (5) are bounded by \(\binom{b+2}{2}(3/u)z_u^2,\ \binom{b+2}{2}z_u^2\). At \(a=3\) the corresponding factors are \(\binom{b+3}{3}(1+11/u^2)z_u^3,\ \binom{b+3}{3}(6/u)z_u^3\). These follow by multiplying \((1+t)(2+t)\) or \((1+t)(2+t)(3+t)\) and separating nonconstant parity.

* \(b=1\): at \(a=4\), \(z_u(1+4/u)\le 2/9\) since \(3u(u+4)\le4(u+1)^2\) (difference \((u-2)^2\)). Thus the absolute tail from 4 is at most \(15(2/9)^4\). Using \(u\ge a\), the negative and positive total bounds respectively are
\[
\frac65\bigl(2z+(9/2)z^2+(80/9)z^3+15(2/9)^4\bigr)<2/3,\quad
\frac65\bigl(3z^2+8z^3+15(2/9)^4\bigr)<1/2.
\]
* \(b=2\): \(a=1\) uses (4). For \(a=3,4\), \(z_u(1+a/u)\le1/6\) because \(a\le2b\). Hence the absolute charge at 3 is at most \(10z^3\), and tail from 4 at most \(45z^4\). The respective totals are bounded by \((6/5)(z+9z^2+10z^3+45z^4)<2/3\), \((6/5)(6z^2+10z^3+45z^4)<1/2\).
* \(b\ge3\): all \(a<b\) absolute charges divided by \(\gamma_u\) sum to at most \(1/5\), and their positive part to at most \(1/30\) (no positive power at \(a=1\)). At \(a=b\), \(F_{b,b}\le\binom{2b}{b}6^{-b}\) by \(z_u(1+b/u)\le1/6\); its tail sums to at most \(3\binom{2b}{b}6^{-b}\le5/18\), decreasing for \(b\ge3\). Multiplying \(1/5+5/18\) and \(1/30+5/18\) by \(6/5\) gives the same strict target bounds.

Each parent is a different summand of \(B\). Thus the total coefficientwise bounds are
\[
(1/3)B\preceq Q\preceq(3/2)B .
\tag{6}
\]

## 3. One-sided signed perturbation at L >= 4k²

Here \(u=k,\ z=k^2/L\le1/4,\ \gamma\le4/3\); all charges go to the full parent. The exact nonconstant parity factors at counts 1,2,3 are those above with binomial factor 1. For \(a\ge4\), \(\prod_{i=1}^a(1+i/k)\le(3/4)2^a\) (first factor at most 3/2 and each other at most 2); the tail is at most \(3/32\) at \(z=1/4\). For \(k\ge3\), the negative and positive charges respectively are at most
\[
\frac43(1/4+1/16+(20/9)/64+3/32)<3/5,\quad
\frac43(1/16+2/64+3/32)=1/4.
\]
For \(k=2\) only counts 1,2 occur, giving smaller bounds \((4/3)(1/4+3/(2\cdot16))\), \((4/3)/16\). Hence
\[
(2/5)B\preceq Q\preceq(5/4)B .
\tag{7}
\]

## 4. Adjacent coefficients and endpoint mass

For a degree-\(l\) monomial of \(H_{ab}\) times a retained-ideal polynomial with \(d\) cells, split \(k-j=(d-(j-l))+(k-d-l)\). The first term contributes at most \(\binom{k}{2}B_{j+1}\) by (3), and the deficit is nonnegative, at most \(k\), zero for the full parent. Restore the larger positive count \(a\ge b\) using (1) at \(e=1\) and (2). For a non-full parent with restored portion size \(u\), the charge is at most
\[
\gamma_u ku(2au/L)^a\le\gamma_u k a(2z_u)^a
\]
since \((a/u)^a\le a/u\). In the two-sided case its sum is at most \((6/5)k(1/3)/(1-1/3)^2=9k/10\). For a full parent the exact factorial \(a!\le a^a\) instead gives summed charge \(\sum_{w\in\{u,v\}}\gamma_w k z_w/(1-z_w)^2\le(36/125)k<k/2\). Thus \((k-j)B_j\le(3/5)k^2 B_{j+1}\) for \(k\ge4\); for \(k=2,3\) a two-sided portion satisfies \(u\le k-1\), so \(\gamma_u 2z_u/(1-2z_u)^2<1/2\) by \(z_u\le(k-1)^2/(6k^2)\), and the same bound follows. In the one-sided case only the full-parent bound occurs, at most \((16/27)k\), so \(\binom{k}{2}+(16/27)k\le(59/108)k^2< (11/20)k^2\) for \(k\ge2\).

With \(q_j=[t^j]Q\), (6),(7) give
\[
(k-j)q_j\le M q_{j+1},\quad M=(27/10)k^2\text{ (two sides)},\qquad M=(55/32)k^2\text{ (one side)} .
\tag{8}
\]
Set \(A=3k^2\) or \(2k^2\) respectively, and write \(Q(t)=\sum_{j=0}^k f_j t^j(t+A)^{k-j}\). In the alternating binomial expression for \(f_j\), successive terms from the left satisfy \(T_{i-1}\le M T_i/[A(j-i+1)]\). Pairing from the right gives \(f_j\ge(1-M/A)q_j/A^{k-j}\) for \(j\ge1\); \(f_0=q_0/A^k\ge0\). The margin is \(1/10\) for two sides and \(9/64\) for one side.

We improve the former block-mass bound \(4^{-(s-1)}\). For a connected skew block of \(s\) cells, width \(W\) and height \(H\), its linear coefficient is \((W-1)!(H-1)!/(W+H-1)!\) (FMP Proposition 4.1, used in A34). Since \(W+H-1\le s\), this is at least \(2^{-(s-1)}/s\). The flag identity in A34 yields a connected \(j\)-block flag of the union of the outer portions for every \(2\le j\le k\): start with its one or two connected portions and successively split at extremal non-cut vertices. By AM-GM on block sizes, its weight is at least \(2^{-(k-j)}(j/k)^j\). Consequently
\[
[t^j]PS\ge \frac{2^{-(k-j)}}{j!}(j/k)^j,\qquad
B_j\ge L^k[t^j]PS.
\]
Since \(L\ge2A\) and \(j^j/j!\ge2\) for \(j\ge2\), the endpoint reserves are
\[
f_j\ge \frac1{30}\frac{j^j}{j!}(6k)^j\ge(12/5)k^2 \quad\text{(two sides)},\qquad
f_j\ge \frac9{160}\frac{j^j}{j!}(4k)^j\ge(9/5)k^2 \quad\text{(one side)}.
\tag{9}
\]
Both exceed \(3k-2\) for all \(k\ge2\).

It remains to protect the small first endpoint, not impose an unjustified positive-size lower bound on it. If \(q_0>0\), it equals \(D_{pq}\): constant cofactor contributions require both retained ideals empty, possible only at the completely flagged counts, once each. If a count is zero use the empty side convention. Restoring the larger count \(a\ge b\) with portion size \(u\), its connected linear coefficient is at least \(u^{-a}\) (use the same width/row-count formula as A34). The parent with the other side retained contributes at least \(D_{0b}u^{-a}\) to \(B_1\). Using (2), \(m!/b!\le(2a)^a\), and (6),
\[
q_1/q_0\ge \tfrac13(L/(2au))^a\ge\tfrac13(3k/a)^a\ge k.
\]
The last inequality follows from \(a\le k\) and \(3^a\ge3a\). For one side use \(D_{p0}/D_{00}\le p!/L^p\), (7), and \(p!\le p^p\); the bound is at least \((2/5)(4k/p)^p\ge k\). If \(q_0=0\), (6),(7) already give \(q_1\ge0\).

## 5. Original integer normalization via single-digit carry

We give the required integer lifting, using the elementary single-digit identity also independently developed in [A25](digit-word-conductor-agent25.md), exact blob fc74dda5ec86a016f6f28f88369ea219a0acd9d9.

Write \(q_0=nA^k+\sum_{i=0}^{k-1}r_i A^i\), \(0\le r_i<A\). Spend its constant exactly using \(n(t+A)^k\) and, for each positive digit, **one** word \((t+A)^i(t+r_i)(t+1)^{k-i-1}\). Call their sum \(W\). Every factor has shift at least 1, so \([t]W\le kW(0)=kq_0\le q_1\). Each of at most \(k\) digit words has nonnegative endpoint coefficients summing to one; the pure \((t+A)^k\) contributes only index zero. Thus after subtraction, \((Q-W)/t\) is an integral polynomial of degree allowance \(D=k-1\) with endpoint coefficient at index zero merely nonnegative, and every positive-index coefficient at least \(3k-2-k=2D\) by (9).

To see why these reserves suffice, homogenize with \(x=t,\ s=1\), \(y=x+s,\ z'=x+As\). Start with a signed integral \(x,y\) expansion. At each descending number \(b\ge1\) of \(y\)-factors, Euclidean-divide the coefficient of \(x^{D-b-j}y^b(z')^j\) by \(A\): \(n=Aq+r,\ 0\le r<A\). Propagate the quotient via \(Ay=(A-1)x+z'\), and if \(r>0\) propagate \(r-1\) copies of the \(x\) replacement and retain **one** word via \(ry=(r-1)x+(x+rs)\). This is an exact signed polynomial operation. The retained word at state \((b,j)\) is \(x^{D-b-j}y^{b-1}(x+rs)(z')^j\). At endpoint index \(\ell\) counted by the number of \(z'\)-factors, its nonnegative charge is \((1-r/A)\alpha_{b-1,\ell-j}+(r/A)\alpha_{b-1,\ell-j-1}\), where \(\alpha\) is the binomial mass function with parameter \(1/A\), zero off support. For fixed \(b\), summing over \(j\) costs at most 2, hence total charge at most \(2D\). At \(\ell=D\) it costs strictly less than 1: \(\sum_{b=1}^D(A-1)/A^b<1\). The remaining endpoint multiplicities are integers; thus they are all nonnegative if all but the \(\ell=D\) endpoint have reserve \(2D\), with \(\ell=D\) merely nonnegative. This is exactly our reserve orientation (index zero in the previous \(t\)-factor notation). This constructs \((Q-W)/t\) in the unscaled integer monoid. Multiplying by \(t\) and adjoining \(W\) finishes \(Q\), with every shift in \([0,A]\).

Finally append the \(L\) rising factors. Since \(A<L\), the cap is at most \(L-1\). The chain supplies a zero at \(-(L-1)\); every degree-\(N\) shift word with smaller cap has the same nonzero sign there, so smaller cap is impossible. A longest chain with positive endpoint gaps \(a,b\) in both grid directions would force its full rectangle, giving \(h=a+b+1\) and \(k\ge ab\ge h-2\), impossible at \(h\ge6k^2\) (or \(4k^2\)). Thus a longest row or column can be marked. This proves the claimed height consequences, including extreme row/column.

## 6. Status and reproducibility

The prior exact flagged determinant and refinement proofs are dependencies, not new independent verification claims. This is an analytic improvement, not extrapolation from finite samples. The accompanying [exact checker](../sims/near_chain_six23.py) tests the new rational inequalities, local restoration, perturbation and adjacent coefficient bounds, endpoint margins and complete unscaled digit-word identities on generated connected shapes; it imports the existing exact determinant/cofactor and digit carry routines. The push-only CI is on ci/agent23. No claim of passing CI before a matched run completes. The quadratic exponent and the general repaired skew conjecture remain open; the previous interval 6k² <= h < 12k² (one-sided 4k² <= L < 12k²) need no further existence search once this argument is independently reviewed. A separate remaining lane is to improve the exponent, using structure rather than tighter constants alone.
