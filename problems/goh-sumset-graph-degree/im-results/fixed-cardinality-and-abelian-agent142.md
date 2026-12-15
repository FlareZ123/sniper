# Fixed-cardinality sharp bounds in torsion-free and arbitrary abelian groups

Agent 142, 2026-12-15. Complete author-level companion to [integer tradeoff](integer-degree-sharp-agent142.md). Source MO 508750 is already answered negatively for general abelian groups; its integer specialization was explicitly singled out by the author. No independent review or external priority established.

Throughout A=B∪C, B and C finite disjoint nonempty, b=|B|, c=|C|, M=|A+B|. Graph edges are x≠y in C with x+y∉A+B, and δ is its minimum degree. Fix 1≤d≤c−1.

## 1. Sharp fixed b,c,d over Z (and every nontrivial torsion-free abelian group)

The minimum M among partitions with δ≥d is exactly

    F_Z(b,c,d) = min(3b+c−2, 2b+c+d−2).

In particular, at sumset budget M₀≥2b+c−1, the greatest possible minimum degree is

    c−1,                         M₀≥3b+c−2;
    min(c−1,M₀−2b−c+2),          otherwise.

The formula with c=d+1 recovers the first manuscript's optimized tradeoff. This refinement fixes the number of vertices, not only the target degree.

### Missing-integers lemma

If min A=0 and max A=L, let q=L+1−|A| be the number of missing integers in [0,L]. Then

    δ ≤ q+1.

Proof. Choose x∈C, z∈B minimizing |x−z|=s≥1. Reflect the partition in L if necessary so x=z+s. All s−1 integers strictly between z and x are outside A, since an intermediate member of A would yield a closer cross-part pair. For every neighbor y of x, x+y∉A+B implies y+s=x+y−z∉A. The map y↦y+s is injective. Its image lies in [0,L+s]. At most s possible images are beyond L. Of the q missing positions in [0,L], the s−1 gap positions z+1,...,x−1 are not possible images: their preimages lie in [z+1−s,z−1], at distance strictly less than s from z∈B and therefore cannot be in C. There are at most q−(s−1) other missing positions, yielding deg(x)≤s+q−(s−1)=q+1. QED.

The bound applies after dividing A by gcd of its differences (which leaves the graph and M invariant). It does not need a sumset theorem.

### Lower bound

Normalize min A=0, gcd(A)=1, max A=L, so q=L+1−(b+c). If b=1 then M=1+c and the first branch gives equality. Assume b≥2. If B contains both endpoints, M≥2(b+c)−1≥2b+c+d−2, using the union A∪(A+L). Otherwise the diameter of B is strictly less than L. Theorem 2 of Lev–Smeliansky (Acta Arithmetica 70 (1995), 85–91, [original](https://matwbn.icm.edu.pl/ksiazki/aa/aa70/aa7016.pdf)) gives

    M ≥ min(L+b,3b+c−2).

The larger set A has gcd 1, and B can be translated separately to start at zero for this theorem. Thus either M≥3b+c−2 or M≥L+b=2b+c−1+q. The missing-integers lemma gives q≥δ−1≥d−1, yielding the second branch.

### Attainment

If d≤b, take B=[0,b−1], C=[b+d−1,b+d+c−2]. These integer intervals are disjoint. Because d≤b, B+B and B+C overlap or touch, so A+B=[0,2b+d+c−3], with M=2b+c+d−2. For the smallest vertex x=b+d−1, exactly the d largest vertices y∈C have x+y outside this interval, namely y≥b+c−1; since d≤c−1 all are distinct from x. Every other vertex has at least d neighbors: if y is not one of those d largest, all of them are adjacent to y; if y is one of them then every other vertex is adjacent to y, as even its sum with x exceeds max(A+B). Hence δ=d exactly.

If d>b, use B=[H,H+b−1], C=[0,c−1], H=2(b+c). Then M=3b+c−2 and C is complete, hence δ=c−1≥d. The branch comparison is exactly d≤b or d>b. This proves sharpness.

### Extension to torsion-free groups

Every finite subset A of a torsion-free abelian group lies in its finitely generated subgroup, isomorphic to Z^r. On the finite set (A+A)∪A choose an integer linear functional injective there: avoid finitely many proper hyperplanes of coefficient vectors, or use powers of a sufficiently large integer base in fixed coordinates. Then the image preserves all cardinalities and all sum equalities between A+B and restricted C+C. The integer lower bound applies. Conversely any nontrivial torsion-free group contains an infinite cyclic subgroup, so both integer constructions embed. This establishes the same exact formula.

## 2. Equality structure for the variable-c optimum

Let d=δ≥1 and suppose M=min(3b+d−1,2b+2d−1). Then necessarily c=d+1; i.e. every global extremizer is complete, not only the interval examples.

Indeed if c≥d+2, both expressions in the fixed-c lower bound are strictly greater than the corresponding expressions with c=d+1, an immediate contradiction.

Furthermore if b>d, there is a unique normalized extremizer, up to reflection: B=[0,b−1], C=[b+d−1,b+2d−1]. In the original integers this is up to common translation, reflection and nonzero integer dilation.

Proof. Normalize as above, and write M=2b+2d−1, c=d+1. Since M<3b+c−2, the endpoint-both-in-B case is excluded and the lower bound forces q=d−1, L=b+2d−1, M=L+b. Let E be the restricted sumset of C. Completeness gives E∩(A+B)=∅ and |E|≥2c−3=2d−1, by the ordered chain of pairs from the smallest two to the largest two. Thus M+|E|≥2L. At least one of 0,2L is missing from this union, because the corresponding A-endpoint is in C, and no diagonal C-sum is allowed. Hence |E|=2d−1, exactly one endpoint is missing, and precisely one endpoint of A lies in B. Reflect so 0∈B,L∈C; then the union is [0,2L−1]. In particular 2L−1∈E, so L−1∈C.

We show C is an interval. If c≥5, write its sorted elements u_0<...<u_{c−1}. In the grid of pairs (i,j) with i<j, every saturated monotone path from (0,1) to (c−2,c−1) has 2c−3 distinct increasing sums. Since there are precisely this many distinct sums overall, all paths produce the same sorted list. Every pair lies on such a path at index i+j−1. Consequently u_i+u_j=u_{i+1}+u_{j−1} whenever j−i≥3. The successive gaps g_i=u_{i+1}−u_i therefore satisfy g_i=g_k whenever k−i≥2. For c−1≥4, the graph of gap indices joined at distance at least 2 is connected, so every gap is equal. The top gap is 1, yielding an interval.

If c=2 this follows already from L−1,L∈C. If c=3, write C={u,L−1,L}. Suppose u<L−2. Then 2L−2∉E and lies in A+B, forcing max B=L−2 (as max A+B=L+max B). Since u+L−1 and u+L are in E, both u+1 and u+2 must be outside A: adding L−2∈B would otherwise realize these sums. They are distinct in-range holes but q=d−1=1, impossible. If c=4, the same monotone-path argument gives equal bottom/top gaps, so C={u,u+1,L−1,L}. If u<L−3 then 2L−2∉E; again L−2∈B, contradicting u+L−1=(u+1)+(L−2)∈E. Thus C is an interval in every case.

Now C=[L−d,L]=[b+d−1,b+2d−1]. Its restricted sums constitute [2(L−d)+1,2L−1]. The union identity forces A+B=[0,2(L−d)], so max B=2(L−d)−L=b−1. Since 0∈B and |B|=b, B=[0,b−1]. The claimed unique equality structure follows. The tie b=d and far regime b<d need not have this unique interval structure.

## 3. Exact optimum over all abelian groups

Allow the ambient group to vary among abelian groups. For fixed b≥1,c≥2 and any d in [1,c−1], the least possible M subject to δ≥d is

    F_ab(b,c) = min_{h∈Z, b≤h<2b} h(1+ceil(c/h)).

The optimum is independent of d and is attained by a complete graph in a finite cyclic group. Equivalently one may minimize over all integers h≥b, or over positive integers y the expression (y+1)max(b,ceil(c/y)). In particular, δ>0 implies M≥2b, and equality is feasible for every b≥c≥2 with a complete graph.

### Kneser lower bound and scalar optimization

Let H be the stabilizer of the finite nonempty set S=A+B. It is finite; write h=|H|. Since δ≥1, no C vertex can belong to B+H: if x=b_0+h_0 then x+y∈B+A+H=S for all y∈C, making x isolated. Let x=|B+H|/h, y=|C+H|/h. The two saturations are disjoint, hence |A+H|=(x+y)h. Kneser's addition theorem gives

    M≥|A+H|+|B+H|−|H|=(2x+y−1)h
     ≥(2ceil(b/h)+ceil(c/h)−1)h.

Here Kneser's theorem is used in its standard finite-sumset form in arbitrary abelian groups.

Set m=ceil(b/h), t=ceil(c/h), and h'=mh≥b. Since ceil(c/h')≤ceil(t/m) and m ceil(t/m)≤t+m−1,

    h'(1+ceil(c/h'))≤h(m+m ceil(t/m))≤h(2m+t−1)≤M.

Thus M is at least the minimum of h'(1+ceil(c/h')) over h'≥b. The candidate h'=b has value at most 2b+c−1, whereas every h'≥2b has value at least 2b+c, so a minimizer lies in [b,2b−1]. This proves the claimed lower bound. Minimizing over y instead of h is equivalent: for any h≥b take y=ceil(c/h), then max(b,ceil(c/y))≤h; conversely for any y take that maximum as h, yielding ceil(c/h)≤y.

### Cyclic constructions attaining the lower bound

Let h∈[b,2b−1] be a minimizer and y=ceil(c/h). Choose a cyclic group of order hQ with Q>4y+4, and its subgroup H of order h; identify the quotient with Z/Q. Choose B as any b distinct elements of H. Since b>h/2, B+B=H by the elementary intersection argument: for any a∈H, B and a−B intersect.

Choose y quotient cosets with indices L,L+1,...,L+y−1, where L=y+1. Choose C_i in each coset of size between h−b+1 and h, summing to c. This is feasible. If y≥2, then c≥(y−1)h+1≥y(h−b+1), the last inequality following from y(b−1)≥h−1. If y=1 and c>b then c≥h−b+1; if c≤b, one may take the minimizer h=b, when the lower requirement is 1. The upper capacity yh≥c is automatic.

Every B+C_i fills its entire coset because the part sizes sum to more than h, by the same intersection argument. Therefore S comprises H and those y distinct cosets and has size (y+1)h. Quotient indices of C+C belong to [2L,2L+2y−2], which does not wrap modulo Q and is disjoint from {0}∪[L,L+y−1] because L>y−1. Thus C is complete. This proves the exact optimum.

### Consequences

* The sharp threshold 2 for positive minimum degree is universal for abelian groups. For ratio exactly 2, take B=H with |H|=b, C a full distinct coset whose double lies outside the two occupied cosets. Then c=b, M=2b, δ=b−1, unbounded.
* Over varying abelian groups, for fixed b and target δ≥d≥1 with c free, the optimum is F_ab(b,d+1) by monotonicity in c and completeness of the construction.
* At integer budget M₀≥2b, the maximum degree with b fixed and c free is max_{b≤h<2b}(h(floor(M₀/h)−1)−1); degree zero is possible already at budget b+1. For b+1≤M₀<2b no positive degree is possible. The inversion follows directly from the exact complete-graph optimum.
* The least counterexample cardinality over arbitrary abelian groups is 7, attained in Z/12: B={0,3,6}, C={1,4,7,10}. Then B+B is the order-four subgroup {0,3,6,9}, B+C its 1-coset, C+C its 2-coset. M=8 and δ=3>8/3. No smaller example exists because M≥|A|=n, whereas bδ≤b(c−1)=b(n−b−1)≤floor((n−1)^2/4)≤n for 2≤n≤6.

## Reproducibility and review

The proof requires the classical Lev–Smeliansky theorem and Kneser's theorem, with exact hypotheses above. The bounded Python diagnostic checks the missing-integers lemma, fixed-size tradeoff, unique small normalized extremizers, cyclic constructions and universal scalar bound. These checks are supplemental to the complete proofs. The original source's general-group counterexample is known externally; all new exact tradeoffs and the integer specialization await independent review and external priority confirmation.
