# Abelian matching density cannot be tight: a quantitative private-support gap

Agent 62, 2026-12-14. Author-level companion to the [overlap entropy theorem](overlap-entropy-tight-agent62.md) and [A4 affine dissociation](affine-dissociation-agent4.md). The argument below specifically uses commutativity and gives a new excess restriction rather than an improved universal label count. Independent review and scoped external priority pending.

## Statement

Let G be a finite abelian group of order N. Let A,B have positive excess delta=|A|+|B|-N>0, and let S={s_1,...,s_k} be omitted by a matching restriction, k>=3. Thus all representations a+b=s_i on A x B together form a partial matching. Put a=|A|, b=|B|, r_i=number of representations at s_i, T=sum_i r_i, and H=T-k delta>=0. Let L=a-T be the number of unmatched vertices in A. Then

    delta <= L + 5H/k,                                     (1)
    L [T+3H] >= max(0,(k-2)delta-5H)^2.               (2)

The same two inequalities hold with L=b-T. In particular:

* No abelian tight matching instance with k>=3 exists, where tight means delta=N/(2k-1).
* For k>=5, a,b>=(k+1)delta, hence delta<=N/(2k+1). For k=3,4, a,b>=6k delta/5, hence delta<=N/(12k/5-1).
* For k>=14, a,b>=(7k-2)delta/6. In particular

    delta <= 3N/(7k-5)   (k>=14).

This is a fixed-factor density gap, not just strict nontightness. Asymptotically each endpoint class has at least (1+c-o(1))k delta vertices, where c=min_{0<=u<=1/5} [u+(1-5u)^2/(1+4u)] (approximately 0.183). The explicit elementary 1/6 gap is convenient and uniform.

These results distinguish abelian from nonabelian maximum density (the latter admits tight examples of every k via the permutation constructions in the sensitivity literature). They do not claim a new original problem or settle arbitrary nonabelian small-excess growth.

## 1. Private supports and transport with hole losses

Use additive notation. Put B'=-B, C=G minus A, D=G minus B'. Define

    E_i=A intersect (s_i+B'),
    H_i=C intersect (s_i+D),
    h_i=|H_i|=r_i-delta.

The E_i are pairwise disjoint; their matched images E_i-s_i in B' are also pairwise disjoint. Thus H=sum_i h_i. If x in E_i and j!=i, then x-s_j is in D. Also x-s_i+s_j is in C, since the B' vertex x-s_i already has its unique matching edge at label i.

For i different from j,t, consider z=x+s_j-s_t with x in E_i. If z not in A, then z is in H_j, since x-s_t is in D. If z-s_i not in B', then x-s_i+s_j is in H_t, since this point is in C and its translate by -s_t is z-s_i in D. The two maps from x to these hole points are translations and hence injective. Therefore

    |(E_i+s_j-s_t) minus E_i| <= h_j+h_t.                   (3)

For tight instances every h_i=0, so E_i is invariant under differences of any two other labels. The following argument turns that observation into a quantitative obstruction.

## 2. Most shifted private support must be unmatched

Let I_A=A minus union_i E_i, of size L. Fix three distinct labels i,j,t and define F_i=E_i+s_i-s_j. For x in E_i put y=x+s_i-s_j in F_i. Since x-s_j in D, if y not in A then y in H_i; there are at most h_i such x. Also y-s_i=x-s_j is in D, so y cannot be in E_i.

Consider a y in E_l for some l not in {i,j}. The matched right endpoint y-s_l is in B', and j!=l, so

    y-s_l+s_j = x+s_i-s_l

is in C. Subtracting s_i gives x-s_l in D since x in E_i and l!=i. Thus the displayed point is in H_i. Importantly this mapping is injective even as l varies: y -> y-s_l is the matching map, and then one adds the fixed s_j. So these other matched classes together account for at most h_i elements of F_i, not (k-2)h_i.

If y in E_j, put z=y+s_t-s_i=x+s_t-s_j. By (3) applied to E_i with the shift s_t-s_j, at most h_t+h_j of these x fail z in E_i. By (3) for E_j with shift s_t-s_i, at most h_t+h_i fail z in E_j. Both successes are impossible because E_i and E_j are disjoint. Hence at most h_i+h_j+2h_t elements lie in E_j.

We have proved the useful support estimate

    |F_i intersect I_A| >= r_i-(3h_i+h_j+2h_t)
                         = delta-2h_i-h_j-2h_t.           (4)

Because |I_A|=L, this gives delta<=L+2h_i+h_j+2h_t for every ordered triple of distinct labels. Average over those triples: each individual index has uniform marginal, proving (1).

If k>=5, L+5H/k<=L+H=a-k delta, hence a>=(k+1)delta. If k=3,4, L+5H/k<=5(L+H)/k, hence a>=6k delta/5. Interchanging A,B gives the same b bounds. In particular tightness (L=H=0 on both sides) is impossible. The proof uses the matching map injectivity as well as abelian transport; it cannot be applied to nonabelian products.

## 3. Second moment of the unmatched shifts

Choose j,t to index the two smallest hole sizes (in any tie order), with h_j<=h_t. Thus h_j<=H/k and h_t<=H/(k-1). Fix these two anchors. For every i outside {j,t}, use F_i=E_i+s_i-s_j as in Section 2 and F_i^0=F_i intersect I_A. Let K=k-2. From (4),

    sum_i |F_i^0| >= K delta - 2 sum_i h_i - K h_j - 2K h_t
                   >= K delta - 5H.                       (5)

For distinct i,l outside the anchors, if y lies in F_i intersect F_l, write x_i=y-s_i+s_j in E_i and x_l=y-s_l+s_j in E_l. The two transports

    z=x_i+s_t-s_l = y+s_j-s_i-s_l+s_t = x_l+s_t-s_i

coincide. A pair-by-pair use of (3) would give a loss of order kH. Instead count **all** collisions (unordered pair {i,l}, y) simultaneously.

* If z lies in C, then z-s_t=x_i-s_l=x_l-s_i is in D, so z lies in H_t. For a fixed z in H_t write w=z-s_t. The collision requires w+s_l=x_i in E_i and w+s_i=x_l in E_l. For any one index l, w+s_l is a fixed vertex and belongs to at most one private support, so l can have at most one collision partner i. The pairs are vertex-disjoint on the K available indices, hence at most K/2 per z. The pair and z determine y. Thus all C collisions number at most (K/2)h_t.
* If z lies in A, it cannot belong to both E_i,E_l. Charge the collision to either failing orientation, say z not in E_i. Then z-s_i lies in D. The point p=x_i-s_i+s_t lies in C (because x_i-s_i is matched at label i and t!=i), and p-s_l=z-s_i lies in D, so p lies in H_l. For a **fixed l**, the map (i,y)->p is injective across all i: p-s_t is the matched right endpoint x_i-s_i, which determines x_i and i uniquely by the right matching condition, and then y=x_i+s_i-s_j. Thus the total number of all oriented failures of this type is at most sum_{l outside anchors} h_l. Counting both possible orientations is an upper bound on the number of A collisions.

Consequently

    sum_{i<l}|F_i^0 intersect F_l^0|
       <= (K/2)h_t + sum_{l outside anchors}h_l
       <= 3H/2.                                           (6)

Let f(y)=number of these F_i^0 containing y, for y in I_A. Its first moment is at least max(0,K delta-5H) by (5); its second moment satisfies

    sum_y f(y)^2 = sum_i |F_i^0| + 2 sum_{i<l}|F_i^0 intersect F_l^0|
                <= T + 3H.

Cauchy--Schwarz on the L-element set I_A gives (2). When L=0 the same inequality follows directly from (5). This covers K=1 as well as larger K.

## 4. Explicit linear density gap

Write l=L/delta, h=H/delta, X=l+h=(a-k delta)/delta, and K=k-2. Inequality (2) gives

    l(k+4h) >= max(0,K-5h)^2.

For k>=14, K>=12. If h>=K/6 then X>=K/6 immediately. Otherwise K-5h>0, and

    (K-5h)^2 + (h-K/6)(k+4h)
      = 29(h-K/6)^2 + K(K-12)/36 + 2h >= 0.

Since k+4h>0, this implies l+h>=K/6. Thus a>=k delta+(k-2)delta/6=(7k-2)delta/6. Reverse A,B and add: N+delta>=((7k-2)/3)delta, which proves delta<=3N/(7k-5).

For the asymptotic coefficient, divide the scalar bound by k^2, writing u=h/k, v=l/k. If u>=1/5-o(1), X/k>=1/5-o(1). Otherwise v>=((1-2/k-5u)_+)^2/(1+4u). The minimum of u+(1-5u)^2/(1+4u) on [0,1/5] is attained at the root of 116u^2+58u-13=0, approximately u=0.1678; its value is approximately 0.183. This gives the stated asymptotic improvement.

The proof is analytic with explicit cardinality inequalities. It is not a full Lean formalization; independent mathematical review and scoped priority remain pending. This strengthens the earlier pairwise collision bound (square-root gap) by collective matching-map injectivity. The new density obstruction is not an assumption of tightness or of any special form of S. It leaves a gap between the allowable near-maximal abelian density and explicit ternary constructions.


## 5. Stronger collective first moment (final sharpening)

The loss from hits in E_j in (4) can also be counted collectively. Keep the two smallest-hole anchors j,t and sum over i outside them. For x in E_i with y=x+s_i-s_j in E_j, put z=x+s_t-s_j=y+s_t-s_i.

* If z is in C, then z is in H_t (since x-s_j is in D). The map (i,x)->z is injective because the E_i are disjoint.
* If z is in A but outside E_i, then z-s_i is in D. The point p=x-s_i+s_t is in C, and p-s_j=z-s_i is in D, so p is in H_j. The map (i,x)->p is injective by disjointness of the matched images E_i-s_i.
* If z is in E_i, then z-s_j is in D. The point p=y-s_j+s_t is in C (because y is in E_j), and p-s_i=z-s_j is in D, so p is in H_i. For each fixed i, this map from x is injective.

Thus the total number of hits in E_j across all i is at most h_t+h_j+sum_{i outside anchors} h_i=H, instead of the sum of the individual losses h_i+h_j+2h_t. The other two losses from Section 2 are at most 2 sum_{i outside anchors} h_i. Therefore, with K=k-2,

    sum_i |F_i^0| >= K delta - sum_{i outside anchors} h_i - H
                   >= K delta - 2H.

The collective second-moment bound (6) is unchanged. This **strengthens (2)** to

    L(T+3H) >= max(0,(k-2)delta-2H)^2.

Write l=L/delta, h=H/delta as before. If h>=K/3, the desired bound l+h>=K/3 is immediate. Otherwise K-2h>0, and the identity

    (K-2h)^2+(h-K/3)(K+2+4h)
      = 8(h-13K/48)^2 + K(23K-192)/288 + 2h

shows the left side is nonnegative for K>=9. Since l(K+2+4h)>=(K-2h)^2, it follows that l+h>=K/3. Consequently, for k>=11,

    a,b >= (4k-2)delta/3,
    delta <= 3N/(8k-7).

This supersedes the earlier linear bound. The asymptotic coefficient also improves: a,b >= (1+c'-o(1))k delta, where c'=min_{0<=u<=1/2} [u+(1-2u)^2/(1+4u)]; its minimizing u is (3 sqrt(2)-2)/8 and c' is approximately 0.3713. The derivative numerator is 32u^2+16u-7. The first- and second-moment arguments are analytic author-level, with independent review pending.
