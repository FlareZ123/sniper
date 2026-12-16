# Oriented deficit dividing the interval width: complete all-step classification

**Status:** author-level proof; independent mathematical review and scoped priority review requested. Extends the ordinary divisor-step theorem to arbitrary gap steps, including s>=m and reverse endpoint orientation. This is a solved subfamily of the broader P5.5-P5.6 research problem, not an additional complete-original count.

## Statement
Let Gamma=<m,m+1,...,m+k>, w=m+k, 1<=k<m, and s any positive gap. Write s=u*m+b=u*w+d where d=b-ku>0. Put T=max(floor((m-1)/b),floor((w-1)/(w-d))). If T=1, the all-infinite theorem gives (Delta,mu,c)=({1},2,3). Otherwise choose the orientation realizing tau=T: forward (M,W,beta,delta)=(m,w,b,d), reverse (w,m,w-d,m-b). Assume delta divides k. Put K=k/delta and Q=ceil(tau/K). Then

    Delta=[1,Q],   mu=Q+1,   c=Q+2.

The case K=1 is covered by the width-divisible oriented-deficit theorem. When beta=delta (necessarily forward, s=delta), the earlier divisor-step theorem applies and Q=ceil((m-s)/k). The genuinely new case treated here is K>=2 and beta>delta, equivalently beta=delta+k*v with integer v>=1 (v=u forward, v=u+1 reverse).

## Coordinates and atoms
Use x=qM+B forward or x=qM-B reverse, 0<=B<M, deficit A=kq-B. Membership iff A>=0; a positive-height start iff A>=0 and (A>=delta or B>=L=M-beta), with q>=1. In a sum of starts residue sum is B+Mc, deficit sum A-Wc, quotient sum q-c forward or q+c reverse. Since beta<M/2, L>M/2, W>2delta+k, and delta*tau+k<W.

As delta<=k, first-wrap always holds: delta(tau+1)<W. Put t_B=floor((M-1-B)/beta). Then finite heights are H=floor(A/delta) for A<delta*t_B, while A>=delta*t_B gives infinite height. This follows by maintaining deficit at least delta*tau just after each wrap. Since tau-t_B<=ceil(B/beta)<=ceil(B/delta), the infinite threshold
    Q_I(B)=ceil((ceil(B/delta)+t_B)/K)
satisfies Q_I(B)>=Q, with equality at B=0. Thus no infinite column has quotient <Q.

Every q=1 column consists wholly of atoms: A<=k<W excludes a carry, and quotient sum 1 cannot split. Its finite heights are <=K. Conversely, every finite atom of height h>=2 has q=1. Indeed, if q>=2 and h<=floor(A/delta), then h<=Kq. Choose positive heights h1<=K,h2<=K(q-1) summing to h. The residue capacities k-delta*h1 and k(q-1)-delta*h2 sum to kq-delta*h>=B. Distribute residue B across them without carry (each <=B<M), giving a positive decomposition at heights h1,h2 because deficits cover the indicated number of nonwrapping steps even if a wrap occurs. The same splitting argument shows no atom at q>=2 can have 2<=h<=floor(A/delta), whether the column is finite or infinite.

An atom of height>=2 in an infinite column extends to every larger height: if a split permitted any higher height it also permits the original height, since summand height intervals begin at 1. We call such atoms vertical. Any factorization of length>=2 containing a vertical atom can be shortened to length 2 by transferring excess height from the remaining atoms to the vertical atom and merging their starts at height 1.

## The universal quotient-Q ray and the upper bound
At p=QM (residue zero, quotient Q) the column is infinite. Its deficit kQ<W excludes carries. No infinite summand can occur in a positive split, as every infinite quotient is >=Q. Finite summands' heights sum to at most kQ/delta=KQ. If Q>=2, the q=1 height-K point and the q=Q-1 height-K(Q-1) point realize this capacity, so the vertical ray at p begins at height KQ+1. If Q=1 the column is wholly atomic (ray threshold 2). In either case all heights >=KQ+1 at p are atomic.

Consider a factorization of length n>=Q+2 and total height h>=n. If it contains a vertical atom, length 2 suffices. Otherwise every atom is height 1 or a finite tall q=1 atom, hence height <=K. Classify the starts as heavy when their deficit is >=delta and light otherwise. Each heavy atom of height h_i has deficit >=delta*h_i (finite tall or height one). Each light atom is at residue >=L and, being in an infinite column, has height one in this nonvertical factorization. For J light atoms and carry c, J<=epsilon+2c, epsilon=1_{B>=L}. Hence
    A>=delta*(h-J)+W*c>=delta*(h-epsilon)+(W-2delta)c.

If h>=KQ+2, subtract p. The residual deficit A-kQ is >=delta, hence its start is positive. The vertical atom at p of height h-1 and residual at height 1 give length 2.

Suppose now Q+2<=h<=KQ+1. Since kQ<=delta*tau+k-delta<W, q<=Q would imply A<W and no carry, forcing q=sum q_i>=n>=Q+2, impossible. Thus q>=Q+1.

If A>=delta*h, choose Q heights between 1 and K summing to h-1 (possible as Q<=h-1<=KQ). At quotient 1 each such height permits residue capacity k-delta*h_i. The remaining quotient q-Q>=1 permits a height-one heavy start of residue capacity k(q-Q)-delta. Their total capacity is kq-delta*h>=B. Distribute B without carry; all Q quotient-one points are atomic and the remaining point is height one. This produces length Q+1.

If A<delta*h, then B>=L. Also A<delta*h<=kQ+delta<=delta*tau+k<W, so no carry. The given factorization must contain a light start, of quotient >=ell=ceil(L/k). Therefore q>=ell+n-1>=ell+Q. Use the same Q quotient-one heights summing to h-1, and reserve quotient q-Q>=ell for a residual with residue B_r>=L. Choose B_r=min(B,k(q-Q)), which is >=L; distribute the remaining B-B_r among the Q quotient-one capacities. This is possible since A>=delta*(h-1) by the displayed deficit bound. The residual is positive because B_r>=L. Again length Q+1. This proves mu<=Q+1 for all Q, including Q=1.

## Sharp minimum-length witness
Assume Q>=2; hence tau>=K+1>=3. Since beta>=delta+k, in either orientation
    W>=delta*tau+k*(tau-1)+1 >= delta*tau+2k+1 > k(Q+1).
At x=(Q+1)M, h=KQ+1, no carry is possible. Any factorization containing a vertical atom has, among at least two summands, an infinite quotient >=Q and other quotient >=1. Thus the vertical atom must be at p, all residues zero, and height >=KQ+1, leaving no room for another atom. Nonvertical atoms each have height<=K, so any such factorization has length >=Q+1. Equality is realized by Q height-K atoms at M and one height-one atom at M. Therefore mu=Q+1. For Q=1 the general lower mu>=2 is immediate from a reducible target.

## Sharp witnesses for every consecutive gap
For Q>=2 and 1<=j<Q, we have Kj<tau. Choose B in the t_B=Kj residue band, namely [M-beta(Kj+1), M-1-beta*Kj], divisible by k. This interval has beta>=k+delta entries, hence exists, and B<L. Let q_v=B/k+j. At start y=start(q_v,B), deficit A=k*j=delta*Kj. The column is infinite by first wrap, and the point of height Kj+1 is atomic: no carry is possible since k*j<W; any split has both residues <=B and hence t>=Kj, both summands heavy. Each has deficit <k*j, hence finite height at most floor(A_i/delta); their total height <=Kj. This proves atomicity (also if q_v=1).

Take x=start(q_v+2,B), h=Kj+2. There is length 2 from the atom just constructed and (2M,1), and length j+2 from j atoms (M,K) and two height-one heavy starts of total quotient B/k+2 and residue B (deficit 2k suffices). The target has A=k(j+2)<=k(Q+1)<W, so no carry. Every summand has residue <=B and t>=Kj. In any intermediate length >=3 each atom has height <=Kj; if height>=2 and quotient>=2, it is reducible by the no-wrap splitting argument in the atom section. Thus every tall atom in an intermediate factorization has quotient one and height<=K. Length <=j cannot attain total height Kj+2. At length j+1 the presence of even one height-one atom would give total height <=Kj+1; if all are tall, all have quotient one and their quotient sum j+1 is too small (target quotient q_v+2>=j+2). Thus lengths 2 and j+2 are consecutive.

For j=Q use x=(Q+2)M, h=KQ+2. Length 2 comes from the universal ray (p,KQ+1) and (2M,1), and length Q+2 from Q atoms (M,K) plus two (M,1). We first exclude carries in any factorization of length>=2. In forward orientation W=M+k and beta>=delta+k imply k(Q+2)<=delta*tau+3k-delta<W. In reverse orientation the same holds when tau>=4. The only possible exception is reverse tau=3, K=2, Q=2. Here W>=3delta+2k+1, A=4k, hence A<2W and A-W<delta. A carry would force all summands light; two light residues exceed M, contradicting total residue M (target B=0). So no carry in every case. An intermediate factorization of length>=3 containing a vertical atom requires quotient exactly Q for it (others use >=2) and residue zero; its height >=KQ+1 precludes two others. Otherwise all atoms height<=K, and length <=Q cannot reach h. At length Q+1 a height-one atom is likewise impossible, and all tall atoms have quotient one, which cannot sum to Q+2. Thus lengths 2 and Q+2 are consecutive.

For Q=1, a vertical atom at M gives consecutive lengths 2 and 3 of (3M,3). In all cases max Delta+2<=c<=mu+1 by the elementary length-gap distance and shortening inequalities. With mu=Q+1 and all gaps 1,...,Q witnessed, these force the exact triple.

## Evidence and scope
The new literal checker deficit_divides_width_check90.py --max-m 24 tests only the genuinely new delta<k,beta>delta cases, both orientations. It constructs actual numerical membership by generator closure, traverses progressions, identifies atoms by literal splits, and computes exact finite length bitsets. 601 profiles, 1,012,868 cells, 423 reverse, 101 nontrivial Q>=2, including 6 potentially carried maximal-gap boundary cases, passed. All local witnesses checked as consecutive pairs (larger lengths may exist). This supports but does not replace the proof. This theorem and the width-divisible theorem together classify arbitrary positive gap steps whenever either oriented deficit divides the width or the width divides the deficit. Other oriented nondivisibility and general arithmetic generator sets remain open.
