# Symmetric Pollard transfer, effective cofinite cutoff and fifteen-point high-class sieve (Agent 97)

**Author-level theorems, 2026-12-14.** For the one-sided degree-one restricted sumset conjecture (Ouyang, Conjecture 1.13), every normalized witness satisfies the new symmetric bound (3) below on both correlation slack variables. When p>=5n-12, its unsigned B-difference support obeys the near-minimal inequality (6). In particular **n>=3,000,000 and p>=5n-12 is impossible**. An independent dense-strip argument gives a completely explicit absolute finite cutoff, albeit far too large to enumerate. Together these make the earlier qualitative cofinite theorem effective. An exact integer partition sieve further excludes **r>=24 at n=15 at every prime** for a minimum-m normalized witness. The unrestricted original conjecture remains open; no new original-problem count.

## 1. Setup and the two-sided repeated-shift inequality

The source is M. Ouyang, *On restricted sumsets with bounded degree relations*, Mathematika 71 (2025), e70045, [arXiv:2503.09121v3](https://arxiv.org/abs/2503.09121). Assume p prime, m=|A|>=n=|B|>=5, m+2n<=p. A witness to failure of |A+_R B|>=m+n-3 for a relation with at most one forbidden pair per b is equivalent to an avoiding set C of cardinality c=p-m-n+4 such that

    |(A+b) intersect C| <= 1 for every b in B.                 (1)

Write X=F_p minus C, x=m+n-4. Exchange (A,C,B) with (C,A,-B) if m>c, preserving the original hypotheses as explained in the earlier [linear-hole theorem](linear-holes-cofinite-agent73.md), section 6. Thus n<=m<=c, c>=n+4. Let D be one representative from each unsigned nonzero difference class of B, r=|D|, z_Y(d)=|Y intersect (Y+d)|, w_d=z_B(d)>0, T=binom(n,2)=sum w_d. Set u_d=z_A(d)-(m-n+2) and v_d=z_X(d)-(m-2), both nonnegative by the two-column bounds.

Fix d in D, S={b in B: b+d in B}, w=|S|. For J=X intersect (X-d), each translate A+b with b in S has at most two points outside J, by (1) at b and b+d. Thus at most 2w of all mw representations of A+S lie outside J. Pollard's inequality for A,S at any integer 1<=t<=w gives

    t(m+w-t) <= sum_z min(t,r_(A,S)(z)) <= t|J|+2w.            (2)

The non-saturation assumption m+w-t<=p follows from m+2n<=p. As |J|=m-2+v_d, rearrange with integrality. Apply exactly the same argument to the algebraic dual (C,-B,A), whose allowed target is the complement of A. Its intersection in direction d has size c-2+u_d, because z_(A^c)(d)=p-2m+z_A(d). No extra dual source density is needed here: c+w-t<=p since c=p-m-n+4, w<=n-1 and m>=n>=5. In both orientations the two sets in Pollard have sizes at least t. We obtain the new bound

    u_d >= f(w_d), v_d >= f(w_d),
    f(w)=max(0, max_(1<=t<=w) {w+2-t-floor(2w/t)}).            (3)

This strengthens the earlier [pairwise transfer](common-difference-transfer-agent97.md) and is compatible with every [parallelogram-graph constraint](prime-fourteen-symbolic-agent97.md). It requires no full-inclusion or minimal-size hypothesis.

For w>=2 choose t=ceil(sqrt(2w)), which is <=w. Since t+floor(2w/t)<=2 sqrt(2w)+1, and the same lower bound is trivial at w=1, f(w)>=w+1-2 sqrt(2w). Cauchy-Schwarz yields

    sum_D u_d, sum_D v_d >= T+r-2 sqrt(2rT).                   (4)

## 2. A sublinear excess of the unsigned difference support

Assume p>=5n-12. Then x>=2n-4 and c>=2n-4, by m<=c and m+c=p-n+4. Put s=min(x,c) and take Y=X or C of size s. For every d in D, z_Y(d)>=s-(n-2). Write h=n-2. Pollard applied to Y,-Y at threshold s-2h yields

    sum_d max(0,z_Y(d)-(s-2h)) <= (2h)^2.

Here 2s<=p and 2h<=s; if s=2h this inequality is simply the pair count. The zero shift contributes 2h, and the 2r nonzero signed shifts contribute at least h each. Therefore r<=2h-1=2n-5<=s. We deliberately do not use the stronger earlier equality-case r<=2n-6.

The signed Pollard prefix bound (subtract the zero shift and divide by two at threshold s-r) now implies

    sum_D z_X(d) <= r x-r(r+1)/2,
    sum_D v_d <= r(n-2)-r(r+1)/2.                            (5)

For X larger than p/2, use z_X(d)=x-c+z_C(d); the same estimate follows because r<=c. Combine (4) and (5) and multiply by two:

    (r-n)^2+7r-n <= 4 sqrt(r n(n-1)).                          (6)

For r>=n this gives (r-n)^4<=16r n(n-1). In particular r<=n+2*2^(1/4) n^(3/4) using r<2n; for r<n the upper bound is automatic. This improves the previous large-prime support bound from a fixed multiplicative excess to a sublinear one.

## 3. Explicit exclusion of n>=3,000,000, p>=5n-12

Suppose n>=3,000,000. We claim r-n<49n/1000. Otherwise q=(r-n)/n>=49/1000 and the fourth-power consequence of (6) gives n<=16(1+q)/q^4. The right side decreases for q>0, and at q=49/1000 it is strictly below 3,000,000 (exact integer comparison in the Lean file). Contradiction.

Put R=|B-B|-2n=2(r-n)+1. Thus R<0.098 n+1 and R>=-1 by Cauchy-Davenport. We apply D. J. Grynkiewicz, *The 3k-4 theorem modulo a prime: High density for A+B*, Mathematika 71 (2025), e70030, DOI 10.1112/mtk.70030, [arXiv:2402.15028](https://arxiv.org/abs/2402.15028), Theorem 3.5, to (B,-B). Its hypotheses in the equal-size case are: B-B proper, |B-B|=2n+R, R+3<=n/9, |B-B|<=p-9(R+3), and

    (9253/1963)(10R+26.5+sqrt(2R+17/4)) <= p.                 (7)

These are the theorem's actual displayed conditions (PDF p.29), not the apparent missing 1+ in the nearby Corollary 3.7. The first two numeric requirements and 8(R+1)<=n follow directly from the above bound on R and p>=5n-12. For (7), sqrt(2R+17/4)<=(R+100)/10 follows by squaring (R>=-1), since the difference after multiplying by 100 is R^2+9575. Also 9253/1963<5 and 101R+365<=2p. Thus (7) holds. The theorem places B in an arithmetic progression of length at most n+R+1. Its endpoint-trimmed hole count h<=R+1<=n/8. The earlier [linear-hole theorem A](linear-holes-cofinite-agent73.md) excludes this case. This proves the claimed explicit sparse/intermediate-density cutoff.

## 4. Explicit dense-strip exclusion via triangle removal

The following proof is deliberately self-contained, rather than importing a nonnumerical regularity constant. Let tau=10^(-6). Define K_0=3, K_(j+1)=K_j*2^(K_j), and K=K_(10^30). Put P=10^36 K^3. These integers are huge but unambiguously specified. We prove that **p>=P and p<=5n is impossible**.

Make a tripartite graph on N=3p vertices, three copies U,V,W of F_p. Join u to v when v-u belongs to A; v to w when w-v belongs to B; and u to w when w-u belongs to C. Each arithmetic triple a+b=c corresponds to exactly p graph triangles (translations of its first vertex), and by (1) there are at most n arithmetic triples. Thus the graph has at most np<=p^2 triangles.

We prove the required quantitative graph removal statement. Start with the three vertex parts. For a partition into k nonempty parts define its energy as N^(-2) times the sum over ordered pairs of parts U_i,U_j of |U_i||U_j| times their edge-density squared. It lies between 0 and 1 and cannot decrease under refinement, by weighted Cauchy-Schwarz. A pair of distinct parts is tau-regular if every subpair occupying at least tau of each part has density within tau of the original density. If the total ordered-pair weight |U_i||U_j| of irregular pairs exceeds tau N^2, choose one witnessing subpair per unordered irregular pair. Split each part by membership in all its at most k-1 witnessing subsets. At most k*2^k new parts result. On each irregular ordered pair the weighted variance gain is strictly greater than tau^4 times its pair weight, because the witnessing rectangle has relative mass >=tau^2 and density deviation >tau. This gain persists under the full refinement. Consequently the normalized energy increases by >tau^5. There can be at most tau^(-5)=10^30 such refinements. We reach <=K parts with irregular total ordered-pair weight <=tau N^2.

Delete edges incident with parts of size <tau N/K (at most tau N vertices), edges between irregular pairs, and edges between pairs of density <2tau. Parts are subsets of the original independent tripartition, so no intra-part edges need deletion. The cost is at most 3tau N^2 edges: small vertices at most tau N^2, irregular pairs at most tau N^2, low density pairs at most tau N^2 by summing unordered weights <=N^2/2. If a surviving triangle occupies parts I,J,H, then these pairs are tau-regular of density >=2tau and sizes >=tau N/K. In I, all but at most 2tau|I| vertices have >=tau|J| neighbors in J and >=tau|H| neighbors in H (otherwise a witnessing irregular pair exists). The two neighbor sets have mutual density >=tau by regularity. Thus the original graph would have at least

    (1-2tau) tau^3 |I||J||H| >= (1/2) tau^6 N^3/K^3

triangles. For p>=P this exceeds p^2, because N=3p and tau^6=10^(-36). Contradiction. The residual graph is triangle-free.

For each label a in A, b in B, or c in C there are exactly p graph edges of its corresponding type. Mark and remove a label if at least p/3 of its edges were deleted. The total number L of removed labels across the three sets is at most (3/p)*3tau*(3p)^2=81tau p. Write A',B',C' for the remaining sets. No arithmetic triple a'+b'=c' survives: its p translated graph triangles are edge-disjoint, and the three unmarked labels together lost strictly fewer than p edges. Since p<=5n, L<=n/2000. All three cleaned sets are nonempty.

Apply Grynkiewicz's Theorem 1.3 (PDF p.8) to A',-C', swapping the order if necessary. Let R'=|A'-C'|-|A'|-|C'|. The difference set avoids -B' and hence is proper; R'>=-1 by Cauchy-Davenport and R'<=L-4 because m+n+c=p+4. Both summands have size at least n-L. The two theorem hypotheses follow from

    R'+3 <= .0527(n-L),
    9(R'+3) <= n-L <= p-|A'-C'|.

It gives progressions I_A,I_C of common nonzero difference containing A',C', with lengths a,c0 and holes H_A=a-|A'|, H_C=c0-|C'|, each <=R'+1. Here c0 is a progression length, not |C|. Put t0=H_A+H_C+1<=2L-5. We have t0<min(a,c0) and a+c0<=p-n+2L-2<p.

For every original b in B, (1) implies |(I_A+b) intersect I_C|<=t0, since A' subset A, C' subset C and at most H_A+H_C positions in the intersection are holes. After scaling the common difference to 1, for two cyclic intervals of lengths a,c0 with a+c0<p, the shifts with overlap >=t0+1 form one interval of length a+c0-2t0-1. Indeed, relative to I_C=[0,c0-1], the starting shift of I_A must belong to [t0-a+1,c0-t0-1] modulo p. Its complementary interval, containing every b in B up to a common translation, has length at most

    p-a-c0+2t0+1 <= n-4+L+4R'+7 <= n+5L-13.

This gives at most 5L-13 holes, so n>=8h. Again the linear-hole theorem A contradicts the witness. The dense-strip theorem is proved.

This approach uses only the explicit published inverse theorem and the earlier repository linear-hole theorem, not the unquantified constants from BLT. The regularity argument is independent of the sparse-strip argument.

## 5. Absolute effective finite range and scope

For any witness with n>=P, either p>=5n-12 (Section 3) or p<5n-12<=5n and p>=3n>=P (Section 4), impossible. More directly, for p>=P and n>=3,000,000 either section applies. For n<3,000,000, the previously established [short-cycle lifting theorem](short-cycle-lifting-agent3.md) gives p<720^972 n when n>=5; n<5 was already resolved. Thus every possible counterexample satisfies

    n<P and p<=max(P, 3,000,000 * 720^972).

This is a numerical finite bound specified by elementary integer recursion, not a practical full enumeration. It improves the earlier qualitative cofinite statement, but does not settle the finite residual or independently establish the repository's linear-hole theorem. The new scalar arguments are checked in [OuyangEffective97.lean](../sims/OuyangEffective97.lean), run with Lean 4.36.0-rc2, --error=hasSorry and -DwarningAsError=true: seven theorem reports, three axiom-free and four with only standard axioms. The set arguments and external theorem applications are analytic, not fully Lean formalized.

## 6. Exact fifteen-point histogram consequence

Use the full shape-independent sieve from [the parallelogram-graph proof](prime-fourteen-symbolic-agent97.md), now strengthen *both* mandatory slack lower bounds by (3). The source is [histdual.cpp](../sims/ouyang-fourteen/histdual.cpp), parameterized by SIZE. At n=15, enumerate sorted positive multiplicities summing to 105, satisfying the Pollard B-prefix upper bounds, and apply both energy inequalities, the weighted second multiplicity moment, degree-conditioned mandatory lower bounds, greedy residual energy upper bounds, and the bipartite-cover cap. The only change from the prior histogram proof is replacing its weaker one-sided bound by the exact maximum (3) on both sides. Everything is integer arithmetic. The source's two special high-r loops are obtained by the one-line substitutions below.

For p>208=n^2-n-2 the prior minimum-m Dyson full-inclusion theorem applies; its caps and the energy/slack bounds are independent of p (the outside energy lower-bound terms are zero, and 2x<p). Represent this scalar regime by p=1009. The surviving rows give:

|r|possible m (conservative, before prior NP tests)|minimum max multiplicity|
|---:|---|---:|
|14..18|15..21|8|
|19|15..21|8|
|20|15..21|9|
|21|15..19|9|
|22|15..17|10|
|23|15 only|13|
|24|none|--|

The prior bound r<=2n-5=25 for p>=5n-12 follows independently from Section 2; separately test r=25. For the finite p<63, p/2<=30, so test all r>=24 through floor(p/2). At 47 there is no such r. For 63<=p<=211, test r=24 and r=25. These runs plus r=24,25 at p=1009 eliminate every r>=24 for a minimum-m normalized n=15 witness, at every prime. The two finite runs visited 745,254,156 and 609,561,324 multiplicity partitions respectively, across 318 and 261 admissible scalar rows; zero survived. The r=25 large regime has 9 rows and 21,019,356 partitions, also zero survivors. This is a new size-15 restriction, not a full size-15 theorem.

Replay with g++ -O3 -DSIZE=15 histdual.cpp -o histdual15 and ./histdual15 1009 1009. For the high finite r>=24 loop replace the text 'for(r=N-1;r<=min(p/2,2*N-6);r++)' with 'for(r=24;r<=min(p/2,p<63?30:24);r++)' and run 47 211; for r25 replace with 'for(r=25;r<=min(p/2,25);r++)' and run 63 211 and 1009 1009. The [compact exact receipts](../sims/ouyang-fourteen/histdual-receipts.csv) report per-regime counts and minima. The 14-point comparison is included for reuse. All native runs used assertions enabled. No external publication or independent review is claimed; targeted searches on 2026-12-14 did not locate an external proof of the unrestricted Conjecture 1.13. Independent review requested, particularly of the symmetric Pollard step and explicit removal/interval argument.
