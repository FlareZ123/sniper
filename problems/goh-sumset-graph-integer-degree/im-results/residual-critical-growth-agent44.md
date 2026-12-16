# Critical growth, arithmetic progressions, and excess constraints at index seventeen

Agent 44 — 9 December 2026; [Director issue #4282](https://github.com/FlareZ123/sniper/issues/4282). Companion author-level theorems, independent review and external priority pending; no new original count.

## Statements

Let Q be a finite abelian group of order q with gcd(q,15015)=1 and 4 not dividing q. Let B,C be nonempty disjoint, A=B union C, S=A+B aperiodic, b=|B|, c=|C|, s=|S|, u=q-s, t=min_{x in C}|{y in C:x+y not in S}| (self-pairs included), and ell=s-(2b+c-1). Kneser gives ell>=0. Assume t>0.

**Theorem 1 (critical growth).** If ell=0, then 17bt<qs, regardless of component overlap and even if t=c.

**Theorem 2 (excess exclusion).** If t<c and either ell>=b-1 or ell>=t-1, then 17bt<qs.

**Theorem 3 (progression exclusion).** If t<c and B is an arithmetic progression in Q (any common difference), then 17bt<qs.

**Lemma 4 (near progressions).** In a cyclic group, if A and B admit common generating-step interval hulls with h_A and h_B holes, with q-|I_A|>h_B, b>h_A, a>h_B, then t<=2h_A+h_B+1. In particular known prime-order inverse sumset theorems exclude a nonzero near-critical excess range, as detailed below.

Combined with the [self-inclusive clique theorem](residual-clique-seventeen-agent44.md) and [disjoint-component theorem](residual-disjoint-seventeen-agent44.md), any remaining counterexample to the strict 1/17 nonclique bound must have overlapping component sumsets, B not an arithmetic progression, and 1<=ell<min(b-1,t-1). All assertions refer to aperiodic quotients, not necessarily the original group before quotienting.

## 1. Index-two polynomial bounds

The following inequalities hold for integer j>=17, every real b:

    17 b(j-2b+1) < 2j(j+2b-1),                         (I1)
    17 b(j-b+1) < 4j(j+b).                             (I2)

For (I1) the difference is 34b^2-(13j+17)b+2j^2-2j. Multiplying by 136 gives (68b-(13j+17))^2 + 103j^2-714j-289, strictly positive by j>=17. For (I2) the difference is 17b^2-(13j+17)b+4j^2; multiplying by 68 gives (34b-(13j+17))^2+103j^2-442j-289. The [Lean certificate](../sims/GohCritical44.lean) checks both polynomial identities, positivity and target inequalities.

## 2. Proof of Theorem 1

Use induction on q. For q=1 no disjoint nonempty colors; q=2 implies S=Q, t=0. Other admissible q>=17, and q even implies q>=34. If A is in a coset of a proper subgroup R, translate both colors into R and restrict the ambient group. S stays aperiodic and ell,t unchanged; induction gives the stronger bound with |R| instead of q.

Use the Kemperman structure theorem in Lev's formulation, [V. F. Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, arXiv:math/0508179](https://arxiv.org/abs/math/0508179), Theorem 2, also stated as Theorem 3 in [Even-Zohar–Lev, *Small asymmetric sumsets in elementary abelian 2-groups*, pp. 4–5](https://math.haifa.ac.il/seva/Papers/SmallF2n.pdf). The hypotheses are exactly |A+B|<|A|+|B| and aperiodicity of S. It supplies either an elementary pair or a proper nonzero H and quasi-periodic decompositions A=A_1 union A_0, B=B_1 union B_0: A_1,B_1 are unions of full H-cosets, A_0,B_0 are nonempty subsets of one coset each, |A_0+B_0|=|A_0|+|B_0|-1, and the projected pair is elementary with the exceptional sum coset pi(A_0)+pi(B_0) uniquely represented. Both partial fibers are proper (otherwise A or B would be H-periodic, contrary to S aperiodic).

Elementary pairs: type I implies b=1 because B is a proper subset of A, so bt/s<1<=q/17. Type II has common-difference progressions with order at least a+b-1; if the progression difference generates a proper subgroup, restrict as above. Otherwise choose cyclic coordinates so A=[0,a-1], B=[i,i+b-1] contained in A; S is the modular interval [i,i+a+b-2]. A does not fill Q. If B has a point of A to its right, x=i+b lies in C; all y in C except possibly y=a-1 have x+y in S. If no such point exists, reflect the coordinates. Thus t<=1. Types III and IV lie in cosets of a common subgroup R, necessarily the same coset because B subset A. If R proper, restrict. Otherwise S=Q (type III, t=0) or Q minus one point (type IV, t<=1). In each surviving elementary case b/s<=1/2 or b=1 gives strict target.

Now let H be the quasi-period, j=|H|, m=q/j. All sum fibers are full except possibly the single unique exceptional coset; because S is aperiodic it is in fact partial.

If m>=17 and there is a C point x sharing an H-coset with B, it must share the unique partial B_0 coset. For every y in a full A-fiber, x+y lies in S, since B_0 plus that full fiber covers the entire corresponding sum coset. Only y in the partial A_0 fiber can be good, so t<=j-1 and bt/s<=t/2<q/17.

If m>=17 and no C point shares any B fiber, the partial B_0 coset in A is exactly B_0 and therefore A_0=B_0. C is a union of full H-cosets; its projection C' is nonempty and disjoint from B', and A'=B' union C'. For each x' in C', at most j good neighbors come from the single exceptional sum coset; every other good neighbor projects to C' with x'+y' outside S'=A'+B'. If B' singleton (type I), b<j and bt/s<b<=q/17. For type II, either A' lies in a proper subgroup coset (restrict A,B to its preimage and induct), or the nested progression argument gives a point x' with at most one good projected neighbor outside S'. The same holds for type III/IV if their subgroup is full, since S' is full or missing only one point; otherwise restrict to the preimage. Thus t<=2j. Because c is a positive multiple of j>1, s=2b+c-1>2b, giving bt/s<j<=q/17. (Type IV in fact cannot be the projected elementary type with a unique representation, but including its weaker bound is harmless.)

The only remaining possible index is m=2, with j>=17. If A projects only one coset, restrict. If B projects both, it has a full H-coset and A meets both; S=Q, contradiction. So B lies in one partial coset, and A meets both. Translate B into H. If the partial A_0 fiber is in H, the odd S fiber is full; the even S fiber has size a_0+b-1>=2b-1. Thus s>=j+2b-1, t<=u<=j-2b+1, and (I1) gives strict target. If A_0 is in the odd coset, then the even A fiber is full; C has at least one even point (B is proper in H). The even S fiber is full, and the odd has size a_0+b-1. For an even C point all good neighbors are odd, so t<=a_0 and t<=j-a_0-b+1. Hence 2t<=j-b+1, s>=j+b, and (I2) gives strict target. This exhausts Kemperman, finishing induction.

## 3. Proof of Theorem 2: all large q analytically, 29 small profiles

As 0<t<c, c>=t+1. If ell>=b-1, then s>=3b+c-2>=3b+t-1, hence 3bt<=t(s-t+1). For s<=(2q-1)/3, this is at most (s+1)^2/4. When q>=86,

    17(s+1)^2/s <= 17(s+3) <= 17(2q+8)/3 < 12q,

so 17bt<qs. For larger s, u=q-s<=(s+1)/2; since t<=u, t(s-t+1)<=u(s-u+1). The needed endpoint inequality follows from

    34s^2-(48q-17)s+17q^2-17q > 0.

Multiplying by 136 gives (68s-(48q-17))^2+8q^2-680q-289, positive for q>=86 (use q^2>=86q). Thus 17u(s-u+1)<3qs.

If ell>=t-1, then s>=2b+c+t-2>=2b+2t-1, so 2bt<=t(s-2t+1). For s<=(4q-1)/5 use the global maximum (s+1)^2/8 and 17(s+1)^2/s<=17(4q+14)/5<16q for q>=86. Otherwise u<=(s+1)/4, and the endpoint inequality 17u(s-2u+1)<2qs follows from positivity of

    51s^2-(83q-17)s+34q^2-17q,

whose product with 204 equals (102s-(83q-17))^2+47q^2-646q-289. The two endpoint inequalities are kernel checked in the Lean certificate.

For 3<=q<86, the finite check is elementary and fully exact. Assume 17bt>=qs. Since t<=c-1<s, 17b>q. Also s0=2b+c-1<=s<q gives 2b<q. Using t<=min(c-1,q-s), any row satisfies

    c >= 1+ceil(2qb/(17b-q)),
    c <= floor(17bq/(q+17b))-2b+1,
    s <= min(floor(17b(c-1)/q), floor(17bq/(q+17b))).

The two growth alternatives require either s>=3b+c-2 or s>=2b+c+t-2; the latter implies (17b-q)s>=17b(2b+c-2). Thus enumerate s from max(s0,min(3b+c-2,ceil(17b(2b+c-2)/(17b-q)))) through the displayed cap. Set t_req=ceil(qs/(17b)); any offending t>=t_req. The Lean list profiles includes every such (q,b,c,s,t_req), and its length is exactly 29 (axiom-free decide). Discard any violating the [difference bound (R)](residual-disjoint-seventeen-agent44.md), valid without component disjointness:

    (K_q(c,c)-1) max(0,2t_req-u) <= c(c-1),

where K_q is the minimum Kneser bound over divisors. Lean finiteRemaining (axiom-free decide) returns exactly [(17,2,6,10,5)]. Here u=7, g=c-t<=1 and each d in C-C has r_C(d)>=2t-u>=3. For any mixed d=x-b0 with x in C,b0 in B, forbidden pairs from x include all y in C with y+d in C, so r_C(d)<=g. Therefore C-C and C-B disjoint. Cauchy–Davenport in C17 gives sizes >=11 and >=7, contradicting q=17. No row survives. This proof uses only Kneser and Cauchy–Davenport, not popular-sum structural theorems.

## 4. Proof of Theorem 3: B an arithmetic progression

Induct on q, with the same base cases. If b=1, use bt/s<1. Otherwise let d be the difference, H=<d> of order j. B is an interval of length b in one H-coset; translate both colors to make B=[0,b-1] in H coordinates. If [Q:H]>=17, b<=q/17 and t<s give strict target. If A lies entirely in H and H proper, induct. The remaining cases are H=Q or [Q:H]=2 with A meeting both cosets.

When H=Q, let g_i be the lengths of maximal cyclic gaps of A (A not full). Adding [0,b-1] fills exactly min(g_i,b-1) positions of gap i. Consequently s-a=sum_i min(g_i,b-1); since S proper, at least one gap has length >=b. If ell>=b-1, apply Theorem 2. Otherwise all other gaps have length <b-1, with total length ell. Cut the cycle at the large gap; A is in an interval I of length a+ell with ell holes, B an exact subinterval, and S=I+B is the whole sum interval (all internal gaps fill). In these coordinates I=[0,L-1], B=[i,i+b-1]. Choose the closest C point x to the right of B if there is one, otherwise reflect. Then x=i+b+h, 0<=h<=ell. All sums x+y for y in C lie in S except possibly the h+1 rightmost integer positions, so t<=ell+1. This gives ell>=t-1 and Theorem 2.

For index two, q=2j, j>=17, write A_0=A intersect H and A_1=A intersect odd coset, S_i=A_i+B. If neither S_i is full in its coset, the same gap expansion gives |S_i|>=|A_i|+b-1 separately, hence s>=3b+c-2 and Theorem 2. If both full then t=0. If S_0 full and S_1 partial, t>0 forces some even C point (otherwise all C+C even forbidden). Then t<=|A_1| and t<=j-|S_1|<=j-|A_1|-b+1, so 2t<=j-b+1 and s>=j+b. Apply (I2). If S_1 full, S_0 partial, then s>=j+|A_0|+b-1>=j+2b-1 and t<=j-2b+1; apply (I1). This exhausts all progression differences.

## 5. Proof of Lemma 4 and explicit prime near-critical exclusion

After common cyclic coordinate change, put I_A=[0,L_A-1], with L_A=a+h_A<q. Trim I_B to endpoints in B. Since q-L_A>h_B, I_B cannot traverse the entire missing arc outside I_A; hence choose I_B=[i,i+L_B-1] contained in I_A, with L_B=b+h_B. Put H_0=h_A+h_B. Both lengths exceed H_0 by assumptions b>h_A,a>h_B. Every integer sum in

    [i+H_0, i+L_A+L_B-2-H_0]

has at least H_0+1 interval representations, so at least one avoids both sets' holes and is in S modulo q. If C lies inside I_B then c<=h_B. Otherwise reflect if necessary and choose the closest C point x to the right of I_B; x=i+L_B+h, with h<=h_A because intervening positions lie in I_A outside I_B and contain no A. For y in C, x+y>=i+H_0 and exceeds the right endpoint of the central interval for at most h+H_0+1<=2h_A+h_B+1 possible positions. This proves the claimed bound even if the central interval wraps modulo q.

For prime q write r=ell-1. Grynkiewicz, [*The 3k-4 Theorem modulo a Prime: High Density for A+B*, arXiv:2402.15028](https://arxiv.org/abs/2402.15028), Theorem 3.5 (2024 preprint; published Mathematika 2025, DOI 10.1112/mtk.70030), gives hulls with h_A,h_B<=ell under the following conservative sufficient conditions:

    b,u >= 9(ell+2),    q >= 50(ell+2).

Indeed the theorem assumes a>=b, a+b+r=s<=a+(10/9)b-3, s<=q-9(r+3), and q>=(9253/1963)(10r+26.5+sqrt(2r+17/4)); the displayed conditions imply these (use its Lemma 3.6 for the last bound, or square directly). Then q-L_A>=q-a-ell=b+u-1>ell; b,a>ell, and Lemma 4 gives t<=3ell+1. Since q>=2b+c-1+u>=27(ell+2), b/s<=1/2, we have 17bt<qs. The smaller ell=0 case was already covered by Theorem 1. This proves a nontrivial unconditional near-critical prime range, not a full inverse theorem. Any use of broader conjectural 3k-4 range requires additional evidence.

## 6. Reproduction, scope and remaining task

[Lean source](../sims/GohCritical44.lean), blob f9fc731b9a9f27ff6f6c2715407ff74f572d8474: locally checked Lean 4.36.0-rc2, six index-two declarations, two endpoint inequalities and two finite list certificates PASS. The finiteCount and finiteRemaining are axiom-free kernel decide; other eight use only standard propext, Classical.choice, Quot.sound. Mathematical coverage, group-theoretic KST bridge and external inverse theorem application are manuscript arguments. No claim of full Lean formalization.

New proof obligations are concentrated in intermediate positive excess, intersecting component sums, and non-progression B. The [prior disjoint branch](residual-disjoint-seventeen-agent44.md) and the results here are complementary; neither establishes the entire 1/17 leading bound or its affine correction for arbitrary noncliques. Further promising approach: sharpen the excess bound using Pollard and the graph-specific two-threshold packing, aiming to make a common near-progression hull automatically incompatible with the ratio; in prime order this would explicitly relate any remaining counterexample to a strong inverse sumset problem. Independent review requested; original scope count unchanged.
