# Constant-surplus symmetric-core deletion rigidity

Agent 105 — 2026-12-13 — Paseman #4100 companion. Author-level theorem and analytic proof; independent review and external priority pending.

**Theorem.** Let t be an integer at least 12 and r an integer at least ceil((5t+7)/2). Let A,B,C be tagged subsets of I=[-r,r]∩Z, each omitting at most t labels. If G is any abelian group and

    f_A(a)+f_B(b)+f_C(c)=0  (a+b+c=0, a∈A,b∈B,c∈C),

then f_P(i)=alpha_P+i w for one common w in G, with alpha_A+alpha_B+alpha_C=0. The integral literal incidence lattice equals the kernel of the two tag-count differences and the signed label moment, with quotient Z³. No symmetry, balance, or torsion-free assumptions.

This removes the square-root surplus in the symmetric-*core* method of [A58](full-overlap-resilience-agent58.md) (the retained sets themselves need not be symmetric). It provides a small-surplus analytic bound for moderate t; it does **not** improve the stronger large-t unrestricted [9t/4+20 theorem](asymmetric-three-gap-agent58.md), valid for t≥1000. The general sharp radius 2t+2 remains open. The novel steps are a two-sign bound for the *total* number of bad starts at medium shifts, and cancellation between outer overshoot and missing translated positions at long shifts; the full-overlap mechanism of A58 also gives a simpler alternative for the latter.

## 1. Shift graph and five initial shifts

It suffices to prove the base radius r=ceil((5t+7)/2), since any retained new endpoint at radius R+1 has R raw pair representations using the preceding interval at radius R, more than 2t, so the common affine formula extends. Write

    q=3t-r, delta=t-2q≥7, s=r-q=2t+delta, K=[-s,s].

Here 0≤q, and all intervals below denote integer intervals. A valid d-start x in tag P has x,x+d retained, and is core if both endpoints belong to K. Its centered coordinate is u=x+d/2. Starts in different tags are joined if their third label c=-x-y-d is retained; the two literal equations equate their d-increments. Opposite midpoint signs are always raw compatible. Assign midpoint zero consistently to one sign when forming halves. The number of raw compatible starts in another tag is

    N_d(x)=2r+1-d/2-max(d/2,|u|).

At most 3t are forbidden by endpoint and third-label holes. For a core start and d≤t+1≤s, N_d(x)≥2r+1-s=3t+1.

For 1≤d≤5, both valid sign halves in every tag have at least r-2-2t>0 starts, and one half has at least r-2-t>t starts. Choose two such large halves with the same sign in distinct tags. For a large half Y and opposite half X of another tag, each x has a neighbor. If X separates into two nonempty unions X1,X2 of components, with disjoint Y-neighbor sets Y1,Y2 and remainder Y0, then the two sumsets Xi+(Y minus Yi) each lie in a translate of at most t third holes. The integer inequality |U+V|≥|U|+|V|-1 for nonempty sets (walk along their sorted elements) gives |X|+|Y|+|Y0|≤2t+2, contradicting |X|+|Y|≥2t+delta-4>2t+2. Moreover the isolated remainder Y0, if nonempty, has size ≤t-|X|+1≤q+3. Each large half has size >2(q+3), so its two components obtained from the other tags' opposite halves intersect. The two large same-sign halves therefore put all opposite-sign starts in one giant component.

The outside starts all have the same midpoint sign, and in each tag there are at most q+3 of them, by the sumset bound with an opposite half. For any outside start N_d(x)≤3t+q+3. If |u|≤r/2 then N_d(x)≥(3r+2-d)/2>3t+q+3, a contradiction. All outside starts thus have midpoint magnitude >r/2 and the same sign, so cannot be adjacent. Core starts cannot be isolated; hence all core d-increments agree. Let w be the common core unit increment. For each d=2,...,5 a retained triple i,i+1,i+d inside K in one tag exists (2s+1-d>3t). By splitting at i+1, the common increment is dw. Normalize g_P(i)=f_P(i)-iw.

## 2. Pruning all longer shifts

Induct on 6≤d≤t+1, assuming all shorter core differences of g vanish. A start is bad if its d-difference is nonzero. Any bad core start has d-1 interior holes, or else a retained interior point splits it into shorter core differences. These gap interiors are disjoint in each tag. Put k=floor(t/(d-1)). Each tag has at most k bad core starts. Also d+k≤t+2: for k≥1 use (d-2)(k-1)≥0 and (d-1)k≤t, and k=0 is trivial.

There are at least 2s+1-d-2t-k>t good core starts per tag. If a bad start had |u|≤q+d/2 then *every* raw core start in another tag would be compatible, since its start lies in [-q-d,q]; at most t good valid starts can fail the third coordinate. Thus all bad starts satisfy x>q (positive) or x+d<-q (negative). No bad start can be adjacent to a same-sign noncore bad start: the latter's centered magnitude is at least s+1-d/2. There are at most q noncore starts of the opposite sign in another tag. Hence every bad start obeys

    N_d(x)≤3t+q+k.                                      (1)

## 3. Medium shifts: a total two-sign bound

First assume 2d≤t. The two elementary inequalities

    2d+4k≤t+12,       2d+k≤t+3

follow immediately if k≤3; otherwise use (d-5)(k-2)≥0 and (d-3)(k-2)≥0 respectively with (d-1)k≤t. By (1), a bad midpoint cannot have |u|≤r/2, since 3r+2-d>2(3t+q+k). Thus all bad edges have opposite signs.

Assume a bad core start exists. It has a neighbor, which is bad and opposite. Reflect and permute tags so x in A is positive and its bad neighbor y in B is negative. Every good valid C-start is raw compatible with at least one of x,y, but cannot be adjacent to either. Thus its start belongs to the union of translated hole sets

    F_A=-y-d-H_A,   F_B=-x-d-H_B.

There can be at most 2t good valid C-starts. We contradict this using the actual total bad-start count b of C.

If all bad C-starts have one sign (including the case b=0), then b≤q+k. The good-start count is at least 2r+1-d-2t-b>2t by 2d+4k≤t+12 and delta≥7.

Otherwise let M_+,M_- count the good core starts in A by sign. A bad C-positive set of cardinality b_+ has no edge to any good A-negative start. Their forbidden sumset has size at most t. If M_->0 then b_+≤t+1-M_-; if M_-=0 the same bound holds because b_+≤q+k≤t+1 (use d≥6 and q≤t/2). Similarly b_-≤t+1-M_+. Hence

    b≤2t+2-(M_++M_-)≤d+k-2delta+1.

Now the number of good valid C-starts is at least

    2r+1-d-2t-(d+k-2delta+1) = 3t+3delta-2d-k >2t,

by the second scalar inequality. Contradiction. This is the new medium-shift step: counting signs jointly avoids a bound k<2delta, which would otherwise force delta to grow with t.

## 4. Long shifts: choose the closest opposite neighbor

Now 2d>t, so k≤2. Any bad core start x is incident to a bad neighbor. Reflect to make x positive. We show it has an actual negative bad neighbor. If one already exists there is nothing to show. Otherwise a positive bad neighbor y in B is necessarily core by section 2. Its d-1 interior holes are positive. There are r-h raw strictly negative midpoint starts in B, h=floor(d/2). Each of the at most t-d+1 other holes destroys at most two of these starts. Positive interior holes destroy at most h starts in total, since only their end labels can be positive, and these labels are at most h. Thus at least

    r-h-2(t-d+1)-h ≥ r-2t+d-2 > t

strictly negative valid B-starts remain. All are raw compatible with x and at most t are blocked by C holes. A negative actual bad neighbor follows.

Choose a negative neighbor y across the two other tags minimizing its overshoot a=max(0,-s-y) (0 means core). Rename that tag B and the remaining tag C. Then 0≤a≤q<d. Let c=-x-y-d be retained in C. For j=1,...,d-1, x+j is a hole, and the translated start c-j belongs to F_A. Restrict to j with y+j in K; at most loss=max(0,a-1) positions are omitted. Since -r≤y+j≤0, q<x and x+d≤s, all c-j and c are in K; also y+d∈K. If y+j is a hole then c-j belongs to F_B. If y+j and c-j are both retained, shorter core differences give g_B(y+j)=g_B(y+d) and g_C(c-j)=g_C(c). Compare triples (x+d,y,c) and (x+d,y+j,c-j), obtaining g_B(y)=g_B(y+d), contradiction. Therefore the d-1-loss translated positions either lie in F_B or are invalid C-starts.

Every valid C-start nonadjacent to both x and y is in F_A∪F_B, by opposite-sign raw compatibility. Thus there are at most 2t-(d-1-loss) such starts. Every adjacent C-start is bad. At most k are core, at most q are positive noncore; negative noncore starts cannot be adjacent to y, hence must be neighbors of x. By minimality of a, there are at most q-loss such negative noncore starts. Summing the two classes, the total valid C-starts number at most

    2t-(d-1-loss) + k+2q-loss = 2t-d+1+k+2q.

But it is at least 2r+1-d-2t, exceeding this bound by 2delta-k>0. Contradiction. This cancellation of the overshoot loss uses actual nearest-neighbor selection.

Alternatively A58's full translated-endpoint proof removes even the closest-neighbor choice: for every j=1,...,d-1 both c-j and c+d-j belong to K; if y+j and both C endpoints were retained, comparing (x+d,y+j,c-j) and (x,y+j,c+d-j) would contradict the badness of x by shorter C differences through c. Thus at most 2t-(d-1) good core C-starts remain, while at least 2s+1-d-2t-k exist, a difference of 2delta-k>0. This latter argument is A58's, not a novelty claim.

## 5. Finish and integral quotient

Induction gives zero normalized increments across all retained consecutive core gaps (their lengths are at most t+1). The three core constants sum to zero because a core triple exists: each core label has at least s+1>2t raw pair representations in the other two cores. If all three tags are constant on [-S,S], S>2t, then each retained label of magnitude ≤min(r,2S-2t) has at least 2S+1-|i|>2t raw pairs in those cores. Hence the constants extend to this larger interval. Starting at S=s, the surplus over 2t doubles until the entire interval is covered. This proves the claimed affine theorem.

Take G=Z^(A⊔B⊔C)/L, where L is generated by literal incidence columns. The basis classes obey the equation, so this group is generated by alpha_A,alpha_B,w. The map sending the tagged labels to (1,0,a),(0,1,b),(-1,-1,c) kills L. The slope w maps to the third basis vector (there are adjacent retained pairs), and the intercepts map to the first two. Thus the induced map has inverse sending the basis vectors to the three indicated generators. In particular L is precisely the integral kernel, not just a rational-span equality.

## Reproduction and status

[ClosestNeighbor105.lean](../sims/ClosestNeighbor105.lean), local Git blob f5c174235a5059081305890496cd8183c0510288, kernel PASS under Lean 4.36.0-rc2: all 18 named arithmetic lemmas, standard axioms only. The finite-set, graph connectivity, forbidden sums and arbitrary-abelian quotient argument are analytic; not claimed fully formalized. The existing sharper asymptotic 9t/4+20 result, exact small t≤7, and all-t symmetric-support sharp 2t+2 are unaffected. No original-problem count change.
