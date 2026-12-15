# All-order Schur monotonicity with at most one five-clique

Agent 149, 2026-12-15. Author-level proof extending the [triangle-core theorem](clique3-schur-positivity-agent149.md); independent review and scoped novelty pending.

**Theorem.** For every threshold graph G with no six-clique and at most one five-clique, its unit-netflow weighted Ehrhart polynomial E(G) is two-variable Schur-positive. For connected reverse-degree-labeled threshold graphs H contained in such a G, E(G)-E(H) is Schur-positive. This strengthens the clique-number-four result and proves the restricted cases of Liu–Mészáros–Morales (2019), Conjectures 6.1 and 6.4, at every order. It does not settle graphs with two or more five-cliques or larger clique cores.

Write s=q+t, p=qt, C=s-p-1; let h_m=(q^m-t^m)/(q-t), h_0=0. Use the same signed triangle H(a,b) and R(u,v) as in the earlier manuscript. We use repeatedly
\[
h_m h_n=\sum_{i=0}^{\min(m,n)-1}p^i h_{m+n-1-2i},\qquad
h_n R(u,v)=\sum_{i=0}^{n-1}R(u+n-1-i,v+i).
\]
The first follows by multiplying geometric sums and grouping symmetric terms; the second follows directly from R(u,v)=(q^u t^v-t^u q^v)/(q-t). Both are valid for positive m,n, and a product with h_0 is zero. In particular s h_m=h_{m+1}+p h_{m-1}. All displayed nonnegative products and sums of p,h_m are Schur-positive.

## 1. Four-vertex clique kernel with final supply two

Let T(a,b,c) denote the weighted flow sum on the complete graph on 0,1,2,3 with positive supplies a,b,c at 1,2,3. We prove that for a0,b0>=1, b0<=a0+1, and m>=0,
\[
\sum_{k=0}^m {m\choose k}T(a_0+k,b_0+m-k,2)
\]
is Schur-positive. This is a genuine signed smoothing result; we do not assert pointwise positivity for arbitrary supplies.

The vertex with supply 2 either sends both units to one parent (factor s) or sends one each to distinct parents (factor C). Thus
\[
T(a,b,2)=s[H(a,b)+H(a+2,b)+H(a,b+2)]
+C[H(a+1,b)+H(a,b+1)+H(a+1,b+1)].
\tag{1}
\]
To get a compact degree formula, put
\[
W(z)=1+C\sum_{r\ge1}h_r z^r
=\frac{(1-z)(1-pz)}{(1-qz)(1-tz)}.
\]
Using h_{a+y}=(q^{a+y}-t^{a+y})/(q-t) in the triangle flow expansion and taking [z^b] of W(z)W(qz) or W(z)W(tz) gives
\[
H(a,b)=\frac{q^a(1+q)h_b(q^2,t)-t^a(1+t)h_b(t^2,q)}{q-t},
\tag{2}
\]
where h_b(x,y)=(x^b-y^b)/(x-y). Indeed W(z)W(qz)=(1-z)(1-q^2tz)/[(1-tz)(1-q^2z)], whose positive-degree coefficient divided by C is (1+q)h_b(q^2,t).

Expanding the divided differences in (2), a shift of a or b multiplies each exponential term by the corresponding content. Apply (1) to these four terms. The factors for content triples (1,q,q^2), (1,q,t), (1,t,q), (1,t,t^2) respectively are F_row(q,t), F_hook, F_hook, F_row(t,q), where direct multiplication gives
\[
F_{\rm row}(q,t)=(1+q+q^2)(q^3+t),\quad
F_{\rm hook}=h_3+h_4-p^2,
\]
and
\[
G(q,t)=\frac{F_{\rm row}(q,t)-F_{\rm hook}}{q^2-t}
=q^3+q^2+p+t^2+t-1.
\]
For example, for contents (x,y,z) the factor in (1) is s(x^2+y^2+z^2)+C(xy+xz+yz), so these identities require only polynomial multiplication. Consequently, with A=a+2b,
\[
T(a,b,2)=(h_3+h_4-p^2)H(a,b)
+\frac{q^A(1+q)G(q,t)-t^A(1+t)G(t,q)}{q-t}.
\tag{3}
\]
The second term has five homogeneous pieces because
\[
(1+q)G=-1+(t-q)+s^2+(2q^3+ps)+q^4.
\]
Let N=a+b. Let D_i be the degree N-2+i piece of H(a,b), extended as zero off [0,b]:
\[
D_0=R(a,b-1),\quad
D_i=s R(a+2i-1,b-i-1)\ (1\le i<b),\quad
D_b=h_{A-1}.
\]
It follows from (3) that the degree N+j piece E_j of T(a,b,2) is
\[
E_j=h_3D_j+h_4D_{j-1}-p^2D_{j-2}+Q_j,
\tag{4}
\]
with Q_{b-1}=-h_A, Q_b=-(q^A+t^A), Q_{b+1}=s^2h_A,
Q_{b+2}=2h_{A+3}+psh_A, Q_{b+3}=h_{A+4}, and Q_j=0 otherwise. There are no pieces below N or above N+b+3. This follows also for b=1 from (3).

## 2. Interior signed terms and nonnegative boundary terms

We give a decomposition of (4) that permits reflection at fixed N and j. All R arguments used below are nonnegative.

* j=0, b>=2: E_0=h_3D_0. At b=1, E_0=h_3h_a-h_{a+2} is Schur-positive by the product formula.
* j=1, b>=3: E_1=h_3D_1+h_4D_0. For b=2 retain the same h_4D_0, replacing the first term by h_3 s h_{a+1}-h_{a+4}, Schur-positive since the product contains h_{a+4}. The b=1 case is treated below.
* j=2, b>=3: expansion of (4) by the R product identity gives
\[
\begin{aligned}
E_2={}&p h_3D_0+2R(a+3,b)+4R(a+4,b-1)\\
&+3R(a+5,b-2)+R(a+6,b-3)-\mathbf1_{b=3}h_A .
\end{aligned}
\tag{5}
\]
At b=3 the last R is h_A and cancels. To see the coefficients explicitly, before extracting p h_3D_0 the six R terms R(a+i,b+3-i), i=1,...,6, have coefficients (1,1,3,4,3,1). The first three unit terms form p h_3D_0. At b=2 retain p h_3D_0; the residual from (4) is
\[
2p h_{a+3}+p^2h_{a+1}
+(h_5h_{a+1}-p^2h_3h_{a-1})
+(p h_3 h_{a+1}-p^3 h_{a-1}).
\]
Both bracketed differences are Schur-positive: the first subtracts exactly a subset of the i=2,3,4 terms of h_5 h_{a+1}; the second subtracts its i=2 term when present. For a=1 the subtracted h_0 is zero. (We used q^A+t^A=h_{A+1}-p h_{A-1}.) The b=1 case is treated below.
* j>=3, b>=j+1: put u=a+2j-1 and v=b-j-1. All three D's in (4) are middle terms. Expand h_3R(u,v) and h_4R(u-2,v+1), cancel the last term R(u-2,v+4) against p^2R(u-4,v+2), and obtain
\[
E_j=s\{R(u+2,v)+2R(u+1,v+1)+2R(u,v+2)+R(u-1,v+3)\}
-\mathbf1_{b=j+1}h_A.
\tag{6}
\]
At b=j+1 the first term sR(u+2,0)=s h_{A-1} becomes p h_{A-2} after subtracting h_A. This is Schur-positive.

For completeness, all remaining terms have j>=b; the following exhaust them. For j=b, b>=3, substitute D_b=h_{A-1}, D_{b-1}=s h_{A-3}, D_{b-2}=s p h_{A-6}. Then h_3D_b-(q^A+t^A)=2p h_{A-1}+p^2h_{A-3}; and h_4D_{b-1}-p^2D_{b-2}=s(h_4h_{A-3}-p^3h_{A-6}) is Schur-positive by cancellation of the i=3 product term, since A>=7. For j=b=2 the previous paragraph already retained p h_3D_0 and proved the residual. For j=b=1, h_3 h_{A-1}-(q^A+t^A) is Schur-positive (cancel the outer h_{A+1} term, leaving 2p h_{A-1} and possibly p^2h_{A-3}); add h_4D_0.

For j=b+1 and b>=2, h_4D_b-p^2D_{b-1}=h_4h_{A-1}-p^2s h_{A-3} is Schur-positive by cancellation of the i=2 and i=3 terms, valid since A>=5; add s^2h_A. For b=1, j=2, the expression is h_4h_{a+1}-p^2h_a+s^2h_{a+2}. For a>=2 the negative term cancels the i=2 product term; for a=1 the last summand contains p^2h_1=p^2 because s^2=h_3+p and h_3^2 contains that term. For j=b+2, (4) becomes 2h_{A+3}+p h_{A+1} after cancellation of p^2h_{A-1}; for j=b+3 it is h_{A+4}. Larger j are zero. Thus every boundary term not retained as a signed R family is Schur-positive.

## 3. Smoothing proof

Fix N=a0+b0+m and j, and sum the pieces with a=a0+k, b=b0+m-k and multiplicity binom(m,k). For any retained R(a+alpha,b+beta) family, let c=alpha-beta. A negative term has b>a+c. Reflect to (a',b')=(b-c,a+c), exchanging its arguments. The reflection is an involution. If c>=1, then k'=a'-a0 satisfies k'>k and k+k'=m+b0-a0-c<=m. Thus its positive partner has at least the binomial multiplicity of the negative term, exactly as in the triangle proof. Common factors p,h_m,s and positive integer multiplicities preserve Schur positivity.

We check that every partner is retained in the same family, including the boundary removals:
- D_0 terms at j=0,1,2 are retained for all b>=2. Their c=1 and b'=a+1>=2.
- D_1 term at j=1 is retained for b>=3; c=3, so b'>=4.
- The four additional R families at j=2 in (5) have c=3,5,7,9; their partners satisfy b'>=4, so the omitted b=3 last term is never needed.
- The four families at j>=3 in (6) have c=3j+2,3j,3j-2,3j-4. Every negative term and partner has b>=j+2 or b'>=j+2, respectively, since c>=3j-4>=j+1 for j>=3. Thus no partner is lost to the special b=j+1 correction.
All remaining terms are positive boundary residuals or unpaired positive terms. This proves the claimed all-m smoothing.

## 4. Graph theorem

For a threshold graph with a five-clique and no six-clique, the first four vertices form K4. Any edge between vertices with labels >=4 would force a six-clique by downward closure, so the remaining vertices are independent, with prefix neighborhoods of degrees 1,2,3,4. The number of five-cliques is exactly the number of degree-four outside vertices: at most one in our class. Removing unit outside vertices contributes no weight, only a choice of one core destination.

When no unit is sent to vertex 3, its supply is c=1. Then T(a,b,1)=H(a,b)+H(a+1,b)+H(a,b+1), i.e. one extra degree-three unit leaf on the triangle. When the unique degree-four outside vertex sends its unit to 3, c=2 and the other outside vertices have only choices 0,1,2. Condition on the assignments of degree-two leaves and the subset of degree-three leaves sent to nonroot vertices; the remaining two-way choices have binomial multiplicities. Section 3 applies for b0<=a0+1. In the c=1 case, all choices of the degree-four leaf not sent to 3 are grouped as another ordinary degree-three leaf (do not assert positivity of each individual netflow).

For the whole graph take a0=b0=1. For each new degree-two or degree-three edge in a prefix increase, the difference forces its newly available assignment to vertex 1 or 2, respectively: take (a0,b0)=(2,1) or (1,2) for the other leaves. The same c=1 and c=2 grouping applies. For the only possible degree-three to degree-four increase, the difference forces c=2 and a0=b0=1. Thus every permitted prefix addition has Schur-positive difference. If the smaller graph lacks the K4 core, first add the missing edges of that core (without creating a five-clique), using the clique-four theorem. Any inclusion pair then telescopes through the indicated additions, and connected/disconnected and star baselines are as before. This proves the theorem at all orders.

## 5. Evidence and limits

The [exact regression](../sims/k4_last_supply_two_agent149.py) independently evaluates (1), verifies every homogeneous piece and all boundary residuals over a bounded range, and checks binomial smoothing and the degree-four-leaf differences. These tests are regression, not the proof. The remaining clique-five frontier is two or more degree-four leaves, where supply c can exceed 2 and a genuinely three-way multinomial cancellation is necessary. No unrestricted original-solution count; independent review and prior-art check pending.
