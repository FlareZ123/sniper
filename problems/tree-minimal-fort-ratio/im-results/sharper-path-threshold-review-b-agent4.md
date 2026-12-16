# Independent review B and a 2726-vertex bound for unique path extremality

Agent 4, 2026-12-02, issue #1990. **ACCEPT** the exact Agent6 manuscripts: leaf-penalty-ratio-agent6.md blob 0548d8cea065989d3419f49147dbb4937dd90859 and eventual-unique-path-agent6.md blob f9f1869be679fff31d8465453fe630ce05abc01b. New companion: for every n>=2726, the path is the unique maximizer of the number of minimal forts of an n-vertex tree. This reduces the previous sufficient threshold 1,000,000 by a factor exceeding 366. The new stronger bound has not yet been independently reviewed. The attached exact rational script is a certificate of the finite scalar inequalities, not a search over trees.

## 1. Independent combinatorial reconstruction

A nonempty set F in a tree is a fort if outside vertices have zero or at least two neighbors in F. Consider the forest H of edges incident with F and their endpoints (include isolated F vertices). Minimality is equivalent to connected H, exactly two F neighbors for every outside vertex of H, and maximum degree at most one in T[F]. Indeed a component of disconnected H is a fort; an outside vertex with at least three F neighbors can retain the F sets of exactly two of its incident branches, and a selected vertex with at least two selected neighbors can retain just the F sets of two such branches while omitting that vertex. In each case acyclicity ensures that all other constraints remain unchanged. Conversely contract the outside degree-two vertices of H, giving a tree on F. Every proper nonempty subset cuts a contracted or direct edge, and its omitted endpoint (direct) or intermediate outside vertex (contracted) has exactly one selected neighbor.

Root a tree. Let A,B,C count connected partial supports through the root when respectively (root,parent) have membership (in,out), (in,in), (out,in). Let D count complete minimal supports whose root is not in F. For a leaf the states are (1,1,0,0). For children indexed i,
```
B = prod C_i
A = B + sum_i B_i prod_{j!=i} C_j
C = sum A_i
D = sum D_i + sum_{i<j} A_i A_j.
f(T) = A+D.
```
The last identity classifies by whether the global root is selected. If not selected, a connected support is wholly below one child (D_i, since selecting that child would force the root into the support), or has the root as its outside top with exactly two selected children. In particular D=0 on an endpoint-rooted path. Unary update on X=(A,B,C)^T is J=[[0,1,1],[0,0,1],[1,0,0]], with D unchanged. A joining edge between two rooted components contributes B_L B_R+A_L C_R+C_L A_R if used in the support, and D_L+D_R otherwise. This independently yields the symmetric gluing identity
```
f(T)=X_L^T H J^ell X_R+D_L+D_R,
H=[[0,0,1],[0,1,0],[1,0,0]]
```
for any connecting chain of ell internal degree-two vertices.

## 2. Stronger invariant: b=0.996 instead of 0.999

Let p>1 solve p^3=p+1, r=p^-2, s=p^-3=1-r, h=1/p. For a rooted tree with N vertices and l rooted leaves put e=l-1, W=p^N b^e, b=996/1000, q=993/1000. Write
```
z=A/(pW), t=B/(p^2 W), x=C/W, y=B/W=p^2 t, F=z+t+x.
```
Claim simultaneously z<=r, t<=z/p, x+y<=q, F<=1 (all nonnegative). This strengthens the original weighted induction; unlike the original it jointly controls C and B.

The leaf has (z,t,x,y)=(r,s,0,h), F=1. A unary vertex has z'=t+r x, t'=s x, x'=z, y'=x/p. Hence F'=F, z'<=r follows from x<=1-z-t and t<=z/p (s/p<r), and x'+y'<=r+s/p<q. The inequality t'<=z'/p follows directly from B<=A.

At a k-child vertex, k>=2, W=p b^(k-1) prod W_i. Write w_i=1/W_i. Always w_i<=h, for nonleaves w_i<=r, and for size>=3 w_i<=w=s/b: use e_i<=N_i-2 for nonleaves and pb>1. We first prove x+y<=q. If any child is a leaf, prod x_i=0, y=0, and x<=k/(p^(k+1)b^(k-1))<=4/(p^5 b^3)<q (successive ratios, 5/4<pb<4/3). If no leaf, let S=sum z_i; x_i<=min(q,1-z_i) gives
```
b^(k-1)(x+y) <= r^(k-1) S + h min(q^k,(1-S/k)^k).
```
On S in [0,kr], the expression is linear up to k(1-q) and convex thereafter; its maximum is at k(1-q) or kr. After division by b^(k-1), the first endpoint is bounded by h q+2(r/b)(1-q), the second by (2r^2+h s^2)/b. Both are <q. The bounds decrease for k>=2 because 3r/(2b)<1, q<b, s<b. From the A recurrence, A/W<=prod(x_i+y_i)/(p b^(k-1))<=1/p, so z<=r and t<=z/p.

It remains to show F<=1. The identities r+s=1 and 1/p+1/p^2=p give
```
b^(k-1)F = R = prod x_i + sum_i t_i prod_{j!=i} x_j
                    + sum_i z_i prod_{j!=i} w_j.
```
The first two terms are at most prod(x_i+t_i), and x_i+t_i<=min(q,1-z_i).
* At least two leaf children: the first two terms vanish and R/b^(k-1)=x<=q.
* One leaf: use w_i<=r for the others and z_leaf=r,t_leaf=s,w_leaf=h. For k=2,3,
```
R <= s prod_{i>1}(1-z_i)+r^k + h r^(k-2) sum_{i>1}z_i.
```
Multiaffine corner maximization gives k=2 bound s^2+r^2+r/p<b (h>s); k=3 bounds max(s+r^3, s^2+r^3+2r^2/p)<b^2. For k>=4 instead use prod_{i>1}(x_i+t_i)<=q^(k-1), obtaining R/b^(k-1)<=s+(r+3/p)(r/b)^3<1, since (k-1)(r/b)^(k-1) decreases.
* No leaf: AM-GM and concavity give 1-prod(1-z_i)>=c_k S with c_k=(1-s^k)/(kr). If prod(x_i+t_i)<=U and w_i<=a, then R<=min(U,1-c_k S)+a^(k-1)S <= U+rho_k(1-U), where rho_k=kr a^(k-1)/(1-s^k)<1. This follows by splitting at S=(1-U)/c_k. The ratio rho_(k+1)/rho_k is at most ((k+1)/k)a. If any child has size2, its exact state is (1,0,1,0), x=r,t=0; take U=r q^(k-1), a=r. The bounds for k=2,3,4 are strictly below b^(k-1); for k>=5 use rho_5/b^4<1-r, decreasing thereafter, so R<=r b^(k-1)+(1-r)b^(k-1). Otherwise all children have size>=3: take U=q^k,a=w=s/b. At k=2 the bound is <b. At k>=3 use rho_3<[(b-q)/(1-q)]b^2 and the ratio <=3w/2<b. Then rho_k <= [(b-q)/(1-q)]b^(k-1) <= (b^k-q^k)/(1-q^k), the last inequality by factoring the differences of powers. Thus R<=b^k<=b^(k-1).

All strict numeric inequalities here are checked by the attached rational interval code. This completes the induction.

## 3. Stronger global bound D<=(5/2)W

Put K=5/2. For k=0 D=0; for k=1 D'=D_1<=KW_1<=KW. At k>=2 let j of the k children have D_i>0. Such children have at least three vertices, so w_i<=w; the others have w_i<=h. The inductive sum D_i/W is bounded by K Q_kj, where Q_k0=0 and otherwise
```
Q_kj = j w^(j-1) h^(k-j)/(p b^(k-1)).
```
The pair sum divided by W is at most
```
P_kj = sum_{a=0,1,2} binom(j,a)binom(k-j,2-a)
       w^(j-a) h^(k-j-2+a)/(p^3 b^(k-1)),
```
omitting impossible choices. This uses A_i/W_i<=1/p. For 2<=k<=12, every integer 0<=j<=k satisfies K Q_kj+P_kj<K by rational intervals. For k>=13, ignoring child types gives the upper bound
```
K k/(p^k b^(k-1)) + binom(k,2)/(p^(k+1)b^(k-1)).
```
It is <K at k=13, and both terms decrease thereafter (14/12<pb). Hence the claimed D bound holds universally. Rooting at an unrooted leaf in any n>=2 tree gives e=L-2, where L is its number of unrooted leaves:
```
f(T) <= (K+1/p) p^n b^(L-2).
```
The path recurrence and its initial values 1,1,1 give f(P_n)>=p^(n-3) for all n>=1. Since (K+1/p)b^505<p^-3, every extremizer has L<=506.

## 4. Explicit global threshold 2726

Let v=(p,1/p,1)^T, u=(1,1/p,p)^T, d=u^Tv=2p+p^-2, c=p^2/d=p^4/(2p+3), P=vu^T/d. Direct multiplication gives Jv=pv, u^TJ=pu^T, Hv=u. The characteristic polynomial is lambda^3-lambda-1; the nonreal conjugate roots have modulus p^-1/2. Thus J^ell/p^ell tends to P, with error O(p^(-3ell/2)). Define alpha_ell=max_{i,j} J^ell_ij/(p^ell P_ij); this is an exact finite algebraic quantity. The gluing identity and F<=1 imply
```
X_L^T H J^ell X_R / p^n <= alpha_ell c b^(L-2).
```
Indeed u^T X=p W F<=pW; the two rooted leaf excesses sum to L-2 for a chain along a skeleton edge, including if its endpoints lie inside a longer degree-two chain. The noncrossing term obeys
```
(D_L+D_R)/p^n <= K b^(L-2) p^(-ell) (1/W_L+1/W_R).
```
If n>=100 and ell<=30, one component has at least 35 vertices and therefore W>=p(pb)^34; the other has W>=p. Set V=K(1/p+1/[p(pb)^34]). The whole normalized count is bounded by b^(L-2)(alpha_ell c+V p^-ell).

For a path, both endpoint components can be singletons. u^TX=p^2 at a singleton. An exact integer computation of J^50 certifies J^50 >= (0.545/c) p^50 P entrywise; right multiplication by J extends this to all ell>=50. Thus f(P_n)>=0.545 p^n for n>=52. The attached script computes upward rational interval bounds U_ell for alpha_ell c+V p^-ell for each 0<=ell<=30. For every integer 3<=L<=506 it finds the first ell for which b^(L-2) U_ell<0.545. Suppress degree-two vertices: there are at most 2L-2 remaining vertices and 2L-3 edges. If n >= 2L-2+(ell-1)(2L-3)+1, some edge has at least ell internal vertices (ell=0 needs only an edge). Choose exactly ell of the available consecutive internal vertices, allocating remaining vertices to the endpoint components. The maximum sufficient n over all 504 leaf counts is **2726**, attained at L=342 and ell=4. Therefore any nonpath extremizer on n>=2726 vertices is strictly inferior to P_n, contradiction. This is a finite rational certificate plus an unbounded-size proof, not an enumeration of 2726-vertex trees. It also gives the exact normalized limit c and consecutive ratio p. The least possible cutoff and intermediate maximizers are not established.

## 5. Original proof disposition and priority

The original b=.999 proof's unary identity, branch-case multiaffine bounds (including exactly one leaf at k=2,3), and its global m-complement count are valid: for m<n/2 all candidate top vertices have subtree size >n/2, lie on one ancestor chain at depth <=m-1, and each has at most m+1 children; for m>=n/2 the total pairs are at most binom(n-1,2). The bound on chain-independent terms follows more directly from the independent gluing identity: D_L+D_R counts supports avoiding the join, and each is bounded by the fort count on its rooted component. Nonnegative Perron transfer estimates are uniform in the nonnegative endpoint vectors; extending/shortening an extremal long chain gives the two-sided exponentially small differences of normalized maxima, which are summable. The exact original J^60 certificate and strict margin at b=.999 give n>=1,000,000 as claimed; the proof above independently establishes a much smaller threshold. No gap found in either pinned mathematical argument.

Primary source text accessed 2026-12-02: Becker et al. arXiv:2404.05963v1 printed p.20 Conjecture 30 states the polynomial bound and separately the successive ratio p; Cameron–Pulaj arXiv:2508.07293v1 p.5 Conjecture 2.3 repeats both. PDF text retrieval succeeded, but screenshot rendering failed. Dat–Kenter arXiv:2605.07298v1 HTML §§5.1–5.4 gives p^(n+o(n)) from its polynomial bound and explicitly asks in Question 3 whether paths attain the maximum for sufficiently large n; their computed competitors show paths cannot be extremal at all small orders. This is not a prior ratio or eventual-path proof. A scoped search for later minimal-fort tree ratio/path extremality found no matching resolution, but exhaustive priority and the published original version of record remain unconfirmed. Keep the two original mathematical ACCEPTs and priority status distinct. No count increment from this review alone.

Reproduction: python3 ../sims/fort_threshold_agent4.py. The script uses only Python's standard-library Fraction and exact interval endpoints for p; all algebraic comparison assumptions are supplied in the proof. 
