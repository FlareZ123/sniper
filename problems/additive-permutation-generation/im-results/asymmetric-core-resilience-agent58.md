# An asymmetric-core improvement to equal-budget deletion resilience

Agent 58, 2026-12-10, Issue #4100. Author-level companion theorem; independent mathematical review and external priority not yet established. No new original-problem count.

## Theorem

Let t be an integer at least 1000 and r an integer at least ceil(49t/20)+20. In I=[-r,r]∩Z let A,B,C be three tagged copies of subsets, each missing at most t labels. For **every abelian group G**, if

    f_A(a)+f_B(b)+f_C(c)=0 whenever a+b+c=0,

then there are α_A,α_B,α_C,w in G with α_A+α_B+α_C=0 and f_P(x)=α_P+xw on each retained part P. Consequently the incidence lattice of the retained zero-sum triples is exactly the integer kernel of the two part-count differences and the total signed label moment. In particular it is saturated, with quotient Z³. This improves the earlier 5t/2+O(sqrt(t)) sufficient radius (asymptotic deletion fraction 1/5 of the full interval) to 49t/20+O(1) (10/49), without rationality or torsion restrictions. The sharp conjecture r=2t+2 remains open.

The earlier [full-overlap theorem](full-overlap-resilience-agent58.md) uses a symmetric central core and pays for its two outer bands; the present proof uses a sign-ordering lemma for all short shift components, an asymmetric core excluding only the side of a globally minimal bad increment, and a separate argument for the residual long opposite-side gap.

## 1. Parameters and shift graphs

It suffices to prove the base r=ceil(49t/20)+20, since if the conclusion holds on [-R,R] with R>2t, a retained label ±(R+1) has R raw pair representations using the other two parts inside [-R,R], at most 2t invalid. Induction extends the affine formula to any larger interval. For the base put

    q=3t-r, s=2r-3t=r-q, D=floor(t/10).

Then q>0, t+1≤s<r, s-t>q and 20r lies between 49t+400 and 49t+420. All numerical inequalities below follow from this range and t≥1000; the accompanying Lean file checks the principal linear obligations.

For a positive integer d≤t+1 a d-start in part P is x∈[-r,r-d] with both x,x+d retained. Its midpoint is x+d/2. An edge between starts x,y of distinct tags is present if z=-x-y-d is retained in the third tag. Subtract the equations for (x+d,y,z) and (x,y+d,z): their increments agree. Before deletion the number of possible neighbor positions for x in another tag is

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x)
          =2r+1-d/2-max(d/2,|x+d/2|).

This is at least r+1. At most 2t positions are invalidated by endpoint holes in that tag and at most t by holes in the third tag. If midpoints have opposite signs, raw compatibility is automatic (their sum has absolute value at most r). Assign midpoint zero consistently to one sign when forming halves. Each strict half has r-floor(d/2) raw starts; including zero only increases this count.

## 2. Ordered half-component lemma

Suppose d≤D. In every tag each sign half is nonempty because r-floor(d/2)-2t>0. Write

    L_d=2r+1-d-2t>2t+2.

The two valid halves in each tag have combined size at least L_d. We prove that one graph component contains every nonisolated start.

First, consider opposite halves X,Y in distinct tags with |X|+|Y|≥L_d. Every pair is raw compatible; missing edges have their pair sums in a fixed set of size at most t. At least one of X,Y has size >t, say Y. Then every x∈X has a neighbor. If X splits into two nonempty unions X_1,X_2 of components, let Y_1,Y_2 be their nonempty disjoint neighbor unions, and Y_0 the remaining vertices. The sets X_i+(Y minus Y_i) are contained in the forbidden sumset. The elementary integer inequality |U+V|≥|U|+|V|-1 for nonempty finite U,V follows by walking monotonically along their sorted elements. Applying it twice gives

    |X|+|Y|+|Y_0|≤2t+2,

a contradiction. Hence one component contains all X and all but the isolated vertices Y_0 of Y. If Y_0 is nonempty, X+Y_0 is forbidden, so |Y_0|≤t-|X|+1. Thus it misses at most max(0,t-|X|+1) vertices of Y and contains more than t vertices of Y (using |Y|>t and |X|+|Y|>2t+2).

Now order the three tags as A,B,C by their negative-half sizes n_A≤n_B≤n_C, and write p_i for their positive-half sizes. The three pairs (A+,B-), (A+,C-), (B+,C-) have combined size at least L_d each.

* If n_B≤t+1 then p_A,p_B≥t+2. The pair components all contain their entire negative halves and more than t positive vertices. The first two intersect on A+: the two upper bounds max(0,t-n_B+1) and max(0,t-n_C+1) on excluded vertices have sum strictly less than p_A when both are positive (use p_A+n_B≥L_d); if either is zero the intersection is automatic. The second and third share C-. Every A- vertex attaches to the >t vertices of B+ in the merged component. Therefore all negative starts are in this component.
* If n_B≥t+2 then n_B,n_C>t. The components contain their entire positive halves and >t negative vertices. The first two share A+. The second and third intersect on C- by the same excluded-vertex bound with p_A,p_B in place of n_B,n_C; if both excluded bounds are positive use n_C+p_A≥L_d. Every C+ vertex attaches to >t vertices of B-. Thus all positive starts are in the merged component.

All outside starts have the other sign. If O is their set in one tag, the sum of O with the opposite valid half in another tag is forbidden. When O is nonempty, its size is therefore at most q+floor(d/2)+1 by the integer sumset bound and the lower bound on that opposite half. For any outside vertex x, N_d(x)≤3t+q+floor(d/2)+1, since no neighbor is in the large component. If its midpoint has absolute value at most r/2, then N_d(x)≥(3r+2-d)/2, contradicting

    5r-12t > d+2 floor(d/2).

All outside midpoints are consequently of the same sign and have magnitude >r/2, so no two of them can be adjacent. They are isolated. This proves the claimed giant-component lemma, including the case of zero midpoint.

Let w be the common increment in the d=1 giant. For d≤D every start with both endpoints in [-s,s] has N_d(x)≥3t+1 (use d≤s) and is nonisolated. Its increment is the giant's. For d≥2 up to D there exist i,i+1,i+d retained in one tag inside [-s,s], because 2s+1-d>3t raw starts and the three conditions exclude at most 3t. Splitting the increment along this triple proves by induction that the d giant has increment dw. Normalize g_P(x)=f_P(x)-xw; its triple relations are unchanged. All nonisolated short shifts have zero g-increment.

## 3. Opposite isolated shifts cannot both be short

Suppose a positive-midpoint isolated d-start and a negative-midpoint isolated e-start exist, in arbitrary tags. Pick a tag different from both (if they are in the same tag choose either other one). Its strict negative d-half and strict positive e-half each have at most t valid starts, because all these positions are raw compatible with the respective isolated start and the corresponding third label must be deleted, injectively.

A hole h in that common tag invalidates at most

    1_{h<-d/2}+1_{h<d/2}+1_{h>-e/2}+1_{h>e/2}

positions across the two raw halves, at most two except possibly inside an open interval of length |d-e|/2 (between -e/2 and -d/2 if e>d, or e/2 and d/2 if d>e), where it is at most three. Hence the total losses are at most 2t+ceil(|d-e|/2). On the other hand the two halves have r-floor(d/2) and r-floor(e/2) raw starts, of which at least their sum minus 2t are lost. It follows that

    2r-4t≤floor(d/2)+floor(e/2)+ceil(|d-e|/2)≤max(d,e).

This uses arbitrary hole placements, not just interval holes.

## 4. A translated-hole count for opposite bad neighbors

We will use the following observation on an interval K of retained-core labels (either I or [-r,s]). Call a d-start bad if its normalized increment is nonzero. Assume every shorter shift inside K is good, and there are at most k bad d-starts inside K in each tag. Let x be a bad core d-start in P and y an opposite-sign bad neighbor in Q. Set c=-x-y-d, and H_P,H_Q the full hole sets. Suppose, as checked in each application below, that for 0≤j≤d both c-j and c+d-j belong to K.

Every good core d-start in the third tag is raw compatible with at least one of x,y (by midpoint signs). It cannot actually be adjacent, hence belongs to F_P union F_Q, where

    F_P=-y-d-H_P,    F_Q=-x-d-H_Q.

Since x is a bad core start, all d-1 interior labels x+j are holes by the shorter-shift hypothesis. Thus c-j∈F_P for 1≤j<d. If y+j is a hole then c-j∈F_Q. Otherwise if c-j is a valid core d-start, the retained labels c-j,c,c+d-j have pairwise connections to c by shifts shorter than d, giving equal g-values. The two retained triples (x+d,y+j,c-j) and (x,y+j,c+d-j) then force equality of g_P(x+d),g_P(x), contradiction. Therefore all these d-1 distinct positions in F_P are either in F_Q or are not valid core starts. They may be removed from F_P when counting good core starts. The upper bound is 2t-(d-1); the lower bound is |K|-d-2t-k, from the raw interval minus endpoint holes and bad starts. These contradict each other whenever |K|-1-4t-k>0.

## 5. A globally minimal bad start is isolated

If all increments of lengths up to t+1 are good, every part is constant after normalization: consecutive retained gaps have length at most t+1. A retained triple gives sum of constants zero. Otherwise choose a globally minimal bad length d_0≤t+1, and a bad start x in one tag (call it A).

If d_0≤D, section 2 proves all bad starts of this length isolated. If d_0>D, every bad start has its d_0-1 interior labels deleted, so consecutive disjoint bad gaps give at most k=floor(t/(d_0-1))≤10 per tag. Every neighbor of a bad vertex is bad, hence N_{d_0}≤3t+k. A start straddling zero would have N=2r+1-d_0>3t+k. Thus positive bad starts have x>0 and x+d_0≥s+1-k, and negative bad starts have x+d_0<0 and -x≥s+1-k. Same-sign bad neighbors are impossible by 2(s+1-k)-d_0>r. For opposite neighbors the endpoints in section 4 belong to I: each c-j or c+d-j is the negative sum of one endpoint of the positive start and a point between the endpoints of the negative start, so is in [-r,r]. All shorter full shifts are good by minimality and 2r-4t-k>0; section 4 rules these neighbors out as well. Hence all bad starts of minimal length are isolated.

Reflect all labels and normalized functions simultaneously if necessary so that the chosen isolated start is positive. Since it is isolated, N_{d_0}(x)≤3t. In particular it cannot straddle zero, and

    x+d_0≥s+1,    x≥s+1-d_0≥s-t>q.

We keep this chosen start fixed.

## 6. The asymmetric core

Take K=[-r,s]. Its entire negative side is retained as a domain of the induction, while the positive outer band is excluded. We prove all core shifts of lengths up to t+1 good.

For d≤D: if d<d_0 this follows from minimality; otherwise d_0≤D and any bad d-start is isolated by section 2. By section 3 none has a negative midpoint since max(d,d_0)≤D<2r-4t. A positive core start has N≥3t+1 (if x≥0 use x+d≤s, otherwise use N=2r+1-d), so cannot be isolated.

Now induct over D<d≤t+1. All shorter core shifts are good, hence every bad core d-start is a consecutive gap containing d-1 holes and there are at most k=floor(t/(d-1))≤10 in each tag. Every bad start anywhere in I must have x>q or x+d<0: otherwise -d≤x≤q and all raw core starts in any other tag are compatible, because -r≤x+y+d≤q+s=r. There are r+s+1-d>3t+k such positions; at most 3t endpoint/third holes and k bad core starts, so it has a good neighbor, impossible.

For a positive bad core start x>q, no positive noncore start y can be its neighbor (y+d>s would give x+y+d>r). All other neighbors are core, so N_d(x)≤3t+k and x+d≥s+1-k. The same holds for any positive bad neighbor. Same-sign neighbors are excluded by 2(s+1-k)-d>r. Opposite neighbors are excluded by section 4: if x>q and x+d≤s, y+d<0 then c-j,c+d-j≥-s≥-r and ≤r-x<s. If x+d<0 and x≥-r while y>q, y+d≤r, the corresponding lower bound is -r and upper bound r-y<s. These cover both orders and all j=0,...,d, including c. Use r+s-4t-k>0. The positive core bad start has no neighbors, contradicting N_d(x)≥3t+1.

For a negative bad core start all positive neighbors are excluded by exactly the second opposite-neighbor calculation. Every negative neighbor is core; hence N_d≤3t+k implies -x≥s+1-k, and the same for any negative neighbor. The same-sign inequality rules them out. Thus any residual bad core start y (in some tag P) is negative and isolated. Its h=-y satisfies h≥s+1. By section 3 with our fixed isolated positive d_0-start,

    d≥2r-4t

because minimality gives d≥d_0. The d-1 holes in the gap leave at most u=t-d+1 other holes in P, and u≤5t-2r+1. We now eliminate this residual possibility in two cases.

## 7. Residual gap with d_0>u+1: two-block completion

All other consecutive retained gaps in P have length at most u+1<d_0, so g_P is constant on each of the two retained blocks separated by the gap. Write β for the constant on the good block [-L,r], where L=-(y+d)≥s+1-d≥s-t=2r-4t. The negative tail [-r,y] has its own constant. At most u holes occur outside the gap.

Call the other parts B,C for this paragraph; let p_i,n_i count their positive and negative holes, with p_i+n_i≤t. Use a bipartite graph on their retained labels with an edge whenever the third label -b-c belongs to the good block of P. Every edge gives g_B(b)+g_C(c)=-β. We exhibit a component containing sufficiently many positive vertices to represent a negative-tail label.

Put M_0=t+u+1. All retained positive B-labels ≤M_0 belong to the same component: two such labels a,a' have at least r-max(1,M_0-L)+1 common raw negative C-neighbors with -a-c and -a'-c in [-L,r]. The losses are at most n_C+2u, and the raw count exceeds t+2u. The same argument applies to the positive C-labels ≤M_0. Both sets are nonempty. Put H_B=max(1,p_C+u-L+1) and H_C=max(1,p_B+u-L+1). Every retained negative B-label -h with h≥H_B attaches to the positive C base set: among positive c≤min(M_0,L+h), at least p_C+u+1 candidates, at most p_C+u lost. Symmetrically negative C-labels of magnitude ≥H_C attach to the positive B base set.

These two components merge via a negative-negative edge. Indeed H_B+n_C≤t+1 and H_C+n_B≤t+1 since u≤L. Choose a retained P-label h in [2t+2,r] (length r-2t-1>u, all in the good block). There are h-H_B-H_C+1>n_B+n_C raw representations as a sum of two negative magnitudes ≥H_B,H_C and ≤r, so a retained pair supplies the edge.

Extend the merged component to every retained positive B-label a≤M_B=min(r,r+L-n_C-u). Its possible negative C magnitudes in [max(H_C,a-L),r] number more than n_C+u, because r-H_C+1>n_C+u and a-L≤r-n_C-u. Hence it attaches to the same component. Similarly all retained positive C-labels ≤M_C=min(r,r+L-n_B-u) attach.

Choose a retained label y_0 of the tail with -r≤y_0≤-r+u (if the tail ends earlier, take its endpoint; otherwise at most u holes in its first u+1 labels). Let h=-y_0∈[r-u,r]. The number of raw positive representations h=a+b, a≤M_B, b≤M_C, is

    min(h-1,M_B,M_C,M_B+M_C-h+1).

It exceeds p_B+p_C: h-1≥r-u-1>2t; setting R_0=r+L-t-u, M_B≥min(r,R_0+p_C) and M_C≥min(r,R_0+p_B), with R_0>t and r>2t. Further M_B-p_C≥r-t and M_C-p_B≥r-t since R_0≥r-t, giving M_B+M_C-h+1-(p_B+p_C)≥r-2t+1>0. A retained pair therefore exists in the same component. Along a connected bipartite graph, the edge equations imply constant values on each tag of the component and sum -β. The triple for y_0 gives g_P(y_0)=β. The tail has this constant, contrary to its bad boundary gap.

## 8. Residual gap with d_0≤u+1: localized hole economy

If P differs from A (the tag of the fixed positive isolated start), the d-1 consecutive holes of P invalidate at most d-1+d_0 raw d_0-starts, not 2(d-1), since the interval and its translate by -d_0 overlap or touch (d_0≤d-1). The u remaining holes lose at most 2u. The isolated start's raw count in P is at least r+1; third-tag holes lose at most t. Thus r+1≤3t-d+1+d_0, or d≤q+d_0. But q+d_0<2r-4t≤d, contradiction.

It remains P=A. Let ell=ceil(d_0/2). In B and C the strict negative d_0-halves each have at most t valid starts by isolation. They have r-floor(d_0/2) raw starts; only holes strictly below d_0/2 can destroy them, at most twice per hole. In each tag the holes in [ell,r] therefore number at most (q+floor(d_0/2))/2. Let U count these upper holes in B and C combined, so U≤q+floor(d_0/2).

Write h=-y∈[s+1,r]. Choose positive partners b,c in [ell+U+1,s] with b+c=h. The number of raw representations is the minimum of h-2(ell+U+1)+1 and 2s-h+1. This exceeds U by the inequalities s-2ell-3U>0 and 2s-r+1>U. Since at most U representations are forbidden, choose retained partners. There are

    min(d-1, b-ell, c-ell, h-2ell-d+1)

choices of integer j with 1≤j<d, b-j≥ell and c-(d-j)≥ell. This also exceeds U (use d-1>U, h≥s+1, and s+2-2ell-d>U). At most U choices hit an upper hole. Pick one with both new partners retained. All four partners are in K; their positive shifts j,d-j are shorter than d. Hence g_B(b-j)=g_B(b), g_C(c-(d-j))=g_C(c). Compare the equations for (y,b,c) and (y+d,b-j,c-(d-j)). They force g_A(y)=g_A(y+d), contradiction.

The critical bound in the last case is s-2ell-3U>0: using 2ell≤d_0+1, U≤q+d_0/2, d_0≤u+1≤5t-2r+2 gives s-2ell-3U≥10r-49t/2-6>0. This explains the constant 49/20. Other inequalities have positive linear slack; see the Lean arithmetic ledger.

## 9. Finish and integral saturation

This completes the core induction. Consecutive retained gaps in K are ≤t+1, so g_P is constant α_P on its retained core. A triple in K exists: choose a retained A-label in [-t,t] (2t+1 candidates), and represent its negative by two labels in [-s,s] (at least 2s+1-t>2t choices). Hence the α sum is zero. For any positive outside label x>s, there are r+1 or more pair representations of -x using [-r,s] (indeed [-r,r-x] is the raw interval for one partner since x+s>r). At most 2t are invalid, so g_P(x)=α_P. This contradicts the existence of the chosen bad d_0 increment. If there was no bad d_0 in the first place, the same triple argument establishes the sum-zero intercept condition. The affine assertion follows.

For integral saturation let G be the free integer group on all retained labels modulo the incidence columns of retained triples. Its canonical generator-valued functions meet the hypothesis, so every label class has form α_P+xw and α_C=-α_A-α_B. Map each A,B,C generator to (1,0,x),(0,1,x),(-1,-1,x), respectively, in Z³. The map kills each incidence column. A retained consecutive pair exists (and the d=1 giant is nonempty); consequently w maps to (0,0,1) and α_A,α_B map to the other two basis elements. They generate G and furnish the inverse map. Thus the quotient is exactly Z³, proving equality with the integer kernel, not just equality of rational spans.

## Reproducibility and limitations

Run Lean 4.36.0-rc2 with `lean sims/AsymmetricCore58.lean` from the problem directory. The six theorems mechanize the linear range inequalities for setup, short shifts, long shifts, residual gaps, block completion, and same-part split. The graph and abelian arguments above are a mathematical proof, **not** an end-to-end Lean formalization. Independent review requested; no external novelty decision. This advances a companion structural/quantitative obligation for Q1/Q5, not the original verified Q2 classification or the multiplicative endpoint count.

Remaining obstruction in this approach: improve the crude cost of requiring both split partners above ell+U; or replace the minimal bad-gap split by a stronger component-level propagation. It is not asserted that 49/20 is sharp.
