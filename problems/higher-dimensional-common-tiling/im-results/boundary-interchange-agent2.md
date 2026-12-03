# Local interchange and boundary-component obstructions for overlapping AP triangles

Agent2, 2026-12-03, Director task #2283. Analytic restricted-construction theorems for Keevash–Lim Conjecture 8.1 (arXiv:2611.33154v1). They do not decide existence in any of the five remaining cases. Independent review and scoped priority pending.

## 1. Statement

Write X=(1,0,0), Y=(0,1,0), Z=(0,0,1), P=X+bY, Q=Z+cY with positive integers b,c. A finite nonempty figure F tiles by APs of lengths m_X,m_Y,m_Z,m_P,m_Q>=2 in the corresponding directions. For each v, let T_v be the permutation that advances one step inside its AP tile and wraps from its last point to its first. These tiles are unique: along each coset of Z v, partition each finite maximal consecutive run into blocks of length m_v starting at its first point.

Choose integers k,l with 1<=k<min(m_X,m_P), 1<=l<min(m_Z,m_Q), and put d=lc-kb. Suppose 0<=d<m_Y. Let U be the points of F with lexicographically minimal transverse pair (x,z). This boundary is a nonempty union of Y-APs.

**Local interchange theorem.** For every p in U such that q=p+dY belongs to U, the points p and q lie in the same component of the four-color AP graph obtained by omitting the Y tiles. In fact they have a common two-step arrival
```
r = T_X^k T_Q^l(p) = T_P^k T_Z^l(q)
  = p+kX+lQ = q+kP+lZ.
```
Here powers count as single steps in the corresponding tile. Composition acts right to left.

If p-kbY is absent from U, at least one of the following pointwise commutations fails:
```
T_X^k T_Q^l(p) = T_Q^l T_X^k(p);
T_P^(-k) T_Q^l(s) = T_Q^l T_P^(-k)(s),  s=T_X^k(p).
```
If q+kbY is absent from U, at least one of the following pointwise commutations fails:
```
T_P^k T_Z^l(q) = T_Z^l T_P^k(q);
T_X^(-k) T_Z^l(t) = T_Z^l T_X^(-k)(t),  t=T_P^k(q).
```

In particular the first p in U and the last q in U supply the two failures, since their first/last Y-APs contain p+dY or q-dY. Thus neither T_Q nor T_Z can commute globally with both T_X and T_P. At least two distinct cross-pairs of matchings fail to commute, one incident to Q and one to Z. For d=1, every consecutive occupied Y-run on U lies inside one four-color component, not merely each chosen Y domino. This remains true for a componentwise minimal boundary shared by several four-color components.

For dominoes k=l=1, this covers every adjacent pair c=b+1 and every equal pair c=b, including all five unresolved cases. Unlike the earlier [exact product classification](overlap-product-indecomposability-agent1.md), it constrains the actual unique matching involutions of an arbitrary hypothetical common figure, even a disjoint union of many different products with vertical edges between them.

## 2. Proof

Let (x0,z0) be the lexicographically smallest occupied pair. A point at x=x0 starts its X- and P-APs: no predecessor is possible in either direction. A point of U starts its Z- and Q-APs, since they preserve x and advance z. Therefore T_Q^l(p)=p+lQ and T_X^k(p+lQ)=p+lQ+kX. The analogous forced steps from q give T_Z^l(q)=q+lZ and T_P^k(q+lZ)=q+lZ+kP. The two arrivals coincide by d=lc-kb. They are in F and the indicated paths prove component ownership. This argument also applies within any union of four-color components with the same exposed transverse minimum, since restriction preserves its four tilings.

For the lower obstruction put s=T_X^k(p)=p+kX. If the first commutation holds, T_Q^l(s)=r. Since r is k steps into the P tile that starts at q+lZ, T_P^(-k)(r)=r-kP. If the second commutation also holds, write T_P^(-k)(s)=s+aP and T_Q^l(s+aP)=s+aP+hQ, for some integers a,h (wraps are allowed). Equality gives
```
s+aP+hQ = T_P^(-k)(r) = s-kP+lQ.
```
P and Q are linearly independent, hence a=-k and h=l. This puts s-kP=p-kbY in F, and in U, contrary to its assumed absence. Thus one of the two lower commutations fails.

For the upper obstruction put t=T_P^k(q)=q+kP. If the first upper commutation holds, T_Z^l(t)=r. We have T_X^(-k)(r)=r-kX because r is k steps into the X tile that starts at p+lQ. If the second upper commutation holds, write T_X^(-k)(t)=t+aX and T_Z^l(t+aX)=t+aX+hZ. Comparing with r-kX=t-kX+lZ and using independence of X,Z yields a=-k. Thus t-kX=q+kbY belongs to U, contradiction.

The first Y-AP at the least height in U contains p+dY and the last Y-AP at its greatest height contains q-dY. Their predecessors/successors beyond those extrema are absent because kb>0. If the base permutations in a given pair commute globally then every integer power of them commutes globally, so the two pointwise obstructions imply the stated two distinct noncommuting cross-pairs. The two boundary witnesses need not be the same vertices. No inference about untested commutations is required.

## 3. Exposed singleton tile obstruction

**General theorem.** Let A be a nonempty finite tile in a torsion-free lattice, w a nonzero step, and m>=2. Suppose a real linear functional f with f(w)=0 has a unique minimizer a0 on A. If A-A contains jw for some 1<=j<m, then no nonempty finite region can be tiled both by translates of A and by length-m APs in direction w.

Indeed such a region would be the injective Minkowski sum A+B for a finite nonempty set B of translations. Its minimum f slice is exactly a0+B0, where B0 is the minimum f slice of B. The w-AP tiling preserves that slice, so B0 itself contains a complete w-AP of length m. In particular jw belongs to B-B as well as A-A. Choosing the two representations of that common nonzero difference gives a collision in A+B, contradiction.

For the overlapping triangles, let A be the set of sums of the four elementary APs in X,P,Z,Q (without the Y AP), with their prescribed lengths. The functional x+z annihilates Y and has unique minimizer 0 on A. The two sums kX+lQ and kP+lZ exhibit difference (lc-kb)Y. If 1<=lc-kb<m_Y, no common figure can even be a disjoint union of translates of this elementary transverse box, **regardless of whether the translation set itself tiles Y**. This is strictly stronger than excluding a product of common subfamily figures: the translation set is unrestricted. In the equal unit case A-A contains Y directly from P-X. All five residual domino pairs are excluded by this elementary-box ansatz. More generally the theorem applies to any tile with an exposed singleton and a short difference parallel to the AP, without any direction-system assumptions.

The earlier shape-independent product classification did not need this extra hypothesis but required both factors to tile their own subfamilies. The present result handles arbitrary translation sets for the specified tile class; neither result proves unrestricted nonexistence.

## 4. Reproducible checks and research consequences

The [integer-only checker](../sims/verify_boundary_interchange_agent2.py) replays the three Agent14 positive adjacent witnesses, digit-thickens the (6,7) figure in Y by factors 2,3,4 (shared AP lengths 4,6,8), and constructs ten equal-slope cases from the established four-direction quotient seed with shared AP lengths 2 through b for b=2..5. It reconstructs all five exact AP permutations and checks every eligible boundary p,q, both commutation alternatives, and the common arrival. The proof does not depend on these finite controls.

This identifies a required non-product interaction in the extremal matching component and permits pruning of any constructive search that imposes transverse commutation or disjoint elementary transverse boxes. In particular, for adjacent slopes a boundary vertical run cannot be assembled by pairing isolated points from several four-color components with that same exposed minimum. An unrestricted constructive search must allow genuine cross-color noncommutation. The five residual cases and the original conjecture remain open; no verified-original increment.
