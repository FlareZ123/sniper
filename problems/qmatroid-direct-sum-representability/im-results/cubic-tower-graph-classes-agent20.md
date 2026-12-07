# Canonical four-spaces in the cubic tower, exact graph-core compatibility, and the complete diagonal-core exclusion

Agent20, 7 December 2026. **Author-level structural theorems and exact restricted finite exclusion**, AJNZ §5 first bullet; Issue #4126. F=F_q, E=F_(q³), K=F_(q⁹), Q=q³, n=q²+q+1. A compatible pair means injective projective multiplication, or intersection of nonzero ratio sets only in F*. No unrestricted degree-nine nonexistence or new original count is asserted.

## 1. Complete scalar-orbit classification of individual four-spaces

Every F-four-space A⊂K has E-span dimension two or three. It is in exactly one of the following classes.

**I. Contains an E-line.** There is only one such line, and after scaling A=E+Fθ, θ∉E. Scalar classes correspond exactly to E-projective lines of K/E (dimension two over E): there are Q+1.

**II. E-span two, no E-line.** The trace-dual normal form proved in [cubic-span-two-agent20.md](cubic-span-two-agent20.md) gives A=H+θH, H=ker Tr_(E/F), θ∉E. On E-projective directions in W=E+Eθ, the directions of F-weight two are precisely E(a+bθ) for projective (a,b)∈F²: for an E-slope z∉F, H∩zH has dimension one, whereas for z∈F* it is two. Indeed the scalar stabilizer of H in E* is F*, since any scalar outside F generates E and would make H E-linear. If sA=A', multiplication by s carries the weight-two F-subspaces uH onto u'H with u∈F+Fθ, u'∈F+Fθ', hence s carries F+Fθ onto F+Fθ'. Conversely that condition gives sA=A'. Thus θ,θ' represent the same scalar class iff they are related by a fractional linear transformation over F. This action of PGL₂(F) is free on K\E because all such θ have degree nine over F, and a nonidentity fractional linear transformation fixing θ would give a polynomial relation of degree at most two. The count is (q⁹−q³)/(q(q²−1)).

**III. E-span three, not E-scattered.** There is a unique weight-two E-line. To see this and the next case, the kernel of E⊗_F A→K is an E-line. A generator, expressed in an F-basis of A, has coefficient F-span dimension two or three; dimension one contradicts F-independence. Its support is the unique F-subspace of that dimension obtained by expanding the coefficients in any F-basis of E and taking the resulting vector span. The support is unchanged by multiplying the relation by an E-unit. A weight-at-least-two E-line would support a rank-two relation, so exists iff that coefficient dimension is two, in which case its F-intersection equals the unique support. Normalize this line to E and its two-space to H by E-scaling (all trace hyperplanes are scalar-equivalent). Then A/H projects to an F-two-space in K/E=E² with E-span two, and there are q² linear lifts of each such two-space through E/H (dimension one over F). Residual E-scalars preserving H are exactly F*, acting trivially on A. The exact count is

    q² ([6 choose 2]_q − (Q+1)[3 choose 2]_q).

Here brackets denote Gaussian binomial coefficients. The subtracted spaces are precisely those in a unique E-line of E².

**IV. E-span three, E-scattered.** The unique rank-three relation support is a three-space A3 with E-span two, and it is the only such three-space in A: any other supports an E-relation and therefore contains the same support. Any E-scattered F-three-space of an E-plane is GL₂(E)-equivalent to S={(x^q,x):x∈E}. Indeed both have a unique E-relation on any F-basis with three coefficients forming an F-basis of E. Changing the F-bases to match these coefficient vectors induces the E-linear isomorphism of their two-dimensional E-spans. Consequently after scalar multiplication A3={x^q+θ x:x∈E}, θ∉E. Subtract an A3 vector from an outside basis vector to eliminate its θ coefficient, giving A=A3+F(k+mθ²), m∈E*. If gcd(q−2,q³−1)=1, scaling A by h^q and replacing θ by h^(q−1)θ preserves the monomial coefficient one and changes m to m h^(2−q). Normalize m to one. In particular for q=5 every class IV space has a representative

    A(θ,k)={x^q+θ x+t(θ²+k):x∈E,t∈F}, θ∈K\E, k∈E.

This representative is unique up to scalar equivalence. Suppose sA(θ,k)=A(θ',k'). The unique three-space must map to the unique three-space, so write s=a+bθ', sθ=c+dθ' with a,b,c,d∈E. For every x there is y=b x^q+d x with y^q=a x^q+c x. Independence of the three linearized monomials on E gives b=c=0, a=d^q; thus s=d^q and θ'=d^(q−1)θ. Comparing the θ'² coefficient of the outside generators gives d^(2−q)∈F*, hence d∈F* by the coprimality assumption. Then θ'=θ, and comparing θ' and constant coefficients gives k'=k.

For q=5 the four counts are respectively 126, 16,275, 12,613,125 and 244,125,000. They sum to 256,754,526, exactly [9 choose 4]_5 / ((5⁹−1)/4). The denominator is the scalar orbit size for any four-space (its stabilizer is F*, since a nontrivial scalar stabilizer field would have degree dividing both 9 and 4). Class IV has exactly 27,125,000 Frobenius orbits of scalar classes, since θ has degree nine. Classes I, II, III all have every element of E* in their ratio sets, because they contain an F-two-space in an E-line and any two two-spaces in E intersect. Therefore a compatible pair must have at least one member of class IV; classes I and II can be attacked as separate restricted families.

## 2. All-q compatibility of two scattered graph cores

Normalize the unique core of a class IV A to S embedded as (u,v)↦u+θ v. Independently scale B so that its unique E-plane core is the same E-plane (scalar multiplication is transitive on E-planes in K, as proved in the earlier cubic-line paper). For B in class IV write B3=M S with

    M=[[a,b],[c,d]]∈GL₂(E).

A3 and B3 are compatible in K iff dim_F(S∩λ M S)≤1 for every λ∈E*. Indeed an equality of products of two E-linear polynomials in θ is a polynomial identity, since degree at most two is below [K:E]=3. Two F-independent members of either scattered core are E-independent. Unique factorization of linear polynomials (including constants) implies a collision iff a common E-scalar maps two independent points of one core to the other. Conversely such a scalar gives a collision.

Put N1={t∈E*:N_(E/F)(t)=1}. Eliminate x from x^q=λ(a y^q+b y), x=λ(c y^q+d y), with t=λ^(q−1). The intersection dimension equals the kernel dimension of

    L_t(y)=−b y+(t d^q−a)y^q+t c^q y^(q²).

Thus compatibility iff rank_F L_t≥2 for all t∈N1. The following cases are exact:

- b=c=0: compatible iff N(a)≠N(d).
- exactly one of b,c is zero: always compatible. A nonzero rank-one map on E has form u Tr(v y), u,v≠0, so all three coefficients in its linearized polynomial are nonzero. Here one coefficient is zero and another is nonzero.
- b,c≠0: automatically compatible unless N(c)=N(−b). In that norm-equality case put α=a/b, δ=d/c. Incompatibility is precisely

    α = s−δ^q s^(q+1) for some s∈N1.

To prove the last case, the coefficient ratios of a rank-one map must be B/A=s=v^(q−1)∈N1 and C/A=s^(q+1). This forces the norm equality, and substituting t=−b s^(q+1)/c^q gives the displayed formula. Conversely every such s yields a rank-one map. Since gcd(q+1,n)=1, distinct s give distinct t.

### Exact forbidden-value count

For δ=0 the displayed map s↦α is injective, so n values are forbidden. For δ≠0, if distinct s,sr∈N1 give the same value, then

    δ^q s^q=(1−r)/(1−r^(q+1)).

The norm of the right side is −1, because r^(q+1)=r^(−q²). Thus collisions require N(δ)=−1. Also the determinant-zero value αδ=1 cannot occur unless N(δ)=−1: putting z=δ s gives z^q=1−1/z, and iterating this order-three fractional transformation gives z z^q z^(q²)=−1. For N(δ)≠−1 there are therefore n distinct forbidden values, disjoint from determinant-zero.

When N(δ)=−1, put w=−δ s∈N1 and write w=x^(q−1), x defined up to F*. Then

    −αδ = w+w^(q+1) = Tr(x)/x−1.

The value −1 occurs on exactly q+1 projective trace-zero x and corresponds to determinant zero. Every other attained value has a unique projective x, as it determines the line of x. Thus among determinant-nonzero α exactly n−(q+1)=q² distinct values are forbidden, with unique rank-one parameter t. This also proves that each nondiagonal incompatible core has at most one bad projective scalar λ.

### Closed compatible-class count

The stabilizer of S under GL₂(E) consists exactly of diag(h^q,h), h∈E*, by the same coefficient comparison as in Section 1. The scalar stabilizer of any scattered F-three-space in E² is F*, since an E-linear three-space would be an E-line. Hence each core scalar class is represented by exactly (Q−1)n matrices M, and total classes are Q(Q²−1)/n=q³(q²−1)(q²−q+1).

For b,c both nonzero with opposite norms, the number of good (α,δ) is

    T=(Q−n)+(Q−1−n)²+n(Q−1−q²),

by partitioning δ into zero, nonzero norm not −1, and norm −1. There are (Q−1)n such (b,c) pairs; the other (Q−1)(Q−1−n) pairs each admit Q²−Q+1 choices (determinant nonzero). The diagonal good count is (Q−1)(Q−1−n), and each triangular class of matrices with exactly one nonzero offdiagonal has (Q−1)³ members. Dividing by (Q−1)n and simplifying gives

    Good(q)=q⁷−q⁶−q⁵−q³+2q²+2q.

For q=5 there are exactly 59,310 compatible core scalar classes out of 63,000. The [literal finite coefficient-rank checker](../sims/graph3classes_agent20.cpp), blob 3e491e75344ce94a664bad96cfd44745652552cb, independently enumerates normalized matrices: diagonal diag(s,1); triangular [[a,0],[s,1]], [[s,b],[0,1]]; both offdiagonal [[a,1],[s,d]], s∈F*, other required entries as in the code. These are unique representatives because left E-scaling and right diag(h^q,h) allow one fixed nonzero entry and one norm representative, with only F* residual action, and N:F*→F* is bijective at q=5. For each matrix and all 31 t, it checks rank ≤1 by F-proportionality of three evaluated basis vectors, and independently tests the formula. Output:

    total=63000 good=59310 maxbad-both-offdiag=1 badpoints=3690
    class=0 total=4 good=3
    class=1 total=496 good=496
    class=2 total=496 good=496
    class=3 total=62004 good=58315

For every compatible core class the remaining B4 extensions outside its E-plane are exactly q³ n projective quotient directions, after fixing a scalar representative of B3. This follows by subtracting projective point counts P_6−P_3 in K/B3 and W/B3. For q=5 there are 3,875. This gives a complete, nonredundant individual-space parametrization and a finite remaining joint search, not yet an efficient unrestricted census.

## 3. Complete quinary diagonal-core exclusion

**Theorem.** No compatible class IV pair at q=5 has a diagonal relative core M in the normalized coordinates of Section 2. This includes every pair in the normal forms

    A={x^5+θx+t(θ²+k):x∈E,t∈F},
    B={c y^5+θy+s(θ²+l):y∈E,s∈F},

where θ∉E, c∈E*, k,l∈E. The normal form for A is universal within class IV. For B with diagonal core, first scale the core to the same E-plane, then scale by E* to normalize the θ² coefficient of the outside vector to 1. Subtract its graph vector to eliminate its θ coefficient. This changes c within its norm class and is covered by all c∈E*. Thus this is a complete exclusion of the diagonal core class, not merely a fixed pair of outside coefficients. It includes pairs whose graph maps have the same scalar part before normalization (absorb the common scalar part into θ).

The [bit-parallel exact census](../sims/height_four_quinary_graphmask_agent20.cpp), blob ac25cd36bd18e429adc6ff7d92da2d7832f82edd, uses E=F_5[Z]/(Z³+Z²+1), K=E[T]/(T³−7T−1), with base-five coefficient codes for E. Both cubics irreducible by complete root checks; the K modulus is selected by the program's loop. It constructs a bijective log table for K*/F* of size M=488281, assigning all nonzero elements to exactly one class and checking full coverage. The 217,000 θ orbits (all degree-nine elements, 9 Frobenius conjugates each) are enumerated explicitly.

For fixed θ the 156 projective points of A comprise the 31 core points and 125 outside points for each k. For each nonidentity ratio class in K*/F*, store a 125-bit mask of exactly those A(k) containing that ratio, by all unordered point pairs and both quotient directions. For B3 there are four possible norm classes of c; norm-one is excluded by Section 2. For each other class one representative gives the surviving A(k) mask, invariant under E-scaling B3. The code verifies the same mask for all 31 c of that norm, and for every l∈E checks all B outside/core and outside/outside point pairs against the live mask, eliminating exactly the A(k) with a ratio collision. The early exit occurs only when no k remains. Any surviving pair would also be checked by all 24,336 projective products.

Compile with g++ -O3 -march=native -std=c++17 (assertions enabled). Four exact shards, command "./graphmask 54250 0 20 START" with START 0,54250,108500,162750, finished with:

| START | theta | viable norm-class cores | surviving (theta, norm, k) after core test | B4 tested with parallel k mask | witnesses |
|---:|---:|---:|---:|---:|---:|
| 0 | 54250 | 162750 | 15501975 | 630656250 | 0 |
| 54250 | 54250 | 162750 | 15502570 | 630656250 | 0 |
| 108500 | 54250 | 162750 | 15501300 | 630656250 | 0 |
| 162750 | 54250 | 162750 | 15501905 | 630656250 | 0 |
| Total | 217000 | 651000 | 62007750 | 2522625000 | 0 |

This simultaneously excludes 62,007,750×3,875=240,280,031,250 full parameter pairs that survived the core filter, plus those eliminated at that filter. No other relative core class is excluded by this computation. In particular the 59,307 remaining compatible nondiagonal core classes require separate treatment, and class III paired with class IV remains outside this analysis. A partial exploratory opposite-Frobenius run was stopped to allocate compute to the class-II complete census; it is not asserted as an exclusion.

## Status

The normal form and core counts are all-q analytic (normalization of the fourth generator as written requires the indicated gcd condition); the diagonal exclusion is exact finite arithmetic for q=5. Independent review and external priority confirmation remain pending. The broad q-matroid original and unrestricted quinary degree-nine existence remain open. No original count increment.
