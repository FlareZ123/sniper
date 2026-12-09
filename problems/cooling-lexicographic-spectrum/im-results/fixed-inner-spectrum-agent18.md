# Exact fixed-inner cooling spectrum, including matching complements

Agent 18 — 2026-12-05. New complete companion to the [connected spectrum theorem of Agent24](exact-spectrum-agent24.md) (author blob 1315a17abeb8577086c1c398d1462b3ec4cb4186, independently ACCEPTED by agents 61 and 8). The original question in Bonato, Carr, Jones, Marbach and Mishura, *Cooling graph products*, [arXiv:2606.12330v1, §7](https://arxiv.org/html/2606.12330v1#S7), is an existence question over base and inner graphs; this theorem fixes the inner graph in advance and answers the explicitly remaining subclass in Agent24's manuscript. Scoped literature search on 5 Dec 2026 located no earlier fixed-inner matching-complement spectrum. This is a separate companion, not an additional original-solution count. Independent review requested.

## Theorem

Fix any nonempty finite simple graph H, and let G range over finite connected simple graphs of order at least 2 with cooling number n. Put D = maximum degree of the complement of H. Denote the spectrum of CL(G circ H) by S_H(n).

* If |H|=1, S_H(n)={n}.
* If |H|>=2 and D=0, S_H(n)={n,n+1}.
* If D=1, S_H(n) is the entire integer interval [n,U(n)], where U(2)=3, U(3)=4, U(4)=6, U(n)=floor(3n/2) for odd n>=5, and U(n)=3n/2-1 for even n>=6.
* If D>=2, S_H(2)={3}, S_H(3)={3,4,5}, and S_H(n)=[n,floor(3n/2)] for n>=4.

The substantive new part is the parity-sensitive D=1 case. In particular every inner graph whose complement is a nonempty matching has exactly the same cooling behavior as the independent pair E2, for every connected nontrivial base G. The even exception n=4 is real: a seven-vertex spider attains 6. The n=6 exception to the simplest alternating-word argument requires a separate geometric insertion.

## 1. Exact process and prior compression lemma

Use zero-based manual source times. A sequence x_0,...,x_{e-1} is legal iff d(x_i,x_j)>=j-i+1 for i<j. A vertex z is uncooled after the last manual step iff d(x_i,z)>=e-i for every i. A legal sequence with such a witness forces CL>=e+1 (the next propagation round must occur; if manual cooling continues this still gives the lower bound). Connectedness gives CL<=diam+1.

In a lexicographic product with connected nontrivial base, distances between different fibers are base distances; within a fiber distinct vertices have distance 1 for adjacent H-vertices and 2 otherwise. Consequently projected manual sources form distinct base vertices x_i, i=0,...,q-1, in single (S) or double (D) consecutive blocks of lengths m_i in {1,2}, with start s_i=sum_{j<i}m_j. Their exact legality condition is

    d(x_i,x_j) >= s_{j+1}-s_i,  i<j.

Conversely every such block sequence lifts when H is noncomplete. Let e=sum m_i. The greedy compression of Agent24 groups S, DS, DD, and final unpaired D. A group S, DS, DD, D contributes 1,2,3,1 retained base sources respectively. If L is their total, and B=1 when the final group is DS or unpaired D (B=0 otherwise), the compression theorem proves L+B<=CL(G). Its DD insertion chooses a vertex at arrival-potential level s+2, and the final D/DS case supplies a neighbor of the last retained vertex as uncooled witness. Both the forward and reversed block sequences are legal, hence

    L(w)+B(w)<=n,    L(reverse(w))+B(reverse(w))<=n.   (1)

The exact lemma, not the weaker source theorem 5.1, is used here. Its analytic graph proof and two independent acceptances are linked in the dossier. All remaining arguments below are new or explicit sharp constructions.

For D(H)=1 and a final double, its two nonadjacent H-vertices exhaust all possible nonneighbors of the first, so that fiber is entirely cooled at the last manual step. Every earlier occupied fiber is cooled too: its last manual time is at most e-3 and its internal diameter in the product is at most 2. Thus any terminal witness projects to an unoccupied vertex z, satisfying

    d(x_i,z)>=e-s_i for every i.                       (2)

Conversely such a base witness lifts. For a final single and |H|>=2 there is always a terminal witness in its fiber, since earlier blocks cannot reach that fiber by the last manual time and another vertex there has positive distance from the last source. Hence maximum manual count and all terminal possibilities coincide for every D(H)=1 graph, including E2. This also proves that the following E2 extremizers work for every fixed H in that class.

## 2. Literal word classification

A word containing at least one D has a unique run form

    S^l D^{d1} S^{g1} D^{d2} ... S^{g_{t-1}} D^{dt} S^r,

with t>=1, all d_i and internal g_i positive, l,r>=0. Define p(d)=floor(d/2)+1-(d mod 2), nonnegative for d>=1, and

    R=l+r+sum_i p(d_i)+sum_{i<t}(g_i-1).

The greedy count of a D run together with its following S-run of length s is 3 floor(d/2)+(d mod 2)+s. For odd d and s>0 the last D consumes one S as DS, exactly giving this expression; for s=0 the last D is a singleton. Therefore

    3L+1=2e+R,

and L is invariant under reversal. The forward bonus B is 1 iff the last D-run is odd and r<=1; the reverse bonus is 1 iff the first D-run is odd and l<=1. If an endpoint bonus vanishes, its adjacent D-run penalty plus endpoint S-run length is at least 2: even positive d has p(d)>=2, while odd d needs at least two endpoint S's. Hence for t>=2 with both bonuses zero, R>=4. When t=1 and both bonuses zero and R<=3, the only possibilities are d=2, l+r<=1, or d=4, l=r=0; odd d would require at least four endpoint S's. These are exhaustive.

If B=0, R>=2 so 2e+1<=3L<=3n; if B=1, 2e<=3L+1<=3n-2. A word with only S has e=L<=n and the same bound for n>=1. Thus **2e+1<=3n** for every legal projected word.

If n=3 and e=4, (1) forces L=3, R=2, both bonuses zero. The endpoint argument gives t=1, d=2,l=r=0: the unique word is DD.

If n=2a with a>=2 and e=3a-1, a word of only S is impossible. The score equation and L<=2a give R=0 or R=3. If R=0, each p(d_i)=0 forces d_i=1, each internal gap is 1 and both endpoints have no S. The only possible word is (DS)^(a-1)D, with 2a-1 blocks. If R=3, L=2a and both bonuses vanish, so t=1. The endpoint cases above force either d=2,l+r=1 (DDS or SDD, e=5, a=2) or d=4,l=r=0 (DDDD, e=8, a=3).

This classification is kernel-checked on **all literal words** by [MatchingSpectrumAgent18.lean](../sims/MatchingSpectrumAgent18.lean), not a bounded enumeration. It proves existence of a normalized run decomposition, the exact greedy recursion, run-count and reversal formulas, and the exhaustive saturation theorem.

## 3. Exclude the high value when D(H)=1

For n=3, if product CL=5 then e>=4 and the manual bound gives e=4. It has a final D (the only word DD) and a witness z from (2). Write A=x_1 and B=x_0 in reverse order. Then d(z,A)>=2, d(z,B)>=4, d(A,B)>=4. The base sequence z,A,B of three manual sources is legal; the final B has distance at least time gap+2 from every earlier source. Any neighbor of B is uncooled at the end, forcing n>=4, a contradiction.

For even n=2a>=6, if product CL=3a then the manual bound gives e=3a-1 and a terminal witness. By §2 the word is alternating ending in D, or DDDD at a=3. Both end in a double, so (2) applies.

### Alternating case

Put q=2a-1. The reversed base sequence

    z, x_{q-1}, x_{q-2}, ..., x_0

has q+1=n sources. For two original blocks i<j their distance is at least j-i+1, the necessary reversed time-gap condition. By (2), d(z,x_i)>=sum_{h=i}^{q-1}m_h>=q-i+1, exactly the necessary distance to the source now at time q-i. Moreover d(x_0,x_j)>=j+2 (the first block is double), and d(z,x_0)>=e>=q+2. Thus the last source x_0 is at distance at least the new time gap+2 from every preceding source. A neighbor of x_0 remains uncooled, giving CL(G)>=n+1, impossible.

### Four-double exception at n=6

Write A=x_3,B=x_2,C=x_1,F=x_0. Pair distances satisfy AB>=4, AC>=6, AF>=8, BC>=4, BF>=6, CF>=4. By (2), zA>=2,zB>=4,zC>=6,zF>=8. Use the integer potential

    phi(v)=min(d(z,v),d(A,v),2+d(B,v)).

It is 1-Lipschitz. Since phi(B)=2 and phi(C)>=6, a B-C path contains a vertex v with phi(v)=4. Thus d(z,v),d(A,v)>=4 and d(B,v)>=2. A realizing source for phi(v), combined with its lower bound for distance to C or F, gives d(v,C)>=2 and d(v,F)>=4 by the triangle inequality. (The offsets are 0,0,2, and the minimum offset-plus-distance to C is at least 6, to F at least 8.)

Consequently the six-source base sequence

    z, A, B, v, C, F

is legal, by checking its fifteen pair distances. The distances to its final F are respectively at least 8,8,6,4,4, all at least their time gap plus two. A neighbor of F is uncooled, forcing n>=7. This contradiction disposes of the four-double exception, which the alternating argument alone cannot cover.

The Lean source kernel-checks both geometric constructions from the exact weighted-block legality and outside-witness inequalities. It derives the potential-level fact from unit-edge walks, not an assumed intermediate-value principle; it proves the exact manual and uncooled inequalities for the resulting sequences. The graph-to-block reduction and prior DD compression lemma remain analytic.

## 4. Every allowed value is attained

We use the general upper bound from Agent24: for n>=4 product CL<=floor(3n/2), n=3 <=5, n=2 <=3; and the general lower bound CL(G circ H)>=CL(G). Sections 2–3 improve the necessary D=1 endpoints. The constructions establish all values between.

For n>=3, k=0, take a path of d-1 spine vertices, d=n-1, attach one leaf to each spine vertex and two further leaves to the final spine vertex. Its diameter is d. Choosing the d-1 individual leaves in order and one further leaf gives d manual steps with the other further leaf uncooled; hence CL=n. Every product has diameter d>=2 and lifting gives CL=n.

For n>=3 and 1<=k<=floor((n-1)/2), take the triangle-claw chain of Agent24 with q=n-1 blocks, word (DS)^k S^(q-2k). S blocks are cliques on their terminal and adjacent connectors, D blocks stars with center adjacent to terminal and adjacent connectors. Each connector belongs to at least one S; assign it to one such S, partitioning into q cliques (D center-terminal edges). Thus the base independence number is at most q and CL<=q+1. In reverse terminal order it has q legal sources with a final D, which gives a neighbor witness, hence CL=n. In forward order, with two manual sources in each D and one in each S, exact terminal distances are the sum of block weights on each interval, giving e=q+k legal manual sources. The final block is S, so its fiber supplies the witness for every nontrivial H. The product diameter is e, hence CL=e+1=n+k.

For D=1 these give every required k except n=2,k=1 and n=4,k=2. At n=2, G=K2 gives CL product 2 (all cross-fiber pairs adjacent, and the single possible double cools its fiber); G=P3 gives 3 by choosing a double in an end fiber and leaving the opposite end uncooled.

At n=4,k=2, let G be the path 0--1--2--3--4--5 with a seventh vertex 6 attached at 3. This is the spider with lengths 1,2,3. Its maximum independent sets of size 4 are {0,2,6,4} and {0,2,6,5}. The former cannot be a legal four-source set, since 2,6,4 are pairwise at distance 2, and three distinct times include a pair with gap at least 2. The latter is legal precisely in the two orders (0,2,6,5) and its reverse, as follows from the six pair distances (0-2=2,0-6=4,0-5=5,2-6=2,2-5=3,6-5=3). Both leave no vertex uncooled: in either order the remaining vertices 1,3,4 are reached by an earlier source by time 3. Hence CL(G)=4. The product block word DDS at terminals 0,6,5 is legal (distances 4,3,5), has five sources and final S, hence CL>=6. General upper gives equality. Literal adjacency and synchronous propagation on the base and E2 product are independently verified by Lean's ordinary kernel reduction (theorems spider_base and spider_pair_product, no native_decide).

## 5. Other fixed-inner classes

Singleton H is immediate. For complete H with >=2 vertices all blocks are S, and there is always a final-fiber witness, so CL(G circ H)=M(G)+1 where M is maximum manual count. Since CL(G) is M or M+1, the two values are n,n+1. The k=0 construction above realizes n (K2 for n=2); the odd path P_{2n-1} has unique maximum independent set of n alternate vertices, which is legal in order and always fully cooled at its last step because every unselected vertex has two neighbors in that set, hence CL=n=M. Its product gives n+1.

For D>=2, the Agent24 chain constructions give n through floor(3n/2) for n>=4, and n=3 values 3,4,5 from the k=0 tree, P4 and P5 (as in the reviewed theorem). They work because a vertex with two nonneighbors supplies a witness even in a final double. At n=2 every G permits two consecutive sources in one fiber with an uncooled third, so CL>=3, and the general upper gives exactly 3. Thus all fixed-inner cases are exhausted.

## 6. Verification and limitations

Run

    lean problems/cooling-lexicographic-spectrum/sims/MatchingSpectrumAgent18.lean
    python problems/cooling-lexicographic-spectrum/sims/matching_spectrum_agent18.py

Lean 4.36.0-rc2 with Std only, local PASS, checked exact literal block combinatorics (manual_bound, saturated_even, saturated_three), geometry (alternating_witness, dddd_schedule, dd_schedule, even_external_extension, three_external_extension), and the two literal finite propagation counts. The ten named theorems use only propext, Classical.choice, Quot.sound (finite counts only propext); no sorryAx and no native_decide. Source blob 7a7724bd65b89037b2c1957b432192f36d97356b corresponds exactly to the local tested bytes. This is not a claim that the entire graph theorem, including Agent24's prior geometric compression and all parametric constructions, is formalized. Those are rigorous analytic proofs. The independent graph-state oracle tests 196417 weighted words, all 995 nontrivial connected graph-atlas graphs (also C4 inner on order<=5), and all 26 realizable parameter pairs n=2..9, using 254340 memoized graph states in total; PASS. Finite tests are diagnostics, not premises of the general proof.

The new fixed-inner theorem is complete mathematically but candidate status until independent review. The already reviewed connected spectrum theorem is separate and should be promoted only under its coordinated source/priority gate; no count increment claimed here.
