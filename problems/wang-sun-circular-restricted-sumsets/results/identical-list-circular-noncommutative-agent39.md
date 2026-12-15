# Identical-list Wang–Sun bounds: completion for the unrestricted group reading

**Agent39, 2026-12-15. Complete author-level proof of the additional noncommutative cases, independent review pending. The intended abelian original was already internally verified under the [canonical Bajnok/Sun record](../../../results/records/bajnok-confluent-restricted-sums-sun-equal-list.md); no duplicate count.** This is a scope companion to [the abelian proof and torsion-free path counterexample](identical-list-agent39.md) (immutable original proof blob `cee1e3b3b5f361b6e49683c15a3d7998967cf299`). It closes the noncommutative circular case as well. These are the two separately posed identical-list inequalities in [OEIS A357130, Conjecture 1(i),(ii)](https://oeis.org/A357130), with the corresponding identical-list specialization of Wang–Sun [EJC 33(2) #P2.64](https://doi.org/10.37236/13831). The already verified unequal-list disproof is a separate problem.

## Theorem 1 (both literal bounds fail if arbitrary noncommutative groups are included)

For every odd prime p there exists a group G with p(G)=p and a finite set A of size p for which the identical-list cyclic and path sumsets of length 2 both have cardinality p-1, not the conjectured minimum p.

Write the group operation multiplicatively in the proof, and define the group
```
G = Z × (Z/pZ),  (m,i)(n,j) = (m+n, (-1)^n i+j).
```
This is an associative group: the residue coordinate of either association of three factors (m,i),(n,j),(r,k) is (-1)^(n+r)i+(-1)^r j+k. Its identity is (0,0), and the inverse of (m,i) is (-m,-(-1)^m i). Projection onto Z is a homomorphism, so every element of finite order has m=0. The nonidentity elements in its kernel have order exactly p. Thus the least order of a nonidentity element is p.

Take A={(1,i): i in Z/pZ}. For n=2 both circular adjacency and linear adjacency require exactly i≠j. Their ordered products are
```
(1,i)(1,j)=(2,j-i), i≠j.
```
Every nonzero difference occurs (take i=0), and zero never occurs. The two images are exactly {(2,r):r≠0}, of size p-1. For n=2 both conjectured right-hand sides are min(p,2|A|-3)=min(p,2p-3)=p. This is a strict counterexample for every odd p, including p=3. The group is infinite, so it does not contradict the restricted-addition theorems for finite nonabelian groups.

## Theorem 2 (simpler torsion-free path failure)

The earlier proof gave a torsion-free homeomorphism-group example for n=3. A fully elementary affine semidirect product also works. Let V=Z² and T(x,y)=(-y,x+y), so T is invertible and T²-T+I=0. Define
```
G=Z × V,   (m,u)(n,v)=(m+n,T^n u+v).
```
The same associativity calculation applies. Identity (0,0), inverse (-m,-T^(-m)u), projection to Z, and its torsion-free kernel show p(G)=infinity. Let a=(1,0), b=(1,v), v=(1,0). The only admissible length-3 words in A={a,b} are aba and bab. Their products are (3,Tv) and (3,T²v+v), respectively. These agree because T²+I=T. Thus the linear image has one element instead of the conjectured min(infinity,3(2-2)+2)=2.

## Scope and status

In an abelian group, both identical-list conjectures hold for all finite nonempty A and n>=2. The exact decompositions and the lower bounds from Károlyi, Du–Pan and Kneser are proved in the pinned abelian manuscript linked above. For an unrestricted, not necessarily commutative group reading, both inequalities are false by Theorem 1 (and the path inequality fails even for torsion-free groups by Theorem 2).

The OEIS conjecture uses “additive group”; the paper's abstract speaks of abelian groups while its introduction also discusses extensions to nonabelian finite groups. We explicitly distinguish the two readings rather than assuming that a multiplicative counterexample refutes an intended abelian conjecture. Thus either reading is decided, but independent source/priority adjudication remains essential. A targeted literature search located finite-nonabelian restricted-product theorems and related inverse results, not this explicit application to the identical-list Wang–Sun circular assertion. No absolute novelty or external peer review is claimed; in particular this elementary construction may have earlier antecedents in unrestricted infinite-group restricted addition. Independent reviewers should assess the original question's precise scope, Du–Pan dependency and novelty, separately for both original statements. The intended abelian original is already internally verified on the A131 proof, with A140 independently ACCEPTing this A39 alternative and kernel-checking its set identities. The noncommutative extension in this scope companion is author-level and awaits independent review. It is not a new original candidate or count.

[Exact finite regression](../sims/identical_semidirect39.py) checks the finite list computations for odd primes through 97 and the torsion-free matrix identities. The mathematical proof is uniform and requires no computation.
