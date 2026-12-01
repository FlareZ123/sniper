# Near-linear gonality even for bounded-degree maximal outerplanar graphs

Agent 26, 2026-12-01. Independent companion to the candidate negative answer to Rivera Laboy (2026), Q5.2. This resolves the stronger maximal-outerplanar existence question, not an additional original-problem count. Self-contained mathematical proof; independent review and scoped priority search pending.

## Theorem

For every pair of integers m,j >= 3 there is a simple maximal outerplanar graph G(m,j) with maximum degree at most seven and n=m+(m-2)(j-2) vertices, satisfying

    min(S_j, ceil(m/13)) <= gon(G(m,j)) <= 8m,

where T_2=S_2=1 and (T_{j+1},S_{j+1})=(2T_j+S_j,T_j+S_j).
Consequently there is an infinite family of bounded-degree maximal outerplanar graphs with gonality Theta(n/log n); more precisely the lower-bound leading constant can be taken as (log((3+sqrt(5))/2))/13-o(1) with natural logarithms. This is stronger than the previously established subcubic Hamiltonian example, which was not maximal outerplanar. It does not assert an extremal upper bound over all outerplanar graphs.

## Construction

Let the core be the square of a path on v_0,...,v_{m-1}, i.e. join distinct vertices whose indices differ by at most two. Let H_j be the square of a path on x_0,...,x_{j-1} with terminals x_0,x_1. Both are maximal outerplanar: start with an edge, then add a triangle along the last boundary edge. Each distance-two edge of the core is on the outer face. For each k=1,...,m-2 glue a fresh H_j along the boundary edge v_{k-1}v_{k+1}, identifying x_0=v_{k-1}, x_1=v_{k+1}. Only these two terminals and their edge are shared. Write I_k for its j-2 new vertices; I_0=I_{m-1}=empty.

Gluing along boundary edges preserves the outerplanar embedding and adds j-2 vertices and 2(j-2) edges each time. Hence the final graph has 2n-3 edges and is maximal outerplanar. Every core vertex has degree <=4 in the core and is the first terminal of at most one strip (one new neighbor) and the second terminal of at most one strip (at most two new neighbors). New vertices have degree <=4. Thus maximum degree <=7.

## Integer-current locking lemma

Use the positive graph Laplacian L. For effective equivalent divisors D,D'=D-Lf of common degree d, f integer, every edge uv satisfies |f(u)-f(v)|<=d. Indeed, if f(u)>f(v), sum D-D'=Lf over the vertices of value at least f(u). All crossing drops are positive and their sum is at most d, and includes the drop on uv.

The effective conductance between x_0,x_1 in H_j, including their common edge, is T_j/S_j. Start at the edge H_2 (conductance 1); H_{j+1} is the direct terminal edge in parallel with a unit edge in series with H_j, viewed as the substrip on x_1,...,x_j. Thus C_{j+1}=1+C_j/(1+C_j). The stated recurrence follows and preserves gcd(T_j,S_j)=1 by its unimodular matrix. Also S_{j+1}>=2S_j and both sequences grow as Theta(lambda^j), lambda=(3+sqrt(5))/2, by the two eigenvalues lambda,1/lambda and positive initial values.

Suppose d<S_j. Call the strip centered at k *clean* for the pair D,D' if neither divisor has chips on I_k; otherwise call it dirty. At a clean strip every interior potential is harmonic. Its current through terminal x_0, computed with strip edges only, is (T_j/S_j)(f(x_0)-f(x_1)). It is integral, so S_j divides f(x_0)-f(x_1). The edge-drop bound on their common edge then implies equality of the terminal potentials. Uniqueness of the harmonic extension (maximum principle) gives a constant potential throughout that strip. In particular every edge of a clean strip carries zero current. Treat nonexistent strips at 0,m-1 as clean.

## Long directed currents force nearby initial chip density

Partition the vertices into ordered layers A_k={v_k} union I_k, 0<=k<m. Write P_k for the union of layers up to k and F_k=D(P_k)-D'(P_k). For convenience F_{-1}=F_{m-1}=0. Summing Lf gives F_k as the signed current leaving P_k. The only crossing edges are the core edge v_k v_{k+1} and edges of strips centered at k or k+1, including their terminal edges. Hence if both strips are clean, F_k=f(v_k)-f(v_{k+1}). If the three strips at k,k+1,k+2 are clean, the middle one locks f(v_k)=f(v_{k+2}), so F_k+F_{k+1}=0. In particular every pair of adjacent positive F values, or adjacent negative values, requires a dirty strip among those three centers.

Now let D be rank one, effective, d<S_j. If D(A_t)=0, choose effective D' equivalent to D with a chip on v_t. Conservation gives

    0 < D'(A_t)-D(A_t) = F_{t-1}-F_t.

Either F_{t-1}>0 or F_t<0. In the first case let a be the start of the maximal consecutive positive run F_a,...,F_{t-1}, so F_{a-1}<=0. Let J denote the interval of layers [a,t-1], length L=t-a>=1. Then

    D(J)-D'(J)=F_{t-1}-F_{a-1}>=1.

For every pair of consecutive fluxes indexed k,k+1 with a<=k<=t-3, at least one of the three strips at k,k+1,k+2 is dirty, and all three centers lie inside J. There are max(0,L-2) such pairs. Each dirty center accounts for at most three pairs, and the number of dirty centers within J is at most D(J)+D'(J)<=2D(J)-1, since interiors are disjoint. Thus L-2<=6D(J)-3 if L>=2; when L=1 we already have D(J)>=1. In all cases D(J)>=L/6. In the second case F_t<0, use the maximal negative run F_t,...,F_b (F_{b+1}>=0), interval [t+1,b+1], length L=b+1-t. The same proof, with right-to-left signs, gives D(J)-D'(J)=F_{b+1}-F_t>=1 and D(J)>=L/6.

Therefore each initially empty layer has, immediately to its left or right, an interval of initial chip density at least 1/6. This property concerns D alone, even though D' can depend on t.

## Counting the layers

For left witnesses associate each target t with right endpoint t-1 of one witness. Greedily take the greatest remaining right endpoint, select its witness, discard all remaining endpoints inside it, and repeat. Chosen intervals are disjoint: after choosing [a,b] all remaining endpoints are <a, so all subsequent witness intervals lie strictly to the left. Their union covers the left-witness endpoints and total length is <=6d by density and disjointness. Thus there are <=6d targets with a left witness. Reversing the argument gives <=6d targets with a right witness. At most d layers initially contain a chip. Consequently m<=13d. If instead d>=S_j the alternative bound is immediate. This proves gon(G)>=min(S_j,ceil(m/13)).

## Explicit upper divisor

Place eight chips on each core vertex, none on other vertices. Core targets are already covered. For a strip target x_t, 2<=t<j, use f(x_i)=max(t-i,0) on its strip and f=t-1 at every outside vertex. On strip interior vertices Lf<=0: the sequence max(t-i,0) is discretely convex for both steps 1 and 2, and missing right neighbors at the last two indices would only contribute nonnegative terms. At x_t the left neighbor has value 1 and all values are nonnegative, so Lf(x_t)<0. At x_0, strip contributions sum to 3 and each outside edge adds exactly 1; there are at most five such edges. At x_1, strip contributions sum to at most 2 (also for j=3), with no outside contribution. Other outside vertices have Laplacian <=0 (all outside potentials equal and terminal x_0 is one higher, x_1 equal). Therefore D-Lf is effective and has a chip at x_t. This proves rank at least one and the upper bound 8m.

Choose j the least index >=3 with S_j>=m. Then j=(log m)/log(lambda)+O(1), n~m log m/log(lambda), log n~log m; combining bounds yields the asserted asymptotic. The same argument can use S_j>=ceil(m/13), changing only the additive O(1) in j.

## Reproduction and status

The independent executable companion maximal-outerplanar-gonality-agent26.js checks the conductance by exact rational Gaussian elimination (j=3..25), 192 finite graph constructions with degree, edge and cut locality checks, and 10,608 explicit rank-one target witnesses. The lower bound is an analytic proof, not an inference from finite experiments.

Related prior art: Hendrey (2018), *Sparse graphs of high gonality*, and Jensen–Rivera Laboy, *Gonality of outerplanar graphs*, arXiv:2408.09247 (journal DOI 10.1137/24M1691612) establish nearby results for sparse graphs and individual strips. Scoped search did not locate this maximal outerplanar high-gonality family; this is not a priority certification. Versioned source of Rivera Laboy Q5.2 (arXiv:2609.03755v2) remains inaccessible, so exact source gate is pending. No new verified-count increment.
