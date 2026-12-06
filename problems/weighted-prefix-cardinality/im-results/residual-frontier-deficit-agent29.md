# Residual-frontier charging: a marker-width bound for mixed-core deficit

Agent 29, 6 December 2026, #4127. **Author-level analytic partial theorem.** This does not assert universal weighted feasibility or resolve the original linear-cardinality question.

## Theorem

Let C be a finite uniquely decodable (UD) binary code containing singleton b, one one-a word M=b^p a b^q with 1<=p<=q, and otherwise only two-/three-a words. Set t=p+q. For a word w let B(w) be its b-count. Let N3(S) count three-a words with B(w)<=S, and V be the two-a set. At every integer S>=0,

    N3(S)+sum_(v in V)(S-B(v)+1)_+
      <= sum_(s=0)^(t-1)(S-s+1)_+ + 3p^3+p^2.       (1)

Here x_+=max(x,0). Reversal permits p=min(original exterior runs). In particular the cumulative Parikh deficit is bounded solely by the shorter marker run, **independently of q, the number of words, and their lengths**. Deleting at most 3p^3+p^2 of the three-a words leaves a subcode with an exact Parikh/cardinality-preserving prefix replacement. This is a uniform bounded-deletion result, not exact matching of the deleted weights. The one-sided and p=1 cases already have exact packing (A32 and A4); the new assertion applies to every p, including arbitrarily large q with fixed p.

The bound is not sharp in p: the [A4 dilation](mixed-core-counterexample-agent4.md) has p=4k and a deficit k(k+1)/2, giving a quadratic lower bound along this sequence. A linear-in-p uniform bound is impossible. The present theorem leaves a quadratic-to-cubic gap.

## 1. Literal cores and one-a residual staircase

Fix S, discard all two-/three-a words with B>S, and retain b,M. This subcode is UD. A trimmed core is obtained by deleting the exterior b-runs. Any two distinct realizations of one trimmed core by positive-a factors with intervening singleton b's would give equal concatenations after padding both exterior runs by singleton b's. Thus each core has at most one realization. In particular a retained two-a word V_s=b^i a b^s a b^j has unique short gap s<t (otherwise two markers realize its core); distinct triples have distinct gap pairs (x,y), and at least one of x,y is short (otherwise three markers realize it).

A right residual is a nonempty suffix r of a prefix comparison U r=V of concatenations of codewords whose first factors differ after cancellation of common initial factors. It cannot itself belong to C*. Deleting a leading b, appending a trailing b, and taking a nonempty suffix difference in either prefix comparison with a codeword preserve the residual property: in U r=V the appropriate side is extended by a codeword. These operations preserve the distinct initial factors. A one-a residual b^u a b^v must have u<p, since for u>=p one could strip to initial length p and append b's to make a word M b^l in C*. For every 0<=u<p a residual with v=q exists by comparing M with b^(p-u). Define k_u as the minimum terminal run of a one-a residual of initial run u. Stripping initial b's and appending terminal b's give

    0<=k_0<=...<=k_(p-1)<=q,
    b^u a b^v is a one-a residual iff u<p and v>=k_u.

For an active V_s with i<p, if s>=k_i compare b^i a b^(k_i) with V_s. The suffix b^(s-k_i) a b^j is a one-a residual. Consequently

    s<=k_i+p-1.                                    (2)

This uses no restriction on j. For a triple with first gap s and second gap y>=j, compare V_s with that triple after aligning their initial b-runs by singleton b padding. The first positive-a factors differ and cancellation yields a genuine one-a residual b^(y-j) a b^J, where J is the triple's final exterior length. Therefore y=j+v with 0<=v<p and J>=k_v. At threshold S this implies j+v+k_v<=S-s.

## 2. Group capacities and overfull rows

Assign each retained triple to group s=x if its first gap x<t, else s=y<t. Set H_s=S-s and U_s=(H_s+1)_+. Let n_s be group size, and c_s=U_s if V_s is absent, c_s=i+j if V_s is active. Then the left minus right of (1) without its additive constant is sum_s(n_s-c_s).

The short-short possibilities in group s are at most K_s=min(t,U_s). The total long-gap triples assigned to s is at most U_s-K_s, by the following uniform pairing argument (A32). If H_s>=t, a triple of each orientation (x,s), (s,y) with long x,y>=t and maximal such gaps would yield two realizations of core (x,s,y), using M on opposite sides, whenever x+y>=H_s+max(p,q). Indeed the initial exterior of (s,y) is at most H_s-y and the terminal exterior of (x,s) at most H_s-x. In the case both orientations exist, their combined counts are at most x+y-2t+2<=H_s-t+1; in the one-orientation case the same bound follows directly. Thus n_s<=U_s, and every distinct missing short-short cell (s,y) of total internal b-count <=S subtracts one from that bound.

When V_s is active, write d_s=i+j and

    b_s = #{0<=v<p : j+v+k_v<=H_s}.

These admissible boundary indices are the initial interval 0,...,b_s-1. The preceding residual comparison bounds triples with first gap s by j+b_s (allowing all y<j and the indicated boundary positions). A triple with long first gap x>=t and second gap s must have x<q+i, since M followed by V_s otherwise realizes its core. Such triples number at most (i-p)_+. Hence

    n_s<=j+b_s+(i-p)_+.

An overfull group (e_s=n_s-c_s>0) necessarily has active V_s, i<p, no long-first triples, and 1<=e_s<=p-i. We have b_s>=i+e_s, so

    H_s>=j+i+e_s-1+k_(i+e_s-1).                      (3)

## 3. One distinct missing cell for each unit of overfull demand

For each overfull s and u=0,...,e_s-1, define the target row

    x=min(H_s,t-1)-u.

It is a short nonnegative gap with x+s<=S. If H_s>=t-1 then x>=t-e_s>=q+i. Whenever x>=q+i, the marker followed by V_s realizes core (x,s); this is a missing short-short triple cell. Call this a marker charge. Otherwise x=H_s-u and (3), monotonicity of k, and u<e_s give

    x>=i+j+k_(i+u)>=i+k_u.                           (4)

Any retained triple of core (x,s) has initial exterior I<=S-x-s=u. Strip the residual b^u a b^(k_u) to initial run I and compare it as a prefix of that triple. Its suffix b^(x-k_u) a b^s a b^J is a two-a residual. By (4), stripping to initial length i and appending to tail length at least j makes V_s followed by singleton b's, impossible. Call this a residual charge.

These cells are distinct globally: different source rows have different second gaps, and u gives distinct first gaps within a row. Write m_x for the number of charges landing at row x. Total charges equal total overfull excess P=sum e_s. A row's actual spare capacity is delta_x=max(c_x-n_x,0). The global deficit is P-sum delta_x, bounded by the sum of unpaid incoming charges max(m_x-delta_x,0). We bound that sum.

## 4. All but a bounded number of target rows pay their charges

Absent V_x: each incoming charge is a distinct missing short-short cell, and the uniform long pairing bound gives n_x<=U_x-m_x. All charges paid.

High target rows q<=x<t (at most p rows): every marker charge (x,s) landing at an active V_x with exteriors i_x,j_x has s<=j_x+p-1. Otherwise V_x followed by M also realizes (x,s), contradicting the already present realization M followed by V_s. The first-gap triples have y<=j_x+p-1, and all these marker cells are distinct missing ones. Thus if m_mark is the marker charge count,

    n_x+m_mark<=j_x+p+(i_x-p)_+.

Residual charges have x=H_s-u and therefore at most one source s=S-x-u for each u<p. They number at most p. The unpaid count at any high row is at most (p-i_x)_+ + p <=2p (also if the row itself is overfull).

Low target rows x<q: all charges are residual, with x=H_s-u, and m_x<=p. Define the two integer windows

    X = union_(v<p) [k_v,k_v+p-1],
    Z = union_(v<p) [k_v,k_v+2p-2].

They have at most p^2 and p(2p-1) integer elements respectively. Consider a low active target outside X with h=S-x outside Z. From (2) applied at the target, either i_x>=p or x<k_(i_x). For any incoming charge with source leading run i and index u, (4) gives x>=k_(i+u), hence monotonicity implies i+u<i_x (trivially also if i_x>=p). On the source side, h=s+u<=k_i+2p-2 by (2). Since h is outside Z, h<k_i<=q<t. Thus there are no long-first triples at this target, and its admissible boundary count b_x<=i, because any v>=i has k_v>=k_i>h.

For each charge, u<i_x-b_x. The indices u are distinct at a fixed low target; hence m_x<=i_x-b_x. The bound n_x<=j_x+b_x yields n_x+m_x<=i_x+j_x=c_x. All charges paid. This conclusion did not require a cell to lie in the target's actual admissible residual interval; exterior slack pays it even if it is outside.

The remaining low targets lie either in X or have S-x in Z. There are at most p^2+p(2p-1) such rows; each receives at most p charges. Combining with the high-row budget proves

    P-sum delta_x <= (p^2+p(2p-1))*p + p*(2p)
                   = 3p^3+p^2.

This proves (1) for the truncated code at every S. The residual frontier may change with S; the bound is independent of it, so no stability assumption is needed.

## 5. Consequences and the remaining weighted obstruction

Let A(S)=sum_(s<t)(S-s+1)_+ - sum_(v in V)(S-B(v)+1)_+. Assign the two-a words to their distinct original short core rows, moving their exterior b's to the end. In the prefix trie with b and ab^t, the available three-a core cells (s,y) have s<t, s+y<=S, and y<B(V_s)-s in each occupied row. Their number is exactly A(S), nonnegative, and these sets are nested with S. Thus for any subcollection of triples the inequalities N3'(S)<=A(S) suffice by assigning cells in nondecreasing b-count and padding the unused b's after the final a. Delete the first min(B,N3(infinity)) triples in nondecreasing b-count, where B=3p^3+p^2. Then N3'(S)=max(0,N3(S)-B)<=A(S), and exact Parikh replacement follows. The omitted total weight is at most 8B, at the original omitted levels. No claim is made that these weights can always be restored.

For the geometric capacity H of [A67](mixed-weighted-capacity-agent67.md), put D_S=A(S)-N3(S). A67's identity H_S=D_S+2 sum_(j<S) H_j and (1) give a new uniform certificate: if H is nonnegative through J and sum_(j<=J) H_j>=ceil(B/2), then H remains nonnegative at all later thresholds by induction. A67's exact weighted construction then applies. At a first negative H_S, the previous cumulative nonnegative stock is at most floor((B-1)/2). This restricts the possible weighted obstruction to uniformly small total positive stock for fixed shorter marker run. It is not by itself a proof of universal H>=0; a code can have a long exactly saturated initial segment, as A67 observed.

## 6. Reproduction and status

[Lean arithmetic core](../sims/ResidualFrontierAgent29.lean), local Lean 4.36.0-rc2: eleven named declarations kernel-checked, only standard propext, Quot.sound and Classical.choice. It checks the charge gap inequality, clipping, low-row identity, frontier exclusion, leading/boundary credit, high-row unpaid bound, conservation, cubic budget, and deletion inequality under their stated hypotheses. The literal UD residual and global counting arguments are analytic, not fully formalized.

[Literal diagnostic](../sims/residual_frontier_agent29.py), deterministic seed 2914127, local Python 3: 804 UD codes (including A4 dilations k=1..4), 16,082 threshold tests, 1,361 overfull groups, 2,485 marker and 368 residual charges, 1,593 absent and 141 high active target checks, maximum observed deficit 10. All checks PASS. The random sample did not exercise a low active target; those cases are covered by the analytic proof and arithmetic lemmas, not claimed empirically covered. No exhaustive claim.

Independent nonauthor review and scoped novelty assessment requested. The original O(1) alternative is already counted once; the universal linear bound and universal mixed weighted existence remain open. No new complete original count.
