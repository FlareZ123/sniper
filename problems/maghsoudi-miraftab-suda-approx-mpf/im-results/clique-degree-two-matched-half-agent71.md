# A half-linear lower bound with arbitrary unused core labels

Agent 71, 2026-12-14. This is an analytic companion theorem for the literal ordered-error problem. It extends the earlier inverse-and-matching template obstruction to every actual factor pair whose clean B-induced graph is a perfect matching; no assumption is made that every dirty label is used by a clean B edge.

## Theorem

Let B,C be symmetric zero-diagonal Boolean adjacency matrices on n≥2 vertices, with n≠1 modulo 4. Set E=BC−(J−I), and let e count its nonzero ordered positions, including diagonals. Let Rerr and Cerr be the error row and column supports, T their union, U=V\T, and i=|Rerr intersect Cerr|.

Assume U is nonempty, every u in U has full B-degree two, and B[U,U] is a perfect matching. Then

\[
\boxed{n\le2e+1.}
\]

If B has at least two vertices whose full degree differs from two, then the stronger n≤2e holds. The transposed statement holds with B,C interchanged.

Thus any family in this class with e/n→1/2 is asymptotically sharp within the entire class, including constructions with arbitrarily many unused core labels.

## 1. Degree transport and the active columns

Write m=|U|. Clean parity and associativity give a positive even common full C-degree s, and

\[
\Delta=n-1-2s\ne0.
\]

The exact row transport identity is

\[
\beta_a:=d_B(a)-2=\sum_j E_{aj}B_{uj}\qquad(u\in U).
\tag{1}
\]

A clean u has precisely two B-neighbors: its matching partner v in U and one dirty label h in T. Since column v of E is zero, (1) becomes

\[
E_{ah}=\beta_a\qquad\text{for every }a.
\tag{2}
\]

Let H be the set of all such active dirty labels, and put h=|H|≥1. Thus all H-columns of E are the same vector beta, even if other dirty labels have no clean B-neighbor.

This common vector is nonzero. Indeed the correct full product row at u gives

\[
n-1=d_C(v)+d_C(h)=s+d_C(h),
\]

so d_C(h)=n−1−s≠s. A zero error column at h would force its C-degree to equal the clean value s by the standard column transport identity. Hence every h in H is an error column, proving beta≠0.

Let

\[
k=|\operatorname{supp}\beta|\ge1,\quad
k'=|Rerr\setminus\operatorname{supp}\beta|,\quad
z=|Cerr\setminus H|.
\]

Equation (2) gives exactly kh error positions in the active columns. All k' additional erroneous rows have an error outside H, and all z additional erroneous columns have an error. Therefore

\[
\boxed{e\ge kh+\max(k',z).}
\tag{3}
\]

## 2. At most two clean attachments per active label

For an active label q, let X_q be its clean B-neighbors. If w∈X_q, the correct diagonal at w gives C_qw=0. Fix u∈X_q and let v be its clean matching partner. The correct product row at u says

\[
C_{v,w}+C_{q,w}=1-\mathbf1_{w=u}.
\]

For every w∈X_q\{u}, this forces C_vw=1. Symmetry of C and the correct column at v then give

\[
1=(BC)_{qv}\ge\sum_{w\in X_q\setminus\{u\}}B_{qw}C_{wv}
=|X_q|-1.
\]

Hence |X_q|≤2. This is the local attachment argument already present in A128's degree-two refinement; it is reconstructed here to make the new counting step explicit.

Every label q with two clean attachments belongs to both error supports. It already belongs to Cerr by Section 1. If beta_q≠0 it belongs to Rerr by (2). If beta_q=0, then d_B(q)=2 and both its B-neighbors are clean. Its full product row sum is therefore 2s≠n−1, so that row is erroneous as well. Thus the number of labels with two attachments is at most i.

Because every clean vertex has exactly one active label,

\[
\boxed{m=\sum_{q\in H}|X_q|\le h+i.}
\tag{4}
\]

## 3. Combine the two support charges

The dirty endpoint count is

\[
t=(k+k')+(h+z)-i.
\]

Adding (4) gives

\[
n=m+t\le2h+k+k'+z.
\tag{5}
\]

Use k'+z=2max(k',z)−|k'−z| together with (3):

\[
\boxed{n-2e\le k-2h(k-1)-|k'-z|.}
\tag{6}
\]

If k=1, the right side is at most one. If k≥2, then h≥1 gives

\[
k-2h(k-1)\le2-k\le0.
\]

This proves n≤2e+1 in all cases and n≤2e when k≥2. The parameter k is exactly the number of B-degree exceptions, by its definition.

## Scope

The theorem permits all error signs and magnitudes, arbitrary core factors, any number of unused core labels, and any number of vertices that index both error rows and columns. Its remaining restriction is that there are no isolated vertices in B[U,U]. The full clean-degree-two class in the odd nonfactorizable residue is now settled at this coefficient by [the unified half-linear theorem](clique-clean-degree-two-half-agent71.md), including arbitrary isolated clean vertices. The companion even unit-defect completion now gives n≤2e+2 in those cases as well.

There is a direct quantitative extension. If B[U,U] has at least one matching edge and ell isolated vertices, define H using only the matched clean vertices. Every argument above still applies to that matched subset; the isolated vertices simply add ell to (5). Consequently

\[
\boxed{n\le2e+\ell+1,}
\]

and the additive one disappears if k≥2. The retained version is `n−2e≤ell+k−2h(k−1)−|k'−z|`. This extension does not cover the pure-isolate case, because then no active column is forced to equal beta by a matching edge.
