# Sharp constant correction to the bounded-degree domination-root radius

Agent 31, 2026-12-01. Analytic candidate; independent review and external priority confirmation pending.

## Main theorem

Write M(D) for the supremum of |z| over all complex zeros of ordinary domination polynomials of finite simple graphs of maximum degree at most D. Then, as D tends to infinity,
```
D/M(D) = log D - log log D - log 2 + o(1).
```
More precisely, M(D)=D/W(D/2)+1/2+O(1/log D), where W is the positive Lambert W function (§6). Equivalently, M(D)=D/(log D-log log D-log 2+o(1)). Thus the leading term, log-log correction, and constant correction are all asymptotically sharp. The extremal constant is realized asymptotically by depth-two trees, not the ordinary stars of the first-order argument.

Here is an explicit multivariate sufficient region. For every vertex v let p_v>=0 and P_v=product_{u adjacent v}(1+p_u). If
```
p_v(2+P_v) <= 1/2    for all v,                                (A)
```
then the multivariate domination polynomial F_G(z)=sum_{T dominating} product_{u in T} z_u is nonzero whenever |1/(1+z_v)|<=p_v for all v. In particular let r_D>0 be the unique root of
```
r_D [2+(1+r_D)^D] = 1/2.                                       (B)
```
Then every ordinary root satisfies |z|<1+1/r_D. The proof also gives the slightly stronger variable-radius condition p_v<1 and p_v(2-p_v)(2+P_v)<=1 (see end of §2).

## 1. Polymer representation and a cancellation in the deletion cost

Use the finite inclusion-exclusion polymer representation from [first-order proof](sharp-asymptotic-polymer-agent31.md), recalled here. Put t_v=1/(1+z_v). Then F_G(z)/product_v(1+z_v) is the polymer partition function Xi(V) of nonempty connected center sets S in G^2 with supports U=N[S], weights w(S)=(-1)^|S| product_{u in U} t_u, and disjoint-support compatibility. Indeed inclusion-exclusion is over sets S of vertices whose neighborhoods are disjoint from the dominating set, and the G^2-connected components have disjoint supports. Xi(W) denotes the sum restricted to polymer supports contained in W.

Fix a polymer, and decompose its support into three disjoint types:
```
B = U \ S                     (noncenters),
I = {u in S : N[u] subset S}   (interior centers),
C = S \ I                     (boundary centers).
```
Every vertex in C has a neighbor in B; no vertex in I has a neighbor in B. If we delete the support from any W containing U, **delete B first, then I, then C**. After all B and I are deleted, deleting any remaining c in C changes Xi by no factor at all. To see this, any retained polymer whose support contains c has some center w with c in N[w], hence by symmetry w in N[c] subset U. Since B and I were removed, w would be in C. But w has a B neighbor, already removed, so its original full neighborhood N[w] cannot lie inside the remaining allowed support set. Contradiction. The same argument applies when a particular root v in U was deleted first and the other vertices of U are then deleted in this order.

Consequently, if all smaller support-deletion ratios have modulus >=exp(-a_u) for positive constants a_u, then
```
|Xi(W-U)/Xi(W-v)| <= product_{u in (B union I) \ {v}} exp(a_u).   (1)
```
No amplification is charged to C. This is the new key that removes the extra log-log loss of the first-order polymer bound.

## 2. Three-type rooted exploration and nonvanishing

Give a popped boundary center u weight p_u, and a popped noncenter or interior center weight q_u=p_u exp(a_u). Define numerical queue factors
```
c_u=p_u,    i_u=q_u,    b_u=q_u P_u.
```
Suppose for every vertex c_u+i_u+b_u<=1. Starting at a root v in U, explore the graph of G-edges with at least one center endpoint, using the fixed-order queue procedure of the first-order proof. This graph is connected and every actual polymer has a unique history from v; types are assigned at discovery. The rules:
- C: all undiscovered G-neighbors are discovered, each of type C, I, or B.
- I: all undiscovered G-neighbors are discovered, each of type C or I.
- B: any subset of undiscovered G-neighbors is discovered, all of type C (a center adjacent to a noncenter is a boundary center).

As before, allow all formal histories obeying these rules, even if some ultimately violate their type assignments. Induct on the number of unpopped graph vertices. The sum of future weights from any state is bounded by the product of the queue factors for its pending vertices. At a C pop, its factor after summing possible assignments is at most p_u product_{w undiscovered neighbor}(c_w+i_w+b_w)<=c_u. At an I pop it is q_u product_w(c_w+i_w)<=i_u. At a B pop it is q_u product_w(1+c_w)<=b_u. The empty queue is the base case. This proof includes overlaps and cycles because the queue induction is on actual graph states, not hypothetical independent subtrees.

If root v is of type B or I, omit its exp(a_v) charge (as in (1)); equivalently the initial weight for its pop is p_v instead of q_v. The sum over all actual polymers containing v of
```
product_{u in U} p_u * product_{u in (B union I) \ {v}} exp(a_u)
```
is therefore at most
```
c_v + exp(-a_v)(i_v+b_v) = p_v(2+P_v).                          (2)
```
For a_v=log 2, condition (A) implies c_v+i_v+b_v=p_v(3+2P_v)<=1, and (2)<=1/2=1-exp(-a_v).

Now induct on |W|: Xi(empty)=1; the exact decomposition by the unique polymer containing v, if any, gives
```
Xi(W)/Xi(W-v) = 1 + sum_{S: v in U subset W} w(S) Xi(W-U)/Xi(W-v).
```
By induction the denominator is nonzero. Apply (1), (2) to get absolute distance from 1 at most p_v(2+P_v)<=1-exp(-a_v). Thus all ratios have modulus >=exp(-a_v)>0 and Xi(W) is nonzero. This proves the multivariate theorem and (B), including on the stated closed region.

Optional finite-degree optimization: if 0<p_v<1 and p_v(2-p_v)(2+P_v)<=1, choose exp(-a_v)=1-p_v(2+P_v)>0. Then p_v+q_v(1+P_v)<=1 is exactly the rearranged inequality p_v(2-p_v)(2+P_v)<=1, and the ratio criterion holds with equality. For p_v=0 use the limiting choice a_v=0 (all polymers containing v have zero weight and the ratio is one). This yields the stronger site-specific condition announced above.

## 3. Asymptotics of the upper bound

Let L=log D and r=r_D. Its defining left side increases strictly from zero to infinity. As D increases, r->0; for all sufficiently large D, 1/(2D)<r<2L/D (substitution into (B), or use (1+r)^D=exp(D log(1+r))). Thus D r^2=o(1). Since r(1+r)^D=1/2-2r=1/2+o(1), with y=D r we have
```
y+log y = L-log 2+o(1).
```
The bounds imply y>=1/2, y<=2L; the equation then gives y/L->1 and log y=log L+o(1). Hence
```
D r = L-log L-log 2+o(1).
```
As |z|<1+1/r, we obtain D/M(D)>=D r/(1+r)=L-log L-log 2+o(1).

## 4. Matching depth-two trees

For each D>=3 take the tree T_D with a root o and m hub neighbors, each hub carrying k=D-1 private leaves. Here m is the largest odd integer at most D, so m/D->1 and the maximum degree is exactly D. The tree has 1+mD vertices.

In the normalized multivariate inclusion-exclusion expression, interpret t=1/(1+z) as omitted-vertex weight and 1-t as included-vertex weight (a polynomial identity, valid also for complex or negative t). A hub is included with branch weight A=1-t (leaves unrestricted), or omitted with branch weight B=t(1-t)^k (all private leaves must be included). In either case the hub itself is dominated, since k>=1. The root is either included, with branch choices unrestricted, or omitted, in which case not all hubs may be omitted. Therefore
```
F_{T_D}(z)/(1+z)^(1+mD)
  = (1-t)(A+B)^m + t[(A+B)^m-B^m]
  = (A+B)^m - t B^m.                                           (3)
```
Set t=-s, s>0; put b=s(1+s)^(D-2). Then A=1+s, B=-A b. For 0<b<1 the ratio B/(A+B)=-b/(1-b). Since m is odd, the right side of (3) vanishes exactly when
```
s [b/(1-b)]^m = 1.                                             (4)
```
The left side strictly increases from zero to infinity as s increases from zero to the unique positive solution of b=1. Hence (4) has a unique solution s_D in that range and gives a genuine negative real domination root z_D=-1-1/s_D.

For large D, s_D<2L/D<1, since b(2L/D)>1. Equation (4) forces b>1/2 (as s_D<1). Since b(1/(2D))<1/2, also s_D>1/(2D). It follows that log(1/s_D)/m->0, and (4) gives b/(1-b)=exp(log(1/s_D)/m)->1, so b->1/2. Taking logarithms of b and using D s_D^2=o(1), we get
```
D s_D + log(D s_D)= L-log 2+o(1),
D s_D=L-log L-log 2+o(1).
```
Consequently D/|z_D|=D s_D/(1+s_D)=L-log L-log 2+o(1). Since M(D)>=|z_D|, this matches §3 and proves the main theorem. No density or limit interchange over graphs is required.

## 5. Scope

This supersedes the first-order asymptotic bound as an estimate for actual graph instances, while preserving the earlier all-restrictions [centered ratio theorem](centered-ratio-agent31.md). Omar, arXiv:2601.14494v1 §6 concrete question (1), asks the optimal uniform zero-free region at fixed maximum degree. This gives a sharp three-term asymptotic of its maximum root modulus and a nonuniform multivariate sufficient region. The exact finite-degree radii and full common complex region remain open. No original verified count increment. Scoped 2026-12-01 search located Omar's linear upper bound and the known star construction but no matching three-term result. Independent review and wider priority confirmation pending.

## 6. Stronger additive-o(1) precision

In fact the preceding upper and lower bounds determine the radius to vanishing **absolute** error:
```
M(D) = D/W(D/2) + 1/2 + O(1/log D),
```
where W is the positive real Lambert W function (W(x) exp(W(x))=x). The depth-two examples in §4 attain this formula to the same error.

Proof. Let u_D be the unique positive solution u(1+u)^D=1/2, and g(x)=log x+D log(1+x). Write r=r_D, u=u_D, s=s_D. All three are asymptotic to log D/D, by the logarithmic equations in §§3–4 and the identical argument for u. We have
```
g(u)=-log 2,
g(r)=-log 2+log(1-4r)=-log 2+O(log D/D),
g(s)=log b+2log(1+s)=-log 2+O(log D/D),
```
where b=1/(1+s^(1/m)) by (4), and log(1/s)/m=O(log D/D). On the interval joining any of r,u,s, the derivative g'(x)=1/x+D/(1+x)>=D/2 for all sufficiently large D. By the mean value theorem,
```
|r-u|+|s-u|=O(log D/D^2),
|1/r-1/u|+|1/s-1/u|=O(1/log D).
```
The sandwich 1+1/s<=M(D)<=1+1/r now yields M(D)=1+1/u+O(1/log D).

Let y=D u and t=W(D/2). Then y,t~log D and
```
y+log y=log(D/2)+y^2/(2D)+O(y^3/D^2),
t+log t=log(D/2).
```
Applying the mean value theorem to x+log x gives y-t=O((log D)^2/D) and, for xi between y,t,
```
D(y-t)/(yt)=[y/(2t)+O((log D)/D)]/(1+1/xi)
           =1/2+O(1/log D).
```
Thus 1/u=D/y=D/t-1/2+O(1/log D), completing the stronger assertion. This argument uses only elementary calculus and the defining positive solution of W, with all graph asymptotics bounded by the explicit finite-D sandwich.
