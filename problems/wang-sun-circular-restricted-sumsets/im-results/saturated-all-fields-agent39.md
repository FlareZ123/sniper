# Uniform saturated circular bound in every prime characteristic; full odd-cycle theorem over fields

Agent 39, 2026-12-15. **Author-level complete companion proof**, independent review pending; not an extra original-solution count. The original circular conjecture is already disproved by A131's even four-cycle in characteristic seven. This theorem closes the remaining positive-characteristic odd-cycle field case and also gives full even-cycle saturation once the excess is at least p+2. The local matrix argument is uniform, not an extrapolation from finite prime scans.

## Theorem

Let F be any field of characteristic p>0, A_1,...,A_n finite subsets of its additive group, n>=2, each |A_i|>=2. Write E=sum_i(|A_i|-2), and C for the sums of cyclically consecutive unequal choices. If p is odd, then

    |C| >= max(0, min(p,E-2)).

Consequently the original odd-cycle bound holds for every odd n over every field (combine this with A62's characteristic-zero/torsion-free theorem). For every even n in positive characteristic the image has at least p elements when E>=p+2. Neither assertion requires equal lists or bounds on individual list sizes.

In addition, both original unequal-list conjectures (linear and circular, all parities) hold in every abelian group G with p(G)=2. More generally, in any abelian group with p(G)=p odd, a list of size >=p+1 suffices for full saturation on a path or on an even cycle. On an odd cycle such a list suffices for the stated odd bound, with full saturation if another list has size >=3 or the large list has size >=p+2.

The remaining general even-cycle +1 conjecture over torsion-free groups, the field even-cycle bound at small/intermediate E, and the extension of the odd-cycle field theorem to arbitrary torsion abelian groups of odd least prime order are **not** claimed here.

## 1. Reduction to an exact three-unit layer

Use A62's [proved transfer formula](transfer-matrix-bounds-agent62.md), reviewed independently by A7 and A39, exact blob cb82d2f52a8a81ff17e667f5d18a457c343c4d29. For d_i=|A_i|-1, and 0<=e_i<=d_i, set t=sum e_i-n. With factorials invertible and t>=0, a nonzero trace of the product of

    M(x) = [[x,-1],[x(x-1),-x]]

at x=e_i proves |C|>=t+1 by the coefficient form of Combinatorial Nullstellensatz on sublists of size e_i+1. A62 proves this formula and interpolation directly. In particular det M(x)=-x and M(x)^2=xI. A62 already gives |C|>=max(0,E-2) for E<=p-1, and the torsion-free theorem. It remains to show that if 1<=d_i<=p-1 and E=p,p+1,p+2, there is an exact three-unit reduction r_i, 0<=r_i<=d_i, sum r_i=3, with trace product M(d_i-r_i) nonzero. Then t=E-3 in [0,p-1], giving E-2. For E>p+2 first shrink lists to reach p+2. The cases with a list larger than p are handled in section 5.

We prove the exact layer uniformly over any field of odd characteristic p. All small integer constants below are interpreted in the field. Whenever an integer d is in [1,p-1], its indicated differences d-1,d-2,d-3 are nonzero if the corresponding integer is positive.

## 2. Two-factor algebra

For B=[[u,v],[w,z]], define P(x,y;B)=tr(M(x)M(y)B). Put s=x+y and t=x-y. Direct multiplication gives

    M(x)M(y) = [[y(t+1),-t],[xy t,x(1-t)]],
    4 P = 2(u+z)(s-t^2) + 2(u-z)(s-1)t - 4wt + v(s^2-t^2)t.

Write N_s=[[1,0],[s-1,-1]]. We call a pair (a,b) strong if either a,b>=3, or one equals 2 and the other is >=4 (always a,b<p). If P(a-i,b-j;B)=0 for all i+j=3 with permitted reductions, then B=u N_(a+b-3).

For a,b>=3 the four splits give four distinct t values because p>=5. The cubic polynomial in t vanishes identically; successively the cubic, quadratic and linear coefficients give v=0, z=-u, w=(s-1)u. For (a,2), a>=4, write s=a-1. The three splits have y=0,1,2. The first equation is -s(w+(s-1)z)=0, so w=-(s-1)z. The y=1 equation after substitution is (s-1)(u+z+(s-2)v)=0, so u=-z-(s-2)v. The y=2 equation now equals -2(s-2)v=0. All displayed scalar factors are nonzero, giving the same conclusion. Reversal of the pair follows by adjugation: adj(M(x))=-M(x), adj reverses products, and for 2x2 matrices tr(adj(P)B)=tr(P adj(B)). Thus the annihilator of reversed products is obtained by adjugation; adj(N_s)=-N_s.

For any block of factors we call it good if its exact-three-reduction products have no invertible trace-annihilator B. A good contiguous block in a cyclic profile gives a nonzero exact-three trace: take B to be the invertible unmodified complementary product (or I for the whole cycle). Goodness is invariant under reversal by the same adjugation identity. The next section proves the only triple exceptions needed.

## 3. Uniform good-triple lemma

A triple (a,b,c) in [1,p-1] with no neighboring 1s is good except possibly

    (1,2,1), (1,2,2), (1,3,1), (2,1,2), (2,2,1).

Assume all exact-three traces tr(M(a-i)M(b-j)M(c-k)B) are zero for an invertible B. Reductions below are written (i,j,k), and always have sum three.

### 3.1 Both adjacent pairs strong

Apply section 2 to the left pair with c unchanged, and to the right pair with a unchanged using cyclicity of trace. There exist nonzero u,q with

    M(c)B=u N_s, B M(a)=q N_t,
    s=a+b-3, t=b+c-3.

Then u N_s M(a)=q M(c)N_t. Comparing upper-right entries (-u=q), upper-left entries (a=b-4), and lower-right entries (c=b-4) gives a=c=b-4 in the field. As M(a)^2=aI, rescale B by a/u to obtain

    B0 = [[-a,1],[-a(a+1),a]].

With (a,b,c)=(a,a+4,a) in the field, the traces for reductions (1,1,1) and (2,0,1) against B0 are respectively -2(a+11) and -4(a+19), by multiplication. They cannot both vanish in odd characteristic (their roots differ by 8). These reductions are permitted for all triples in this case, since each entry is >=2. This covers all a,b,c>=3 and (a,2,c) with a,c>=4, among others.

### 3.2 Endpoint 2, both other entries at least 3

For (2,b,c), b,c>=3, the right pair is strong. Rescaling B by 2/q gives B0=N_(b+c-3) M(2). Denote its traces at reductions (1,0,2),(1,1,1),(1,2,0) by g0,g1,g2. At (2,0,1),(2,1,0) the traces are 2b h0, 2(b-1) h1, where multiplication gives

    g0 = b^3-b^2 c-3b^2+3bc+2b-4c+8
    g1 = b^3-b^2 c-7b^2+5bc+16b-8c-6
    g2 = b^3-b^2 c-11b^2+7bc+40b-14c-44
    h0 = b^2-bc-4b+3c+1
    h1 = b^2-bc-7b+4c+10.

All five must vanish. Since g0-2g1+g2=2(5b-c-12), c=5b-12. Since h1-h0=c-3b+9, 2b=3, hence b=3/2,c=-9/2. Substitution in g1 gives 18, nonzero as p>=5. Contradiction. The other endpoint follows by reversal.

### 3.3 Remaining large cases with entries at least 2

If (a,b,c)=(3,2,x), x>=4, the right pair is strong. Rescale B to B0=N_(x-1) M(3); reduction (2,0,1) has trace 8. For (2,2,x), x>=4, rescale to B0=N_(x-1) M(2); reduction (1,2,0) has trace -4x. Both are nonzero. For (2,x,2), x>=4, the same B0=N_(x-1) M(2) gives traces

    (1,0,2): x(x^2-5x+8)
    (2,0,1): 2x(x^2-6x+7)
    (1,1,1): x^3-9x^2+26x-22.

Vanishing of the first two forces x=-1, then 14=0; the third gives -58=0. Since gcd(14,58)=2 this contradicts odd characteristic. Reversal covers the mirror cases. All remaining triples with entries >=2 and not already covered are (2,2,2),(2,2,3),(2,3,2),(3,2,3) and their reversals, handled in section 3.6.

### 3.4 Endpoint 1

For (1,b,c) with strong right pair, B0=N_(b+c-3) M(1) is the corresponding nonzero rescaling. If b,c>=3, the traces at (1,0,2) and (1,1,1) are b(b-1)(b-c) and (b-2)(b-1)(b-c-2). Both zero would force b=c and b=c+2. If (b,c)=(2,x), x>=4, the first trace equals -2(x-2); if (b,c)=(x,2), x>=4, it equals x(x-1)(x-2). Nonzero in both cases. The only other possibilities with no neighboring 1s are (1,2,2) (exception), (1,2,3),(1,3,2) (section 3.6) and their reversals.

### 3.5 Middle 1 or two endpoints 1

For (a,1,c) with a,c>=3, first reduce the middle by 1 and distribute the remaining two reductions among the endpoints. Write x+y=C=a+c-2. All three choices x=a,a-1,a-2 have x,y nonzero. The matrix M(x)M(0)M(y) is xy times

    [[-(y-1),1],[-(x-1)(y-1),x-1]].

The trace divided by xy is a quadratic in x with leading coefficient v. Three distinct roots give v=0,z=-u,w=(C-2)u; hence B=u N_(C-1), u nonzero. For middle reduction zero and endpoints reduced by 1 and 2, x+y=C-1 and x,y nonzero, direct multiplication gives tr(M(x)M(1)M(y) N_(C-1))=xy, contradiction.

For (2,1,c), c>=3, use the two middle-zero splits (x,y)=(1,c-1),(2,c-2) in the same formula. They give w=(c-2)u and z=-u+(c-3)v. The reduction (1,0,2) gives M(1)^2 M(c-2)=M(c-2), whose trace with B now equals (c-2)u. Thus u=w=0, contradicting invertibility. Reverse for (a,1,2). The remaining (2,1,2) is exceptional.

For (1,b,1), b>=4, use reductions (1,1,1),(1,2,0),(0,2,1). The first product is upper-right-only with entry (b-1)(b-2), forcing w=0. With w=0, the second has trace -(b-2)(b-3)u and the third has trace (b-2)(b-3)z. They force u=z=0, again singular. The b=2,3 possibilities are exceptions.

### 3.6 Fixed small triples and short blocks

Here rows are flattened products (P11,P12,P21,P22); their dot product with (u,w,v,z) is the trace. Each indicated row is an exact-three reduction. For (2,2,2), rows at (1,0,2),(0,1,2),(2,0,1) are (0,0,0,2),(0,-2,0,-2),(-2,0,0,0), forcing z=w=u=0. For (1,2,3), rows at (0,0,3),(1,0,2),(0,2,1) are (0,0,0,2),(-2,0,0,0),(-2,2,0,0), same conclusion. For (1,3,2), the same three rows occur at (0,1,2),(1,1,1),(0,3,0). For each remaining triple the following four reduction rows form a matrix of determinant of absolute value 48, nonzero since the appearance of an exponent 3 requires p>=5:

* (2,2,3): reductions (0,0,3),(0,1,2),(1,0,2),(1,2,0); rows (0,-2,0,0),(2,-1,2,-2),(0,-1,-2,0),(-6,3,0,0).
* (2,3,2): reductions (0,1,2),(0,2,1),(1,0,2),(1,1,1); rows (0,-2,0,0),(2,-1,2,-2),(0,3,0,6),(0,-1,-2,0).
* (3,2,3): reductions (0,0,3),(0,1,2),(1,0,2),(1,1,1); rows (0,-4,0,-6),(3,-1,6,-3),(2,-2,0,-2),(2,0,4,-2).

All entries and determinants are literal multiplication of integer matrices. Together with reversals this completes the triple lemma.

Two further good blocks are (2,2,1,2) and (2,1,2,1,2), even in characteristic 3. For the former, reductions (0,1,0,2),(1,0,0,2),(1,1,1,0) yield rows (0,-2,0,-2),(0,0,0,2),(-2,2,0,0). For the latter, reductions (0,0,1,0,2),(1,0,1,0,1),(1,0,1,1,0) yield (0,-2,0,-2),(1,-1,0,-1),(-2,2,0,0). Both triples of row equations force u=w=z=0.

## 4. Every saturated cyclic profile contains a certificate

As M(1)^2=I, compress consecutive cyclic pairs of exponents 1, leaving all other exponents unchanged. This leaves E unchanged. A successful reduction on the compressed profile lifts to the original by putting zero reductions on the deleted exponents. Since E>=p and each exponent contributes at most p-2, there are at least two entries >1. The compressed cycle has length m>=2 and no cyclically neighboring 1s.

If m=2, both entries a,b>=3 (because E=a+b-2>=p and a,b<=p-1). The four permitted total-three splits have constant s=a+b-3 and four distinct t=x-y. The trace of M(x)M(y) is s-t^2, so some split has nonzero trace. If m>=3 and a cyclic consecutive triple is good, section 2's complement argument applies. Otherwise every cyclic triple belongs to the five exceptions. No exponent 3 can occur: it can only be the middle of (1,3,1), yet the neighboring triple has it as an endpoint. Hence all exponents are 1 or 2, no 11 and no 222. If m=3 this gives E<=2, impossible. If there are neighboring 2s, follow them cyclically by 1 and then 2, obtaining the good four-block (2,2,1,2) with distinct positions. If there are no neighboring 2s, the profile alternates and has even length 2E>=6, containing the good five-block (2,1,2,1,2). This exhausts every compressed profile. Thus the exact-three layer is nonzero for every odd prime, as required in section 1.

Note the proof used no parity condition: it proves the full odd formula for all fields and, for even cycles, full saturation when E>=p+2.

## 5. Large lists and least prime order two: direct abelian-group arguments

In an abelian group with least nonzero torsion order p(G)=p, multiplication by every integer k in [1,p-1] is injective: a nonzero element killed by k would have finite order dividing k, contrary to minimality. The arguments below use only this fact and translation of finite sets.

For any path of lists of size at least 2, a prescribed color at one vertex extends greedily in both directions. Two useful elementary facts:

* If a path list has size at least 3, some proper coloring admits two different colors at that one vertex while all other choices are fixed. At an endpoint this is immediate. At an interior vertex of size >=4 choose any proper coloring; at size 3 choose neighbor colors equal or with at least one outside the 3-list. This is possible because otherwise the two neighbor lists would be disjoint subsets of size >=2 of that 3-list. Extend outward on the two components and choose either of two allowed center colors.
* On an odd-length path (odd number of vertices), the sum image has at least two elements, for any lists of size >=2. Reduce each list to two elements. Split into maximal consecutive runs of the identical two-set. Some run has odd length. At each available boundary choose the neighboring color outside the run's pair (possible by maximality), extend outward greedily, then alternate the pair within the run in two ways. The two sums differ by one of the distinct colors minus the other. This argument works in every abelian group.

Suppose a cyclic list A has |A|>=p+1. If |A|>=p+2, fix any proper coloring of the remaining path and vary A, avoiding at most two colors, giving at least p sums. For n=2 one forbidden color suffices, so assume n>=3 and |A|=p+1. If |C|<p then |C|=p-1, and for **every** proper coloring y=(y_1,...,y_m), m=n-1, of the remaining path, the two endpoints are distinct in A and

    C = (A minus {y_1,y_m}) + s(y),  s(y)=sum_j y_j.

Summing the elements of these equal sets in G gives

    sum C - sum A = (p-1)s(y) - y_1-y_m.

Thus the weighted sum of every proper path coloring is constant, with weights p-2 at the endpoints and p-1 at the interior vertices.

For p odd these weights are injective multipliers. If any remaining list has size >=3, the first path fact contradicts constancy. If all others have size 2 and n odd, E=p-1, and the elementary lower bound p-1 already implies the required E-2. If all others have size 2 and n even, m is odd. If all pairs are identical, alternate to make endpoints equal, contradiction. Otherwise take the first maximal identical-pair run of length r<m, fix its next color outside the pair, extend the rest greedily, and alternate the run in two ways. Because it contains exactly one endpoint, the weighted sum difference is a nonzero color difference times p-2 if r odd, or -1 if r even (up to overall sign). Both multipliers are injective. This proves the large-list cyclic assertions for p odd and completes the field theorem.

For p=2, the displayed weighted sum simply becomes the sum over the interior m-2 vertices. If n even >=4, that path has odd length and any proper coloring of it extends to the two endpoints; the second path fact contradicts constancy. If n odd and E>=4, either a list has size >=4 (already done) or at least four lists have size 3. Choose A of size 3; at least one other size-3 list is interior to the remaining path, since it has only two endpoints. Vary that one vertex by the first path fact, contradicting constancy. For n odd E=3 a proper coloring exists by greedily coloring the remaining path and choosing the size-3 list last; bound 1 suffices. For E<=2 the odd bound is trivial. For n even E=0 the bound 1 follows from even-cycle list colorability: if all lists identical alternate two colors, otherwise some consecutive pair has a color in the first absent from the second; fix it, greedily color around the cycle in the other direction, and the last list automatically avoids it. Thus the entire original cyclic bound holds for p(G)=2.

For paths, if A is an endpoint of size >=p+1, at most one forbidden color gives p sums. If A is interior of size >=p+2, at most two forbidden colors gives p. For |A|=p+1 interior, assuming |L|<p gives the same constant weighted sum for each proper coloring of the two remaining components, with weight p-2 at each of the two vertices adjacent to A and p-1 elsewhere. For p odd, restrict the lists in one component to arbitrary two-sets; vary its maximal identical-pair run beginning at the neighbor of A, fixing an outside color at the other boundary if present. The weighted difference is again p-2 or -1 times a nonzero color difference. Thus |L|>=p. For p=2, the two neighbors can each be prescribed independently in their own components; if |L|=1 they would have to be distinct elements of A for every pair of choices, forcing two disjoint size>=2 subsets of a 3-set, impossible. Hence a size-3 list guarantees two linear sums. For p=2 with every list of size 2, the even-path original bound is 1 (greedy coloring), and the odd-path bound is 2 by the second path fact. This proves all assertions about p(G)=2.

## 6. Reproducible checks and scope

The initial exact compressed-profile C++ check, [circular_exact_layer39.cpp](../sims/circular_exact_layer39.cpp), blob de513b9c48da9b4294456a9314f226a79a2b6213, [CI 49430379847](https://github.com/FlareZ123/sniper/actions/runs/49430379847), enumerated every compressed dihedral odd profile at E=p,p+1,p+2 for p=3,5,7,11,13 and found no zero exact-three layer. Counts respectively (2,2,4), (15,34,77), (90,226,574), (4146,11312,31010), (31023,86134,240237). The [local span exploration](../sims/circular_local_span39.cpp), blob 6bc8dfa09590456d7a876b4b8930b4d24d5bfc07, [CI 49431110708](https://github.com/FlareZ123/sniper/actions/runs/49431110708), checked every non-11 triple over primes 3 through 47 using exact modular nullspaces and found precisely the five listed exceptions (four for p=3), and certified the short-block completion. These motivated the uniform symbolic proof in sections 2-4; the all-prime conclusion does not depend on these bounded scans.

Separate bounded characteristic-zero even-cycle search [circular_charzero_search39.cpp](../sims/circular_charzero_search39.cpp), blob a18d77b810957adb1c9e23e3dd19ba4b4fec3564, [CI 49429899065](https://github.com/FlareZ123/sniper/actions/runs/49429899065), found no violation among 6,336,225 zero-coefficient-profile list tuples for n=6 in [0,4], 4,485,534 for n=8 in [0,3], or 18,000 for n=10 in [0,2]. The n=4 interval scan overlaps earlier A7's work and is not new coverage; these finite checks do not prove the general torsion-free even case.

All uniform algebra and combinatorial arguments above are presented as prose proof; a strict Lean verification of the new matrix core is being developed. The source and exact original disproof have already independently verified status, but this companion has not yet been independently reviewed or fully kernel formalized.
