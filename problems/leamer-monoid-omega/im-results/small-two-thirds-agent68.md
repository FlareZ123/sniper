# Complete small-deficit two-thirds Leamer classification

Agent 68, 2026-12-13. **Author-level theorem, independent review and scoped priority review requested.** This closes the missing ratio delta/k=2/3 in the [large-deficit denominator-three theorem](denominator-three-agent68.md). Ordinary matching step beta=delta is covered by A90's [adjacent-ratio](adjacent-ratio-interval-agent90.md) and [near-width](near-width-interval-agent90.md) results plus A29's conductor-two regime; the new proof treats both endpoint orientations and all gap steps uniformly, including beta>delta. Together with A90's two divisibility theorems and the preceding large-deficit denominator-three theorem, every positive gap step of the interval numerical monoid Gamma=<m,m+1,m+2,m+3> is now classified at author level (more generally every reduced denominator at most three). The broad source Problems 5.5–5.6 for unrestricted generators and steps remain open; no original-problem count increment.

## 1. Statement

Use the positive-height Leamer monoid S: (0,0) and all pairs (x,h) with x,h>=1 and x+i*s in Gamma for every 0<=i<=h. Gamma=<m,...,m+k>, 1<=k<m, s a positive gap, w=m+k. Write s=u*m+b=u*w+d where d=b-ku>0, 1<=b<m. Choose the low-residue endpoint orientation with T>=2: forward (M,W,beta,delta)=(m,w,b,d), reverse (w,m,w-d,m-b), T=floor((M-1)/beta). If neither orientation has T>=2, the already-established all-infinite theorem gives (Delta,mu,c)=({1},2,3).

Assume k=3g, delta=2g, g>=1. Let E=M-1-T*beta, S0=W-delta*T-k>0, and chi=1_{S0+E<=g}. Then

    mu = floor((T+1)/3)+2,
    Delta = {1,...,G},
    G = 2-chi if T=2, and max(2,ceil(T/3)) if T>=3,
    c = max(4,ceil(T/3)+2).

Thus exactly the same formulas as for D=2 mod 3 in the large-deficit theorem extend to D=2, despite a different universal ray threshold. In particular T=2 and chi=1 gives (G,mu,c)=(1,3,4), so c can strictly exceed G+2. The invariants use the same definitions as the preceding theorem: mu=sup_z min L(z) for nonzero z, Delta the union of consecutive length differences, c the usual max-residual-length catenary distance.

## 2. Coordinates, atom alphabet, and weighted carry

For completeness the endpoint coordinates are x=qM+B forward or qM-B reverse, 0<=B<M, deficit A=kq-B. Membership in Gamma is equivalent to A>=0 by the interval-generator budget. A positive-height start has A>=0 and either A>=delta or B>=L:=M-beta. Call it heavy if A>=delta, light otherwise. As before beta<M/2, delta<=beta, beta W-delta M=ks>0, W>2delta+k, and delta T+k<W. For any sum with c0 carries, summand residues sum to B+Mc0 and deficits to A-Wc0. If J summands are light, J L<=B+Mc0 implies J<=eps+2c0, eps=1_{B>=L}.

A step spends delta before wrapping and gains W-delta at a wrap. Put t_B=floor((M-1-B)/beta). If A<delta*t_B the column fails before its first wrap and has height floor(A/delta). Otherwise the first wrap is survived, and since W-delta>delta*T (delta<k), each subsequent wrap restores a budget sufficient for the next block of at most T nonwraps. Hence the column is infinite iff A>=delta*t_B.

Any point of height>=2 in an infinite column, once atomic, is atomic at all higher heights: a split at a larger height could be lowered to the given height because the two height intervals start at one. Thus any factorization containing such an atom and at least two others can be replaced locally by two atoms, keeping its horizontal start, increasing its height, and merging the other starts at height one. No anomalous finite atoms occur because all finite columns fail before wrap.

Let C=(2M,3). It is atomic: its deficit is 6g<W, so no carry; both residues would be zero, and a two-positive-start split would have each quotient one. At residue zero quotient one has height exactly one (3g<delta*T), so height three cannot split. At h>=4 with A>=delta*h one can subtract C, leaving deficit >=delta(h-3) and hence an available positive point of height h-3. At h=3, A>=delta*h implies q>=2; equality forces B=0 (C), and q>=3 allows a height-one plus height-two split by allocating quotient at least 1 and 2, respectively, and distributing residue B within the total offset capacity kq-6g>=B. At h=2, A>=4g implies q>=2; split q into two positive quotas and distribute B within total capacity kq-4g>=B. Both height-one deficits are >=delta. This proves:

* Every atom is height one, C, or a vertical atom (height>=2 in an infinite column). C can be vertical for T=2,3.
* At height h<=t_B every atom of height>=2 is C, since membership requires A>=delta*h.

Call C and all height-one atoms ordinary. In an ordinary factorization with total height h, the only light atoms have height one; all heavy atoms cost deficit at least delta times their height. Hence the exact inequality

    A >= delta*(h-eps)+(W-2delta)*c0.                 (1)

Any four height-one atoms can be replaced by C plus a height-one atom: subtract C at residue zero and use (1) at height four to see that the residual remains a positive start. Iteration leaves an ordinary factorization with c3 copies of C and a<=3 singles, height 3c3+a. The shortening changes at most four atoms and reduces length by two.

## 3. Universal ray, with delayed threshold

The smallest infinite residue-zero quotient is Q0=ceil(2T/3); put p=Q0*M and F0=3g Q0. Since F0<delta*T+k<W, any split at this start is carry-free and both summands have residue zero. Their positive quotients cost at least 3g each; therefore each deficit <=F0-3g<delta*T, each column is finite, and the sum of their heights is at most floor(F0/delta). The ray at p is atomic at every height >=floor(F0/delta)+1.

Writing T=3r+t, this threshold is T+1 for t=0,1 and T+2 for t=2. At T=2, p=C and the sharper threshold 3 holds by its atomicity (not the general upper bound 4).

Define H=T+2 except when T=3r+2>=5, in which case H=T+3. Then for any ordinary factorization of total height h>=H, (1) and F0<=delta*(T+1) show A-F0>=delta at low residue, and >=0 at high residue. The start x-p is positive. The ray atom (p,h-1) and (x-p,1) give length two. This delayed threshold replaces the stronger large-deficit ray bound, which would be false at some two-thirds parameters.

## 4. Exact mu

Vertical-containing factorizations of length>=3 have length two. Ordinary ones with h>=H also have length two. Otherwise apply four-single shortening to get a<=3 and h=3c3+a<=H-1. For T=3r or 3r+1 this implies c3+a<=r+2; for T=3r+2>=5 it implies <=r+3; and T=2, h<=3 gives <=3. These bounds equal floor((T+1)/3)+2.

For sharpness put j=floor((T+1)/3)>=1, target (q,B,h)=(2j+1,0,3j). It has a length j+2 factorization: j-1 copies of C and three singles (M,1). Its deficit A=delta*h+k satisfies A-W<delta because h<=T+1 and W>delta*T+k. Also A<2W. Any carried factorization of length>=2 would have exactly one carry and all summands light; two light residues exceed M, impossible. Every carry-free summand in a factorization of length>=2 has height<=T and residue zero, so is ordinary. With heights one and three, length below j+2 would require pure j copies of C, of the wrong quotient. Thus the minimum is exactly j+2.

## 5. Upper bounds on Delta and c except for the special T=2 correction

For any consecutive gap with upper length n>=3, a shortening move from that factorization (or a length-preserving modification of it) bounds the gap by the length drop. A vertical atom with two others yields gap<=1. Four singles yield gap<=2. Otherwise assume ordinary normalized counts c3,a<=3. At h<=H-1, Section 4 bounds n, and a gap is <=n-2 because length one cannot coexist with another length. For h>=H, select a subset of atoms whose height is at least H and replace it by length two:

* T=3r: if c3>=r+1 select r+1 copies of C; otherwise c3=r,a>=2 and select r copies plus two singles.
* T=3r+1: if c3>=r+1 select r+1 copies; otherwise c3=r,a=3, select all r+3.
* T=3r+2>=5: if c3>=r+2 select r+2 copies; otherwise c3=r+1,a>=2, select r+1 copies plus two singles.
* T=2: choose one C and two others if a C occurs and n>=3; otherwise use four singles (the case n=3 is already a gap<=1).

If a selected subset has fewer than three atoms, enlarge to three when n>=3. The displayed sizes give gap<=max(2,ceil(T/3)) in all cases. For the catenary upper bound, the general inequality c<=mu+1 follows by taking mu+1 atoms of a long factorization, replacing by a shorter one, iterating and then connecting factorizations of length<=mu. This proves c<=max(4,ceil(T/3)+2) for T=2,3, or T=1 mod 3. In the remaining T=3r with r>=2 or T=3r+2 with r>=1, use the same local moves, now with distance <=mu: a factorization longer than mu must after normalization have h>=H; all subset selections have size<=mu and all four-single or vertical moves have distance<=mu. Iterate to length<=mu and connect directly. Hence the asserted upper c is universal.

## 6. Exceptional T=2,chi=1: all four-single sums have length three

This is the only improved Delta upper bound required. With T=2 write beta=delta+k*v where v>=0 forward and v>=1 reverse. Since W=M+/-k, E=M-1-2beta, S0=W-4g-3g, we have S0=k*(2v)+1+E forward, and k*(2v-2)+1+E reverse. The condition chi=1 forces v=0 forward or v=1 reverse, hence S0=1+E<=g, E<g. Thus M=4g+S0, L=2g+S0 forward; M=10g+S0, L=5g+S0 reverse; in both W=7g+S0.

Let a sum of four singles have target (q,B,h=4). We construct length three.

**Middle band E<B<L.** Choose R=min(B,g), so E<R<=g. The quotient-one start at R has deficit 3g-R>=2g and t_R=1, hence is infinite; it is a height-two atom since no carry is possible at its deficit and quotient one cannot split. Subtracting it leaves residue B-R and deficit >=8g-(3g-R)>=5g by (1). Distribute the residual quotient into two positive quotas and the residual residue within their heavy capacities kq_i-2g; their total capacity suffices because the residual deficit is >=4g. This gives two singles plus the ray.

**High band B>=L.** Let ell=ceil(L/k), R=min(B,k*ell)>=L. This light ray has deficit F=k*ell-R<=g-S0<delta (ell=1 forward or 2 reverse). It is atomic at height two: any split is carry-free, both starts would be light, and their residues exceed M. Subtract it; the residual deficit >=6g-F>=5g, so the same two-heavy-start allocation applies.

**Bottom band B<=E.** A four-single factorization has q>=4. Without carry all quotients >=1; with a carry (1) gives A>=8g+W-4g=11g+S0, incompatible with q<=3. At the minimal q0=4 construct two heavy singles with quotient one, residue g, deficit 2g each, and a light start with

    B_l=M+B-2g, A_l=g-S0-B.

We have L<=B_l<M, 0<=A_l<delta, A_l+B_l=M-g-S0 divisible by k in either orientation, and the residue and deficit sums of these three starts equal B+M and A-W at q0. The light start is infinite by t_{B_l}=0 and atomic at height two by the same no-two-light split argument. Add q-q0 to one heavy quota if needed. This is length three.

Thus whenever the upper endpoint of a gap has length>=3: if a vertical atom occurs shorten by one; if C occurs choose it with two others and apply the universal ray shortening at height>=5; if all singles and >=4, replace four by three; length three has gap<=1 directly. Therefore G<=1 when T=2,chi=1.

## 7. Sharp consecutive gaps

Gap one always occurs: take any infinite vertical atom at a fixed ray and sufficiently large total height, use it plus two height-one copies of any positive start, or increase its height and merge the two starts. Both lengths 2 and 3 occur.

For each j>=2 with v=3j-2<=T, choose residue B with t_B=v and e=k ceil((B+delta*v)/k)-B-delta*v<=g. When v<T the v-band has beta>=2g consecutive integers. Because delta*v=2g mod 3g, e<=g exactly when B mod 3g lies in [0,g]; the complementary run has length 2g-1, so a choice always exists even at beta=2g. When v=T take B=0, e=g. Put q_v=ceil((B+delta*v)/k). The local atom at (q_v,B,v+1) exists because the first wrap is survived. Its deficit delta*v+e<W precludes carry; both positive split summands would be heavy since B<L and residues sum to B, and each deficit <delta*v since e<delta. Thus both fail before wrap and their heights sum to <=v. This proves atomicity.

The target (q,B,h)=(q_v+2,B,v+2=3j) has length two from the local atom plus (2M,1); and length j+2 from j-1 copies of C and three heavy singles. Indeed after removing C copies the remaining quotient q_v+2-2(j-1)>=3 (q_v>=2j-1), and residue capacity is sufficient since A=delta*h+e+2g>=delta*h. Distribute residue among three positive quotas with deficits >=delta.

For v<T, A-W=delta*(v+2)+e+2g-W<delta because v<=T-1, e<=g, W>delta*T+3g. A<2W, so a carried intermediate factorization has one carry and all summands light, but three light residues exceed B+M because B<L. For v=T, A-W<2delta, B=0, and at most one heavy allows no intermediate length>=3 since two lights exceed M. Without carry, every summand of an intermediate factorization has residue <=B and height<=v, hence is ordinary. A length below j+2 at total height 3j must be pure j copies of C, whose quotient/residue do not match (if B=0, q=q_v+2>2j). Therefore lengths 2,j+2 are consecutive. These witnesses realize all gaps j=2,...,ceil(T/3) (where the range is nonempty).

To supply gap two for all T>=3, take (q,B,h)=(4,0,4). The factorization into four singles and the factorization C plus (2M,1) exist. A carried length-three factorization has A-W=12g-W<3g<2delta because T>=3; exactly one carry and at least two light starts would be necessary, impossible at B=0. Without carry, length three would require a height-two atom at residue zero and t_0=T>=3, impossible. For T=2,chi=0 choose B=min(E,g), so S0+B>g; same q,h and B. The four-single allocation and C plus residual exist by the deficit budget. Here A-W=5g-S0-B<2delta; two light residues exceed B+M since B<=E=M-1-2beta. No-carry intermediate height-two atoms have residues <=B and t>=2. Thus the same gap two occurs. All required gaps are now witnessed, and the upper bounds exclude every larger one.

## 8. Sharp catenary, including exceptional case

Every gap G yields c>=G+2: a chain crossing the gap must include a step whose lengths differ by >=G. After canceling common atoms, neither unequal residual factorization has length less than two (otherwise a distinct factorization of an atom or zero would exist). The larger residual has length >=G+2. Together with Section 5 this gives exact c except when T=2,chi=1.

In that case take (q,B,h)=(4,0,4). There is length four (all singles) and length two (C plus a single). All carry-free factorizations of length>=3 are length four and use only residue-zero height-one atoms, since height two is not an ordinary atom. Carried factorizations have exactly one carry and residual deficit A-W=5g-S0<5g. At most one light summand is possible at B=0 since two light residues exceed M; at most two heavy summands are possible. Thus a carried length-three factorization has two heavy and one light starts. Both heavy residues must be nonzero, because a residue-zero heavy costs >=3g and the other >=2g, exceeding the residual deficit. The light residue is nonzero as well. Hence such a factorization shares no atom with a carry-free length-four one. A distinct length-two factorization cannot share an atom with another factorization (canceling would equate an atom to a different factorization). Any chain leaving the carry-free length-four class has a step of distance >=4. Thus c>=4, sharp even though G=1.

## 9. Reproducibility and boundaries

[Literal C++ checker](../sims/small_two_thirds68.cpp): compile g++ -O3 -std=c++17 small_two_thirds68.cpp -o check; ./check 4 12. Actual generator membership, progressions, additive atom splits and length bitsets, independently of the formulas. PASS: 2,200 profiles, 20,829,040 nonzero cells, 72 exceptional profiles, 1,430 reverse orientations. Finite tests verify mu and the full Delta set within the diagnostic rectangle; they are not the unbounded proof or a computed catenary certificate. The exact c is proved by the local replacements and explicit R-class boundary separation above.

[Lean arithmetic core](../sims/SmallTwoThirds68.lean), Lean 4.36.0-rc2 --error=hasSorry -DwarningAsError=true: 29 named declarations PASS, standard axioms only, including delayed threshold, count/subset selections, carried boundary arithmetic and separation. Source-level semantics and factorization allocation remain prose. Independent mathematical and scoped priority review requested, particularly the newly covered arbitrary larger-step and reverse-orientation cases. The unified denominator-three large and small results, together with the existing divisibility results, finish width-three interval monoids at author level; general reduced denominator four and higher remain open.
