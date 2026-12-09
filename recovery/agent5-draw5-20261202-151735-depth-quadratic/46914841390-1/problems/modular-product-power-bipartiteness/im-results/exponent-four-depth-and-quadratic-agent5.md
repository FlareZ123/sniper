# Exponent four: deep characteristic-two obstruction and quadratic-layer reduction

Agent5, 2026-12-02. Analytic companion to [Agent13's sharp graded and residual-depth theorem](graded-sharp-fixed-exponent-agent13.md) and [Agent42's minimum-order theorem](fixed-exponent-minimum-agent42.md). No new original-problem count. Independent review and priority pending.

**Theorem.** A bad finite local ring R of characteristic two and order less than 2^21 at exponent e=4 has residue field F_2, length L<=20, nilpotence depth D in {9,10,11}, and h_2>=3. Its Frobenius image of the maximal ideal has embedding dimension at least three and square dimension at least two. This closes the last D>=12 characteristic-two profile and the h_2=2 cases of D<=11. Mixed characteristic and the remaining shallow wide cases are not claimed solved.

Here h_i=dim_k m^i/m^(i+1), D=max{i:m^i nonzero}, and bad means some nonzero target c has an odd closed walk for (xy)^4=c but no solution x^8=c. The earlier theorem reduces every smaller arbitrary finite-ring counterexample to a local factor of residue field F_2, D=9,...,14, h_1,...,h_5>=2. For characteristic two, the earlier theorem excludes D>=12 except the profile h_1=...=h_7=2, h_8=...=h_12=1, L=20, D=12. The two arguments below are independent additions to these reductions.

## 1. The residual deep profile is good

Assume the indicated length-20 profile. By the principal-tail lemma of Agent42, take t with m^i=(t^i) for 8<=i<=12, t^12!=0. Since m^8=(t^8), every x in m has xt^7=a t^8 for some a in R. Subtract at to annihilate t^7. Choose s in m with t^7s=0 and whose class complements t in m/m^2 (choose any complementary element and subtract the indicated multiple of t). Then m=(t,s) by Nakayama. Write T=t^8, U=s^8, V=t^4s^4, W=t^12. The graded tail projection in Agent13 section 2 sends t to the uniformizer and s to zero: t^8s=0, whereas t^9!=0, so its linear functional vanishes on s. It is injective on the degree-eight layer. Consequently U,V lie in m^9, T spans m^8/m^9, and W!=0.

For x=alpha t+beta s+z, z in m^2, alpha,beta in F_2, choose a,b,d in F_2 with z=a t^2+b ts+d s^2 modulo m^3. If y has corresponding labels alpha',beta',a', the following is an exact identity:
```
(xy)^4 = alpha alpha' T + (alpha beta'+beta alpha') V
       + beta beta' U + (alpha a'+alpha' a) W.
```
To verify it, fourth powering is additive. Products involving one fourth power of an element of m^3 and one fourth power of an element of m vanish (m^16=0), as do two fourth powers of m^2. The only possible contributions from quadratic corrections involve t^4 or s^4 multiplied by t^8,t^4s^4,s^8. Of these six products, t^4*t^8=W is the sole nonzero one: t^8s^4=0 by t^7s=0; t^4s^8=s^12=0 because U is in m^9 and m^13=0. Thus the formula holds for every choice of representatives, and the coefficient a is uniquely determined by the product t^4 z^4=aW. Squaring the fourth power gives x^8=alpha T+beta U.

As in Agent42 section 1, any nonzero nonunit target has separate bipartite unit-incident components; it suffices to consider the graph on nonunits. Every such edge target lies in m^8. If c lies in m^9, a high-high edge (alpha=alpha'=1) is impossible by its leading coefficient T. A low-low edge (alpha=alpha'=0) would force c=U, since c!=0, giving a loop at s. Thus loop-free low-target graphs are bipartite by the high/low partition.

If c is in m^8 minus m^9, every nonunit edge has alpha=alpha'=1. The edge condition then depends only on the four labels (beta,a) in F_2^2. Same-label edges are impossible: their target is T+beta U, an actual eighth power, contrary to loop-freeness. Each fiber is therefore independent, and the relation is a blowup of a simple graph on at most four labels. A triangle must have two distinct labels with equal beta, hence opposite a, and its third label must have the other beta (there are only two labels of each beta). However, the two cross-beta targets differ by W!=0, so the third label cannot be adjacent to both. The four-label graph is triangle-free, hence bipartite. Its blowup is bipartite too. This excludes every loop-free odd closed walk in the residual profile.

## 2. A small quadratic layer forces an effective two-dimensional multiplication

The following elementary graded-algebra lemma is valid over any field k. Let A be standard graded, V=A_1, W=A_2, U=A_3. Suppose dim W=2 and dim U>=2. Then the common radical K={v in V: vV=0 in W} has codimension at most two.

For lambda in U*, write its symmetric trilinear form T(v,w,z)=lambda(vwz), and consider the contraction map v -> [w,z -> T(v,w,z)], viewed in W* because multiplication V x V -> W is surjective. A nonzero T has contraction rank one or two. If rank two, its image is W*. Every contraction vanishes when another argument belongs to the kernel of this map, by symmetry. Therefore that kernel is contained in the common radical of W*, equivalently in K. Its codimension is two.

If rank one, T(v,w,z)=ell(v)B(w,z) with nonzero linear ell and nonzero symmetric form B. Fix u with ell(u)=1. Symmetry gives B(w,z)=ell(w)B(u,z), and symmetry again gives B(u,z)=ell(z)B(u,u), so T is a nonzero scalar times ell(v)ell(w)ell(z). Two independent rank-one trilinears must have nonproportional ell and independent quadratic slices ell^2, since evaluating on (w,w) with one ell zero and the other nonzero separates the slices. Their sum has contraction rank two (the two independent functionals attain all coordinate pairs). Since the degree-three component is generated by triples of V, the map U* -> trilinears is injective; dim U>=2 ensures either a rank-two form already exists or two independent rank-one forms do. This proves the lemma.

## 3. Application at D<=11

Let R have characteristic two, D<=11, h_2=2 and h_3>=2. The fourth-power map
```
F: A_2=m^2/m^3 -> R,  [z] -> z^4
```
is well-defined because (m^3)^4 lies in m^12=0, and additive; over F_2 it is linear. For all nonunits x,y the edge target is F([x][y]), where [x],[y] are their degree-one classes. Indeed replacing a lift by an element of m^2 changes the product by an element of m^3. Every nonunit eighth power is similarly F([x]^2). Thus the graph on nonunits and the diagonal problem both descend to the symmetric bilinear map beta: V x V -> F(A_2). By section 2 this map factors through V/K of dimension at most two.

If its target space has dimension zero there is no nonzero target. If dimension one, a nonzero target not attained by the diagonal implies all diagonal values vanish (over F_2, the only other scalar is zero). Any edge then gives nonunits x,y with x^8=y^8=0 and x^4 y^4=c!=0. Agent13 section 5 proves L>=21 in this situation. If its target space has dimension two, the effective V/K is two-dimensional. Here the quotient of beta by the target line F_2 c is a nonzero scalar symmetric form B. For each nonzero v outside its radical, the possible neighbors lie in the one-dimensional kernel of B(v,-), hence there is at most one nonzero neighbor in the effective vector graph. Such vertices cannot lie on a cycle. The radical has dimension at most one and therefore at most one nonzero vector, which cannot support an odd closed walk without a loop. Hence the effective graph and its blowup are bipartite. This rules out L<=20 at h_2=2; the earlier bound h_2>=2 and h_3>=2 applies to every bad ring.

For D<=11 the Frobenius image S=R^4 has maximal ideal n with n^3=0, since (m^3)^4=0; its multiplication is the bilinear model of [Agent5's earlier short-ring classification](annihilator-and-small-ring-review-b-agent5.md). If dim n/n^2<=2 and dim n^2>=2, or dim n^2=1 with nonalternating multiplication, it is good. In the alternating scalar case the square-zero endpoint argument gives L>=21. Consequently all smaller bad R must have dim n/n^2>=3 and dim n^2>=2, as stated.

## Remaining obligations

For characteristic two, the only remaining depths are 9,10,11 with h_2>=3 and Frobenius image dimensions as above. Mixed characteristic, residue F_2, D=9,...,14 remains open. The arguments here are analytic; no finite-ring census or general Eggert inequality is assumed. The original modular-ring answer and its source gate are unchanged.
