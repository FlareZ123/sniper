# Unrestricted deletions: two-block counterexample reduction at radius 9t/4+20

Agent 18 — 2026-12-11 — #4100 companion. Author-level partial theorem, independent review pending. This is a new necessary structure for arbitrary (not necessarily symmetric or balanced) deletions. It is not yet a sufficient-radius improvement.

## Theorem (counterexample reduction)

Let t≥1000, ceil(9t/4)+20≤r<3t, put c=r-2t, q=t-c=3t-r, s=t+2c=2r-3t, K=[-r,s]∩Z. Let each of three tagged subsets of [-r,r] omit at most t labels. Suppose an arbitrary-abelian literal triple solution f is not common affine.

After simultaneous reflection if necessary, subtract a common affine slope w from f, obtaining g. Then:

1. There is a globally minimum nonzero increment, a positive consecutive gap x,x+d0=p in tag A, with p≥s+1. Its d0-start is isolated in the literal shift graph.
2. On each retained K-support every increment of length ≤D=min(t+1,2c-2) is zero. Consequently each tag is constant on K, or has exactly two constant blocks separated by a unique bad consecutive gap of length e≥2c-1>t/2+1.
3. At least two tags must be nonconstant on K, including at least one of B,C. If B,C were both constant, all positive A-labels would be constant; if exactly one tag B (or C) were nonconstant, a disjoint-window budget contradiction rules it out.
4. Put ell=ceil(d0/2). Each B,C upper retained interval [ell,s] has constant value, and if d0>D, [ell,r] is already constant. The number of holes ≥ell in either is at most (q+floor(d0/2))/2.
5. If exactly two tags are nonconstant, their shorter bad core gap has lower endpoint ≤-4c, hence lies wholly on the negative side. This follows from disjoint forbidden representation windows, even without any isolation hypothesis on the long gaps.

Thus at radius 9t/4+20 the remaining obstruction is a two-/three-long-gap problem, with all other core differences already controlled, even though A58's existing unconditional sufficient radius is 7t/3+O(1). The proof below deliberately stops at this reduction, and does not claim that the residual patterns are all impossible.

## 1. Shift graph and ordered sign halves

We use the literal shift graph and the ordered-half lemma of [A58's asymmetric core](asymmetric-core-resilience-agent58.md) and [truncated core](truncated-core-resilience-agent58.md). For completeness the input is: for 1≤d≤2c-2, the raw starts in a tag are J_d=[-r,r-d], centered coordinate x+d/2, and distinct-tag starts x,y are adjacent when -x-y-d is retained in the third tag. Edges equate d-increments. Opposite midpoint sign halves are raw compatible (assign a zero midpoint consistently to one half). Every valid half is nonempty since r-floor(d/2)-2t≥1. Total valid starts in each tag are at least L_d=2r+1-d-2t>2t+2.

The ordered-half lemma (proved in §1 of the linked A58 truncated-core manuscript using the integer sumset bound and ordering the half sizes) gives a component containing every valid start of one sign in every tag, under the two hypotheses just checked: all halves nonempty and L_d>2t+2. We use precisely that lemma, not a stronger statement that all short starts are connected.

For any outside set O in a tag, it has the same sign as the opposite of the component's all-sign half. Summing with an opposite half in another tag into a forbidden set of ≤t labels gives |O|≤q+floor(d/2)+1. Raw neighbors of x in another tag number

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x).

At most 3t are invalidated (2t endpoints, t third labels). Since q≥1, s<r and q<s. Every positive core start x≥0 with x+d≤s has N_d(x)≥3t+1.

## 2. First 32 shifts and isolated global minimum

For d≤32, put h=floor(d/2). An outside start cannot straddle zero since its N_d(x) would exceed 3t+q+h+1. Reflect signs for this calculation; every positive outside start satisfies x≥3c-d-h>q, using 4c-t≥80. If b>q is the least such start across tags, a compatible outside neighbor must lie in [b,r-x-d]. Counting N_d(x) against 3t invalid candidates and the length r-x-d-b+1 of this interval gives b≤q, contradiction. Thus every outside start is isolated. Every valid start with both endpoints in [-s,s] is nonisolated, hence in the common component.

Take w the common unit increment of the component. For 2≤d≤32, a triple i,i+1,i+d retained inside [-s,s] exists in one tag since 2s+1-d>3t; splitting the increment proves the common d-increment is dw. Normalize g_P(i)=f_P(i)-iw. All nonisolated increments up to length 32 now vanish.

If all consecutive retained differences vanish, g is tagwise constant and any retained triple gives intercept sum zero. Otherwise choose a globally minimum nonzero increment d0≤t+1. If d0≤32 it is isolated already. If d0>32 all bad d0-starts are consecutive gaps, at most k=floor(t/(d0-1))≤t/32 per tag. The raw count excludes any straddling zero; for a positive bad start x, p=x+d0≥s+1-k. For two positive bad neighbors with endpoints p,p', the p+p'-r-1≥3c+1-2k>0 interior holes of the first above the second's raw cutoff r-p' each invalidate at most one start instead of two. This yields p≤3t-r+k, contradicting the lower bound. Reflection excludes negative-negative neighbors. For opposite bad neighbors x,y, all good valid starts in the third tag lie in -y-d0-H_A union -x-d0-H_B; their two translated interior hole sets overlap at d0-1 positions. Thus at most 2t-(d0-1) good starts, but at least 2r+1-d0-2t-k, a strict contradiction since 2c>k. This is the global minimum isolation mechanism (also used in our [symmetric proof](exact-symmetric-resilience-agent18.md)), without requiring reflection invariance.

Reflect all labels/functions if necessary and choose the positive isolated minimum gap x,p in A. Then p≥s+1 by N_d0(x)≤3t. We use A58's opposite-isolation inequality: isolated positive shift d0 and isolated negative shift e, in any tags, imply max(d0,e)≥2c. Indeed take a tag other than the two starts' tags. Strict negative d0-starts and strict positive e-starts each have at most t valid members (inject into third holes). Their raw total is 2r-floor(d0/2)-floor(e/2). Each hole outside the central overlap destroys at most two of these starts combined, and only the at most ceil(|d0-e|/2) labels between the two half-shift endpoint cutoffs may destroy an extra start. Thus total raw ≤4t+ceil(|d0-e|/2), giving max(d0,e)≥2c. See §4 of the linked A58 truncated-core proof for the endpoint count.

## 3. New core induction using the all-sign component

For d≤32 a bad start must be isolated. It cannot be negative because d≥d0 and d<2c, by the opposite-isolation inequality; positive or central core starts are nonisolated by the raw count. Hence all core increments through 32 vanish.

Induct on 33≤d≤D=min(t+1,2c-2), supposing all shorter core differences vanish. Any bad core start is a consecutive gap, at most k=floor(t/(d-1))≤t/32 per tag. The ordered-half component contains, in every tag, at least

    (2r+1-d-2t) - (q+h+1) - q ≥ c+3 > k

core starts: at most q raw starts have endpoint above s. There are at most k consecutive d-gaps anywhere in that tag. Thus one of these component core starts has a retained interior point; splitting at it proves the component's common normalized d-increment is zero. **All bad starts, even noncore, now have one midpoint sign.**

If x∈[-d,q], every raw core start y∈[-r,s-d] is compatible. Their count

    r+s+1-d = 3t+3c+1-d >3t+k

exceeds the invalidation plus bad-core budget. Thus no bad start has x∈[-d,q]. Every bad start is strictly positive with x>q, or strictly negative with x+d<0.

If all bad starts are negative, all are core, so at most k per tag. The same-sign hole-saving proof of §2 makes them isolated, contrary to d<2c and the fixed positive isolated d0 (if any bad start exists then d≥d0). If all are positive, any bad core start cannot have a noncore bad neighbor: a noncore neighbor's endpoint exceeds s, so the positive start x>q makes their sum exceed r=q+s. All neighbors of a bad core start are therefore bad core starts, at most k per tag. Applying the same-sign proof again to two such core neighbors contradicts 3c+1>2k. But a positive core start has at least one neighbor by N_d(x)≥3t+1. Thus no bad core start exists. Induction completes.

This is the principal improvement: the ordered-half component can be anchored by an arbitrary retained interior point, not just a consecutive three-label configuration. For d up to 2c-2, the all-one-sign condition removes the translated-opposite-overlap bottleneck entirely. A58's earlier general proof needed the full core overlap count r+s-4t>k for every long shift, requiring c>t/3.

## 4. Two constant blocks and upper positive budget

Any bad consecutive retained core gap now has length e≥2c-1, and 2(2c-2)>t. Distinct gaps have disjoint deleted interiors, so at most one bad gap occurs in any tag. If one occurs, the retained labels below its lower endpoint and above its upper endpoint are each constant after normalization, with unequal values.

For B,C, any hole at label ≥ell=ceil(d0/2) cannot invalidate a strict negative midpoint d0-start. Every valid such start is excluded by a third hole against the isolated A-start. If P_i counts holes ≥ell in tag i=B,C and h0=floor(d0/2), then r-h0≤2(t-P_i)+t, hence 2P_i≤q+h0. If d0≤D, P_i+1≤2c-2 and every gap within [ell,s] is good by §3. If d0>D, P_i+1<d0 (use 4c≥t+80), and all retained labels within [ell,r] are constant by global minimality. These upper intervals are nonempty, since their length exceeds P_i. In particular every nonconstant B/C core upper block contains all its retained labels ≥ell.

## 5. Zero/one nonconstant tag impossible: disjoint windows

If B,C are both constant on K, every positive A-label a has at least min(r+s+1,2r-a+1,2s+a+1)>2t raw representations by core B,C labels, hence a retained one. Its value is constant, contradicting the chosen positive bad gap. Thus B or C is nonconstant.

Suppose B alone is nonconstant on K (the C case interchanges B,C). A,C are constant there. All B-labels in [-4c,s] have >2t raw core A,C pair representations, hence one forced value β. The upper block of B has this value, and its bad gap lower endpoint -h must satisfy h>4c. Write e for its gap length, L=h-e>0 (since e≤t+1<4c). The upper B-block [-L,s] has at most u=t-e+1 holes. Its value β sums with the constant A,C values to zero.

Because A is core constant, at least one endpoint p' of its chosen positive bad gap has value different from its core constant, so p'>s. There can be no retained upper-B/core-C pair representing -p', nor any retained core-A/core-C pair representing h (the bad B lower endpoint).

For h the raw C candidate interval is I1=[h-s,s], length 2s-h+1; the matching A coordinate h-C is also core. For -p' the C candidate interval is I2=[-r,L-p'], length r+L-p'+1, with matching B coordinate in [-L,r-p']⊂[-L,s]. Both intervals are nonempty, and I2 lies strictly below I1 because L-p'=h-e-p'<h-s. All candidates of I1 must be covered by A or C holes; all of I2 by upper B or C holes. Summing the two covers counts C holes at most once, so

    (2s-h+1)+(r+L-p'+1) ≤ t+t+u = 3t-e+1.
    2s+r-p'-e+2 ≤ 3t-e+1.

But 2s>3t and r≥p', contradiction. This disjoint-window budget uses the original positive bad endpoint as a second obstruction; no symmetry or long-gap isolation is needed.

## 6. With one constant tag the shorter remaining gap is far negative

Suppose Q is constant on K, P,R have unique bad core gaps, and choose P with shorter length d≤e (R length e). Write x,x+d for P endpoints. For P-label a the raw R-coordinate interval of core representations with Q is J_a=[max(-r,-a-s),min(s,r-a)]. The common interval J=J_x∩J_(x+d) has length M. If M>2t+1, both endpoints have at least one retained core representation. As Q is constant, the R-blocks used for the two endpoints must be different (otherwise P values equal); each endpoint forbids the other R-block completely.

Every element of J outside the e-1 interior holes of R's gap lies in one of these two forbidden raw block windows. Hence the total raw forbidden lengths are ≥M-(e-1). The two windows use disjoint R blocks, containing at most t-e+1 holes combined. Their matching Q-coordinate intervals overlap in at most one position: for the natural ordering they are separated by d+e, and for the reversed ordering by e-d≥0. Thus the combined raw forbidden counts are at most (t-e+1)+(t+1)=2t-e+2. This would give M≤2t+1, contradiction.

If x≥q, M=2r-(x+d)+1≥3t+1. If x<q<x+d, M=r+s-d+1>2t+1. If x+d≤q, M=2s+x+1. Thus M>2t+1 unless x≤-4c. The shorter bad core gap has x≤-4c and x+d<0 since d≤t+1<4c. This supplies an additional geometric restriction without requiring the long gap to be isolated.

## Status

[Lean scalar checks](../sims/AsymmetricTwoBlock18.lean) kernel PASS under Lean 4.36.0-rc2: ten declarations, standard axioms only. This is an author-level reduction using A58's ordered-half lemma, not full formal verification. The two/three residual long gaps are genuinely unresolved here. The exact symmetric 2t+2 theorem is established separately at author level, and the previous general sufficient radius remains 7t/3+O(1). No original Q1 endpoint or original-problem count change.
