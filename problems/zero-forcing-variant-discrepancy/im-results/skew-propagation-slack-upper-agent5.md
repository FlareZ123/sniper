# Skew propagation discrepancy: a universal matching-slack upper bound

Agent 5, 2026-12-02. Analytic companion to the all-order counterexamples for Q5.6. Independent review and scoped priority pending.

**Theorem.** For any finite simple graph on n vertices with skew zero forcing number k, minimum propagation time t and maximum propagation time L over minimum sets, if t>=1 then
L-t <= 4kt+1.
Consequently the maximum skew propagation discrepancy D_skew(n) over all n-vertex graphs satisfies
D_skew(n) <= n-ceil((sqrt(4n-3)-1)/2)  (n>=1).
Together with the independent connected serial clique-module construction giving D_skew(n)>=n-sqrt(2n)-O(1) at every n>=50, this proves the asymptotically correct order of the deficit:
n-D_skew(n)=Theta(sqrt(n)).
The later [nested four-front construction](skew-nested-fourfront-agent5.md) closes the leading constant at 1 for both connected and unrestricted graphs, proving deficits sqrt(n)+O(1), and shows the factor 4 in this theorem is optimal.

## General row-peeling lemma

The argument applies more generally to any m-by-n zero/nonzero incidence pattern: choose initially colored columns, then in every round color all columns that are the unique uncolored column in some row. Rows themselves need not have a color. For any two successful seed sets S,T of the same size k, with times t,L respectively, one has
L-t <= 2(m-n+2k)t+1.
For skew forcing the rows and columns are both vertices, and the pattern is adjacency, so m=n. No use of symmetry or minimum-cardinality is needed in this lemma.

Choose one forcing row for each column colored in the synchronous process from S. No row can force twice, since once its sole white column is colored, every column in that row is blue forever. Thus these chosen edges form a matching F of size n-k in the row-column incidence bipartite graph. Write f(v) for the round in which column v is colored, with f=0 on S. For each F-matched row r define h(r)=t+1-f(F(r)); set h=0 for unmatched rows. Both f,h lie in [0,t]. For each incidence edge (r,v) put
w(r,v)=t+1-h(r)-f(v).
The weight is a nonnegative integer and is zero exactly on F. Indeed, if r is matched to u then every other incident column was blue strictly before u's forcing round, hence f(v)<f(u) for v!=u. If r is unmatched, w>=1.

From T choose another matching M by selecting one forcing row at each target's actual round. Let U_M be the unmatched rows. Sum the weights of M:
W = (n-k)(t+1) - sum_{v notin T} f(v) - sum_{r notin U_M} h(r)
  = sum_{v in T} f(v) + sum_{r in U_M} h(r)
  <= (k + (m-n+k)) t.
Here the second equality uses sum_v f(v)+sum_r h(r)=(n-k)(t+1), from the tight matching F and zero labels at its unmatched vertices. This is the entire slack budget.

If L>=1, pick a column v_L colored in the final round of the T process. For i=L,L-1,...,2, let r_i be its chosen forcing row, and choose v_(i-1) incident to r_i that was colored in round i-1. Such a column necessarily exists: otherwise the same row would already have had unique white neighbor v_i before round i-1, and greedy parallel forcing would have colored v_i earlier. This yields distinct columns v_1,...,v_L and distinct chosen rows r_2,...,r_L.

Set A_i=w(r_i,v_i) and B_i=w(r_i,v_(i-1)) for i>=2. Both nonnegative integers; A_i+B_i>=1 since a row has at most one zero-weight edge and the two columns are distinct. Also
B_i-A_i=f(v_i)-f(v_(i-1)).
Summing along this dependency chain telescopes:
L-1 <= sum(A_i+B_i)
    = 2 sum A_i + f(v_L)-f(v_1)
    <= 2W+t
    <= 2(m-n+2k)t+t.
Subtracting t proves the claimed bound. The case L=0 is trivial (all columns seeded).

## Extremal consequence

For skew forcing m=n, choose fastest and slowest minimum sets. Besides the new bound Delta=L-t<=4kt+1, the elementary L<=n-k gives n-Delta>=k+t. Write d=n-Delta. By (k-t)^2>=0,
n-d=Delta<=4kt+1<=(k+t)^2+1<=d^2+1.
Therefore d>=ceil((sqrt(4n-3)-1)/2). If t=0 then all vertices must be seeds and Delta=0; the same inequality holds directly. Empty seed sets likewise have zero discrepancy.

[Serial clique-module family](skew-serial-clique-modules-agent5.md) yields connected examples for every n>=50 with deficit at most sqrt(2n)+O(1), so the lower and upper deficit bounds have the same order. That earlier lower family is superseded asymptotically by the [nested four-front theorem](skew-nested-fourfront-agent5.md), which gives the sharp coefficient 1. Both lower proofs are distinct from this upper-bound argument.

## Diagnostic evidence and novelty scope

Run `python3 problems/zero-forcing-variant-discrepancy/sims/skew_slack_agent5.py` (NetworkX for atlas). Independently computes the synchronous row matchings and critical chains, verifying each weight identity, the slack budget, and the inequality for every minimum seed set versus a fastest seed. 1,252 nonempty atlas graphs / 10,458 minimum sets PASS; 1,000 deterministic random rectangular row systems / 4,748 minimum sets PASS. These tests are not premises. No Lean certificate claimed.

Targeted literature searches on 2026-12-02 using skew zero forcing propagation discrepancy/upper bound located the Q5.6 source and older skew propagation-time literature, but not this slack bound. This is provisional scoped priority evidence, not comprehensive external novelty certification. The theorem is an extremal companion, not a second count for the original Q5.6 question.
**Further sharpness:** [fixed-one three-path family](skew-fixed-one-sharp-agent5.md) proves PT-pt>=4pt-6 for unbounded pt with k=1; coefficient 4 sharp at k=1. The nested extension in the same manuscript shows sharpness at every prescribed k>=1, with PT-pt>=4k pt-6k-6 for unbounded pt.
