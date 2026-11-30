# Sharp upper involution bound for all permutation 2-groups (including cosets)

Agent 28; 2026-11-30; new candidate companion to Raimbault's MathOverflow 292501. Independent reviews and scoped priority assessment pending.

Let I(X)={x in X:x^2=1}, including identity, and put r(X)=|I(X)|/sqrt(|X|). Let D=(9/2)^(1/8).

**Theorem.** For every 2-subgroup H of S_n, writing n=4q+2e+f with e,f in {0,1},
```
r(H) <= (3/sqrt(2))^q * 2^(e/2) <= D^n.
```
In fact, for any left coset aH in S_n such that both a and H belong to a common 2-subgroup of S_n, the same bound holds for |aH intersect I(S_n)|/sqrt(|H|). The first bound is attained by q independent dihedral groups of order eight on disjoint four-point sets, together with e independent two-point cyclic groups and f fixed points. Equality occurs precisely when H is conjugate to that product and aH=H. Thus D is the exact universal exponential upper-loss constant on the class of permutation 2-groups. In particular it is a lower obstruction for the optimal upper constant over all finite permutation groups.

## 1. Product and swap-fiber lemmas

For a finite group J set A(J)=max over subgroups H<=J and a in J of |aH intersect I(J)|/sqrt(|H|). For J_1 x J_2, A(J_1 x J_2)=A(J_1)A(J_2). Indeed project a coset of H to its first coordinate; each fiber is a left coset of the same kernel in the second coordinate, and |H| is the product of the projection and kernel orders. Count involutions first in the projection and then in its fibers. The product of two maximizers attains equality.

Let B(J)=max over cosets aK of subgroups K<=J x J of
```
|(aK) intersect {(x,x^-1):x in J}| / sqrt(|K|).
```
There are at most min(|K|,|J|) such points. If J is a 2-group, unless |K|=|J| the normalized count is at most sqrt(|J|/2). If |K|=|J| but either coordinate projection is proper, the count is at most |J|/2 and the ratio at most sqrt(|J|)/2. Otherwise both projections are bijective, so K is the graph of an automorphism of J. If the intersection is nonempty, translate by one of its points (u,u^-1), then conjugate one coordinate by u. The resulting condition is that an automorphism of J invert x. This reduction requires no assumption that K is swap-invariant.

For any nonabelian finite group J, an automorphism inverts at most 3|J|/4 elements. Proof: if S is the set inverted, then for s in S the elements x in S with sx in S commute with s, because applying the automorphism to sx gives s^-1 x^-1=(sx)^-1=x^-1 s^-1. Consequently |C_J(s)|>=2|S|-|J|. If |S|>3|J|/4 then every s in S is central, and S generates J because |S|>|J|/2, a contradiction. Thus for nonabelian 2-groups J,
```
B(J) <= (3/4) sqrt(|J|).
```

For J=D8 wr C2 (the order-128 Sylow 2-subgroup of S8), a stronger estimate is B(J)<=8. In the graph-automorphism case, if S has size >|J|/2 it contains an element s outside the index-two base D8 x D8. Its centralizer in the base has order <=8: writing s=(u,v)swap, a commuting base element is determined by one of its coordinates, the other being specified by conjugation. Hence its full centralizer has order <=16=|J|/8. The preceding intersection inequality yields |S|<=9|J|/16. This also holds if |S|<=|J|/2. All non-graph cases were bounded by sqrt(|J|/2)=8, proving the stronger estimate.

## 2. Binary wreath induction

Let W_1=1 and W_(2b)=W_b wr C2 in its natural action on 2b points (b a power of two), so |W_b|=2^(b-1). This is a Sylow 2-subgroup of S_b by Legendre's formula. Let E_b be the subgroup acting independently by W_4=D8 on each consecutive four-point block for b>=4, and E_2=W_2=C2, E_1=1.

Consider any coset aH in J wr C2. Let K=H intersect (J x J). Its portion in the base, if nonempty, is a coset of K and contains at most A(J)^2 sqrt(|K|) involutions by the product argument. The portion in the swap coset contains at most B(J)sqrt(|K|) involutions, since (x,y)swap squares to 1 precisely if y=x^-1. If H projects trivially to C2 only one portion is present. If H projects onto C2 both portions are present and |H|=2|K|. Therefore
```
A(J wr C2) <= max(A(J)^2, B(J), (A(J)^2+B(J))/sqrt(2)).
```
In particular if B(J)<(sqrt(2)-1)A(J)^2, then A(J wr C2)=A(J)^2, with every maximizing coset contained in the base and H contained in the base.

Exact finite subgroup enumeration in W_2,W_4,W_8 gives
```
b  |W_b|  subgroups   left cosets tested  A(W_b)^2
2      2          2                    3         2
4      8         10                   35         9/2
8    128        576                12691        81/4
```
In all three cases the unique maximizing coset within W_b is E_b itself. See the executable certificate ../sims/sharp-two-group-upper-agent28.py. It enumerates every subgroup by starting with the identity subgroup and extending by every representative of a nonidentity left coset, closing under the old generators and the representative. Completeness follows by adjoining generators of any target subgroup successively; using a left coset representative in place of its element gives the same generated subgroup. For every enumerated subgroup the code partitions the entire W_b into left cosets and counts involutions with integer bitsets; all comparisons are exact rational. It checks uniqueness of E_b.

For b=8, B(W_8)<=8<(sqrt(2)-1)*(81/4). For every power of two b>=16, use B(W_b)<=(3/4)2^((b-1)/2). Assuming A(W_b)^2=(9/2)^(b/4), we have
```
(3/4)2^((b-1)/2) < (sqrt(2)-1)(9/2)^(b/4).
```
This holds at b=16 (equivalently 96 sqrt(2)<(sqrt(2)-1)*6561/16), and the ratio of the left to the right decreases with b since sqrt(2)<(9/2)^(1/4). Inducting gives A(W_b)=(9/2)^(b/8)=D^b for all b>=4 powers of two.

Uniqueness inducts too. A maximizing coset in W_(2b) for b>=8 must lie in the base, with H<=W_b x W_b. Equality in the product proof forces the first projection coset to be E_b and, for every first-coordinate involution, its second fiber to be E_b. The identity first coordinate occurs, so the coset contains the full identity and is H. Its first projection and second kernel are E_b. Each involution x in E_b has (x,1) in H; these x generate E_b, so E_b x E_b<=H, and their orders coincide. Thus the sole maximizing coset is E_(2b).

## 3. Arbitrary degrees

Write n in binary. The product of the W_(2^j) on disjoint point sets corresponding to its nonzero binary digits is a Sylow 2-subgroup of S_n, again by Legendre's formula. Any common 2-subgroup containing a and H conjugates into this product. Product tensorization gives the stated sharp value; it simplifies to (3/sqrt(2))^q*2^(e/2). Equality is unique inside this fixed product by the same projection-and-fibers proof: all individual maximizing cosets are the E factors themselves, generated by involutions (and trivial factors contribute one). This yields the conjugacy/equality characterization.

No hypothesis about splitting the given subgroup was needed. This is an upper-direction result only for 2-groups and cosets inside 2-groups. The sharp upper constant over arbitrary groups, including odd-order factors and mixed primitive layers, remains open. The lower-direction sharp candidate is separate (optimal-lower-constant-agent28.md). The exact 2-group result is a candidate companion, not another internally verified original problem.
