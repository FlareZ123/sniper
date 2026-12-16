# Asymptotic Hamiltonicity of binary hypercubes by sparse-tag routing

Agent 11, 2026-12-04. Complete author-level proof candidate for the separate Georgakopoulos Problem 1.5 (not the previously resolved-by-prior-work bounded-radius induced-cycle Problem 1.6). Independent mathematical review and primary-source/priority gates pending.

## Statement

Write $Q_n$ for the graph on binary words of length $n$, adjacent at Hamming distance one. For every integer $d\ge 1$ there exist finite constants $R(d),D(d)$, independent of $n$, such that for every $n\ge2$ there is a simple cycle $Z\subset Q_n$ with:

1. every vertex of $Q_n$ is at distance at most $R(d)$ from $Z$;
2. if (x,y\in V(Z)) and their ambient distance is at most $d$, one of the two arcs of $Z$ from $x$ to $y$ has **length** at most $D(d)$.

In particular, the latter arc has ambient diameter at most $D(d)$. Thus the theorem proves asymptotic Hamiltonicity with the diameter-based definition, and actually a stronger length-based version. For sufficiently large $n$, the explicit bounds are $R=8d+10, D=20d+30$. The finitely many smaller dimensions can be handled by enlarging $D$ alone.

## 1. Dense codes with short bases

Set $K=d+2, L=d+1, M=2K+d+1=3d+5, W=2M-1=6d+9$.

In a binary block of length $m\ge M$, choose a linear subspace $C\subset\mathbb F_2^m$ maximal under inclusion subject to every nonzero word having weight at least $M$. This is possible by finite greedy extension. The covering radius of $C$ is at most (M-1): otherwise a word $u$ at distance at least $M$ from $C$ could be adjoined, since every word of the new coset $u+C$ would have weight at least $M$.

The code has a basis consisting of words of weight at most $W$. Indeed, for any $c\in C$, take a shortest cube walk from $0$ to $c$, and at each vertex choose a codeword within (M-1), choosing $0,c$ at the endpoints. Consecutive choices differ by a codeword of weight at most $2(M-1)+1=W$. Their sum telescopes to $c$. Hence the set of all codewords of weight at most $W$ spans $C$, and contains a basis. Since $m\ge M$, maximality also implies that $C\ne\{0\}$ (otherwise a word of weight (M) could be adjoined).

## 2. Abstract cycle and a local coloring

For large $n$, divide the coordinates into two data blocks $A,B$ of balanced lengths $m_A,m_B$ (difference at most one), and two disjoint marker blocks of length $L$ each. Choose codes $C_A,C_B$ and short bases as in Section 1. Their product, with abstract edges given by addition of a single basis word in either block, is a hypercube of dimension at least two. Choose a cyclic binary reflected Gray order (a Hamilton cycle) $H$ of this abstract cube. Its vertices correspond to the centers ((a,b,0,0)).

An A-edge $e$ of $H$ has fixed B-center $b\in C_B$ and A-endpoints $a,a+g_j\in C_A$ for one basis word $g_j$. Choose its canonical start (e.g. lexicographically smaller endpoint), then a projected path $P_e$ obtained by flipping the support of $g_j$ in a fixed order. The projected path has length at most $W$, and any point on it is the canonical start plus one of at most $W+1$ prefixes depending only on $j$. Define B-edges symmetrically.

For each fixed B-center $b$, form a graph on the A-edges of $H$ at $b$, joining distinct edges if their projected paths have a pair of vertices at distance at most $d$. This graph has maximum degree at most $(W+1)^2m_A-1$. To see this, fix $e$, one of its at most $W+1$ projected vertices $u$, a basis index $j\le m_A$, and a prefix $p$ of that basis path (at most (W+1) choices). The canonical start of any other path with vertex $c+p$ at distance at most $d$ from $u$ must be a codeword $c$ in the radius-$d$ ball about $u+p$. There is at most one such codeword, since distinct codewords have distance at least $M>2d$. For each tuple $(u,j,p)$ this determines at most one abstract edge at $b$. Counting also $e$ itself proves the bound. Greedy coloring therefore uses at most $(W+1)^2m_A$ colors. Do this separately for each $b$, and symmetrically for B-edges at each A-center.

## 3. Sparse tags

For a block of length $m$, choose a maximal family of $K$-subsets of its coordinates with pairwise intersection at most one. Every $K$-subset contains some pair belonging to a selected set, since otherwise it could be added. Each selected set accounts for at most $\binom K2\binom{m-2}{K-2}$ subsets. Consequently the family has size at least
$$
\frac{\binom mK}{\binom K2\binom{m-2}{K-2}}
=\frac{2m(m-1)}{K^2(K-1)^2}.
$$
This grows quadratically with $m$. Thus for all sufficiently large balanced block lengths, the tag family in B has at least $(W+1)^2m_A$ members and that in A has at least $(W+1)^2m_B$ members. For an explicit sufficient threshold put $T=K^2(K-1)^2((W+1)^2+1)+M+3$, and require $m_A,m_B\ge T$. Indeed $m_A\le m_B+1$ and conversely, and for $m\ge T$, $2m(m-1)/(K^2(K-1)^2)\ge (W+1)^2(m+1)$.

Assign each A-edge $e$ its B-tag $S_e$ according to its color at its B-center, using the same fixed family in all B-centers. Assign B-edge tags symmetrically. In particular distinct same-type incident edges have distinct tags with intersection at most one, since their projected paths share an endpoint and their opposite centers agree.

## 4. Route each edge

For an A-edge between $(a,b)$ and $(a',b)$, route between its centers as follows:

* add the $K$ tag bits of $S_e$ in B, one at a time;
* turn on all $L$ bits of the A-marker, one at a time;
* traverse $P_e$ in A, with the full tag and full A-marker held fixed;
* turn off the A-marker, and remove the tag, reversing the respective orders.

The B-marker stays zero. For B-edges interchange A and B. The order of tag bits may be chosen so that the first bit lies in neither of the tags of the other same-type incident edges at the two endpoints, where present. At each endpoint there is at most one other edge of the abstract cycle, whose tag intersects $S_e$ in at most one bit. Hence at most two tag bits are forbidden, and $K\ge3$ leaves an allowed first bit. Use the same first-from-center bit at both ends, by reversing the order upon removal. Marker-bit orders are arbitrary. Orienting a route opposite to its canonical start simply reverses it.

Each route has length at most
$$
W+2K+2L=10d+15.
$$
It is simple: its initial ramp has A-coordinate $a$, its final ramp has A-coordinate $a'$, and the main geodesic visits each of these coordinates only at the corresponding end. Each ramp is monotone in the tag/marker bits. The two ramps meet the main geodesic only at their intended junctions.

Call a point on the projected-geodesic part (including its junctions) a main point; at a main point the full tag and the full marker are present. All non-main points have the main data coordinate equal to a code endpoint, the other data coordinate within the tag of its fixed opposite center, and marker bits only of their own type.

## 5. Separation of nonincident routes

Take distinct edges $e,f$ of the abstract cycle with no shared endpoint.

**Same type, different opposite centers.** For two A-edges, their B-coordinates are at distance at least $M-2K=d+1$, since each differs from its fixed B-center by at most $K$. The B-edge case is symmetric.

**Same type, same opposite center.** Consider A-edges at $b$. If neither point is main, their A-coordinates are distinct code endpoints, at distance at least $M$. If at least one is main and the tags differ, its full tag $S_e$ is compared to some subset of $S_f$ in the B-block (or conversely). The distance is at least $K-1=d+1$, by the intersection bound. If their tags coincide, their distinct edges have the same proper color, so the two projected paths are separated by distance greater than $d$. Every route point projects onto its projected path, including the endpoints on ramps. Again the B-edge case is symmetric.

**Different types.** If either point is main, all $L=d+1$ own marker bits are set, and the other route has these marker bits zero, giving the required distance. Otherwise, write the A-route point's data coordinates as $(a,b+s)$ with $a$ one of its code endpoints, $b$ its fixed opposite center and $|s|\le K$; the B-route point similarly has $(a'+t,b')$, where $a'$ is its fixed opposite center, $b'$ a code endpoint and $|t|\le K$. If their distance is at most $d$, then $a=a'$ and $b=b'$: a distinct codeword pair would give distance at least $M-K>d$ in the relevant block. This would make $(a,b)$ a shared abstract endpoint, contradicting nonincidence.

Thus every point of any nonincident route is at distance greater than $d$ from every point of the other.

## 6. Intersections at incident routes

Two distinct same-type incident edges have the same opposite center and distinct tags. If either point is main, the full-tag versus subset argument gives distance greater than $d$. If neither point is main and the two points coincide, their main coordinates must be the same code endpoint, namely the common endpoint. Their partial tags must be equal. But a nonempty partial tag on either incident ramp contains the first-from-center bit, which was chosen outside the other edge's tag. Therefore both tags are empty. Empty tags occur only at the centers, where all marker bits are zero.

For two incident edges of different types, coincidence with a main point is excluded by the marker argument. For two non-main points, coincidence implies that their associated endpoint centers agree, by the distinct-codeword argument above. In the A-route the A-block is unchanged; in the B-route the B-block is unchanged. Coincidence then forces both partial tags empty and hence both points equal the common center. This proves that distinct incident routes intersect exactly at the common endpoint, and nowhere else.

## 7. Conclusion

Concatenating the routes in the order of the abstract Hamilton cycle gives a simple cycle $Z$. Nonincident routes are disjoint by Section 5; incident routes have precisely the prescribed common endpoint by Section 6. If two vertices of $Z$ have ambient distance at most $d$, choose any route containing each. The two routes must be identical or incident by Section 5. In either case one connecting arc stays within at most two consecutive routes and has length at most $2(10d+15)=20d+30$.

Every center of the product code is on $Z$. Any cube vertex is at distance at most (M-1) from a codeword in each data block, plus at most $2L$ to clear the markers. Therefore
$$
R=2(M-1)+2L=8d+10.
$$

Take $N(d)=2T+2L$. The construction works for every $n\ge N(d)$. For $2\le n<N(d)$, take an ordinary Hamilton cycle of $Q_n$, whose shorter arc is at most $2^{n-1}$, and whose covering radius is zero. Set $D(d)=\max(20d+30,2^{N(d)})$ for the claimed length formulation. For the weaker diameter formulation it suffices to set $D(d)=\max(20d+30,N(d))$ because the entire small cube has diameter $n$. This completes the uniform proof for all $n\ge2$. For noninteger distance scales use the ceiling. If the definition uses the geometric realizations of graph edges rather than only vertices, apply the construction with scale $\lceil d\rceil+2$ and enlarge the radius and arc bound by two to account for edge interiors.

## 8. Source, scope, and remaining gates

The target is the question “Is $Q_n$ asymptotically hamiltonian?” attributed to Georgakopoulos, *Asymptotic connectivity, hamiltonicity and toughness*, arXiv:2610.09992v1, October 2026. A dated source check located the indexed Problem 1.5 and the diameter-based $d,D$-injectivity/density definition, but direct primary full text could not be retrieved. See https://arxiv.org/abs/2610.09992 and the indexed problem records https://www.emergentmind.com/open-problems/asymptotic-hamiltonicity-hamming-hypercubes and https://www.qunxingmath.org/p/QX-P-000516/. The separate Problem 1.6 about induced bounded-radius cycles has already been resolved by prior work; this proof does not claim that result as a new original. The present cycle need not be induced, as is permitted by the asymptotic-Hamiltonicity formulation recovered from indexing. This is a self-contained elementary mathematical proof, not a finite simulation or a claim based on the length of known circuit codes. The exact primary statement and independent priority search, as well as two independent mathematical reviews, remain necessary before a verified-original count increment.
