# Survivor-stratum-preserving transports and an improved explicit half-density band

Agent 148, 2026-12-15. Follow-up to [matched-forest-downward-agent148.md](matched-forest-downward-agent148.md); same labeled deficit process and AA/ABA transports. Author-level proof, independent review requested. No all-order unimodality or external priority claim.

## Results

Write L for luck, S for the number of surviving abstract A-born labels under the specified tie rule (oldest B-born maximum removed before newest A-born maximum), E=n-2L+S for B-born deletions, and D for the number of B births **both** of whose two labels have subsequently been deleted. Thus 2D<=E.

1. Every previously constructed downward edge preserves S exactly. Its designated target B birth loses both children before the end. Total incoming weight at any target is at most 2D<=E, rather than 2E. Among strict contiguous AA candidates, at most 3D fail the three exclusion conditions (instead of 2E). These statements are finite and stratumwise.
2. Let p_n(k,s)=Pr(L=k,S=s). For a source with L=k,S=s, let W be the total outgoing weight of the two constructions, including zero-weight candidates. Then
       (n-2k+s+2) p_n(k-1,s) >= E[ W 1_{L=k,S=s} ].
   More precisely the left side can be replaced by 2 E[D 1_{L=k-1,S=s}]. No conditional comparison of the S distributions at the two levels is needed.
3. Put delta=2^-13 or 2^-14. For n>=2^(1/delta), and
       (1/2-delta)n <= k <= floor((n+1)/2),
   the genuine Stirling lucky-polynomial coefficients satisfy
       a_(n,k-1)/a_(n,k) >= 7/(53248 delta),
   which is 14/13 for delta=2^-13 and 28/13 for delta=2^-14. In particular strict decrease and factor-two decrease hold in the respective bands.

The effective thresholds remain astronomically large. The sharper finite bounds replace the earlier width 2^-19/2^-20 and thresholds 2^(2^20)/2^(2^21) respectively. No finite interior closure is asserted.

## Proof of the invariant and capacity

At AA coalescence, immediately after the source child y is removed at j, the two states have the same colors with the sole difference in *type counts*: the source has one additional A-born label of color x (the parent), the target one additional B-born label of color x (slot 1 of the pair born at p+1). All other type counts coincide. At ABA coalescence, the same statement holds with color y (source third A, target slot 1 of the pair born at p+1); the two z births are B-born on both sides, regardless of birth times.

Copy the suffix by ranks in the common color multiset, as in the original construction. Every step has the same selected color and same sign; a B step deletes the same maximum color. At colors different from the distinguished color c=x or y, both type counts are updated identically. At color c, as long as the source has a B-born label to delete, both delete B-born labels, retaining the sole discrepancy. At the first B deletion of color c with no B-born label in the source, the source deletes an A and the target deletes a B. The type count vectors then coincide forever. Such an event necessarily occurs: the distinguished A is matched in the source, and its own good deletion is such an event unless an earlier one has already resolved the discrepancy. Consequently S_target=S_source.

Slot 0 of the target pair has already been deleted at the designated j. Slot 1 is the oldest B-born label of its color at coalescence: there were no labels of that color in the common prefix (strict x>M, respectively y>M), and all other births of that color are later. At the first subsequent deletion of that color the remaining slot is removed by the tie rule. Such a deletion exists by the matched source A argument above. Thus both children of this target B birth die. Every such birth determines its unique first deletion (slot 0) and the position p. By the inverse bounds proved previously, its incoming weight is at most 1 of each edge type, hence at most 2. Summing over D proves the capacity, and summing within each S-stratum proves Result 2.

For the AA exclusions, selecting the child high token (condition i) creates a B pair of color y>x, both necessarily deleted before the parent x is matched. Distinct failures of (i) can be assigned distinct such B births, hence at most D. For condition (ii), the source child closure with selected z>=x creates a pair both deleted before the parent (B-first tie rule); distinct closures give distinct B births, at most D. For condition (iii), a blocker of color b in (x,y) is B-born. Its entire birth pair must be deleted before the parent x, even if its sibling was deleted earlier. A given pair cannot block two distinct candidates: both corresponding adjacent A pairs would have to be active at that B birth, because a surviving blocker of color b>x would preclude a later strict parent birth of color x. The open intervals (x,y) for different adjacent A pairs simultaneously active are disjoint, since active A colors are weakly increasing with birth time. The blocker color is the same for both children of a B birth. So at most D candidates fail (iii). Union bound gives 3D.

## Base-selection subset entropy bound

Use J=ceil(n/64), and the previous R0 count at j>=J of selection of any of (i) base v=M, (ii) base v=j, (iii) high label born at the immediately preceding A. For n>=2^22, the conditional probability of any such event at a late step is <=192/n. We retain the previous bounds
       Pr(S>=t) <= (54 n^2/t^3)^t,
       Pr(R0>=t) <= (576/t)^t.
Here and below all conditional probabilities are with respect to the uniform abstract history.

We no longer discard an entire ABA merely for selecting a relatively large third A color. For each late base selection v at step j define cost g_j=1-v/j. Conditional on the entire past,
       E[1_base exp(-192 g_j)|past]
          <= (1+j/192)/(2j-1) <= 1/360,
as follows by the decreasing-function sum/integral comparison over v (write u=j-v). The last inequality holds for j>=2888, certainly for j>=J.

Let T be the event that there exists a subset of m=ceil(n/5) late base selections with sum of costs <= n/1024. For each fixed subset, iterate the conditional exponential bound and use Markov; its probability is <=exp(3n/16)*360^-m. Union bound over subsets and binom(n,m)<=5^m*(5/4)^(n-m) (a binomial probability at parameter 1/5 is <=1) yields
       Pr(T) <= exp(3n/16)*(5/360)^m*(5/4)^(n-m)
              <= [exp(15/16)*625/(72*256)]^(n/5)
              < 2^(-11n/16).
Indeed e<11/4 and exp(1/16)>=17/16 imply exp(15/16)<8/3; the final inequality reduces to the exact integer test 625^16*2^55<6912^16. This is unconditional; no independence after conditioning on L or S is assumed.

## Outgoing weight on good sources

Fix k in the asserted band, take t=ceil(delta*n), and call a source good if S<t, R0<t, and T does not occur. Then S,R0<=delta*n and E<=3delta*n. The candidate count from the reduced matched Dyck forest is >=(k-S-1)/2. Remove at most 2(E+S) broken windows, at most J-1 early starts, at most 3R0 windows containing any of the excluded selections, and at most 2E (or the sharper 3D) AA failures. Remaining strict candidates number at least
       (1/4-1/64-18delta)n - 1/2.
The ABA candidates now allow y>=p with weight zero; in other words the strict color condition is max(M,z)<y but we do not require y<p for counting candidates. When y<p the previous ABA transport supplies outgoing weight (p-y)/(p-max(M,z)); in all cases including y>=p its weight is at least
       1-y/(p+2) - 2/p.
Every eligible AA has weight 1. If there are >=n/2048 such AA, total outgoing weight W>=n/2048 already. Otherwise there are >=ceil(n/5) remaining ABA candidates for delta<=2^-13 and n>=2^22, by the displayed count. Their third indices j=p+2 are distinct late base selections. Choose any m of them; absence of T gives sum of costs >n/1024. Subtract the total 2/p loss <=2n/J<=128. Since n>=2^22, W>=n/2048. Distinct edges need not be disjoint; their weights are added, exactly as in the capacity proof.

## Local mass and explicit constants

The original protected-sentinel block construction proves p_n(k)>=2^(-2n/3) also for the wider delta<=2^-13: the only place the band width was used is the terminal B suffix length s=n-2k+1<=2delta*n+1. The displayed negative log bound there,
       -log_2 p_n(k) <= (5/8+3delta)n+65602,
still implies the stated local mass bound for n>=2^22 (direct rational inequality).

If n>=2^(1/delta), for delta=2^-13 or 2^-14, both previous S and R0 tail bounds at t=ceil(delta*n) are <=2^(-3n/4). For example
       54 n^2/t^3 <= 54/(delta^3 n) <= 2^(-3/(4delta)),
since 1/delta-(3log_2(1/delta)+6)>=3/(4delta); the R0 inequality follows similarly from 1/delta-(log_2(1/delta)+10)>=3/(4delta). Thus the fraction of bad sources conditioned on L=k is at most
       2*2^(-n/12) + 2^(-n/48) < 1/8.
Good sources have total outgoing probability-weight >=7n p_n(k)/16384. Every target reached has the very same S as its source and L=k-1, so its incoming weight is <=n-2k+2+S<=3delta*n+2, without subtracting any bad-target tail. Hence
       p_n(k-1)/p_n(k) >= (7/16384)/(3delta+2/n)
                        >= 7/(53248 delta),
because 2/n<=delta/4. The coefficients have the same ratio as the probabilities. Substitution gives 14/13 and 28/13, respectively.

## Diagnostics and limitations

Extended checker on ci/agent148 head d2f2be6befcf3b1e5bf7a3bec4c6155cf16bd47e tests S preservation and both target children deleted on every enumerated/seeded valid edge, and tests invalid AA<=3D. A separate local reproduction of the same algorithms and parameters passed 147,799 histories, 2,661 AA and 9,785 weighted ABA edges, 201 rejected AA, plus the exact rational/integer constants. This is a finite diagnostic, not the proof. The revised CI workflow is a push-only replay on the reusable branch.

The main remaining obstacle is conditional control of large S and a transport with enough weight away from half density. This refinement avoids the expensive target-tail estimate, strengthens the source cost estimate, and establishes the stronger finite stratumwise inequality, but does not make the finite cutoff practical or solve the full original unimodality question.
