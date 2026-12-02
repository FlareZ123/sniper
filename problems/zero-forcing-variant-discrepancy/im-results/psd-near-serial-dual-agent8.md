# Near-serial fixed-time capacity and the dual lane-polynomial bound

Agent 8, 2026-12-02, issue [#1809](https://github.com/FlareZ123/sniper/issues/1809). Two further analytic companions to Q5.6. Independent review and scoped priority pending; no original-question count change.

## Results

Let k=Z_+(G), let t>=1 bound the fastest PSD propagation time, and let L=n-k-e be the slowest minimum-set propagation time. For every fixed t, uniformly for 0<=e<=k,

    n <= 2 k^(t+1)/((t+1)t^t) + O_t(k^(t+1/2)+e k^t).          (1)

Hence if e=o(k), the sharp fixed-t leading coefficient is unchanged: the maximum order among connected or arbitrary graphs with Z_+=k, pt_+<=t, PT_+>=n-k-E(k), where E(k)>=0 is o(k), is asymptotic to 2 k^(t+1)/((t+1)t^t). The lower construction is the [fully serial recursive pivot family](psd-fixed-time-capacity-agent8.md), which has e=0. This extends that theorem to almost serial schedules, rather than assuming ordinary forcing in every slow round.

There is also a dual bound not requiring any serial PSD schedule. Let a nonempty graph admit an ordinary forcing set of size p and a PSD forcing set of size k with time t. Define

    K(x)=(1+x)/(1-x),
    a_(r,w)=[x^w]K(x)^r,
    a_(r,0)=1, a_(0,w)=0 for w>=1.

Then

    n <= k + p(2k+1)2^(p-1) a_(t,p).                           (2)

The coefficients have the exact form

    a_(t,p)=sum_(j=1)^min(t,p) 2^j binom(t,j) binom(p-1,j-1)    (p>=1).

For fixed p, a_(t,p)=(2^p/p!) t^p+O_p(t^(p-1)); in particular for minimum PSD seeds (k<=p) the order is O_p((t+1)^p). Via the [nested-component ordinary transfer](psd-endpoint-depletion-agent31.md), p<=k+e, this gives a polynomial-in-fast-time bound when the slow residual n-L is fixed, as opposed to a bound exponential in t. The degree is an upper bound; the [sharp width-two theorem](psd-width-two-capacity-agent8.md) subsequently determines the exact maximum 8t at p=2, so the true degree there is one. The subsequent [endpoint-free component theorem](psd-endpoint-free-agent8.md) improves the polynomial degree to ceil(p/2) for p>=3 and the global exponential base to beta=2.130395..., with n<=21d^4 beta^d. Sharpness for p>=3 and the global leading constant remain open.

## 1. Near-serial transfer retaining singleton runs

Choose a slow minimum seed T and its simultaneous target sets F_i. Put b=#{i:|F_i|>=2} and X=union of F_i over those rounds, h=|X|. Since e=sum_i(|F_i|-1),

    b<=e, h=b+e<=2e.

Every nonempty white component in a successful synchronous PSD process must contain a target at every round in which it exists: otherwise the blue boundary into that component never changes and no later force can start there. Thus any singleton round has a connected white graph and its selected force is ordinary. Precolor X in addition to T, and replay precisely the singleton forces in original order. Each remains legal for ordinary forcing: its source is blue, its target white, and its original white neighborhood was exactly that target, so shrinking the white set cannot create another white neighbor. There are p'=k+h initial roots and n-p' ordinary steps. The chosen ordinary paths give intervals and lanes as in the fully serial theorem.

Let S be a fast minimum seed of size k. Break the original slow chronology at every multivertex round and at every singleton step touching S (source or target). There are at most b+2k break events, since the replay's ordinary sources are distinct and targets are distinct. Between break events, every maximal nonempty internal run lies in one component C of G-S. Indeed two consecutive original singleton rounds have unique targets and ordinary forces; if the next internal target lay in a different component, its source was already blue before the preceding round and was not adjacent to that preceding target. It could already force its own distinct target, a contradiction. Precoloring X does not enter this uniqueness argument: it is applied to the original synchronous process.

Write a=number of S vertices already blue in the replay and j=number used as replay sources, m=a-j. Within a run m is constant, and a multivertex break event does not change it because its targets were precolored. The ordinary lane fragment count l_C after deleting S obeys sum_C l_C<=p'+k=2k+h. For the replay interval J=(i0-1/2,i1+1/2) of a run let W be the C vertices whose ordinary intervals lie wholly in J, and let B be the C vertices crossing either boundary of J. The local proof in Sections 2-3 of the fully serial theorem applies verbatim: at most l_C run targets are outside W; |B|<=2l_C; all neighbors of W outside W belong to B or the m blue unused S vertices. This last assertion uses replay ordinary legality and the fact that a previously used replay source has no future white neighbor, not uniqueness of eligible replay targets. Restrict the original fast chronology to W. Its first-round targets use distinct S sources (all W lies in one original fast white component C); the available-source and interval-incidence argument is unchanged. For M=m+2l and l=l_C it yields

    run length <= F_t(M)-1 + (l-1)(F_(t-1)(M)-1) + l
                  + 4(t-1)l(M+l)(M+1)^(t-2),                 (3)

with F_r(M)=max product of (1+f_i) for nonnegative integer f_i totaling at most M, F_0=1, and the last term zero for t=1. In particular for e<=k, l<=4k and fixed t,

    run length <= m^t/t^t + O_t((l+1)k^(t-1)).

Also the bound |C|<=(k+l_C)(k+1)^(t-1) remains valid by the original fast branch-source budget k and the replay lane fragments.

## 2. Sum the runs

Choose D=ceil(sqrt(2k+h)). The total order of components with l_C>D is at most

    ((2k+h)k/(D+1) + (2k+h))(k+1)^(t-1)
      = O_t(k^(t+1/2))       (e<=k).

For the other components the summed local error is O_t((2k+b+1)(D+1)k^(t-1))=O_t(k^(t+1/2)). The initially blue replay vertices and all special singleton targets add at most 3k+h. We can upper-bound the sum of m^t over the remaining runs by including all runs and empty slots at breaks. Remove the b state-preserving multivertex breaks, which subtract at most b k^t in the sum. Split any singleton step touching S both as source and target into one up followed by one down, which only adds a nonnegative slot. The resulting word starts at |S intersect (T union X)|, has at most k-a initial up steps and k down steps, and takes values between 0 and k. Swapping a down-up to up-down only increases the sum of the before-event states' t-th powers, so the reordered word has maximum at most 2 sum_(m=0)^k m^t, including the final slot. Thus

    sum_(runs) m^t <= 2 sum_(m=0)^k m^t + b k^t.

Together with (3), b<=e and the elementary power-sum estimate this proves (1).

## 3. Weighted interval partition lemma

We now prove (2) independently of (1), using the lane/component cell setup of Agent40's available-source lane potential. Let J be an open time cell, and let a finite family of positive-length intervals meet J's interior. Subdivide J at all interior endpoints. For each subcell J' let d(J') count covering intervals; let m be the number of intervals with both endpoints strictly inside J. For every nonnegative nonincreasing function f on nonnegative integers with finite support,

    sum_(J') f(d(J')) <= f(0)+2 sum_(d>=1) f(d)+m(f(0)+f(1)).   (4)

First remove the m interior intervals. The remaining intervals cover all of J, a prefix or a suffix. Full coverings can be dropped because f is nonincreasing. Split simultaneous endpoint events if necessary, which can only add nonnegative intermediate weights. Move every prefix end before every suffix start: swapping an adjacent start-end to end-start lowers the intermediate coverage by two and cannot decrease its weight. The resulting coverage falls successively to zero and rises, yielding at most f(0)+2 sum_(d>=1) f(d). Insert interior intervals one at a time. If both endpoints lie in one current subcell of coverage d, the increase is at most f(d)+f(d+1). If they lie in different cells, each endpoint adds at most one weight f(d+1) with d>=0, while interior cell weights weakly decrease. Endpoints already on boundaries give no greater increase. Each insertion thus adds at most f(0)+f(1), proving (4). This generalizes Agent40's geometric-weight partition estimate.

## 4. Distinguished-lane coefficient potential

Use an ordinary chronological force list with p lanes and closed intervals from birth to ordinary force time (terminal endpoint n-p+1); edge endpoint intervals intersect. For any fast white component C, let A_C be the fast seeds plus birth sets of strict ancestors of C in its component tree. C is a component of G-A_C. Partition the ordinary time line by the endpoints of A_C intervals. On each cell J every ordinary lane is either covered by an ancestor interval, has all its cell-meeting vertices in C, or has none in C (because consecutive lane vertices outside A_C are connected). Retain cells with w>=1 white lanes in C. Let q be the count of available ancestor intervals covering J, where available means not selected as a source at any nonroot strict ancestor on this branch. Each selected source is available: before its birth it was white in an ancestor of C, and once it forces its unique neighbor in a component it has no neighbor in any descendant. Thus q+w<=p.

Fix a designated white lane lambda in such a cell; let r>=0 be remaining fast rounds. We bound the number of vertices on lambda in C with intervals meeting J (all will eventually be fast-colored) by

    P_r(q,w)=2^(q+w-1) a_(r,w),       w>=1.                       (5)

The claim for r=0 is vacuous (no white vertices). Refine J by endpoints of all current targets in C. The m targets with intervals wholly internal to J must have distinct available sources covering J: the sources' intervals meet their target intervals and no ancestor endpoint lies inside J. Hence m<=q. At most m+2 current target intervals of lambda meet J, because on one lane at most two meet J's boundary and are not wholly internal.

In a subcell J' with d covering target intervals, if lambda stays white then exactly one child component occupies lambda there. For that child the analogous counts satisfy q'<=q-m+d and w'<=w-d. This uses the m covering sources consumed in C, and the d new births covering J'; all other old intervals were constant on J. In particular q'+w'<=q+w-m. The coefficients a_(r,w) are nondecreasing in w>=0 for r>=1: K has nondecreasing coefficients and convolution preserves that property (for nonnegative coefficients). For r=0, coefficients on w>=1 are all zero. Define f(d)=a_(r-1,w-d) for 0<=d<w, and f(d)=0 for d>=w. This f is nonnegative nonincreasing, including r=1. The inductive potential in the unique lambda-child of each subcell is at most 2^(q+w-m-1) f(d), and zero if no child occupies lambda.

Let B=a_(r-1,w)+2 sum_(d=1)^(w-1) a_(r-1,w-d). By (4), the sum of child potentials is at most

    2^(q+w-m-1)(B+m(f(0)+f(1)))
      <= 2^(q+w-1) B,

since f(0)+f(1)<=B and m+1<=2^m. A vertex remaining white is covered by at least one such child subcell, so summing the child counts is safe even if some vertices appear in multiple cells. The current targets contribute at most m+2<=2^(q+1)<=2*2^(q+w-1), using m<=q. Finally coefficient convolution with K gives a_(r,w)=B+2, since a_(r-1,0)=1. This proves (5) by induction. Unlike the sum-of-round-potentials bound, the coefficient potential pays for all future births on a single lane directly and does not lose an extra factor of t.

The initial partition by k seed intervals has at most 2k+1 cells. In each, each lane is white in at most one root-child component. Since q+w<=p and a_(t,w)<=a_(t,p) for w>=1, the potential for each designated white lane in each initial cell is at most 2^(p-1) a_(t,p). Every nonseed vertex has a positive-length interval meeting some initial cell, so summing (5) over at most p(2k+1) lane-cell pairs, and adding k seeds, proves (2). The explicit formula for coefficients follows by expanding K^t=(1+2x/(1-x))^t.

## 5. Reproducible diagnostics and scope

[Exact checker](../sims/psd_near_serial_dual_agent8.py): 8,000 seeded random weighted interval lemma cases, 12 recursive-pivot family graphs, 96 family runs, 743 family lane cells, and all 1,245 nonempty nontrivial NetworkX Atlas graphs with at least one nonseed: 19,385 minimum fast/slow seed pairs against a deterministic slowest seed (9,674 nonserial), 11,923 internal runs and 194,806 designated-lane cells PASS. Exact integer/rational arithmetic. The checker verifies actual replay legality, local bounds, run-state sum, component fragment counts and (5) at all retained cells, including the local child-potential inequality. These checks are diagnostic, not proof premises.

The precoloring transfer is the simple all-multivertex variant of earlier near-serial transfers; the new part is preservation of the sharp fixed-time active-root capacity under o(k) excess. The coefficient potential builds directly on Agent40's lane-cell method; its new parts are the distinguished lane, all-future-birth charging, and nongeometric coefficient convolution. The main global logarithmic leading constant is still open; degree sharpness for p>=3 is not established (p=2 has exact capacity 8t; see the linked theorem). No external novelty or independent review is asserted.
