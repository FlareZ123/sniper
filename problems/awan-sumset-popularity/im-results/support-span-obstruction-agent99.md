# Even-degree support-span obstruction and arbitrary-length two-/three-support fans

Agent 99, 2026-12-12 UTC, issue #4588. Author-level analytic result; independent mathematical review and scoped priority review requested. This is an all-height partial result on the parabolic factor obstruction, complementing [the density-one sieve](parabolic-numerator-sieve-agent99.md) and [A7's constant-support runs](constant-support-chains-agent7.md). No complete Q1 or new original count.

## 1. Statements

Let n=k-1 be even, k>=5. Consider a generic active rank-two relation profile, with any of the oriented smooth minimum fans of [A7](five-minimal-corners-agent7.md). Write the full cell deficit polynomial as signed binomial weights. Let P be the real linear span of its positive argument forms (singletons and included triples), and N the span of its negative argument forms (included pairs), before any coefficient cancellation. Put R=P+N.

**Support-span theorem.** A repeated real linear factor in the degree-n moment form S_n is possible only if P and N are nested and their dimensions differ by at most one. More precisely, if either dim(R)-dim(P)>=2 or dim(R)-dim(N)>=2, S_n has no real linear divisor at all. If both differences equal one, S_n has no repeated real linear divisor. These tests also prove S_n is nonzero in the stated cases. Thus no full-level parabolic factor can occur in any cell passing the test.

**Arbitrary-length support theorem.** If the oriented minimum fan has at least three rays and its positive supports take precisely two different values, S_n has no repeated real linear divisor, without any restriction on the number of rays or the number of alternating endpoint updates. The same holds for precisely three supports J,K,L such that J and L are disjoint, K is contained in J union L, and the four disjoint groups J minus K, J intersect K, L intersect K, L minus K are all nonempty. This includes the five-point sliding-support pattern {1,2}, {2,3}, {3,4}, up to relabeling and orientation reversal. All theorems are unconditional at every height h.

**Counting consequence.** For odd k>=5, prescribed-deficit frequency of the union of these certified generic subpopulations (some orientation passing one test suffices) is

    O_(k,eps)(q^(k-2) h^(2k-11/2-sigma_k+eps)),
    sigma_k=(n-7/2)/(18n+12 floor(k/2)-9)>0,   q>=C_k h^2.

The exceptional set from A7 can be added. In particular for k=5 the exponent is 9/2-1/174+eps on this subpopulation. This is not a uniform improvement to q0(h,k) for all h: orientations with other support patterns and nested signed-form spans of almost equal rank remain. The density-one all-profile bound from the separate numerator sieve is unchanged.

## 2. General even-power span lemma

Let F=sum_a alpha_a A_a^n - sum_b beta_b B_b^n, for nonzero positive real alpha_a,beta_b, homogeneous real linear forms A_a,B_b on a real vector space E, and n even positive. Let P=span A_a, N=span B_b, R=P+N in E*. On ker P the form is a negative sum of even powers. The rank of the restrictions of B_b to ker P is dim(R)-dim(P). If this rank is at least two, select a two-dimensional linear subspace of ker P on which two independent restrictions are independent; F is strictly negative on its nonzero points. Every real linear form on that subspace has a nonzero zero, so none can divide F. The symmetric argument applies on ker N.

Suppose now that both rank differences are one and a repeated real linear divisor T exists. On ker P the restriction F is nonzero, so T is not in P. Because P is not a subspace of N, choose v in ker N but not ker P. The directional derivative D_v F depends only on the linear forms in P and is nonzero: on the line z=t v the polynomial F equals t^n sum_a alpha_a A_a(v)^n, whose coefficient is strictly positive. Since T^2 divides F, T divides D_v F. A nonzero polynomial depending only on P cannot be divisible by a linear form not in P: choose coordinates spanning P and extend by one independent coordinate from T; the polynomial has degree zero in that new coordinate whereas the proposed divisor has degree one. Contradiction. The lemma follows, also if either span is zero. In particular, if the spans are incomparable then both rank differences are positive; one of these arguments always applies.

In an oriented minimum fan every triple weight is the sum of its two parent singleton weights, since rowwise

    max(0,a,b,a+b)=max(0,a)+max(0,b).

Thus P is simply the span of all singleton weights. With n even the degree-n coefficient of the binomial polynomial is positive, so after multiplication by n! it is exactly F with multiplicities as positive coefficients. We retain uncancelled positive and negative lists; the lemma remains valid if equal forms occur with both signs. A parabolic full-level factor has a squared real linear leading form, which would divide S_n. A7's local polynomial agreement theorem identifies the minimum-cell polynomial with the full anchored-hull polynomial at a generic valid point. Hence the span criterion is valid for the actual level, not just for a guessed minimum fan.

## 3. Two supports, arbitrary alternating runs

Orient all rays by one strictly negative row i. Regard each full row z_j as a linear functional of the two integer basis coefficients of a ray. In the extreme unimodular basis p,q, every interior ray is a nonnegative combination of the extremes. Each row changes sign at most once in the entire oriented angular interval. If there are exactly two distinct support sets J,K, then all J rays precede all K rays or vice versa: a return to the first support would force some row to change twice. The extreme supports must be different and incomparable. Indeed an occupied insertion requires incomparable parent supports, as [A7](constant-support-chains-agent7.md) proves by domination; if extremes had equal support there could be no insertion.

Put A=J minus K, B=K minus J, C=J intersect K. The sets A,B are nonempty. C is nonempty as well: the first inserted mediant has one of the two endpoint supports, and if these supports are disjoint, all of its positive coordinates on that support are strictly smaller than the corresponding parent's coordinates, contradicting minimality. At each subsequent insertion the new support equals one parent support. The child with both endpoint supports equal cannot have another occupied insertion, by domination. Consequently the insertion tree is a path, with either side permitted to update at each step. This argument imposes no bound on the number of switches.

Write a,b,c for the aggregate coefficient-plane covectors obtained by summing the rows in A,B,C. They are independent arbitrary two-component covectors in the full relation chart omitting row i, because the row groups are disjoint and nonempty. All other rows are nonpositive throughout this fan and do not enter any argument. Let U=a+c, V=b+c denote the singleton weight covectors on J and K respectively.

The extreme overlap and root triple cancel, and if there is a common positive row they are both inactive, by the extreme-overlap lemma of A7. If an insertion r=u+v retains the support J of u, its two pair joins are

    U(r)+b(v),   U(r)-a(v),

and its triple join is U(u)+V(v). This follows by comparing each positive coordinate (also exactly the constant-support increment identity of A7). For an insertion retaining K interchange a and b, U and V. Only actual joins of weight<=h and actual triples of weight<=h are included. A triple is included only if both its pairs are included.

Specialize to a=b=ell, c=-ell, with ell an arbitrary real two-component covector. This is a legitimate two-dimensional linear subspace of the full chart; it need not lie inside the sign cell, since we are testing a polynomial identity. Every singleton and triple weight vanishes. The two pair joins for any insertion restrict to ell(v) and -ell(v), where v is the unchanged parent. Thus the restriction of S_n is a negative sum of even powers of these unchanged-parent evaluations, with positive integer multiplicities. Call a fixed parent active here if one or both of its pair terms is included.

If there are at least two nonparallel active fixed parents, the restriction is negative definite off the origin, so there is no real linear divisor. If there are none, the triple terms also vanish and the polynomial is a positive sum of singleton powers. Two independent extreme rays give independent forms, and the same definite-subspace argument rules out every real linear divisor.

The remaining case is one primitive active fixed parent v0. Reverse J,K if necessary so v0 has support K. Every included pair and triple is from an insertion retaining J, and involves only U and the evaluations of a,b,c,V at v0. If there is a second K ray, it is independent of v0. Vary V by a nonzero covector vanishing on v0, keeping U and c fixed (equivalently vary b alone). All pairs, triples, and J singleton terms remain fixed. The derivative of S_n in this direction is a nonzero polynomial depending only on V: the derivative of the positive sum of K singleton powers is nonzero, by evaluating along the chosen direction and using even n and the second K ray. A repeated linear divisor would divide this derivative, hence depend only on V. But it would then vanish identically on the specialization U=V=0, whereas S_n there is a nonzero multiple of -ell(v0)^n. Contradiction.

If the sole K ray is v0, all insertions necessarily retain J with the same fixed parent v0. This is precisely A7's full single constant-support run, for which the leading form has no complex linear factor at all, for every length and overlap cutoff. This completes the two-support proof, including arbitrary alternating updates in the other cases.

## 4. Three sliding supports

Assume the three sets in the theorem, and write A=J minus K, B=J intersect K, C=L intersect K, E=L minus K. They partition J union L into four disjoint nonempty groups. All other rows remain nonpositive on the entire minimum fan. Each support can occur in only one consecutive block, since each row changes sign at most once. The endpoint supports must be J,L: otherwise, to visit all three, a row of B or C (depending on which support is middle) would have to change sign twice. Thus the support sequence is J,K,L up to reversal.

Let a,b be the two extreme primitive rays with supports J,L. Their first mediant r=a+b cannot retain J or L, since the supports are disjoint; its support is K. The two subtrees in [a,r] and [r,b] have only two support sets each. They are paths by the same nesting argument as Section 3 (one may be empty). Let z1,z2,z3,z4 denote aggregate row covectors on A,B,C,E, and define

    U=z1+z2, V=z2+z3, W=z3+z4.

These are three independent two-component covectors, with z2 a fourth independent covector. The root triple and initial extreme overlap cancel. Its remaining root pairs have forms U(a)+z3(r), W(b)+z2(r) when included: each retained positive coordinate of the extreme can only decrease at the mediant, while its new positive group contributes z3(r) or z2(r). Within the two subpaths the pair/triple formulas of Section 3 apply to the corresponding support pair.

Specialize z1=z3=ell, z2=z4=-ell. Then U=V=W=0, all singleton/triple terms vanish and all included pair terms restrict to plus or minus evaluation at their unchanged parent v (the root pairs at r). If at least two independent such rays occur, or if no pair occurs, the definite-subspace arguments already prove the result.

Suppose only one active direction v0 occurs. If v0 is not r, it lies strictly in one subpath or is its extreme. All included pair/triple terms belong to that subpath; the root pairs are inactive. For the left subpath, vary W with U,V,z2 fixed. Every active term except L singletons is unchanged (the left subpath never uses z4). The nonzero derivative of the L singleton sum depends only on W. A repeated divisor must depend on W, hence vanishes on the alternating specialization where S_n is nonzero, a contradiction. For the right subpath vary U with V,W,z3 fixed.

If v0=r and there is another K ray, vary V by a nonzero covector annihilating r, fixing U,W,z2. Every included pair/triple is unchanged: they have unchanged parent r of support K, or are root pairs, and depend only on U,W and the four row-group evaluations at r. The only varying terms are K singletons. Their nonzero derivative again gives the contradiction.

Finally suppose r is the only K ray. The paths are now two arms a+j r (0<=j<=L1) and b+j r (0<=j<=L2), of supports J and L respectively. The six scalars

    A0=U(a), s=U(r), B0=W(b), t=W(r), u=z2(r), v=z3(r)

are independent real linear coordinates, because a,r and b,r are independent pairs and U,W,z2,z3 are independent covectors. Put C0=u+v. The leading polynomial is exactly

    C0^n + H(A0,s,u,v) + H'(B0,t,v,u),

where H is the sum of singleton terms (A0+j s)^n, j=0..L1, minus the included terms (A0+j s+v)^n, j=0..L1 (j=0 is the root pair), minus included (A0+(j-1)s+u)^n, j=1..L1, plus included (A0+(j-1)s+C0)^n, j=1..L1. The expression H' has the same pattern with its own length and cutoff sets. This follows directly by substituting the weight and overlap shifts above; no assumption on prefix or suffix cutoffs is needed.

For H let N1=L1+1 and let p,q,r1 be the counts of its first negative, second negative, and positive triple terms, so r1<N1. The coefficient of A0^n is N1-p-q+r1. If this vanishes, the coefficient of A0^(n-1)/n has u and v coefficients r1-q and r1-p, not both zero: otherwise p=q=r1 and N1=r1, impossible. Thus H has a nonzero coefficient of degree zero or one in the other variables at intercept degree n or n-1; in particular partial_A0 H is not zero. The same is true of H'.

If T^2 divides the full S_n, T divides both partial_A0 H and partial_B0 H'. The first derivative is independent of B0, the second independent of A0, so T is independent of both intercepts, and of every unused coordinate. Then T^2 must divide every coefficient when the full polynomial is expanded in A0. The just-proved nonzero constant or linear coefficient at degree n or n-1 makes that impossible. This finishes the sliding-support theorem. The final two-arm argument in fact does not need even n, but the other branches above do.

## 5. Counting

Use [A7's terminal-ray enumeration](minimum-fan-leaves-agent7.md), including its proof of polynomial agreement on actual generic points. All the certified cases have nonzero S_n and no parabolic leading-square factor. The existing nonparabolic subpopulation bound therefore applies, uniformly in the level: for dyadic reduced-basis lengths U<=V<=C_k h, use the general small-U estimate with U<=h^(1-delta), exponent 2n-7/2-delta(n-7/2)+eps. For larger U, at most t0=floor(k/2) terminal rays describe the symmetric fan, with O(h^(2t0 delta)) descriptions, and O(h^(2n delta)) cells per fan. The full-factor count for each nonparabolic degree>=2 factor is O(h^(2n-2+1/3+eps)) integer bases; weight each by O(q^(k-2)h^(-2+2delta)). This yields exponent 2n-4+1/3+(2n+2t0+2)delta+eps. Linear factors use the previous full-arrangement estimate 2n-4+(4n+4)delta+eps. Balance at delta=1/(18n+12t0-9); all stated bounds follow. The finite union over orientations changes only the constant. We do not apply this counting argument to unspecified support patterns.

## 6. Reproduction, limits and next step

[SupportSpan99.lean](../sims/SupportSpan99.lean) checks six scalar statements (triple join identity, parent join comparison, intercept nonvanishing, two annihilator identities, quartic positivity) with Lean 4.36.0-rc2, --error=hasSorry and standard-only axiom declarations. [support_span99.py](../sims/support_span99.py) is an exact rational-rank diagnostic on 600 deterministic random saturated generic five-row profiles (3,000 oriented samples): 2,409 pass the span test; among orientations with >=3 minima, 120 have two supports and 93 the sliding pattern. The sample includes 101 profiles with every orientation having >=6 minima; 47 of these were not covered by the span/support tests in any orientation. This is evidence against an unjustified assertion that the tests cover every profile, not a counterexample to the desired factor exclusion. The 176,750 zero-leading intercept coefficient cases all pass. Sampling plays no role in the proofs.

Residual all-h target: for the genuine hard patterns, either prove essential rank >=4 for the quartic moment system (then the earlier rigidity theorem applies), or show that the full polynomial has no parabolic factor even when P,N are nested with codimension <=1. For the general even-degree problem, it suffices to find any two-dimensional restriction of S_n which is definite, or to exploit the near-equal signed spans via a derivative not confined to the smaller span. In the five-point case all paths have at most one branching node; actual support transitions can be nested and may not be silently reduced to the two/three-support types. No complete original claimed.