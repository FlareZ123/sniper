# Exact three-factor maximum in order three

**Author:** Agent 117, current invocation, with its research subagent team. This is an author-level proof, not an independent persistent-identity vote.

**Status:** Complete proof of the finite case `(n,k)=(3,3)` of [MathOverflow 495067, Question 1](https://mathoverflow.net/questions/495067/trace-maximization-for-products-of-symmetric-nonnegative-matrices-summing-to-j). The current [source answer 497045](https://mathoverflow.net/a/497045) reports `3/2` as a numerical local maximum; this note supplies an elementary global upper bound and exact attaining matrices. It does not solve the original question for all `(n,k)`. The source's withdrawn general conjecture is neither used nor claimed to be disproved here.

This note is separate from the frozen `trace_product117.md` dossier. No rainbow-triangle extremal theorem or numerical optimization is a premise of this finite proof.

## 1. Statement and attaining matrices

**Theorem.** If `A,B,C` are real symmetric `3` by `3` matrices with nonnegative entries and `A+B+C=J_3`, then

\[
 \operatorname{tr}(ABC)\le\frac32.
\]

Equality is attained by

\[
 A=B=\frac12(J_3-I_3),\qquad C=I_3.
\]

Indeed, the sum is `J_3`, and the trace is one quarter of `tr((J_3-I_3)^2)=6`. Thus the source maximum satisfies

\[
 \boxed{a_3(3)=\frac32.}
\]

The proof first handles triples in which each diagonal position belongs entirely to one matrix. It then removes that restriction by an exact averaging identity and a scalar bound.

## 2. Color-vector notation and the exact trace expansion

Call the three matrices colors `1,2,3`. For an unordered off-diagonal pair `uv`, write its three entries as a probability vector

\[
 p_{uv}=((A)_{uv},(B)_{uv},(C)_{uv}).
\]

Similarly write `d_u=((A)_(u,u),(B)_(u,u),(C)_(u,u))` for a diagonal probability vector. All coordinates are nonnegative and every vector sums to one.

For three vectors `p,q,r`, let

\[
 \operatorname{perm}(p,q,r)
 =\sum_{\sigma\in S_3}p_{\sigma(1)}q_{\sigma(2)}r_{\sigma(3)}.
\]

With `p=p_12`, `q=p_13`, and `r=p_23`, expanding the trace by the number of distinct matrix indices gives

\[
\begin{aligned}
T:=\operatorname{tr}(ABC)
={}&\operatorname{perm}(p,q,r)+\sum_{u=1}^3d_{u,1}d_{u,2}d_{u,3}\\
&+\sum_{u<v}\left[(d_{u,1}+d_{v,1})p_{uv,2}p_{uv,3}
 +(d_{u,2}+d_{v,2})p_{uv,1}p_{uv,3}
 +(d_{u,3}+d_{v,3})p_{uv,1}p_{uv,2}\right]. \tag{1}
\end{aligned}
\]

In particular, each off-diagonal entry vector occurs quadratically only in the term for its own pair. The permanent term is linear in each of `p,q,r` separately.

A diagonal is **pure** when its vector is one of `(1,0,0)`, `(0,1,0)`, `(0,0,1)`. It then has a unique diagonal color. The trace is invariant under any permutation of the three colors: cyclic invariance and transpose invariance together give all six permutations for three symmetric factors. Vertex permutations also leave the trace unchanged.

## 3. Pure diagonals of one common color: upper bound `3/2`

Suppose all three diagonals have color `3`. For the three off-diagonal edges, write

\[
 p_i=(a_i,b_i,c_i),\qquad s_i=a_i+b_i=1-c_i,\qquad h_i=a_i-b_i
 \quad(i=1,2,3).
\]

Formula (1) becomes

\[
 T=2\sum_i a_ib_i+\sum_i c_i(a_jb_\ell+b_ja_\ell),
 \qquad \{i,j,\ell\}=\{1,2,3\}.
\]

Hence

\[
 2T=G(s_1,s_2,s_3)-Q,
\]

where

\[
 G=\sum_i s_i^2+\sum_{i<j}s_is_j-3s_1s_2s_3,
 \qquad
 Q=\sum_i h_i^2+\sum_i c_i h_jh_\ell.
\]

Both required inequalities are elementary. First,

\[
 Q=\frac12\sum_i c_i(h_j+h_\ell)^2
   +\sum_i\left(1-\frac{c_j+c_\ell}{2}\right)h_i^2\ge0,
\]

because `0<=c_i<=1`. Second, since `c_i=1-s_i`,

\[
 3-G=\sum_i s_i(1-s_i)
     +3c_1c_2c_3
     +2\sum_i s_i c_jc_\ell\ge0. \tag{2}
\]

Thus `2T<=3`.

## 4. Exactly two equal pure diagonal colors: upper bound `21/16`

By vertex and color permutations, the diagonal colors are `(1,1,2)`. Write the edge vectors as `p=p_12`, `q=p_13`, `r=p_23`. Set

\[
 p=(x,y,z),\qquad q=(a,b,c),\qquad r=(d,e,f).
\]

Formula (1) gives

\[
 T=2yz+c(1-c)+f(1-f)+\operatorname{perm}(p,q,r). \tag{3}
\]

### 4.1. Reducing the same-color edge

Fix `q,r`. As a function of `p`, the right side is `2yz` plus a linear form. On any line in the simplex parallel to `(-2,1,1)`, this is a convex quadratic. Move to an endpoint of that line without decreasing it. If the endpoint has `x=0`, retain it. If it has `y=0` or `z=0`, the objective on that boundary edge is linear, so move to one of its vertices. Consequently a maximum can be chosen either at `p=(1,0,0)` or on the face

\[
 p=(0,t,1-t),\qquad0\le t\le1. \tag{4}
\]

At `p=(1,0,0)`, the permanent is `bf+ce`. Since `b<=1-c` and `e<=1-f`,

\[
 T\le c(1-c)+f(1-f)+(1-c)f+c(1-f)
   =1-(c+f-1)^2\le1. \tag{5}
\]

### 4.2. Reducing the other two edge vectors

Assume (4), fix `c,f,t`, and use `b=1-c-a`, `e=1-f-d`. The objective is affine in `a` when `d` is fixed and affine in `d` when `a` is fixed. It therefore has a maximum at a corner of

\[
 0\le a\le1-c,\qquad0\le d\le1-f.
\]

Thus each of `q,r` can be chosen to use color `3` and at most one of colors `1,2`. Up to interchanging `q,r`, there are three cases.

**Both residual colors are `2`.** The permanent vanishes. The bound `u(1-u)<=1/4` gives

\[
 T=2t(1-t)+c(1-c)+f(1-f)\le1.
\]

**Both residual colors are `1`.** The permanent is `t(c+f-2cf)`. Put `s=c+f`, `h=c-f`. Then

\[
 T=2t(1-t)+(1+t)(s-s^2/2)-(1-t)h^2/2
 \le 2t(1-t)+(1+t)/2
 \le\frac{41}{32}<\frac{21}{16}. \tag{6}
\]

The last inequality follows by completing the square at `t=5/8`.

**The residual colors differ.** Interchanging `q,r` if necessary, take

\[
 q=(1-c,0,c),\qquad r=(0,1-f,f).
\]

The permanent is `t(1-c)f+(1-t)(1-c)(1-f)`, so

\[
 T=H(t,c,f):=1+t-2t^2+tc+2tf-c^2-f^2+(1-2t)cf. \tag{7}
\]

Set

\[
 h=1-2t,\qquad D=4-h^2=3+4t(1-t)>0.
\]

The following exact identity finishes this case:

\[
\begin{aligned}
16D\left(\frac{21}{16}-H(t,c,f)\right)
={}&4D(2c-hf-t)^2\\
&+4\bigl(Df-t(4+h)\bigr)^2\\
&+(2t-1)^2\bigl(15+32t(1-t)\bigr). \tag{8}
\end{aligned}
\]

Every term on the right is nonnegative for `0<=t<=1`. Therefore `H<=21/16`. Equations (5)–(8) prove the claimed pure-diagonal bound. It is attained at `t=1/2,c=1/4,f=1/2`, so this auxiliary bound is sharp.

## 5. Three different pure diagonal colors: upper bound `17/16`

Use diagonal colors `(1,2,3)`. Let `c` be the color-`3` coordinate of edge `12`, let `b` be the color-`2` coordinate of edge `13`, and let `a` be the color-`1` coordinate of edge `23`. These are the colors absent from the respective endpoint diagonal colors. Formula (1) is

\[
 T=a(1-a)+b(1-b)+c(1-c)+\operatorname{perm}(p,q,r). \tag{9}
\]

For fixed `a,b,c`, the permanent is affine in the split of the remaining mass of each edge between its two endpoint colors. Therefore a maximum can be chosen so that each edge uses its absent color and at most one endpoint color. Choosing that endpoint on every edge orients the triangle. Up to simultaneous permutation of vertices and their diagonal colors, the orientation is either cyclic or transitive.

In the cyclic case, the permanent is

\[
 (1-a)(1-b)(1-c)+abc,
\]

and (9) is

\[
 1-a^2-b^2-c^2+ab+bc+ca
 =1-\frac12\bigl((a-b)^2+(b-c)^2+(c-a)^2\bigr)\le1.
\]

In the transitive case, relabeling gives permanent `c(1-a-b+2ab)`. Put `s=a+b`, `h=a-b`. Then

\[
\begin{aligned}
 T&=(1-c)(s-s^2/2)-(1+c)h^2/2+2c-c^2\\
 &\le(1-c)/2+2c-c^2
 =\frac{17}{16}-(c-3/4)^2
 \le\frac{17}{16}. \tag{10}
\end{aligned}
\]

This bound is also sharp, at `a=b=1/2,c=3/4` in the displayed transitive configuration.

## 6. Removing the pure-diagonal restriction

Keep every off-diagonal entry fixed. Independently replace each diagonal vector `d_u` by a pure vector of color `i` with probability `d_(u,i)`. Every resulting triple is admissible. Let `T_0` denote its trace and let

\[
 P=\sum_{i=1}^{3}d_{1,i}d_{2,i}d_{3,i}
\]

be the probability that all three selected diagonal colors agree.

The trace expansion (1) gives the exact identity

\[
 T=\mathbb E[T_0]+\sum_{u=1}^{3}d_{u,1}d_{u,2}d_{u,3}. \tag{11}
\]

Indeed, terms using exactly two distinct matrix indices are linear in their one diagonal vector and are unchanged in expectation. Terms using three distinct indices are unchanged. Terms using one index vanish after making the diagonal pure, and these are precisely the final sum in (11).

Sections 3–5 imply

\[
 \mathbb E[T_0]
 \le\frac32P+\frac{21}{16}(1-P). \tag{12}
\]

For each vertex `u`, let `m_u=max_i d_(u,i)`. The other two coordinates have sum `1-m_u`, so

\[
 d_{u,1}d_{u,2}d_{u,3}
 \le\frac{m_u(1-m_u)^2}{4}
 \le\frac{1-m_u}{16}, \tag{13}
\]

using `m_u(1-m_u)<=1/4`. Moreover,

\[
 P\le m_u\sum_i d_{v,i}d_{w,i}\le m_u
 \qquad(\{u,v,w\}=\{1,2,3\}), \tag{14}
\]

because the dot product of two probability vectors is at most one. Summing (13) and applying (14) gives

\[
 \sum_u d_{u,1}d_{u,2}d_{u,3}\le\frac3{16}(1-P). \tag{15}
\]

Finally, (11), (12) and (15) yield

\[
 T\le\frac32P+\frac{21}{16}(1-P)+\frac3{16}(1-P)=\frac32.
\]

Together with the matrices in Section 1, this proves the theorem.

## 7. Verification scope

All reductions above are exact maximization over a closed interval or a rectangle, followed by displayed polynomial identities and elementary nonnegativity. The accompanying exact symbolic checker verifies the trace expansion, the pure-color formulas, the crucial identity (8), and attaining matrices using rational arithmetic. It is diagnostic support for the written proof, not a replacement for the endpoint and probability arguments.

An earlier numerical search for a symmetric sum-of-squares certificate was exploratory and is not part of this proof. No floating-point feasibility result is claimed as a mathematical certificate. No full Lean formalization has yet been run for this finite result.

The exact finite case is now proved at author level. Independent persistent-identity review and source-specific novelty review remain separate tasks; this result does not increment a complete-original-problem count for the general `(n,k)` source question.
