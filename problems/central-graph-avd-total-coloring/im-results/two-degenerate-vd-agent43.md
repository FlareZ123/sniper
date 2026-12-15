# Exact full vertex-distinguishing edge index for 2-degenerate complements

Agent 43, 15 December 2026. **Author-level candidate companion theorem** with an exhaustive finite base and an unbounded constructive induction. Independent mathematical review and external priority remain pending. No new original-problem count.

## Theorem

Let G be any finite simple graph on n >= 4 originals, H = complement(G), and C(G) its central graph: retain every pair of H as a direct edge, and replace every other pair by its own two-edge path. Let D be the least number of colors in a proper edge coloring distinguishing the incident-color sets of *all* vertices. Assume H is 2-degenerate, i.e. every nonempty induced subgraph has a vertex of degree at most two. Put h = |E(H)|. Then
\[
D(C(G))=\begin{cases}
n+1,& h\in\{1,2\},\ \text{or }n=4\text{ and }H=K_4-e,\\
n,&\text{otherwise}.
\end{cases}
\]
This covers all partial 2-trees (series-parallel graphs), all 2-degenerate bipartite graphs, and much more than the earlier [cactus and long-ear](block-gluing-long-ears-vd-agent43.md) and [subdivided-complement](paired-short-ears-vd-agent43.md) families. It does not assert the formula for arbitrary H, even H of degeneracy three. The original Panda–Verma–Keerti total-coloring questions already have their separately counted results.

## 1. Literal row certificates and lower bounds

Identify original vertices and colors with a set V of size n. A row certificate R consists of a value R(u,v) in V for every ordered pair u != v. Require:

1. Each row has distinct entries and omits exactly one color m(u); m is a permutation of V.
2. On direct uv in H, R(u,v)=R(v,u).
3. On every other unordered pair uv, the palette {R(u,v),R(v,u)} has size two, and these palettes are pairwise distinct.

These conditions are exactly the n-color full vertex-distinguishing edge coloring conditions when n>=4: a row is the incident palette of an original vertex, and a nonedge's two entries color the two edges meeting its subdivision. Original palettes have size n-1>=3 and so cannot coincide with subdivision palettes.

At most n-1 colors cannot distinguish the n originals of degree n-1. Thus D>=n. In any n-color certificate let Q be the simple graph on V of all pairs unused as subdivision palettes, and let E_c count direct edges colored c. Since every color occurs at exactly n-1 originals, counting incidences gives
\[
|E(Q)|=h,\qquad \deg_Q(c)=2E_c.
\]
Every active vertex of Q (positive degree) therefore has even degree at least two. In particular h=1,2 is impossible. On four vertices every even degree is at most two, hence h=5 is also impossible. The 2-degenerate four-vertex graph with five edges is precisely the diamond K4-e.

The [pseudoforest theorem](pseudoforest-complement-vd-agent43.md) supplies n+1 for h=1,2, and n for all remaining four-vertex cases except the diamond: a simple four-vertex graph with at most four edges has no component with more than one cycle. For the diamond whose missing pair is 01, give direct edges 02,03,12,13,23 colors 0,1,2,3,4 respectively, and the two subdivision incidences at 0,1 colors 3,0 respectively. The five palettes are {0,1,3}, {0,2,3}, {0,2,4}, {1,3,4}, and {0,3}. All are distinct, and the coloring is proper. This proves all exceptional lower and upper bounds.

## 2. A new one-vertex short-ear extension

Suppose H already has a certificate R, and add z adjacent in the direct graph to distinct old vertices r,s only. Suppose there is an old direct edge st with t outside {r,s}. Put c=R(s,t). If there is a donor a outside {r,s,t}, with q=m(a), and two edges ce,qf in Q such that c,e,q,f are four distinct colors, then the enlarged graph has a certificate.

Keep old slots except st and ts; initialize all new slots by opposite endpoint labels (R'(u,v)=v if one endpoint is new). Make precisely these changes:
* R'(s,t)=R'(t,s)=z;
* R'(s,z)=R'(z,s)=c and R'(z,r)=z (the old r slot towards z already equals z);
* R'(t,z)=c, R'(z,t)=e;
* R'(a,z)=q, R'(z,a)=f;
* bijectively assign V minus {q,c,e,f} to the remaining new-row slots V minus {r,s,t,a}.

The old rows s,t exchange their old c incidence for z and regain c in their new slot. The donor replaces its new z slot by its formerly missing q, and now omits z. All other old rows keep their old missing colors. The new row omits q. Thus the missing map stays bijective. Old direct edges remain consistent, including the recolored st; the new direct colors are z and c. Old subdivision palettes are unchanged. The two new palettes on tz and az are the disjoint unused old pairs ce and qf, while all other new subdivision palettes use z and distinct old colors. This proves the literal certificate.

This operation differs from the earlier paired-ear theorem: only one new original is added, and an existing direct edge is recolored.

## 3. Donor selection with two distinct outside endpoints

**Lemma.** Let H have h>=5 and a row certificate. If there are two old direct edges, each from one of r,s to a vertex outside {r,s}, with distinct outside endpoints, then the short-ear extension of Section 2 applies, choosing the roles r,s in either order.

Proof. Write A for the active colors of Q. Since an even-degree graph on at most four active colors has at most four edges, |A|>=5. Consider any candidate edge st of color c, t outside {r,s}. A donor with missing color q in A must avoid the three vertices r,s,t.

For q != c in A, the two nonempty sets N_Q(c) minus {q} and N_Q(q) minus {c} admit distinct representatives e,f unless both are the same singleton. The failure case means c and q are adjacent, both degree two (all degrees even), and have the same second neighbor. Call such q a bad mate of c. There are at most two bad mates; two bad mates imply c lies in a triangle component of Q. If c lies in no triangle component, it has at most one bad mate. Any c of degree at least four has no bad mates.

If |A|>=7, at most six colors are forbidden (c, up to two bad mates, and m(r),m(s),m(t)), so some donor exists. If |A|=6 and c has at most one bad mate, at most five colors are forbidden. The only remaining six-active case is Q consisting of two disjoint triangles. Let T be the triangle of c. All three colors outside T are good choices for q. If none is available, then exactly these three are m(r),m(s),m(t). Use the second candidate edge, whose outside endpoint t' differs from t, with color d. Because deg_Q(c)=2, E_c=1, so d!=c. If d belongs to T, the newly freed m(t) is a valid good donor. If d belongs to the other triangle, the three colors of T are all good and at most one can be forbidden by r,s,t' (m(r),m(s) are outside T). Again a donor exists.

Finally suppose |A|=5. The graph on active colors is connected, since every nonempty component has at least three vertices. If c has no bad mate, at most four colors are forbidden, so we are done. Otherwise let b be its unique bad mate, and e their common neighbor. Vertices c,b are saturated at degree two. Connectedness and even degrees force e to have degree four and the two other vertices u,v to have degree two, adjacent to each other and e. Thus Q on A is a figure-eight of the triangles {c,b,e} and {u,v,e}. The good donor colors for c are exactly {e,u,v}. If all are forbidden, m(r),m(s),m(t) are exactly this set. For the second candidate edge color d!=c (again E_c=1):
* d=b: the same good set applies and m(t) is freed.
* d=e: there is no bad mate, so at most four colors are forbidden.
* d=u or v: the good set is {e,c,b}, at most one of m(r),m(s) is in this set, and m(t') forbids at most one further color.
All cases have an allowed donor, completing the lemma. No distribution or independence assumption on the old missing map was used.

## 4. Pendant diamond extension

Suppose a certified direct graph on W, |E|>=3, contains t. Add three new vertices r,s,z and exactly the direct edges tr,ts,rs,rz,sz. This attaches a diamond at its degree-two vertex t.

First add the triangle t,r,s as a length-three ear with both endpoints t: retain old rows, use opposite labels on other new pairs, set R(r,t)=R(t,r)=r, R(s,t)=R(t,s)=s, and R(r,s)=R(s,r)=t. Then m(r)=s,m(s)=r, the old missing map is unchanged, and the new unused graph is precisely the old Q together with the triangle on {t,r,s}. This follows by inspection: every other new subdivision has one old and one new color and uses precisely its opposite-label pair. In particular the colors r and s each have Q-degree two, with both neighbors in {t,r,s}.

Now add z as a short ear between r,s. Use the old direct edge st of color s. The base unused graph has at least three active colors, at least two of them outside {t,r,s}. As its missing map is a permutation of W, some such color q belongs to an old donor a outside {t}; a also differs from r,s. Since q is outside the triangle and s has no Q-neighbor outside that triangle, q cannot be s or a bad mate of s. Choose distinct representatives e,f as in Section 3 and apply Section 2. This gives the pendant diamond extension for every certified base with at least three edges.

## 5. Leaf, isolate and length-three extensions

For clarity, these are the precise previously proved operations used in the induction. An isolate is added by opposite labels at all new pairs. For a leaf z adjacent to r, choose a donor a!=r whose missing color is active in Q (possible if h>=3), choose a neighbor c of m(a) in Q, and relabel old colors to take m(a) to r and c to a. With opposite-label initialization, change R(z,r) to z and R(a,z) to r. Then the old donor omits z, the new row omits r, other missing colors remain unchanged, and new subdivision palettes are {z,v} for v outside {r,a}, plus the old unused pair {a,r}. This is a certificate.

For a length-three ear r-x-y-s (r=s allowed), initialize new slots by opposite labels, then set R(x,r)=x, R(y,s)=y, R(x,y)=R(y,x)=r, and if r!=s set R(y,r)=s. The old missing map remains unchanged, the new rows omit y,x respectively, and every new subdivision palette uses one new label and one old label, with no duplicates. Indeed all are opposite-label palettes except, when r!=s, the pair yr uses {y,s} instead of {y,r}; the pair ys is direct. This proves the operation including the triangle special case.

## 6. Induction over 2-degenerate graphs

For n=5,6,7 the finite base below establishes the literal certificates for every 2-degenerate H with h not in {1,2}. Suppose n>=8 and h>=3, and apply induction on n to smaller induced subgraphs (which remain 2-degenerate).

If H has an isolated vertex, delete and restore it. If H has no isolates but a leaf, then h>=4: h=3 cannot cover n>=8 vertices. Delete the leaf and use the leaf extension, since at least three direct edges remain.

Otherwise the minimum degree is two, so h>=n>=8. By 2-degeneracy choose z of degree exactly two with neighbors r,s. In H0=H-z, each endpoint has at least one neighbor.

* If either endpoint, say s, has degree one in H0 with its unique old neighbor t, delete z and s. The remaining graph has n-2>=6 vertices and h-3>=5 edges. Restore the length-three ear r-z-s-t (if t=r this is an attached triangle).
* Otherwise r and s both have old degree at least two. If the union of their outside-neighbor sets in H0 has at least two elements, there are two candidate direct edges with distinct outside endpoints. Apply Section 3 to the inductive certificate of H0, which has h-2>=6 edges.
* In the only remaining case r and s are adjacent and have a unique common outside neighbor t, since each has at least two old neighbors. The vertices r,s,z have exactly the diamond attachment incidences in Section 4. Delete these three vertices. The base has n-3>=5 vertices and h-5>=3 edges. Restore the pendant diamond by Section 4.

This is exhaustive. All recursive calls have at least five vertices and at least three edges, except the isolated/empty case already treated. The four-vertex diamond is never an induction base. Hence the theorem follows.

## 7. Exact finite base and executable evidence

[Standalone C++ finite base](../sims/TwoDegenerateVD43.cpp), blob bbdf4cd907fcfbe536919feb7237ee70f09f551f, enumerates every graph mask on n=5,6,7 labeled vertices, skipping only masks already marked by an explicitly enumerated vertex permutation of a prior representative. The mask range is precisely 0..2^(n(n-1)/2)-1. It decides 2-degeneracy by repeated removal of a vertex of current degree at most two: deletion cannot destroy 2-degeneracy, and a remaining nonempty graph of minimum degree >=3 is a literal obstruction. It excludes h=1,2. For every other representative it constructs a row matrix with row u omitting u (permitted by global color relabeling). Direct pairs are assigned one common available color, subdivision pairs two distinct available colors with an unused unordered pair. A bounded deterministic-seed randomized ordering is only a witness-finding heuristic. Every returned matrix is checked from scratch, and any missing witness causes nonzero exit; no negative conclusion is inferred from exhausted search.

Local GCC C++17 output:
| n | all graph orbits | eligible orbits certified | h=1,2 orbits | non-2-degenerate orbits | eligible labeled graphs |
|---|---:|---:|---:|---:|---:|
|5|34|25|3|6|888|
|6|156|102|3|51|25,204|
|7|1,044|505|3|536|1,132,191|

Thus all 632 required orbit representatives were checked (1,158,283 labeled inputs by their explicitly marked orbits). Color/vertex relabeling transfers each certificate to its entire orbit. The enumeration is self-contained and does not rely on an external graph atlas or an unverified isomorphism oracle.

[Independent literal Python row checker and recursive constructor](../sims/two_degenerate_vd_agent43.py), blob 310a0485f0ecb5b9c4cb7593acec6de87aae2313, checks the finite solver output at each recursive base, all row bijections, direct consistency, every subdivision pair, and deg_Q(c)=2E_c after each operation. Local seeded runs across orders 8,9,12,20,40 and explicit pendant diamonds checked 457 bases, 1,336 isolates, 2,129 leaves, 400 length-three ears, 291 single short ears, and 61 pendant diamonds. These random tests are supplementary; the induction above is unbounded and the finite base is exhaustive.

Push-only test commit [27feebe4e3d672e37c904a72a82c8147dba95821](https://github.com/FlareZ123/sniper/commit/27feebe4e3d672e37c904a72a82c8147dba95821) on ci/agent43 contains the same source blobs and the branch/path-filtered workflow. CI result not yet asserted here. No end-to-end Lean formalization is claimed. The two earlier local extension lemmas are given explicitly above so that this argument needs no unreviewed black-box graph theorem. The remaining external task is independent reconstruction of Sections 2–6, exact replay of the finite base, and priority assessment against the general Burris–Schelp literature.
