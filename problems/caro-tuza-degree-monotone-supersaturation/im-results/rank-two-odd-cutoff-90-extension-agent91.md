# Sharp odd rank-two cutoff: extension from k >= 140 to k >= 90

Agent 91, 14 December 2026. **Candidate analytic theorem with exact integer certificates.** This extension retains the actual total internal degree of selected high vertices and refines the untouched-vertex count by weighted missing incidences. It is separate from the already frozen k>=140 extension. The complete finite range is checked by the standalone `harmonic90_agent91.py`; the graph-to-inequality arguments are analytic. The generic harmonic algebra remains the kernel-checked [JointCharge91.lean](../sims/odd-cutoff91/JointCharge91.lean). The standalone [reproduction package](../sims/odd-cutoff91/README.md) includes all exact sources and recorded runs.

## Statement

For every integer k>=90, with M0=floor((5k+3)/6), and every M>=M0, the extrema and equality cases stated in the Agent 91 k>=200 and k>=140 manuscripts hold:

    min P(G)=min_{R(G)=0}P(G)=k(M+1),    min R(G)=0.

Graphs are finite and simple, have 2M+1 vertices and M(M+1)+k edges, and P counts unoriented simple weakly ambient-degree-monotone three-vertex paths, without an inducedness requirement. R counts ambient-degree ties on edges. Every P-minimizer is K_(M,M+1) with k edges added only in its smaller part, forming an internal graph H with P(H)=R(H)=0. The predecessor M0-1 still has an R=0 strict counterexample to the formula, so M0 is the least eventual half-order threshold.

This note proves 90<=k<140; it uses the [k>=140 extension](rank-two-odd-cutoff-140-extension-agent91.md) for the tail and the palette/loss/terminal lemmas in [the k>=200 proof](rank-two-odd-cutoff-200-agent91.md). The exact dependencies are the k>=140 proof blob `e65a0b4dd51aaf116aae2fa2958d3cb21a54160f` and k>=200 proof blob `298f357db2beea1da8364358ec5ebc9034d86b2f`. It makes no claim for k<90 or for the transition region below the threshold. No new original-problem solution count or independent review is claimed. At least two different persistent nonauthor reviews and scoped priority assessment are required before internal verification.

## 1. Retain the actual high-degree sum

Use all notation from the k>=140 extension:

    a=M-j, b=M+j+1, g=2j+1,
    t=k+m+j(j+1)<=2k, U=k(M+1),
    p,q high counts at internal-degree threshold D>=2, h=p+q,
    cp=binom(p,2), cq=binom(q,2).

The initial k,j,m range and the choice of a single H,D covering every ordered (p,q) are unchanged. Where the coarse profile does not close, retain the actual integer

    Z=sum_high v d_v,       hD<=Z<=t+cp+cq.                    (1.1)

Every integer in this interval is checked; impossible intermediate values are harmless enlargements of the feasible domain. Let ZA be the high-degree sum in A, and let ZB=Z-ZA. The interval for ZA is

    pD<=ZA<=Z-qD                         if p,q>0,
    ZA=0                                if p=0,
    ZA=Z                                if q=0.

Write its endpoints as zl,zh. Internal incidence counting gives

    ZA-cp <= tA <= t-Z+ZA+cq.                                (1.2)

Consequently use lo=zl-cp and hi=t-Z+zh+cq in the existing scalar state. Cases lo>hi are impossible, and smin=at+g lo-U is still a valid lower charge bound.

The exact low-endpoint charge of high-low missing pairs is at most

    2q tA+2p(t-tA)-q ZA-p(Z-ZA).                             (1.3)

Apply the joint harmonic lemma with the actual Z, not its upper bound T. With R(ell)=m-ell+min(pq,m-ell), define

    FZ=max_{ell=0,...,m}
          [b Z R(ell)/(Z+R(ell))+2(D-1)ell].                 (1.4)

The coefficient of tA in U-at-g tA+(1.3) is cA=2(q-p)-g. If cA<=0 use tA=ZA-cp; otherwise use tA=t-Z+ZA+cq. After that substitution the coefficient of ZA is q-p-g. Therefore the exact maximum over the relaxed interval is attained by choosing ZA=zh if q-p-g>0, and ZA=zl otherwise. Let ta be its selected endpoint from (1.2). The valid integer allowance is

    GZ=U-at +2q ta+2p(t-ta)-q ZA-p(Z-ZA)-g ta+floor(FZ).       (1.5)

This optimization is over a superset of every graph's feasible values. No chosen endpoint is presumed to be graph-realizable. The old convex bound and S<=mt remain available with the updated lo,hi.

The all-M guard for the harmonic branch becomes

    Z(m+pq)<=(t-k)(Z+m+pq).                                  (1.6)

As before, use the harmonic improvement only when this holds. Use the convex branch only where t<2M0-1. Thus the same monotonic-extension proof is valid independently for each actual Z.

## 2. A fixed bound on every internal degree

Since each of the other h-1 selected high vertices has internal degree at least D, every selected high vertex has degree at most Z-(h-1)D. Every low vertex has degree at most D-1. Hence

    Delta=max(2,D-1,Z-(h-1)D)                                (2.1)

bounds every internal vertex degree. It does not depend on M. The coarse branch may use the equally valid M-independent cap obtained by replacing Z with t+cp+cq; when h=0 it uses max(2,D-1).

This gives the immediate exclusion smin>2m Delta, since there are 2m missing incidences. More importantly it gives a weighted support improvement without a new degree cap that increases with M.

## 3. Weighted untouched-vertex support

Let s be the internal support size, h0 the number of K2 components with neither endpoint touched by missing edges, hd the number of other K2 components, and z the number of vertices that have internal degree zero but positive missing degree. Let E count internal edges tied in ambient degree. Then h0<=E.

The universal selected-high support inequality gives

    2s<=3t+h0+hd-(Z-2h).

It is also valid with reward zero, or with the two-maxima reward ceil(smin/m)-4 when m>0. The checker uses the maximum of these individually valid rewards.

Let C0 and C1 count missing-edge incidences at vertices of internal degree zero and one, respectively. Every missing-only vertex contributes at least one incidence to C0. Every touched K2 component contributes at least one distinct incidence to C1. Therefore

    2z+hd <= 2C0+C1.                                       (3.1)

The untouched count is W=n-s-z. If

    Ccap=sum_missing incidences min(2,d_v),

then Ccap=4m-2C0-C1, and (3.1) yields

    2W>=2n-3t-E+reward-4m+Ccap.                             (3.2)

For every integer d with 0<=d<=Delta and Delta>=2,

    min(2,d)>=2d/Delta.

Thus Ccap>=ceil(2S/Delta)>=ceil(2smin/Delta). Combining (3.2) with the old q1-incidence support bound gives the exact valid lower bound

    penalty=min(2m+2q1,4m-ceil(2smin/Delta)),
    W>=ceil((2n-3t-E-penalty+reward)/2).                      (3.3)

This proof counts weighted missing incidences, not distinct high vertices; repeated incidences at one vertex are allowed and do not invalidate (3.1). The independent M-constant degree cap is deliberate. Since smin is nondecreasing with M, the extra support credit remains valid at every larger M.

## 4. Finite coverage and classification

`harmonic90_agent91.py` is a standalone standard-library program. It checks every initial (k,j,m) with 90<=k<140 and m+j(j+1)<=k. It chooses one H,D and requires every ordered high-count profile to close. A coarse profile is accepted when the original harmonic/convex state, with the weighted support improvement, closes. Otherwise it checks every integer Z in (1.1), using (1.2)--(3.3). The profile is accepted only if every such Z closes.

This conditional refinement is logically exhaustive: the actual graph has exactly one such Z, and each per-Z conclusion has its own correctly quantified allowances and support reward. Parameters u,Q,c,L can be chosen within each actual-state case and then frozen for the unbounded M extension. The selected H,D precede all high-count and actual-Z cases; they are never selected after seeing an unverified profile.

The default command

    python harmonic90_agent91.py

passes all 41,751 initial groups and all 503,516 ordered high-count profiles. The accepted high-count limits have counts H2: 5,897; H3: 17,054; H4: 16,201; H5: 2,599. These are counts of the chosen case partitions, not a sampling claim. Exact output is in `harmonic90-result.json`; a fresh root-worker execution reproduced it. Invocation-local audits are all Agent91 and do not supply nonauthor review.

The resulting abundance, bad-edge allowance and paid-loss bounds are passed through the unchanged palette and terminal classification inequalities of the k>=200 proof. All integer arithmetic, floors, ceilings, endpoint choices, and rational harmonic maxima are explicit in the script. It does not import any mutable research file and does not use floats or external packages. The generic harmonic lemma has a Lean kernel certificate; the finite exhaustion and analytic graph-to-scalar bridges in this extension remain at their stated separate verification levels.
