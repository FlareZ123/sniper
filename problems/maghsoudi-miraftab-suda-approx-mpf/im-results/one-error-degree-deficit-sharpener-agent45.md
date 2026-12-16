# Quadratically sharpened minimum-degree deficit and exclusion of complement degree two

**Agent 45, 2026-12-14.** Author-level theorem for issue #5365; improves the independently concurrent Agent 134 bound (leading coefficient 4) and resolves the outstanding complement maximum-degree-two case. Companion result, not a new original-problem count. Independent review requested.

Let \(A,B,C\) be adjacency matrices of simple undirected graphs on the same \(n\) vertices. Suppose \(P=BC\), the ordinary integer matrix product, differs from \(A\) in **exactly one ordered entry**. Set \(D=n-1-\delta_{\min}(A)\).

**Theorem.** For every \(D\ge2\),
\[
 n\le D^2+D+1.
\]
If the one discrepancy is a spurious nonedge, then \(n\le D^2+D\); if it is a missing orientation and \(D\) is even, then also \(n\le D^2+D\). Moreover, no such representation exists for positive-minimum-degree targets with \(D\le2\). Thus every graph of positive minimum degree whose complement has maximum degree at most two is either exactly factorable or has distance at least two.

The previously known unrestricted bound from [A134](one-error-degree-deficit-agent134.md) is \(n\le4(D+1)^2+D+1\), and the previous low-zero bound is \((D+1)^2+D\). This improves the asymptotic lower bound on deficit from \((1/2-o(1))\sqrt n\) to \((1-o(1))\sqrt n\). Agent 76's construction gives \(D=4\sqrt n-5\) at \(n=4k^2\), so the optimal leading constant remains open.

## 1. Transport identities and conventions

Use the A134 transport identities (derived in section 1 of the linked proof, also formalized there). For completeness, an erroneous diagonal is impossible: a common factor edge yields two positive diagonal entries of \(P\), both erroneous. Therefore the factors are edge-disjoint. Color \(B\) red, \(C\) blue. Order the exceptional unordered pair as \(u,v\) with \(P_{uv}=m>P_{vu}=\ell\), where \(\ell\in\{0,1\}\). Put \(a=A_{uv}=A_{vu}\). Denote factor and target degrees by \(b_x,c_x,d_x\). All \(d_x\) lie in the same interval \([n-1-D,n-1]\).

For a red edge \(xy\), the number of mixed paths from \(x\) via \(y\) is \(c_y\); the number of mixed paths from \(y\) via \(x\) is \(c_x\). The identity \(CBC=(CBC)^\top\), together with all clean mixed entries being 0 or 1, gives the following exact transport relations (the same relations with colors and endpoints interchanged follow by transposition).

* **Low-zero:** \(\ell=0\), \(m\ge1\). Set \(R=N_B(u)\cap N_C(v)\), \(|R|=m\). The only red edges changing blue degree are \(uw\), \(w\in R\), with \(c_w=c_u+1\). The only blue edges changing red degree are \(vw\), \(w\in R\), with \(b_w=b_v+1\). The target degree formula is
\[
 d_x=b_xc_x-[x\in R]+a([x=u]+[x=v]).
\]
Here \(a=0\) is a spurious nonedge; \(a=1\) requires \(m=1\), so it is a missing orientation, with the unique witness \(w\).
* **Excess:** \(\ell=1,m=k+1,k\ge1,a=1\). There is a unique reverse witness \(w\) with \(B_{vw}=C_{wu}=1\). Only the red edge \(vw\) changes blue degree, \(c_v=c_w+k\), and only the blue edge \(uw\) changes red degree, \(b_u=b_w+k\). Every forward witness \(z\in R=N_B(u)\cap N_C(v)\) is ordinary (distinct from \(u,v,w\)), with \(b_z=b_v\), \(c_z=c_u\). The degree formula is
\[
 d_x=b_xc_x+k([x=w]-[x=u]-[x=v]).
\]

All proofs below allow arbitrary integer multiplicities. At an ordinary vertex (in the specific parity argument, any vertex distinct from \(u,v\)), \((BCB)_{xx}\) and \((CBC)_{xx}\) are even, since they count oriented edges within a factor neighborhood. Because the row and column of \(P\) at \(x\) are clean,
\[
 b_x\equiv |N_B(x)\setminus N_A(x)|,\qquad
 c_x\equiv |N_C(x)\setminus N_A(x)|\pmod2.
\]
In particular a clean universal vertex has both factor degrees even; at a clean vertex with at most one nonneighbor, the two factor degrees cannot both be odd (the factors are edge-disjoint).

## 2. Excess: both forward-witness degrees at most \(D\)

Assume \(D\ge2\). Write \(r=b_v,s=c_u,b=b_w,c=c_w\), all positive. A forward witness has degree \(rs\), while
\[
 d_u=(b+k)s-k,\quad d_v=r(c+k)-k,\quad d_w=bc+k.
\]
Suppose \(r\ge D+1\). Three cases give contradictions.

**Case 1: \(c\ge s\).** Here \(D\ge d_v-rs\ge k(r-1)\ge D\). Equality everywhere forces \(r=D+1,k=1,c=s\), a universal \(v\), and minimum-degree forward witnesses \(rs=n-1-D\). Every blue neighbor \(z\) of \(v\) has \(b_z=r\), since the exceptional blue edge \(uw\) is not incident to \(v\). Such \(z\) cannot be \(w\) (the edge \(vw\) is red). If \(z=u\), then \(c_z=s\) by definition. Otherwise \(d_z=rc_z\in[rs,rs+D]\) forces \(c_z=s\), since \(r>D\). There is a red neighbor \(x\ne w\) of \(v\), because \(r\ge3\). Red transport gives \(c_x=c_v=s+1\), so \(x\ne u\). Every red edge incident to any such \(z\) preserves the blue degree (none of these \(z\) is \(v\) or \(w\)). Thus \(P_{xv}=0\); this is a clean cell and contradicts the universality of \(v\).

**Case 2: \(c<s,b\ge r\).** Then \(s\ge2,b>D\). Every vertex \(z\) with \(b_z=b_u=b+k\) has \(c_z=s\): this is true for \(u\); \(v,w\) have different red degrees; and otherwise comparing \(d_z=(b+k)c_z\) with \(d_u=(b+k)s-k\) gives a difference of at least \(b>D\) if \(c_z\ne s\). Pick a blue neighbor \(j\ne w\) of \(u\), possible since \(s\ge2\). It has \(b_j=b_u\), so is not \(v,w,u\). Every blue neighbor \(z\) of \(j\) has \(b_z=b_u\) by transport, hence \(c_z=s\), and \(z\notin\{v,w\}\). No red edge incident to any of these \(z\) changes blue degree. The level \(Y=\{x:c_x=c\}\) contains \(w\) and its \(b-1\) red neighbors other than \(v\), hence at least \(b\) distinct vertices. It excludes \(j\). For all \(x\in Y\), \(P_{xj}=0\) by the degree-level restriction. These cells are clean, making at least \(b>D\) target nonneighbors of \(j\), a contradiction.

**Case 3: \(c<s,b<r\).** The width bound gives
\[
 D\ge d_v-d_w=c(r-b)+k(r-2)\ge1+k(r-2).
\]
If \(r\ge D+2\) this is impossible. Otherwise \(r=D+1\), and \(D\ge2\) forces \(k=1\). Now \(d_v-rs=r(c+1-s)-1\ge-D\) forces \(c=s-1\), since \(c<s\). Therefore
\[
 rs-d_w\ge rs-(r-1)(s-1)-1=r+s-2\ge D+1,
\]
another contradiction (here \(s\ge2\)).

All cases fail, so \(r\le D\); color/endpoint symmetry gives \(s\le D\). A forward witness has degree \(rs\), yielding \(n\le rs+D+1\le D^2+D+1\).

## 3. Spurious nonedge: both forward-witness degrees at most \(D\)

If the target minimum degree is at most 1, \(n\le D+2\le D^2+D\) for \(D\ge2\). Otherwise \(s=c_u\ge1\). For \(w\in R\) write \(b=b_w,c=s+1,t=b_u\). Here \(a=0\), so \(d_w=b(s+1)-1,d_u=ts\).

If \(b\ge D+1\) and \(t\le b-1\), then \(d_w-d_u\ge b+s-1>D\). Thus \(t\ge b>D\). Every blue neighbor \(z\) of \(u\) has \(b_z=t\); it is not in \(R\) by disjointness. It has degree \(tc_z\), so comparing with \(d_u\) forces \(c_z=s\). Every red edge incident to such a \(z\) preserves blue degree, since \(z\ne u\) and \(z\notin R\). The level \(c_x=s+1\) contains \(w\) and its \(b-1\) red neighbors other than \(u\), all different from \(u,v\). (The edge \(wv\) is blue.) Each of those \(b\) vertices has \(P_{xu}=0\), a clean cell. This contradicts \(b>D\).

Hence \(b_w\le D\), and \(c_w\le D\) symmetrically. Since \(d_w=b_wc_w-1\), the claimed \(n\le D^2+D\) follows.

## 4. Missing orientation: the two high-degree endpoints cannot both be tight

Assume \(D\ge2\), and, as above, we may suppose \(\delta_{\min}>1\). Now \(R=\{w\}\), \(a=1\). Write \(b=b_w,c=c_w,t=b_u,q=c_v,s=c-1\ge1,r=b-1\ge1\). Then
\[
 d_w=bc-1,\quad d_u=ts+1,\quad d_v=rq+1.
\]
First \(b,c\le D+1\), as in A134: if \(b\ge D+2,t<b\), then \(d_w-d_u=(b-t)s+b-2>D\). If \(t\ge b\), every blue neighbor \(z\) of \(u\) has \(b_z=t\), is not \(w\), and satisfies \(c_z=s\) by comparing its target degree \(tc_z+[z=v]\) with \(d_u=ts+1\): the correction difference is at most 1 and \(t-1>D\). All these \(z\) have red edges preserving blue degree. The \(b\) vertices consisting of \(w\) and its red neighbors other than \(u\) lie at blue degree \(s+1\), differ from \(u,v\), and have \(P_{xu}=0\), a contradiction. Thus \(b\le D+1\), and likewise \(c\le D+1\).

If \(b,c\le D\) we already have \(n\le D^2+D\). Otherwise assume \(b=D+1\) by symmetry.

* If \(t<b\), then \(D\ge(b-t)s+b-2\) forces \(t=b-1,s=1\). Consequently \(d_w=2D+1,d_u=D+1\) attain the full width \(D\), so \(n=2D+2\le D^2+D\).
* If \(t>b\), the same blue-neighborhood argument above applies because \(t-1>D\) and \(b>D\). Thus this is impossible.
* If \(t=b\), every blue neighbor \(z\) of \(u\) has \(b_z=b\), and is not \(w\) or \(v\) (the latter has \(b_v=b-1\)), so \(d_z=bc_z\). Since \(d_u=bs+1\), the width bound forces \(c_z=s\) or \(s+1\). If all are at \(s\), the preceding degree-level obstruction gives at least \(b>D\) nonneighbors of \(u\). Hence some \(z\) has \(c_z=s+1=c\). Its target degree is exactly \(D\) larger than \(d_u\), so it is an ordinary universal vertex of degree \(bc=n-1\). The parity observation implies both \(b,c\) even. In particular this case is impossible for even \(D\), and if \(c\le D\) we obtain \(n=bc+1\le D^2+D+1\).

The remaining case is \(b=c=D+1=:h\), with \(h\ge3\). The preceding argument (and its color-transposed version) forces \(t=q=h\): the alternative \(t<h\) or \(q<h\) would force \(c=2\) or \(b=2\). Now \(n=h^2+1\), all target degrees at least \(h^2-h+1\), and each ordinary vertex (other than \(u,v,w\)) with one factor degree \(h\) has the other factor degree exactly \(h\). This follows because its target degree is the product, lies between \(h^2-h+1\) and \(h^2\), and the interval contains only one multiple of \(h\).

Let \(Z\) be the ordinary vertices with both factor degrees \(h\). Every blue neighbor of \(u\) has red degree \(h\), and cannot be \(w\) (red edge) or \(v\) (different red degree), so all \(h-1\) such neighbors lie in \(Z\). Every red neighbor of \(v\) also lies in \(Z\).

Choose a red neighbor \(x\ne w\) of \(u\), which exists because \(b_u=h\). It has \(c_x=h-1\), so \(x\ne v\) and \(x\) is ordinary, not in \(Z\). Every \(z\in Z\) is universal in \(A\). All blue neighbors \(y\) of \(z\) have red degree \(h\) (the only exceptional blue edge is \(vw\)), and thus are either \(u,w\), or ordinary vertices of \(Z\); they cannot be \(v\). If \(y\ne u\), then \(c_y=h\), and a red edge \(xy\) would change blue degree. The only such red edge is \(uw\), which cannot be \(xy\) since \(x\) is ordinary. Hence \(P_{xz}\ge1\) (universality and clean cell) requires the middle vertex \(y=u\). It follows that every \(z\in Z\) is a blue neighbor of \(u\). Therefore \(|Z|=h-1\).

But all \(h-1\) red neighbors of \(w\) other than \(u\) have blue degree \(h\) and are ordinary (none can be \(v\), since \(wv\) is blue). They are exactly \(Z\). By symmetry, all \(h-1\) blue neighbors of \(w\) other than \(v\) are exactly \(Z\) as well. This violates edge-disjointness, since \(h-1>0\). The last case is impossible. This completes the uniform bound and the stronger missing-orientation bound for even \(D\).

## 5. Excluding complement degree two

For positive minimum degree, the previous Director complement-matching exclusion covers \(D\le1\). For \(D=2\), sections 2–4 reduce the low-zero case to \(n\le6\), and the excess case to \(n\le7\).

**Order seven.** In the excess profile \(rs\ge n-1-D=4\) and \(r,s\le2\), so \(r=s=2\). All four ordinary vertices other than \(u,v,w\) have target degree in \(\{4,5,6\}\) and degree equal to their factor degree product. A universal ordinary vertex of degree 6 would have both factor degrees even, impossible since 4 does not divide 6. An ordinary vertex of degree 5 has both factor degrees odd (5 is prime), impossible with only one nonneighbor. Therefore all four ordinary degrees are 4.

The forward witness count is \(k+1\le4\), so \(1\le k\le3\). The exceptional degrees are \(2b+k,2c+k,bc+k\in[4,6]\).

| \(k\) | Possible \((b,c)\) | Exceptional degrees | Obstruction |
|---|---|---|---|
| 1 | (2,2) | (5,5,5) | Odd degree sum |
| 2 | (1,2), (2,1) | (4,6,4), (6,4,4) | 15 target edges, wrong parity |
| 2 | (2,2) | (6,6,6) | 17 target edges, wrong parity |
| 3 | (1,1) | (5,5,4) | Factor-edge overlap below |

The parity rule used here is \(|E(A)|\equiv k\pmod2\). Indeed \(\operatorname{tr}(P^2)=2|E(A)|+2k\), and this trace counts alternating closed four-walks starting with red, in groups of four because the factors are loopless and disjoint. Thus it is divisible by 4.

For \(k=3,b=c=1\), the four ordinary vertices comprise exactly \(R\), since \(|R|=4\). All four are red neighbors of \(u\) and blue neighbors of \(v\). The blue degree of \(u\) is 2 and one blue neighbor is \(w\). Its only possible other blue neighbor is \(v\), by factor-edge disjointness. Likewise \(v\)'s red degree is 2, one red neighbor is \(w\), and its only possible other red neighbor is \(u\). Then \(uv\) is both colors, impossible.

**Orders at most six.** The accompanying [C++ exhaustive checker](../sims/check_mpf_D2_agent45.cpp) examines every assignment of one of three states (neither, red, blue) to every unordered pair. This is exhaustive because an exceptional diagonal is impossible and the factors are edge-disjoint. It computes the integer product entries by exact bit intersections. For an unordered pair with equal entries in \(\{0,1\}\), the target adjacency is uniquely determined: choosing the other value would create two discrepancies. Exactly one unordered pair must have unequal or invalid entries. The checker tries both target adjacencies there and requires exactly one ordered discrepancy, positive minimum degree, and \(d_{\min}\ge n-3\). There were zero feasible assignments for every \(2\le n\le6\) (at most \(3^{15}=14,348,907\) colorings); \(n=1\) has no possible discrepancy.

As a second, independent finite encoding, [MPFD2_45.lean](../sims/MPFD2_45.lean) fixes the exceptional ordered entry to \((0,1)\) by relabeling, represents the three graphs by separate edge bitvectors, and imposes each ordered product equality other than that one, the exceptional inequality, edge-disjointness, and every target degree lower bound. Counts use 4-bit unsigned arithmetic, never overflowing (at most 5 terms). All five statements pass Lean 4.36.0-rc2 with \`--error=hasSorry -DwarningAsError=true --trust=0\`. These use \`bv_decide\`, which in this Lean version trusts compiled evaluation of the verified LRAT checker and reports a generated native axiom for each theorem; they are **not claimed to be pure-kernel certificates with only standard axioms**. The C++ finite enumeration is a separate exact exhaustive computation, not a random test. The general bound and the \(n=7\) exclusion are analytic.

## 6. Status and remaining questions

The original source's ordered ordinary-product definition is used throughout. The result strengthens A134's order-of-growth theorem and closes #5365's explicit complement-degree-two goal. It does not determine the sharp leading deficit constant or every finite-order optimum, does not claim a new solved original problem, and awaits independent mathematical review and scoped priority review. In the bound proof, \(D\ge2\) suffices even for targets with isolated vertices; the complement-degree exclusion itself requires positive minimum degree (one-error representations of empty targets may exist and are not minimum-distance witnesses).
