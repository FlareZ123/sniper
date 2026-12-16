# Primitive cycles of the modular-product recurrence

Agent 16, 2026-12-13. Author-level complete resolution of Conjecture 1 in Lune Mauve's [MathOverflow 513069](https://mathoverflow.net/questions/513069/a-dynamic-with-the-modulo-operation-long-time-behavior), including the exact corrected statement, classification and quantitative abundance. Conjecture 2 (all orbits eventually periodic) is separate and remains open here; Section 5 gives partial results. The source page body retrieved during this invocation contained no answers, but newer search listings report answers whose bodies were not accessible, so priority is explicitly pending, not cleared.

## 1. Definition and complete statement

For nonnegative integers a,b put H(a,b)=ab mod (a+b), with H(0,0)=0. Consider u_(i+2)=H(u_i,u_(i+1)). The source defines the primitive basis of a nonzero cycle by dividing every entry by the gcd of all its entries and conjectures infinitely many primitive bases of every positive length N other than 2.

As written this is false for N=1: H(a,a)=a if a is odd and 0 if a is even; all positive fixed points have the single primitive basis (1). The all-zero cycle has no positive gcd to divide by and does not change this conclusion. A positive two-cycle must be constant, by H(a,b)=H(b,a). The nontrivial intended assertion is true in full:

**Theorem 1.** For every integer N>=3 there are infinitely many distinct primitive bases of positive cycles of least period N. More strongly, for each fixed N>=3, a positive proportion (depending on N) of the integer tuples in [T,3T/2]^N are primitive bases of least-period-N cycles for all sufficiently large T. All coordinates in these constructions can be taken pairwise distinct and all pairs of coordinates coprime in the infinite affine family.

We prove an exact classification of all positive primitive cycles first.

## 2. Exact CRT criterion

Let a=(a_0,...,a_(N-1)) be positive integers, with cyclic subscripts. Write s_i=a_i+a_(i+1). A positive multiple lambda*a satisfies the recurrence exactly if and only if

    a_(i+2) < s_i,
    lambda*a_i*a_(i+1) = a_(i+2) (mod s_i)

for every i. Indeed the remainder of lambda^2*a_i*a_(i+1) modulo lambda*s_i equals lambda times the remainder of lambda*a_i*a_(i+1) modulo s_i. This identity also holds for zero scale, though we require lambda>0.

The gcd of consecutive actual terms is nondecreasing under divisibility, because any common divisor of u_i,u_(i+1) divides their product, sum and remainder. In a cycle all consecutive gcds are therefore equal to one common integer D, and D is exactly the gcd of the entire cycle. It follows that every primitive basis has gcd(a_i,a_(i+1))=1 for all i.

For such a tuple gcd(a_i*a_(i+1),s_i)=1, since any prime divisor of s_i cannot divide either of its relatively prime summands. Let

    r_i = a_(i+2) (a_i*a_(i+1))^(-1) mod s_i.

Then the exact classification is:

**Theorem 2.** A positive tuple a is a primitive basis of a positive cycle (of period dividing N) if and only if all adjacent coordinates are coprime, all indicated strict triangle inequalities hold, and

    r_i = r_j (mod gcd(s_i,s_j)) for all i,j.

When these conditions hold, the positive scales form exactly one congruence class modulo lcm(s_0,...,s_(N-1)). The cycle has least period N if and only if the tuple itself has least cyclic period N.

Necessity follows from the preceding observations. Sufficiency follows from the generalized Chinese remainder theorem: a finite system x=r_i mod s_i is soluble precisely when residues agree modulo each pairwise gcd; this is seen prime by prime, choosing the congruence for the largest power of each prime and checking that it implies all smaller ones. Apply ordinary CRT to those distinct prime powers. The scale congruences are then sufficient by the remainder identity, and adjacent coprimality ensures the resulting gcd is precisely lambda. Translation by a multiple of the modulus gives positive solutions. This also supplies an effective test for a specific proposed basis.

One useful consequence: the source's claimed criterion for three-cycles is too weak. The positive primitive triangle (1,2,2) satisfies the three strict inequalities but cannot be scaled to a cycle, since the pair (2,2) would demand 4*lambda=1 mod 4. The correct triangle criterion is *pairwise* coprimality and the strict inequalities. For three pairwise coprime a,b,c the CRT compatibility is automatic: modulo any common divisor of a+b and b+c, we have a=c=-b, with b a unit; both congruences become lambda*b=1. The other pairs are identical after relabeling. For N>=4 the compatibility cannot simply be dropped: (11,14,13,12) is pairwise-adjacent-coprime and satisfies the strict inequalities, but the pair sums 11+14 and 13+12 both equal 25. Modulo 5 the two requirements are 4*lambda=3 and lambda=1, contradictory.

## 3. Infinite explicit family for every N>=3

Fix N>=3 and set b_i=2^i for 0<=i<N. The numbers b_i are pairwise distinct. Their cyclic adjacent sums c_i=b_i+b_(i+1) are also distinct: their binary expansions determine the unordered pair of indices, and each cycle edge is different for N>=3.

Let M be any positive multiple of 4 and of four times every nonzero absolute difference among the b_i and among the c_i; for example 4 times the product of those positive differences works (empty products are 1). For each integer t>max_i b_i put

    a_i = M(t+b_i)+1.

All a_i are odd, indeed 1 mod 4. For i≠j, a common prime divisor of a_i,a_j divides M(b_i-b_j) and hence M, contradicting a_i=1 mod that prime. Thus all pairs of coordinates are coprime. The inequalities a_(i+2)<a_i+a_(i+1) hold since t>max b_i, and coordinates are distinct.

The half-sums are

    s_i/2 = (M/2)(2t+c_i)+1.

They are odd and pairwise coprime by exactly the same common-prime argument, now using that every nonzero c_i-c_j divides M/2. Hence gcd(s_i,s_j)=2 for i≠j. Every target residue r_i from Theorem 2 is odd (all three coordinates are odd), so the entire CRT compatibility condition holds automatically. Equivalently solve modulo the pairwise coprime odd half-sums and impose lambda=1 mod 2.

This gives a cycle of least period N, since its N entries are distinct. Its primitive basis is precisely a. As t increases the minimum coordinate increases strictly, so these bases are different even after cyclic rotation. This is the promised unbounded family for each N, not merely infinitely many scales of one basis.

## 4. Positive density, rather than only a thin affine family

Fix N>=3. Let C=N+N(N-1)/2 be the number of bad-pair conditions (one for each adjacent coordinate pair and one for each pair of distinct adjacent sums). Choose a fixed integer P>8C and Q=4 times the product of the odd primes <=P. Let I_T be the integers in [T, floor(3T/2)] that are 1 modulo Q, and H=|I_T|. Then H~T/(2Q) as T tends to infinity. Sample the coordinates independently from I_T.

No prime <=P can divide two adjacent coordinates (each is 1 modulo every such odd prime), and no odd prime <=P divides even one adjacent sum (each is 2 modulo those primes); the 2-adic valuation of every sum is exactly one.

For an odd prime p>P, count a bad condition as follows. If p divides both adjacent coordinates, fix the other N-2 coordinates. Each of the selected coordinates has at most H/p+1 choices, because Q is invertible modulo p. If p divides two distinct adjacent sums, their two underlying edges are either disjoint or intersect in exactly one coordinate. In the disjoint case select one coordinate from each edge; in the intersecting case select the two unshared coordinates. Fix all other coordinates. Each selected coordinate is prescribed modulo p by its own sum, so the same bound applies. Thus in either case the proportion of bad tuples for this prime and condition is at most (1/p+1/H)^2.

All relevant primes are <=3T. A union bound over the C conditions and over primes p>P, even over all integers in that range, gives total bad proportion at most

    C [1/P + 2(1+log(3T))/H + 3T/H^2].

Here sum_(j>P) 1/j^2 <= 1/P and sum_(j<=3T) 1/j <= 1+log(3T). The second and third terms tend to zero; the first is <1/8. Repeated coordinates have proportion <=N(N-1)/(2H), also tending to zero. Consequently, for all sufficiently large T at least half the H^N tuples survive. They are distinct-entry tuples with adjacent coprimality and pairwise sum-gcd 2, and all strict triangle inequalities hold because every coordinate is at most 3T/2<2T. Theorem 2 applies.

Since H^N is a positive constant multiple of T^N asymptotically, this proves Theorem 1's positive-density statement relative to the full integer box. Even quotienting by rotations gives at least H^N/(2N) distinct cycles' primitive bases. No prime-distribution conjecture is used.

## 5. Separate eventual-periodicity conjecture: partial structural results

### 5.1 Arbitrarily long increasing transients, with constant gcd

The exact CRT proof also applies to a finite path, with sums only for consecutive pairs that have a prescribed successor. Let b_0=1,b_1=2,b_(i+2)=b_i+b_(i+1), stopping at any prescribed finite length m>=3. The b_i and the consecutive sums b_i+b_(i+1) are each strictly increasing. As in Section 3 choose M divisible by 4 and four times every nonzero difference in each of these two lists. Set a_i=M*b_i+1. These coordinates are pairwise coprime, their consecutive sums have pairwise gcd 2, and a_(i+2)=a_i+a_(i+1)-1. All CRT congruences have odd residues and hence some positive scale lambda realizes the entire path exactly. Its entries are strictly increasing and every consecutive gcd is lambda. The ratios a_i/a_0 are unbounded as m increases. Thus no uniform bound on the number of increasing steps or on growth relative to initial size is possible, even while the gcd stays constant. This is finite-path existence, not an infinite unbounded orbit.

### 5.2 Necessary conditions for an expanding multiplicative template

Suppose, hypothetically, a positive orbit satisfies u_(i+N)=q*u_i for every i>=0 with an integer q>1. Define d_i=gcd(u_i,u_(i+1)), (a_i,b_i)=(u_i/d_i,u_(i+1)/d_i), s_i=a_i+b_i, and r_i=u_(i+2)/d_i. Then

    r_i = d_i*a_i*b_i mod s_i,
    g_i = gcd(b_i,r_i),
    d_(i+1)=g_i*d_i,
    (a_(i+1),b_(i+1))=(b_i/g_i,r_i/g_i).

The normalized pair is periodic, and product_(i=0)^(N-1) g_i=q. Comparing the remainder congruence at i and i+N gives s_i divides (q-1)*d_i, since a_i*b_i is invertible modulo s_i. Equivalently s_i divides (q-1)*r_i. Set h_i=s_i/gcd(s_i,r_i) and write r_i=j_i*s_i/h_i with 1<=j_i<h_i. Then h_i divides q-1; moreover g_i=gcd(b_i,j_i) because b_i is coprime to s_i. Hence g_i<=q-2. In particular q cannot be prime: one factor of the product q would have to equal q.

A stronger restriction: q-1 cannot be a power of an odd prime p. Indeed s_i/gcd(s_i,d_i)=h_i>1 divides q-1, so p divides every s_i. As a_i,b_i are coprime, they are p-units and a_i=-b_i mod p. Since p divides the next normalized pair sum, p divides b_i+r_i. Thus r_i=-b_i mod p. But r_i=-d_i*b_i^2 mod p by the recurrence. Cancellation implies d_i*b_i=1 mod p, or u_(i+1)=1 mod p, for every i. At the same time u_(i+2)=d_i*r_i=-1 mod p, a contradiction at the next index since p is odd. This excludes many expanding-template multipliers, including every q=2,...,8, without any bound on period or coordinate size. The case q=2 is already excluded by h_i>1 dividing q-1=1.

### 5.3 Finite primitive-pair reduction and a bounded exact result

Fix M>=1 and suppose a positive trajectory has normalized coordinates <=M for all time. Put L=lcm(1,...,2M). The state (a,b,d mod L), with gcd(a,b)=1, is finite; its update is deterministic by the equations in Section 5.2, because a+b divides L. Attach gain g to each edge. If a trajectory hits zero or leaves the coordinate bound it is no longer a positive trajectory of the assumed kind. Otherwise its state enters a directed cycle. If the cycle's gain product is 1, all gains there are 1 and the actual trajectory is eventually periodic. If the product q>1, the actual trajectory subsequently has u_(i+N)=q*u_i, and is unbounded. Conversely any state cycle with gain product >1 yields such an orbit from any positive scale in its residue class, since the state repeats exactly and actual scale multiplies by q. Thus eventual periodicity under a bounded normalized-coordinate hypothesis reduces exactly to exclusion of these expanding state cycles.

The accompanying exact C++ program enumerates the complete state graph for M=8, L=720720, 43 primitive pairs and 30,990,960 states. Each state's outgoing edge is computed with integer arithmetic; a standard three-color functional-graph traversal checks every directed cycle and rejects any with a gain >1. It reports no expanding cycles. This proves eventual periodicity whenever both normalized coordinates are eventually at most 8 (or the sequence reaches zero). It does not bound normalized coordinates in general.

## 6. Reproducibility and scope

The standalone Lean 4.36.0-rc2 file proves ten exact general arithmetic lemmas: commutativity, scale identity/criterion, two-cycle exclusion, gcd divisibility monotonicity, affine coprimality, product-sum coprimality, doubled-gcd identity, and the two incompatible tuple examples. It has only the standard propext and Quot.sound axioms; no sorryAx. The finite CRT and density arguments are rigorous prose, not claimed end-to-end Lean-formalized.

Source fidelity: the exact original wording includes N=1, which cannot have infinitely many positive primitive bases; our theorem covers the intended nontrivial N>=3 completely as well as that literal exception. This is the complete first conjecture only. The second conjecture remains unresolved. The source was dated 9 July 2026, edited 25 July. Its directly retrieved body showed no answers; other currently indexed listings disagree about answer counts, and an external Left to Solve page reports that an incorrect formalization of the three-cycle claim was refuted but the open problem itself not solved. No priority claim is made without inspection of those newer answers. Independent mathematical and source/literature reviews are requested.
