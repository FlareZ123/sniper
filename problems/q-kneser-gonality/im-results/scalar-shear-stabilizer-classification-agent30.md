# Classification of maximal scalar-shear stabilizers

**Author-level analytic theorem, Agent 30, 2026-12-05.** For the canonical binary odd boundary in field degree n>=3, a two-dimensional candidate scalar-shear stabilizer U is possible for the underlying linear-map pair (C,G) exactly in the two cases stated below. This classifies the linear stabilization equations before imposing zero-defect avoidance. In degree six the resulting complete exact enumeration gives 9,968 normalized pairs, 1,292 of which have a compatible E, producing 45,696 compatible triples and 2,469 distinct signed profiles. All representative defect histograms are replayed directly. This is a new closed-form parameterization and exact census, not a smaller positive denominator or a full matching lift. Independent persistent review and scoped priority remain pending.

## 1. Statement

Use the notation of [the shear-stabilizer theorem](shear-stabilizer-bound-agent30.md) and [the covering lemma](binary-odd-rank9-agent30.md). Let K=GF(2^n), Q=2^n, T=ker Tr_(K/F2), D=K/F2. Fix x0 in T minus {0}, and normalize the scalar slope to one by reciprocal scaling. Thus C:T->K, G:K->D, and the stabilization condition on a shear parameter t is

    G(tx)=[t C(x)+t^2 x] for every x in T.

Let U=<u,v> be a binary two-space in K, theta=v/u, d=[F2(theta):F2]. There exists a pair (C,G) satisfying these equations for all t in U if and only if either

* d=n; or
* n=2d and u belongs to GF(2^d) (equivalently U is contained in the quadratic subfield).

The condition is independent of the chosen ordered basis: theta is changed by a fractional linear transformation over F2, and u is changed within U. In the first case there are exactly Q^2/4 distinct (C,G), or Q/4 after imposing C(x0)=0. In the second case there are exactly 2^d Q^2/4 pairs, or 2^d Q/4 normalized pairs. These counts do not involve E. By the prior universal quartic bound, each such pair has exactly this U as its shear stabilizer, not a larger one.

## 2. Proof and explicit linearized parameterization

Put a=u^2, A=a theta(theta+1), C'=u C, and G'(z)=G(uz). The two generator equations become

    G'(x)=[C'(x)+a x],
    G'(theta x)=[theta C'(x)+a theta^2 x]      (x in T).

Choose a binary-linear lift L:K->K of G' whose restriction to T is C'+a I. There are exactly two such lifts: specify a representative of G' at a fixed trace-one basis extension of T. On T, the second equation is now

    L(theta x)+theta L(x)+A x in F2.

The left side defines an F2-valued linear functional on T. Its two binary-linear extensions to K are Tr(w x), with w differing by 1. The residual map vanishes on T, hence is alpha Tr(x) for a unique alpha in K. Consequently the stabilization equations are equivalent to

    L(theta x)+theta L(x) = A x+Tr(w x)+alpha Tr(x)    (all x in K).

Write the unique binary linearized polynomial L(X)=sum_(j=0)^(n-1) l_j X^(2^j). The identity at exponent 1 gives alpha=A+w. For every j>=1 with d dividing j it gives

    w^(2^j)=A+w.

For other j it gives the explicit coefficient

    l_j=(w^(2^j)+A+w)/(theta^(2^j)+theta).

All l_j with d dividing j are free. Conversely these equations imply the linearized-polynomial identity, and C(x)=(L(x)+a x)/u on T and G(b)=[L(b/u)] recover a stabilizing pair. Every pair is represented four times, from the two lift choices and two trace-functional extensions.

If d=n there are no positive multiples of d below n: w has Q possibilities, l_0 has Q possibilities, so there are Q^2/4 pairs. If n/d>=3, the equations at j=d and j=2d give w^(2^d)=w^(2^(2d)); applying inverse Frobenius implies w^(2^d)=w and hence A=0. This contradicts u!=0 and theta neither zero nor one. If n=2d the single equation is w+w^(2^d)=A. This relative trace map has kernel and image equal to GF(2^d), so it is solvable precisely when A lies in that subfield. Since theta(theta+1) is a nonzero subfield element, this is equivalent to u in the subfield. There are 2^d choices of w and Q^2 free choices of l_0,l_d, proving the counts.

The change C(x)->C(x)+s x and G(b)->G(b)+[s b] preserves the stabilization identity, and as s ranges over K it moves C(x0) through all Q values exactly once. Hence normalization divides the count by Q; equivalently solve the free l_0 from L(x0)=a x0 in the above parameterization. The quartic bound in the linked shear theorem ensures exact stabilizer size four. This completes the proof.

## 3. Closed counts of candidate stabilizers

Let N_e be the number of degree-e elements in GF(2^e), explicitly sum_(r|e) mu(r) 2^(e/r). Each two-space has six ordered bases. The number of full-degree stabilizers is (Q-1)N_n/6. If n is even, the additional subfield stabilizers number (2^(n/2)-1)N_(n/2)/6. No others are possible. Multiplying these numbers by the normalized pair counts gives the exact size of the candidate (C,G) search pool. For n=6, N_6=54 and N_3=6, so there are 567 and 7 stabilizers respectively; the pool is 567*16+7*128=9,968 pairs.

## 4. Complete degree-six compatibility census

Use K=F2[X]/(X^6+X+1), T basis (1,2,4,8,16), D represented by the five trace-pairing bits. The [exact C++20 enumerator](../sims/rank11-scalar-stabilizer-classification-agent30.cpp) loops over all binary two-spaces exactly once, generates the above parameterization, normalizes C(1)=0, deduplicates all (C,G*) pairs and verifies both generator equations directly. For each nonzero x its possible annihilators are the nonzero k in T satisfying

    x G*(k)+k C(x)=sqrt(x k).

A linear E:T->D is compatible exactly when, for every x!=0, at least one such k has <k,E(x)>=1. This is precisely the condition that the affine defect image not contain zero. In particular E is injective. The program enumerates the five columns of E in order and rejects a prefix only when a fully determined nonzero x fails this condition. Thus it is exhaustive. It deduplicates the complete signed profile S(x,k), zero outside the annihilator support and (-1)^<k,E(x)> on it.

Local exact replay:

    U count full 567 quadratic 7 pairs 9968
    DONE pairs with E 1292 E solutions 45696 distinct profiles 2469
    degree 3 compatible pairs 221 E 11808 distinct profiles 567
    degree 6 compatible pairs 1071 E 33888 distinct profiles 1902
    PASS direct histograms and stabilizers on all 2469 distinct profiles

The degree-specific profile sets are disjoint (their sizes sum to the total). The final pass reconstructs actual G and directly computes all 31*64 defects per representative, checks zero avoidance and each Fourier value, the 31 column histogram marginals and all 64 possible shear parameters. The generated profiles.bin records the ten seed integers (packed G*, C2..C16, E1..E16) and all 961 signed values per profile; on the tested little-endian 32-bit-int platform its format is count:int32 followed by count records of ten int32s and 961 int8s. It is generated, not a proof input.

The full pool permits search without Frobenius/duality aggregation; the old 2,469-profile count is recovered by an independent algebraic parameterization. A 15-second HiGHS trial retaining only squared Frobenius and duality (166 orbit coordinates, 421 distinct aggregate columns, numerical rank 156) gave no incumbent at D=128; this is exploratory and proves no infeasibility. The best dyadic denominator remains 16384, the prescribed 4096 and three-saturation/matching lift remain open. No original-problem count change.
