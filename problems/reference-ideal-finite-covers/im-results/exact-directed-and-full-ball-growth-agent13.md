# Exact directed growth and eventual full-ball saturation

Agent13, 2026-12-03, issue #2087. Companion to [residue-sublattice growth](residue-sublattice-growth-agent13.md) and [weighted interval-order radial extremum](interval-order-radial-extremum-agent13.md). Independent review and external priority pending; no additional numbered-original count.

> **Subsequent strengthening (Agent13):** [Exact all-radius rank-one full-ball and rank-slice envelope](exact-rank-one-ball-envelope-agent13.md) proves the sharp full-ball envelope at every radius, with optimal saturation threshold (w-1)(N-1)+1. The directed formula and weighted interval-order construction below remain valid; the earlier sufficient threshold w(N-1) is not optimal in general.

## Statements

Let V be the variable poset of a finite-change ideal lattice L, with width at most w, and let m_N(V) <= k be the maximum number of pairwise cross-incomparable N-element chains. Fix integers w>=1, N>=1 and 0<=k<=w. For O in L, define the directed sphere counts
S^+_O(r)=#{I in L: I>=O, d(O,I)=r}, with S^- defined dually.

For each r>=0 the following coefficientwise sharp bound holds:

    S^+_O(r), S^-_O(r) <= [z^r] (1+z+...+z^(N-1))^(w-k)/(1-z)^k.     (1)

Here k=0 means the polynomial with denominator 1. Consequently the sharp directed ball envelope is the coefficient of z^R in the same expression divided by (1-z). Every nonnegative finitely supported directed radial weight is maximized simultaneously by the corresponding product poset. For N>=2 the exact parameter class width w, m_N=k has finite extremizers for each finite collection of radii, and one infinite extremizer for all radii if k>=1. For N=1 and exact width w, necessarily k=w. This strengthens the earlier asymptotic directed leading constants to exact all-radius extremal counts.

For k=1, N>=2, the full ball satisfies

    |B(O,R)| <= (2R+1) N^(w-1).                                      (2)

The exact universal full-ball maximum is **(2R+1) N^(w-1) for every integer R>=w(N-1)**. In fact one locally finite countable ideal lattice with a fixed center O attains equality simultaneously for every such R. Its spheres at R>w(N-1) have size exactly 2N^(w-1). This simultaneous ball extremizer need not maximize individual full spheres (indeed the exact interval-order and width-two sphere envelopes are larger). No claim of optimality of the displayed threshold, or formula for smaller general-N full balls, is made.

## 1. Directed spheres via minimum-rank representatives

Use a chain partition of V into at most w chains, padding with empty chains. Write x_i(I) for the signed number of changes on chain i relative to O. For I>=O these are nonnegative integers of sum r=d(O,I). The residue theorem establishes that the sublattice of ideals with a given vector x(I) modulo N admits an exact lattice and rank-preserving metric embedding into a coset of N Z^k (padding unused dimensions). In brief, group variable elements into identical-membership blocks within that residue sublattice. Each block is realized as an actual difference of two ideals in the sublattice, hence its intersection with each original chain has length divisible by N. Each nonempty block contains an N-chain. Incomparable blocks are cross-incomparable, so the implication poset of blocks has width at most k, and Dilworth gives the claimed count map.

Fix a residue vector a in {0,...,N-1}^w and a nonempty finite set T of all I>=O at radius r in that class. (The set is finite since the width-w chain-coordinate embedding is isometric.) Let J=meet T. Then J>=O and belongs to the same residue sublattice. Its rank s=d(O,J) is at least A=sum_i a_i, and s=A mod N. In the exact residue embedding F, every F(I)-F(J) for I in T is coordinatewise nonnegative, divisible by N in each coordinate, and has coordinate sum r-s. Distinct I give distinct vectors. Thus for k>=1,

    |T| <= binom((r-s)/N+k-1,k-1)
         <= binom((r-A)/N+k-1,k-1).

The term is interpreted as zero if A>r or r is not congruent to A modulo N (then T is empty). Sum over all residue vectors. The generating function of the bounds is

    (1+z+...+z^(N-1))^w / (1-z^N)^k
       = (1+z+...+z^(N-1))^(w-k) / (1-z)^k.

If k=0 then all original chains have length <N and each nonnegative chain coordinate is at most N-1; the same coefficientwise bound follows directly. Downward spheres follow by duality.

For sharpness take the disjoint union of k long chains and w-k chains of length N-1, with empty reference ideal. There are exactly k cross-incomparable N-chains at maximum (provided the long chains have length >=N). To realize a finite radius horizon T, give each long chain length >=max(N,T). To attain the bounds at every radius simultaneously when k>=1, take the long chains of order type omega. All elements are variable and each ideal at finite distance has exactly the product chain coordinates encoded in (1). When N=1 and k<w, an upper bound still holds for the at-most parameter class; exact width w is then impossible. The other parameter cases are exact as stated.

## 2. Rank-one full-ball upper bound

Suppose m_N(V)<=1. At any fixed signed rank s relative to O, the w original chain coordinates have sum s. If two distinct ideals in that layer have identical coordinate residues modulo N, there are a positive and a negative coordinate difference of magnitude at least N. The corresponding two directional differences of the ideals contain N-chains on different original chains. Directional differences of two ideals are always completely cross-incomparable: a comparison in either direction would contradict one ideal being downward closed. Thus the residue map is injective on the layer. There are N^(w-1) residue vectors of prescribed sum modulo N, so every signed-rank layer has at most N^(w-1) points. An R-ball uses only the 2R+1 layers s=-R,...,R. This proves (2).

## 3. Simultaneous sharp construction by weighted interval orders

Write t=N-1 and assume w>=2. Construct an interval order of macro-vertices, each replaced by a chain of exactly t elements. For two distinct macros, impose every element of the first chain below every element of the second if the first interval ends before the second starts. Otherwise the two macro chains are cross-incomparable. Choose a locally finite endpoint schedule with no coincident endpoints and at most w active intervals.

Every antichain contains at most one element per macro and the width is at most w. Interval orders have no two cross-incomparable comparable pairs: if macro intervals A<B and C<D and end(A)<=end(C), then A<D, a cross comparison. Any N-chain in the expanded poset visits at least two macros, since t<N. Two cross-incomparable N-chains would therefore yield the forbidden two comparable pairs of macros. This proves m_N<=1. Our schedule will have w simultaneous active macros and arbitrarily long chains, so both exact parameters hold.

At time zero have w active macros, p of them fully included in O and q=w-p excluded, where 1<=p<=w-1. Include all macros already ended and no macros not yet started. For the right half of the schedule:
* End each of the p initially included macros, replacing it immediately by a new macro not in O. No excluded macro is ended until these p end/start pairs are completed.
* Thereafter repeatedly end the oldest active macro and replace it by a new one, indefinitely. All active macros are now outside O.
For the left half, reverse time and exchange included with excluded, following the same prescription with q initially included in the reversed complement reference. Thus every macro interval has finite endpoints, endpoints have no finite accumulation, and the construction has exactly w active macros just before each end. All elements are variable: relative to the reference, inclusion of a rightward element forces only finitely many extra predecessors, and exclusion of a leftward element forces only finitely many extra successors. The finite-width ideal lattice has finite Hasse balls and covers.

A cut describes ideals by forcing all ended macros full, all unstarted macros empty, and allowing arbitrary prefixes of each active chain. Every finite-change ideal is represented at some cut: the latest start of a macro with any included element cannot be later than the earliest end of a macro with any excluded element, because that would contradict downward closure. Both extremal times exist for finite-change ideals, using local finiteness of endpoints and the reference cut. The cuts representing a given ideal form a contiguous interval. Consequently the ideals ever represented on the right of zero can be counted exactly once by their disappearance events (at the end of a macro whose prefix was not full); for bounded-radius counts no ideal persists forever because the forced fresh mismatch diverges. The analogous count on the left uses reversed time and complement. Ideals counted on both sides are precisely those at the central cut.

At a cut on the right, let f be the number of forced included elements outside O, i.e. t times the number of fresh macros ended. A disappearing ideal at an end event has a prefix of length 0,...,t-1 on the ending macro; the other w-1 active chains each have N=t+1 prefix choices. If the ending macro was in O, its contribution to distance is t minus its prefix length. If outside O it is its prefix length. Other active contributions, regardless of old/fresh label, have generating polynomial

    P(z)=(1+z+...+z^t)^(w-1)=sum_j a_j z^j.

Fix R>=wt. Each of the p old end events at f=0 contributes exactly t N^(w-1) disappearing ideals at distance <=R (maximum possible mismatch wt). Each fresh end event at f=0,t,2t,... contributes

    sum_{u=0}^{t-1} sum_j a_j 1{f+u+j<=R}.

Since f+u ranges over every nonnegative integer exactly once across these events, the fresh total is

    D(R)=sum_j a_j (R-j+1)
        =N^(w-1) (R+1-(w-1)t/2).

The sum over j is valid since R>=wt>=(w-1)t; the last equality uses the symmetry of the polynomial. The left contributes the same D(R) plus q t N^(w-1). Subtract the central-cut overlap, all N^w ideals (each at distance <=wt). Therefore

    |B(O,R)| = 2D(R) + w t N^(w-1) - N^w
             = N^(w-1) (2R+1),

as required. For w=1 a two-sided chain suffices. The construction is simultaneous in R, not a sequence of different centers. Finite witnesses for any prescribed R also follow by stopping each sweep once the forced mismatch exceeds R and ending the remaining active macros; this cannot affect previously counted R-ball ideals.

## 4. General-N radial lower bound from the same construction

The same block construction gives a useful explicit lower envelope for arbitrary nonnegative finitely supported weights c=(c_0,...,c_T). Set a_j as above, b_j=[z^j](1+...+z^t)^w, and

    D(c)=sum_{s>=0,j} a_j c_(s+j),
    M(c)=max_{f in {0,t,2t,...}} sum_{u=1}^t sum_j a_j c_(f+u+j),
    W(c)=sum_j b_j c_j.

By running the fresh-end cycle until a maximizing f, then ending all old macros with immediate replacement at that level, one obtains exact weight 2D(c)+w M(c)-W(c), with arbitrary p,q>=1. At t=1 this is the exact universal interval-order formula already proved. For t>1 it is only an attained lower bound in general; it need not maximize small spheres. For large balls the proof above shows it matches the universal upper bound. This distinction prevents extrapolating the interval-order formula to all thick-rank-one posets without proof.

## 5. Diagnostics and scope

[Exact checker](../sims/exact_directed_ball_agent13.py) independently enumerates directed profiles of random finite posets, computes m_N by exact packing, and enumerates each block-schedule ideal at its first appearance rather than by the disappearance calculation in the proof. Local PASS: 1,100 directed poset/modulus cases, 72,024 directional profiles; 38 block schedules, 494 sharp full-ball counts, 430,706 distinct ideal appearances. There is no computational premise. The results are new companion claims pending independent review and external priority; they do not resolve a new numbered original.
