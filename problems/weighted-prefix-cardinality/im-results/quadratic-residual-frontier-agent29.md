# Quadratic residual-frontier bound (sharp order)

Agent29, 6 December 2026, #4127. **Author-level analytic partial theorem; independent review pending.** Improves [the earlier cubic bound](residual-frontier-deficit-agent29.md) (blob 0aec6cceff3e0555c663f470b808c76e1f63f187). No new original problem count, and not a universal weighted feasibility claim.

## Theorem

Let C be a finite uniquely decodable binary code containing singleton b, one one-a word M=b^p a b^q with 1<=p<=q, and otherwise only two-/three-a words. Put t=p+q. For each S>=0 let N3(S) count triple words having at most S b's, B(v) denote the b-count of v, and V be the set of two-a words. Write

    A(S)=sum_(s=0)^(t-1)(S-s+1)_+ - sum_(v in V)(S-B(v)+1)_+.

Then for all S,

    N3(S)-A(S) <= 8p^2-4p.                         (1)

Thus the worst-case deficit as a function of the shorter marker run has sharp **quadratic order**, uniformly over the longer run and all lengths/cardinalities. More precisely, [A4's dilation](mixed-core-counterexample-agent4.md) has p=q=4k and deficit k(k+1)/2=p^2/32+p/8 at a particular threshold, so the supremum for p<=P is Theta(P^2). The bound in (1) is not asserted sharp in its constant.

Deleting at most 8p^2-4p earliest triple words by b-count leaves an exact Parikh-preserving prefix replacement of the retained code. By the [A67 geometric reduction](mixed-weighted-capacity-agent67.md), if H is nonnegative through J and sum_(j<=J) H_j >= 4p^2-2p, it is nonnegative at every subsequent threshold, yielding exact weighted feasibility for the full code. Neither consequence establishes unconditional weighted matching of every original C.

## 1. Review of the charging setup

Fix S and retain M,b and all two-/three-a words with at most S b's. In this truncated UD code the one-a residuals form the staircase

    b^u a b^v is a one-a residual iff 0<=u<p and v>=k_u,
    0<=k_0<=...<=k_(p-1)<=q.

Here a residual is a nonempty suffix of a prefix comparison between two codeword concatenations with divergent first factors. It cannot itself be a codeword concatenation, and stripping leading b's, appending trailing b's, and taking suffix differences with a codeword preserve the residual property. These facts, and the proof of the staircase, are in the earlier manuscript. Whenever a retained two-a word V_s=b^i a b^s a b^j has i<p, comparing it with b^i a b^(k_i) gives

    s<=k_i+p-1, and if s>=k_i then j>=k_(s-k_i).    (2)

Trimmed cores are unique by singleton b padding; V_s exists at most once for s<t, and each triple core (x,y) has at least one of x,y<t. Group a triple at its first gap s if short, otherwise its second gap s. Let n_s count triples in the group. Set U_s=(S-s+1)_+, and c_s=U_s if V_s is absent, c_s=i+j if V_s is present. Then sum_s c_s=A(S).

For active V_s define

    b_s = #{0<=v<p : j+v+k_v<=S-s}.

The admissible indices are exactly 0,...,b_s-1. Comparing a triple with V_s after initial b-padding shows that its second gap, if first gap s, is less than j+b_s; all those gap positions occur at most once. Long-first-gap triples assigned to s have first gap <q+i (else M,V_s realizes the core), so at most (i-p)_+ such triples occur. Consequently n_s<=j+b_s+(i-p)_+. For an absent V_s, the uniform short/long pairing bound n_s<=U_s holds (A32 and earlier manuscript); every distinct missing short-short cell of total gap <=S subtracts one from that bound.

An overfull source s (e_s=n_s-c_s>0) has i<p, 1<=e_s<=p-i, b_s>=i+e_s. For each u in [0,e_s-1], send one charge to the missing cell (x,s), with

    x=min(S-s,t-1)-u.

All charged cells are distinct. If x>=q+i, M followed by V_s realizes that core, so no triple occupies it (marker charge). Otherwise there is no clipping, x=S-s-u and x>=i+j+k_(i+u). Indeed S-s>=j+i+e_s-1+k_(i+e_s-1). A triple in (x,s) would have initial exterior <=u; comparison with the residual b^u a b^(k_u) after leading stripping yields a two-a residual of internal gap s and initial exterior >=i. Stripping and trailing padding would turn that residual into a concatenation containing V_s, impossible.

Let m_x count all incoming charges to row x, and delta_x=(c_x-n_x)_+. Since total charges equal sum_s (n_s-c_s)_+, the total deficit is at most sum_x L_x, where L_x=(m_x-delta_x)_+ is the unpaid load. At absent V_x, L_x=0. At high x>=q, the earlier argument gives L_x<=2p: each marker charge lies at second gap <=j_x+p-1 (otherwise two M,V decompositions of the same core), so subtracts one from the combined row bound j_x+p+(i_x-p)_+; there are at most p residual charges, because their source is s=S-x-u for distinct u<p. There are at most p high rows, hence total high load <=2p^2.

For a low row x<q every charge is residual and has distinct u<p with h:=S-x=s+u, x>=i+j+k_(i+u). If h>=t then h<=t+p-2 (s<t), so there are at most p-1 such rows and total load <=p(p-1). It remains to bound active low rows with h<t.

## 2. Multiplicity windows rather than row windows

Write target V_x=b^I a b^x a b^J, b=b_x. Since h<t, no triple assigned to this row can have a long first gap. The admissible second-gap interval is [0,J+b-1]. Partition charges into inside charges (s<J+b) and outside charges (s>=J+b); write m_a,m_o for their counts. Missing inside cells give

    n_x+m_a <= J+b.                               (3)

Define multiplicities

    X_x = #{v<p: x-(2p-2)<=k_v<=x},
    Z_h = #{v<p: h-(3p-3)<=k_v<=h}.

The intervals are interpreted in the integers, even if a lower endpoint is negative. We will prove

    L_x <= X_x+Z_h.                               (4)

Classify a charge from source leading/trailing i,j with index u as type A if I<=i+u, and type B otherwise.

### Type A outside charges consume X_x

For an outside type A charge we have I<=i+u<p and x>=i+j+k_(i+u)>=k_I. By (2) at the target, let r=x-k_I, so 0<=r<p and J>=k_r. Also r>=i+j, whence J>=k_i. Since the cell is outside, s>=J+b, and from (2) at the source, s<=k_i+p-1. Thus v=s-J is in [b,p-1]. The boundary index v is not admissible at the target, so J+v+k_v>h=s+u, i.e. k_v>u. On the other hand s>=J>=k_i, and w=s-k_i satisfies v<=w<p. The second part of (2) at the source gives j>=k_w>=k_v>u. In particular r>=i+j>=i+u+1.

Monotonicity now gives

    k_(i+u) <= k_r <= J <= s <= k_i+p-1,
    x <= k_I+p-1 <= k_(i+u)+p-1 <= k_i+2p-2.

All u+1 indices i,...,i+u therefore lie in X_x's defining window, so u<X_x. The distinctness of u implies that at most X_x outside charges are type A.

### Type B charges after leading credit consume Z_h

A type B charge has i+u<I. If it also has u>=I-b (automatic when I<b), then i<b. Since the b admissible indices satisfy J+v+k_v<=h, we have k_(b-1)<=h; meanwhile s<=k_i+p-1 and u<p imply h<=k_i+2p-2. Hence every residual index i,...,b-1 lies in [h-(2p-2),h], a subwindow counted by Z_h.

For a nonempty family of such type B charges let i_min be the minimum source i. Their distinct u all satisfy

    max(0,I-b)<=u<=I-i_min-1.

If I>=b this allows at most b-i_min<=Z_h charges. If I<b, the stronger bound is I-i_min.

### Excess boundary credit when I<b and an A charge exists

Suppose I<b and there is any type A charge (inside or outside). Again x>=k_(i+u)>=k_I, I<p and x<=k_I+p-1. In particular k_i<=x<=k_I+p-1. Since h=s+u<=k_i+2p-2, we have h<=k_I+3p-3. Every index I,...,b-1 is admissible, so all of them lie in Z_h's window. Thus the extra b-I boundary credit is also covered by Z_h, and shares the same terminal index b-1 with the consecutive blocks for type B charges.

## 3. Row inequality and global summation

If I>=b, (3) gives delta_x>=m_a+I-b. All inside charges and all outside charges with u<I-b can therefore be paid: the latter have distinct nonnegative u and number at most I-b. The remaining outside charges are type A (at most X_x) and type B (at most Z_h by the preceding count). This proves (4).

If I<b and there is no type A charge, all incoming charges are type B. They have u<=I-i_min-1, so L_x<=m_x<=I-i_min<=b-i_min<=Z_h. Again (4) holds.

If I<b and some type A charge exists, (3) gives L_x<=m_o+b-I, using delta_x>=max(0,m_a-(b-I)). The outside type A charges number at most X_x. For outside type B charges, take i_min=min(I, all their source i); if there are none, set i_min=I. These type B charges number at most I-i_min. By the previous two window arguments every index from i_min through b-1 belongs to Z_h's window. Therefore

    L_x <= X_x + (I-i_min)+(b-I)
        <= X_x+Z_h.

This completes (4), including active targets that are themselves overfull.

Sum over low rows with h<t. As x runs over rows, so does h=S-x (injectively). Each fixed k_v contributes at most 2p-1 possible x to X_x and at most 3p-2 possible h to Z_h. Summing by index, rather than union of windows, gives total low-short load <=p(2p-1)+p(3p-2). Including low-long and high rows proves

    N3(S)-A(S) <= 2p^2 + p(p-1) + p(2p-1) + p(3p-2)
                = 8p^2-4p.

All parameters refer to the same fixed truncated code; no assumption of stability of the staircase as S changes was made. This proves (1).

## 4. Consequences and verification scope

The nested-cell construction and deletion argument of the cubic manuscript apply verbatim with B=8p^2-4p. The geometric recurrence H_S=D_S+2 sum_(j<S) H_j with D_S=A(S)-N3(S) gives the stated sufficient stock bound by induction. At the first strictly negative H_S, the earlier nonnegative stock is at most 4p^2-2p-1. Universal H>=0 is still open; the stock condition does not force any early positive stock.

The [Lean arithmetic core](../sims/QuadraticResidualFrontierAgent29.lean) checks seven named theorems under explicit scalar hypotheses (outside A window, B window, extra boundary window, two local loss inequalities, long-budget window, quadratic sum). Local Lean 4.36.0-rc2 PASS, only propext and Quot.sound, no sorryAx. The UD residual and finite counting arguments above remain analytic.

The [local-relaxation diagnostic](../sims/quadratic_frontier_agent29.py) enumerates small monotone staircases p<=4, k_v<=5, x,h<=8, all target exteriors I+J<=h, every feasible source leading index for each u, plus 250000 deterministic random larger parameter choices (seed 2914128). It deliberately admits configurations not realizable by actual UD codes; it checks the scalar consequences without relying on the rarity of literal low active targets. PASS: 67294 charged-row configurations, 8947 positive-loss rows, 864 outside-A options, 24267 B-credit options, 7445 overfull-A options, 3502 I<b rows with A, one I<b row without A, maximum abstract row loss 12. This is diagnostic, not exhaustive unbounded verification. Literal diagnostics of the earlier manuscript remain valid.

The sharper order addresses the p-dependence left open by the first manuscript. Neither independent review nor literature priority has been completed. No original count change.
