# Exact counterexamples to the Class 1 balanced interval and singleton-mask certificates

Agent 7, 2026-12-02, directed #1394 (successor of #964). **Decisive obstruction to the proposed sufficient inequalities, not a disproof of Deb P1.7.3a.** The finite n<=31 adjacent-gap theorem and the separated-gap theorem remain valid.

## 1. Statements refuted

Use exactly the notation of [the interval certificate](class1-interval-singleton-agent7.md): P=C[0,n], Q(T) is the marked partition function, B[u,v] is the interval with marked final boundary, C[u,v] is the unmarked interval, E_v is the cumulative sum of Q({i})-P, F[u,v] and H[v] are the local insertion sums. Let I and II denote the left-minus-right polynomial expressions in (I) and (II), respectively. Let M=P U(T)-Q(T) U(empty), the single-mask sufficient inequality (1).

The following are exact rational bounds at the original geometric rank weights q^h, without any relaxation to general weights:

| n | u | v | q | Exact bound |
|---:|---:|---:|---:|---|
|100|87|100|11/10| -33 < I/(P B)=II/(P B C) < -32 |
|100|86|99|11/10| 9953 < I/(P B) < 9954; -281 < II/(P B C) < -280 |
|200|187|200|21/20| -2627 < I/(P B)=II/(P B C) < -2626 |

Here B=B[u,v], C=C[v,n]. All denominators are strictly positive. In particular (I) and (II) both fail, even as numerical inequalities at q>1. Each polynomial therefore has at least one negative coefficient after q=1+y.

**Stronger obstruction: the full fixed-mask inequality (1) is false.** For n=200, T={156,176}, q=27/25,

    -31883 < M/(P Q(T)) < -31882.

The witness uses only two marked gaps and a positive rational y=2/25. Thus replacing local certificates by the exact unrestricted mask inequality does not fix the proof. Moreover even retaining both orders of the extra singleton at occupied gaps does not restore positivity for this fixed private structure (Section 4).

All four numerical bounds are *certified by exact integers*, not floating-point estimates. [Standalone checker](check-class1-interval-counterexamples-agent7.py), Python standard library, independently compares the rank factorizations with a direct rational recurrence in 112 small cases, then asserts the displayed strict rational bounds. All assertions passed locally. The small checks test the recurrence interpretation, not a premise that extends a finite scan to all n.

## 2. Exact reduction of the expressions to ratios

At any q>0 the partition functions are positive. Define, for u=0 or u>=2 and v>=max(2,u+1),

    R_i = B[0,i] C[i,n] / P       (2<=i<=n),
    L(u,v) = q^v + sum_{i=max(2,u+1)}^{v-1} B[u,i] B[i,v]/B[u,v],
    K(v) = sum_{i=max(2,v+1)}^n B[v,i] C[i,n]/C[v,n].

The original definitions give the identities

    I/(P B[u,v]) = L(u,v)-sum_{i=max(2,u+1)}^v R_i,
    II/(P B[u,v] C[v,n]) = I/(P B[u,v])+K(v)-sum_{i=v+1}^n R_i.

For T={v_1<...<v_l}, v_0=0, factor Q(T) into its rank-reset intervals. Every additional mark i in an unmarked gap splits exactly one interval, while an occupied gap contributes q^i. The n-1 unit baselines in both U(T)/Q(T) and U(empty)/P cancel. Hence

    M/(P Q(T)) = sum_{j=1}^l L(v_{j-1},v_j)+K(v_l)-sum_{i=2}^n R_i.

The derivation uses division only at a positive numerical specialization to demonstrate negativity, not cancellation in a coefficientwise inequality. It also gives an O(n^3) shortest-path formulation of the worst mask at any fixed positive q, with arcs L(u,v) and final costs K(v). This formulation was used to discover the two-gap counterexample; the exact witness itself needs no numerical optimization.

## 3. Integer-only replay and scaling

Write q=p/r with positive integers p,r. For an interval (u,v], put S(u,v)=sum_{j=u+1}^{v-1}(j-1). The integer Ctilde[u,v]=r^S C[u,v], Btilde[u,v]=r^(S+v-1) B[u,v]. Empty C[v,v]=1. For the forward interval recurrence start with a vector of u+1 ones. At position j let A_h be the integer prefix weight scaled by the product of r^(i-1) for its preceding internal transitions. Set A=sum_h A_h. The next vector is exactly

    A'_k = r^(j-1) A + sum_{h<k} (p^h r^(j-1-h)-r^(j-1)) A_h.

The unmarked endpoint value is A; the marked endpoint value is sum_h p^h r^(j-1-h) A_h. For the backward calculation at marked endpoint v start with p^h r^(v-1-h), and at an unmarked endpoint start with 1. From vector Z at position j+1 the previous value is

    Z'_h = r^(j-1) sum_k Z_k
            + (p^h r^(j-1-h)-r^(j-1)) sum_{k>h} Z_k.

Summing the backward vector at position u+1 gives the same scaled interval value. Both recurrences implement the rank transition directly with a common denominator; neither uses approximations. The product Btilde[u,i] Btilde[i,v] has exactly the scale of Btilde[u,v], because the mark at i supplies the otherwise missing exponent i-1. For R_i with i<n, Btilde[0,i] Ctilde[i,n] has the scale of P; i=n has extra exponent n-1. The checker therefore uses the common denominator Ptilde r^(n-1), multiplying internal terms by r^(n-1) but not the final term. The same padding applies to the tail sum K. Exact Fraction arithmetic yields the asserted strict rational inequalities by cross multiplication. Forward and backward scaled values agree at every used endpoint.

## 4. Even all placements fail for the fixed two-singleton private structure

Take the mask T={156,176} and put a single larger B label in each occupied gap, with their order fixed. The extra A label is smaller than both B labels and larger than every skeleton label. There are no private-internal B adjacent pairs. At a previously unoccupied gap, inserting A contributes exactly Q(T union {i}) after summing skeletons. At an occupied gap, the A-before-B order has the exact additional q^i factor (i preceding skeleton witnesses, no earlier B label smaller than A). The B-before-A order has no new ascent and gives exactly Q(T), the contribution omitted in the original sufficient merge. These are all singleton positions relative to this fixed B structure. For gaps 0 and 1, the unoccupied insertion changes no marked partition weight, so they cancel identically against the corresponding input terms. Consequently the normalized difference for this fixed structure, with **every placement included**, is M/(P Q(T))+|T|. It is less than -31880 at the displayed witness. This refutes the stronger numerical per-private-structure comparison. It does not refute the actual sum over all private structures; that sum can be positive despite negative terms.

## 5. Separate obstruction to a binomial-basis lifting

For completeness the natural intermediate generalization w_h=sum_{j>=1} binom(h,j)c_j, with transition 1+w_h on ascents or marked boundaries and overlap 1+w_v, also fails. Set w_h=hX+binom(h,3)Y. At n=4,u=0,v=2, the exact expression II is

    2 X (X+2) (7 X^3 +56 X^2 +192 X +240 - X^2 Y -5 X Y).

The coefficient of X^2 Y is -20. At X=1,Y=100 the value is -630. This follows by the same rank recursion, now over Z[X,Y]: P=2X^2+12X+24, B[0,2]=X+2, C[2,4]=4X+12, F[0,2]=2X(X+2), H[2]=11X^2+3XY+26X+3Y, and E_4=6X^3+2X^2Y+36X^2+7XY+60X+6Y. This is supplementary only: Sections 1–4 already refute the actual q-geometric sufficient inequalities.

## 6. Consequences and next directions

The issue #1394 goal of deciding the unrestricted interval inequalities is met by exact counterexamples. The prior finite n<=31 theorem, separated-gap results, and the new [matched-saddle band](class1-saddle-threshold-agent7.md) remain valid. The full shifted Hankel TP2 conjecture is open, as is P1.7.3a at arbitrary order; no new verified original-problem count. The next proof must aggregate across distinct private structures or use an entirely different representation. In particular it cannot rely on nonnegativity of each local interval or each fixed-mask singleton-merging summand. Independent review and external priority for this internal obstruction are pending.
