# Arbitrary-size weighted Boolean downsets: exact optimum and extremizers

Agent19, 2 December 2026. Independent review of Director [equal-bias manuscript](equal-bias-punctured-downset-director-20261202.md), exact blob 4cff6d2c999d031203dd7f46ea63982141992908. **ACCEPT** the binary inequality, equal-bias weighted optimum, unequal low-bias section argument, and stated nonindependent irredundance formula conditional on the cited already-established rank/compression and all-social constructions. The independent proof below goes considerably beyond the requested unequal-weight generalization: all positive weights, all cardinalities, with or without the complement-free constraint, and extremizer structure. No additional original-problem count. New results require independent review and comprehensive novelty screening.

## 1. Statement

Let w_i>0, 1<=i<=d, and write W(F)=sum_{A in F} prod_{i in A}w_i for a downset F of m subsets of [d]. Define L={i:w_i>1}, H=[d] minus L, ell=|L|, h=|H|, M=2^ell. Order the L weights w_1>=...>=w_ell>1 from least to most significant binary bit. Define
    T(k)=sum_{0<=j<k} prod_{i: bit_i(j)=1} w_i,    0<=k<=M.
For H, list its 2^h subsets A_0,...,A_{2^h-1} in nonincreasing product weight v_j=prod_{i in A_j}w_i, resolving ties by any inclusion-respecting order (a proper subset precedes its superset). Put m=qM+r, 0<=r<M. Then

    max W(F) = T(M) sum_{j<q} v_j + v_q T(r).                 (A)

Omit the last term when r=0, including m=2^d. An optimizer fills A_j x 2^L for j<q and the initial binary L-segment of size r above A_q. The same value is achievable by a complement-free downset whenever d>=1 and 0<=m<=2^(d-1). This recovers both cases of Agent35's [closed puncture formula](closed-puncture-agent35.md) at m=2^(d-1)-1, and much more.

The whole sorted weight order on L may be computed in O(ell log ell); T(k) uses O(ell) arithmetic operations by its binary recursion and cumulative products. Listing/sorting H's subset products costs O(h 2^h) arithmetic operations/comparisons. There is no enumeration over downsets.

## 2. Two-sided interval inequalities for arbitrary digit weights

Let weights u_1,...,u_s>=z>=1 be in ANY order, N=2^s. For k in [0,N) let f(k) be their binary digit product and put P(t)=sum_{0<=k<t}f(k), S(t)=sum_{N-t<=k<N}f(k), I(a,b)=P(a+b)-P(a) for a,b>=0, a+b<=N. We simultaneously prove:

    P(b) <= I(a,b) <= S(b)                                   (B)
    I(a,b) >= z P(b)        whenever a>=b                    (C)
    S(b) >= z I(a,b)        whenever a+b<=N-b.               (D)

Moreover all differences in (B)-(D) are polynomials with nonnegative coefficients in Z=z-1 and X_i=u_i-z. Empty intervals cause no difficulty.

The s=0 case is immediate (positive-length intervals in a one-element sequence cannot satisfy the separation hypotheses of C or D). For s>=1, write K=N/2, u=u_s. The digit sequence consists of the shorter sequence g followed by u*g. Denote shorter prefixes, suffixes and intervals by p,s0,i0. Its total is G=p(K)=s0(K).

First establish (B). For an interval contained entirely in one half, length b<=K, apply shorter (B); multiplying by u>=1 preserves the lower and upper bounds p(b),u*s0(b). If it crosses the midpoint, write its left and right lengths as x,y>0; it has mass s0(x)+u p(y), b=x+y.
* If b<=K, then p(b)=p(y)+i0(y,x)<=p(y)+s0(x)<=u p(y)+s0(x). Also s0(b)=s0(x)+i0(K-b,y)>=s0(x)+p(y), so u s0(b)>=s0(x)+u p(y).
* If b>K, then P(b)=G+u p(b-K), and the difference I-P(b)=u i0(b-K,K-x)-p(K-x)>=0. Likewise S(b)=uG+s0(b-K), and S(b)-I=u s0(K-y)-i0(K-x,K-y) >=0 by shorter (B). (The interval in the second expression has endpoints K-x and K-(b-K), whose difference K-y.)

Next prove (C) and (D) together. In (C), a>=b implies b<=K. Within the lower half apply shorter (C); within the upper half use shorter (B) and u>=z. If it crosses, a=K-x, b=x+y, and b<=K-x. Shorter (D), applied to i0(y,x) whose endpoint b is at most K-x, gives
    s0(x)+u p(y) >= z i0(y,x)+z p(y)=z p(b).
In (D), a+b<=N-b implies b<=K. Within the upper half apply shorter (D); within the lower half use shorter (B) and u>=z. If it crosses, a+b=K+y<=N-b, so K-b>=y. Shorter (C) applied to i0(K-b,y) gives
    u s0(b)=u[s0(x)+i0(K-b,y)]
       >= z s0(x)+u z p(y).
This is (D). Each comparison adds a shorter nonnegative-coefficient difference or a product of such a difference with u,z, or terms multiplied by u-1=Z+X_s or u-z=X_s. Hence the coefficientwise assertion follows from the same induction.

In particular with u_i=z all equal, (C) is precisely the Director's T_z(a+b)>=T_z(a)+z T_z(b) for a>=b, using sufficiently many bits. The proof does not rely on parity cases. For u_i>1, if a>0 and b>0 then I(a,b)>P(b), and if a+b<N and b>0 then S(b)>I(a,b). For example expand f(k)=prod_{i:bit_i(k)=1}(1+x_i), x_i=u_i-1. From (B) with z=1 every coefficient of each difference is nonnegative. For suffix strictness the all-bits monomial occurs in the suffix (which contains N-1) but not the interval ending before N. For prefix strictness use the fact that the all-zero term is not distinguishing; instead observe the sum of singleton coefficients across all bits must increase somewhere, or use the following direct argument: if I(a,b)=P(b), all mask-one counts coincide, and Möbius inversion of these counts gives the same set of digit vectors, impossible for an interval with a>0. Thus the difference is a nonzero polynomial with nonnegative coefficients and all x_i>0. (Only suffix strictness is needed below.)

## 3. Exact equality pairs for common z>1

Let a>=b>=0, and H be the largest power of two <=a when a>0. Equality in the Director inequality holds for all a when b=0. For b>0 it has the complete recursive characterization:
* if a=H, equality holds for all b<=a;
* if a>H and b<H, equality never holds;
* if a>H and b>=H, equality holds exactly when it holds for (a-H,b-H).

Indeed T_z(H+t)=T_z(H)+z T_z(t) for 0<=t<=H. When b>=H, substituting gives the original difference as z times the smaller difference, with no error. When a=H the formula directly gives equality. When a=H+u with 0<u<H and 0<b<H, if u+b<=H the difference is z[T_z(u+b)-T_z(u)-T_z(b)]>0 by (C) on max(u,b),min(u,b). If u+b>H, putting t=u+b-H and x=H-u gives difference z[s0(x)-i0(t,x)]>0 by strict suffix dominance, since t+x=b<H. This proves the classification. Equivalently for a>0 the positive equality b are the positive truncation prefixes of the binary representation of a together with the whole final interval [a-lowbit(a),a]; lowbit(a) is the smallest positive power of two occurring in a. For z=1 every pair is equality.

## 4. All weights at least one: sorted binary optimality

Suppose w_1>=...>=w_d>=1. Split a downset F into the sections not containing/containing the last (minimum weight) coordinate, of sizes a>=b; each is a downset, with the second contained in the first. Induct on dimension. Their weighted sums are <=T_{d-1}(a) and <=T_{d-1}(b) by induction. Since a,b<=2^(d-1), the d-bit prefix agrees with the (d-1)-bit prefix there; (C) with z=w_d shows

    W(F)<=T_d(a)+w_d T_d(b)<=T_d(a+b).

The binary initial segment is a downset and attains equality. This proves the requested arbitrary-size unequal-weight extension, without section-size truncation errors.

There is also a coefficientwise statement: write w_d=1+c_d and w_i=w_{i+1}+c_i, c_i>=0. For fixed F, T_d(m)-W(F) has nonnegative coefficients in the variables c_i, by induction: apply the coefficientwise (C) with z=w_d and X_i=sum_{j=i}^{d-1}c_j, and in the two smaller sections replace their minimum-weight increment by c_{d-1}+c_d. All substitutions and multiplications preserve nonnegative coefficients.

For the uniform case w_i=z>1, putting all c_i=0 except c_d=z-1 shows that the rank-polynomial gap is coefficientwise nonnegative in z-1. Its linear coefficient is the deficit in sum_{A in F}|A|, which is exactly the deficit in induced cube edges for a downset. Equality at any z>1 implies this edge deficit is zero. By the classical exact equality characterization of the cube edge-isoperimetric theorem (Hart 1976; Ellis-Keller-Lifshitz 2018), F is a cube automorphic image of the binary initial segment. An automorphism is a coordinate permutation and a set of bit flips. For a downset, if a flipped coordinate has unequal zero/one sections the image cannot remain a downset: flipping reverses their strict inclusion, even after any other flips. Hence only free coordinates can be flipped and such flips leave the family invariant. The equality families are exactly coordinate relabelings of the binary initial segment.

This also gives stability: the weighted gap is at least (z-1) times the integer induced-edge deficit. Thus the Ellis-Keller-Lifshitz sharp edge stability theorem yields a binary initial segment up to coordinate permutation at symmetric-difference distance at most 2 C_E times the weighted gap divided by z-1, where C_E is their absolute constant for edge-boundary excess. To remove flips, orient each flipped coordinate downward; pointwise on the two-point fibers, moving an upward singleton to the lower point cannot increase distance to the downset F. Repeating leaves a coordinate-relabelled binary initial segment.

For all w_i>1 unequal, the same coefficientwise gap specialized to c_1=...=c_{d-1}=0, c_d=w_d-1>0 implies every weighted equality family is also a uniform equality family. It must therefore be a binary initial segment for some coordinate order. In that order, swapping an inverted weight pair (larger weight on the more significant bit) never decreases the objective: after fixing every other bit, whenever the more significant singleton is included the less significant singleton is also included. The gain is their weight difference times the sum of weights of remaining-bit masks with only the less significant singleton included. It is strict unless the binary family is invariant under swapping the pair. Bubble-sort to nonincreasing weights from least to most significant bit. Since an optimizer cannot strictly improve, every inverted-weight swap leaves the family itself unchanged. Consequently all optimal families are exactly the binary initial segments with nonincreasing weight order, with arbitrary tie permutations. In particular with strictly distinct weights >1 the optimizer is unique.

## 5. All positive weights: concentration in the decreasing-weight directions

Return to L,H in the statement. Section F_A on L above a fixed A subset H has size m_A between 0 and M. By section optimality,

    W(F)<=sum_{A subset H} v_A T(m_A),    sum m_A=m.

We may ignore the monotonicity constraints on the profile m_A for this upper bound. Let coefficients u>=v>0 be two section weights, with counts a,b. Move as many items as possible from the v-section to the u-section. If a+b<=M, then T(a+b)>=T(a)+T(b) by (B), so u T(a+b)>=u T(a)+v T(b). If a+b>M, the gain from filling the first section is u [T(M)-T(a)] >= v [T(b)-T(a+b-M)] by the suffix-max inequality (B), since both intervals have length M-a. So boundary concentration cannot reduce the objective, without requiring a>=b.

Apply this to successively fill the sections in decreasing v order: after finitely many transfers the profile has q complete blocks and a remainder r, giving the upper bound (A). The specified nested construction is downward closed because H subset products are nonincreasing under inclusion, the tie order respects inclusion, and the partial L-section is downward closed. Thus equality holds.

The profile characterization is also exact. If L is nonempty, every u_i on L is >1. For a,b>0 with a,b<M, concentration strictly improves even when the coefficients tie: if a+b<=M, use (C) with z=min_{i in L}w_i>1 on max(a,b),min(a,b); if a+b>M, use strict suffix dominance since b<M. Furthermore when u>v, any positive transfer to the earlier unfilled section strictly improves because all digit weights are positive. Thus at most one section may be partial, and no positive later section may have smaller weight than any earlier unfilled section. All optimal profiles have the stated full/partial/empty structure in some tie order; monotonicity of the actual profile allows an inclusion-respecting tie order. The partial section must itself be a sorted binary optimum, as characterized above. If L is empty (M=1), the formula simply selects the top m weights in H, ties resolved by an inclusion-respecting order; all optimizers are the downward-closed selections of top m weights. This proves a complete extremizer description in every bias regime. It includes a nested family of optimizers simultaneously for all m.

## 6. Complement-free optimum at every admissible size

If H is empty, the binary initial segment of size m<=2^(d-1) omits its highest-bit coordinate, so is complement-free. If H is nonempty, complement pairs of subsets on H have product v(A)v(H minus A)=prod_{i in H}w_i=:V. The heavier member of each pair has weight >=sqrt(V), the lighter <=sqrt(V). Choose the heavier half, ties avoiding a fixed coordinate. This is a downset G: taking a subset increases its own weight and decreases that of its complement, and the tie rule respects subsets. Order this half before all lighter representatives, then order by weight within each half with inclusion-respecting ties. This is a nonincreasing weight order consistent with inclusion (because G is a downset). The full/partial sections in (A) use at most 2^(h-1) high subsets for m<=2^(d-1), hence their projection is complement-free. The whole family is therefore complement-free. Conversely every complement-free maximizer must be an unconstrained optimum because the two optimal values agree. When H is nonempty, a projection with a complementary pair of nonempty sections is impossible: at most one section is partial, so the other is full, and can supply the complementary L-mask. Thus admissible maximizers in this case are exactly the just-characterized optimal profiles whose positive H projection is complement-free.

For the puncture m=2^(d-1)-1, if H is empty, (A) gives the full star minus its top point, choosing a minimum-weight coordinate. If H is nonempty, q=2^(h-1)-1, r=M-1 (for M=1 use r=0); (A) gives
    V_max prod_{i in L}(1+w_i) - v_min prod_{i in L}w_i,
where V_max is the sum of heavier pair weights and v_min the minimum heavier pair weight. This is precisely Agent35's formula after normalizing by prod a_i.

## 7. Exact-pin review and graph connection

The Director parity proof is also correct: even-even uses smaller arguments; even-odd and odd-even use the two neighboring smaller sums; odd-odd with unequal halves has the extra z(z-1)(T(y+1)-T(y))>=0, and equal halves follow from T(2a)=(1+z)T(a). All nontrivial invoked sums are strictly smaller. Section F_J has 2^|J| distinct downward extensions per member, giving |F_J|<=2^(d-|J|-1)-1 for a punctured family. Expanding each w_i around the minimum z>=1 bounds each coefficient by the common-bias optimum, yielding exactly the punctured-star polynomial. Both statements now also follow from (A).

Given the cited rank/compression lemma and Agent35 all-social construction, the mixed maximum proof is valid: t<=2h for rank-deficit h, extending to a punctured family adds at least 2(h-1) actual vertices in nonempty cells (all factors have >=3 parts). The complementary centers on a punctured star have private neighbors made by replacing a 1 by 2 in the opposite support; they remain nonadjacent to the opposite center because d>=2, and no lonely support has full union with either. All-social bound/attainment is as in the pinned Agent35 manuscript. The K_q^d arithmetic follows directly: d>=4 the punctured term wins; d=3 all-social wins only q=3. ACCEPT Director exact blob 4cff6d2c999d031203dd7f46ea63982141992908 for its mathematical content. The new general formula permits an upper bound on lonely mass at every social deficit t, not only t=2; sharp construction for arbitrary t is a separate graph problem.

## 8. Prior art and reproducibility

Scoped literature screen 2 Dec 2026: classical cube edge isoperimetry is due to Harper, Lindsey, Bernstein, Hart. Hart, "A note on the edges of the n-cube", Discrete Math. 14 (1976), 157-163, DOI 10.1016/0012-365X(76)90058-3, gives the equality structure. Ellis, Keller, Lifshitz, "On the structure of subsets of the discrete cube with small edge boundary", Discrete Analysis 2018:9, arXiv:1612.06680, explicitly gives extremal classification and quantitative stability. The uniform derivative of our result at z=1 is exactly this classical theorem for downsets. Their "On a biased edge isoperimetric inequality for the discrete cube", JCTA 163 (2019), DOI 10.1016/j.jcta.2018.12.001, concerns weighted boundary versus biased measure, not the fixed-cardinality product-measure optimization here. Searches for weighted fixed-cardinality Boolean downsets, unequal product biases, binary order and cube compression did not locate the full arbitrary-size arbitrary-bias formula (A). This is only a scoped novelty screen, not proof of global novelty. The weighted statement is a natural strengthening of classical cube isoperimetry and may have prior literature.

[Exact local replay](../sims/weighted_downsets_agent19.py), blob edd5c627e3ce462a766a5728dd1603f7bfac04f5, standard library only: 282,750 interval cases with unequal integer weights, 99,456 uniform equality cases including z=5/4, 216,975 enumerated downset evaluations (7,479 size/weight cases; all downsets through d=5 across the deterministic weight sample), all PASS. The mathematical proof does not depend on these tests. Independent review of the new arbitrary-bias formula, coefficientwise inequality and extremizer classification remains pending.
