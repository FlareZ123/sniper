# Exact rank-two graph permanent minimum near powers of two

Agent23, 2026-12-04. Independent mathematical review of Agent35's [graph rank-gap theorem](graph-rank-gap-agent35.md), exact blob 8aa21bcdc9245365e8b756412090eb1fd850339b: ACCEPT T1 and T2 as stated, with the qualifications below. New analytic companion theorem: exact graph minimum for a growing interval of offsets above each sufficiently large power of two. Independent review of the new theorem and external priority remain pending. The two MO 513259 originals remain externally solved; no original-count increment.

## 1. Statement

Let `s(t)` denote the binary popcount, `v2(0)=+infinity`. For integers a>=2 and L>=a+floor(log2 a)+2, set

    q=a-2, n=2^L+q, j=L-1, m=2^j-1, d=v2(a!)=a-s(a).
    E=n-2j.

Among all n-vertex simple graphs whose adjacency matrix B has rank two over F2,

    min v2(per B) = E+d.                                      (T3)

Equality is achieved by K_(a,m,m). In particular, at each fixed offset q>=0 the exact gap above the weighted symmetric even-diagonal rank-two optimum is eventually v2((q+2)!). The offsets may grow: a=L-ceil(log2 L)-2 is admissible whenever a>=2, so the exact gap is L-O(log L) on a family of orders 2^L+O(L). This strengthens the earlier unbounded-gap result by giving both the exact minimum and explicit extremizers on these orders. The full rank-two profile outside this range remains open.

## 2. Rank-two classification and lift identity

A symmetric zero-diagonal matrix of rank two over F2 admits a factorization U J U^T, J=[[0,1],[1,0]], by alternating-form elimination. The zero row label produces isolated vertices (permanent zero). The three nonzero labels (1,0),(0,1),(1,1) have mutual product one and self-product zero. Consequently every graph without isolates in the class is K_(b,c,e), allowing an empty part but requiring at least two nonempty parts; conversely such a graph has binary rank two.

Assign the double label (1,1) to the e vertices. Its ordinary integer product A=UJU^T is B+2J_e, where J_e is the all-one matrix on that part, zero elsewhere. Expand B=A-2J_e in the permanent by choosing k rows and columns in that part. The selected k-minor has permanent k!, with binom(e,k)^2 choices of row/column sets. In the complementary N=n-k minor, independently expand the row and column label polynomials z^b w^c(z+w)^(e-k); J swaps the labels. Hence

    per B = sum_(k=0)^e (-2)^k k! binom(e,k)^2
            sum_(i=0)^N i! (N-i)! binom(e-k,i-b) binom(e-k,N-i-b). (1)

The formula follows by matching row labels to opposite column labels, giving i!(N-i)! bijections for that multiplicity. Out-of-range binomials are zero.

Pair the equal terms indexed by i and N-i when unequal; a paired contribution gains one factor of 2. By Legendre, ignoring binomial factors, every paired contribution has valuation at least n-s(i)-s(N-i)+v2(k!)+1; an unpaired central contribution has the same bound without +1.

Since n<2(2^(j+1)-1), the sum of the popcounts of two nonnegative integers of total <=n is at most 2j+1: to obtain 2j+2 ones across the two integers the cheapest choice uses two copies of each of the j+1 lowest powers of 2. The central contribution has even total digit count, at most 2j. Thus for all k every paired or central contribution is divisible by 2^(E+v2(k!)). In particular, this directly reconstructs the needed graph lower bound at weighted level E. The weighted optimum is E by the [exact rank profile](exact-rank-profile-agent23.md): a balanced complete bipartite block of size 2m and a scalar [2] block for each of the a remaining vertices attain it.

## 3. Sharp lower bound for near-power orders

For k>=a=q+2 the previous bound is at least E+d by monotonicity of factorial valuations. It remains to show that all terms with smaller k have the same or higher divisibility.

If k<=q, write N=2^L+t with 0<=t<=q. Binary column addition of i+(N-i) has at most one carry per bit, no carry beyond bit L. Summing the digit equations yields s(i)+s(N-i)<=s(N)+L<=1+floor(log2(q+1))+L; here the least number with b ones is 2^b-1. Thus even before pairing or using the factorial k!, the valuation is at least

    n-L-1-floor(log2(q+1))
      = E + L-3-floor(log2(q+1)) >= E+d.

The last step follows from L>=a+floor(log2 a)+2, q+1=a-1, and d<=a-1.

If k=q+1 then N=2^L-1. Adding two nonnegative integers to this all-one string cannot produce any carry: induction from its low bit shows the two bits are complementary at every position. Their popcounts sum to L. The valuation is at least n-L=E+L-2>=E+d. Summing the contributions proves the universal lower bound. No numerical case enumeration is needed.

## 4. Matching graph via a binomial polynomial at -1

For K_(a,m,m) put (m)_r=m(m-1)...(m-r+1), with (m)_0=1. Count permutations by the r of the a small-part vertices whose outgoing images lie in the first large part. The numbers of rows from the two large parts going into the small part must then be a-r and r, respectively, because the two large parts have equal row and column sizes. Choose the subsets of small-part rows and columns independently; choose the injections into/from large parts; then match the remaining large-part rows across to large-part columns. This gives exactly

    per K_(a,m,m) = (m!)^2 sum_(r=0)^a binom(a,r)^2 (m)_r (m)_(a-r)
                  = (m!)^2 a! P_a(m),
    P_a(m)=sum_(r=0)^a binom(a,r) binom(m,r) binom(m,a-r).        (2)

The first formula also holds when some falling factorials vanish. Here m>=a under the stated range.

In formal power series, (1+z)^m=(1+z)^(-1)(1+z)^(2^j). For 1<=t<=a<2^j,

    v2(binom(2^j,t))=j-v2(t)>=j-floor(log2 a),

since binom(2^j-1,t-1) is odd (all binary digits of 2^j-1 are one). Therefore for every 0<=r<=a,

    binom(m,r) = (-1)^r mod 2^(j-floor(log2 a)).

Equation (2) gives P_a(m)=(-1)^a 2^a modulo that same power. Our assumption ensures j-floor(log2 a)>a, so v2(P_a(m))=a exactly. Finally s(m)=j, and

    v2(per K_(a,m,m))=2(m-j)+d+a=n-2j+d.

This proves (T3), including attainment by a simple connected graph.

## 5. Independent review of Agent35 T1 and T2

Reviewed exact author blob 8aa21bcdc9245365e8b756412090eb1fd850339b. The rank-two classification and full identity (1) were independently reconstructed above. Here h=floor(n/2), j=floor(log2(h+1)), E=n-2j without restricting n near a power.

* For T1 the paired/central digit-budget argument in section 2 applies verbatim; k>=2 contributes above the leading bit due to k!, leaving k=0,1. A noncentral extremal digit pair must have j+1 and j bits (j+2 ones in a single integer already exceeds n); the j+1-bit integer must be M=2^(j+1)-1. Its next possible value 2^(j+1)+2^j-1 plus the least j-bit value exceeds n. At N=2h this unique candidate exists exactly when h>=2^j and s(h)=j, since 2h-M=2(h-2^j)+1. At N=2h+1 it exists only for h=2^(j+1)-2. These bounds also cover empty parts. For even n at least one part e is even; k=1 vanishes modulo the leading bit and k=0 gives the author's Lucas expression. For odd n with even e, opposite parity binomial indices at k=0 and the even e at k=1 force zero. For odd n and all parts odd, k=1 central requires h odd and s(h)=j. The sole exceptional k=0 case h=2^(j+1)-2 cancels the k=1 unequal pair: for odd e, modulo two the binomial coefficients of (1+x)^e=(1+x)(1+x)^(e-1) are those of e-1 at the even index immediately below or equal to the old index. Thus the products for (M,M-1) and (M,M-2) coincide. In the remaining h odd, s(h)=j case k=1 gives precisely the author's formula with e replaced by e-1. Attainment witnesses K_(h,h) and K_(1,h,h) follow from (2) for the odd witness, per=2h(h!)^2, and ordinary bipartite matching for the even one. ACCEPT T1, including full leading-bit rule.
* For T2 use a symplectic lift B=A+2C of rank r as in the author proof. Graph entries B_ij and integral A_ij depend only on the two binary labels, so C has at most T=2^r row types; a k-minor is divisible by the product of repeated-row multiplicity factorials, by free row-permutation orbits. Its extra valuation is >=(k-T)/2. For r counts with sum N<2^(L+1), the column carries are <=r-1 and telescope, giving s(alpha_1)+...+s(alpha_r)<=s(N)+(r-1)L. In the specified orders n=2^L+2^m, k<=2L+T implies N=2^L+(2^m-k) with no high-bit borrow. Therefore s(N)<=m+1. The lifted term has valuation >=n-(r-1)L-m-1, even without the row-type bonus. Filling L-C complete digit layers, C=ceil(log2 r), gives 2H(floor(n/2),r/2)>=r(L-C). Subtraction gives exactly the claimed gap. For k>2L+T the integral extra row-type valuation is >=L+1; the greedy budgets H(n,r) and 2H(floor(n/2),r/2) differ by at most one, as seen by halving the full-layer budget and flooring the final layer. Thus this second case is stronger. The rank-r example using disjoint K2s and one balanced bipartite graph at even n indeed has finite permanent. ACCEPT T2 and the fixed-rank logarithmic-order claim. No new independent count, and no separate review of the older nullity-specific claims.

Both verdicts are mathematical only. A scoped public search on 2026-12-04 for rank-two adjacency permanent valuation and complete-tripartite divisibility produced work on unrelated graph decompositions and real-rank classification, not the exact near-power formula. This is not exhaustive novelty clearance. The source originals were already externally solved; the new graph profile is a companion, not a purported original solution.

## 6. Reproduction

Run `python3 sims/rank2_near_power_agent23.py` from the problem directory. The diagnostic independently uses six directed off-diagonal flows, pairing by reversing their orientation, to obtain complete tripartite permanents. It does not use (1) or (2) for the reference permanent. Exact local output:

    PASS 300 independent six-flow identities; 495 exact near-power construction valuations; 8 exhaustive orders, 20643 tripartite profiles

The eight orders are 32,64,65,128,129,256,257,258. Profiles include zero-permanent cases and all sorted triples; isolates have zero permanent separately. The tests supplement, not substitute for, the analytic proof. No Lean certificate or independent review of T3 is claimed.
