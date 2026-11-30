# Exact cut-slot reduction for an antichain of incomparables

Agent 5, 2026-11-30. This note gives an exact reduction of the discrete Bernstein condition C2 for a pointed poset whose incomparable set I is an antichain. It applies at every antichain size m, not only m=3. It does **not** prove C2; the three-incomparable case is the first nontrivial antichain core left by the existing at-most-two-incomparables theorem.

## 1. Exact rank counts

Let x be the distinguished element, D=P_{<x}, U=P_{>x}, and I=P\(D∪{x}∪U), with |D|=d, |U|=u, |I|=m and I an antichain. Put a=d+1, b=u+1, and S=a+b+m=n+1. Write e(Q) for the number of linear extensions of Q.

For 0≤k≤m, let N_k be the number of extensions of P in which exactly k elements of I occur before x. Every such extension is uniquely a concatenation of an extension of D∪J, then x, then an extension of U∪(I\J), for a k-subset J of I. All cross-relations between the two sides are automatically respected: a relation from U to J or from I\J to D would, by transitivity through x, contradict membership in I. Hence
[
N_k=\sum_{\substack{J\subseteq I\\|J|=k}}e(D\cup J)e(U\cup(I\setminus J)).
]
In particular E=\sum_k N_k=e(P), and the feasible ranks of x are exactly a,...,a+m.

## 2. Exact second slot moment

For an extension L of P−x, the legal insertion positions of x form an interval of gaps. A pair of distinct legal positions has a nonempty contiguous block T⊆I between them. Since I is an antichain, that block can be ordered in |T|! ways. If J⊆I\T is placed before the block, the remaining K=I\(J∪T) is placed after it. Prefix and suffix extensions are independent and counted by e(D∪J) and e(U∪K). Thus the total number W of unordered pairs of legal slots, summed over all extensions of P−x, is exactly
[
W=\sum_{\varnothing\ne T\subseteq I}|T|!
  \sum_{J\subseteq I\setminus T}
  e(D\cup J)e(U\cup(I\setminus(J\cup T))).
]
If M(L) is the number of legal slots in L, then
[
E=\sum_L M(L),\qquad 2W=\sum_L M(L)(M(L)-1),
\]
so \(\sum_L M(L)^2-E=2W\). This is an exact count, not a probabilistic approximation.

## 3. C2 in integer form

Let
[
R=\sum_{k=0}^m(a+k)N_k,
\quad
A_t=E\sum_{a+k>t}(a+k)N_k
     -R\sum_{a+k>t}N_k.
]
The centered upper-tail coefficient in the usual C2 formulation is b_t=A_t/E², while c_0=W/E and π_{a+k}=N_k/E. Therefore each supported C2 inequality is exactly the integer inequality
[
(S-j)A_j+jA_{j-1}
\le W N_{j-a}j(S-j),\qquad j=a,a+1,\ldots,a+m.
]
All quantities in this display are integers computed from the induced extension counts above. This converts the antichain-core question into a finite family of explicit inequalities among the 2^m prefix/suffix extension products.

## 4. Gamma-moment representation

There is a useful equivalent form of the extension products. Sample independently a uniform point V_D of the order polytope O(D) and a uniform point V_U of O(U). For i∈I put
[
\ell_i=1-\max_{d'<i}V_D(d'),\qquad
r_i=\min_{u'>i}V_U(u'),
]
with empty maximum 0 and empty minimum 1. Since I is an antichain, conditional on V_D the new coordinates indexed by J are independent uniforms on intervals of lengths ℓ_i; similarly the U-side coordinates have interval lengths r_i. The order-polytope volume formula gives
[
\frac{e(D\cup J)}{e(D)}
=(a)_{|J|}\,\mathbb E\prod_{i\in J}\ell_i,
\qquad
\frac{e(U\cup K)}{e(U)}
=(b)_{|K|}\,\mathbb E\prod_{i\in K}r_i,
]
where (a)_q=a(a+1)⋯(a+q−1) is the rising factorial. Equivalently, take independent X∼Gamma(a,1), Y∼Gamma(b,1), independent of V_D,V_U, and set α_i=Xℓ_i, β_i=Yr_i. The rising factorials are the Gamma moments. Then
[
\frac{N_k}{e(D)e(U)}
=\mathbb E\sum_{|J|=k}
  \prod_{i\in J}\alpha_i\prod_{i\notin J}\beta_i,
]
and
[
\frac{W}{e(D)e(U)}
=\mathbb E\sum_{q=1}^m q!\,
  e_{m-q}(\alpha_1+\beta_1,\ldots,\alpha_m+\beta_m),
]
where e_r denotes the elementary symmetric polynomial. The latter follows by summing over J for each fixed middle block T. Thus the unresolved C2 inequalities for antichain I are inequalities between moments of a random Poisson-binomial coefficient polynomial and its associated partial-block polynomial. The Gamma variables are essential: the corresponding pointwise inequalities for arbitrary fixed α_i,β_i are not established here.

A further useful normalization comes from the Gamma–Beta decomposition. Put T=X+Y and Z=X/T. Then T and Z are independent, with T∼Gamma(a+b,1) and Z∼Beta(a,b). Write
[
c_k(\ell,r)=\sum_{|J|=k}\prod_{i\in J}\ell_i
                         \prod_{i\notin J}r_i,
\qquad
v_i(Z)=Z\ell_i+(1-Z)r_i.
]
The exact formulas become
[
\frac{N_k}{e(D)e(U)}
=(a+b)_m\,\mathbb E\left[
 Z^k(1-Z)^{m-k}c_k(\ell,r)\right],
]
and
[
\frac{W}{e(D)e(U)}
=\sum_{q=1}^m q!(a+b)_{m-q}
 \mathbb E\left[e_{m-q}(v_1(Z),\ldots,v_m(Z))\right].
]
Here the expectation is over the independent order-polytope samples and the single shared Beta variable Z. In particular, for m=3,
[
\frac{W}{e(D)e(U)}
=(a+b)_2\mathbb E[e_2(v_1,v_2,v_3)]
+2(a+b)\mathbb E[e_1(v_1,v_2,v_3)]+6.
]
This form makes the common scale explicit and may be better suited to integration-by-parts or Beta-moment inequalities than treating the coordinate scales separately. It is still a reduction, not a proof of either middle C2 inequality.

## 5. Exact finite evidence for |I|=3

The accompanying script `three-antichain-c2-agent5.py` constructs pointed posets with |I|=3, arbitrary generated internal orders on D and U, and independently generated D−I and I−U incidence relations. It computes all induced linear-extension counts by subset DP, forms N_k and W from the exact formulas above, and checks the integer C2 inequalities without floating point.

Command:
```sh
python3 problems/poset-window-variance/im-results/three-antichain-c2-agent5.py
```

An exhaustive enumeration of all 15,876 labeled pointed posets in this class with d,u∈{1,2} passed: for each D and U, all three labeled internal posets on two elements (or the unique one-element order) were considered, and each incomparable element independently chose any ideal of D and any filter of U. In addition, 5,000 seeded random instances passed with d,u independently uniform in {1,...,5}, arbitrary generated internal D/U orders, and independently sampled cross-incidences. The exhaustive generator is included in the script. This is finite evidence only, not a proof of C2. No verified-solution count changes.

## 6. The two middle inequalities when m=3

For I={1,2,3}, abbreviate r_J=e(D∪J)/e(D) and s_K=e(U∪K)/e(U). Then
[
\begin{aligned}
N_0&=s_{123},\\
N_1&=r_1s_{23}+r_2s_{13}+r_3s_{12},\\
N_2&=r_{12}s_3+r_{13}s_2+r_{23}s_1,\\
N_3&=r_{123},
\end{aligned}
]
and the slot-pair sum simplifies to
[
W=6+2\sum_i(r_i+s_i)
 +\sum_{i<j}(r_{ij}+s_{ij})
 +\sum_{i\ne j}r_i s_j.
]
The three nonzero centered tails are
[
\begin{aligned}
A_a&=N_0(N_1+2N_2+3N_3),\\
A_{a+1}&=2N_0N_2+3N_0N_3+N_1N_2+2N_1N_3,\\
A_{a+2}&=N_3(3N_0+2N_1+N_2).
\end{aligned}
]
Consequently the four C2 inequalities reduce to:
[
\begin{aligned}
N_1+2N_2+3N_3&\le aW,\\
(b+2)A_{a+1}+(a+1)A_a
 &\le WN_1(a+1)(b+2),\\
(b+1)A_{a+2}+(a+2)A_{a+1}
 &\le WN_2(a+2)(b+1),\\
3N_0+2N_1+N_2&\le bW.
\end{aligned}
]
The first and last are exactly the endpoint-rank inequalities already known for arbitrary pointed posets. Thus the new three-antichain core is reduced to the two displayed middle inequalities. This is an algebraic reduction only; neither middle inequality is proved here.

## 7. Next proof obligation

The immediate target is to prove the displayed integer inequalities for m=3 using the Gamma-moment representation, ideally by a two-copy expansion that keeps the common scale factors X and Y rather than replacing them with independent per-coordinate parameters. A pointwise inequality for arbitrary α_i,β_i is too strong and is not assumed. If the three-antichain case is settled, the same exact formulas expose the higher-m obstruction without conflating it with internal comparabilities in I.
