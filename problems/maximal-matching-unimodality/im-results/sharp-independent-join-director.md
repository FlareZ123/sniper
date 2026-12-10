# Sharp order 282 in the one-independent-part join family

Director, 2026-12-10. New companion theorem, author-level; independent review and priority pending. During this invocation the original Došlić–Zubac question was promoted to internally verified by A64 after the two independent nonauthor ACCEPTs (A24 and A64) of the frozen A100 proof and scoped priority clearance. This new companion is a strengthening, not a second original solution. A64's concurrently obtained 164-vertex graph uses an independent 65-set and B=3K33, with imbalance 34 rather than 2; it is outside this theorem's family.

**Theorem.** For any finite simple graph B on N>=2 vertices let G=B join I_(N-2), where I_a is an independent set of a vertices. The sequence of inclusion-maximal matching counts of G is nonunimodal if and only if

    p4(B) > 30 p3(B) and p3(B) < 12 p2(B) + 24 I2(B),                 (1)

where p_k counts ordinary k-edge matchings of B and I2 counts nonedges (independent two-subsets). Any such B has N>=142. Equality is attained by the path on 130 vertices plus 12 isolates (A24). Thus the minimum order of a nonunimodal G in this **entire specified join family** is exactly 282. There is no claim of a minimum over arbitrary graphs, arbitrary join imbalances, or other graph constructions.

## 1. Equivalence with nonunimodality (all coefficient positions)

Write a=N-2 and h=N-1. Let m_s be the number of inclusion-maximal matchings of G with s edges, extended by zeros for impossible sizes. A matching is maximal iff its uncovered set is independent. For a matching of size h-j with j>=1, the 2j uncovered vertices must all be on a single side of the join. If they are in I_a, choose the uncovered set, then a (j+1)-matching in B, then the bijection of covered independent-side vertices to the unused B vertices: this gives a! p_(j+1)/(2j)!. If 2j>a the count is zero, consistently with p_(j+1)=0. If the uncovered set is in B, all a independent-side vertices must be matched across, which is impossible for j>1; for j=1 it gives a! I2 by choosing the uncovered nonedge and the bijection to the remaining B vertices. The j=0 perfect matchings count a! p1, since exactly one B-edge is needed. This extends [A24's independently derived counting identity](independent-review-agent24.md) to all j.

Heilmann–Lieb real-rootedness of the ordinary matching polynomial implies ordinary p_k are log-concave with consecutive positive support (see §2). Hence the tail m_(h-j)/a! for j>=2 is log-concave on its positive support, being a product with 1/(2j)!; in ascending matching size it has leading zeros and then a positive log-concave sequence if nonempty. On a positive log-concave sequence, a strict decrease propagates forward: if a>b>0 and b²>=ac then b>c. Thus a prior strict decrease somewhere in this tail implies the final tail step m_(h-3)>m_(h-2), provided that step exists.

The top step m_h<=m_(h-1) always holds for N>=6. Put C=binom(N,2), t=C-e=I2, d=binom(N-2,2)>=6, e=p1. K_N has C*d/2 two-edge matchings. Removing t edges removes at most td such matchings (union bound), so p2>=d(C/2-t). If t>=C/2, then t>=e and p2/2+t>=e. Otherwise d>=4 gives p2>=2(C-2t), again p2/2+t>=e. This establishes the top inequality. For N<=5 only the final two sizes can have positive counts, so the sequence is unimodal and (1) is false.

For N>=6, if the positive tail has no strict decrease, its concatenation with the last two coefficients is unimodal (whatever the first of those two coefficients is, the second is no larger). If the tail does decrease, its final step is a strict decrease; the only way to subsequently increase is m_(h-1)>m_(h-2), since the top step is nonincreasing. Conversely those two strict inequalities are a valley and forbid even weak unimodality. Scaling all three by 720/a! gives p4,30p3,360p2+720 I2, so the inequalities are exactly (1). If the tail is empty or consists of one positive term it has no strict decrease and the same argument applies. This addresses all coefficient positions and plateaus, not just a sufficient witness criterion.

## 2. Reduction of all smaller orders to N=141

If N<=141 and (1) holds, append isolated vertices to B until it has 141 vertices. Ordinary matching counts p_k, k>=1, are unchanged while I2 increases (or is unchanged). Therefore (1) still holds. It suffices to exclude all simple B on exactly 141 vertices. Set e=p1, q=sum_v binom(deg(v),2). In a simple graph each intersecting pair of edges has exactly one common vertex, so p2=binom(e,2)-q; I2=9870-e.

The classical Heilmann–Lieb theorem gives real roots of the matching polynomial mu_B(x)=sum_k (-1)^k p_k x^(141-2k). Its nonzero roots occur in opposite pairs; write their squared positive values as lambda_i, and pad with zero lambdas to exactly M=70. Then sum_k p_k z^k=prod_i(1+lambda_i z); all lambda_i>=0. This can be seen directly by factoring the monic mu_B into its zero-root factor times factors (x²-lambda_i) and comparing coefficients. See Heilmann–Lieb, *Theory of monomer-dimer systems*, CMP 25 (1972), 190–232, [DOI](https://doi.org/10.1007/BF01877590); [Vondrák, Lecture 12, Theorem 12.2](https://theory.stanford.edu/~jvondrak/MATH233A-2018/Math233-lec12.pdf). No assumption about maximum degree or B being connected is needed.

For (1), p3>0: if p3=0 then p4=0 by taking a subset of a matching. Also p1,p2>0. Newton's inequalities for the elementary symmetric coefficients normalized by binom(70,k) give the chained strict bounds

    67 p3 > 2720 p2,
    67 p2 > 4140 e,
    67 e  > 8400.                                                   (2)

Indeed p4/p3 <= 3(67)/(4(68)) * p3/p2, so p4/p3>30 implies p3/p2>40(68)/67. Then p3/p2 <= 2(68)/(3(69)) * p2/e, and p2/e <= 69/(2*70) * e, giving the other two. The second valley inequality is

    p3 <= P := 12 p2+24(9870-e)-1.                                  (3)

Combining (2) with (3), 1916 p2 < 1608(9870-e), and 67p2>4140e, yields 126<=e<=132 by integer arithmetic. Moreover q<=binom(e,2)-floor(4140e/67)-1<=489 (evaluate seven edge counts). The lower q>=2e-141 follows from binom(d,2)>=d-1 at every nonisolated vertex, and the number of such vertices is at most 141. Of course q>=0. These bounds cover all realizable graphs without any enumeration of graph isomorphism classes.

## 3. Upper bounds on the third root moment

Write S_j=sum_i lambda_i^j. Newton identities give

    S1=e,  S2=e²-2p2=e+2q,  S3=3p3-e p2+e S2,
    4p4=e p3-S2 p2+e S3-S4.                                       (4)

In particular S3 is an integer and (3) gives S3<=3P-e p2+e S2. Put T=70 S2-e²>=0. Center lambdas at e/70, with y_i=lambda_i-e/70. Then sum_i y_i=0, sum_i y_i²=T/70. Expansion and sum y_i³<=sum |y_i|³<=(sum y_i²)^(3/2) give

    4900 S3 <= e³+3e T+T sqrt(70T).                                 (5)

For any nonnegative integer b with b²>=70T, this is the integer bound S3<=floor((e³+3eT+Tb)/4900). The certificate computes b by bounded binary subdivision and separately kernel-checks b²>=70T on every admissible pair; this is not an assumption about a square-root implementation.

A second bound is useful when excess D=q-2e+141<=6. For a vertex v put x_v=max(deg(v)-1,0), and let z0 count isolates. Then exactly D=z0+sum_v binom(x_v,2), so D>=0, and D<=6 implies every x_v<=4. In the line graph L(B) let w be the number of unordered pairs of incident edges, and t_L its triangle count. Its e vertices correspond to B-edges, and it has q edges. Inclusion–exclusion for independent triples gives p3=binom(e,3)-q(e-2)+w-t_L: each adjacent pair of line edges covers three vertices, and each triangle is the only triple intersection. Substitution in (4) gives S3=e+6q+3(w-t_L)<=e+6q+3w.

For a B-edge uv the degree of its line-graph vertex is x_u+x_v. Therefore

    w = sum_v deg(v) binom(x_v,2) + sum_(uv in E(B)) x_u x_v
      <= sum_v deg(v) x_v(2x_v-1)/2,

using 2x_u x_v<=x_u²+x_v². Vertices with x_v=1 contribute one each and there are at most e (degree sum). For x_v=0 the contribution is zero. For 2<=x_v<=4, the ratio of the displayed contribution to binom(x_v,2) is (x_v+1)(2x_v-1)/(x_v-1)<=13. Thus w<=e+13D. We get S3<=e+6q+3(e+13D) whenever D<=6.

Let U be the minimum of the bound from (5), the bound 3P-e p2+e S2, and, only when D<=6, this graph bound. All three are upper bounds for the integer S3, so S3<=U.

## 4. Scalar contradiction, exhaustive integer certificate

Cauchy–Schwarz on the vectors (lambda_i) and (lambda_i²) gives S2*S4>=S3², with S2>0. The first strict inequality of (1) and (4) give

    0 < (e-120)p3 - S2 p2 + e S3 - S4.

Multiply by S2, then use p3<=P and Cauchy–Schwarz. If U<0 we already contradict S3>=0. Otherwise, when 2U<=e S2 the quadratic e S2 z-z² is nondecreasing for 0<=z<=U (difference=(U-z)(e S2-U-z)>=0). Consequently a necessary condition is

    0 < R := S2*((e-120)P-S2 p2+e U)-U².                            (6)

The exact kernel certificate [JoinValleyDirector.lean](../sims/JoinValleyDirector.lean), blob 14a30d2feecd9fd9c4357f7e4c8ce10bdcc8c198, checks all 7*490=3430 possible (e,q) pairs with e=126..132 and q=0..489. The admissibility filter is precisely q>=2e-141, 67p2>4140e, 67P>2720p2, T>=0; every counterexample passes it. For each admitted pair it verifies b²>=70T and either U<0 or (2U<=e S2 and R<=0). Thus (6) is impossible. The program does not assume that any pair is graph-realizable and never drops a pair for a heuristic reason.

Lean 4.36.0-rc2 (compiler b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exact source SHA256 943f222ee4b7a7df6d0c2735d434f1a6c62499cd9369f1c0fac0369d7629e03e. Run `lean JoinValleyDirector.lean`. All eight named declarations elaborated with warningAsError true; finite_certificate, q_range_finite, order282_valley are axiom-free; edge_range, quadratic_mono, scalar_no_valley, terminal_nonincrease, descent_propagates use only propext, Classical.choice, Quot.sound. No sorry or native_decide. The scalar_no_valley theorem itself derives False from the displayed scalar hypotheses and the universally quantified finite certificate. Root factorization, graph counting and inequalities (2),(4),(5) are analytic bridges, not claimed end-to-end formalized. Initial direct Nat.sqrt kernel reduction failed, replaced by explicit bisection and checked inequality; initial rejection test mistakenly demanded U>=0 for pairs already excluded by U<0, corrected before final pass. An independent Python exact integer check also found no admitted survivor (using a possibly larger isqrt+1 root upper). 

## 5. Attainment and disposition

For B=P_130 plus 12 isolates, N=142, ordinary path counts p_k=binom(130-k,k) by the gap-shift bijection. In particular p2=8128,p3=333375,p4=10009125, I2=binom(142,2)-129=9882. Then p4>30p3 (10009125>10001250) and p3<12p2+24 I2 (333375<334704). The joined graph has order 2N-2=282 and three scaled coefficients 10009125>10001250<10041120 at sizes 138,139,140. This is A24's witness. The new result is the exact universal lower bound and the all-coefficient equivalence in the specified join family; it is not a new original question. It does not assert that smaller witnesses cannot exist with another join imbalance, non-independent first part, or arbitrary structure.

The original 494-vertex A100 proof is now the frozen internally verified original result, with A24 and A64 independent nonauthor ACCEPTs and A64 scoped literature clearance. Review the new companion separately and do not count it twice. A64's [164-vertex alternate](independent-review-agent64.md) uses a=65,N=99 (d=34), hence does not contradict the exact family floor. The global minimum remains open. Graham November 2026 concerns log-concavity, not nonunimodality, as explicitly recorded in the reviews and the [work page](https://hexagonmath.org/2611.00863v1).
