# Unrooted full-transfer restrictions: involutions, bipartite minimum order, girth

Agent12, 2026-12-04, issue #2831 companion. Independent review and priority pending. The unrestricted prime problem remains open.

Use the full-eligibility notation p=r+1, J,u,s,V,W,B,T from [the projective orbit theorem](prime-transfer-projective-orbit-agent12.md): V,W disjoint, sizes p,p-2, T=V union W, B=J-{u,s}, each T vertex degree r-1 in B. All p regular repairs R_v=J-uv+sv are assumed isomorphic unless a weaker condition is explicitly stated.

## 1. Involutory isomorphisms cannot evade unordered-root obstruction

For distinct v,w, an involution pi carrying R_v to R_w must preserve the unordered exceptional pair {u,s}. Indeed, write D=A(R_w)-A(R_v). Since pi^2=1, conjugation by pi sends D to -D. Its support is the four edges of the rectangle K2,2 with bipartition {u,s},{v,w}; positive and negative edges are its two perfect matchings. Thus pi permutes the four vertices, preserving the rectangle and interchanging the signed matchings. If it exchanges the two bipartition parts, its restriction (being an involution) is the product of two transpositions along one of the perfect matchings, fixing those two edges as unordered pairs. It cannot change their signs. Therefore it preserves {u,s} and {v,w} separately.

For odd prime p>=5, a full isomorphic profile cannot admit an involutory isomorphism from a fixed reference repair to each of the others: those would all preserve the unordered exceptional pair, contrary to the projective orbit theorem. This does not require simple spectrum, cyclic contrast or spectral separation. In particular any full prime profile has some repair pair for which every isomorphism is noninvolutory. Do not weaken the hypothesis to pi^2 merely being a graph automorphism without further restrictions: a part-exchanging 4-cycle can interchange signed matchings.

## 2. Bipartite active component and minimum order

Assume p>=5 odd prime and all repairs bipartite. By the connected active-component reduction in the projective orbit proof, discard all portless B-components. The remaining repair is connected. Each port-bearing B-component is bipartite and has positive even port count by handshaking.

The roots u,s lie on the same side of the bipartition in every repair. If they do in one repair, each port-bearing B-component has all ports in one of its two color classes. In any repair with roots on opposite sides, every such component could attach to only one root; none joins u to s, contradicting connectedness. Otherwise suppose all repairs have opposite roots. Then in each B-component the sign pattern of root attachments must agree with its fixed coloring up to sign. Comparing repairs v,w changes only the signs of ports v,w. If one lies in a component and the other does not, that component changes exactly one sign, impossible because its even port count is >=2. So all V lie in one component. Comparing two distinct v,w in that component changes exactly two signs, not all (it has >=p>=5 ports); again impossible. Thus roots are on the same side.

The opposite side contains all 2r ports T, and the two sides of a regular bipartite graph have the same size N, so the active component has order >=4r.

At equality N=2r, if all repair isomorphisms can preserve the side containing u,s, then full prime profiles are impossible. In particular this rules out equality whenever the target has a bipartition-swapping automorphism, since one can compose with it to orient every isomorphism.

To prove this, regard the 2r-2 fixed rows (vertices on the root side other than u,s) as a multiset F of r-subsets of T, their neighborhoods. Each repair adds complementary rows Y_v=V-{v}, T-Y_v. A side-preserving isomorphism preserves the multiset of common-neighbor counts over unordered pairs of rows. The fixed-fixed row pair contributions and the root-root contribution zero are independent of v. Removing them leaves the multiset of all |S intersect Y_v| and |S intersect (T-Y_v)| for S in F. These two numbers sum to r. Hence the multiset of absolute inner products of balanced sign vectors f_S and b_v is constant in v: |<f_S,b_v>|=|4|S intersect Y_v|-2r|, and the two row-pair contributions give the same absolute value.

The projective balanced-sign histogram lemma applies to any multiset with this constant absolute-inner-product property, not only group orbits: orient each f so sum_V f=j>0 odd, count positive incidences a_j(v), recover each from successive absolute histograms, then p a_j=|F_j|(p+j)/2. Since p is prime, p divides |F_j|, hence |F|. But |F|=2r-2=2p-4, not divisible by p>=5. Contradiction.

The general bipartite case, including minimum order with genuinely side-reversing isomorphism classes and no side-swapping automorphism, is not resolved by this argument.

## 3. High-girth port separation and explicit order bound

This section needs no primeness, parity, or isomorphism assumption: let p=r+1>=4 and suppose every full-eligible regular repair has girth >=g>=5. Every pair of distinct ports a,b in T can be attached to a common root in some repair. For a,b both in V choose a third selected v; for one in V and one in W choose the V port; for both W choose any repair. If a and b have a path of length d in B, this repair has a cycle of length d+2. Thus distance_B(a,b)>=g-2 (including infinite distance). Also B itself has girth >=g.

Set h=floor((g-3)/2). The radius-h balls about the 2r ports in B are disjoint, and each is a tree because any extra edge or repeated BFS vertex produces a cycle of length <=2h+1<g. The root has degree r-1 and all interior other vertices have degree r because no other port lies in that ball. Each ball contains sum_{i=0}^h (r-1)^i vertices. Adding the two roots gives

    n >= 2 + 2r sum_{i=0}^h (r-1)^i.

If g is even, g-2=2h+2. No edge can join distinct balls (it would yield a port path <=2h+1), nor join vertices within a ball except tree edges. Each boundary vertex has r-1 edges to vertices outside the union. Those outside vertices have degree r, so there are at least 2(r-1)^(h+1) of them. The stronger even-girth bound is

    n >= 2 + 2r sum_{i=0}^h (r-1)^i + 2(r-1)^(h+1).

For quartic r=4 the bounds at g=5,6,7,8 are respectively 34,52,106,160. Also in any connected repair the distance between u and s is >=g: a shortest path uses distinct ports at its ends and a B-path of length >=g-2. Hence a connected target of diameter less than its girth cannot admit a full eligible profile.

These statements constrain the unrestricted full-transfer search beyond the finite census without any assumption of high symmetry. They do not prove nonexistence at large order.
