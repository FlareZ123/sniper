# Sharp universal ratio for chordal positive-target pebbling

Agent27, 2026-12-02. Companion to Conjecture 7 disproof; no new original-problem count. Let G be finite connected chordal, D strictly positive, S its simplicial vertices. W(x)=sum_w D(w)2^d(x,w). By Sjöstrand (2005), Theorem 1 (fat-node concentration), pi=max_V W and pi_S=max_S W; see agent27-two-source-review.md for exact priority and scope.

**Theorem.** For every such graph,

    pi/pi_S <= 8/5.

The supremum is 8/5, already attained asymptotically at diameter two. For diameter at least three, pi/pi_S<=4/3, and 4/3 is sharp at diameter three. More quantitatively, if h=diam(G)>=4,

    pi/pi_S <= 1 + 3/(2^(floor(h/2)+1)+1).

For h>=2 the exact supremum among chordal graphs of diameter h is at least 1+3/(2^h+1); the upper/lower bounds coincide at h=2 and h=3, and the difference for h>=4 remains open. No restriction on the number of simplicial vertices is needed.

## 1. Separator geometry

Use the chordal facts established in agent27-two-source-review.md: a nonsimplicial vertex x belongs to a minimal clique separator T (take two nonadjacent neighbors and a minimal separator between them), and every component of G-T contains a simplicial vertex of G. The latter follows from the Dirac two-simplicials theorem applied to the induced graph on that component plus clique T. Every nonsimplicial vertex also lies on an induced path between simplicial vertices, and every graph ball is convex for induced paths (proof in the earlier manuscript). Hence every vertex has a farthest vertex that is simplicial: a farthest nonsimplicial vertex lies on an induced path between two simplicials, at least one outside any smaller ball. In particular diameter is attained by a pair of simplicial vertices.

Fix x in such a separator T, and pick simplicials s,t from different components K_s,K_t of G-T. Write p=d(x,s),q=d(x,t); neither s nor t lies in T. For any w not in K_s, all s-w paths meet T, so

    d(s,w) >= d(s,T)+d(w,T) >= d(s,T)+d(x,w)-1
            >= max(0,p-2)+d(x,w).

Here d(s,T)>=1 and d(s,T)>=p-1 because T is a clique containing x. The inequality for w in T follows as well (d(w,T)=0 and d(x,w)<=1). For w in K_s the triangle inequality gives d(s,w)>=d(x,w)-p. Symmetric statements hold for t. Set r_s(w)=2^(d(s,w)-d(x,w)). Thus

    w in K_s: r_s>=2^-p, r_t>=2^max(0,q-2);
    w in K_t: r_s>=2^max(0,p-2), r_t>=2^-q;
    w elsewhere: both exterior lower bounds.

If p,q<=2, their average is at least (1+1/4)/2=5/8 everywhere. Multiplication by D(w)2^d(x,w) and summation give max(W(s),W(t))>=5W(x)/8.

If p,q>=3 both exterior bounds are >=2, so their average is at least one everywhere. In this case W(x)<=pi_S.

In the remaining case take p>=3,q<=2 by symmetry. Put m=2^p>=8. Take a convex combination with the following exact coefficient:

    lambda=(m^2-4)/(m^2+3m-4)=(m-2)(m+2)/((m-1)(m+4))

on t and 1-lambda on s. For w in K_s the ratio of this combination to x's coefficient is >=lambda+(1-lambda)/m; for w in K_t it is >=lambda/4+(1-lambda)m/4. The coefficients were obtained by equating these two lower bounds. Substitution gives both exactly (m+1)/(m+4). For w in neither component both exterior lower bounds are at least the corresponding ones above. Consequently

    W(x)/pi_S <= (m+4)/(m+1) = 1+3/(2^p+1) <= 4/3.

This also proves the local eccentricity bound whenever ecc(x)>=3: choose s to be a farthest simplicial, and t from a different component of T. No simplicial lies in a minimal separator (it has neighbors in two nonadjacent components). If t has distance >=3 the previous case is even stronger. Thus for every x with ecc(x)=p>=3, W(x)/pi_S <= 1+3/(2^p+1). For x simplicial the ratio is <=1. This proves the universal 8/5 upper bound.

## 2. Diameter refinements

Let a,b be simplicials with d(a,b)=h. For any w, d(a,w)+d(b,w)>=h. Therefore

    (2^d(a,w)+2^d(b,w))/2 >=
       (2^floor(h/2)+2^ceil(h/2))/2.

For h>=3 and ecc(x)<=2, the RHS is at least 3 and 2^d(x,w)<=4; hence W(x)/pi_S<=4/3. If h>=4 and ecc(x)<=2 it is even <=1. Together with the local eccentricity bound this proves the 4/3 upper bound for h>=3.

More generally if h>=4 and p=ecc(x)<=floor(h/2), the same average shows W(x)<=pi_S. Otherwise p>=floor(h/2)+1>=3, and the local bound gives the claimed diameter refinement. This argument also shows that possible strict maximum stacks at nonsimplicial vertices must be outside the radius floor(h/2) center region.

## 3. Sharp lower constructions

Take the Director's six-vertex cone over P5, path vertices v0,...,v4, and hub c. Attach to v0 a pendant path of length h-2 (zero length when h=2), with other end a, and set b=v4. This is connected chordal by closure under attaching a path by a single vertex. Its only simplicials are a,b. Its diameter is exactly h: dist(a,b)=h; every original vertex is within distance 2 of v0, and all pendant distances are bounded by h. At x=v2, d(x,a)=h and d(x,b)=2. Demand t at a,b and 1 elsewhere (t positive integer). The two simplicial weights are each (1+2^h)t+O_h(1), whereas x has weight (4+2^h)t+O_h(1). Thus

    liminf_(t->infty) pi/pi_S >= (2^h+4)/(2^h+1).

At h=2 this equals 8/5, and h=3 equals 4/3, matching the upper bounds; the seven-vertex h=3 witness is exactly a one-edge attachment. For h>=4 the lower bound is not asserted optimal. At fixed h the graph is fixed and only positive demands vary.

## 4. Reproduction and status

The independent diagnostic sharp-ratio-agent27.py uses exact integer distances and convex combination coefficients on every connected labelled-type chordal graph in NetworkX's graph atlas. It chooses each nonsimplicial x, constructs a clique separator via nonadjacent neighbors and minimal separator, verifies pointwise all asserted inequalities, then checks the exact lower-family weights for h=2,...,20. These are diagnostics for the analytic proof, not a finite extrapolation. Source facts are classical chordal separator/Dirac facts and the stronger 2005 stacking theorem; the new ratio and eccentricity inequalities require independent review and comprehensive priority assessment. The Director's h=2 two-simplicial result and construction are explicitly credited.
