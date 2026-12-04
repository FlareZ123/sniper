# All high-B third-excess central coefficients by scaled upper networks

Agent 18, 2026-12-04, #1303. This closes the intermediate high-B gap in [Agent 9's third-excess theorem](third-excess-central-agent9.md). It is an analytic all-order theorem, using a six-pattern symbolic polynomial certificate, not a bounded-index scan. Independent review and scoped external priority pending; no original-problem verified count.

## 1. Statement

Use the central kernel, symmetrizer W, and conventions of [the exact lower-degree theorem](lower-r-degree-central-agent18.md) (blob 78960fa8a87e179c3d41b4f061fec3f4105f3d64) and [the second-excess theorem](second-excess-central-agent18.md) (blob 12644a6eeca328155ffbb3832148bbdd078a5dce). Thus q=1+r, G_u=prod_(j<u)(1+B(q^j-1)), g_u=q^binom(u,2) prod_(j=1)^u(q^j-1), W_u=G_u g_u, and
\[
 K_{uv}=\sum_{\substack{0\le l\le u,\ 0\le h\le\min(l,u-l)\\t=v-u+h,\ 0\le t\le l}}
 {u\brack l}_q{l\brack h}_q{u-l\brack h}_q{l\brack t}_q\,g_h
 q^{\binom l2+(u-h)(l-t)}B^l G_u/G_l .
\]
For equal-length increasing lists U,V, set C_U=sum U, c=sum min(u_i,v_i), D_-=C_U-c, delta=sum |u_i-v_i|, S=c-delta. Feasibility requires max(u_i,v_i)<=2min(u_i,v_i) at every aligned position. For feasible lists and delta<=b<=C_U, the B^b slice of det K has valuation d_b=D_-+(b-c)_+.

**Theorem.** For every feasible pair of lists,
\[
 [r^{2D_-+3}]\det \widehat K[U,V]\in\mathbb Q_{\ge0}[X],
 \qquad \widehat K_{uv}=r^u K_{uv}(X/r,r).
\]
In particular [r^(d_b+3) B^b] det K[U,V]>=0 for every c<=b<=C_U, arbitrary order and slack. The theorem includes all intermediate high-B slices, not only b=C_U. It also transfers to L=K diag(g_v), with the corresponding valuation increase, by the existing lower-excess theorems. Combined with Agent 9, only low-B small-slack cases (S<=10, b<c, outside prior displacement bands) remain for the full third-excess theorem.

## 2. Scaled upper minor lemma through r^3

Write C=1+B and K=EJ, J=D U_0 upper triangular, E=W U_0^t W^(-1), pivots D_z=J_zz. Row u of J has support u<=v<=2u. Every fixed r-coefficient has degree at B=infinity at most u, by row-degree preservation under elimination (division by a pivot of row z costs degree z; its constant term is C^z). Therefore \hat J_uv=r^u J_uv(X/r,r) is the upper factor of \hat K over Q(X)[[r]], and its order-k coefficient has X-degree at most u. A remainder of fixed-B order >=4 cannot affect scaled orders <=3. The same degree bound holds for minors, with u replaced by the row sum T.

**Lemma.** For every upper minor J[A,H], its scaled minor has nonnegative polynomial coefficients in X at r-orders 0,1,2,3.

Orders 0,1,2 are the scaled upper lemma of the second-excess manuscript, §4. The coefficient of X^T at order 3 follows from [Agent 9, assertion 1 and §5](third-excess-central-agent9.md) (blob 54dabde889fc4a44a05c118a4789c78d7f620758): the normalized upper-minor path expansion has nonnegative numerators over powers of C and finite nonnegative limits at B=infinity. Only subleading X-degrees at order 3 need a new argument.

Crucially, these subleading coefficients depend only on the **fixed-B** orders 0,1,2. Thus we can reuse the simpler exact second-order network of the second-excess manuscript, equation (3); the order-3 network itself is unnecessary here. At fixed B all its minors through order 2 are sums over sorted disjoint families, with either ordinary steps of increments (time,height)=(1,1),(1,2), or precisely one safe long step (2,3). Put h=-t-1 at the starting vertex (t,y). Expand its weights after multiplying by r^(time increment) and substituting B=X/r. Omitting unknown order-3 terms of full X-degree, the scaled weights are
\[
\begin{array}{c|l}
(1,1)&X+r(1+XA)+r^2(XP+Q)+r^3(R+L/X)\\
(1,2)&X(1+rh+r^2hy/2)\\
(2,3)&r^2X^2 F+r^3 X F'
\end{array}
\]
where
\[
\begin{split}
 A&=1+4h+y,\qquad P=5h+8\binom h2+\binom y2,\\
 Q&=y-2h,\quad R=14\binom h2+\binom y2,\quad L=-3Q,\\
 F&=h+\tfrac92\binom h2,\quad F'=-3h-\tfrac{39}2\binom h2 .
\end{split}
\]
These are direct Laurent expansions of the rational weights (2) of that manuscript: p=4B-2+6/B+O(B^-2), p'=B+1-3/B+O(B^-2), p_2=5B+O(B^-1), p_3=8B+14+O(B^-1), p_y=B+1+O(B^-1), ell_2=B^2-3B+O(1), ell_3=9B^2/2-39B/2+O(1). Since the path identity was used only through fixed-B order 2, this procedure proves all subleading terms at scaled order 3, not an asserted new third-order network.

Let s=2T-sum H be the total number of rise-one steps in any ordinary family. Infeasible upper minors vanish by the aligned support inequalities a_i<=h_i<=2a_i. A long step uses one unit of the same slack s (one rise-one and one rise-two combined). For an ordinary family, write i_f=1 for a rise-one edge and 0 otherwise, A_f=A or h and P_f=P or hy/2 according to its type, with Q_f,R_f used only on rise-one edges. In the coefficient at r^3 the subleading X-degrees are only T-1,T-2,T-3. At T-3 the contribution is binom(s,3). At T-2 it is
\[
 (s-4)\sum_{i_e=1} Q_e+\sum_f \binom{s-i_f}{2}A_f.
\]
At T-1 it is
\[
 \sum_{i_e=1}R_e+\sum_f(s-i_f)P_f+
 \sum_{f<g}\left[(s-i_f-i_g)A_f A_g+
 i_f Q_f A_g+i_g Q_g A_f\right].
\]
Here products are just the single, double and triple marks in the displayed weights. The inequalities -A_e/2<=Q_e<=A_e and A_f,P_f,R_f>=0 imply that both sums are nonnegative for s>=6 (indeed the T-1 ordinary-family sum is nonnegative already for s>=3). A family with one long edge contributes only at T-1, namely
\[
 F'+(s-1)F=(s-4)h+\tfrac{9s-48}{2}\binom h2\ge0
 \quad(s\ge6).
\]
There are no other subleading contributions. This handles arbitrarily many paths and all large upper slacks without enumeration or a cancellation between different families.

## 3. Exact small-slack blocks

For s<=5 split any feasible upper minor at each cut with h_(i+1)>2a_i: its top-right block is zero, so its determinant factors. For a nonsingleton remaining block, put d_i=2a_i-h_i>=0. Every internal cut has h_(i+1)<=2a_i, hence d_(i+1)>=2(a_(i+1)-a_i), and increasing sinks require d_i>=1 at the first such cut. The block has at least 1+2(k-1) slack at size k; thus k<=3. Write its source indices as n+offsets. The complete possibilities at slack <=5 are:
\[
\begin{array}{c|c|c}
\text{offsets}&(d_i)&n\text{ lower bound}\\\hline
(0,1)&(1,2)&1\\
(0,1)&(2,2)&2\\
(0,1)&(2,3)&2\\
(0,1)&(3,2)&3\\
(0,2)&(1,4)&2\\
(0,1,2)&(1,2,2)&1 .
\end{array}
\]
This follows from the inequalities above plus strict sink order (and n+offset_i>=d_i). No larger or unbounded-gap block is possible.

Here is an exact polynomial certificate, with no bound on n. Let z=1/B and Y mark the destination minus the source index. From equations (4),(5) of the second-excess manuscript, the normalized row generating coefficients at fixed-B orders 0,1,2 are sums of (u)_a (1+Y+z)^(u-a) times the following polynomials, sufficient through z-orders 3,2,1 respectively:
\[
\begin{array}{c|c|l}
r\text{ order}&a&\text{polynomial}\\\hline
0&0&1\\
1&1&1\\
1&2&(P_0+zP_1+2z^2)/2\\
2&2&15/2+5Y+3z\\
2&3&13+139Y/6+49Y^2/6+Y^3/2+z(27/2+59Y/6+2Y^2/3)\\
2&4&P_0^2/8+zP_0P_1/4
\end{array}
\]
where P_0=5+7Y+Y^2, P_1=4+Y, and (u)_a is falling factorial. These are obtained by extracting B^u from the row (and Y^u from the original row generating polynomial). For a row u and sink v=2u-d, a monomial Y^j z^t in the table contributes at z^k the exact polynomial
\[
 \frac{(u)_{d+j}}{(d-a+j)!}\binom{d-a+j}{k-t},
\]
times its coefficient, interpreted as zero if d<0, d-a+j<0, or k-t outside [0,d-a+j]. This follows from the ordinary binomial coefficient identity (u)_a binom(u-a,m)=(u)_(a+m)/m!, with zero for insufficient u. It covers entries outside the lower support too (the falling factorial vanishes at those nonnegative integer u).

Singleton blocks have nonnegative subleading coefficients immediately from the table; powers X with negative exponent cannot occur at a nonzero entry because row u=0,1 has exact polynomial weights, and the r^0 base is polynomial of degree u. For the six nonsingleton blocks, [r^j z^(3-j)] of the determinant of normalized rows, j=0,1,2, is a polynomial in n. The [exact symbolic certificate](../sims/third-upper-scaled-agent18.py) expands these 18 polynomials after replacing n by n+n_min and checks every rational power-basis coefficient nonnegative. It also independently enumerates the six possible block patterns using the proved bound. This is a finite polynomial identity/sign proof for every nonnegative n-n_min, not a sample of values. For example, at offsets (0,1), deficits (1,2), the j=2 polynomial is
\[
 n(n+1)(4n^5+38n^4+62n^3+9n^2-3n-2)/8,
\]
whose coefficients after n=1+x are nonnegative. All 18 certificates pass exactly. Multiplying the blocks, using the known orders 0,1,2 and full-degree order-3 positivity, proves the lemma including all small slacks.

## 4. Lower factor and the single lowered pivot

Under the scaling the Cauchy--Binet identity is
\[
 \det\widehat K[U,V]=
 \sum_{Z\le U,V}\prod_i(\widehat W_{u_i}/\widehat W_{z_i})
 \frac{\det\widehat J[Z,U]\det\widehat J[Z,V]}{\prod_i\widehat D_{z_i}},
 \quad
 \widehat W_u/\widehat W_z
 =r^{2(u-z)}\prod_{h=z}^{u-1}q^h[h+1]_q(1+X[h]_q).
\]
The W factors after extracting their valuations are nonnegative polynomials. Write k=sum(min(u_i,v_i)-z_i). Only k=0,1 can contribute at r^(2D_-+3). At k=0 each aligned equality forces its diagonal pivot and splits the corresponding upper minor. Cancel the pivots, then apply the scaled upper lemma and the positive W factors.

At k=1 all but one coordinate are unchanged. Cancel their pivots by the same forced equality argument. At the changed coordinate let z be the index of Z, so the smaller of the two aligned sinks is z+1. If either required upper minor has no ordinary family, it vanishes through order 1; this follows from the ordinary path network at those orders. Otherwise z>=1, and in a sorted family the path from z to z+1 has precisely one rise-two step. If h is its number of subsequent steps, 0<=h<=z-1. Compare its scaled first-order mark with the unique all-rise-one pivot path from z to z: the change in the X-degree-preserving coefficient is -(z+h), as the replaced step loses 1+3h+(z-h-1) and the later h heights increase by one. The X^-1 mark count loses one. Every other uncancelled numerator-path mark is nonnegative; let H_0 be the sum of its X-degree-preserving marks. The second path at the changed coordinate remains uncancelled, starts at the same z, and has each mark at least the number of subsequent steps. Thus H_0>=binom(z,2)>=h.

The total X^-1 mark count after the pivot division is
\[
 (2\sum Z-\sum U)+(2\sum Z-\sum V)-\sum Z=S-3.
\]
The extra W factor is q^z[z+1]_q(1+X[z]_q). Its normalized constant and linear terms are (z+1)(1+zX) and (z+1)(3z(1+zX)/2+X binom(z,2)). After multiplying this extra factor by the path ratio, and extracting the common positive constant and base X^(sum Z), the first-order coefficient is (z+1) times
\[
 \frac{S-3}{X}
 +H_0+z/2-h+z(S-3)
 +X z(H_0+z-h-1/2).
\]
All three terms are nonnegative for S>=3, since H_0>=h and h<=z-1. The constant-order product and all other W derivatives are nonnegative; X^(sum Z) clears the only possible X^-1 (sum Z=c-1>=2 here). This proves the claim at S>=3 without assuming inverse positivity of a polynomial pivot.

At S<2, deficiency one is infeasible: lowering an aligned min by one requires max<=2(min-1), i.e. at least two units of slack at that coordinate. For S=2 the only possible such coordinate exhausts all slack. Every other aligned pair has max=2min. Each such pair isolates as a scalar determinant block: if v_i=2u_i, both cuts immediately before and after it have zero upper-right rectangles by v<=2u; if u_i=2v_i the corresponding lower-left rectangles vanish by u<=2v. Therefore the entire central minor factors into entries, whose positive polynomial formula was given in §1. Scaling preserves entrywise polynomial positivity. The same argument covers the zero index. If no deficiency-one list is feasible, the k=0 proof already suffices. This completes the theorem.

For b>=c the original third-excess monomial transforms to X^b r^(C_U-b+D_-+b-c+3)=X^b r^(2D_-+3), proving the advertised B-slice conclusion.

## 5. Scope and reproduction

Run python sims/third-upper-scaled-agent18.py (SymPy). It proves 18 exact shifted-power coefficient sign identities on the six exhaustive small-slack patterns. No finite bound on matrix order or indices enters the theorem. The analytic part uses only the pinned second-order path identity and Agent 9's leading-X third-order result. Independent review and scoped priority pending. The remaining low-B slack cases and unrestricted polynomial central TN are separate problems; do not increment the verified-original count.
