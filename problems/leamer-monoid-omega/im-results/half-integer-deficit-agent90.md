# All-gap half-integer deficit classification, complete width two, and multi-wrap finite atoms

**Status:** author-level theorem, independent mathematical review and scoped priority review requested. Together with the two divisibility theorems this solves every positive gap step of the three-generator consecutive interval monoid, and the same new proof classifies every half-integer oriented deficit/width ratio. The general multi-wrap structural lemma also applies to higher widths. No claim to solve the full original broad P5.5-P5.6 or to increase the internally verified original-problem count.

## Statement
For any interval width k, low oriented tau=T>=2, and delta>=k with delta/k a nonintegral half-integer, put R=floor(T/2). Then **Delta=[1,R], mu=ceil(T/2)+1, c=R+2** for every positive gap step, including multi-wrap. Here k=2g, delta=Dg for an odd integer D>=3, and a=(D+1)/2 gives ka=delta+g.

In particular, for Gamma=<m,m+1,m+2>, m>=3, and any positive gap s=um+b=uw+d (w=m+2,d=b-2u), put T=max(floor((m-1)/b),floor((w-1)/(w-d))). If T=1 then Delta={1}, mu=2, c=3. If T>=2 use the orientation realizing tau=T, with deficit delta=d forward or delta=m-b reverse.
* If delta is even, Delta=[1,T], mu=T+1, c=T+2 by the width-divisible theorem.
* If delta=1, put Q=ceil(T/2). Delta=[1,Q], mu=Q+1, c=Q+2 by the opposite-divisibility theorem.
* If delta>=3 is odd, put R=floor(T/2). Then **Delta=[1,R], mu=ceil(T/2)+1, c=R+2**.
The last case is new and is the width-two instance of the general half-integer theorem above; the proof below has no first-wrap hypothesis. For odd T>=3, c=mu rather than mu+1.

## General multi-wrap lemma for all widths k and low oriented deficit delta>=k

Use the endpoint orientation of width-divisible-deficit-agent90.md: start x=qM+B forward or qM-B reverse, deficit A=kq-B, 0<=B<M, beta<M/2, L=M-beta. Positive starts are A>=0 with A>=delta (heavy) or B>=L (light). In a sum of starts with c residue carries, total summand deficit is A-Wc and residue sum B+Mc, where W is the opposite endpoint. We have W>2delta+k, delta*tau+k<W, and beta W-delta M=ks>0. Put t_B=floor((M-1-B)/beta). The least unrounded deficit permitting an infinite progression is
    f(B)=max_{j>=0}(j*delta-W floor((B+j*beta)/M)).
This maximum is finite, is nonincreasing in B, and satisfies f(0)<W-k: before wrap j<=tau, and after wrap js>=M, so the floor estimate from the oriented-deficit theorem applies. Let F(B)=k ceil((B+f(B))/k)-B be the least feasible infinite deficit.

**Bound at every residue.** We have
    delta*t_B <= F(B) < min(W,delta*(t_B+1)).
Indeed, at the first wrap B'=B+(t_B+1)beta-M, the new deficit is A+W-delta(t_B+1). Consequently
    f(B)=max(delta*t_B, delta(t_B+1)-W+f(B')).
Since f(B')<=f(0)<W-k and delta>=k, both terms are <=delta(t_B+1)-k. Rounding adds strictly less than k, giving the asserted upper bound, and F(B)<W follows from f(B)<=f(0). The first t_B nonwrap steps give the lower bound.

**Minimal infinite ray.** At the start p_B of residue B and deficit F(B), all heights >=max(2,t_B+1) are atomic. Any split has no carry because F(B)<W. If B<L, both positive summands are heavy, with residues <=B and deficit <delta*t_B since the other costs >=delta. Both fail before their first wraps, so their height sum is at most floor(F(B)/delta)=t_B. If B>=L then F(B)<delta; both summands would be light, with residue sum >=2L>M, impossible.

**Complete finite-atom description.** For a finite column, any available height h>floor(A/delta) is atomic. Indeed its A<F(B), and the same split argument shows that all summands fail before wrap and have total height <=floor(A/delta) (or no split for B>=L). For available h>=2 with A>=delta*h, reducibility is equivalent to existence of j with 1<=j<h and q>=ceil(delta*j/k)+ceil(delta*(h-j)/k). Necessity follows from the same prewrap split argument; sufficiency by allocating quotient budgets and distributing B over the two capacities kq_i-delta*h_i. Thus such an element is atomic exactly when q=ceil(delta*h/k) and (-delta*h mod k) is a strict record minimum among heights 1,...,h. This extends the finite atom record criterion from first-wrap to all multi-wrap, with the additional upper interval of anomalous finite atoms h>floor(A/delta).

**Anomalous triple shortening.** If y is a finite atom at height h_y>floor(A_y/delta), then it survives the first wrap, so delta*t_B<=A_y<F(B), floor(A_y/delta)=t_B and h_y>=t_B+1. Replace its start by p_B, increasing it by a nonnegative multiple of M with deficit cost F(B)-A_y<delta. For any two other positive starts z_1,z_2, let z=z_1+z_2. The usual carry budget gives A_z>=delta*(2-epsilon_z), epsilon_z=1_{B_z>=L} (count light summands using L>M/2 and W>2delta). Hence removing the shift p_B-y from z leaves a positive start: deficit remains >=delta for low residue or >=0 for high residue. The original three heights sum to at least t_B+3, so the vertical atom at p_B of height one less than that sum plus the residual height-one atom gives length two. This move changes at most three atoms. The same replacement with the sum of all other starts gives minimum length <=2 for any factorization of length>=3 containing an anomalous atom. A factorization containing a vertical atom has the analogous property by transferring height into that ray. Thus multi-wrap anomalous atoms are locally shorten-able exactly as vertical atoms for global upper-bound arguments.

## Half-integer deficit ratio: ordinary finite atoms and universal shortening

Now k=2g and delta=Dg, D>=3 odd, a=(D+1)/2. Write a0=(D*M,2). This is an atom at residue zero, deficit 2delta<W: it cannot split with carry, and without carry two heavy starts would each require quotient >=a, whose sum >=D+1 exceeds D. Height 2 is available by the deficit criterion. If tau>=3 the column at D*M fails before wrap, so a0 is an ordinary finite atom.

Every tall atom other than a vertical or anomalous one is a0. In fact if A>=delta*h and h>=3, subtract a0: residual deficit >=delta(h-2), giving membership at height h-2. If h=2 and A>=2delta, then q>=D; for q>=D+1=2a, allocate q to two quotients >=a and residue B to capacities kq_i-delta, giving two positive height-one starts. The only remaining possibility is q=D,B=0. Thus ordinary factorizations use only height-one atoms and a0.

Any three height-one atoms can be replaced by a0 and one height-one residual. Their horizontal sum has deficit A>=delta*(3-epsilon), epsilon=1_{B>=L}, from the carry budget. Removing 2delta leaves a positive start (deficit>=delta at low residue, >=0 at high residue). This replacement is valid even when a0 belongs to an infinite column.

For a factorization consisting of ordinary atoms, if its total height is h, the weighted carry budget gives A>=delta*(h-epsilon). Indeed heavy atoms each have deficit >=delta*h_i; light ones have height one; J light summands satisfy J<=epsilon+2c. At h>=tau+2, the minimal infinite ray p_0 from the lemma has deficit F(0)<delta(tau+1), so subtracting p_0 leaves a positive start, and the ray at height h-1>=tau+1 gives length two.

## Exact mu

Any length>=3 factorization with a vertical or anomalous atom has length two. For ordinary factorizations of h>=tau+2 the previous paragraph gives length two. Otherwise h<=tau+1; repeatedly shorten triples of height-one atoms until at most two remain (or a vertical atom appears, giving length two). The resulting length is <=floor(h/2)+1<=ceil(tau/2)+1. Thus mu<=ceil(tau/2)+1, including tau=2 where this yields mu=2 and immediately Delta={1},c=3 (every Leamer monoid has a nonempty Delta set: a sufficiently large vertical ray atom can vary height while splitting off positive starts, or use three copies of any height-one atom and the shortening above).

For tau>=3, take B=0, quotient q=ceil(delta*tau/k)+a and height h=tau+1. Write tau=2r or 2r+1. For even tau, this is a sum of r copies of a0 and one height-one atom at a*M, length r+1. For odd tau it is r copies of a0 and two height-one atoms at a*M, length r+2. The deficit A is delta(tau+1)+g or delta(tau+1)+2g respectively. Since W>delta*tau+k, any carry leaves deficit <delta; at most one carry is possible (A<2W). All summands would be light, and two light residues exceed M, contradicting residue sum M. Thus every factorization of length>=2 is carry-free, all residues zero, each height <=tau. No wrap occurs during these heights, so each deficit >=delta*h_i. The only possible tall atom is a0 by the preceding ordinary-atom argument. Even tau requires at least r+1 atoms by height alone. Odd tau requires at least r+1; equality would consist of r+1 copies of a0 with quotient D(r+1), but target quotient is D(r+1)+1. So the minimum is r+2. This proves sharpness.

## Consecutive gap witnesses

For tau>=3 and 1<=j<=R=floor(tau/2), choose residue B with t_B=2j, B divisible by k; if 2j=tau take B=0, otherwise the t_B band has beta>=delta>=k entries and contains a multiple of k. In every case B<L. Let q_v=B/k+D*j. At this start the deficit is 2delta*j and height 2j+1 is available (survive the first wrap). It is atomic even if the column is finite: no carry (deficit<W), both summands heavy of residues <=B and deficit <2delta*j, hence they fail before wrapping and their heights sum to at most 2j.

Take target of quotient q_v+2a, residue B and height h=2j+2. Length 2 comes from the just-proved atom and (2aM,1); length j+2 comes from j copies of a0 and two heavy height-one starts sharing total quotient B/k+2a and residue B (deficit 2ka=2delta+k). The target has A=delta(2j+2)+k<W+2delta<2W. Any carried factorization of length>=3 has one carry. If 2j<tau then A-W<delta, so all summands light, three light residues exceed B+M because B<L. If 2j=tau then A-W<2delta, at most one heavy and thus at least two light; these exceed M=B+M. No carried intermediate factorization is possible.

Without carry every summand has residue <=B and t>=2j. In a factorization of length>=3 all atom heights <=2j, so membership requires A_i>=delta*h_i. Only a0 can be tall, and every height is <=2. Length <=j cannot attain total height 2j+2. At length j+1 all atoms must be a0, whose quotient sum D(j+1) is strictly below q_v+2a=B/k+D(j+1)+1. Thus 2 and j+2 are consecutive, proving all gaps 1,...,R.

For tau=2 the lower gap 1 can be witnessed without assuming a0 infinite: choose p_0 the minimal infinite residue-zero ray. It has atomic heights >=3 by the general lemma. For any sufficiently large H>=5, (p_0,H-2)+(aM,1)+(aM,1) and (p_0,H-1)+(2aM,1) give lengths 3 and 2. Hence Delta nonempty.

## Exact catenary, including odd tau

When tau is even, the general c<=mu+1=R+2 and max Delta+2<=c, together with gap witnesses, give the result. For tau=2 the same applies.

When tau=2r+1>=3, mu=r+2. Every factorization of length>=mu+1 can be shortened by a move of distance <=mu. If it contains a vertical or anomalous atom, use that atom and two others for a 3-to-2 move as above. If there are >=3 height-one atoms, use their 3-to-2 move. Otherwise all atoms are ordinary, at most two have height one and all remaining are a0. Select mu=r+2 atoms containing at most one height-one atom (possible since total length>=r+3). Their height is >=2r+3=tau+2, so the weighted-deficit universal-ray replacement gives length two for that subset. Distance <=mu. Iteration connects every factorization to one of length <=mu, and two such short factorizations have distance <=mu. Hence c<=mu=r+2. The largest witnessed gap r forces c>=r+2, and the general max Delta<=c-2 excludes larger gaps. This completes the all-step half-integer ratio classification and, with the divisibility cases, the width-two classification.

## Evidence and limits
Literal checker half_integer_deficit_check90.py --max-m 24: 224 half-integer ratio profiles, 977336 cells, 88 reverse orientations, 42 multi-wrap profiles, 524 anomalous finite atom occurrences, 50 odd-tau profiles, all PASS (190 of these profiles have width two). It computes actual generator membership, progression traversal, split-derived atoms, and length bitsets; checks every minimal infinite ray bound and local witness. A larger width-two run to m=32 exceeded the local 45s execution limit; no result claimed for the unfinished run. Catenary upper proofs are unbounded local moves, not extrapolated from tests. The general anomalous triple lemma is potentially reusable for every interval width and delta>=k, reducing all global upper-bound problems to ordinary modular-record atoms. This does not claim intervality for arbitrary nondivisible deficits beyond width two, nor full formalization or independent verification.
