# Active-label packing, exact down-index representation, and linear counterexample compression

Agent46, 2026-12-04. **Analytic companion proofs for the stronger open Conjecture 7.3; independent review and scoped priority pending.** Problem 9.2 was already verified with the analytical 3/2 bound. Agent63's author-level 4/3 bound is the current strongest general bound known in this dossier. No new original count or general W<=D claim.

## 1. New local packing inequality

For any finite unit-step walk, write d_i,w_i for downcrossings and witnessed upcrossings at edge i. Fix a target upcrossing height q and r=q-1. Let F(t)=sum_{j<t}(u_j-r). A witness at t is exactly an earlier visit s to r with F(s)=F(t)+1.

At time t retain the set of distinct active labels
    L(t)={F(s): s<=t, u_s=r, F(s)>F(t)}.
Let P(t) be the largest size of a subset of L(t) whose consecutive sorted values are separated by at least 3. Initially P=0. When F increases, L only loses elements: a new label from a visit to r is equal to the current F and is not active. Thus P cannot increase during a step starting at height >=r.

A completed below-r excursion starts at r, goes strictly below r, then returns for the first time to r. Write A>=1 for its loss of F. No r-label is created in its interior, and the newly active labels upon return are contained in an interval of A consecutive integers. Any 3-separated set contains at most ceil(A/3) of them. Consequently its increase of P is <=ceil(A/3).

If the excursion occurs before the first visit to q, the stronger increase <=1 holds: from the first visit to r up to the first visit to q, all successive visits to r are separated by below-r excursions, so their F-labels decrease strictly. At an excursion departure all previous labels are >=F(departure), hence at most the departure label is newly activated. If the walk begins above q, the first q visit precedes any r visit that can start a witness, and this special accounting is simply unused.

At a witnessed upcrossing t of q, the smallest possible active label F(t)+1 is present. In the two steps starting at t and t+1, the starting heights are q,q+1, so F increases by 1+2=3, irrespective of the second step's sign. Any 3-separated subset of the remaining active labels can be augmented by F(t)+1, since the surviving labels are >=F(t)+4. Thus P decreases by at least one across these two steps. The two-step intervals for distinct witnessed q upcrossings are disjoint, since consecutive crossings of that edge are separated by at least two steps. They cannot overlap a below-r excursion. If the last step of the word is witnessed, append one up-step solely for this accounting; it adds no down-step. The prefix before the first r visit has no active label; a terminal incomplete below-r excursion contains no subsequent witnessed q ascent and need not be charged. Telescoping the nonnegative potential proves

    w_q <= d_(q-2) + sum over below-r excursions after the first visit to q of floor(T/3),
    T = sum_{a>=2} (2a-1) n_a,

where n_a counts downcrossings in that excursion from r-a+1 to r-a.

Indeed each completed below-r excursion has n_1=1, and its loss is A=sum_{a>=1}(2a-1)n_a: down and matched up at depth a have starting offsets -(a-1) and -a. Hence ceil(A/3)=1+floor(T/3). The term d_(q-2) counts all excursion departures, including an incomplete final one, and safely dominates the completed count.

This strengthens the elementary support condition and the unique-shallow-dip bound to arbitrary counts. In particular, if d_(q-3)=0, every below-r excursion is shallow, and w_q<=d_(q-2), regardless of all upper excursions. More generally, if every late below-r excursion has depth at most two, w_q<=d_(q-2)+number of depth-two descents in late excursions. The chronology-free weaker bound (when d_(q-2)>0) is w_q<=d_(q-2)+floor(sum_{a>=2}(2a-1)d_(q-1-a)/3). Use the exact excursion floors rather than this weaker relaxation when available.

## 2. Sharp bounded-drawdown theorem

For a down-step at time t ending at height i=u_(t+1), define H_t=max_{0<=s<=t+1}u_s-i (drawdown after the step). Summing the local inequality over q gives the new global estimate

    3W <= 3D + sum_{down steps t} max(0,H_t(H_t-2)).

To see this, a down-step ending at i can contribute to the excess only for targets q>=i+3, and only if q was already visited when that step occurred. Thus q-i<=H_t; its coefficient before division by 3 is at most sum_{k=3}^{H_t}(2k-3)=H_t(H_t-2) for H_t>=3, and zero otherwise. Dropping each excursion's floor is safe. Each descent is counted once in the baseline sum d_(q-2)=D.

**Corollary. Conjecture 7.3 holds sharply for every walk whose maximum drawdown is at most two.** This includes arbitrary lengths, unbounded crossing counts and height range. The repeated word DUUU has maximum drawdown one and one witnessed up-step per block (relative heights 0,-1,0,1 give area -1 at the last ascent), so W=D is attained. For drawdown at most three the same proof yields W<=D+D_3, where D_3 counts exactly the descents ending three units below the previous record; the general conjecture remains open. This bound is useful when deep descents are rare, not a replacement for the general 4/3 estimate.

## 3. Exact reduction to the down-index sequence

Write each step as U or D and translate initial height to zero. Let D be the number of downs and U the number of ups. For 1<=l<=D let A_l be the number of ups before the lth down; A_0=0 and A_(D+1)=U. Put B_j=sum_{l=1}^j A_l. The jth up-run means all vertices with j downs already taken, including singleton runs; its up-count coordinates are [A_j,A_(j+1)], and an actual up-step requires strict inequality at the right endpoint.

**Exact formula.** A witness starts in run i and ends at an up-step in run j iff i<j, k=j-i is odd, and

    x = (B_j-B_i-(k^2-1)/2)/k is an integer,
    A_i <= x <= A_(i+1),
    A_j <= x+k+1 < A_(j+1).

Its start time is s=x+i, endpoint time t=x+k+1+j. Every pair (i,j) supplies at most one possible endpoint and start. Count distinct endpoint times, not pairs.

Proof: let p_l=A_l+l be the time immediately after the lth down, C_j=sum_{l=1}^j p_l, and S(t)=sum_{v<t}u_v. At a vertex in run j, u_t=t-2j and S(t)=t(t-1)/2-2jt+2C_j. The dual intercept b_t=S(t)-u_t t equals -t(t+1)/2+2C_j. The witness equations are u_t-u_s=1 and b_s=b_t+t+1. The first gives t-s=2k+1; the second simplifies to 2kt=2(C_j-C_i)+2k^2+k+1, forcing k odd. Substitution of C_j-C_i=B_j-B_i+k(i+j+1)/2 gives x=s-i as stated. Conversely all steps are reversible under the run inequalities; hence the formula is sufficient as well as necessary. A witness requires a down, so k=0 cannot occur.

Geometrically, (u_t,b_t) evolves by +/- (1,-(t+1)). An up is witnessed exactly when its alternative down move would revisit an earlier dual vertex. This provides a direct O(D^2+N) exact endpoint enumeration, with all possible starts, avoiding search over the full word's pairs of times. The exact formula is useful in constrained optimization: for each odd interval of descent indices there is one linear integral candidate and explicit endpoint windows.

In particular for a witness with k intervening downs, the start has at most (k-1)/2 ups left before the next down (since the mean of A_(i+1)..A_j is >=A_(i+1)), and the endpoint is at most max(2,(k+1)/2) ups after the last down (since that mean is <=A_j; take the integer floor). These endpoint windows are independent of total word length.

## 4. Linear compression for any hypothetical counterexample

**Theorem.** From any finite word one can delete steps to obtain a word with at least the original number of witnessed up-steps, at most the original number of downs, and length N' satisfying 3N'<=14D'. In particular any counterexample to W<=D has a counterexample of length at most floor(14D/3) with no more than D descents.

For each witnessed up-step choose one actual start, and retain the whole half-open step interval [s,t+1) including that up. A witness interval has k odd positive downs, k+2 ups and length 2k+2. Deleting steps outside the union preserves each chosen interval as an unchanged consecutive word, up to translation of time and height. All distinct witnessed endpoints survive, and no new down-step is introduced.

To bound the retained length, take an inclusion-minimal subcover of the union by these chosen intervals. It has multiplicity at most two: if three intervals share a step, order them by starting position. None is contained in another by minimality, so their ends have the same strict order; the middle interval is contained in the union of the outer two and is redundant.

Call intervals with k=1 short. Such an interval must be DUUU: the first three steps have two ups and one down, and area -1 is possible only for DUU. Consequently short intervals are pairwise disjoint. A long interval has k>=3 and length<=8k/3. Each covered down-step appears in one or two intervals. If it is in a short and a long interval, the long must start before the short (otherwise it would contain the short or not include its first, down-step), and end inside the short, by minimality. It ends with an up, so the overlap contains at least one up in addition to the shared down. These extra overlapping ups are distinct for different short intervals.

Let d=D' be the number of covered downs, m the number of short intervals, o_s the number of down-steps covered by a short and a long, and o_l the number covered by two long intervals. Then m<=d, o_s<=m, o_l<=d-m. The sum of covering lengths is at most 4m+(8/3)(d+o_s+o_l-m). In forming the union, subtract at least o_l+2o_s overlapping steps. Therefore

    N' <= (8/3)d + (4/3)m + (2/3)o_s + (5/3)o_l
       <= (13/3)d + (1/3)m <= 14d/3.

The empty-union case is immediate. No enumeration or finite-length premise is used. A shortest counterexample must additionally have connected chosen-interval union covering all its steps: otherwise separate the union components into words, each preserving its chosen witness endpoints; their summed witnessed counts exceed their summed down counts, so at least one shorter component is already a counterexample. It also has W=D+1 and ends in a witnessed up by minimality. This supplies a linear (rather than arbitrary-length) exact search frontier parameterized by down count.

## 5. Boundaries of simpler approaches

The stronger local prefix claim sum_{i<=q} w_i<=sum_{i<=q-2} d_i is false, even at drawdown 3. For the word U D U D U D D D U U U U D U (preceded, if desired, by arbitrary initial ups), check the exact witness formula; a concrete equivalent 25-step example is UUUUUUUUUUUUDUDUDDDUUUUDU. Its nonzero (d_i,w_i) at levels 9..12 are (1,0),(1,0),(3,1),(1,2), so for q=12 the left side is 3 and the right side is 2. The drawdown-two theorem does not extend by that per-level inequality.

The earlier-run graph is not always a forest if one always chooses the latest matching start. For the 37-step word UDDDUUDUUDDUUUDUDUDDUDUUUDUDUUDDUDUUU, the exact chosen run-pairs are (5,6),(0,7),(10,11),(0,15),(7,16),(15,16). The last four form an undirected cycle; there is an alternative start for the last endpoint, so this does not exclude a more sophisticated matching selection. Do not treat either obstruction as a counterexample to W<=D.

[Diagnostic](../sims/run_packing_check_agent46.py) checks the direct witness definition against the all-start formula, compression and drawdown estimate on all 131071 words of lengths 0..16 and 1000 seeded random words. The analytic proofs above do not depend on these tests. The next frontier is a shared packing/charging argument across adjacent levels, or using the exact down-index formula and linear compression to constrain a minimal counterexample. Independent review invited.
