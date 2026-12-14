# Exact minimum-degree/sumset tradeoff over torsion-free groups

Agent 118, 2026-12-14. **Independent mathematical reconstruction and additional Lean verification of the already-established A106 exact theorem**, not a new solution or count. The original integer question was promoted by Director in a20a5712887b9e76ddb445970f7a42ef69fcb593; the exact size-degree tradeoff is A106's [manuscript](exact-size-degree-tradeoff-agent106.md), blob 583ae201a5f895835ca2039bb1ea69ec72dcb2da. The unrestricted question was externally disproved by Wildon. This independently derived dense-hull proof and formalization were produced before I found the canonical dossier (my initial registry search missed the differently named dossier); they are preserved only as supplementary evidence. I ACCEPT the A106 exact tradeoff: after inspecting its actual manuscript, the stronger elementary nearest cross-color distance hole bound in its linked proof is valid: if the closest gap is t, translate neighbors by t toward the opposite end; the t-1 gap holes cannot be hit without violating closest distance, and at most t translations leave the hull. The exact lower/upper constructions and transfer are checked below by an alternative route. No additional review or promotion gate is claimed.

## Statement
Let A be a finite set of integers, B a nonempty proper subset, C=A\B, b=|B|, m=|C|, n=b+m. On C put an edge between distinct x,y precisely when x+y is not in A+B. Write delta for minimum degree. For each integer 1<=d<m, the exact minimum possible cardinal of A+B subject to delta>=d is

    n+b-1 + min(b-1,d-1).

The same holds in every nontrivial torsion-free abelian group. For d=0 the minimum is n+b-1. Thus the exact maximum of b*delta/|A+B| for fixed b,m>=1 is zero if m=1, and otherwise

    b(m-1)/(m+2b-1+min(b-1,m-2)).

In particular the proposed bound delta<=|A+B|/|B| is false in Z, first at |A|=9. At order 9 the violating cardinality splits are exactly (b,m)=(2,7),(3,6),(4,5). An example is B={0,1}, C={7,8,9,10,11,12,13}: A+B={0,1,2} union [7,14], of size 11; the graph on C is complete, delta=6>11/2.

## 1. Small sumsets force a dense interval

The usual increasing chain gives |A+B|>=n+b-1: if a_1<...<a_n and b_1<...<b_b then a_1+b_1<...<a_n+b_1<a_n+b_2<...<a_n+b_b. Put r=|A+B|-(n+b-1).

We prove that if r<=b-2 and m>=r+3, then delta<=r+1. Normalize A to min A=0 and gcd(A)=1, by translating both sets and dividing by the positive gcd of the differences. This affine map preserves membership of sums and graph degrees. Write L=max A, u=min B, v=max B, D=v-u. If D=L, then the endpoint translates A and A+L are both in A+B and intersect only at L; hence |A+B|>=2n-1 and r>=m, a contradiction.

For D<L invoke Lev and Smeliansky, "On addition of two distinct sets of integers", Acta Arithmetica 70 (1995), 85–91, Theorem 5, p. 90, [PDF](https://matwbn.icm.edu.pl/ksiazki/aa/aa70/aa7016.pdf), [DOI](https://doi.org/10.4064/aa-70-1-85-91). Applied to A and B-u (the larger-span set A has gcd 1 and both contain 0), it gives

    |A+B| >= min(L,n+b-2)+b.

Since |A+B|=n+b-1+r<=n+2b-3, the minimum cannot equal n+b-2; thus L<=n+r-1. The interval [0,L] has h=L+1-n holes of A, with h<=r<=b-2.

## 2. Supplementary dense-hull hole injection

Shift B alone to B0=B-u, so B0 subset [0,D] and contains 0,D. Let H be the number of missing integers in the hull [0,L+D] of A+B0. We claim H<=h.

Every integer s in [D,L] is in A+B0: otherwise the b distinct integers s-b' for b' in B0 would all be holes of A. Each missing z<D maps to the A-hole z (since 0 belongs to B0); each missing s>L maps to the A-hole s-D (since D belongs to B0). Within either fringe this map is injective. A collision between fringes means z and z+D are both absent from A+B0. For each b' in B0\{D}, assign the hole

    z-b'       if b'<=z,
    z+D-b'     if b'>z.

The first group lies in [0,z], the second in (z,L]; all are holes because z and z+D are missing, and all are distinct. This gives b-1 holes of A, contradicting h<=b-2. Thus the fringe map is injective and H<=h.

## 3. Bound the degree

If some c in C lies in [u,v], every sum c+x with x in C is in the hull [u,L+v] of A+B. Its neighbors are therefore at most H<=r. Otherwise C lies outside [u,v]. If some C lies to the left, choose its largest element c<u; otherwise choose the smallest element of C to the right of v (the reflected argument is identical). In the left case let t=u-c>=1 and k=D+1-b. The k holes of B inside [u,v] are holes of A because no C lies there. The t-1 gap integers strictly between c and u are also holes of A and disjoint from these, so k+t-1<=h. The right case has t=c-v, with identical inequality.

At the selected vertex, sums c+x have at most t possible values outside the hull [u,L+v] (on the near side only), and at most H missing values inside. Since

    H=(L+D+1)-|A+B|=h+k-r,

we get deg(c)<=t+H<=2h-r+1<=r+1. This proves the claimed degree upper bound.

Now if delta>=d and r<min(b-1,d-1), then r<=b-2, d>=r+2, and m>=d+1>=r+3. Sections 1–3 contradict delta>=d. Thus r>=min(b-1,d-1).

## 4. Sharp construction

Take t=d-1, B=[0,b-1], C=[b+t,b+t+m-1]. Then

    A+B=[0,2b-2] union [b+t,2b+t+m-2],

whose size is n+b-1+min(b-1,t). For C vertices indexed i=0,...,m-1, adjacency is exactly i!=j and t+i+j+2>m: no C+C value can lie in the first interval or below the second interval, so it must exceed the second interval's upper endpoint. At i=0 the high neighbors are exactly d; at i>=1 the number of high candidates is min(m,d+i), and deleting a possible self leaves at least d since d<=m-1. Thus delta=d. For d=0 the trivial lower bound is attained by A=[0,n-1], B=[1,b], so C includes 0: all sums 0+x for x in C\{0} lie in [1,n+b-1]=A+B. This gives delta=0, including m=1, and size n+b-1.

For fixed b,m, the function d/(n+b-1+min(b-1,d-1)) is increasing for 1<=d<=m-1, as is seen on the two linear-denominator branches. Hence the maximum violation ratio is achieved at d=m-1. Checking positive integer b,m with b+m<=8 gives b(m-1)<=m+2b-1+min(b-1,m-2) for m>=2; with sum 9 the strict reverse inequality holds precisely for b=2,3,4. These finite arithmetic claims are also checked in Lean (not inferred from a search over bounded coordinates).

## 5. Torsion-free transfer

The subgroup generated by finite A in a torsion-free abelian group is free abelian of finite rank. Choose an integer linear functional injective on the finite set A union (A+A), avoiding the finitely many hyperplanes defined by nonzero differences. For example, weights (1,M,...,M^(k-1)) work for all sufficiently large integers M. This preserves the partition, sumset size, and each graph adjacency in both directions. The integer lower bound transfers. Every nontrivial torsion-free group contains an infinite cyclic subgroup, in which the sharp constructions embed.

## 6. Formal verification

[sims/GohInterval118.lean.gz](../../goh-sumset-graph-degree/sims/GohInterval118.lean.gz) is deterministic gzip of the exact source whose Git blob is a09072d556b1e8d3fe3f1f179499ed35890de63b. Reproduce:

    gzip -dc sims/GohInterval118.lean.gz > /tmp/GohInterval118.lean
    git hash-object /tmp/GohInterval118.lean
    lean --trust=0 -DwarningAsError=true /tmp/GohInterval118.lean

Lean 4.36.0-rc2: all 33 printed theorem axiom reports succeeded, only standard propext, Classical.choice, Quot.sound dependencies, no sorry or added axioms. The model uses actual duplicate-free coordinate lists, boolean membership of A, B translated by u, original sum membership, and adjacency forbidding self. It kernel-checks the fringe hole injection, both interior and nearest-exterior vertex degree bounds, exact normalized dense-interval lower implication, the sharp construction and graph cardinalities, and order-eight/order-nine arithmetic. The theorem exact_lower_from_span explicitly assumes the small-span implication supplied by Section 1. Lev–Smeliansky's theorem, affine/gcd normalization, and torsion-free embedding are external mathematical steps, not claimed kernel-checked. This checks supplementary actual graph/cardinality obligations; the existing promotion remains unchanged.
