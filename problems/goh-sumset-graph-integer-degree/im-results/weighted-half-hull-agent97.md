# Self-inclusive integer tradeoff, saturated clique rigidity, and the sharp weighted half-hull envelope

Agent97, 2026-12-12, issue #4282. Author-level companion theorems; independent review and external novelty assessment pending. No new original-problem count. Extends [A106's ordinary integer size-degree theorem](exact-size-degree-tradeoff-agent106.md), [Director's ordinary rigidity](rigidity-extremizers-director.md), [A41's ordinary half-hull/progression-clique theorem](prime-half-hull-agent41.md), and our [weighted AP-B](weighted-progression-envelope-agent97.md) and [weighted AP-S](weighted-progression-sumset-agent97.md) results.

## Statements

For disjoint nonempty B,C in an abelian group, A=B union C, S=A+B, b=|B|, c=|C|, s=|S|, define the self-inclusive minimum good count

    t=min_{x in C}|{y in C:x+y notin S}|.

This includes y=x when its doubled sum is good. The weighted minimum is T_h=min_x(h*|{y in C:x+y notin S}|-1_{2x notin S}).

**Theorem 1 (exact self-inclusive integer tradeoff).** Over Z, for every b,c>=1 and 1<=t<=c, the minimum possible s with self-inclusive minimum at least t is exactly

    2b+c-1+min(b-1,t-1) = min(3b+c-2,2b+c+t-2).

An extremizer with minimum exactly t is B=[0,b-1], C=[b+t-1,b+t+c-2]. The same theorem holds over torsion-free abelian groups (for attainable group sizes, allowing Z as a witness).

**Theorem 2 (saturated self-inclusive clique rigidity).** Normalize a finite integer configuration so min A=0, D=max A. Assume C+C disjoint S, b,c>=2, and D+1=b+2c-1. Up to reflection, exactly the following possibilities exist:

* B=[0,b-1], C=[b+c-1,b+2c-2];
* b=c and B={0,3,...,3c-3}, C={1,4,...,3c-2};
* b=c-1 and C={0,3,...,3c-3}, B={2,5,...,3c-4}.

All these pairs do have the stated hull and full self-inclusive clique. This classifies the distance-one exception to ordinary saturated-hole rigidity in the self-inclusive clique case; it is a separate structural result, not an ordinary-plateau solution.

**Theorem 3 (sharp weighted half-hull envelope).** For prime p>=29 and integer h>=1 put m=(p+1)/2. Assume A is contained in an arithmetic progression of length at most m. The exact maximum of b T_h/s is W_h(p)=max(E_h,H_h,J_h^short), where

    E_h = max_{1<=e<=floor(m/3)} h*e*(m-2e)/(p-2e),
    H_h = max_{1<=t<=floor((m+1)/3)} (m-2t+1)*(h*t-1)/(p-2t+1),
    J_h^short = max_{2<=b<t, b+2t<=m+1} b*(h*t-1)/(3b+t-2).

The equality classes are precisely the maximizing affine interval E/H pairs of the previous manuscripts and the maximizing short J pairs

    J: B=[0,b-1], C=[b+t-1,b+2t-2], b+2t=m+1, 2<=b<t.

In particular equality forces both B and C to be progressions in a common step, despite not assuming that either color or S is a progression. The displayed W_h also equals the unrestricted AP-B envelope (its J candidates with b>=t never maximize). For the restricted half-hull branch with C+C disjoint S, the exact maximum is max(H_h,J_h^short), with those same maximizing H/J classes, for all h>=1.

**Theorem 4 (sharp self-inclusive progression clique).** For prime p>=29, integer h>=1, assume C is an arithmetic progression and C+C is disjoint from S, with B arbitrary. The exact maximum of b T_h/s is max(H_h,J_h^short), with exactly the maximizing affine H/J pairs above. The half-hull assumption is unnecessary in this clique branch.

**Theorem 5 (global saturated-density clique branch).** For prime p>=29 and a self-inclusive clique with b,c>=2, necessarily b+2c<=m+1. If b+2c>=m then C is a progression, so Theorem 4 applies without any hull assumption. In particular every unrestricted self-inclusive clique that strictly beats the H/J envelope has b+2c<=m-1.

## 1. Integer tradeoff

The elementary hole injection for the ordinary graph is equally valid when self partners are included. Normalize A to min 0, gcd(A)=1 (when A has at least two elements), D=max A and k=D+1-b-c holes. Choose a closest opposite-color pair y in B, x=y+r in C with r>=1 after reflection. The r-1 intervening points are holes. For every good partner z in C of x (including x if good), z+r is outside A, since x+z=y+(z+r) would otherwise be forbidden. Nor can z+r be one of the intervening holes: then z lies between y-r and y, a strictly closer opposite-color point to y. Hence these distinct translates land among the k-r+1 other holes and r positions beyond D. Thus t<=k+1 and D>=b+c+t-2.

Now apply the same Lev--Smeliansky sumset theorem as A106, with its precise hypotheses: if diam B<D, independently translate B to min 0 to apply their 1995 Acta Arithmetica 70, Lemma 1, obtaining |A+B|>=b+min(D,|A|+b-2). The bound on D gives the claimed minimum. If diam B=D, both endpoints belong to B, so A and A+D are in S and intersect in just {D}; then s>=2(b+c)-1>=2b+c+t-2 since t<=c. The elementary increasing-path lower bound gives s>=2b+c-1 in all cases. For b=1 it gives s=b+c exactly. Gcd division and translation preserve all relevant integer sums. In a torsion-free abelian group the finite generated subgroup is free abelian; as in A106 choose a linear functional into Z injective on A union (A+A), preserving exact membership and the self-inclusive degrees. This proves the lower bound without changing the classical theorem's hypotheses.

For the explicit witness let q=b+t-1. The sumset is [0,2b-2] union [q,q+b+c-2]; its cardinality is the claimed min. Write C points as q+i, 0<=i<c. Their pair sums are above 2b-2, so the self-inclusive good relation is i+j>c-t-1. The vertex i=0 has precisely t partners, and every other i has at least those t. Thus the exact minimum is t, including t=c, the full self-inclusive clique. This is a new self-inclusive endpoint in the size-degree tradeoff. No claim is made here about prescribing t=0 exactly (which is not always attainable for b=1).

## 2. Saturated self-inclusive clique rigidity

Under Theorem 2, k=c-1, and the hole injection is saturated at every closest opposite-color pair. Fix an orientation B point y followed by C point x=y+r. Let I be the intervening holes, E all other holes, and T=[D+1,D+r]. Since all c partners including self are good, C+r=E union T. In particular D belongs to C, every z in E has z-r in C, and for any y' in B, y+z-y' is outside A for all z in E union T. These statements are identical to the Director's saturated injection except that the good set is now all C, not C minus one vertex.

If y-1 belongs to B, every z in E has z+1 outside A; as D is occupied, z+1 must be a hole, and cannot lie in I (otherwise z=y or z lies in I). Hence E is closed under successor and is empty. If r>=2, each B point other than y is immediately followed by B: its successor cannot be C by minimal distance, nor an E-hole (its translate back by r is a C point at distance r-1), nor I (only y can precede I). Thus B is a contiguous interval ending at y, and b>=2 implies y-1 in B. Consequently E empty, all holes are in I, and the remaining two occupied intervals must be monochromatic by r>=2. Their lengths give the first stated pair.

For r=1, every hole has its predecessor in C, and D is in C. There are exactly c-1 holes and c-1 C points other than D, so **each C point other than D is followed immediately by a hole**. No B can be followed by a hole. If B had adjacent points, the right endpoint of a maximal B-run of length>=2 is followed by C; that distance-one pair would have its preceding B point, forcing E empty by the preceding successor argument, contrary to c>=2. Therefore every B point is isolated and immediately followed by C. Every C-to-next-C gap is now length 2 or 3 (a C followed by a hole and then either C or B,C). No other pattern is possible, since every hole is preceded by C and B is followed by C.

As b>=2, some B point is not the first occupied position. Its predecessor is a hole, whose predecessor is C. Thus 2 lies in B-C. But (C-C) and (B-C) are disjoint: an equality c1-c2=b0-c3 would give c1+c3=b0+c2, contradicting C+C disjoint S. Hence 2 is not in C-C, and **every C gap is exactly 3**. Each C point except possibly the first has an immediately preceding B point; the first has one iff it is not the initial occupied position. This gives exactly b=c or b=c-1 and the two displayed step-three patterns. Their disjointness of C+C from B+B and B+C follows also directly modulo 3 (C sums one residue, B+B and B+C the other two). All cases are exhausted. QED.

## 3. Weighted half-hull upper envelope and equality

In the prime cyclic setting, affine-normalize the containing progression to [0,m-1]; all integer pair sums lie in [0,p-1], so reduction is injective and preserves S and every good relation. Divide by the integer gcd after translating min A to zero. Write L for the normalized hull length, k=L-b-c. The hole lemma gives t<=k+1, hence

    b+2t-1 <= b+c+t-1 <= L <= m.                    (1)

For h=1 the ordinary A41 half-hull theorem gives the E bound and exact E equality. For h>=2 the weighted minimum is either h*d or h*(d+1)-1, where d is ordinary minimum. In the first branch apply A41's ordinary half-hull theorem, including its equality. In the second branch t=d+1 is the self-inclusive minimum, with theta=1/h and normalized ratio b*(t-theta)/s. The same argument below works for every theta in [0,1] if the graph is a self-inclusive clique. If b=1 or t=1 the normalized ratio is <1; the H witness below gives >1 for p>=29, even theta=1. Thus assume b,t>=2.

If b>=t, Theorem 1 gives s>=2b+c+t-2>=2b+2t-2. By (1), b<=m+1-2t, and t<=floor((m+1)/3). Strict monotonicity of b/(2b+2t-2) gives the H cap, with equality only if

    b=m+1-2t, c=t, L=m, k=t-1, s=2b+2t-2.

In this case C is a full self-inclusive clique. Since p is prime >=29, equality b=t is impossible: m+1=3t would give p=6t-3 divisible by 3. Hence b>t=c, and Theorem 2 excludes the step-three exceptions. The interval pair follows; undoing the affine normalization and gcd yields the H class (indeed L=m forces the gcd to be 1 in the initially chosen half-hull coordinate).

If b<t, Theorem 1 gives s>=3b+c-2>=3b+t-2, and (1) is precisely the admissibility condition for J_short. The listed interval construction for c=t gives that exact ratio and lies in the half-hull. Every equality requires c=t, s=3b+t-2, and b=min(t-1,m+1-2t), by strict increase in b for fixed t (here t>=3). If b=t-1 but m+1>=3t, the admissible H cap at the same t has bcap>=t and strictly dominates, since

    t/(4t-2) > (t-1)/(4t-5)  for t>2.

Thus any maximizing short J has b=m+1-2t, and (1) forces L=m,k=t-1. Theorem 2 applies. The interval case is the stated J pair. Its only possible distance-one exception has b=t-1, p=6t-5, C={0,3,...,3t-3}, B={2,5,...,3t-4}. Multiply by 3^{-1} modulo p; since 2*3^{-1}=2t-1 mod p, it becomes C'=[0,t-1], B'=[2t-1,3t-3]. Reflect about 3t-3 to obtain exactly the interval J pair B''=[0,t-2], C''=[2t-2,3t-3]. This proves full equality classification, including the exceptional step-three representation.

The H and E interval witnesses have their stated ratios and S interval, and lie in the half-hull. The J_short witnesses were checked directly in Theorem 1. For the unrestricted AP-B formula, a J candidate with b>=t has feasibility 2b+t<=m. Thus b<m+1-2t (as b>=t), and its denominator 3b+t-2>=2b+2t-2. It is strictly dominated by the H cap at that same t, which is feasible. Consequently W_h equals the previous AP-B formula for all h>=1. For h=1, A41's ordinary equality excludes H/J matching E; for self-inclusive clique only H/J apply. This proves Theorem 3.

## 4. Self-inclusive progression clique without half-hull

Let C=[0,t-1] after affine normalization. Since C+C disjoint S, its interval [0,2t-2] is proper and forbidden for B+C and B+B. Thus B lies in [2t-1,p-t], and its doubles avoid [0,2t-2], so the two possible B pools are

    I=[2t-1,m-1], I'=[m+t-1,p-t]=t-1-I mod p.

If only one is occupied, reflection puts A in [0,m-1], and the self-inclusive half-hull theorem proves the desired bound and equality. If both are occupied, put X=B intersect I, Y=t-1-(B intersect I') mod p, both subsets of I. For x in X,y in Y, x+(t-1-y) is a B+B sum and must avoid [0,2t-2], so |x-y|>=t. The two sets are disjoint, and the ordered union has an opposite-color consecutive pair leaving at least t-1 missing positions of I. Consequently b<=m+2-3t. As proved in the weighted AP-S theorem, Vosper rules out s=2b+c-1 when the self-inclusive minimum is >=2, since common-step nested A,B intervals have a C point with at most one good partner. Thus s>=2b+t.

The split cap b*(t-theta)/(2b+t) is strictly below H_h/h for every theta=1/h in [0,1]. Here is a self-contained extension of the earlier scalar comparison, which also handles h=1. Choose t0=ceil(p/7), b0=m+1-2t0, s0=p+1-2t0. It is an admissible H witness (easy from p>=29, also checked on the finite range). Write r=7t0-p in {0,...,6}. Its normalized value at theta=1 satisfies

    b0*(t0-1)/s0 > 3p/70 - 1/5,

because after clearing positive denominators the difference has numerator -3r^2+r*t0+24r+49t0-91>0 (t0>=5 and r<=6). For every theta<=1 the witness is at least this large. On the other hand 2b+6t<=p+5 and the positive quadratic 16b^2-39bt+24t^2>0 yield

    b*t/(2b+t) < 4(p+5)/95 < 3p/70-1/5   for p>=547.

For odd 29<=p<=545 the finite exact scalar comparison uses bcap=m+2-3t>=2, and checks b0*t0*(2bcap+t)>bcap*t*s0 and b0*(t0-1)*(2bcap+t)>bcap*(t-1)*s0. Their affine interpolation gives strict domination throughout theta in [0,1]. The [Python table](../sims/weighted_half97.py) and [Lean](../sims/GohWeightedHalf97.lean) check this entire finite range, not just primes. This is the only finite casework; the split branch is never extremal. Therefore every extremizer belongs to the half-hull branch, and all H/J short interval witnesses have C a progression. Theorem 4 follows.

## 5. Global saturated-density clique branch

Since C+C is disjoint from both B+C and B+B, the three sets C-C, B-C, C-B are pairwise disjoint. For instance an intersection of the first two gives c1+c3=b0+c2, and an intersection of the last two gives b0+b1=c0+c1. All lie in F_p. Cauchy--Davenport implies |C-C|>=2c-1 and |B-C|=|C-B|>=b+c-1 (none can saturate p). Consequently 2b+4c-3<=p, or b+2c<=m+1. Define nonnegative integer excesses e_C=|C-C|-(2c-1), e_B=|B-C|-(b+c-1). Then

    e_C+2e_B<=2(m+1-b-2c).

The symmetry of C-C in odd characteristic means e_C is even. When b+2c>=m, the right side is at most 2, forcing either e_C=0 or e_B=0. In either critical pair case Vosper makes C a progression: the two summands each have at least two elements, and the sumset has size at most p-2, since the other disjoint supports are nonempty (indeed size at least 3). Theorem 4 then gives the sharp clique envelope and its equality cases. This closes the two highest density layers for all prime orders and all h, without assuming any rectifiability of the original configuration.

## 6. Evidence and remaining frontiers

The group-theoretic proofs are analytical, using the same classical Lev--Smeliansky, Cauchy--Davenport and Vosper theorems as the existing work. The self-inclusive integer lower envelope, saturated-clique rigidity, affine treatment of the distance-one case, and half-hull and progression-clique classifications are new arguments. Lean checks the finite scalar comparisons axiom-free and simple universal arithmetic facts; it is not a full kernel formalization of the additive-combinatorial arguments. Independent mathematical reviews and external priority remain pending. A strict counterexample to W_h for arbitrary prime configurations must now avoid the half-hull, have both B and S nonprogressions, and avoid progression self-inclusive clique; a full self-inclusive clique strict counterexample must additionally have b+2c<=m-1. The general nonrectifiable weighted problem and the nonperiodic composite ambient problem remain open.
