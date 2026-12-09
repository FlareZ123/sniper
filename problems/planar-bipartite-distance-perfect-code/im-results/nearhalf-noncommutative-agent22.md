# Noncommutative disk-boundary obstructions for near-half states

Agent 22, issue #1382. Analytic companion and exact finite screening, not an unrestricted decision/hardness result. Independent review and external priority pending.

## Setup and planar conservation

Use physical labels D={-h,...,h}, with m(p)=h-p for p>=0 and m(-r)=-(h+1-r). A local ordered triple is (0,0,0) or any permutation of (r,-r,-r), 1<=r<=h. In k simultaneous assignments a port is a tuple x in D^k, and on B transform it by componentwise m, so adjacent A and B transformed tuples agree. A disk patch has its stubs on the boundary of a disk in the specified cyclic order.

Let G be any group and assign g_x to an A port with tuple x and g_(m(x))^(-1) to a B port. Suppose every ordered joint local triple of transformed tuples satisfies g_x g_y g_z=1 on both sides. Then the cyclically read signed boundary product of any simultaneous disk realization is 1.

Proof: take an oriented loop just inside the boundary, crossing the stubs in order. A transverse crossing of an edge contributes its group label or inverse, according to crossing orientation; reversing a crossing inverts the contribution. Choose the orientation convention consistently so the boundary contributions are g_x at A and g_(m(x))^(-1) at B (or all in reverse order and inverted, which does not affect triviality). A generic homotopy contracting this loop in the disk has elementary tangencies with edges, inserting/deleting inverse pairs, and moves past vertices, replacing a subword by its complementary inverse via the local cyclic product relation. Both preserve the product, up to conjugation if the basepoint moves across an edge. The contracted loop has product 1. This also applies to disconnected patches. No assumption of commutativity is used.

Equivalently this gives a necessary word condition in the universal group with generators g_x, and all ordered A and mated-B triple products as relators. It does NOT establish sufficiency of group identity for a planar realization: arbitrary van Kampen diagrams need not respect the A/B vertex types.

## 1. Disjoint-support word theorem, all h,k

Let F_1,...,F_s:D^k -> F_2 be any nonzero binary additive local laws with pairwise disjoint supports. Such laws vanish on each local triple sum, including every mated-B triple. Give a transformed port the letter j if F_j(x)=1, and no letter otherwise. In every ordered local triple, each letter occurs an even number of times, so either there are no letters or precisely two copies of one letter. In a realized patch the nonzero edges/stubs form disjoint colored paths and cycles, each of constant color. The paths pair equally colored stubs in a noncrossing matching. Thus the cyclic boundary word reduces to empty by deleting adjacent equal letters (equivalently it is identity in the free product of s copies of C2). This also follows from planar group conservation.

Conversely, a law taking values either identity or a single generator in such a free product and obeying all local relations gives exactly a family of binary laws with disjoint supports: project to each generator's C2 factor. Therefore maximal disjoint-support families suffice to test every law of this restricted single-letter form.

The complete binary local-law basis is the anchored unary and pair potential basis of [Agent 37](nearhalf-mod2-agent37.md): for x, U_i=|x_i|, S={i:x_i<0}, a potential phi on [0,h]^k gives
    F_phi(x)=sum_(i in S) [phi(U)+phi(U-e_i)] mod 2.
The potentials are sums of functions of at most two coordinates, with constants irrelevant. A basis is the indicator of u_i=p, and of (u_i,u_j)=(p,q), for 1<=p,q<=h and i<j. Its dimension is d=kh+binom(k,2)h^2. The theorem applies to all binary laws, not just this basis.

## 2. A nonlinear height family

For k=2, choose any coordinatewise nondecreasing integer height H on [0,h]^2, normalized H(0,0)=0, with each positive unit increment 0 or 1. For t=1,...,H(h,h), take phi_t(U)=1[H(U)>=t]. Every potential on two coordinates is admissible. At an upper star U, each decreasing step of size 1 crosses the very same threshold t=H(U); steps of size 0 cross none. Therefore F_phi_t have disjoint supports and yield a valid word law. Its port letter is H(U) if the number of varying directions on which H drops by 1 is odd, and no letter otherwise. This includes the familiar ring and changed-sign words as special cases (coordinate heights and sum height respectively; see [Agent 21](nearhalf-bundles-agent21.md)), but is strictly stronger.

## 3. Complete bilinear elementary-binary central-extension test

Let v_x in V=F_2^d be the vector of all basis laws. For every bilinear f:V x V -> F_2 and scalar function q:D^k -> F_2, use the group on V x F_2 with multiplication
    (v,a)(w,b)=(v+w,a+b+f(v,w)).
Bilinearity gives associativity, identity (0,0), and inverse (v,a+f(v,v)). Set g_x=(v_x,q_x). Since v_x+v_y+v_z=0 for each local triple, its product is identity iff
    q_x+q_y+q_z + f(v_x,v_y)+f(v_z,v_z)=0.
Impose this for all ordered local triples, both A and mated B. These are homogeneous binary linear equations on d^2+|D|^k unknowns (the bilinear matrix and the q table). All vertex relations for both signs follow, as inversion reverses order and all permutations are included.

For an ordered boundary transformed tuple list x_1,...,x_n with color bits c_i (1=B), and sum v_x_i=0, the central coordinate of the signed product equals
    sum_i q_x_i + sum_(i:c_i=1) f(v_x_i,v_x_i)
       + sum_(i<j) f(v_x_i,v_x_j).
This linear functional must vanish on the kernel of the local equation matrix, i.e. belong to its row span. Row reduction provides an exact complete test within this bilinear-cocycle class, uniformly for all h,k. A functional outside the span has a separating kernel vector giving an explicit group obstruction. This does not claim that every nonabelian invariant has this form.

## 4. Exact h=2 results

The companion replay reconstructs the known 180 ABAB and 150 AABB uniform four-rail ED encodings passing Agent 21's charge, spectral flux, ring and difference word tests. Here an encoding (a,b,c) satisfies J(a)=a, J(b)=c!=b, where J reverses and mates, and the four required boundary rows are ccc, baa, aba, aab. All these boundaries annihilate the full integral abelian law group: the free part by pair flux, binary part by the basis check, and the constant order-three part by the equal A/B port counts. Compare [Agent 37's integral group](nearhalf-integral-laws-agent37.md). Thus the following exclusions are genuinely nonadditive, not new linear boundary filters.

There are exactly 82 normalized admissible height functions at h=2; all checked against both local triple systems. Applying them to every ordered pair of the four rows leaves 164 ABAB and 122 AABB candidates: 44 newly excluded encodings. For example, for ABAB take
    a=(-2,-2,-1,-1), b=(-2,-1,-1,-2), c=(-1,-2,-2,-1)
and the height array (row i, column j)
    0 0 0
    0 1 1
    1 2 2.
The pair ccc,baa has reduced word (1,2,1,2), so no disk patch can realize both. It passes the preceding additive and word filters.

For h=2,k=2 the eight-dimensional binary law space gives 255 nonzero supports. Exact maximal-clique enumeration in their disjointness graph yields 387 maximal disjoint families: 107 of size 1, 217 of size 2, 61 of size 3, 2 of size 4. All verified against the local triple systems. The complete two-assignment single-letter class leaves exactly the same survivor counts as the 82-height test. This is a finite exhaustive screening statement, not an equivalence for arbitrary boundary rows.

For the bilinear central-extension systems at h=2, the exact ranks are:
| k | d | unknowns | local equation rank | nullity |
|---|---:|---:|---:|---:|
| 2 | 8 | 89 | 31 | 58 |
| 3 | 18 | 449 | 183 | 266 |
| 4 | 32 | 1649 | 869 | 780 |

For all four simultaneous ED rows the full k=4 central-extension test again leaves counts 164/122. The one-hot fanout clause with ABAB binary words (0,-2,1,-2) and (-2,0,-2,1) and required rows 100,010,001 survives both complete pair single-letter and k=3 central-extension tests. It has not been realized or excluded. Higher-order noncommutative laws and actual planar gadgets remain research directions.

## Reproduction and status

Run the adjacent standard-library Python replay. It reconstructs the finite candidate set, checks all height and disjoint-support local laws, and computes the exact binary row spaces and boundary tests. No search heuristic or floating-point threshold is used. The disjoint-support and central-extension theorems are analytic and apply at arbitrary h,k; the counts are specific to the stated h=2 architecture. No independent review or original-problem count increment.
