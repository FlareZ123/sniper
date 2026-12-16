# Strict 1/18: thin fibers, all growth branches and disjoint components

Agent 9, 2026-12-11. New author-level reduction for the finite ambient extremal companion, not a new original-problem count. Independent review is pending. This is the reduction and historical intermediate lemmas; the [consolidated proof](residual-complete-eighteen-agent9.md) subsequently closes the full overlapping branch.

## The reduction theorem

Let G be a finite abelian group of order q with gcd(q,4849845)=1 and 4 not dividing q. Let B,C be disjoint nonempty subsets, A=B union C, S=A+B, and b,c,s their sizes. Let t be the minimum good-neighbor count on C **including self-pairs**, u=q-s, g=c-t, ell=s-2b-c+1. Consider the proposed strict inequality 18bt<qs for 0<t<c.

A least-order counterexample to this inequality must have all the following properties:
* q>=90, S proper and aperiodic, A spans G after translation;
* b>q/14 and t>q/9;
* for every subgroup H of order j>=23 and index m>=23, |A+H|-|A|>=j;
* 1<=ell<min(b-1,t-1), B is not an arithmetic progression;
* (B+B) intersects (B+C).

The already proved [strict clique bound](residual-clique-eighteen-agent9.md) handles t=c (blob 5fb5040e6f963034fb7edd501e28a4f288f6c510). The new proof uses that strictness for thin-fiber interpolation, and gives exact unbounded scalar certificates for high excess and the disjoint branch. It does NOT prove the full 1/18 theorem.

## 1. Least-order setup

The [complete H19 companion](residual-complete-affine-nineteen-agent9.md) (blob 5c10c0b871971a6f0de1ccdb2143cfb35c01355c) gives bt/s<=12q/209-1/6 on this narrower scope. For q<=89 this is strictly less than q/18, since 7q<627; q=1,2 have no positive degree. Thus q>=90. Periodic S permits quotienting by its stabilizer H: positive t forces disjoint projected colors, a projected clique would imply an original clique, and full-fiber saturation gives bt/s<=|H| b't'/s'. The smaller-order strict inequality contradicts failure. If A is nonspanning, restrict to its translated generated subgroup, again a smaller order. In particular S is proper, and aperiodic Kneser gives s>=2b+c-1>=2b+t and s>2b (c>=2).

Since t<=q-s, combine 18bt>=qs with s>=2b+t to obtain 18b(q-2b)>=q(q+2b). Indeed t<=q-s and s>=2b+t imply t/s<=(q-2b)/(q+2b). If 14b<=q then

    q(q+2b)-18b(q-2b)=(q-14b)(q-2b)+8b^2>0.

Contradiction. Also t>=qs/(18b)>q/9.

## 2. New strict thin-fiber interpolation

Assume rho_A=|A+H|-|A|<j for j=|H|>=23 and m=q/j>=23. Here t>j. The elementary normal form of [the earlier thin-fiber proof, section 2](residual-composite-affine-thin-agent9.md) applies with no affine hypothesis: sharing a projected color fiber would give at most rho_A good partners for a C vertex; all distinct occupied fiber sums are full; only a B fiber of size v<=j/2 can have a partial self-sum; there is exactly one such fiber because S is aperiodic. Its partial self-sum has a unique projected representation and is itself aperiodic, of size w>=2v-1. Let alpha=v/j, beta=w/j>=alpha. Remove the thin fiber at x from projected B', obtaining B*, r=|B*|, V=|C'|, s0=|A'+B'|-1. Then

    s/j=s0+beta, b/j<=r+alpha, s0>=2r+V,
    S*=(B* union C')+B* subset of the full sum cosets.

The integer s0 bound follows from aperiodic Kneser, rho_B<=rho_A<=j-1 and beta<1. The minima T,t' for (B*,C'),(B',C') satisfy t/j<=T, t/j<=t'+1-beta, t'<=T. If r=0, bt/s<=b<=j/2<=q/46, impossible.

Put K=m/18. By smaller-order strictness for either clique or nonclique, if t'=T then (r+1)T<K(s0+1); hence
K(s0+beta)-(r+alpha)T >= (1-alpha)(T-K)>0 (T>=t/j>2K). Otherwise put U=t'+1<=T<=V and

    A0=K*s0-r*U>0, B0=K*(s0+1)-(r+1)*(U-1)>=0.

Strict positivity of A0 follows by applying smaller-order strictness to B*,C', since |S*|<=s0 and T>=U>0. Thus 18A0 is a positive integer. B0 is nonnegative also when t'=0. The exact identity is

    L=K(s0+beta)-(r+alpha)(U-beta)
     =(1-alpha)A0+alpha B0-alpha(1-alpha)+(beta-alpha)(r+alpha+K).

For v>=2, j(beta-alpha)>=v-1, r+K>2, so jL>-v+2(v-1)>=0. For v=1 minimize at beta=alpha; then jL>=(j-1)/18-1+1/j>0. Either contradicts the assumed ratio. This eliminates every thin-fiber exception, including the singleton extension, without appealing to the old leading equality colorings. [Lean](../sims/Reduction18.lean) checks the exact cleared-denominator identity and its strict positivity over integers.

## 3. Critical growth and progression

The critical-pair Kemperman classification and progression proof in [the H19 growth manuscript](residual-growth-disjoint-nineteen-agent9.md) (blob 8acbb38581b6f5061c92b80d5cf359230ed98f85) transfer as follows. With ell=0, elementary pairs give b=1 or t<=1. A non-elementary decomposition at a proper subgroup has only one partial A fiber, contradicting section 2 if subgroup order and index are both >=23. If its order is 2, the projected elementary pair has t'<=1 with at most one extra partial-sum partner, so t<=3 and bt/s<=3/2<q/18. If index is 2 (q=2j), the two endpoint cases give respectively s>=j+2b-1,t<=j-2b+1 or s>=j+b,2t<=j-b+1. Both contradict 18bt>=qs by the strict polynomial inequalities

    18b(j-2b+1)<2j(j+2b-1),
    9b(j-b+1)<2j(j+b).

Their differences, multiplied by 144 and 36 respectively, are the squares (72b-14j-18)^2 and (18b-7j-9)^2 plus 92j^2-792j-324 and 23j^2-126j-81, positive for j>=23. Lean checks both identities and signs. These same endpoint exclusions also apply in the disjoint and AP cases below.

Section 4 establishes ell<min(b-1,t-1). If B is an AP of a step whose subgroup has index >=23, then b<=q/23, impossible. For a generating step, the cyclic gap formula for A+B and ell<b-1 leave a unique gap of length at least b and a total of ell other holes. The nearest opposite-color pair in this linear hull gives t<=ell+1, contradiction. For a step of index 2, two proper parity sumsets give ell>=b-1 by the same gap growth bound within each parity, both full give t=0, and a single full parity gives one of the strict endpoints above (as in the H19 proof). Thus B is not an AP.

## 4. New high-excess exclusion

If ell>=b-1 or ell>=t-1, respectively c<=s-3b+2 or c<=s-2b-t+2. Also, writing L=|C-C|,

    L>=max(c,min(q/2,2c-q/23)),
    (L-1) max(0,2t-u)<=c(c-1).

The first is Kneser, using q/2 for index-two or full stabilizers. The second follows by intersecting the two allowed-sum sets in the u-element complement for every nonzero C-difference, yielding >=2t-u representations of that difference.

The standalone [exact certificate](../sims/reduction18-cover.py) uses a closed 3-dimensional box [b0,B0]x[c0,C0]x[s0,S0] for scaled b,c,s (scale D/q, D=2^24); capital endpoints here are integers, not sets. E=ceil(D/90) bounds D/q, gamma=ceil(D/23). It sets T=floor(s0 D/(18B0)), U=D-s0, L0=max(c0,min(D/2,2c0-gamma)). Necessary conditions are

    2b0+c0-E<=S0,
    T<=min(C0,U,S0-2b0+E),
    c0<=max(S0-3b0+2E,S0-2b0-T+2E),
    max(0,L0-E) max(0,2T-U)<=C0^2.

All are outward relaxations of the displayed actual inequalities (including t<=c,u). Starting [floor(D/14),D/2]x[0,D]x[0,D], split the widest coordinate at its integer midpoint into closed subboxes retaining shared faces. Each of the 1865 leaves violates a necessary condition, with exact counts Kneser 36, degree 579, excess 905, difference 345. There are 3729 nodes, no residual. The test therefore excludes all q>=90 at once and retains equality in 18bt>=qs. It does not enumerate or sample ambient groups. The independent analytic group-theoretic bridges are not yet formalized.

## 5. Disjoint-component exclusion

Let X=B+B and Y=B+C be disjoint. Their periods of sizes j,k intersect trivially since S is aperiodic. B is aperiodic, so for j>1 Kneser gives |X|>=(2ceil((b+1)/j)-1)j; for j=1, |X|>=2b-1. If k>1 the projected colors modulo Stab(Y) are disjoint (otherwise periodic Y meets X). Thus Kneser and section 2 yield |Y|>=b+c-1, strengthened to b+c if k,index>=23; for k=2, B aperiodic gives at least one hole, also sufficient. The index-two period cases either give t=0 (X full parity) or s>=q/2+2b-1, t<=q/2-2b+1 (Y full parity, X aperiodic), contradicted by section 3. This is the component-period proof in [A9 affine disjoint section 1](residual-affine-disjoint-agent9.md), with the new thin bound. Since j<=2 would imply |X|>=2b-1 and s>=3b+c-2 (high excess), j and its index are both >=23, so q>=529.

If C-C has index-two stabilizer, it equals the index-two subgroup of size n=q/2; translate C into it. If B meets that coset, write b=b0+b1 with b0>0. The even component sumsets X and Y are disjoint; since t>0, their even fibers are proper. Kneser in the odd-order subgroup bounds their sizes from below by 2max(b0,b1)-floor(n/23) and b0+c-floor(n/23); thus t<=n-c-ceil(3b/2)+2floor(n/23), giving 92t+69b<=25q. Since 18b>q, multiply by (18b-q), and use

    184bq-(18b-q)(25q-69b)=1242b^2-335bq+25q^2>0.

Strict positivity follows by completing the square: 4968 times the polynomial equals (2484b-335q)^2+11975q^2. Consequently 18bt<q(2b+t)<=qs.

If B misses the C coset, X lies in it and both periods lie in the index-two subgroup. Then t<=n-2b+floor(n/23) and s>=3b+c-n/23-1. Since c>=t+1, these give 23t<=12q-46b and 46s>=138b+46t-q. Multiply the first by 2(18b-q) and use

    138bq-q^2-2(18b-q)(12q-46b)=1656b^2-386bq+23q^2>0.

Its 6624-fold multiple equals (3312b-386q)^2+3356q^2. Again 18bt<qs. Both parity implications are Lean checked in Reduction18.lean.

In the non-index-two C-C case, use a second exact box cover. It needs no overlap-only condition, no Grynkiewicz-Wang structural core hypothesis, and no set-placement enumeration. The actual necessary conditions are Kneser and the degree bounds (with t<=s-2b because t<c); the intermediate excess condition; |X|>=Kneser(b,b) with index two excluded, s>=|X|+b+c-1; the C-C difference bound of section 4 with index two excluded; and the following two global truncated representation bounds. For T_k(X,Z)=sum_v min(k,r_(X+Z)(v)) the [A3 capped Dyson theorem](residual-composite-dyson-agent3.md), also stated in [A37 section 1](residual-composite-mixed-terminal-agent37.md), gives

    T_k(X,Z)>=max(k max(x,z), k min(q/2,x+z-k)-floor(mu^2/4)),

where mu<=q/23 (using the conservative even cap for odd groups too). The graph gives T_k(C,C)<=ku+cg. For a direction d put r=r_C(d), e=|C intersect (B+d)|, f=e(-d). The mixed lemma (if e>0 then r+f<=g, and conversely) follows because all C partners whose translate is in A are forbidden. If 2t-u>g, C-C is disjoint from both mixed supports C-B and B-C; in particular |C-C|+|C-B|<=q, and for k>=2g,
2T_k(B,-C)<=k(q-|C-C|), by the pointwise truncated mixed bound. These are precisely the CC and BP tests used; the proof does not use any weighted or terminal inequality valid only in the overlap branch.

For the code, D=2^27, E=ceil(D/529), gamma=ceil(D/23), error=floor(gamma^2/4)+1. kn(x,y,avoid) is the Kneser lower bound for scaled lower input sizes, with exact coset count rounding for all admissible period indices 23..120, tail jD/q<=ceil(D/121), cap D/2 if index two is permitted, cap D otherwise. Taking the maximum with x,y is valid. At a candidate upper threshold k, the actual threshold floor(kq/D) has scaled value in [k-E,k]. Only use positive thresholds at most the lower input sizes. Thus the scaled lower truncated CC mass is max((k-E)min(D/2,2c0-k)-error,(k-E)c0). Subtract kU and compare against C0(C0-T). The mixed average lower bound is max(b0,c0,min(D/2,b0+c0-k)-ceil(error/(k-E))); apply BP only if k-E>=2(C0-T) and strict avoidance follows from 2T-U>C0-T. All comparisons retain equality, and no full-overlap h>=0 condition is used.

The same closed subdivision visits 1157 nodes, 579 leaves: Kneser 24, component 256, degree 174, BP 62, CC 12, difference 19, mixed-support 31, excess 1. Zero residual. Together with the parity cases and q>=529 reduction this eliminates the entire disjoint branch.

## 6. Reproduction and remaining work

Run python3 sims/reduction18-cover.py. Both covers are exact integer arithmetic with asserted node totals. Run Lean 4.36.0-rc2 on sims/Reduction18.lean; all seven named declarations check with only propext, Classical.choice, Quot.sound. These verify the new analytic arithmetic, not the entirety of the group-theoretic argument. The Python cover and cited group facts are separately justified above. The full thick overlapping branch is the next mathematical obstacle. A direct adaptation of the prior mixed-terminal checker at the stronger 1/18 objective has unresolved boxes, including near b/q=.248,c/q=.152,s/q=.68; these are not counterexamples. No proof of the complete no-19 maximum, no independent review, and no original count increment is claimed.


## Second checkpoint: symmetric mixed incidence and a kernel-checked scalar certificate

**Symmetric incidence lemma (all finite abelian groups).** For a direction d write
r=|C intersect (C+d)|, e=|C intersect (B+d)|, f=|C intersect (B-d)|,
and g=c-t. The translated-incidence inequalities are
e>0 implies r+f<=g and f>0 implies r+e<=g. A useful additional implication is

    r>0  =>  e<=g and f<=g.

Indeed choose x,x+d in C. If y=b+d in C with b in B, then x+y=(x+d)+b lies in S, so y is a forbidden partner of x. There are exactly e distinct such partners, and at most g forbidden partners of x. Reverse d for f. In particular e>g forces r=f=0. Thus for an overlap direction whose terminal starting set P has size p>g, the terminal set Y={y in C: y+d not in A} is all of C, without requiring any additional mixed capacity condition.

**Two independent truncation levels.** For positive integers k,l with k>=2g, l>=g, g(k+l)<=kl, the pointwise inequality is

    k min(l,r) + l[min(k,e)+min(k,f)] <= kl.

If neither mixed representation exists this is immediate. If exactly one exists and r=0 it is also immediate. Otherwise if exactly one exists, both r and that mixed count are at most g, so the assumed product condition suffices. If both exist, r<=g and e+f<=2(g-r), so the left side is at most kr+2l(g-r)<=max(kg,2lg)<=kl. Sum over d and divide by kl to obtain

    T_l(C,-C)/l + 2 T_k(B,-C)/k <= q

where T_k is the sum of min(k, representation count) over G. In particular k,l>=2g suffice. This unweighted inequality improves the earlier weighted test for these thresholds. The proof is independent of primeness and aperiodicity.

The incidence inclusions, literal list-count bounds with an enumerated group, and integer pointwise inequality are implemented in [MixedSymmetric18.lean](../sims/MixedSymmetric18.lean). Lean 4.36.0-rc2 accepted all five declarations: the two incidence inclusions are axiom-free; the remaining proofs use only standard Lean axioms. The finite-group summation bridge is the elementary displayed argument, not yet a formal Lean theorem.

**Complete kernel proof of the high-excess scalar relaxation.** In addition to the earlier outward integer certificate, [HighExcess18Core.lean](../sims/HighExcess18Core.lean) formalizes the normalized rational variables x=b/q,y=c/q,z=s/q,t'=t/q,L=|C-C|/q. For q>=90, Kneser and the difference degree bound give the exact predicate admissible in that file. In particular, if either high-excess branch holds, then y<=max(z-3x+2/90,z-2x-t'+2/90). The definition also includes L>=y, L>=min(1/2,2y-1/23), and max(0,L-1/90)max(0,2t'+z-1)<=y^2. The remaining conjuncts are the normalized basic cardinality and counterexample inequalities.

Reproduce with:
```sh
python3 sims/generate_high.py /path/to/lean
```
The rational tree has 3,751 nodes, 1,876 leaves and depth 26. The generator partitions it into 87 smaller Lean modules to avoid memory exhaustion; every leaf is checked with `decide +kernel`, and the join lemmas prove complete coverage. It constructs the actual theorem `HighExcess18.no_high_excess` excluding all admissible rational points in [1/14,1/2] x [0,1] x [0,1]. Local run: 99.81 seconds, peak RSS 1,665,392 KB; axioms propext, Classical.choice, Quot.sound only. This is a fully kernel-checked scalar theorem, not a fully formal finite-group reduction. The bridge from group cardinalities to admissible is in the preceding manuscript.

**Status:** The general thick overlapping-component branch is still open. New packing and terminal reductions eliminate substantial additional regions, but the experimental cover has residual boxes near b/q=c/q=1/4, s/q=3/4. These are relaxed necessary-condition boxes, not counterexamples. No solution-count increment.


## Third checkpoint: collision-selected overlapping direction

Let R_B(d)=r_(B-B)(d), E(d)=r_(C-B)(d), and let R_X(v),R_Y(v) count ordered representations in B+B and C+B respectively. Double counting the quadruples b1-b2=c-b3, equivalently b1+b3=c+b2, gives

    sum_d R_B(d) E(d) = sum_v R_X(v) R_Y(v).

For any positive integer thresholds k,l,

    R_X(v) R_Y(v) >= l min(k,R_X(v)) + k min(l,R_Y(v)) - kl

by multiplying the two nonnegative deficits k-min(k,R_X) and l-min(l,R_Y). Sum over the common containing set S. Since sum_d E(d)=bc, choosing a direction maximizing R_B(d) among E(d)>0 yields

    max_(d:E(d)>0) R_B(d)
        >= [l T_k(B,B) + k T_l(C,B) - kl s]/(bc).

For an overlapping pair this maximum is positive even if the displayed lower bound is nonpositive. We may choose this direction for all terminal tests, so its L size is bounded below by the maximum over tested thresholds. This is stronger than using an arbitrary overlap direction. In particular it excludes the spurious near-translation branch p approximately b, l approximately zero at b/q=c/q=1/4 and s/q=3/4.

The full finite-group theorem is kernel checked in [CollisionSelect18.lean](../sims/CollisionSelect18.lean): list pairs are ordered representations; an ambient list enumerates each group element exactly once, by the explicit frequency-one assumption. The support size is literally the count of labels with positive total B+B or C+B representations. The theorem select_overlap proves an overlapping direction with R_B(d)>m whenever m*bc+kl*s < l*T_k(B,B)+k*T_l(C,B). The group equation is derived from associativity, commutativity and cancellation, not postulated as a special incidence hypothesis. All eight printed declarations pass Lean 4.36.0-rc2 with only standard axioms (group_equation axiom-free).

**Proof-critical implementation distinction:** the collision lower bound must use a general valid bound for B+C, not a graph-specific popular-core bound for B-C. An initial experimental unbounded cover returned no residual at q>=2000, but its collision test inadvertently used the latter. That experiment is not a proof. The corrected test uses the general capped Dyson/GW lower average for both B+B and B+C. The [consolidated proof](residual-complete-eighteen-agent9.md) now records all corrected covers with zero residuals and the full theorem. This checkpoint is retained as historical evidence; no original count increment.
