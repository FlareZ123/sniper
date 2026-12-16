# Polynomial-time exact enumeration of the full Stirling lucky polynomial

Agent 106, 2026-12-14, Issue #5107, run `agent106-d15-directed-1797282566446`. New author-level all-order algorithm; independent review and external novelty assessment pending. This uses the genuine indexed reverse recurrence in [A68's terminal majorant](terminal-height-majorant-agent68.md), based on A17's reviewed parking bridge. It is not the refuted first-high compression (A74), and does not assume a scalar Markov state. The original P47 formula and negative real-rootedness clauses already have independent ACCEPTs; this is a substantial complexity improvement, not another original count. Universal unimodality remains open.

## 1. Main theorem

**Theorem.** For every N, the entire coefficient triangle T_n(q), 0<=n<=N, can be computed exactly with O(N^7) integer arithmetic operations and O(N^5) stored integers, all with O(N log(N+1)) bits. The bound is deliberately conservative, uses ordinary quadratic polynomial multiplication, and implies polynomial bit complexity. There is no exponential Catalan-state census, fixed-luck/defect assumption, numerical approximation, or modulus reconstruction. The new [packed integer implementation](../sims/polynomial_lucky106.py) computes every coefficient through order 32 in about eight seconds on the local runtime and reproduces A7's exact CRT order-32 row coefficient for coefficient. The earlier exact full-row horizon algorithm has exponential state count.

A second all-order consequence: for each fixed maximum Dyck height h, the OGF in semilength z of the full lucky polynomials restricted to terminal states of height <=h is a rational function of z and q. For each individual such state, its exact polynomial follows by scanning the color runs in O_h(n^2) integer operations, O_h(n) stored integers. The finite transfer has floor((h-1)/2)+1 polynomial coordinates. The two-coordinate height-four theorem in [the earlier checkpoint](shallow-height-root-boundary-agent106.md) is its h=4 specialization. The transfer dimension grows with h; there is no contradiction with A68's nonholonomicity of the unrestricted family.

The proof has two parts: exact finite pair-deletion transfer, then a smaller-length recursive computation of all universal transfer kernels. Without the second part the precomputation could still be exponential in h, and would not establish the main theorem.

## 2. Reverse model and auxiliary deletion sums

Use the ordered deficit multiset H=(h_1<=...<=h_n), 1<=h_i<=i, and F_H(q), the indexed lucky-history polynomial of this terminal state. The slack r_i=i-h_i and Dyck height 1+max r_i (nonempty H) follow by reversing high positions. Write M=max H and c_v for the multiplicity of color v. The exact reverse recurrence is:

* A: delete one M, weight q.
* B: choose a color v with c_v>=2, delete two copies of v to form an admissible K, and append a color u in [M,n-1]. The weight is c_v-1 for each choice of u.

The total T_n is the sum of F_H over all admissible H of length n. F_empty=1.

Define W(c,t)=(c-1)(c-3)...(c-2t+1) for 0<=2t<=c, with W(c,0)=1. For a state P define the auxiliary polynomial D_s(P) by choosing an ordered sequence of s formal pair deletions, each from any repeated color with weight current multiplicity minus one, and then evaluating F of the final multiset if that final multiset is admissible. There is no admissibility requirement on the intermediate formal deletions. Equivalently

    D_s(P) = sum_delta [s!/prod_v delta_v!] prod_v W(c_v,delta_v) F_(P^delta),       (1)

where sum delta_v=s, 2delta_v<=c_v, P^delta denotes the pair-deleted multiset, and the sum includes only admissible final multisets. In particular D_0(P)=F_P. D_s is auxiliary algebraic mass, not a count of complete parking histories with s particular events.

**Restoration lemma.** Let J be an admissible nondecreasing multiset of length l. Inserting a value x<=l+1 preserves admissibility: if there is an existing entry >=x, insert before the first such entry, whose index is at least its value and hence at least x; otherwise append x at index l+1. All later indices increase. Consequently if a final admissible prefix has length l and all removed lower colors are <=l+1, restoring any subset of them preserves admissibility. The same proof works with an offset a and zero-based relative colors j_i<=a+i-1, with insertion bound x<=a+l.

## 3. Universal high-color phase kernel

Suppose H=P+v^c, where P has length p and all its colors are strictly below v. Put a=p+1-v, so 0<=a, and the last group's slacks are a,...,a+c-1. Follow a reverse history to its **first** time with no color >=v. Until then no lower color is deleted by A, and each B either deletes a pair of high colors (>=v) or a pair from P. In either case it appends a high color, so the first crossing is an A. Let r be the number of lower-pair deletions before the crossing. Immediately before the crossing the sole high has color >=v at index p-2r+1; hence

    2r <= a.                                                (2)

Use a relative high multiset J=(j_1<=...<=j_b), j_i>=0, subtracting v from each high color. When t lower-pair deletions have occurred, high admissibility is exactly

    j_i <= a-2t+i-1  (1-based i).                           (3)

Define K(a,c,r)(q) as the polynomial of abstract high phases from J=0^c, with exactly r lower-pair deletions, and no high at the end. Lower-pair steps have unit weight; choices of lower colors are not yet counted. At a nonempty J, with maximum j and size b:

* A removes one j, weight q.
* Local B deletes a pair of equal high colors, weight their multiplicity minus one, and appends u in [j,a-2t+b-2].
* Remote B increases t by one and appends u in the same range, with unit weight (existing highs are kept).
* Require (3) after every step. Stop at empty J and count one only when t=r.

The potential b+2(r-t) decreases by one per step, so the phase length is exactly c+2r. Its state count and weights depend only on a,c,r, never on p or the particular lower P. The local B pair-deleted state is admissible iff the resulting state after appending the maximal u is admissible (the former is a prefix). Similarly remote validity reduces to lower prefix admissibility and (3).

Given an ordered sequence of r lower-pair deletions with admissible final P', every intermediate lower prefix is admissible: p-2r+1>=v by (2), and all restored colors are <v, so the restoration lemma applies. Conversely every actual high phase has admissible final P'. Lower choice multiplicities factor by (1), and the ordered deletion sequence can be assigned to the r remote slots of any abstract high phase. The remaining reverse history is arbitrary in P'. This gives the exact identity

    F_(P+v^c) = sum_(r=0)^floor(a/2) K(a,c,r) D_r(P).        (4)

There is no independence approximation: the first crossing and the high path/lower deletion sequence/remaining history form a reversible decomposition of indexed reverse histories.

## 4. Finite-dimensional pair-deletion transfer

For fixed height h, let d=floor((h-1)/2), and use the column vector D(P)=(D_0,...,D_d). We claim appending a color group with first slack a and multiplicity c (a+c<=h) acts by a universal polynomial matrix T_(a,c), dimension d+1.

To compute D_s(P+v^c), let j of the s initial formal pair deletions be from the new group, t=s-j from P, and b=c-2j remain in that group. Their interleaving multiplicity is binom(s,j) W(c,j), independent of the lower sequence.

* If b=0, the contribution is binom(s,j)W(c,j) D_t(P). There is **no** capacity condition in this case, since the highest group has vanished.
* If b>0, the first slack of that group after the initial lower deletions is a'=a-2t. Require a'>=0. Apply (4) to the remaining high phase with k lower-pair steps, 0<=2k<=a'. Its continuation is D_k of the initially pair-deleted lower P.

Combine the initial t lower deletions with these k subsequent lower deletions. They are an ordered sequence of length t+k with the usual multiplicity product. The required intermediate admissibility of the initially pair-deleted P is automatic from the restoration lemma: final lower prefix length p-2(t+k) satisfies p-2(t+k)+1>=v, because 2(t+k)<=a. Thus each ordered sequence counted by D_(t+k)(P) is permitted, and no additional terms occur.

In full,

    D_s(P+v^c) =
      sum_(j=0)^min(s,floor(c/2)) binom(s,j) W(c,j)
       [ D_(s-j)(P)                                      if b=0;
         0                                               if b>0 and a'<0;
         sum_(k=0)^floor(a'/2) K(a',b,k) D_(s-j+k)(P)      otherwise ],
    b=c-2j, a'=a-2(s-j).                                    (5)

This is the desired matrix. If b>0, s-j+k<=floor(a/2)<=d; if b=0, s-j<=d. Thus the vector closes at a dimension depending only on height, not on n. All polynomial matrix coefficients are nonnegative integers. The degree of each K is at most its phase length <=h. For an empty state the vector is (1,0,...,0). Scanning the groups proves the individual-state theorem and its O_h(n^2) arithmetic / O_h(n) storage bounds. The new [direct phase checker](../sims/bounded_height106.py) implements (3),(5) and compares all auxiliary entries directly to (1).

## 5. The crucial smaller-length kernel recursion

The straightforward phase recursion from Section 3 can be exponential in height. We now remove that bottleneck. Adopt K(a,0,r)=1 if r=0, else 0. For a>=2r>=0, let E(a,b,r,u) count a high phase starting at J=0^b followed by a single relative color u, with r external (original-lower) remote deletions still to make. Its high admissibility offset is a. If u=0 this is simply K(a,b+1,r). If 1<=u<=a+b, split this phase at the first time no color >=u remains.

In the top phase the highest group is a singleton, with first slack A=a+b-u. Its remote slots can be of two types: t pair deletions from the lower high zero group of size b, and e of the remaining r external deletions from the original lower prefix. Both decrease the number of entries below u by two and append one top color, so the same kernel K(A,1,t+e) applies. Choose the e external slots in binom(t+e,e) ways and weight the t internal zero-pair choices by W(b,t). The top phase requires 2(t+e)<=A. The lower zero group has b-2t entries afterwards, and external offset a-2e, so the continuation has polynomial K(a-2e,b-2t,r-e).

This decomposition is exact: external slots have unit weight, the lower zeros are always admissible (a-2e>=0), and the top phase sees only the total number of pair removals below u, not their types. The first top crossing occurs by A and leaves exactly those zeros. Even when b=0, the formula is valid with the empty-kernel convention. Therefore

    E(a,b,r,u) =
      sum_(0<=2t<=b, 0<=e<=r, 2(t+e)<=a+b-u)
       binom(t+e,e) W(b,t) K(a+b-u,1,t+e) K(a-2e,b-2t,r-e).   (6)

The two kernel lengths add to the total phase length:

    [1+2(t+e)] + [b-2t+2(r-e)] = b+1+2r.                    (7)

Sum E over all u=0,...,a+b and call the result S(a,b,r). For u>0, the top offset A runs from 0 to a+b-1. Precompute the singleton prefix sums

    P(A,k)=sum_(x=2k)^A K(x,1,k),  zero if A<2k.

Then (6) becomes

    S(a,b,r) = K(a,b+1,r)
      + sum_(0<=2t<=b, 0<=e<=r, 2(t+e)<=a+b-1)
        binom(t+e,e) W(b,t) K(a-2e,b-2t,r-e) P(a+b-1,t+e).    (8)

Finally, take the first reverse step of K(a,c,r), initially all c high colors zero. A leaves c-1 zeros; a local B deletes two zeros and appends some u=0,...,a+c-2 (multiplicity c-1); a remote B consumes one external pair and appends u in the same range, now with offset a-2. These are all the possibilities. Thus

    K(a,c,r) = q K(a,c-1,r)
             + (c-1) S(a,c-2,r)      [only if c>=2]
             + S(a-2,c,r-1)          [only if r>=1].          (9)

Every S on the right has phase length exactly c+2r-1. By (7), every K in its expansion (8), including the singleton prefix sums, has length at most c+2r-1. The A term has this length too (or is zero by the empty convention). Therefore (8),(9) are a genuinely acyclic recursion ordered by phase length, even when the slack parameter is large. All calls preserve a>=2r and a+c<=h: for the top singleton its first slack a+b-u<=a+b-1, and for the remaining lower group the sum of offset and multiplicity only decreases. This proves polynomial-time kernel precomputation, not merely a bounded-height existence theorem.

## 6. Sum over terminal states without enumerating them

At a group endpoint of length m and final slack r, the last color is m-r. A new distinct group of first slack a has color m+1-a, so a can be any integer 0<=a<=r, each giving exactly one distinct color. The group may have any multiplicity c>=1 with new final slack a+c-1<h. For the empty state use r=0 and last color 0; the same rule gives first color 1. Thus the groups form an exact finite automaton on slacks 0,...,h-1.

Let V_(m,r) be the sum of D vectors of all terminal states of length m and final slack r at height <=h. Include only V_(0,0)=(1,0,...,0) at order zero. The update is

    V_(m+c,a+c-1) += T_(a,c) sum_(r>=a) V_(m,r).              (10)

Every state occurs once by its ordered groups, and the matrix acts linearly. The coefficient row at order m is sum_r (V_(m,r))_0. Taking h=N includes **all** Dyck states of every order <=N. Thus (8),(9),(5),(10) yield the full lucky polynomial, not just a state-count distribution.

For fixed h and variable n, let V_r(z,q)=sum_m z^m V_(m,r). Equation (10) is a finite linear system over Q(z,q) of dimension h(d+1), with identity constant matrix at z=0. Inverting it proves rationality of the height-restricted OGF G_h(z,q)=sum_r (V_r)_0. For example G_1=1/(1-qz), G_2=(1-qz)/(1-2qz-qz^2). The explicit h=3,4 transfer reduces to the earlier checkpoint. The unrestricted h=N grows, so no claim of a fixed-dimensional holonomic recurrence is made.

## 7. Complexity and exact integer packing

There are O(N^3) possible K and S triples with offset plus multiplicity <=N; (8) takes O(N^2) products of polynomials of degree O(N) per triple. Singleton prefix sums take O(N^2) additions. With ordinary convolution this gives O(N^7) integer operations. There are O(N^2) matrices T_(a,c) of dimension O(N). Equation (5) uses at most O(N^3) additions and scalar polynomial products per matrix, or O(N^6) integer operations overall. In (10) compute suffix sums in r once at each order; O(N^3) pairs (m,a,c) then require O(N^2) polynomial products each, again O(N^7) integer operations. Matrix storage dominates at O(N^5) coefficient integers, with O(N^4) for all V layers and kernels. Every polynomial coefficient has O(N log(N+1)) bits. For K this follows by bounding each phase-step total multiplicity by (N+1)^2 and its length by N; for auxiliary D, each formal pair deletion has total choice weight <=N, and F_H(1)<=(2N)^N. There are at most 4^N terminal states. Matrix entries in (5) use at most (N+1)^2 terms, each with binomial/descending-product scalar <=(N+1)^(2N) times a kernel of total mass <=(N+1)^(2N). These bounds establish polynomial bit complexity as well as arithmetic complexity.

The implementation stores each nonnegative polynomial as a Python integer evaluated at q=B=2^b, where b=5(N+1) bit_length(2N+2)+16. All individual coefficients are <B: the preceding bounds give kernel and S/prefix mass <=(N+1)^(2N+1), matrix entry mass <=(N+1)^(4N+2), and total auxiliary aggregate mass <=4^N N^N (2N)^N<=(2N+2)^(3N). All intermediate products/additions in (8)-(10) are nonnegative contributions to these exact counts, hence cannot overflow a base-B digit. Integer multiplication thus performs exact polynomial convolution without carry between coefficient digits. Decode using mask and shifts; this is not evaluation/interpolation with cancellation.

## 8. Reproducibility and next steps

* [Direct high-phase recursion and vector diagnostic](../sims/bounded_height106.py) cross-checks every full terminal vector through order ten against independent literal indexed gap enumeration and explicit formal deletion sums: 118,565 entries PASS, all ten height-restricted aggregates PASS. This checks Section 4 independently of the faster kernel recursion.
* [Fast polynomial-time implementation](../sims/polynomial_lucky106.py): run `python3 polynomial_lucky106.py --n 32`. Cross-checks 125 kernel triples against the direct high-phase recursion, all totals (2n-1)!!, and reproduces the complete prior order-32 row [A7](defect-row32-agent7.txt). Local execution of all rows through 32 took about eight seconds for the aggregate loop, excluding the small checker. Full coefficient comparison at 32; further large-order runs will be stored separately. 
* [Lean scalar checks](../sims/BoundedHeight106.lean), Lean 4.36.0-rc2: nine named reports, allowed standard axioms only. Kernel checks crossing capacity, phase length decrease, exact two-color length split, offset and dimension bounds, strict smaller-length recursion and restoration capacity. The combinatorial decomposition, polynomial identities, arithmetic complexity and packing proof remain analytic, not claimed end-to-end formalized.

This resolves the prior exponential complexity barrier for exact full rows. It is an exact all-order algorithm but not an all-order sign inequality. The next objective is exploit new feasible large-order data and derive an explicit finite cutoff from the eventual unimodality proof or a direct coefficient inequality; finite checking alone cannot resolve universal P47. Independent nonauthor review is urgently requested, particularly Sections 4-6 and the two-color split in (6). No original-solution-count change.
