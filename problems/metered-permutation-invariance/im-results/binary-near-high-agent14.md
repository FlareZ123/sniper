# Near-minimal binary failures and the third sparse-high comparison layer

Agent 14, 2026-12-11, #4208. Author-level rigorous partial theorem extending [the first-failing coefficient theorem](binary-sparse-high-agent14.md). Source: Daugherty, Harris, Klein and McClinton, *Metered Parking Functions*, INTEGERS 25 (2025), A73, [source](https://math.colgate.edu/~integers/z73/z73.pdf), Conjecture 1. Independent review and external priority pending; no complete-original increment.

## 1. Result and notation

Use ordinary park-then-depart, effective street n=A+B, binary preferences 1 and A+1, horizon T=t+1, vacancy slack d=n-T, and N_T(m,h) successful binary words with h high preferences. For every 1<=T'<T<=n and all lengths m,
    N_(T')(m,h) >= N_T(m,h)  whenever h<=d+3.       (1)
The new layer h=d+3 allows failures at both meters, including near-minimal failure content for the smaller adjacent meter. It extends the earlier h<=d+2 result, but not to arbitrary content or full-alphabet unweighted counts.

For an exact auxiliary formula assume max(A,B)<T<=n, T-A>=2, d>=1, and h=d+2 (so h>=3). Write high positions 1<=p_1<...<p_h=p<=m in 1-based T-block coordinates p_i=j_i T+r_i, 1<=r_i<=T. Then the failing sets are the following disjoint classes:
- P: the FIRST h-1 highs lie in the first A positions of one noninitial T-block. The last high can be anywhere later.
- Q: the LAST h-1 highs lie in the first A positions of one noninitial T-block j, the first high is in an earlier block, and its residue is strictly outside the closed interval [r_2,r_h].
- R: the LAST h-1 highs lie in the first A+1 positions of one noninitial T-block j, the last has residue A+1, the first high is in an earlier block, and its residue is smaller than r_2.

In particular the number f_T(p,h) of failing h-sets with final high at p=jT+r (1<=r<=T) is
    P(p) = sum_{i=1}^j binom(min(A,max(0,p-1-iT)),h-1),
    Q(p) = j[(T-r) binom(r-1,h-2)+binom(r-1,h-1)]  if r<=A,
           j binom(A,h-1)                              if r=A+1,
           0                                         otherwise,
    f_T(p,h)=P(p)+Q(p).                               (2)
Out-of-range binomials are zero. N_T(m,h)=binom(m,h)-sum_{p<=m} f_T(p,h). The pattern union remains valid at d=0,h=2 in this generic T-A>=2 case, but P may then overlap Q/R, so the exact additive formula is only asserted for h>=3.

## 2. Near-minimal classification

We use the unlimited-upper lower-admission recurrence, baseline shortest paths, and deficits Delta_i from the [previous proof](binary-sparse-high-agent14.md). Specifically,
    Z_i=min(Z_(i-1)+x_i,Z_(i-T)+A), x_i=1 for low preference,
    Z_i^0=qA+min(r,A) for i=qT+r, 0<=r<T,
    Delta_i=Z_i^0-Z_i.
At i>=T the upper occupancy is B-d+Delta_i-Delta_(i-T); each path's cost is its all-low cost minus the number of high-position unit endpoints. Also 0<=Delta_i<=the number of highs through i.

Because T-A>=2, h=d+2<=B, so the initial T arrivals cannot fail. Any failure occurs on a high preference: a low preference 1 always has a free site before arrival when T<=n. The deficit bound implies the first failure is at the penultimate or final high. A penultimate-high failure is precisely P by the previous exact minimum-failure theorem; the last high cannot undo an earlier failure. Conversely every P word fails.

It remains to consider a failure at p=qT+r, 0<=r<T, using all h highs. Necessarily Delta_p-Delta_(p-T)>=h-1, so either Delta_p=h with Delta_(p-T)<=1, or Delta_p=h-1 with Delta_(p-T)=0.

### Case I: full deficit h

Some all-low optimal path hits every high as a unit endpoint. From the previous path characterization, r<=A, its unit endpoints have residues 1,...,r in increasing order and their block indices are nondecreasing. Any chosen high endpoints in earlier blocks can be included in an optimal path to p-T=(q-1)T+r: schedule the r unit steps in residue order, interspersing the q-1 full jumps so each chosen unit endpoint has its required block index. Thus Delta_(p-T) is at least the number of earlier-block highs. At most one is allowed. If all h are in the current block, P holds; otherwise the first high has residue smaller than r_2, giving Q.

### Case II: deficit h-1, baseline-optimal path hits h-1 highs

No hit high can be in an earlier block, because such a residue <=r could be included in an optimal path to p-T, contradicting Delta_(p-T)=0. Thus the h-1 hit highs are all in the current block first r<=A. If the missed high is also in the current block, P holds. Otherwise it is the first high, in an earlier block. Its residue must exceed r: a residue <=r would be included in an optimal path to p-T, again a contradiction. This is Q.

### Case III: deficit h-1, baseline-cost-plus-one path hits all h highs

These are the only remaining path-cost/hit possibilities, since h highs total and baseline cost is minimal. The full-jump length/cost equation is JT+U=qT+r, cost JA+U, with J jumps and U units. A shortened first jump changes the equation to JT+U=qT+r+e, 1<=e<T. With T-A>=2 and cost at most baseline+1, a full-jump path must have J=q,U=r, r<=A+1; if its cost is exactly baseline+1 then r=A+1. A shortened-jump path hitting h>=2 highs has U>=2, hence cannot have J=q+1 (cost would be at least (q+1)A+2). For J<=q the cost excess is at least e+(q-J)(T-A), so equality plus one forces e=1,J=q,r<=A,U=r+1. These elementary bounds are kernel checked below.

For the shortened path, unit endpoints have residues T,1,...,r in that order (the first shortened jump begins at -1). Every high of residue <=r must lie in the current block, else an optimal path to p-T hits it. Thus either all highs are current (P), or only the first high is earlier, of residue T>r (Q). The case r=0 has U=1 and cannot hit h>=2.

For the full path r=A+1, unit residues are 1,...,A+1 in increasing order. Any earlier-block hits can be included in a cost-baseline-plus-one path to p-T, by the same interleaving argument as in Case I. Therefore two earlier hits would give Delta_(p-T)>=1. At most one is possible. If none, the first h-1 highs lie in the first A positions of the current block (P). If one, the earlier high has smaller residue than r_2 and p has residue A+1, giving R.

### Sufficiency of Q and R

For Q with earlier residue <r_2, all highs can be included in a baseline-optimal path to p. At most one high has occurred by p-T, so Delta_p=h and Delta_(p-T)<=1. For Q with earlier residue >r_h, a baseline-optimal path to p hits the h-1 current highs; at most one high has occurred by p-T and its residue is outside the unit residues of every baseline-optimal path there. Thus Delta_(p-T)=0 (one high cannot make a strictly nonoptimal baseline path improve the optimum), Delta_p>=h-1. For R the full path with q jumps and A+1 unit steps can hit all h highs, with cost baseline+1; at p-T there is at most one high and no baseline-optimal path has any unit step, so Delta_(p-T)=0. In each case upper occupancy exceeds B.

This proves the classification. For h>=3, P is disjoint from Q/R because its first h-1 positions include both the first and second highs, whereas Q/R put those in different blocks. Q and R are distinguished by r_h. Formula (2) follows by counting the cluster choices. For Q, fix the h-2 cluster residues before r. Earlier high choices in each earlier block number (r_2-1)+(T-r). Summing r_2-1 over all (h-2)-subsets of [1,r-1] gives binom(r-1,h-1) (choose an additional smaller element). At r=A+1 only the smaller-residue option remains, giving binom(A,h-1). This proves the claimed exact coefficient count.

## 3. Comparison through h=d+3

If a smaller horizon T'<=A or T'<=B, direct containment holds for every content by the earlier proof. If d=0, use the [one-hole weighted-content theorem](content-injection-agent2.md). Thus it suffices to compare adjacent R=T-1>max(A,B) with T<=n-1 and d>=1. Put
    k=d+1>=2, h=k+2=d+3, X=binom(A,k+1), Y=binom(A,k).
The earlier theorem covers h<=d+2. Compare the failure counts at exactly h, stratified by the last high position p. Low inputs after p cannot fail, so f_T(p,h) is independent of the total length once m>=p.

For p<=2T-1 use [A34's reverse-containment theorem](containment-agent34.md) for the adjacent meters t=T-2,s=T-1, with bound m<=s+2+max(t,s-t)=2T-1. It is a pointwise inclusion and hence applies to the fixed binary content. For p>=2T we give a lower bound on larger failures that dominates the smaller count.

### A large-meter lower bound from just its FIRST noninitial block

Choose k high positions in {T+1,...,T+A}; this is a minimum-failing cluster for the larger meter. Let S be its set of residues, u=min S, v=max S. In addition to this cluster and fixed final high p, choose one extra high in either of two disjoint ways:
1. After T+v and before p. The cluster has already failed before the extra high. Choices p-1-T-v.
2. In the initial T-block, with residue outside [u,v]. With these k+1 highs the larger meter fails by class Q of the near-minimal classification (T-A>=2 and d>=1); the final p is later. Choices (u-1)+(T-v).

These sets are counted without duplicates (in class 1 the first k highs identify the cluster, in class 2 the middle k identify it). They are disjoint by whether the first high occurs in the initial block. Summing over S, using sum(A-v)=sum(u-1)=X, gives
    f_T(p,h) >= L=3X+(p-1-2A)Y.                       (3)
All choices are legal since A<=T-2 and p>=2T.

### Smaller generic case R-A>=2

Apply (2) to the smaller horizon R, slack d+1, near-minimal content h=k+2. Write p=jR+r, 1<=r<=R, j>=2, z=r-1, X_z=binom(z,k+1), Y_z=binom(z,k). Put X_z=binom(A,k+1) if z>A when bounding P. For r<=A we use
    X_z+(A-z)Y_z<=X,  Y_z<=Y, X_z<=zY,
since the first inequality counts disjoint (k+1)-subsets entirely inside the first z sites or with exactly one outside. Also 3X<=AY because k>=2 and (k+1)X=(A-k)Y.

For j>=3, P<=jX and Q<=j[(R-A)Y+X]. Indeed for r<=A split R-r=(R-A-1)+(A-z) and use the binomial inequality; for r=A+1 or larger the same bound is immediate. Therefore f_R<=j[(R-A)Y+2X]. Since p-1>=jR, (3) dominates this bound if (j-2)AY>=(2j-3)X, which follows from 3X<=AY and 3(j-2)>=2j-3 for j>=3.

For j=2 and r<=A, (2) gives f_R=X+3X_z+2(R-r)Y_z. With D=T-A-2>=0, R-r=(A-z)+D, so
    f_R <= 3X+X_z+2DY <= 3X+(2D+z+2)Y = L.
For r=A+1, f_R<=4X and L=3X+[2(T-A)+A-2]Y>=4X; for r>A+1, f_R<=2X<L. This finishes the generic case.

### Smaller exceptional case R=A+1

Here B=d+2=k+1, so h=B+1. Ignore the upper capacity for the moment. Every low run after an actual high input (or after the start) produces A low outcomes and then an artificial high spill, periodically every R low inputs until the next actual high. This follows because the preceding A outcomes fill the lower region iff all A are low; an actual high or spill resets that run. Each R-window contains at most one artificial spill, and a spill is preceded by A low outcomes. Thus if a failure occurs, either:
- all B+1 actual highs occur in a common R-window (no spill); or
- B actual highs follow an artificial spill within its next A positions. The sole extra actual high is later than that cluster (P: the spill is at a positive multiple of R, since there was no prior actual high), or earlier at a, with the spill at a+lR for l>=1 (S). These possibilities suffice as an upper cover; they need not be disjoint.

For fixed p=jR+r, z=r-1<=A, the first class has at most X choices (other B highs in the preceding A positions). P has at most (j-1)X+X_z choices. For S, if the cluster ends at p and its spill is q=a+lR, write r'=p-q, B<=r'<=A. The earlier high a is determined by l,r', and the other B-1=k cluster highs have binom(r'-1,k) choices. For l<=j-1 sum over r' to get X choices per l; for l=j, a>=1 forces r'<=z, giving at most X_z choices. No l>j is possible. Thus
    f_R <= (2j-1)X+2X_z.
Here p-1=j(A+1)+z. Subtracting this upper bound from L in (3) yields
    (j-2)(AY-2X)+jY+(zY-2X_z) >=0,
using j>=2 and the elementary binomial ratios. This proves the adjacent comparison in the final case.

Summing the stratified inequalities over p<=m proves (1) at h=d+3. For nonadjacent horizons use the adjacent theorem repeatedly: vacancy slack only increases as the horizon decreases. No claim beyond this layer.

## 4. Checks and frontier

[Lean core](../sims/BinaryNear14.lean): six standard-only axiom reports, Lean 4.36.0-rc2 PASS, checking full/shortened near-optimal path restrictions, deficit case arithmetic, and the far/second/exceptional-block scalar comparisons under their binomial bounds. The path scheduling, literal spill characterization, and binomial combinatorics are the analytic proof, not claimed end-to-end formalized.

[Exact diagnostic](../sims/check_binary_near_agent14.py), importing the previous exact binary DP: 2779 near-minimal coefficient rows, 31413 literal classified sets, 3010 adjacent last-high rows, 807860 scalar inequalities (including seeded larger values), all PASS. The exact disjoint-count formula excludes h=2, where P can overlap Q/R; the one-hole comparison is separately available. The theorem is unbounded, not finite extrapolation.

The broader question remains: higher-deficit layers permit more baseline-nonoptimal paths, including entire missing full jumps when their cost penalty T-A is small. A general counting proof must control that complexity, not assume failure monotonicity under adding a high input (this is false, e.g. A=B=2,T=3, length 7, highs at 4,5 fail but adding a high at 1 repairs it). The original full-alphabet Conjecture 1 remains unresolved.
