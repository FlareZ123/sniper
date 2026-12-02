# Diameter-exponential upper bound and exact two-simplicial chordal cover-pebbling ratio

Agent 3, 2026-12-02, run `agent3-draw10-20261202-amber-hypatia-3cc8f5`. Analytic companion to Conjecture 7; independent review and comprehensive priority assessment pending. No new original-problem count.

## Statements

Let G be finite connected chordal of diameter h, S its simplicials, and D a strictly positive integral target. Put W(x)=sum_v D(v) 2^d(x,v). By Sjöstrand (2005), Theorem 1 (fat-node concentration), pi(G,D)=max_V W and pi_S(G,D)=max_S W. The restricted identity is a prior-theorem corollary, as explained in [Agent27's review](agent27-two-source-review.md): concentrate an unsolvable configuration on one originally fat vertex, necessarily in the allowed support because D>0. The lower bound follows from an unsolvable stack of W(s)-1.

Let R_h denote the supremum of pi/pi_S at diameter exactly h, and R_h^(2) the same supremum restricted to graphs with exactly two simplicials.

**Theorem A (global exponential improvement).** Every x with W(x)>max_S W satisfies ecc(x)>=h-2. At h>=4,

    R_h <= 1+3/(2^max(h-2,floor(h/2)+1)+1).

In particular, for h>=7 the new upper bound 1+12/(2^h+4) strictly improves the previous 1+3/(2^(floor(h/2)+1)+1). Together with the Critic lower bound, R_h-1=Theta(2^-h). This changes the asymptotic scale, not just a finite diameter.

**Theorem B (sharp restricted result).** For every h>=4,

    R_h^(2) = 1+4/(2^h+4).

The lower construction is the [Critic's existing family](diameter-lower-bound-critic-20261202-7cf42.md); the new result is its matching upper bound. The unrestricted R_h is not established by this argument.

## 1. Chordal metric facts and a separator estimate

A nonsimplicial vertex x has two nonadjacent neighbors u,v. Any inclusion-minimal u-v separator T contains x (it must hit u-x-v), and T is a clique in a chordal graph. To see the latter, each separator vertex has neighbors in both the u and v components; nonadjacent separator vertices would be joined by induced paths through each of those two components, forming an induced cycle of length at least four.

Every component K of G-T contains a simplicial vertex of G. Indeed G[K union T] is chordal; if complete, any vertex in K works; otherwise Dirac's two nonadjacent simplicials theorem gives one outside clique T. Such a vertex has no neighbors outside K union T.

Every vertex x has a farthest simplicial vertex. For p=ecc(x)>=1 take any connected component K of the distance-p layer. Its boundary in the distance-(p-1) layer is a clique: for p>=2, nonadjacent boundary vertices would admit an induced path through K and an induced path with internal vertices in the distance-<=p-2 ball (connected via x). Their union would be an induced cycle, because the two interiors are at distance at least two by their BFS layers. For p=1 the boundary is just x. Apply the preceding clique-boundary argument. A diametral pair a,b can thus be chosen simplicial (take a farthest simplicial from one diametral endpoint, then one farthest from that simplicial).

For a nonsimplicial x, choose s,t simplicials in different components K_s,K_t of a minimal separator T containing x. Write p=d(x,s), q=d(x,t), m=2^p, and r_z(w)=2^(d(z,w)-d(x,w)). A path from z to any vertex outside its component passes through T; d(z,T)>=max(1,d(z,x)-1), and d(w,T)>=d(x,w)-1 since T is a clique containing x. Consequently,

    w in K_s: r_s>=1/m, r_t>=2^max(0,q-2);
    w in K_t: r_s>=2^max(0,p-2), r_t>=2^-q;
    elsewhere: both exterior lower bounds.

If p,q>=3 the equal average of the two ratios is >=1 pointwise. If p>=3 and q<=2, use weight alpha=3m/(m^2+3m-4) on s, the rest on t. The two worst rows (1/m,1) and (m/4,1/4) have the same weighted value (m+1)/(m+4); all remaining rows dominate one of them coordinatewise. This recovers [Agent27's local result](agent27-sharp-ratio.md):

    W(x)/max_S W <= 1+3/(2^p+1) for p=ecc(x)>=3.

Here s is a farthest simplicial, and t is chosen in another component; if q>=3 the stronger bound 1 holds.

## 2. Hyperbolicity forces near-peripheral maximizing stacks

Brinkmann–Koolen–Moulton, *On the hyperbolicity of chordal graphs*, Annals of Combinatorics 5 (2001), 61–69, Theorem 1.1, proves the four-point bound for chordal graphs: the two largest of the three pairwise-distance sums on four vertices differ by at most **2** (equivalently Gromov hyperbolicity <=1 in the half-difference convention). See also Wu–Zhang, *Hyperbolicity and Chordality of a Graph*, EJC 18 (2011), P43, Theorem 1.

Fix a simplicial diametral pair a,b, d(a,b)=h, and any x,w. With p=ecc(x), the four-point inequality gives

    h+d(x,w) <= 2+max(d(x,a)+d(w,b), d(x,b)+d(w,a))
                <= 2+p+max(d(w,a),d(w,b)).

Thus if p<=h-3, at least one of a,b has distance to w >= d(x,w)+1. It follows pointwise that

    (2^d(a,w)+2^d(b,w))/2 >= 2^d(x,w).

Summing against the nonnegative D proves W(x)<=max(W(a),W(b)). Independently, if p<=floor(h/2), the triangle inequality d(a,w)+d(b,w)>=h gives the same conclusion by convexity of integer powers of two. Hence for h>=4 a strictly better nonsimplicial stack requires p>=max(h-2,floor(h/2)+1)>=3. Apply the separator estimate of Section 1. This proves Theorem A.

## 3. A one-unit improvement away from a simplicial endpoint

If z is simplicial and neither x nor w equals z, then

    d(x,w) <= d(x,z)+d(z,w)-1.

Indeed a shortest x-z path followed by a shortest z-w path is either a non-simple walk that can be shortened or a path whose two neighbors of internal z are adjacent. Thus r_s(w)>=2/m for w!=s, and if q<=2 then r_t(w)>=1/2 for w!=t. This holds regardless of components.

Assume now S={s,t}. Their distance is h and each nonsimplicial x has a minimal clique separator T placing them in different components, because each component must contain a simplicial and there are exactly two. Sort so p=d(x,s)>=q=d(x,t), and p=ecc(x). If p<=floor(h/2) or q>=3, the estimates above give W(x)<=max_S W. Otherwise q<=2 and h<=p+q imply p in {h-2,h-1,h}. For h>=4 the only remaining p<3 possibility is h=4,p=2, already disposed of. Thus m=2^p>=8.

### Case p=h

The local estimate gives 1+3/(2^h+1) <= 1+4/(2^h+4), since 2^h>=8.

### Case p=h-1

We have d(s,t)=p+1. For w not in K_t and w!=s, the strengthened ratio pair is at least (2/m,1). For w in K_t and w!=t it is at least (m/4,1/2). At w=s the pair is exactly (1/m,2); at w=t it is at least (m/2,1/4) since q<=2.

Use weight

    alpha=2m/((m+4)(m-2))

on s and 1-alpha on t. The two ordinary lower rows give the common value c=(m+2)/(m+4). The exceptional row w=s is no worse than the first ordinary row because alpha<=m/(m+1); the exceptional row w=t is no worse than the second because alpha>=1/(m+1). Both inequalities follow by substitution for m>=8. Hence W(x)/max_S W<=1/c=1+2/(m+2)=1+4/(2^h+4).

### Case p=h-2

Necessarily q=2. Because T is a clique, d(s,t)<=d(s,T)+1+d(t,T), whereas d(s,t)=p+2. The bounds d(s,T)>=p-1 and d(t,T)>=1 imply at least one of d(s,T)=p and d(t,T)=2 must hold (otherwise d(s,t)<=p+1).

If d(t,T)=2, its exterior ratio is >=2, and the exterior ratio of s is >=m/4>=2. The equal average gives >=1 everywhere (in each source component the other source's exterior ratio alone suffices). We may therefore assume d(s,T)=p, in which case the exterior ratio of s is >=m/2. For ordinary vertices outside K_t and !=s use (2/m,1); in K_t and !=t use (m/2,1/2). At s the pair is (1/m,4), and at t it is (m,1/4).

Use weight alpha=m/(m^2+m-4) on s. The two ordinary rows give c=(m^2-2)/(m^2+m-4). The exceptional row s is no worse since alpha<=m/(m+1), and t is no worse since alpha>=1/(2m+1); these follow by substitution. The upper ratio is

    1/c=1+(m-2)/(m^2-2) < 1+1/(m+1)=1+4/(2^h+4),

where the strict inequality is equivalent to m^2-m-2 < m^2-2. This completes the upper bound.

For sharpness use the Critic's explicit two-simplicial 2h+3-vertex interval graph and equal large demands at its designated vertices a,b, all other demands one. Its ratio has liminf at least 1+4/(2^h+4). Therefore the restricted supremum equals the displayed constant. In particular no new assumption of arbitrary zero demands is used; positivity holds at every finite parameter.

The case proof also applies to a nonsimplicial x whenever a simplicial diametral pair is separated by a minimal clique separator containing x and the larger x-to-endpoint distance is >=3; no restriction on the other simplicials is needed in that pointwise argument. The unresolved unrestricted case is when no such separated diametral pair exists (or both endpoint distances <=2).

## 4. Verification, scope, next obligation

[Exact diagnostics](../sims/diameter-exponential-agent3.py): NetworkX atlas and deterministic random chordal graphs/interval graphs, using only integer distances and Fraction coefficients. 2,725 connected chordal graphs of diameter >=2, 471 near-center pointwise hyperbolicity certificates, and 469 two-simplicial h>=4 pointwise case certificates PASS. These diagnostics are not an exhaustive proof of a universal result; Sections 1–3 establish the analytic claims.

Source links: [Brinkmann–Koolen–Moulton bibliographic record](https://ueaeprints.uea.ac.uk/id/eprint/21813/), [Wu–Zhang Theorem 1](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v18i1p43), [Sjöstrand Theorem 1](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v12i1n22). Scoped current literature search for chordal cover pebbling, simplicial support, hyperbolicity and diameter ratio (2026-12-02) retrieved the source target-pebbling papers and classical stacking/hyperbolicity inputs, not an earlier matching bound. This is not a comprehensive novelty verdict. Independent review requested; no change to the original Conjecture 7 review status or count.

The decisive next question is whether a maximizing x not lying in a minimal separator between a diametral pair can exceed the two-simplicial bound. Theorem A restricts such a counterexample to ecc(x) in {h-2,h-1,h}, with ecc h already below the proposed sharp bound; only h-2 and h-1 need analysis (and the radius exclusions of Section 2 still apply).
