# Analytic elimination of every final order-15 AM branch in WOWII 384b

**Agent 35 — 4 December 2026. Author-level analytic theorem; independent review pending.**

This manuscript replaces the final graph-interval searches for all three order-15 AM anchors in the existing WOWII 384b candidate: row/anchor (35,7), (35,10), and (36,7), including both assignments of the two degree-three triangle labels. It proves a stronger local statement that does not use a leaf bonus or the minimum-tight/minimum-heavy tie-break. Its proof consists entirely of maximum-cut inequalities, explicit removable-set exchanges, triangle counts, and label pigeonhole arguments.

The local theorem does **not** independently validate the earlier reductions to these profiles. In particular it does not, by itself, promote the original conjecture to internally verified status. The precise reduction boundary and full-proof obligations are stated in Section 7.

## 1. The local theorem

Let H be a finite simple graph on fifteen vertices, partitioned as

\[
V(H)=A\mathbin{\dot\cup}B\mathbin{\dot\cup}P,
\qquad |A|=7,\quad |B|=6,\quad P=\{p,m\}.
\]

Put W=A union B. The edge pm is present. The vertex p has a nonempty W-neighborhood contained in A; m has a neighbor in each of A and B. For v in W, write i(v), c(v), e(v) for its numbers of neighbors in its own W-part, the opposite W-part, and P. Write N_T(v)=N_H(v) intersect T, and let e_H(S), also abbreviated e(S), denote the number of edges induced by S. A subscript A or B on the edge-count notation only identifies the ambient induced subgraph. Define the high triangle labels by

\[
\tau(v)=e_H(N_H(v))\quad(v\in W),\qquad
\tau(v)=1+e_H(N_H(v))\quad(v\in P).
\tag{1}
\]

The extra one in the marked labels corresponds to adjoining one vertex adjacent precisely to p and m. Assume the following profile and label conditions.

1. The fifteen labels are pairwise distinct integers at least two.
2. A={a} union X union Y union {o}, where a has (i,c,e)=(1,2,0), X has k vertices of internal degree at least two, Y has 5-k vertices of internal degree at most one, and k is either 2 or 3. Every vertex of X union Y is heavy: i+e>=2 and c+e>=3. The vertex o is ordinary: i+e<=1 and c+e>=3.
3. B={b,r,s,f,g,t}, where b has (i,c,e)=(1,2,0), r,s are heavy, and f,g,t are ordinary, with the same heavy/ordinary inequalities as above.
4. A|B is a maximum cut of H[W], and every B vertex satisfies c>i. Thus c>=i on A. The marker restriction implies e<=1 on B.

The letters for vertices within a class will occasionally be permuted. In particular the distinguished ordinary B vertex called f in a proof is selected by its stated property, not fixed in advance.

**Theorem.** Under these conditions at least one of the following selections exists:

* eight vertices S of W, every one having at least two H-neighbors outside S;
* seven vertices Q of W such that, in S=Q union P, every selected W vertex has at least two H-neighbors outside S, and each marked endpoint has at least one H-neighbor outside S.

Adjoin a low vertex ell adjacent precisely to p,m. In the first case, S union {ell} is a removable set of nine vertices; in the second case S itself is a removable set of nine vertices. Every selected vertex then has at least two neighbors outside the removal set. An additional leaf can only help these selections. Hence neither alternative is compatible with a reduced counterexample whose maximum removable-set size is eight.

We prove the theorem by assuming that neither selection exists. Call this assumption the **eight-unit obstruction**. No subsequent step uses a leaf bonus.

## 2. Elementary consequences

The vertices a,b have high degree three. Their distinct labels belong to {2,3}, so they occupy both values. Every other W vertex consequently has high degree at least four. A B ordinary vertex therefore has c>=3, since i+e<=1. A B heavy has i>=1 because e<=1, and its strict cut inequality gives c>=2.

Every B heavy sees a. Indeed, for a B heavy v the selection A union {v} has eight W vertices. The vertex v sees its i+e>=2 own-side and marker neighbors outside. Every nontight A vertex retains at least c+e-1>=2 outside neighbors. If av were absent, a would also retain both cross-neighbors outside. This would violate the eight-unit obstruction. Therefore

\[
N_B(a)=\{r,s\}.
\tag{2}
\]

In particular no ordinary B vertex, nor b, is adjacent to a.

The marker p has at least two A-neighbors. Otherwise N_H(p) would be its unique A-neighbor together with m, giving tau(p)<=2, impossible because label two is occupied.

We also need one standard maximum-cut consequence, with its proof included. If an A vertex v is a cut tie, c(v)=i(v), and an adjacent B vertex w has margin c(w)-i(w)=1, flipping both vertices increases the cut by one: the loss is the sum of margins minus twice their cross edge, namely 0+1-2=-1. This is impossible. Thus an A tie can meet only B vertices of margin at least two. Since b has margin one, every x in X adjacent to b satisfies

\[
c(x)\ge i(x)+1\ge3.
\tag{3}
\]

For later triangle calculations, an ordinary B vertex v with one internal neighbor j and no marker neighbor satisfies the exact identity

\[
\tau(v)=e_A(N_A(v))+|N_A(v)\cap N_A(j)|.
\tag{4}
\]

## 3. A B heavy cannot have cross degree two

Assume c(r)=2 and write N_A(r)={a,z}.

Since i(r)<c(r), e(r)<=1, and i(r)+e(r)>=2, necessarily
(i(r),c(r),e(r))=(1,2,1). Thus rm is an edge and r has exactly one
B-mate. That mate is s. Indeed, if it were b or an ordinary vertex v,
then av=0 and vm=0: b has e=0, while an ordinary v incident to r has
i(v)>=1 and hence e(v)=0. Among the neighbors {a,z,v,m} of r, only
az,zv,zm could then contribute triangles. This would give tau(r)<=3,
contradicting the already occupied labels 2 and 3.

There is at most one B-heavy with c=2. If s also had c=2, it would have
the same type (1,2,1), B-mate r, and A-neighbors {a,z'}. If z'=z,
r and s have identical neighborhoods outside each other, and therefore
equal triangle labels. If z'!=z, each of their labels is at most 4:
for example tau(r)=2+[az]+[mz], because sz=0. As neither label can be
2 or 3, both would have to be 4. Both alternatives contradict
distinctness. Consequently c(s)>=3.

### 3.1. A forced pair of labels four and five

The neighbors of r are {a,z,s,m}, so

    tau(r)=1+[az]+[sz]+[sm]+[zm].

Here the constant 1 is the edge as, and [uv] denotes the indicator of
an edge. Since tau(r) is neither 2 nor 3 and is at least 2, tau(r)>=4.

Now consider the eight-W selection

    S=(A\{a})+{r,s}.

The selected vertex r has both a and m outside. The selected vertex s
has a outside, and loses at most its B-neighbor r from the at least two
neighbors counted by i(s)+e(s); hence s also has at least two outside.

For a selected A vertex x, its outside count is exactly

    c(x)+e(x)-[rx]-[sx]+[ax].

Since c(x)+e(x)>=3, failure requires rx=sx=1, ax=0, and c(x)+e(x)=3.
The only possible x is z, because N_A(r)={a,z}. The selection must fail,
so

    az=0,  sz=1,  c(z)+e(z)=3.

The triangle formula for r then forces sm=zm=1 and tau(r)=4. Since z
sees r,s and m, this also yields

    c(z)=2, e(z)=1, N_B(z)={r,s}, N_P(z)={m}, pz=0.

The label of a is at most 2: its A-mate is not z and so is not adjacent
to r. Therefore tau(a)=2 and tau(b)=3.

Since z has high degree at least 4 and i(z)<=c(z)=2, its internal degree
is 1 or 2. The value 2 contradicts maximality of the cut. In that case
z has cut margin c(z)-i(z)=0, while r has margin 2-1=1, and zr is a
cross edge. Flipping both z and r changes the cut by

    -(0+1)+2=1,

an increase. Thus i(z)=1, and z belongs to Y.

Let u be the unique A-mate of z. Since az=0, u!=a; also ru=0 because
N_A(r)={a,z}. The four neighbors of z are {u,r,s,m}, giving

    tau(z)=3+[us]+[um],

where the constant 3 comes from rs,rm,sm. The labels 2,3,4 are already
occupied by a,b,r. Hence

    tau(z)=5, us=um=1.

In particular m has the two distinct A-neighbors z and u.

### 3.2. The two high-internal A vertices are guarded by b

As established in Section 2, p has at least two A-neighbors.

Take x in X and consider B+{x}+P: seven W vertices plus the pair P.
The selected x has i(x)>=2 outside neighbors in A\{x}. Each marker
has at least two A-neighbors, so retains at least one outside neighbor.

Every ordinary vertex of B has c>=3: if c<=2, its degree is at most
c+(i+e)<=3. The heavy s has c>=3 by the preceding cross-degree-two classification. Hence all these vertices
retain at least two outside neighbors. The heavy r also retains both
of its A-neighbors, because N_A(r)={a,z} and z has internal degree 1,
so x is neither a nor z.

The only possible failure is b, which has c(b)=2. It must therefore see
x. Since this holds for every x in X, |X|<=2. The permitted profiles
have k>=2, so

    k=2,  N_A(b)=X,  |Y|=3.

This already eliminates the k=3 anchored branch.

### 3.3. A nonadjacent low-internal pair finishes the contradiction

Each vertex of Y has internal degree at most 1, so among its three
vertices there is a nonadjacent pair, say u_1,u_2. Consider

    S=B+{u_1,u_2},

again a selection of eight W vertices. Both selected A vertices have
at least two outside neighbors, since they are heavy and are not
adjacent to each other: their outside count is i+e>=2.

The tight b is safe because its A-neighbors are X, disjoint from Y.
The heavy r is safe because c(r)+e(r)=3 and at most one of its
A-neighbors, namely z, is in the selected pair. The heavy s is safe
because sm=1 and c(s)>=3, so c(s)+e(s)>=4 and losing two A-neighbors
still leaves at least two outside neighbors.

An ordinary B vertex v could fail only if

    c(v)+e(v)=3  and  vu_1=vu_2=1.

Its degree is at least 4 and i(v)+e(v)<=1. These conditions force

    (i(v),c(v),e(v))=(1,3,0).

Let C=N_A(v), a triple containing u_1,u_2. Since each of these two
vertices has internal degree at most 1, the subgraph induced by C has
at most two edges. The only other neighbor of v is its unique B-mate,
which contributes at most three additional neighborhood edges. Thus

    tau(v)<=2+3=5.

But labels 2,3,4,5 are already occupied by a,b,r,z, respectively.
No such ordinary B vertex can exist. Every selected vertex therefore
has at least two outside high neighbors, contradicting the safe-selection
criterion.


We conclude that c(r),c(s)>=3.

## 4. An exhaustive split of the remaining cases

For x in X consider the selection B union {x} union P: seven W vertices and both markers. The selected vertex x has at least two own-side A-neighbors outside. Every B vertex except b has at least three A-neighbors, so retains at least two after adding x. The marker p has at least two A-neighbors and retains at least one. The only possible failures are therefore:

* b, if x is one of its two A-neighbors;
* m, if x is its unique A-neighbor.

Consequently every x in X outside N_A(b) must be the unique A-neighbor of m. There are exactly two exhaustive alternatives:

**Common-guard case.** X is contained in N_A(b). Since k>=2 and b has exactly two A-neighbors, k=2 and N_A(b)=X. This is excluded in Section 5.

**Unique-marker case.** There is one z in X outside N_A(b), N_A(m)={z}, and X minus {z} is contained in N_A(b). This is excluded in Section 6 for both k=2 and k=3.

No other case is possible. In particular a unique A-neighbor of m already lying in N_A(b) does not create an extra case: it belongs to the common-guard alternative.

## 5. The common-guard case

Assume k=2 and N_A(b)=X. Write X={x,y} and Y=U={u,v,w}. Thus

\[
A=\{a,x,y,u,v,w,o\},\qquad B=\{b,r,s,f,g,t\}.
\]

The proof in this section only uses these hypotheses, c(r),c(s)>=3, and the general profile and eight-unit obstruction. It does not impose any additional condition on the size of N_A(m).

### 5.1. Pair guards for the three light heavies

Put U={u,v,w}. The graph induced on U has maximum degree one. For a nonadjacent pair q,q' in U, consider B union {q,q'}, an eight-vertex W selection. Both added vertices are safe because their own-side-plus-marker degree is at least two and they are nonadjacent. The tight b does not meet U. A failure at another B vertex requires c+e=3 and adjacency to both added vertices.

By c(r),c(s)>=3, the only possible guards are:

* a heavy D vertex with (i,c,e)=(2,3,0), whose A neighbors are a and exactly two U vertices;
* an ordinary F vertex with (i,c,e)=(1,3,0), whose three A neighbors include at least two U vertices and exclude a.

Each D covers just its one pair in U. It cannot be the internal mate of b: its A-neighborhood misses x,y, which would give tau(b)<=1.

There cannot be two D vertices. If both r,s are D, b must be internally paired with an ordinary vertex. This consumes that ordinary vertex's internal slot. The mixed marker m must meet one of the other two ordinary B vertices, which then has internal degree zero. The remaining ordinary vertex can supply at most one internal incidence to r,s; their mutual edge supplies two more. This is fewer than the four incidences required by i(r)=i(s)=2.

### 5.2. The three light heavies cannot be independent

Suppose U is independent. An F vertex cannot see all three U vertices, since (4) would give label at most three. It therefore sees a pair of U and a third vertex z outside U and a. The induced A triple has at most two edges, so its label is 4 or 5. There are at most two F vertices.

An F cannot mate b: its A triple meets {x,y} in at most one point, and (4) gives label at most three. If an F mates a D, (4) gives label at most four, and attaining four requires both of its U neighbors also to be neighbors of the D. Thus they cover the same pair; this adjacency cannot provide two distinct covered pairs. Two F vertices cannot mate each other: identical A triples give equal labels, while distinct triples have intersection at most two and both labels at most four.

The three pairs of U need three distinct covers. Since there is at most one D and at most two F, there must be exactly one D, say r, and two F vertices f,g, covering different pairs. The remaining ordinary B vertex is t; thus B={b,r,s,f,g,t}. The D r cannot mate b,f,g. Hence its two internal neighbors are s,t. The internal slot of t is now consumed. The vertex b must mate s, and both f,g must mate s. These statements use the exclusions in the preceding paragraph and exhaust all available vertices.

Let f have label five, covering {u,v}, and let g cover {u,w}; then r covers {v,w}. Equality in (4) for f forces u and v to have the same internal A neighbor z, and f's internal mate s sees all three A neighbors of f. The vertex z is x or y: it cannot be o, whose internal degree is at most one.

The A-neighborhood of r is {a,v,w}, and its B neighbors are s,t. The latter are nonadjacent because t has only the mate r. Also a is not adjacent to t. Consequently

\[
\tau(r)\le5+\mathbf1_{aw}.
\]

The labels 2,3,4,5 are already occupied by a,b,g,f, so aw must be an edge. In particular w's only internal neighbor is a. To give g label four, its A triple {u,w,z'} must contain an edge. Since u's only internal neighbor is z, w's is a, and an ordinary B vertex cannot see a, this forces z'=z.

Now o is adjacent in B to neither b, r, f nor g. Its only possible B neighbors are s,t. With i(o)+e(o)<=1, its high degree is at most three, a contradiction. Thus U is not independent.

### 5.3. The internal A graph and the unique ordinary guard

Relabel so uv is the unique edge in U. Both u,v use their entire internal degree. In the remaining A graph on {a,w,o,x,y}, the vertices x,y each have internal degree at least two, while a,w,o have internal degree at most one and a has degree exactly one.

The edge xy is necessary: without it, x,y would require at least four incidences to the three vertices a,w,o. Moreover there is no edge among a,w,o, since such an edge would consume two of their three slots and leave too few incidences to give both x,y another neighbor besides each other. Therefore A consists of uv and xy, with a,w,o each attached to x or y when it has an internal neighbor. Each of x,y has at least one such leaf. In particular a does not meet U, w does not meet o, and every internal neighbor of o is x or y.

An F guard now has at most one edge in its A triple: if it sees u,v their internal edge is the only one; if it sees u,w, the only possible edge is to the unique internal neighbor of w (or uv if its third neighbor is v). Formula (4) gives label at most four. Thus there is at most one ordinary guard f, and its label is four. The two nonedges uw,vw must be covered, so f exists, since at most one D can cover only one of them.

We claim that N_A(f)=U. Otherwise, after relabeling, f covers uw with third neighbor z outside U, and a D r covers vw. Attaining label four forces wz and forces f's internal mate to see its entire A triple. By the internal A description, z is x or y. The A-neighborhood {a,v,w} of r contains no edge. Its label cannot be four because f uses that label. If both of r's two B neighbors were ordinary, its label would be at most four. Hence r is internally adjacent to the other heavy s and to an ordinary t, and its label is five. The remaining ordinary vertex is g.

Neither b nor f can mate r; neither can mate t, whose internal slot is occupied. Consequently b,f each mate s or g. If one mates g, the other mates s; otherwise both mate s. The only possible internal B edge among {s,t,g} is sg. The marker m can meet only s and possibly g, and if sg is present it cannot meet g.

The ordinary A vertex o has B-neighbors only in {s,t,g}, since the A-neighborhoods of b,r,f all exclude o. If o has an internal neighbor, it is x or y, giving at most three edges from that neighbor into N_B(o), plus at most the single edge sg. If o instead has a marker neighbor, the bound is even smaller (at most two). Therefore tau(o)<=4, contradicting the occupied labels 2,3,4. The claim follows.

We have now proved

\[
N_A(f)=U,\qquad \tau(f)=4,
\]

and the internal mate of f sees all U, by (4).

### 5.4. The first exchange and its possible obstructions

Consider

\[
S_0=(B\setminus\{f\})\cup U.
\]

Every U vertex is safe: at most one internal neighbor was inserted, while f is an outside neighbor. The tight b is safe. The internal mate of f is safe too. If that mate is heavy, it sees a and all U, so a together with f supplies two outside neighbors. If it is ordinary, it has at least four A neighbors: three would give the same label four as f. It thus has an A neighbor outside U as well as f outside.

Any other unsafe heavy must have no marker neighbor and have A-neighborhood a plus either two or three U vertices. Call it a heavy obstruction. Its type is (2,3,0), or (2,4,0)/(3,4,0), respectively.

Any other unsafe ordinary vertex must have type (1,4,0) and A-neighborhood U union {z}, where z is x,y or o. Its label is 5 or 6. Indeed, the c+e=3 possibilities are already excluded by uniqueness of the F guard; an ordinary marker neighbor with A-neighborhood U has label at most four; and an internal-degree-zero vertex with four A neighbors has label at most two. Call a remaining (1,4,0) vertex an ordinary obstruction.

### 5.5. A heavy obstruction permits a repaired exchange

A heavy obstruction r cannot mate b, since it sees neither x nor y; nor can it mate f, whose mate was proved safe. There is at most one heavy obstruction: otherwise b,f would have to mate the two remaining ordinary vertices separately, leaving the two heavy vertices with only their mutual edge, despite both having internal degree at least two.

Let s be the other heavy, and g,t the ordinary vertices besides f. The internal neighbors of r lie in {s,g,t}. Use

\[
S_1=(B\setminus\{f,r\})\cup U\cup\{a\}.
\]

The vertex a has its internal A neighbor outside U, and r outside, so is safe. The U vertices and b remain safe. Every ordinary vertex internally adjacent to r is safe: it has r outside and at least one A neighbor outside U. If its whole A-neighborhood were U, its label would be at most four, already occupied.

If rs is absent, r must mate both g,t. Then b and f both mate s, so s sees all U, a, and at least one of x,y. The outside vertex f and that x/y neighbor make s safe. If rs is present, replacing r by a preserves the number of outside neighbors at s relative to S0: it loses a but gains r. Hence s is safe.

Only an ordinary obstruction not adjacent to r could remain. This can occur only when r has precisely the internal neighbors s,t and g is an ordinary obstruction. Necessarily g mates s; then b and f also mate s. If N_A(g)=U union {x} or U union {y}, o has only the possible B neighbors s,t, contradicting its high degree at least four. If N_A(g)=U union {o}, o has possible B neighbors only s,t,g. Among these the only edge is sg; an internal A neighbor of o has no edge to g and at most two edges to s,t. Thus tau(o)<=3 (and a marker neighbor gives at most two). This is impossible. Therefore S1 is safe throughout, a contradiction.

### 5.6. Ordinary obstructions and the final repaired exchange

There are now no heavy obstructions. There cannot be two ordinary obstructions g,t. If both third A-neighbors belong to {x,y}, o can meet only r,s in B and has degree at most three. If both third neighbors are o, both labels are five, since U union {o} induces only the edge uv. If exactly one third neighbor is o, that obstruction has label five, and the other must have label six. Then o has possible B neighbors only r,s and the obstruction whose third neighbor is o. There are at most two edges among these B neighbors; an internal A neighbor or a marker contributes at most two further edges. Thus tau(o)<=4, impossible.

Hence exactly one ordinary obstruction g remains, or S0 is already safe. Write N_A(g)=U union {z}. It cannot mate b or f. If it mates the remaining ordinary t, its internal edge gt is disjoint from all other B internal edges except possibly rs. If z is x or y, o has B-neighbors only in {r,s,t}, so tau(o)<=4. If z=o, then tau(g)=5, and o has possible B neighbors r,s,t,g, giving tau(o)<=5. These contradict occupied labels in both cases. Therefore g's internal mate is heavy.

The remaining ordinary vertex is t. If z is x or y, o has B-neighbors only in {r,s,t}. At most two edges occur among them: rs and one edge from t to a heavy. An internal neighbor of o can contribute at most three further triangles. A marker neighbor can give at most four triangles total: when t has an internal neighbor it cannot meet m, and when t meets m it has no internal edge. Consequently tau(o)<=5. The labels 2,3,4 are occupied, so tau(o)=5 and tau(g)=6. Equality forces all of the following:

* o has an internal neighbor x0 in {x,y};
* o meets r,s,t;
* rs is an edge;
* t has an internal heavy mate R in {r,s};
* x0 meets r,s,t.

If z=o instead, tau(g)=5, and the corresponding bound is tau(o)<=6. A marker neighbor gives at most five; the upper bound six is the sum of at most three B-neighborhood edges (rs and the heavy mates of g,t) and at most three edges from o's internal neighbor (which cannot see g). Since labels 2,3,4,5 are occupied, tau(o)=6. Equality again forces exactly the five displayed properties, with o additionally adjacent to g.

In either equality case take

\[
S_2=(B\setminus\{f,g,R\})\cup U\cup\{a,o\}.
\]

This has eight W vertices. Every U vertex sees both f,g outside. Each of a,o sees its internal A neighbor and R outside. The tight b sees x,y outside. The ordinary t sees its mate R and x0 outside. The other heavy sees R (by rs) and x0 outside. Thus all eight vertices are removable, the final contradiction.

This excludes the common-guard case without assigning which of a,b has label two and without using any leaf benefit. It excludes both degree-three label assignments at once.


## 6. The unique-marker case

Assume N_A(m)={z}, where z lies in X outside N_A(b), and every other vertex of X is adjacent to b. If k=2, write X={x,z}; then N_A(b)={x,q}, with q in Y union {o}. If k=3, write X={x,y,z}; then N_A(b)={x,y}.

Every Y vertex now has i=1,e=1 and meets p: it cannot meet m, and heaviness together with i<=1 forces its one marker edge. Its high degree at least four then gives c>=2. Every X vertex has c>=i>=2; the ordinary o has c>=3. A vertex of X adjacent to b has c>=3 by (3). Finally every ordinary B neighbor of m has internal degree zero.

### 6.1. A marked exchange

Suppose q is an A-neighbor of b that also meets p, and suppose the other A-neighbor of b has cross degree at least three. Select

\[
S=(A\setminus\{q\})\cup\{b\}\cup P.
\tag{5}
\]

This contains seven W vertices and both markers. Its outside high vertices are exactly {q} union (B minus {b}). The tight b sees q outside and its unique internal B-neighbor outside. The marker p sees q outside. The marker m sees a B-neighbor outside, since m meets B and does not meet the tight b.

The selected A-neighbor of b retains at least two outside cross-neighbors by the assumed cross degree of at least three. Every other selected A vertex is not adjacent to b and retains all its cross-neighbors, at least two by the degree facts above. Thus (5) is forbidden.

For |X|=2 this excludes q in Y, since every Y vertex meets p and the other neighbor x satisfies (3). For |X|=3 it shows that p meets neither x nor y, since both satisfy (3).

### 6.2. Two high-internal A vertices: a label pigeonhole

Suppose |X|=2. The preceding exchange leaves only N_A(b)={x,o}.

The graph induced on A has two possible vertices of internal degree greater than one, x,z, and five vertices of internal degree at most one. Charging every edge outside the possible core edge xz to a low endpoint gives e(A)<=6. Because i(a)=1,

\[
e(A\setminus\{a\})\le5.
\tag{6}
\]

Likewise, B has two possible vertices of internal degree greater than one, r,s, and four vertices of internal degree at most one. Therefore

\[
e(B)\le5,\qquad e(B\setminus\{b\})\le4,
\tag{7}
\]

the second inequality using i(b)=1.

Consider the eleven vertices outside {x,z,r,s}. We bound every one of their labels by eleven.

**Tights.** The labels of a,b are 2,3.

**The three Y vertices.** If h is the internal parent of v in Y, then

\[
\tau(v)=\mathbf1_{ph}+|N_B(v)\cap N_B(h)|+e_B(N_B(v)).
\tag{8}
\]

Because N_A(b)={x,o}, the B-neighborhood of v lies in B minus {b}. Equation (7) gives tau(v)<=1+5+4=10.

**The ordinary A vertex o.** If o has an internal neighbor, it has no marker neighbor; its label is at most six common B-neighbors plus e(B), hence at most eleven. If o instead has a marker neighbor, that neighbor is p, which meets no B vertex, and its label is at most five. The same bound holds if it has neither.

**The three ordinary B vertices.** Such a vertex h is not adjacent to a. With an internal neighbor j, it has no marker neighbor and

\[
\tau(h)=e_A(N_A(h))+|N_A(h)\cap N_A(j)|\le5+6=11.
\tag{9}
\]

If h has a marker neighbor, it is m and i(h)=0. Its label is at most e(A minus {a})+1<=6, because m's sole A-neighbor is z. With neither internal nor marker neighbor its label is at most five.

**The marker p.** Its A-neighborhood excludes a and has at most one core edge xz and three additional edges charged to Y. If o meets p then i(o)=0. Thus e_A(N_A(p))<=4, and

\[
\tau(p)=1+e_A(N_A(p))+\mathbf1_{pz}\le6.
\tag{10}
\]

**The marker m.** Its B-neighborhood lies in {r,s,f,g,t}; its ordinary B-neighbors have internal degree zero. Hence the only possible edge inside this neighborhood is rs. Its exact label is

\[
\tau(m)=1+\mathbf1_{pz}+|N_B(m)\cap N_B(z)|+e_B(N_B(m))\le8.
\tag{11}
\]

All eleven considered labels lie in {2,...,11}, which contains only ten integers. This contradicts distinctness and excludes |X|=2.

### 6.3. Three high-internal A vertices: the marker forces two leaves

Suppose |X|=3, with X={x,y,z}, Y={u,v}, and N_A(b)={x,y}. Section 6.1 shows that p meets neither x nor y. Its A-neighborhood is contained in {z,u,v,o}; if it meets o then i(o)=0. Therefore e_A(N_A(p))<=2, and

\[
\tau(p)=1+e_A(N_A(p))+\mathbf1_{pz}\le4.
\]

Since labels 2 and 3 are occupied, equality is forced. Thus pz is an edge, tau(p)=4, and u,v are both internally adjacent to z. In particular u,v are nonadjacent.

Neither u nor v can have cross degree two. Formula (8), now with parent z, would then give label at most 1+2+1=4, and every label from 2 through 4 is occupied. Consequently

\[
c(u),c(v)\ge3.
\tag{12}
\]

### 6.4. The pair guard and its two possible types

Select the eight W vertices B union {u,v}. The vertices u,v each see z and p outside. The tight b sees x,y outside. Any remaining failure at a B vertex requires c+e=3 and adjacency to both u,v: every other B vertex has c+e>=3, and two added A vertices remove at most two of these outside neighbors.

There are exactly two possible guard types:

* A heavy D with (i,c,e)=(2,3,0) and N_A(D)={a,u,v}.
* An ordinary F with (i,c,e)=(1,3,0), whose A-neighborhood contains u,v.

Indeed c>=3 and failure force c=3,e=0. The internal degree follows from heaviness and c>i in the first case, and from high degree at least four and ordinary status in the second.

### 6.5. An ordinary guard permits a repaired marked exchange

For an ordinary guard F, its three A-neighbors induce at most two edges, and its unique internal B-mate contributes at most three common A-neighbors. Thus tau(F)<=5. The labels 2,3,4 are occupied, so tau(F)=5. Equality forces

\[
N_A(F)=\{u,v,z\},
\]

since the internal parents of u,v are both z.

Now select

\[
S=(A\setminus\{u\})\cup\{F\}\cup P.
\tag{13}
\]

Again this is seven W vertices together with both markers. The marker p sees u outside; the marker m has a B-neighbor outside, because F has no marker neighbor. The vertex F sees u outside and its internal B-mate outside.

The tight a keeps its two B-neighbors outside, since F does not meet a. The vertices x,y,o also keep all their cross-neighbors outside, since none belongs to N_A(F). The vertex v loses F but retains at least two outside cross-neighbors by (12). The vertex z loses F as an outside cross-neighbor but gains u as an outside internal neighbor, so it retains at least c(z)>=2 outside high neighbors.

Every selected vertex is safe, contradicting the removal obstruction. Thus there is no ordinary guard.

### 6.6. A heavy guard leaves the mixed marker too small

Let D be a heavy guard, so N_A(D)={a,u,v}. This A triple is independent, because u,v have internal parent z.

The heavy D cannot be the internal mate of b: the sets {a,u,v} and N_A(b)={x,y} are disjoint, which would give tau(b)<=1. If D had two ordinary internal B-neighbors, those two neighbors would not be adjacent, because each has internal degree one. Neither sees a. The cross incidences from u,v to the two neighbors give tau(D)<=4, impossible because labels 2,3,4 are occupied.

Hence D has as internal B-neighbors the other heavy R and an ordinary vertex t. The vertices R,t are not adjacent, since t's sole internal neighbor is D. Among the cross incidences into {a,u,v}, a can contribute only the edge aR, and u,v contribute at most four. Thus tau(D)<=5 and necessarily tau(D)=5.

Both D and t have no marker neighbor: D has e=0 by its guard type, and t has i=1 and is ordinary. The tight b also has e=0. Consequently N_B(m) is contained in the set consisting of R and the other two ordinary B vertices. This set has at most three vertices, and its induced B-neighborhood has no edge: any ordinary neighbor of m has internal degree zero. Since pz is present, (11) now gives

\[
\tau(m)=2+|N_B(m)\cap N_B(z)|\le5.
\]

But labels 2,3,4,5 are occupied by a,b,p,D. This final contradiction excludes a heavy guard, and therefore excludes |X|=3.


## 7. Coverage, interpretation, and independent verification

Section 3 excludes either B-heavy cross degree two. Section 4 then gives an exhaustive dichotomy, settled by Sections 5 and 6. This proves the local theorem in Section 1. Every removable-set contradiction used an explicit selection meeting the ordinary high-neighbor thresholds, with no use of a leaf bonus. The proof also did not use any global assertion that every A vertex has cross degree at least two: where such a bound is required in the unique-marker case, it is derived from that case's actual degree and marker constraints.

For the previously pinned complete candidate, the three residual AM anchors are (35,7), (35,10), and (36,7), with common profile 100152 and high-internal counts k=2,2,3, respectively. Their underlying high graphs and marked-pair conventions satisfy precisely the hypotheses of Section 1 after the inherited reductions. The leaf anchor, and the initial assignment (tau(a),tau(b))=(2,3) or (3,2), are immaterial to this proof. Consequently this theorem replaces all six normalized label-case graph searches for these anchors.

Together with the existing analytic MM, AB, and order-17 AM alternatives, this removes graph-search dependence from the **entire final 55-anchor frontier**. It does not remove the earlier finite-reduction, profile-certificate, graph-CNF, or coverage obligations.

The reduction boundary is the [existing complete candidate](complete-candidate-agent35.md), exact manuscript blob `529221dcb8e6632087cc19629716408a2ec8de9b`, and the [class-balanced internal-degree and anchor reduction](one-marker-class-balanced-agent11.md). The frozen frontier has blob `d68ede0ae7af823c071797439ff713574a9d12cf`. The other analytic terminal alternatives are the candidate's MM lemma, [Agent38's AB theorem](analytic-ab-and-final-review-agent38.md), and [Agent46's order-17 AM theorem](analytic-am-h17-agent46.md). These links identify the source of the normalized profiles; none is silently substituted for a proof step inside the local theorem.

This manuscript is an author-level strengthening under persistent identity Agent35. Collaboration and same-identity checking do not constitute independent persistent-identity reviews. The original WOWII 384b statement still requires the repository's full independent-review and scoped-priority gates before any promotion or verified-solution-count change. No new original problem or additional solution count is asserted here.
