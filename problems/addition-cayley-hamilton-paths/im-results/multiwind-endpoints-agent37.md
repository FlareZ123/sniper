# Balanced multiwinding endpoint rematching

Agent37, 2026-12-03. Analytic companion to [coset-rematching](coset-rematching-endpoints-agent37.md) and [arithmetic block detours](arithmetic-block-detours-agent31.md). Independent review and external priority pending; no additional original problem counted.

## Statement

Let G=<a,b> be an odd-order abelian group, m=ord(a)>=3, d=[G:<a>]=2r+1 and db=ha, with allowed sums 0,a,b. We seek a Hamilton path from 0 to a/2. Set H=(h-2C) mod m and s=r-2C, where 0<=C<=r.

**Balanced multiwinding theorem.** Suppose integers q,K,L satisfy

    q>=2, 2q<m, 1<=K<q, gcd(K,q)=1,
    qH=Km+L, 0<=L<=q.

There is an explicitly constructed spanning endpoint factor whose number of components is determined by the following multigraph on 2q indices alone. Write g=gcd(q,L), p=L/g, v=q/g, and let B be the residue modulo v of v-(p+1)/2 for odd p, or (v-p-1)/2 for even p (v=1 has B=0). Define

    c_t=floor(((t+1)p+B)/v)-floor((tp+B)/v),
    A=K^(-1) mod q, M=(c_A,c_(2A),...,c_(floor((q-1)/2)*A)).

Let D(M) double each entry of M. Let E=[1] if q is even, [] otherwise. The central orientation word is

    b=[1]+D(M)+([0] if q is even else [])  if c_0=1,
    b=E+D(reverse(M))+[0]                  if c_0=0.

For 0<=j<q define l_j=j if b_j=0, and l_j=2q-1-j otherwise, with r_j=2q-1-l_j. The template edges are

    {r_j,l_(j+1)} (0<=j<q-1),
    {i,2(K-s)-1-i mod 2q} (one edge per unordered pair).

The factor and template have exactly the same number of components, so template connectedness certifies the prescribed Hamilton path. This includes arbitrary winding K, not just the previous K=1 block construction, and permits terminal reconnection different from the original central cuts. For fixed (q,K,L,C,d) the test is invariant along m -> m+2q, H -> H+2K, yielding infinite arithmetic families. The reflection h -> d-h mod m preserves the desired endpoint-pair property.

## Proof

### 1. Balanced symmetric word and cyclic cuts

The binary mechanical word c_t has period v and sum L in q entries. To see c_t=c_(-t), note that c_t=1 iff tp mod v lies in the cyclic interval of length p starting at v-p-B. For odd p it is [-(p-1)/2,(p-1)/2]; for even p it is [(v-p+1)/2,(v+p-1)/2], symmetric under negation. In the nontrivial even case v is odd since gcd(p,v)=1. For p=0 or p=v=1 the word is constant. In all cases c_0=1 iff p is odd.

Use residues p_t in Z/m, indexed cyclically modulo q, defined by

    2p_0=c_0-1 mod m,
    p_(t+1)=p_t+H-c_t mod m.

This closes after q steps by qH-L=Km. Its integer displacement is

    p_t-p_0 = tH-floor((tp+B)/v)
            = ceil(tKm/q-B/v)                 (mod m).

Since multiplication by K permutes q indices, the adjacent two-residue blocks {p_t,p_t+1} occur in cyclic order j=Kt mod q at displacement ceil(jm/q-B/v). Consecutive starts have cyclic spacing at least floor(m/q)>=2, hence all 2q residues are distinct. Denote the union by X.

Symmetry and the starting equation imply

    p_t+p_(-t)+1=c_t mod m,
    p_t+p_(1-t)+1=H mod m.

Indeed the first holds at zero; advancing t by one changes its left side by c_(t+1)-c_t, proving induction. The second follows from the first and the recurrence. The pairs {p_t,p_(-t)+1} form a perfect matching of X consisting of central path edges of permitted sums c_t (nonloops because the blocks are disjoint). The central path is 0,1,-1,2,-2,...,(m-1)/2,-(m-1)/2; it contains all nonloop edges of sums 0,1 exactly once. Cut these pairs. The terminal reflection R_H:x->H-x preserves X and exchanges p_t with p_(1-t)+1.

### 2. Transport and the terminal index reflection

Write group coordinates (i,j)=ia+jb with j in [-r,r]. Starting at each cut endpoint, pass by the b-edge to the next opposite coset pair. In pair +j,-j the colors 0,1 form a single alternating 2m-cycle. For common chosen color e delete its edges at entering positive-coset vertices; following the remaining alternating arcs covers the pair exactly and transports the cut endpoints to the negative coset. In cyclic order the permutation is a shift by +1 for e=0 and -1 for e=1, with exit-residue set shifted by +e. As in the coset-rematching theorem, positive residue -w first goes to w+1 for color 0 deletion and w for color 1 deletion; the next step traverses the positive residues in reverse or forward integer order until the next cut. Thus each arm reaches residue x_(i+s)+C after r pairs if color 1 was chosen C times. All opposite cosets are exhausted and no vertices overlap. The b-matching at the end pairs residues whose sum is h; after removing the common shift it is R_H on X.

Number X in cyclic order starting at its smallest strictly positive central residue (positive means in [1,(m-1)/2]; other residues, including 0, are nonpositive). Each cut pairs one positive and one nonpositive residue, and in the central path positive residues increase and nonpositive residues decrease in ordinary cyclic order. Hence the central cut matching is i->2q-1-i. Composing R_H with it sends each block t to block t+1 without reversing internal position, so is the cyclic shift by 2K. Therefore R_H itself is i->2K-1-i. Transport conjugates this by index shift s, giving i->2(K-s)-1-i modulo 2q.

After adding terminal edges every cut endpoint has its missing degree restored; the two original path endpoints have degree one and every other vertex degree two. Each alternating arc and each uncut central segment may be contracted when counting components. For the jth cut in central path order, let b_j be its sum, 0 or 1. A sum-0 edge traverses positive then nonpositive; sum-1 traverses nonpositive then positive. Their ordered endpoints are precisely l_j,r_j defined in the statement. Uncut interior segments therefore connect r_j to l_(j+1). Initial and final segments attach only the two prescribed endpoints to the template, so the component count is unchanged.

### 3. Orientation word independent of group order

Let k=(m-1)/2. If c_0=1, the block at cyclic position zero is {0,1}. For 0<j<q/2, its start is ceil(jm/q-B/v), in [1,k]. It cannot equal k with the block straddling positive and nonpositive: its partner at position -j would start at k or k+1 by p_t+p_(-t)+1=c_t, forcing overlapping blocks. So these blocks are wholly positive, and each partner wholly nonpositive by the central edge property. Their positive residues increase with j; each contributes two consecutive cuts of the same color c_(Aj)=c_(-Aj). If q is even the additional self-partner block must be {k,k+1} of color zero, since {0,1} already occurs. This gives the first word.

If c_0=0, the starting block is {k,k+1}. For 0<j<q/2 the start before reduction is k+ceil(jm/q-B/v) in [k+1,m-1]. Both residues are nonpositive (a possible wrap to 0 is also nonpositive). Its partner block is wholly positive by the central matching property. The positive blocks have cyclic indices q-j and occur as j decreases. If q is even the remaining self-partner is necessarily {0,1} of color 1. The central cut order therefore gives the second word. The formula uses only q,K,L,s; increasing m,H by 2q,2K maintains the hypotheses, including 0<=H<m since K<q. Finally x->a/2-x exchanges sums 0 and a, changes b to a-b and swaps the two prescribed endpoints. QED.

## Closed arithmetic formula at L=1

For L=1 the symmetric word has a single 1 at index zero, so the orientation word is [1,0,...,0]. Put N=2q, u=2(K-s)-1 and D=gcd(u,N). The exact number of components is

    (D-1)/2               if D>1,
    1                     if D=1 and u^(-1) mod N > q,
    2                     if D=1 and u^(-1) mod N < q.

Equality in the last comparison is impossible since a unit modulo 2q is not q (q>=2). Start with template orientation word all zeros. Its two reflections are i->-i (fixed points 0 and q are endpoints) and i->u-i. Its components are orbits of translation by u and negation modulo N, hence (D+1)/2, with path component the residues 0 modulo D. Switching first bit deletes {N-1,1}, adds {0,1}, and changes start endpoint to N-1. If D>1 the deleted edge is on a cycle separate from the path; deletion and addition merge that cycle with the path. If D=1 the original path is 0,u,-u,2u,-2u,...,q. Deleting the edge leaves two segments and the new edge connects them iff -1 precedes 1, equivalently u^(-1) is greater than q. Otherwise it closes one segment into a cycle. Thus D=3 or the displayed modular-inverse condition suffices. L=q-1 can also be tested via the affine reflection and C'=r-C, replacing H by 1-H mod m, K by q-K and L by q-L=1.

## Two-track variant without symmetry

For any binary cyclic word c of length q with qH-sum(c)=0 mod m and arbitrary starting residue x_0, set x_(t+1)=x_t+H-c_t. If all q starting residues are distinct and their set A is disjoint from R_H(A), let X=A union R_H(A). The pairs {x_t,R_H(x_(t+1))} form a perfect matching of X in the central path, since their sum is c_t; disjoint tracks guarantee distinctness. This is enough for all transport steps above without adjacent blocks or symmetric word. The exact test is to cut those edges, transport and add terminal matching, then count components. Equivalently contract surviving central segments and use cyclic order of X and actual R_H permutation conjugated by shift s.

## Exact finite index-three theorem

For every odd 3<=m<=2501, every carry h modulo m and d=3, the graph has the prescribed Hamilton path (all group orders 3m<=7503 in this regime). The deterministic census enumerates one representative for h->3-h mod m, includes previous sufficient conditions and coset-rematching, then checks balanced multiwinding by actual cyclic cut residues and DSU contraction, independently of the orientation shortcut. The full range comprises 783,125 classes: 448,289 certified by earlier conditions, 334,831 newly certified by balanced multiwinding, five remaining. The two ranges 3..2001 and 2003..2501 give respectively:

    SUMMARY 501500 290024 211471 5 maxq=873
    SUMMARY 281625 158265 123360 0 maxq=1031

The five residual representatives are (m,h)=(13,6),(17,7),(31,10),(37,12),(73,21). Four have the following two-track certificates (word digits and starting residue); hh is the carry after optional reflection.

| m | h | hh | C | c | x0 |
|---:|---:|---:|---:|---|---:|
|17|7|13|1|01111|4|
|31|10|24|0|0000001000001|5|
|37|12|12|0|0010101001010101|20|
|73|21|21|0|0000001|1|

The direct graph code checks every edge sum, degree and connectivity for each. The last case (13,6) has explicit path, vertex encoded i+13j, 0<=j<3:

    0,13,34,38,21,5,9,17,29,30,16,10,4,22,37,35,25,1,12,2,
    24,36,23,3,11,15,31,28,18,8,6,20,26,33,14,32,27,19,7

It visits each of 39 residues once and its edge sums reduce to 0,a,b using 3b=6a. Endpoints 0 and 7=a/2. Case m=1 has no distinct specified endpoints and is excluded. No assumption of cyclicity is needed; presentation ma=0, db=ha has exactly md elements and covers any abelian group generated by a,b with these parameters.

### Replay

- [Direct graph and template](../sims/multiwind_agent37.py), run python3 multiwind_agent37.py: 28,161 direct factors, 7,108,381 vertices, 14,056 connected; 3,276 L=1 checks; all five exceptional representatives PASS.
- [C++ finite census](../sims/multiwind_census_agent37.cpp), build g++ -std=c++17 -O3 multiwind_census_agent37.cpp -o multiwind and run ./multiwind 2001 3 and ./multiwind 2501 2003. The reported five exceptions are closed by the preceding explicit certificates. Older predicates reproduce earlier analytic sufficient tests; they are not necessary conditions. maxq refers to successful new balanced tests only.

This is an all-order analytic multiwinding/template theorem and a bounded exact index-three theorem. It does not settle unrestricted index three, let alone all odd-index or more-than-three-sum endpoint pairs. Further work should focus on a genuinely general arithmetic or structural argument, not merely extending the numerical bound.
