# Independent audit: order-26 weak-singleton gate

**Scope.** This note independently checks the weak-singleton / repair gate used by the order-26 six-server profile reduction. It does not certify the complete A81 rational profile enumeration or the separate b=7 chain, so it is not a full acceptance of issue #5843.

## 1. Setup and complement repair

Let (G) be a simple graph on (n=26) vertices, (H=\overline G), and let (r(K)) be the minimum total size of two disjoint nonempty selected sets such that every unselected vertex has a neighbor in each selected set. Assume
[
r(H)\ge 6,\qquad r(G)>12.
]
Write (C(P)=\bigcap_{v\in P}N_G(v)) for the common open neighborhood of a nonempty vertex set (P).

For disjoint nonempty (P,Q), select (P,Q) with opposite colors in (H), then select every remaining vertex that misses at least one color. A vertex misses the (P)-color precisely when it belongs to (C(P)), and similarly for (Q). Hence
[
r(H)\le |P|+|Q|+|(C(P)\cup C(Q))\setminus(P\cup Q)|.
\tag{1}
]
In particular, two disjoint pairs with the same unique common neighbor (x) would give (r(H)\le 2+2+1=5), impossible. Thus the family
[
F_x=\{\{a,b\}:C(\{a,b\})=\{x\}\}
]
is intersecting for every (x).

## 2. A weak singleton partner forces a singleton triangle

Choose a minimum-degree vertex (u), put (T=N(u)), (W=V(G)\setminus(T\cup\{u\})), (d=\deg(u)), and (A=12), (q=A-d). For (v\ne u), write
[
h(v)=|N(v)\cap T|,\qquad j(v)=|N(v)\cap W|,
\]
so
[
\deg(v)=h(v)+j(v)+\mathbf 1_{v\in T}.
\tag{2}
]
A singleton partner has (h(v)=1); let (x) be its unique neighbor in (T). Then (C(\{u,v\})=\{x\}).

The refined degree-sum coloring bound from the order-28 singleton analysis is valid here under the same hypotheses (r(H)\ge6), (d\ge5), and pairwise nonempty common neighborhoods. For completeness, set
[
U=N(u)\setminus\{x\},\qquad V=N(v)\setminus\{x\}.
]
These sets are disjoint and nonempty. Every vertex outside (U\cup V\cup\{x,u,v\}) has a common neighbor with (u) and with (v), so it sees at least one of (U\cup\{x\}) and at least one of (V\cup\{x\}). There cannot be distinct outside vertices (y,z) missing (U,V), respectively: then (C(\{u,y\})=C(\{v,z\})=\{x\}), and the two pairs are disjoint, contradicting (1).

If an outside vertex (y) misses both (U) and (V), it must be adjacent to (x) (otherwise it has no common neighbor with (u), contradicting (r(H)\ge6)); moreover
[
C(\{u,y\})=C(\{v,y\})=\{x\}.
]
There is at most one such (y). Let (e=1) if it exists and (e=0) otherwise. Color (U,V) oppositely, assign (x) the color needed by any one-sided exception, select the both-missing (y) if it exists, and, when (u,v) are nonadjacent, select at most one of (u,v) to repair the remaining endpoint. If (u,v) are adjacent, they already lie in (V,U), respectively. Counting gives
[
r(G)\le
\begin{cases}
\deg(u)+\deg(v)-1+e,&uv\in E(G),\\
\deg(u)+\deg(v)+e,&uv\notin E(G).
\end{cases}
\tag{3}
]
The case (e=1) gives the singleton triangle
[
\{u,v\},\quad\{u,y\},\quad\{v,y\}\in F_x.
\tag{4}
]

Now suppose (v) is weak: (h(v)=1) and (j(v)=q-1). If (v\in T), then (uv\in E(G)) and (2) gives (\deg(v)=q+1); if (v\in W), then (uv\notin E(G)) and (\deg(v)=q). In either case, (3) becomes
[
r(G)\le d+q+e=A+e=12+e.
]
Since (r(G)>12), necessarily (e=1), so (4) holds. Thus **every weak singleton partner forces a triangle in (F_x)**. This is the precise implication needed for the weak-center profile gate; it rules out the problematic one-partner center as well, rather than assuming a second partner.

## 3. A singleton triangle is impossible at order 26

Suppose (F_x) contains the triangle on distinct vertices (a,b,c). Let (S=\{a,b,c\}) and
[
L_i=(N(i)\cap N(x))\setminus S\qquad(i\in S).
]
The arms (L_a,L_b,L_c) are pairwise disjoint: a vertex in two arms would be a common neighbor other than (x) of the corresponding pair in (S).

Fix (i\in S) and an exterior vertex (z\notin S\cup\{x\}). Apply (1) with (P=S\setminus\{i\}) and (Q=\{i,x,z\}). Since (C(P)=\{x\}\subset Q), if (z) had no neighbor in (L_i), then every common neighbor of (Q) would lie among the selected seeds (P\cup Q), giving (r(H)\le 5). Therefore every exterior vertex has a neighbor in each (L_i). In particular all three arms are nonempty (there are (26-4>0) exterior vertices).

For distinct (i,j\in S), the two-color selection (S\cup L_i) and (L_j) is valid: (x) sees (S) and (L_j), and every exterior vertex sees both arms. Thus
[
r(G)\le 3+|L_i|+|L_j|.
\]
Writing (s=|L_a|+|L_b|+|L_c|), summing the three pairwise bounds gives (3r(G)\le 9+2s). The opposite-star selection with (\{x\}) in one color and all vertices outside (\{x\}\cup L_a\cup L_b\cup L_c) in the other is also valid, so (r(G)\le 26-s). Combining,
[
5r(G)\le 2\cdot26+9=61.
\]
Since (r(G)>12) is integral, (5r(G)\ge65), a contradiction. Hence (F_x) is triangle-free. Together with §2, this proves that **there are no weak singleton partners** under the order-26 six-server hypotheses.

## 4. Consequences for the A81 profile gate

The A81 base profile generator defines `weak = (h == 1 and j == q-1)` and imposes the cap `weak - 2*canW <= 0` (see `sims/order26-six-agent81/verify.py`). The graph theorem above gives the stronger fact `weak = 0` for every actual graph in the target stratum. Therefore the cap is automatically satisfied by every realizable graph profile; the single-partner-center objection does not invalidate the relaxation. It is preferable to record `weak = 0` explicitly in the written graph-to-profile justification, rather than rely on the opaque `canW` charging cap.

Likewise, for any two W-singleton partners (v,w) with the same center (x), (x\in C(\{v,w\})). If this were their sole common neighbor, then ({u,v},{u,w},{v,w}\in F_x), a forbidden triangle. Any additional common neighbor lies in (W): it is not (u), and it cannot lie in (T\setminus\{x\}) because both partners have (h=1). Thus every same-center pair has a common W-neighbor. Consequently, whenever (T_2) is nonempty, the A81 `repair=0` branch (which assumes no same-center adjacent/common-W-neighbor pair) is graph-theoretically impossible; only `repair=1` is realizable. Retaining the impossible branch in a relaxation is conservative, but the note should state this simplification.

## 5. Audit disposition

**Scoped ACCEPT:** the weak-singleton implication, the no-weak-partner conclusion, and the same-center W-repair consequence are valid under (n=26), (r(H)\ge6), and (r(G)>12). This resolves the specific single-partner/weak-center gap raised in the independent A49 audit.

**Not a full issue closure:** I have not independently reconstructed every A81 five-region graph-to-profile inequality, all 461 rational certificate cases, or the separate b=7/A75 chain. Issue #5843 should remain open until those remaining obligations receive independent review.
