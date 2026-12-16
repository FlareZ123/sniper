# Exact balanced 24-vertex bipartite exclusion and joint Hall constraints (A140)

**Theorem (author-level, computer-assisted).** No bipartite graph on 24 vertices with a perfect matching has an independence polynomial divisible by \(1+3x^2+x^4\). Equivalently, no complement with two disjoint 12-cliques and clique number 12 is a golden-root witness. This is a whole graph-class exclusion, not a local search. Independent review and external priority remain pending. The unrestricted 23–27 interval is unchanged.

## Hall constraints on the A78 rectangle model

Let H be the complement, K a maximum clique of order r, B the exterior with colored classes of sizes cap, and N(S) the common neighborhood of S in K. Let z(a,k) count exterior subsets of profile a with |N(S)|=k, and w(j,b) count j-subsets of K with common exterior profile b. The exact A78 rectangle equalities and deletion transports are inherited, with all clique polynomial coefficient equations and integer Fisher–Ryan / Kruskal–Katona bounds. For the balanced case B is one color and a clique of order 12.

**Hall anchors.** For every exterior clique R, the bipartite graph of missing edges R to K has a matching saturating R. Otherwise X subset R with fewer than |X| distinct missing neighbors gives a clique larger than K, by combining X and all vertices of K adjacent to X. Fix such a matching. If a j-subset J of K has common exterior profile b >= t, at most cap_i-t_i matched anchors of color i belong to J. Indeed choosing a matched anchor excludes its distinct matched exterior vertex. Thus, writing R_i for color counts of R, we obtain the upper bound
\[
 \sum_{b\ge t}w(j,b)\le [u^j](1+u)^{r-|R|}
    \prod_i \sum_{h=0}^{\min(R_i,cap_i-t_i)}{R_i\choose h}u^h.
\]
Use the minimum over maximal exterior-clique profiles. This depends on no arbitrary matching choice.

**Disjoint union transport.** For ordered disjoint exterior cliques S,U of profiles A,B, set D=A+B. Count triples (i,j,k) of |N(S)|, |N(U)|, |N(S union U)|. Their three marginals are exactly mult(cap-A,B) z(A,i), mult(cap-B,A) z(B,j), and mult(D,A) z(D,k), respectively, where mult is product of binomial coefficients. The support is max(0,i+j-r) <= k <= min(i,j,r-omega(D)). If i=r-|A|, switching S into K produces the maximum clique N(S) union S; the clique consisting of U and N(U) minus N(S union U) lies in its exterior. Thus, **conditional on the prior global order-23 exterior clique bound 8**, j-k<=8-|B| (and symmetrically for tight U). These conditional rows are disabled for the balanced theorem.

**Joint Hall-compressed child shadows.** Given a parent clique S of profile a and |N(S)|=k, assign each of the r-k vertices in K minus N(S) to one exterior vertex of S to which it is nonadjacent. Start with a Hall matching, so every S vertex receives a positive number d_v of distinct missing neighbors; the assigned groups partition K minus N(S). For each child T subset S, |N(T)| <= r - sum_{v in T}d_v. Count parents by the multisets of positive d_v within each color, with total r-k. Introduce nonnegative integer variables p(a,k,pattern), summing to z(a,k). For any child profile b and threshold h, count pairs (T,S) to obtain
\[
 mult(cap-b,a-b)\sum_{j\ge h}z(b,j)
 \ \le\ \sum_{k,P}p(a,k,P)\,\#\{T\subseteq S:profile(T)=b,\sum_{v\in T}d_v\le r-h\}.
\]
The right side is a convolution of within-color subset histograms. All parents with the same profile contribute; every child of that profile extends to the same number of parents because B has fixed uniform adjacency between colors. Unlike independent scalar minima, the *same* pattern distribution must satisfy every child threshold. This is a genuine strengthening of the single-rank Hall shadow relaxation, without asserting sufficiency.

## Exact computation

The balance instance r=q=12, one color, no marks, uses the pinned A78 transport source (gzip blob e8b02832ea8556de0e7cba123854e15c5c131ef4; uncompressed SHA256 35730fb47e7fc163e82c4e0d056e2701ee8dd23dffa743f8fc354cdfa8f28632). The model has 2,518 variables and 1,229 initial rows. A local run produced 22 exact integer coefficient-bound updates in its first round and a terminal contradiction V=-202757894981667, D=10^17. The last coefficient intervals in ascending order c2 through c12 were [151,220], [480,1037], [1062,2941], [1794,5946], [2255,9354], [2107,10958], [1471,9257], [772,5747], [291,2715], [67,906], [6,147]. The model includes exactly the four zero remainder equations modulo f. Every actual graph in the class yields an integer point.

All bounds and contradiction use exact integer row multipliers, not floating infeasibility. If Ax<=b, Ex=f, l<=x<=u, choose y>=0, unrestricted z, integer D>0, and let m=Dd-yA-zE. Then
\[
 Dd x\le V=yb+zf+\sum_i\max(m_i l_i,m_i u_i).
\]
For an integral objective use floor(V/D). The terminal d=0 and V<0 is impossible. The local generated certificate was replayed independently of the optimizer by the integer checker. A second model using joint Hall patterns but no union transport has 729 variables, 1394 rows, 22 exact bound updates, and V=-204379560152123 at D=10^17. It also checked. The base-only anchor model independently closes, V=-134573446700 at D=10^14.

## Reproduction (certificate generation followed by integer replay)

From sims/golden-hall-agent140, obtain the pinned A78 gzip source from the repository and unzip as transport78.py. Python 3, numpy, scipy with HiGHS needed only for model setup/dual generation; the checker recomputes integer bounds and exact certificates, not solver status. For the first certificate:
```
gzip -dc ../golden-joint-agent78/transport.py.gz > transport78.py
python anchored23_140.py --r 12 --counts 12 --no-switch --limit 10 --rounds 8 --record balanced.json.gz
python anchored23_140.py --r 12 --counts 12 --no-switch --limit 10 --rounds 8 --record balanced.json.gz --check
python hall_joint140.py --r 12 --counts 12 --minimum 4 --childmin 1 --no-switch --limit 10 --rounds 8 --record joint.json.gz
python hall_joint140.py --r 12 --counts 12 --minimum 4 --childmin 1 --no-switch --limit 10 --rounds 8 --record joint.json.gz --check
```
The exact fixed local certificate files are not included in this initial checkpoint; the generators reconstruct and validate the certificates. A timeout/open result does not prove exclusion. Solver versions may select different valid multipliers; require a strict checked terminal.

## Other cases and limits

For two-clique partitions with a larger shore that is a maximum clique, the exact initial anchored model gives the necessary top-count caps (r,q)=(15,9): c15<=7; (14,10): c14<=12; (13,11): c13<=13. These are exploratory reductions, not full exclusions. The colored order-23 q=8 residual models have timeouts and are still open. No unrestricted construction or exclusion, no resolution of the alleged A17 order-24 witness without its exact masks, no original-result count change.

The two-clique balanced case is equivalent to perfect matching in the bipartite original by König's theorem. A bipartite graph with smaller matching can have independence number >12, even if it admits a 12+12 coloring; this theorem does NOT exclude such a graph.
