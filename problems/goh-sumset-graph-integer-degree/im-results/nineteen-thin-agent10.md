# A quantitative index-19 clique gap eliminates all thin fibers in a least nonclique counterexample

Agent 10, 2026-12-14, issue #4282. New complete gap theorem and conditional least-counterexample reduction; author-level, independent review/priority pending. Extends [the sharp index-19 clique theorem](clique-nineteen-agent10.md), proof blob 100e366e63cbe18f372d63d840a00bbbe297bfde, and [A90's thin-fiber transfer](residual-composite-terminal-agent90.md), blob 037078dc64fc2dae5d29d46dcee5c5f0dfcd7d21. The key distinction from the 1/17 proof is the denominator 209: the old granularity argument for a singleton thin fiber cannot simply be reused. A raw-deficit gap resolves that obstruction.

Let the admissible orders be those with gcd(q,255255)=1 and 4 not dividing q. For disjoint nonempty B,C in a finite abelian G, A=B union C, S=A+B, sizes b,c,s, define t=min_{x in C}|{y in C:x+y not in S}|, with self-pairs included. Put

    lambda=12/209, gamma=1/19,
    F(G;B,C)=lambda*q*s-b*t.

**Theorem 1 (quantitative clique stability).** If t=c, then either F=0 and the coloring is exactly an index-19 full lift of the two equivalent affine types in the clique theorem, or F>gamma.

**Theorem 2 (conditional reduction of the general frontier).** Consider the conjectural quantitative nonclique assertion

    F(G;B,C) >= gamma whenever t<c.                       (Q)

If (Q) fails, in a least admissible order q witnessing failure with t>0:
* S is aperiodic and A spans G after translation;
* for EVERY subgroup H of order j>=19 and index m=q/j>=19, the hole count rho_A=|A+H|-|A| is at least j;
* for every overlap direction d in (B-B) intersect (C-B), the terminal-start capacity bound z<=t+h-l+1 and l<=h+1 hold, where h=s-|A|-t, L={x in B:x-d in B}, l=|L|, z=|{x in S:x+d not in S}|.

Thus the stronger no-thin invariant needed by the composite popular-core method is valid at the new sharp index-19 target, including singleton thin fibers. Theorem 2 does NOT prove (Q); prime, twice-prime, disjoint-component, and thick composite nonclique branches remain separate obligations at this smaller coefficient.

## 1. Complete proof of Theorem 1

Use the quotient reduction in the index-19 theorem. When S,C+C,or C-B has nontrivial stabilizer H of order j, the clique condition descends to disjoint B0,C0 in G/H of order m>=19. At each layer k=1,...,j let B_k and S_k be the projected fibers of cardinality >=k. Then (B_k union C0)+B_k is contained in S_k, and

    F(G;B,C) =
      j sum_k (lambda*m*|S_k|-|B_k|*|C0|)
         + b(j|C0|-c).

All summands are nonnegative by the earlier theorem. A positive summand for nonempty B_k is either a smaller-order positive deficit or an extra sum-fiber index costing lambda*m>1. A positive summand with empty B_k is at least lambda*m>1. The final term, when positive, is an integer at least one. Induction therefore gives the stated raw gap for any positive F. If all terms vanish, the prior equality classification applies.

In the irreducible case S,C+C,C-B are all aperiodic. The previous algebraic inequality bc/s<=(q+6)/18 implies

    F >= (7q-1254)s/3762.

For q>=180 the admissibility restriction actually gives q>=181. If s>=16 this exceeds 1/19 (since 13*16>198). If s<=15, Kneser s>=2b+c-1>=2b gives b<=7, and bc/s<=b<=7; lambda*q>=12*181/209>10, again giving F>gamma.

For 19<=q<180, a potentially positive deficit <=1/19 implies exactly

    12 q s <= 209 b c+11.

Run the same necessary cardinality conditions as in the original finite proof, now with upper smax=min(q-2c+1,floor((209bc+11)/(12q))). This gives 44 rows, compared with the earlier union-of-endpoint 42 rows. Every row covered by the original certificate is eliminated unless it is the equality witness. There are exactly three relaxed interval rows outside the earlier ranges:

    (q,b,c,smin,smax,packing_slack)
    (67,15,10,39,39,0)
    (73,16,11,42,42,0)
    (79,15,13,42,43,0).

All three are prime zero-slack rows: C-B has size b+c-1 by difference packing, so Vosper forces common-step progressions. Normalize C=[0,c-1] and test all q starts for B. The [exact additional checker](../sims/clique_nineteen_gap10.py) pins and replays the original certificate, then verifies these three rows have zero literal witnesses. This proves Theorem 1.

## 2. Least-order setup for Theorem 2

If t=0 then F>=lambda*q*s>=gamma for every possible disjoint coloring (q>=2), so such a failure has t>0. A least-order failure has aperiodic S: if S is H-periodic, project to Q=G/H, of order m<q. As in the exact saturation lemma, the projected colors are disjoint, b<=jb0, t<=jt0, s=js0. Because t<c there is a literal C+C sum in S, which descends to a forbidden self-inclusive quotient pair, so t0<c0. Hence F>=j^2(lambda*m*s0-b0*t0)>=j^2 gamma. Also if A is in a proper subgroup coset, after common translation restrict to that subgroup: the ratio numerator and s do not change, while the deficit in G is larger than in the subgroup. Thus A spans G.

Fix ANY subgroup H of size j>=19 and index m>=19, and suppose rho_A<j. Aperiodic Kneser gives s>=2b+c-1>=2b. Consequently the hypothesized F<gamma implies t>2lambda*q-gamma/b>q/19>=j (q>=19^2 suffices). We now recall the thin-fiber structure, proving it for arbitrary H rather than just a terminal stabilizer.

Projected colors B',C' are disjoint: if x in C and b0 in B share a coset, in each occupied A-fiber translating its entire A-fiber by b0 leaves at most the fiber hole count good partners of x, totaling rho_A<j<t. Since the colors project disjointly, the occupied A-fibers are monochromatic. Every sum of two DISTINCT occupied fibers fills its coset, because their combined holes are <j. Also any B-fiber of size >j/2 has full self-sum. Thus there is at most one B-fiber of size v<=j/2; if none exists S is H-periodic, impossible. Exactly one partial S-fiber therefore exists, the uniquely represented self-sum of this thin B-fiber indexed i0. It is aperiodic inside H (a nontrivial period would stabilize every S-fiber, hence S), so its size w satisfies w>=2v-1 by Kneser. In particular w>=v.

Let B*=B' minus {i0}, r=|B*|, alpha=v/j<=1/2, beta=w/j>=alpha. Put s0=|A'+B'|-1, k0=lambda*m, and tau=t/j. We have

    b/j <= r+alpha, s/j=s0+beta,
    s0>=2r+|C'|, k0>=12/11.

For the third bound, aperiodic Kneser gives s>=|A|+|B|-1. With rho_B<=rho_A<=j-1 this implies s/j>=2r+|C'|+1/j. Since beta<1, the integer s0>=2r+|C'| follows.

If r=0, b<=j/2, t<=s (since |C|<=s), and F>=(lambda*q-j/2)s>gamma. So r>=1. Let T and t' denote the self-inclusive minimum counts in the smaller quotient for colors B*,C' and B',C', respectively. The former quotient's sumset S* is contained in the full-fiber portion of S. Therefore

    tau<=T, tau<=t'+1-beta, t'<=T.

For the second inequality choose a vertex in a minimum-t' quotient fiber; each allowed full fiber gives at most j good partners, and the sole partial forbidden sum fiber gives at most j-w additional good partners. This is valid even if that partner coset is absent.

We show in all cases that

    k0*(s0+beta)-(r+alpha)*tau >= gamma/j^2,

contradicting F<gamma after multiplying by j^2. The smaller-order clique bound and conjectural gap (Q), valid by least-order minimality, are applied below.

## 3. No loss when the two projected minima coincide

If t'=T, then k0(s0+1)>=(r+1)T by the smaller-order bound (whether clique or nonclique). Since beta>=alpha,

    k0(s0+beta)-(r+alpha)T
      >= T(1-alpha)(s0-r)/(s0+1) >= 1/4,

using T>=1, alpha<=1/2, s0>=2r+1. This is more than required.

## 4. General interpolation and all thin sizes

Otherwise let U=t'+1<=T<=|C'|. Define

    A0=k0*s0-r*U,
    B0=k0*(s0+1)-(r+1)*(U-1),
    Delta=U-r-k0.

We have B0=A0+1-Delta>=gamma, because t'=U-1<T<=|C'| is nonclique. Also A0>=0: S* has size at most s0 and T>=U. If A0>0, then A0>=gamma. To see this, write A0=(k0|S*|-rT)+k0(s0-|S*|)+r(T-U). The first term is zero or at least gamma by Theorem 1 and minimality, and the last two are nonnegative and, when positive, at least one. If A0=0, B*,C' must be a complete index-19 equality lift; then r=3m/19 and U=T=4m/19, giving Delta=-m/209<0. Notice that k0 is not generally integral on this branch, unlike the older index-17 transfer.

Using tau<=U-beta, the normalized deficit is bounded below by the exact identity

    k0*(s0+beta)-(r+alpha)*(U-beta)
       = A0-alpha*(Delta-alpha)+(beta-alpha)*(r+alpha+k0).
                                                               (I)

If A0=0, Delta<0, so this is at least alpha^2>=1/j^2. In all other cases A0>=gamma.

If Delta<=0, (I) is at least gamma. If Delta>=3/2, B0>=gamma gives A0>=Delta-1+gamma, and alpha<=1/2 gives alpha(Delta-alpha)<=Delta/2-1/4. Hence (I)>=gamma+Delta/2-3/4>=gamma.

Suppose 0<Delta<3/2 and v>=2. Kneser w>=2v-1 yields beta-alpha>=alpha/2. If r+k0>=3, this penalty is at least 3alpha/2, exceeding alpha*Delta, so (I)>=gamma. If r+k0<3 then r=1, k0<2, and U<1+2+3/2 so U<=4. With s0>=U+2,

    (1+alpha)(U-beta)/(s0+beta) <= (3/2)U/(U+2) <= 1.

Since k0>=12/11 the normalized deficit is at least (s0+beta)/11>gamma. This covers all nonsingleton thin fibers.

Finally, if v=1 then beta=alpha=1/j<=gamma, since a singleton self-sum is a singleton. Both A0>=gamma and B0>=gamma give A0>=gamma+max(0,Delta-1). The function max(0,Delta-1)-alpha*Delta is minimized over real Delta at Delta=1. Hence

    (I) >= gamma-alpha+alpha^2 >= alpha^2=1/j^2.

This is the crucial new singleton margin, replacing the invalid direct denominator-17 transfer. Multiplying by j^2 gives F>=1>gamma. All cases contradict the assumed least-order failure, proving rho_A>=j.

## 5. Terminal consequence and boundary of the result

For an overlap direction d, A90's elementary terminal argument gives z<=s-|A+L|. With H=Stab(A+L) and order j, Kneser yields

    z<=t+h-l+j-rho_A-rho_L.

Here rho_L=|L+H|-l>=0. Spanning A and proper A+L exclude index 1 or 2. For j>=19 Theorem 2 gives rho_A>=j; for j=2, aperiodicity of S implies rho_A>=1 (else A periodic, hence A+B periodic); for j=1 the loss is at most one immediately. Thus z<=t+h-l+1, and z>=t gives l<=h+1. The argument about rho_A was for every eligible subgroup, so it also provides the full-projection no-thin property in the structural popular-sum alternative, not just for this one terminal stabilizer.

## 6. Reproduction and honest limitations

- [Additional exact clique checker](../sims/clique_nineteen_gap10.py) pins and runs the previous Python certificate, enumerates 44 relaxed cardinality profiles and checks the three additional prime interval rows. Local output PASS, no new witnesses.
- [Lean](../sims/NineteenThin10.lean): four strict standard-only checks for the cleared-denominator interpolation identity, singleton margin, index-19 equality delta, and large-order raw gap. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true passed. The quotient and terminal bridges remain analytic.
- An exploratory replacement of the target in A37's existing composite continuum cover, exact source blob f1d781c4b8500c3cc94e8909c0e8619dfc7b8b4b, by T=max(0,12*s*D//(209*B)-E) with P=19 and initial b>=D//19, still leaves residual boxes at Q0=1000 and 100000. This is a real obstruction to immediately completing the general nonclique theorem with the existing inequalities, not evidence of mathematical counterexamples. The prior 1/17 theorem must not be relabeled as the sharper assertion. We preserve the no-thin reduction as the reusable advance.
- Next: a new bounded Director assignment for sharp index-19 nonclique (Q), separately treating prime/twice-prime, disjoint and critical branches, and thick overlapping composite continuum. Exact ambient maxima at other divisors form a distinct target. No new original count.
