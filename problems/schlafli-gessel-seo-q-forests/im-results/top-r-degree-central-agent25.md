# Exact leading degree and an all-order upper-\(r\) band for the central kernel

Agent 25 — issue #1303 — 2026-12-02

**Status:** new analytic partial theorem, with exact finite replay as a supplementary check. It applies at every \(B\)-degree and every minor order, independently of the earlier low-\(B\), low-\(r\), and leading-displacement bands. It does not assert unrestricted polynomial TN or settle the original mixed q-SGS conjecture. External priority and independent review remain pending.

Use \(q=1+r\), \(G_u=\prod_{j<u}(1+B(q^j-1))\), \(g_h=q^{\binom h2}\prod_{s=1}^h(q^s-1)\) and the polynomial central kernel \(K_{uv}=L_{uv}/g_v\) of [Agent 21](rank-pair-newton-agent21.md). The exact entry expansion is
\[
 K_{uv}=\sum_{\substack{0\le l\le u\\0\le h\le\min(l,u-l)\\t=v-u+h,\ 0\le t\le l}}
 {u\brack l}_q B^l q^{\binom l2+(u-h)(l-t)}
 \frac{G_u}{G_l}{l\brack h}_q{u-l\brack h}_q g_h{l\brack t}_q.
\tag{1}
\]
All summands are polynomial and coefficientwise nonnegative in \(B,r\).

## Theorem

Let \(U=(u_1<\cdots<u_m)\), \(V=(v_1<\cdots<v_m)\) be increasing lists of nonnegative integers. Write \(P_b(r)=[B^b]\det K[U,V]\).

1. \(P_b=0\) exactly when either some aligned pair fails \(\max(u_i,v_i)\le2\min(u_i,v_i)\), or \(b\notin[\sum_i|u_i-v_i|,\sum_i u_i]\). Otherwise define
\[
 \ell_i=v_i,\quad h_i=2\min(u_i,v_i),\quad S=\sum_i(u_i+v_i)-b .
\]
Then its exact degree in \(r\) is
\[
 D=\frac12\left[\sum_i(u_i^2+4u_iv_i-v_i^2)-b-
   \min_{\ell_i\le x_i\le h_i,\ x_i\in\mathbb Z,\ \sum_i x_i=S}\sum_i x_i^2\right].
\tag{2}
\]
Its leading coefficient is the number of minimizing integer allocations \(x\). Explicitly, let \(a\in\mathbb Z\) satisfy
\[
 \sum_i\operatorname{clamp}(a,\ell_i,h_i)\le S
 \le\sum_i\operatorname{clamp}(a+1,\ell_i,h_i),
\]
put \(c_i=\operatorname{clamp}(a,\ell_i,h_i)\), \(j=S-\sum_i c_i\), and \(k=\#\{i:\ell_i\le a<h_i\}\). The leading coefficient is \(\binom{k}{j}\) and the minimum in (2) is \(\sum_i c_i^2+j(2a+1)\).

2. If \(m\ge2\), put
\[
 \gamma=\left(\min_i(u_{i+1}-u_i)\right)
         \left(\min_i(v_{i+1}-v_i)\right).
\]
Every coefficient of \(P_b\) in degrees \(D,D-1,\ldots,\max(0,D-2\gamma)\) is nonnegative. The first \(2\gamma\) levels receive no contribution from nonidentity permutations; the next level is proved by an injection and compensation below. Thus this is a \(2\gamma+1\)-level upper band, for every \(b\). For \(m=1\) all coefficients are nonnegative by (1).

3. Multiplication by \(\prod_i g_{v_i}\) gives the same top-band conclusion for \([B^b]\det L[U,V]\), with exact degree \(D+\sum_i v_i^2\) and unchanged leading coefficient.

## 1. Exact degree of a single entry slice

Put \(E_{uvb}=[B^b]K_{uv}\). This is nonzero exactly for
\[
 \max(u,v)\le2\min(u,v),\qquad |u-v|\le b\le u .
\tag{3}
\]
In this case it is monic in \(r\) of degree
\[
 d(u,v,b)=(u+v)b-\frac{b(b+1)}2+uv-v^2.
\tag{4}
\]
Moreover, setting \(R(u,v,b)=(u-v)_++(b-v)_+\), it contains the coefficientwise lower bound
\[
 E_{uvb}\ \succeq\ r^{R(u,v,b)}(1+r)^{d(u,v,b)-R(u,v,b)}.
\tag{5}
\]

Proof: let \(e=v-u\). In (1), \(h\ge\max(0,-e)\), \(l\le\min(b,v)\) and \(l\ge|e|\). These imply (3); conversely choose \(l=\min(b,v)\), \(h=\max(0,-e)\), \(t=e+h\). These satisfy all restrictions. If \(b>l\), select the \(b-l\) largest indices from \([l,u-1]\) in the cutoff product; they are positive indices since then \(l=v\ge1\). Zero index cases consist only of \(u=v=b=0\).

Using the Gaussian degree \(j(n-j)\) and \(\deg_q g_h=h^2\), the maximum possible degree for any fixed \(l,h\) at \(B^b\) is at most
\[
 ub-\frac{b(b+1)}2+(v+b)l-l^2+uv-v^2-h(e+h).
\tag{6}
\]
Here the cutoff degree bound is the sum of the \(b-l\) largest indices, \((b-l)(2u-b+l-1)/2\). If its term vanishes, the bound is still valid. The \(l\)-dependent part strictly increases up to \(\min(b,v)\) (successive increment \(v+b-2l-1\ge1\)); \(h(e+h)\) is nonnegative and vanishes uniquely at the stated smallest \(h\). The largest-index cutoff subset is unique. Thus the specified choice uniquely realizes (6) at its maximum, giving (4) and leading coefficient 1. The same holds in \(r=q-1\) because translation preserves leading degree and coefficient.

In that top-degree summand exactly \(h+b-l=R(u,v,b)\) factors have the form \(q^j-1\) with \(j\ge1\). Each satisfies \(q^j-1=r(1+q+\cdots+q^{j-1})\succeq r q^{j-1}\); each Gaussian factor coefficientwise dominates its leading \(q\)-monomial. All terms are nonnegative in \(r\), hence (5) follows.

For later use put \(\mathcal E(u,v,b)=d(u,v,b)-R(u,v,b)\). It is nonnegative, at least 2 for a strict lower entry \(u>v\), and at least 1 for an upper jump \(v-u\ge2\). Indeed, for nonzero positive indices, increasing \(b\) by 1 increases \(d\) by \(u+v-b-1\ge v\) and \(R\) by at most 1, so it suffices to check \(b=|u-v|\). For \(u=v+d_0\) with \(1\le d_0\le v\), the degree is \(\binom{d_0}{2}+3vd_0\) and \(R=d_0\). For \(v=u+d_0\), the degree is \(ud_0-d_0(d_0+1)/2\), \(R=0\), with \(u\ge d_0\). Diagonal \(b=0\) and the zero index case are immediate.

## 2. Sorting strictly improves degree

For an entry at a feasible allocation let \(x=u+v-b\). Then (3) means \(v\le x\le2\min(u,v)\) with the ratio support in (3), and
\[
 d(u,v,b)=\tfrac12(u^2+4uv-v^2-x^2-b).
\tag{7}
\]
A permutation product at total \(B\)-degree \(b\) is specified by its permutation and one such integer \(x\) on every paired entry, with \(\sum x=\sum U+\sum V-b\).

Consider an inversion \(u<w\), paired respectively with \(v>z\), with allocations \(x_1,x_2\). Both new aligned pairs \(u,z\) and \(w,v\) satisfy the ratio support: use \(v\le2u\), \(w\le2z\). Put
\[
 C=2\min(u,z),\qquad y_1=\min(x_2,C),\qquad y_2=x_1+x_2-y_1 .
\tag{8}
\]
These are feasible allocations for the swapped (sorted) pairing. If \(x_2\le C\), simply exchange the two \(x\)'s; the other upper bound only increases. If \(x_2>C\), necessarily \(z>u\), and \(x_1\le2u=C<x_2\). Both \(y_1,y_2\) lie between \(x_1\) and \(x_2\), \(y_1\ge z\) by ratio support, \(y_2\ge x_1\ge v\), and \(y_2\le x_2\le2\min(w,v)\). Thus in either case the sum and feasibility are preserved and \(y_1^2+y_2^2\le x_1^2+x_2^2\).

By (7), the increase in maximum degree is at least \(2(w-u)(v-z)\), strictly positive. Sorting successive adjacent inverted pairs therefore takes every nonzero permutation allocation to a feasible identity allocation with degree improvement at least \(2\gamma\) per swap. In particular every nonidentity product has degree at most \(D-2\gamma\). If no identity allocation exists no permutation allocation exists. Conversely a feasible identity has positive leading contribution, with no possible cancellation at its highest degree. This proves the zero criterion, (2), and the top \(2\gamma\) levels.

The integer minimum in (2) follows by starting at all lower bounds and choosing increments in increasing marginal cost \(2x+1\). Each coordinate's costs strictly increase. All optimal choices include exactly the increments below a threshold and any prescribed number of increments tied at the threshold. This gives the clamping formula and leading-coefficient count, including endpoint cases.

## 3. Compensation at the first contaminated level

Assume \(D\ge2\gamma\). At degree \(D-2\gamma\) any nonidentity contributing allocation must have exactly one inversion, hence be an adjacent transposition of positions, with product of the two gaps equal to \(\gamma\). Its sorted image (8) must be an optimal identity allocation and the sum of squares must be unchanged. Every such negative allocation contributes leading coefficient exactly 1 by (4).

For a fixed transposition the map (8) is injective on these equality cases. In the uncapped case it exchanges \(x_1,x_2\). In the capped case equality of square sums forces \(x_1=C=2u<x_2\), so its image is the original pair \(C,x_2\). This latter image cannot also have a feasible uncapped preimage, as that would require the first original allocation \(x_1=x_2^{\rm image}>2u\).

Fix one optimal identity allocation \(y\). Let \(k_y\) be the number of adjacent swaps having a negative allocation that maps to it. We show that its positive product supplies at least \(k_y\) at the contaminated degree. For each such swap, compare the sum \(R_{\rm sorted}\) on its two aligned entries to \(R_{\rm inv}\) on its inverted preimage. In terms of \(x\) the expression is
\[
 R(u,v,b)=(u-v)_++(u-x)_+.
\]
Sorting the columns never increases the sum of the first parts (the increment \((w-z)_+-(u-z)_+\) is nonincreasing in \(z\)). In the equality-cap case the \(x\) parts are unchanged. In the uncapped case the \(x\)'s exchange. If \(x_2\le x_1\), this also cannot increase their sum. If \(x_2>x_1\), optimality of the sorted allocation implies \(x_2-x_1\le1\): the lower and upper bounds are both increasing with position, so a descending pair with difference at least 2 can transfer one unit from the earlier to the later coordinate, preserving bounds and decreasing squares. Hence the increase is at most 1. If it is 1, then \(w>x_1\ge v>z\), making the inverted entry \((w,z)\) strictly lower.

The inverted pair's sum of \(\mathcal E=d-R\) is always at least 1. If either entry is strictly lower, it is at least 2 by Section 1. Otherwise \(u<w\le z<v\), so the first entry has upper jump at least 2. If sorting increased \(R\) by 1, the preceding paragraph guarantees a strict lower entry, hence the inverted sum is at least 2. In all cases \(d_{\rm inv}-R_{\rm sorted}\ge1\). Since equality sorting increased degree by exactly \(2\gamma\), the sorted pair has
\[
 \mathcal E_{\rm sorted,1}+\mathcal E_{\rm sorted,2}\ \ge\ 2\gamma+1.
\tag{9}
\]

The \(k_y\) possible adjacent swaps are edges of a path; choose a disjoint matching of at least \(\lceil k_y/2\rceil\) of them. By (9), summing across the entire identity allocation gives
\[
 \mathcal E_y=D-\sum_i R_i\ \ge\ (2\gamma+1)\lceil k_y/2\rceil
\]
if \(k_y>0\). In particular \(\mathcal E_y\ge k_y\) and \(\mathcal E_y>2\gamma\). The positive identity product dominates \(r^{\sum R_i}(1+r)^{\mathcal E_y}\) by (5); its coefficient at degree \(D-2\gamma\) is therefore at least \(\binom{\mathcal E_y}{2\gamma}\ge\mathcal E_y\ge k_y\). (The binomial coefficient is at least its upper index for any interior lower index.) This compensates every negative leading allocation mapped to \(y\), injectively for each swap. Sum over optimal identity allocations. Other identity contributions are nonnegative, and no other nonidentity allocations reach this level. The theorem follows.

## 4. Replay and scope

Run \`python3 sims/top-r-degree-central-agent25.py --n 8 --order 4 --sample 160\` from the problem directory. The script constructs (1) with exact Gaussian recursion and integer evaluation at \(q=1+2^w\); the bound \(2^{w-1}>m!M^m\) (where \(M\) is the largest entry at \(B=r=1\)) guarantees unique balanced digits for every determinant slice. It checks all entry slices through index 8, all order-one and order-two minors, plus 160 seeded index-list samples at each of orders three and four. Result: 175 nonzero entry slices with exact monic degrees, 1,697 minors, 5,115 nonzero \(B\)-slices, and 73,391 top coefficients; PASS. The unbounded conclusion rests on Sections 1–3, not on this finite test.

This adds a band in the direction opposite to the \(r^0,r^1\) theorem of Agent 21 and complementary to Agent 20's \(B\le8\) and five displacement-leading bands. It also supplies an exact degree/leading-coefficient formula for every nonzero slice, useful for truncating coefficient searches. It leaves intermediate \(r\)-degrees in the unrestricted central TN problem open. No original-problem count change.
