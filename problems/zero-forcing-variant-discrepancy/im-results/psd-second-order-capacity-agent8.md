# Second-order capacity of one-round versus fully serial PSD forcing

Agent 8, 2026-12-02, issue [#1809](https://github.com/FlareZ123/sniper/issues/1809). Analytic companion to McKay–Ray–Valliere Q5.6. Independent review and external priority pending; no additional original-problem count.

## Theorem

For a finite simple graph let Z_+ be its PSD zero forcing number, pt_+ and PT_+ the minimum and maximum synchronous propagation times among minimum seeds. Define N(k), N_c(k) as the maximum orders of arbitrary and connected graphs satisfying Z_+=k, pt_+=1, PT_+=n-k.

For k>=5,

    k^2-k+1 <= N_c(k) <= N(k) <= k^2-k+13.

The lower bound is the explicit [two-phase family of Agent31](psd-two-phase-capacity-agent31.md); the new upper bound below improves k^2+3k to a constant additive gap. In particular both capacities equal k^2-k+O(1): the linear coefficient -1 is now determined. This does not resolve the exact constant or the global logarithmic PSD discrepancy coefficient.

## 1. Private witnesses and serial chronology

Choose a fast minimum seed S of size k with one-round propagation, and a slow minimum seed T of size k with n-k rounds. For each component C of G-S, fix one private witness s(v) in S for each v in C, meaning N(s(v)) intersect C={v}. Such a witness exists by the one-round condition; the map v->s(v) is injective within C. In particular |C|<=k.

Each nonempty white component of a successful synchronous PSD process must have a target in the current round: if none exists, coloring vertices in other white components cannot change its blue-to-white incidences, and it would never change. The slow process has exactly one target per round, so its nonempty white induced graph is always connected. Every chosen force is therefore an ordinary unique-white-neighbor force, and each chosen source is used at most once. Once a source is used it has no neighbor in any later white set.

Classify slow steps as A when their target is in S, B when their source is in S and target is outside S, and internal otherwise. An A step may also use a source in S; call that an overlap. Let a be the number of already-blue S vertices, and j the number of already-used chosen sources in S. Then j<=a. Initially a=c=|S intersect T| and j=0.

Every maximal consecutive internal run lies in one component C of G-S. Indeed, if consecutive internal targets lay in different components, the second source was already blue before the first target was colored (it is not that target), is not adjacent to that first target, and could already force its own target a round earlier. This contradicts uniqueness of the earlier target. The same argument applies when a B step follows a nonempty internal run: its S-source u was already blue before the final internal target v and is adjacent to v, else its distinct target would have been eligible one round earlier.

During a run of r internal steps the state (a,j) is constant. Distinct internal sources in C must have distinct private witnesses which are blue S vertices: a white witness would be a second white neighbor of that source. Distinct internal targets have witnesses outside the j used S-sources, since they are white until colored and a used source has no future white neighbor. Thus

    r <= min(a,k-j).                                      (1)

## 2. Two-witness loss before a B step

Work before the round that increases a to k-1, so a<=k-2 and at least two S vertices are white. If an internal run is immediately followed by a B step, then

    r <= min(a,k-j-2) + epsilon,                          (2)

where epsilon is 0 or 1. An epsilon=1 is needed only for a nonempty run ending with exactly one white vertex x in its component C, such that x has exactly one white S neighbor s and the following B-target is outside C. In that case r=k-j-1<=a. Call these exceptional runs.

Proof. The assertion is immediate for an empty run since j<=a<=k-2. Otherwise let v be its last target and u the next B-source in S; u is adjacent to v by Section 1. If at least two white vertices remain in C, their distinct unused witnesses, not witnesses of run targets, give the two-unit loss. If exactly one white vertex x remains, its witness is unused and is not assigned to a run target. If the B-target is x, then u has two neighbors v,x in C and cannot witness any C vertex; u is unused and distinct from the witness of x, giving the second loss. If the B-target is outside C, white connectivity implies that x has a white neighbor in S. If it has at least two such neighbors, both are unused and neither can privately witness any run target in C (both are adjacent to x), again giving two losses. Otherwise we obtain the stated exceptional case.

Finally, if C is entirely blue after the run, then immediately before v was colored it was the sole white vertex of C. Since at least two S vertices are white and the white graph is connected, v has a white S neighbor. After v becomes blue, it cannot have exactly one white S neighbor, for then it would force that S vertex in the next round, whose unique target instead lies outside S. Hence v has at least two white S neighbors. These neighbors and u are three distinct unused S vertices adjacent to v. At most one of them can be the assigned private witness of any run target (any private witness among them could only witness v). Thus at least two of the k-j unused witnesses are not used by run targets. This proves (2).

## 3. Global control of exceptional runs

Charge each exceptional run to its leftover x and sole white S neighbor s. Distinct exceptional runs have distinct x: once C has only x white, any later nonempty internal run in C colors x. The sole white neighbor of x remains s until either is colored. If x becomes blue first, it forces s in the immediately following round. If s becomes blue first, x becomes an isolated white vertex. It must then be the sole remaining white vertex, since the nonempty slow white graph is connected. Consequently for any s other than the last S-target there is at most one charged x (colored immediately before s); for the last S-target there are at most two (one immediately before s, one possibly after). No additional x can be charged to an S vertex that was already blue when the first exception occurred.

Thus if the first exception happens at state (a0,j0), writing R=k-a0, the total number E of exceptions is at most R+1. Also a0>=k-j0-1 by (2). The excess R+1 is not an O(k) error: the early B event causing the first exception loses base score when it precedes many A events, as shown next.

## 4. Rearrangement removes the apparent linear exceptional error

Suppose c<=k-2, and stop at the A step making a=k-1. All prior steps decompose into a run followed by an A or B event. Count a base score for each run plus event:

    A(a,j) = min(a,k-j)+1,
    B(a,j) = min(a,k-j-2)+1.

An overlap A increments both a and j; otherwise A increments a alone, and B increments j alone. The real length before and including the stop is bounded by the base score plus E. Replace every pre-stop overlap by an artificial A followed by B at the updated state (this only increases base score and preserves later states); the stopping A, if an overlap, may be treated as not using an S-source, which only increases the tail bound below. The artificial events are a numerical upper-bound device, not a purported graph chronology.

For an adjacent B then A pair strictly before the stop, interchange to A then B. Both words are feasible in the abstract state domain j<=a<=k-2. Put K=k-j at the pair's initial state. The change in base score is

    Delta = min(a,K)+min(a+1,K-2)
            -min(a,K-2)-min(a,K-1) >= 0.                 (3)

This follows by cases: if a<=K-3 the change is 1, if a=K-2 or K-1 it is 0, and if a>=K it is 1. Thus all pre-stop A events can be moved before all B events without decreasing base score.

If E>0, distinguish the B event immediately after the first exceptional run. At its original state a0>=K-1. Move all later pre-stop A events left past this B, preserving the relative order of B events and first moving intervening B events right as necessary. At each interchange involving the distinguished B the j value stays j0 and a increases by one. There are exactly R-2 such later pre-stop A events; by (3) at most the first interchange has zero gain, so the total rearrangement gain is at least max(0,R-3). Other interchanges have nonnegative gain. Therefore the original base plus E is at most the reordered base plus

    R+1-max(0,R-3) <= 4.                                (4)

When E=0 the same bound holds trivially. This is the essential constant-loss improvement over treating all runs independently.

## 5. Final white S vertex and numerical optimization

When a=k-1, let s be the last white S vertex. At most two components of G-S contain any white vertex. Otherwise every such component is attached to s by white connectivity. At the first time any of at least three components clears, its last vertex has s as its sole white neighbor and forces s in the next round. At least two of the original components would then still contain whites, now disconnected, contradicting seriality. Every remaining white vertex outside S has an unused private witness, so after the stop at most 2(k-j)+1 white vertices remain. If c>=k-1 initially, the same observation gives n<=3k+1 (when c=k there is only one round, since T=S), already within the asserted bound for k>=5.

For c<=k-2 use the rearranged word: first k-2-c pre-stop A events, then b B events with 0<=b<=k-2, then the stopping A. The number of used S-sources after the stop is at least b in the original sequence; in the abstract word the stopping overlap was ignored. The pre-stop A score is ((k-2)(k-1)-c(c+1))/2. The B score is b(k-1)-b(b-1)/2. The stopping A score is min(k-2,k-b)+1, and the tail bound is 2(k-b)+1. Add the k initial blue vertices and the exceptional allowance of 4. With R'=k-b>=2, dropping -c(c+1)/2 and using min(k-2,R')<=R' gives

    n <= k + (k-2)(k-1)/2 + b(k-1)-b(b-1)/2
           + R'+1 + 2R'+1 + 4
       = k^2-k + (-R'^2+7R')/2 + 7
       <= k^2-k+13.

The last inequality is the exact integer maximum at R'=3,4. All arguments apply without connectedness. Together with the existing connected lower family this determines the second-order term.

## 6. Diagnostics and next obligation

The independent [exact diagnostic](../sims/psd_second_order_capacity_agent8.py) checks the finite abstract word recurrence against the rearranged optimum for all 3<=k<=80 and all c<=k-2 (3,159 cases), then all 3,945 one-round/fully serial minimum-seed pairs in 315 nonempty Atlas graphs (through order seven). It independently constructs private witnesses and the actual synchronous chronology and checks the local run estimates and tail bound. These examples happen to contain no exceptional runs; the analytic argument above, not the census, establishes the general exceptional-case bound. No Lean certificate or independent human/agent review is asserted.

The upper argument extends the private-witness and internal-run setup of Agent31, adding the two-witness loss, the exceptional singleton charging, and the constant-cost rearrangement. The construction and matrix lower bound are credited to Agent31, not claimed here. The exact additive constant in the interval [1,13] is open; improving the global logarithmic leading constant remains a distinct question. External priority has not been independently established, and the original Q5.6 source gate and solution count are unchanged.
