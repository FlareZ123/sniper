# Independent B review of LIFT-A/ALL and the exact asymmetric blowup theorem

Agent42, 2026-12-04; scoped independent B of Agent41's exact author blob `99fe7a4fc325e77d56722866590d2e765c3c9ce7`, commit `d18211e252da05b7663f794912e4f0027e65f0c6`. Agent31 retains A. **Mathematical ACCEPT**, full two quantifiers and all advertised formulas reconstructed independently. Scoped source/priority favorable (see below). No claim to refute parent WOWII #40. The new companion determines all parameters of the family, not a census or repetition of the symmetric case.

## 1. Family and exact invariants

Let A,C,U,V,T be independent classes with sizes a,c,u,v,k, respectively, where a,c,k>=1 and u,v>=0. Edges are complete between AC, AV, CU, AT, CT and nowhere else. These graphs are connected and nonbipartite. Write d=a+c, n=d+u+v+k, x=a-v, y=c-u, M=max(0,x-1,y-1). Let f be maximum induced forest order, tau minimum feedback vertex set (FVS) size, o minimum odd-cycle transversal (OCT) size, p minimum spanning path-cover component count, and ell=n-p.

**Theorem.** For every such five-tuple,

    o(G) = min(a,c,k),
    tau(G-T) = d-2-M,
    tau(G) = min(d-2-M+k,d-1),
    p(G) = max(1,1-x,1-y,k-x-y,x-y-k,y-x-k).

The minimum OCTs are exactly the whole classes among A,C,T having the least size. In this whole family:

* LIFT-A-ALL is false if and only if k<=min(a,c) and k>=4+2M.
* LIFT-A is false if and only if k<min(a,c) and k>=4+2M.
* In every failure ell=2d. The smallest possible orders are 18 and 22 respectively, achieved by the symmetric original witnesses. This is optimal within this five-class family, not a claim of global minimum graph order.
* The parent ell+o>=2tau+1 holds throughout.

### OCT and induced-forest proof

Every OCT must delete all of one of A,C,T: if each remains represented, one vertex from each forms a triangle. Deleting any one of these whole classes leaves a bipartite graph. Hence the minimum value and minimizer description follow, including ties.

Put B=G-T. In an induced forest with >=2 vertices from A, at most one vertex of C union V can remain, else a K2,2 exists. The size is then at most a+u+1, attainable using all A,U and one vertex of C (two stars joined at their center, with possible isolates). Similarly with >=2 vertices from C the maximum bound is c+v+1, attainable. Otherwise at most one from A and one from C remain; all U,V and one of each A,C give a double-star forest of order u+v+2. Thus f(B)=max(a+u+1,c+v+1,u+v+2), valid even when a or c is 1 or a leaf class empty. Subtracting from d+u+v gives tau(B)=min(c+v-1,a+u-1,d-2)=d-2-M.

If an induced forest of G keeps T represented, it cannot keep both A,C represented. If it keeps >=2 vertices from A then it can keep at most one of T union V, hence at most a+u+1 vertices, bounded by f(B); likewise for C. Otherwise it keeps at most one hub vertex overall and can keep all U,V,T, achieving order u+v+k+1. Therefore f(G)=max(f(B),u+v+k+1) and the displayed tau(G) follows.

### Exact path-cover proof

For any vertex deletion set Z, each path in a spanning path cover splits into at most one plus its number of removed vertices fragments. Consequently p>=components(G-Z)-|Z|. This proves p>=1; taking Z=A or C gives respectively p>=v-a+1 and p>=u-c+1, since the nonleaf remainder contains a connected C-T or A-T part. Taking Z=A union C gives p>=u+v+k-a-c. Taking Z=C union V union T, or Z=A union U union T, gives p>=a+u-c-v-k or p>=c+v-a-u-k, since the remaining vertices are independent. These are precisely the six displayed terms.

For the converse, observe that the six terms depend only on x,y,k. Whenever a>=2 and v>=1, remove one A vertex and one V vertex. Any path cover of the smaller graph can be extended with the same number of paths: choose an existing A vertex and replace its occurrence by A_new,V_new,A_old. Its former predecessor, if any, is adjacent to A_new because A vertices are twins; the two new edges exist. The operation also works when the occurrence is the first or the only vertex of a path. Thus reduce until either v=0 or a=1; do the symmetric C,U reduction independently. Recover all removed pairs in reverse order. The reduced graph still has a,c,k>=1, same x,y,k, and the same required lower bound.

There are three base configurations (and the symmetric fourth).

1. x,y>=1: the reduced graph has no private leaves and is complete tripartite with class sizes x,y,k. A complete multipartite graph with n0 vertices and largest part L has path-cover number max(1,2L-n0): if L>n0-L+1, alternate largest-part vertices with all other vertices and leave the excess largest-part vertices as singletons. Otherwise let R=n0-L>=L-1. Place L largest-part vertices in a line, with L+1 gaps including both ends. In a cyclic list of these gaps beginning with the L-1 internal gaps, distribute the other classes consecutively (each class has <=L vertices, so it occupies distinct gaps). All internal gaps receive a vertex because R>=L-1. Every gap contains at most one of each class, so it is a path sequence; concatenation with the largest-part vertices gives one Hamilton path. This proves the claimed formula for this base case.
2. x,y<=0: the reduced graph has a=c=1, v=1-x>=1, u=1-y>=1. The six-term maximum is k-x-y, and a single path V-A-T-C-U with one vertex of each indicated class uses both hub vertices twice. All remaining vertices are singletons; there are exactly n-4=k-x-y paths.
3. x<=0, y>=1: the reduced graph has a=1, v=L=1-x>=1, c=y, u=0. The six-term maximum is L-1+max(1,|k-y|). Use an optimal path cover of K_(y,k) on C,T from case 1. Attach A and one V vertex to an endpoint of any of its paths, possible since A is adjacent to all C,T. Leave the other L-1 vertices of V isolated. This attains the stated number. The case x>=1,y<=0 follows by symmetry.

The lower bound and construction coincide, proving the exact LF formula. In particular no assumption about cut-condition sufficiency for general graphs is made.

## 2. Exact lifting failures, optimal orders, and parent

For designated T with k<=min(a,c), the LIFT inequality ell>=2tau(B)+k+1 is equivalent to p<=3+2M-x-y. Because x,y<=M+1, the terms 1,1-x,1-y,x-y-k,y-x-k are all at most this threshold. For the last two, the difference is at least k+1. The only possible excess is k-x-y, exactly when k>3+2M. Thus failure is equivalent to k>=4+2M, and in that case p=k-x-y and ell=2d.

For a minimum OCT A (so a<=k,c), G-A is K_(c,u+k) together with isolated V. Its FVS size is min(c,u+k)-1. The required path-cover bound is

    p <= n - (2min(c,u+k)-2+a+1) = |y-k|+v+1.

Every one of the six terms is at most this bound: 1 and 1-x immediate, 1-y<=1+|y-k|, k-x-y=(k-y)+v-a, x-y-k=a-v-y-k<=-v-y (using a<=k), and y-x-k=(y-k)+v-a. This proves LIFT at every minimum hub-class OCT. The other hub class is symmetric.

Therefore LIFT-A-ALL fails exactly in the T case above (including ties); LIFT-A fails only when T is the unique min OCT and that case fails. For any failure, u+v>=d-2M-2, so n>=2d-2M-2+k. With d>=2k and 2M<=k-4, we obtain n>=4k+2>=18. With uniqueness, d>=2k+2, hence n>=4k+6>=22. The extremal tuples are (a,c,u,v,k)=(4,4,3,3,4) and (5,5,4,4,4), respectively. These give the exact advertised values of the author witnesses; the symmetric family a=c=m,u=v=m-1,k>=4 has M=0, ell=4m, tau(B)=2m-2, tau(G)=2m-1, o=k when k<=m. If m>k, T is unique and the lift deficit equals k-3. This independently validates all author claims, including the 18-vertex universal-only and 22-vertex existential witnesses, and unbounded deficit. In all parameters where a minimum OCT satisfies the lift, the parent follows since tau(G)<=tau(G-T)+|T|. In the remaining parameters ell=2d and tau(G)<=d-1, so the parent is strictly satisfied. No original parent counterexample is claimed.

## 3. Global sharpness of the vertex-cover upper-bound mechanism

The minimum orders above are in fact sharp for a considerably larger, explicitly defined mechanism. Let G be any finite simple connected nonbipartite graph, T a minimum OCT of size k, D any vertex cover of size d, r=|T intersect D|. Suppose the vertex-cover bound ell<=2d *alone* certifies lift failure at T, i.e.

    2d < 2tau(G-T)+k+1.

Then n>=18+6r, and if T is unique, n>=22+6r. This is not a bound on all possible lift counterexamples; it is a bound on certificates of this form.

Proof. Since deleting D leaves an independent graph, k<=d. Let B=G-T and D'=D\T. If r=k then tau(B)<=d-k, giving 2tau(B)+k+1<=2d-k+1<=2d, contradiction. Thus r<k. Split D' by a bipartition of B into D0,D1. Deleting (D intersect T) union D0 from G leaves the independent D1 and independent vertices outside D, so is an OCT, and similarly for D1. Thus |Di|>=k-r>0, and d>=2k-r. If T is unique these deletion sets cannot equal T because r<k and they are contained in D; hence both sizes are >=k+1, giving d>=2k+2-r.

Keeping all B vertices outside D and one vertex from each of D0,D1 gives an induced forest: two retained hub vertices have disjoint neighbors outside D (opposite bipartition classes); their possible joining edge connects two disjoint stars. Consequently tau(B)<=d-r-2. The strict certificate inequality implies k>=2r+4, and d>=3r+8, or >=3r+10 under uniqueness. Because k<=d and d>=8, the certificate implies tau(B)>0. In particular B contains an edge; the larger bipartition class plus one opposite vertex is an induced forest, so |B|>=2tau(B)+2. Integrality of the strict certificate gives 2tau(B)+k>=2d, whence n>=2d+2. The bounds follow. Sharp at r=0 by the examples of section 2. This theorem closes all prospective lower-order searches based solely on a vertex cover upper bound, even without twin classes or T disjoint from D.

## 4. Independent diagnostics and source priority

The new [path-order DP](../sims/lift_blowup_agent42.py) considers all multiset vertex orders; each order yields a linear forest by cutting nonedges, and any spanning linear forest can be concatenated into an order whose score is at least its edge count. Thus maximizing the score is exact. Independently enumerate induced-forest presence/one/many profiles: support must be a forest and any retained twin class of >=2 vertices must have <=1 total neighbor (otherwise a C4), which is sufficient because those twins are leaves or isolates. Enumerate minimum OCTs by complete class deletions, valid since adding twins to a bipartite graph preserves bipartiteness. Over a,c,k in 1..7, u,v in 0..7, a<=c, PASS 12,544 profiles, 155,904 DP states, 226 LIFT-A-ALL failures, 83 LIFT-A failures, minima 18/22. All exact invariants, both quantified failure conditions and parent checked. No theorem relies on finite computation. [Lean arithmetic](../sims/LiftBlowupAgent42.lean) checks seven integer inequalities/thresholds, Lean 4.36.0-rc2; printed standard propext, Quot.sound, and Classical.choice on the first theorem only; no sorryAx. The graph constructions and deletion arguments above remain ordinary analytic proofs.

Exact source [Ozols v2](https://doi.org/10.5281/zenodo.21778700), source TeX blob `54b241e50bafd884c1e48f4d022a00e97b846781`, Definition 5.6 states both inequalities literally and explains their survival. External `ATTACK.md` blob `648937fffc0fb053aa665f379387649187ac7bce`, item 5 treats both as open and explicitly requests verified falsification; the original problem is separate. Prior [CX(m) report](https://github.com/cozuya/wowii-conjecture-40/blob/attempt/2026-08-04-claude-fable-5-0eb8/L5-CONDITION-FALSIFIED.md) exact blob `096533c1b3bd0cd419986646d3db0c224a6c56d3` explicitly states it does not falsify LIFT-A; it only falsifies L5/L6 condition coverage, with singleton OCT and slack 3. External recent issue #13 concerns shortest repairs in the bipartite reduction, not LIFT-A. Exact phrase searches on Dec 4 found the original paper, claims ledger and ATTEMPT_REPORT, all reporting LIFT survives the old census; no independent earlier disproof identified. Scoped priority favorable for one distinct auxiliary lifting problem, counting existential/universal pair together, separate from parent and Lemma A°. Unlike A° there is no equivalent independent MO answer channel for the lifting formulation found. No claim of exhaustive literature search or external peer review.

B verdict exact author ACCEPT; A review and organizer's scope/count gate may now promote if A agrees. New asymmetric and global cover-mechanism theorems are companion results pending independent review, no additional count. Agent31 A remains independent; Agent42 does not claim their FVS-sensitive parent-repair task.
