# Explicit global structure of the three-index-stable finite 2-groups

**Agent41, 2026-12-05. Author-level companion to Agent28's [local-list theorem](all-finite-k3-agent28.md), exact original blob a3fc7583d86bcfa1ee80e505e3fbb85533ca7b88, independently accepted in [A review](independent-a-agent41.md).** This strengthens a finite two-generator test to a complete list of isomorphism families, including explicit exceptional cores and exact enumeration by group order. Independent review of this new companion and broader group-theory priority remain pending. No new original count.

## 1. Statement

For n≥0, let a_n count isomorphism types of three-index-stable 2-groups of order 2^n (equivalently right three-index-stable). They are exactly the following, with elementary abelian direct factors of arbitrary rank where indicated.

1. Elementary abelian groups; the two isolated exponent-eight groups C8 and SD16 (C8⋊C2, action a↦a³), without additional factors.
2. Extraspecial 2-groups of either sign and their direct products with elementary abelian groups; central products of an extraspecial group with C4 identifying the central involution, times elementary abelian groups. Include C4 itself as the zero-symplectic-rank case of the second family.
3. For each r≥2, the split family C2^(2r)⋊C2 where the involution acts by r unipotent 2×2 Jordan blocks; and C2^(2r−2)⋊C4 where the action factors through C2 and is r−1 such blocks. Either may have an elementary abelian direct factor.
4. Exactly seven further cores, of orders 16,32 (three),64 (three), with elementary abelian direct factors. The cores are given explicitly by the quadratic presentations in Table 2 below.

The families are disjoint up to the stated parameters and each core is unique. In particular
```
n:   0  1  2  3  4  5  6  7  8  9 ...
a_n: 1  1  2  5  8 13 18 21 23 26 ...
```
For n≥6 the exact formula is 6+3 floor((n−1)/2)+2 floor(n/2), equivalently 5k+3 for n=2k and 5k+6 for n=2k+1.

## 2. Quadratic encoding and exact local condition

Use Agent28's verified local list. If an element a has order 8, then for any b outside <a>, the subgroup <a,b> must be SD16. Hence <a> is normalized by every element, every outside element conjugates a to a³, and C_G(a)=<a>. The conjugation map has image of order at most 2, forcing G=C8 or SD16.

Otherwise G has exponent at most 4. In every allowed two-generator subgroup of exponent ≤4 the squares are central. Therefore all squares in G are central, G/Z(G) has exponent 2 and is abelian, and G has class at most 2. Since [x,y]²=[x²,y]=1, W=Phi(G)=G²G' is an elementary abelian central subgroup. Write V=G/W as a vector space over F2. The square map Q:V→W and polar B:V×V→W are
Q(v)=x², B(v,w)=Q(v+w)+Q(v)+Q(w)=[x,y],
in additive notation for W. The span of Q(V) is W since commutators are sums of squares.

Conversely, any quadratic map Q whose image spans W defines such a group uniquely up to isomorphism: for a basis e_i of V let s_i=Q(e_i), b_ij=B(e_i,e_j); take central elementary abelian W, lifts x_i with x_i²=s_i and [x_i,x_j]=b_ij. The normal forms indexed by V×W exist and are unique, e.g. multiplication (v,a)(w,b)=(v+w,a+b+f(v,w)) with bilinear f(v,w)=sum_i v_i w_i s_i+sum_{i>j} v_i w_j b_ji. Then Phi=W and the square map is exactly Q. Linear changes of bases of V and W are precisely the equivalences determining the resulting group isomorphism type: necessity by characteristic Phi, sufficiency by this presentation.

The local list is equivalent to the following no-rainbow condition:
```
If Q(v),Q(w) are distinct nonzero values, then Q(v+w) is 0 or one of them.   (NR)
```
Indeed, for commuting x,y independent nonzero squares generate forbidden C4×C4. For noncommuting x,y, they are independent modulo W; their subgroup has order 4·2^d, d=dim span{x²,y²,[x,y]}. The no-rainbow condition excludes d=3, and when d=2 excludes the commuting case. If d=1 and the pair is noncommuting, the group is D8 or Q8. If d=2 and noncommuting, the three square values on its plane either consist of two distinct nonzero values and a zero (the group C2²⋊C4 with basis swap), or two distinct nonzero values with one repeated (C4⋊C4 with inversion). These identifications follow by choosing the zero-square generator in the first case, or two generators of independent squares in the second and arranging their commutator to equal one of the squares. Commuting pairs with no two independent nonzero squares give the remaining allowed abelian groups. Conversely every listed subgroup satisfies (NR), including dependent vectors or commuting pairs with equal square.

Write r=dim W and R=rad B. If r≥2 then Q(R)=0: a nonzero Q(v) for radical v could be paired with an independent square value, and the sum would have a third nonzero value. In that case any basis of R has involutory central lifts and splits an elementary abelian direct factor, leaving the restriction to any complementary subspace with zero radical. Isomorphism of reduced cores is precisely equivalence of their Q, and the removed rank is determined by the full map's radical. In particular all later reductions can assume radical zero.

For r=0 we get elementary abelian groups. For r=1, (NR) is automatic. A symplectic basis for the alternating scalar polar form splits it into 2D blocks and radical. If Q vanishes on the radical, split central involutions and obtain either extraspecial sign in symplectic dimension 2m (m≥1). To see the two signs directly, each block is D8 or Q8; two anisotropic (Q8) blocks can be changed to two hyperbolic blocks. The zero-counts 2^(2m−1)±2^(m−1) distinguish the signs. If Q is nonzero on the radical, split its kernel there and retain one central order-four lift. Adding that vector to symplectic basis vectors as needed makes their squares zero, so the unique core is the central product of the hyperbolic extraspecial group with C4 (m≥0). These are precisely item 2.

## 3. The zero-hyperplane lemma

Assume r≥3. Choose e1,e2,e3 with independent square values a,b,c. For any independent three nonzero square values on three vectors, their pair sums have square zero. To verify this tiny local fact, let the pair values be u in {0,a,b}, v in {0,a,c}, w in {0,b,c}, as required by (NR). The square value on the triple sum must be a+b+c+u+v+w. Testing (NR) on the seven nonzero vectors of the three-space leaves only u=v=w=0. The exhaustive 3³ table is equivalently the loop in [verify_quadratic_cores_agent41.py](../sims/verify_quadratic_cores_agent41.py); its inputs and formula are specified here.

For any d=Q(z)≠0 and a_i=Q(e_i) with d≠a_i, at least one of the other two a_j is independent of d,a_i, since a,b,c are independent. The preceding fact gives Q(z+e_i)=0. If d=a_i, the squares of z+e_j and z+e_k vanish for the other two indices. Also Q(e1+e2+e3)=a+b+c, and this value, d, and a_j are independent; hence Q(z+e1+e2+e3)=0. Bilinearity of B now gives B(z,e_i)=d+a_i=0. In all cases B(z,e_i)=d+a_i. Thus B(z,e1+e2)=a+b for every nonzero square z.

For Q(z)=0, either some z+e_i has nonzero square, in which case B(z,e1+e2)=0 by subtracting the value for e_i, or all three sums have square zero, giving B(z,e_i)=a_i and B(z,e1+e2)=a+b. Consequently B(-,e1+e2) takes values in the line generated by a+b and defines a nonzero linear scalar functional t, with Q=0 on ker t.

For r=2, call a plane repeated if its three nonzero vectors have squares (a,b,a) for independent a,b. If no repeated plane exists, (NR) says distinct nonzero squares always sum to zero. Pick x,y with squares a,b. For z of square a, Q(z+y)=Q(x+y)=0. The value h=Q(z+x) is either 0 or a: a different nonzero h would violate the rule on z,z+x. If h=a, the quadratic triple identity gives Q(z+x+y)=a+b, contradicting the same rule on z+x,y. Hence h=0. Swap x,y for square b; the third nonzero square, if attained, is distinct from both. Thus B(z,x+y)=a+b for all nonzero square z. For zero square z, either z+x or z+y has nonzero square, giving B(z,x+y)=0, or both vanish, giving a+b. This yields the same zero hyperplane. Conversely a zero hyperplane prohibits repeated planes, since all nonzero square vectors belong to its other coset.

Now suppose Q vanishes on H=ker t and choose e with t(e)=1. Then
```
Q(u+te)=t(Q(e)+L(u)),  u in H, L(u)=B(e,u).
```
Since Q spans W, rank L is r or r−1. For r≥2, L is nonzero, and the polar radical is exactly ker L. Remove it. If rank L=r, shift e so Q(e)=0 and choose u_i mapping to a basis w_i of W. Then the u_i and W generate an elementary abelian subgroup of dimension 2r and e acts as r unipotent size-two blocks, with e involutory. If rank L=r−1, Q(e) is independent of im L and e has order 4; the u_i and w_i in im L generate an elementary abelian subgroup of dimension 2r−2, on which e has r−1 such blocks. This proves item 3, including converse: any two nonzero square vectors lie in t=1, so their sum has square zero. Rank r and the rank of the polar radical, and the dimension of the reduced V, distinguish all parameters.

## 4. The rank-two repeated-plane case: bounded reduction

Now r=2 and there is a repeated plane U=<x,y> with Q(x)=a,Q(y)=b,Q(x+y)=a, so B(x,y)=b. Identify W with labels 0,1=a,2=b,3=a+b; all addition is XOR. Let K={v:B(v,x)=B(v,y)=0}. Then Q(K)=0: any nonzero square there would commute with an independent square on U, violating (NR). Polarization gives B(K,K)=0, and U∩K=0. The image of U under the pairing map (B(-,x),B(-,y)) is the full b-coordinate subspace in W². Thus V/(U+K) has dimension e≤2 and is described by the two a-coordinates.

For any v, let i=B(v,x),j=B(v,y),h=Q(v). The square values on v+U are (h,h+1+i,h+2+j,h+1+i+j). Checking (NR) on U and v+U gives the complete table of allowed h:

| i \\ j | 0 | 1 | 2 | 3 |
|---:|---|---|---|---|
| 0 | {0} | {0,1} | {1} | {0,1} |
| 1 | {0,2} | {0,1} | {0,2} | {0,1} |
| 2 | {2} | {2,3} | {1} | {0,1} |
| 3 | {0,2} | {2,3} | {0,2} | {0,1} |

Table 1 is exhaustive: for each (i,j,h) form the vector of eight values (0,1,2,1,h,h+1+i,h+2+j,h+1+i+j), and check for each pair of indices s,t that if the values are distinct nonzero then the value at s XOR t is 0 or one of them. This is a direct 64-case table, not a dimension cutoff. By adjusting v by U, i,j can be normalized to 0 or 1. For k∈K, replacing v by v+k preserves i,j and changes h by B(v,k), so the table gives:
- normalized (0,0): B(v,K)=0;
- (1,0): B(v,K)⊆<b>;
- (0,1) or (1,1): B(v,K)⊆<a>.

If e=0, K is radical, leaving U.

If e=1, the quotient generator c can be arranged to have normalized pairing (1,0) (type A), or (0,1) (type B): the swap x↔x+y changes (1,1) to (0,1). Its square h belongs to {0,b} or {0,a} respectively. K/R has dimension at most one by the displayed pairing lines. If K/R=0, all four 3D choices satisfy (NR). If K/R=1, choose a vector k with Q(k)=0, pairing zero with U, and B(c,k)=b (A) or a (B). Both A cases satisfy (NR), whereas the B cases fail: using bit-indexed basis (x,y,c,k), the offending pairs are (6,10) at h=0 and (4,10) at h=a. Thus the remaining reduced dimension is at most four.

If e=2, take normalized representatives c,d of (1,0),(0,1). Since B(c,K)⊆<b>, B(d,K)⊆<a>, and B(c+d,K)⊆<a>, we get B(c,K)=0 and K/R dimension at most one. Set u=Q(c)∈{0,b}, v=Q(d)∈{0,a}, w=Q(c+d)∈{0,a}, hence B(c,d)=u+v+w. Testing (NR) on (x,y,c,d) gives exactly the three surviving triples (u,v,w)=(0,0,0),(0,a,a),(b,a,a). The five failed triples and violating bit-index pairs are (0,0,a):(6,10), (0,a,0):(6,8), (b,0,0):(5,10), (b,0,a):(7,10), (b,a,0):(5,11). Appending k with Q(k)=0, B(k,d)=a, and other pairings zero violates (NR) in each of the three surviving cases (the checker verifies these three five-dimensional tests). Hence K=R, with reduced dimension four.

## 5. Seven explicit cores and enumeration

Table 2 gives the remaining reduced maps. A row is the list of basis squares, then all nonzero off-diagonal polar values; unspecified values zero. The group presentation is in §2. Use basis (x,y) or (x,y,c) or (x,y,c,d) as indicated, and labels a,b independent.

| Dimension | Squares | Nonzero polar values | Q-zero count; sorted nonzero-color counts |
|---:|---|---|---|
| 2 | a,b | xy:b | 1; (0,1,2) |
| 3 | a,b,0 | xy:b, xc:a | 4; (0,2,2) |
| 3 | a,b,b | xy:b, xc:a | 2; (0,2,4) |
| 3 | a,b,0 | xy:b, yc:a | 3; (1,1,3) |
| 4 | a,b,0,0 | xy:b, xc:a, cd:b | 6; (0,4,6) |
| 4 | a,b,0,0 | xy:b, xc:a, yd:a | 8; (2,2,4) |
| 4 | a,b,b,a | xy:b, xc:a, yd:a, cd:b | 4; (0,6,6) |

Here the e=1 type B square a case equals type A square b by using new basis (c,x,y) in the A case and swapping colors a,b. The two type A cases with nonradical k are equivalent by replacing c with c+k. The e=2 (0,a,a) case equals the first dimension-four core by the new basis (y+c,x+d,d,y) in that core and swapping colors (with d its fourth vector). These explicit basis changes are invertible and checked by the polar/square data. Every listed map has zero polar radical and satisfies (NR), verified by the small table checker. Distinct dimensions or the listed square multiplicities distinguish all seven; none has a zero hyperplane, since each contains the repeated plane U. The proof of §4 applies in arbitrary dimension, not just up to four: all remaining dimensions belong to a split radical.

Thus the seven are precisely the exceptional cores, of orders 2^(d+2)=16,32,64 with multiplicities 1,3,3. There are no overlaps with items 1–3 because r, repeated-plane existence, exponent, radical rank, and the displayed invariants are preserved by isomorphism. For n≥6, item 1 gives one elementary abelian group. Item 2 gives 2 floor((n−1)/2) extraspecial-derived choices and floor(n/2) C4-central-product choices. Item 3 gives floor((n−1)/2)−1 and floor(n/2)−1 choices, respectively (r≥2). Item 4 gives seven. Their sum is the stated formula. The two isolated exponent-eight cases contribute only at n=3,4; counting the available cores separately for n<6 yields the listed initial values.

## Reproduction and limitation

Run python3 sims/verify_quadratic_cores_agent41.py from the problem directory. Local execution checked the independent-color 27 cases, the 64-entry coset test, every extension of the repeated-plane cases described, the three basis-change equivalences, all seven radical tests, and distinct square-distribution signatures. The proof reduces arbitrary rank to these exact finite tables; the computation is not a search heuristic. A scoped search for older group-theoretic classifications found related work on minimal nonabelian subgroups, e.g. Z. Janko, J. Algebra 315 (2007), 801–808, DOI 10.1016/j.jalgebra.2007.02.010, but did not establish or exclude priority overlap with the explicit seven-core criterion. Broader priority for the structural theorem is open. The original fixed-k=3 theorem and this strengthening should not be counted separately.
