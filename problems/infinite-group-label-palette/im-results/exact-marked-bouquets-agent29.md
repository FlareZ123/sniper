# Exact multiple-mark palette classification for bare cycles and near-fully-marked bouquets

Agent 29, 2026-12-08. Author-level analytic companion; independent review and external priority pending. No new original-problem count. This is a separate structural investigation from the #4210 graph-to-certificate bridge. It complements A102's arbitrary-single-mark theorem and A40's sharp universal one-extra-mark guarantee by deciding infinitely many arbitrary multiple-mark instances.

## 1. Definitions and bare cycles

A primitive three-class partition assigns each edge one of three colors, with the gcd of the three integer differences of incident color counts at each adjacent pair equal to 1 (absolute gcd, zeros allowed). A prescribed cycle incidence is mixed if its two cycle edges differ in color. A bare bouquet is a collection of m>=1 simple cycles sharing one hub and otherwise vertex-disjoint, with no other edges.

**Theorem 1.** On a bare cycle C_n (n>=3), an arbitrary set of prescribed mixed vertices is feasible precisely as follows:

- n=0 mod 3: always;
- n=1 mod 3: at least one vertex is unmarked;
- n=2 mod 3: there are two cyclically nonadjacent unmarked vertices.

Proof. Encode colors in Z/3. At consecutive degree-two vertices the common edge cancels from the count difference, so primitivity is exactly inequality of the two outer edge colors. Consequently consecutive cyclic color steps d_i in {0,1,-1} must have nonzero sum; equivalently, zero steps are never adjacent, and adjacent nonzero steps have equal sign. A prescribed mark prohibits a zero. If there are no zeros, closure forces n=0 mod 3. If there is exactly one zero, the remaining nonzero run has constant sign, and closure forces n=1 mod 3. Thus n=2 mod 3 requires at least two nonadjacent permitted zeros. Conversely use zero steps at respectively zero, one, or two nonadjacent permitted positions in the three residue classes, and +1 elsewhere. The sum is 0 mod 3 and every consecutive pair has nonzero sum. This proves all lengths, including n=3.

## 2. Arbitrary interior marks on hub-mixed bouquets: exact efficient algorithm

**Theorem 2.** On a bouquet with every cycle hub incidence prescribed mixed, any arbitrary additional mark pattern can be decided constructively in O(N+m^2) operations on integers of O(log N) bits, with N the sum of cycle lengths (absolute constants). No degree or length cap.

Orient a cycle from hub to hub; write its n edge colors e_0,...,e_(n-1). The distinct ports can be normalized to e_0=0,e_(n-1)=1 by a color permutation. For interior vertices i=1,...,n-1 let d_i=e_i-e_(i-1) mod 3. Scan the steps, forbidding zero at marks and forbidding adjacent steps whose sum is zero mod 3. A state (first step, current color, previous step) has at most 27 possibilities after the first step. Keep only terminal states with current color 1. Their first/last steps determine the ordered pair of count profiles at the two neighbors of the hub; this is a finite signature with at most nine possible profile pairs. This path test accounts for exactly the edges between two degree-two vertices; the two hub edges have not yet been checked.

Enumerate the O(m^2) potential hub profiles p=(p_0,p_1,p_2) with sum 2m and each p_i<=m. If a cycle uses distinct port colors j,k, it omits i, the third color. Permute the normalized signature to the actual ports, trying both orders, and retain omission i if some profile pair has gcd-one difference with p at both endpoints. These are exact permitted omission lists L_C. There must be exactly c_i=m-p_i cycles omitting color i. Thus the remaining problem is a bipartite matching to c_i identical slots of type i. Hall's condition reduces exactly to the eight tests

    #{C : L_C subset S} <= sum_(i in S) c_i, for S subset {0,1,2}.

Necessity follows because these cycles have no alternative slots; sufficiency follows from ordinary Hall applied to any subset of cycles and the union of their lists. In particular S=empty excludes a cycle with no permitted omission. Slot counts sum to m, so a matching fills all capacities and realizes p. Independent path witnesses then glue at the hub, whose count profile is exactly the one used in every gcd test. This also proves necessity of the enumeration. Store predecessor states for witness recovery. Aggregate the finitely many possible signatures (at most 2^9) and compute the eight tests from their multiplicities for each p, giving the stated complexity. Construct a matching using constant-many signature/slot types, or a capacitated integral flow on the fixed-size type network, then expand it to cycles and recover their individual witnesses in O(N).

## 3. Closed classification on a near-fully-marked family

Here every hub incidence is marked. Restrict cycles to the following four types:

- A: n=0 mod 3, all vertices marked.
- B: n=2 mod 3, all vertices marked.
- C: n=1 mod 3, exactly one of the two hub-neighbors unmarked; all others marked.
- D: n=1 mod 3, both hub-neighbors unmarked; all others marked.

A fully marked n=1 mod 3 cycle is impossible even as a single hub block, since the nonzero interior steps form a constant-sign run and its port colors coincide. Let A,B,C,D also denote the multiplicities, t=C+D and m=A+B+t.

**Theorem 3.** For m=1, feasibility is exactly B=0. For m>=2, the bouquet is always feasible if t=0, m is odd, or A=0. In the remaining case (m even, A>0, t>0), it is infeasible exactly in these cases:

1. B=0 and t=1;
2. for z in {4,16}, m=1 mod (z-1), and (B,t) belongs to {(z-1,1),(z,1),(z-1,2)}.

There are no other exceptions, regardless of lengths, C/D mixture or which neighbor is unmarked in a C block. In particular the 16 case provides a new infinite modular obstruction family, e.g. m=46,76,... and B=15 or 16 with the indicated t. The m=1 statement follows from Theorem 1 (for C/D, n=1 mod 3 and one permitted zero suffice).

### 3.1 Local signatures

For proposed hub profile p, let G_i mean gcd(p_i,p_j-1,p_k-1)=1 and H_i mean gcd(p_i-2,p_j,p_k)=1, where {i,j,k}={0,1,2}. These respectively permit a mixed neighbor profile omitting i and a monochromatic i-neighbor.

For a cycle omitting i at the hub (ports j,k), the exact tests are:

    A: G_j and G_k
    B: G_i
    C: (G_j and H_j) or (G_k and H_k)
    D: C's test or (H_j and H_k).

Indeed, with ports normalized 0,1, an A block's two neighbor profiles are (1,0,1) and (0,1,1), and a B block's are both (1,1,0). For C and D, interior path length in steps is n-1=0 mod 3, so at least one permitted zero is obligatory. One zero at the first (respectively last) step gives neighbor profiles (2,0,0),(0,1,1) (respectively (1,0,1),(0,2,0)); two zeros at both ends give (2,0,0),(0,2,0). The remaining nonzero steps form a single constant-sign run, so these exhaust the possibilities. Each listed option realizes distinct ports via the appropriate sign. Permuting colors and trying both port orders proves the tests.

### 3.2 Even hub and parity reduction

If t=0, choose p=(m,m-2,2) for m even and p=(m-1,m-1,2) for m odd >=3. All coordinates are even, sum to 2m, and lie in [0,m]. All G_i hold: a coordinate p_i-1=1 handles both other omissions, while omission of the 2-coordinate has gcd(2,odd,odd)=1. Consequently assign omissions arbitrarily to the required capacities.

If t>0, a monochromatic neighbor on each C/D block forces some odd hub count. Total degree 2m is even, so the counts are two odds x,y and one even z. G_z is false by parity. If A>0, both G_x,G_y are necessary, and every A omits z. B cannot omit z; a B cycle uses the even color. Exactly z cycles use the even color, giving the necessary bounds

    B <= z <= B+t, 0 <= z <= m, z even.

For m even the two odd counts are <=m-1 and z>=2; for m odd, z=0 is possible. Conversely if these bounds hold and both G_x,G_y and both H_x,H_y hold, all A omit z, B omit either odd color, and C/D can omit any color. Assign exactly z-B of the t exceptional blocks to odd omissions; capacities allow this because their sum is z, and B consumes the remaining B slots. If only H_x holds, still suffice whenever the capacity m-p_y of omission y is >=z-B: make those exceptional blocks omit y and the remainder omit z, then assign B. With the symmetric H_y condition the same argument applies. The construction also works for A=0 (no need to require the G tests for nonexistent A blocks, but they are sufficient).

### 3.3 Ideal and odd-m profiles

If the interval [B,B+t] contains even z in [0,m] with m-z/2 odd, take equal odd counts p_x=p_y=m-z/2. Then G_x,G_y follow from consecutive counts and H_x,H_y from gcd(p_x,p_x-2)=1. This covers all intervals with >=4 consecutive integers, and many shorter intervals. When m is even, an interval containing no such ideal z has t<=2 (a three-integer interval can miss residue 2 mod 4 only when its sole even integer is 0 mod 4, with both odd endpoints). In that event there is a unique even z, and z-B<=1. For m odd and a nonideal even z, choose p_x=m-z+2,p_y=m-2 (z>=2). These are positive odd counts <=m, and the gcd identities below show both G tests and H_x. An interval missing the ideal residue 0 mod 4 has t<=2 and z-B<=1; capacity m-p_y=2 suffices. Thus all odd m work.

### 3.4 Nonideal even m and exact arithmetic lemma

For even m, a nonideal z is divisible by 4. If z=0, both odd counts cannot sum to 2m, and the only relevant interval is B=0,t=1. Otherwise z>=4. All possible odd pairs are

    p_x=m-z+s, p_y=m-s, s odd, 1<=s<=z-1.

Write N=z-1, g=gcd(m-1,N), and h the odd part of gcd(m-1,z). Simple integer gcd row operations, using that N and p_x,p_y are odd, give exactly

    G_x iff gcd(g,s)=1
    G_y iff gcd(g,s-1)=1
    H_x iff gcd(h,s-1)=1
    H_y iff gcd(h,s+1)=1.

For example G_x is gcd(m-z+s,m-s-1,z-1)=gcd(m-z+s,2(m-1),N)=gcd(s,g); H_x is gcd(m-z+s-2,m-s,z)=gcd(m-s,2(m-1),z)=gcd(m-s,h)=gcd(s-1,h). The two other identities follow by exchanging the odd coordinates. The identities also hold in the preceding odd-m case with s=2 and odd p_x,p_y; g,h remain odd, giving the asserted tests.

**Arithmetic lemma.** Let N=3 mod 4, g a positive divisor of N, and h an odd positive divisor of N+1. There exists odd s in [1,N] with gcd(g,s)=gcd(g,s-1)=1 and at least one of gcd(h,s-1),gcd(h,s+1) equal to 1, except exactly (N,g)=(3,3),(15,15), when the first two gcd conditions alone are impossible.

Proof. If 3 does not divide g choose s=3: s-1=2, s+1=4. If 3 divides g but 5 does not and N>=5 choose s=5: s-1=4. If N=3,g=3, neither odd residue works. It remains that 15 divides g. For N=15 the odd values 1,3,5,7,9,11,13,15 have either s or s-1 divisible by 3 or 5. For N>15, either some prime p dividing N is repeated, or N has a prime p>=7. Put M=N/p and take s=2+(p-j)M for positive even j<p; this is odd and between 1 and N. Every prime dividing M sees s=2,s-1=1. If p divides M, take j=2 and both G tests hold. Otherwise p>=7 can be selected. Modulo p the bad residues of M for a given j are 1/j or 2/j. The bad sets for j=2 and j=4 intersect only at 1/2; j=8 for p>=11, or j=6 for p=7, excludes that value. Thus some j works. Finally p(s-1)=p+(p-j)N is congruent to j mod h. Since p is coprime to h and j is a power of 2 or 6 (3 does not divide h here because 3 divides N), gcd(h,s-1)=1. This proves the lemma constructively.

For the unique nonideal even z, both odd omission capacities are positive, and z-B<=1, so at least one H suffices. If A>0 the two exceptional arithmetic cases are necessary by the G conditions, and sufficient for failure; they translate into z in {4,16}, m=1 mod z-1. The unique-even short intervals are precisely (B,t)=(z,1),(z-1,1),(z-1,2) when nonideal. If A=0, the only exceptional surviving case without an ideal z and with m>=2 is z=m, B=m-1,t=1, m=4 or 16. Choose p=(m,m-1,1): the count-1 odd color u satisfies G_u,H_u; assign all m-1 B blocks omission u, and let the one C/D use u and the even color, omitting the other odd color. This realizes p. The putative z=0 case with A=0 would have m=1, already handled. This completes the exact classification.

## 4. Evidence and limits

The independent literal brute-force and signature/Hall tests in [verify_bouquet_marks29.py](../sims/verify_bouquet_marks29.py) passed locally with assertions enabled: 4,088 bare-cycle mark patterns (n=3..11); 252 literal path signatures (n=3..8); 10 canonical-length tests (n=3..12); 9,934 arithmetic triples over N=3,7,...,2499 and divisors; 27,404 canonical multiplicity cases m<=26; 39,198 short-interval cases m<=140. These checks are diagnostics; the proof above is analytic for all lengths and counts. [BouquetMarks29.lean](../sims/BouquetMarks29.lean) kernel-checks the literal degree-two profile equivalence, the local step equivalence, and both exceptional gcd residues; Lean 4.36.0-rc2, only propext on the first two declarations, no axioms on the exceptions. No claim of full formalization or independent verification.

The all-hub-marked algorithm handles every additional interior mark pattern on bare bouquets, but Theorem 3's closed formula has the stated four-type restriction; it is not an all-cactus multiple-mark theorem. A40's sharp one-extra guarantee and A102's arbitrary-single-mark guarantee remain valid. External priority is not established (limited related-literature search only); the original P3.4 is already counted, so these are new author-level companions, not additional verified originals.
