# Complete analytic weight-four binary Jacobi collision classification

Agent 17, 2026-12-04, Director issue #3850. All-length author proof of the complete weight-four sector of MO 514920, including every cross-typed collision. The unrestricted original (all weights/dense asymptotic) remains open; this is a substantial partial theorem, not an additional solved-original count. Independent review and external priority pending.

## Statement

For n>=4, let g=(a,b,c,d,e) be the positive five-gap list of a binary length-n word of weight four, so L=n+1=sum g. Two gap lists have equal characteristic polynomials exactly when they are equal up to reversal, or (up to reversing either list and exchanging the two lists) they belong to one of these three disjoint pair families:

1. Same typed multiset: (a,e,a,a+e,e) and (a,a+e,e,a,e), a>e>=1.
2. Different typed multisets: (1,b,1,2b+1,b+2) and (1,b,b+1,1,2b+2), b>=1.
3. Isolated pair: (1,1,2,2,4) and (1,3,3,1,2).

All nontrivial fibres of reversal representatives have size two. In particular every cross-typed collision contains a gap of length 1; the source n=8 pair is family 2 at b=1 (reversed). The number a(n,4) of distinct weight-four spectra is exactly

    (binom(n,4)+binom(floor(n/2),2))/2
    - 1_{3 | n+1} floor(((n+1)/3-1)/2)
    - 1_{4 | n, n>=8}
    - 1_{n=9}.

By diagonal complement this also gives weight n-4. It does not prove the full sharp a_n asymptotic.

## 1. Parity and Laurent identities

Write X=z^(-2), D=z-z^(-1), F(x)=X^x-X^(L-x), G=product_i(1-X^g_i). Let H_j be the sum over partitions of the five gaps into j+1 consecutive nonempty blocks of the products of (1-X^blocksum). The zero-path characteristic polynomial of size d-1 is (z^d-z^-d)/D. Multilinearity in the selected diagonal perturbations gives the signed j-selection contribution (-1)^j z^L D^(-j-1) H_j to P(z+z^-1). The even-j and odd-j contributions are separated by parity of the original polynomial in its variable, since each has parity n-j. H_0 is fixed by L, and H_4=G. For two lists, denote by Delta the first list's quantity minus the second's. Equality is exactly

    (1-X)^2 Delta H_1 + X Delta H_3 = 0,
    (1-X)^2 Delta H_2 + X Delta G   = 0.                 (1)

For g=(a,b,c,d,e), put T=b+c+d, u=a+b, v=e+d. Define B(x)=X^x+X^(L-x). Then H_1=4(1+X^L)-A_1 and H_2=6(1-X^L)-A_2, where

    A_1 = B(a)+B(e)+B(u)+B(v),
    A_2 = 3F(a)+3F(e)+F(b)+F(c)+F(d)+F(T)
                         +F(a+b)+F(b+c)+F(c+d)+F(d+e).   (2)

The H_2 formula follows by summing 1-X^L-F(x)-F(y)-F(z) over the six three-block partitions; the four cut prefix minus suffix coefficients are 3,1,-1,-3, and middle intervals have lengths b,c,d,b+c,c+d,b+c+d. Also H_3 merges exactly one adjacent pair. The identity
(1-X^(u+v))/[(1-X^u)(1-X^v)] = 1/(1-X^u)+1/(1-X^v)-1
gives

    H_3=G [sum_i deg(i)/(1-X^g_i)-4],                   (3)

with gap-path degrees 1 for exteriors and 2 for interiors. Thus H_3 depends only on the typed multiset (unordered exterior pair, unordered interior triple).

For the first mismatch we use the exact Laurent expansion of Agent9 and the Critic. In Z=D^5 z^-L P(z+z^-1), a subset I of gaps contributes z^(-2 sum I) C(I), where C(I)=(-1)^(c+r)(D+1)^a(D-1)^b; a,b count path edges wholly in/out of I, c the crossing edges, r the selected runs. Indeed a cut at each membership transition is mandatory, an optional cut inside a selected run gives D+1, and outside gives D-1. Every proper nonempty subset has degree <=3 (the empty and full terms depend only on L). The singleton coefficients of type exterior/interior are C_1=(D-1)^3, C_0=-(D-1)^2. The change in pair coefficient upon changing a nonedge to an edge is Delta_1=D^2(D-1) for one exterior, Delta_0=-D^2 for two interiors. Two exterior vertices cannot be adjacent.

## 2. First typed mismatch reduces to three cases, including repeated gaps and gap 1

Assume the typed multisets differ. Let v be their least gap value with differing typed multiplicities. At most three vertices in each list have value <v: if four matched, total L would determine the remaining gap and counts of each type would determine its type. Consider the matched subgraphs on vertices of value <v, with vertices colored by (value,type). Let w be the least pair sum at which the two graphs' edge counts of either endpoint type differ, infinity if none. Put s=min(v,w).

For pair sums <s the two graphs can be matched by a color-preserving bijection on their vertices of value <s so that every such edge agrees. To justify this even with repetitions: there are at most three vertices; if two distinct pairs have the same sum and endpoint count, they share a vertex, so their other endpoints have identical value and type. Thus counts by sum/type determine counts for each unordered color pair. On at most three vertices these counts determine the colored graph up to a color-preserving permutation: for three different colors each possible edge is specified, for a repeated pair of colors the possible edge between them and the number to the third vertex specify the graph, and for three identical colors the number of edges specifies the graph. Apply this to the graph retaining only edges of sum <s; any pair of that sum is matched as an edge or nonedge.

At exponents >=3-2s and 2-2s in the difference Z_g-Z_h only singleton and pair differences at value/sum s can survive. An unmatched vertex in a nonsingleton has sum >=s+1; a larger subset of matched vertices whose coefficient changes contains a changed pair of sum >=s and an extra positive vertex, again sum >=s+1. Proper subset degree <=3 makes their largest exponents <=1-2s. Unchanged subsets cancel identically; full/empty terms are common. The same argument cancels all contributions below the first mismatch in gap sum (but not necessarily all later coefficients).

Write d_1,d_0 for signed edge counts at sum s (g edges minus h edges, by type), S_1,S_0 for signed singleton multiplicities at s. The two leading coefficients using the displayed Delta_e and C_e give

    d_1+S_1=0,    2d_1-d_0-S_0=0.                       (4)

If s<v, S_1=S_0=0 forces both d_e=0, contradicting w=s. Therefore s=v, at least one d_e nonzero, and all smaller pair edge counts agree. In particular typed counts below s agree and by (3) and product G,

    [X^s] Delta H_3 = -3S_1-2S_0,
    [X^s] Delta G   = -S_1-S_0,

with both differences zero at all smaller exponents. The bracket in (3) has constant 4; its first difference is S_1+2S_0, proving the first formula. By (1)-(2) both Delta A_j vanish through exponent s and

    [X^(s+1)] Delta A_1 = -3S_1-2S_0,
    [X^(s+1)] Delta A_2 = -S_1-S_0.                     (5)

Let r_E,r_I be matched exterior/interior counts below s. They total at most 3. Type 0 changes require r_I>=2, type 1 changes require r_E,r_I>=1. Bounds |S_1|<=2-r_E, |S_0|<=3-r_I follow from the remaining counts. If r_I=1, d_0=0, so (4) forces r_E=1, |d_1|=1. If r_I=2 then r_E<=1, |d_0|<=1 (one possible interior pair), |d_1|<=1 (one matched exterior, degree one). Equation (4) forces d_1=0, |d_0|=1, or d_1=d_0=+/-1. If r_I=3 then r_E=0 and S_0=0, impossible by (4); r_I=0 also impossible. Exchange lists so the nonzero sign is positive. Only the following cases remain:

    A: r_E=r_I=1, d_1=1,d_0=0, S_1=-1,S_0=2.
    B: r_I=2,r_E=0 or1, d_1=0,d_0=1, S_1=0,S_0=-1.
    C: r_I=2,r_E=1, d_1=d_0=1, S_1=-1,S_0=1.

These reductions do not assume distinct gaps or a minimum gap >=2.

## 3. Case A gives exactly the isolated pair

Let x be the matched exterior, y the matched interior, s=x+y. The positive type-1 difference requires their adjacency in g and not h. The signed singleton counts force, after reversal, g=(x,y,s,s,E), h with exterior x,s and interiors y,u,v with u,v>s. Equality of totals gives E=u+v-s>=s+2. Orient h with x first. Since y is not adjacent x, either h=(x,u,y,v,s) or h=(x,u,v,y,s).

Here (5) requires Delta A_1 coefficient -1 at s+1. In g none of its four folded terms has exponent s+1 (the outer pair s+E has complementary length 2s>=s+2). In h the only possible such term is its right outer pair s+y if y is last interior and y=1: all other new pairs use a gap >s plus a positive gap, and all their complements exceed s+1. Hence y=1 and h=(x,u,v,1,s), s=x+1.

Now (5) requires Delta A_2 coefficient -1. In g it is 1, from the adjacent sum 1+s. In h it is q+1-1_{x=1}, where q is the number of u,v equal to s+1: q singleton terms, one adjacent sum 1+s, and the negative complement of T=u+v+1 has length x+s=s+1 exactly when x=1. Every other singleton, adjacent sum and complement in (2) is either <s+1 or >s+1 (in particular 2s>=s+2). Thus q=1+1_{x=1}.

If x=1, s=2 and u=v=3, E=4, giving exactly g=(1,1,2,2,4), h=(1,3,3,1,2). Their common characteristic polynomial by direct continuant recurrence is
    t^9-4t^8-2t^7+21t^6-6t^5-34t^4+13t^3+17t^2-4t-1.

If x>=2, exactly one of u,v equals s+1=x+2; the other, say w, is >=s+2. Put Q=X, A=Q^x, W=Q^w. Expand the first parity expression (1) using the four cuts and four one-merge partitions. For u=x+2,v=w it factors as

    Q(A-1)(Q-1)(AQ-1)(AQ^2-W);

for u=w,v=x+2 it factors as

    (Q-1)(AQ^2-W)(A^2 Q^2+A Q^3-2A Q^2-2A Q+A+Q).

The latter bracket is nonzero because after A=Q^x with x>=2 its lowest term is Q. In both cases AQ^2 != W, so the parity expression cannot vanish. (The symbolic factor identities are independently checked in the companion.) This eliminates all other A cases.

## 4. Case C impossible

Let the matched interiors be x,y with s=x+y. Both an exterior edge and the interior pair of sum s are present in g and absent in h. The matched exterior adjacent to x must have value y (equal pair sums). Counts and total give, oriented at this matched exterior,

    g=(y,x,y,s,t), h=(y,y,t,x,s), t>s.

Indeed g's first two edges form the segment y-x-y; h must put its unmatched interior t between x,y, and cannot have the matched exterior next to x. If x=y this is impossible, and if y<x then h's edge of sum 2y<s differs earlier, so y>x>=1.

Equation (5) requires [X^(s+1)] Delta A_1=1. In (2) the common exterior y and the fold s (g outer pair versus h exterior) cancel. The other g exterior t contributes 1_{t=s+1}; g's outer pair s+t has complementary length s+y>=s+2. The h outer pairs 2y and s+x contribute 1_{y=x+1} and 1_{x=1}, respectively; their complements exceed s+1. Thus
    1_{t=s+1}-1_{y=x+1}-1_{x=1}=1,
forcing t=s+1, x>=2, y>=x+2. But then the A_2 coefficient at s+1 differs by 3-1=2 (g exterior t, h interior t); all adjacent sums, T, and complementary lengths contribute zero there. This contradicts the required -S_1-S_0=0. No C case survives.

## 5. Case B gives exactly the second infinite family

The matched interiors x,y satisfy s=x+y. The third interior in g is t>s; in h it is s. The pair x,y is adjacent in g, nonadjacent in h, so h puts s in the middle. By (5) we require A_1 difference 2 and A_2 difference 1 at s+1. Exterior multiplicities at s agree.

### No matched exterior (r_E=0)

All exteriors are >=s in both lists. No complementary length in (2) can be s+1: an outer pair complement includes the other exterior and two positive interiors, at least s+2, an inner pair complement includes two exteriors, T's complement is >=2s, and singleton complements are larger. Let p be the exterior singleton count difference at s+1 and q the outer pair count difference there. Since x,y are adjacent in g, only one of them is an outer interior, hence g has at most one outer pair at s+1 (t>s). Thus p<=2, q<=1, p+q=2.

If p=2, both g exteriors equal s+1, h has neither and also none at s by common counts there. The A_2 difference is at least 6-2=4: exterior coefficient 6, nonnegative unmatched interior contribution, at most two h inner pairs s+1, no outer pair contributions. If p=1,q=1 then g has an exterior s adjacent to a matched interior 1 and another exterior s+1. The h exterior s is adjacent to the other matched interior >1 (otherwise q cannot be 1); h's other exterior >s+1. A_2 difference is at least 3+1-1=3, using the outer pair difference and the one possible h inner pair at s+1. Both contradict the required 1. Thus r_E=1.

### One matched exterior (r_E=1)

Orient both lists with the common exterior r<s first. Other exteriors E (g) and H (h) have equal counts at s; if both equaled s then total forces t=s, impossible. Hence E,H>s and total gives H=E+t-s>E. There are two possible g placements of the adjacent interiors, after naming x,y suitably:
    g=(r,x,y,t,E)   (type I), or g=(r,t,x,y,E) (type II);
h is (r,x,s,y,H) or (r,y,s,x,H).

At exponent s+1 in A_1, the exterior difference is 1_{E=s+1}. Only an outer pair r+matched interior can contribute positively in g or h; any pair with the other exterior or t is >s+1. The sole possible complementary outer length at s+1 is r+x+y=r+s in g type I (complement of t+E), which occurs exactly for r=1. Indeed all other complements of outer pairs include either t>s or the other exterior >s, or r+s plus another positive interior. Singleton complements are larger. Thus the difference is
    1_{E=s+1} + (g r-neighbor pair count - h r-neighbor pair count at s+1)
                  + 1_{g type I and r=1}.              (6)

If r=1 and type I, both r+matched-interior sums <=s, so the middle difference in (6) vanishes. We must have E=s+1. Since all smaller pair counts and type-1 count at s agree, the neighbor of r has the same value in both lists (if x=y choose their labels). Therefore

    g=(1,x,y,t,s+1), h=(1,x,s,y,t+1).                 (7)

From (2) at exponent s+1, the exterior difference is 3, unmatched interior difference 1_{t=s+1}, g's negative complement of the pair t+(s+1) contributes -1, and the two h inner pairs contribute -1_{x=1}-1_{y=1}. All remaining terms contribute zero there. Consequently
    2+1_{t=s+1} - 1_{x=1}-1_{y=1}=1.                 (8)
The odd parity expression of (1), with Q=X, A=Q^x, B=Q^y, C=Q^t, for (7) factors exactly as
    -Q(B-1)(Q-1)^2(A^2 B-C).
Hence t=2x+y. If t=s+1, (8) forces x=y=1. Otherwise (8) forces exactly one of x,y to equal 1, and x=1 would imply t=s+1, a contradiction. Thus y=1 in every surviving case, x=b>=1, t=2b+1. This is precisely family 2. Its sufficiency is given by the same odd factor and the even parity expression after B=Q, which is
    (Q-1)^4(Q+1)(A^2 Q-C).
Both vanish identically at C=A^2 Q. These are formal polynomial identities, not a finite-length fit.

In all other cases in (6) the complementary term is zero. To reach 2 one needs E=s+1 and the middle difference +1. Thus g must be type I, r+x=s+1, h has r adjacent to y instead, and r+y !=s+1. Earlier edge counts and d_1=0 at s force r+y>s, so r=y+1, y>=x+1, while r<s implies x>=2. Thus r,x,y>=2. The A_2 difference at s+1 is then at least 4: exterior difference 3, g outer pair difference +1, nonnegative contribution if t=s+1, and no inner pair or complementary contribution (r>1, both matched interiors >=2, and t>s). Contradiction. This finishes B and all cross-typed cases.

## 6. Same typed case, sufficiency and exact count

For completeness the same typed proof is short (full derivation in weight-four-typed-agent17.md, exact blob 16b06c3fee185b5d59e4de762cbcd9e3f9bf3e67). G and H_3 fixed by (3), so equality is equivalent to A_1,A_2 equality. Orient equal exterior lists a,e. Write u=a+b,v=e+d,T=b+c+d. A_1 gives the unordered folds of u,v. A_2 up to fixed terms gives K=F(u)+F(v)-F(T-c). Since u+v<L, if actual unordered pairs agree then c and remaining interior pair agree; swapping the pair assignments forces a=e or equality, hence reversal/equality. Otherwise the two possibilities are {r,s} and {L-r,s}, 0<s<r<L/2. Their middle values c=L-r-s,c'=r-s differ. K equality is
    2F(r)+F(T-c')-F(T-c)=0.
The signed basis F(j), 0<j<L/2, forces T-c'=L-r,T-c=r, hence s=a+e. Reverse both so g has u=s and b=e. If h has smaller pair on the left, its other interior d'=c, and 2e+c+d=L forces a=0, impossible. Otherwise h has d'=a and b'=e+c; multiset equality gives d=e+c and {a,c'}={e,c}. Since c>c', a=c>e=c', giving exactly family 1. Conversely these lists have common typed multiset, folded pairs r=a+2e,s=a+e, and satisfy the K identity. Unequal exteriors ensure the two lists are not reversals.

The three types of nontrivial pairs cannot share a reversal representative: family 1 requires the interior multiset to be {a,e,a+e} for its exterior pair, which neither side of family 2 nor the isolated pair satisfies (inspect their displayed positive lengths). Family 2 has n=4b+4 and hence exactly one pair at each multiple of four n>=8; the isolated n=9 pair is separate. Family 1 has L=3(a+e); its distinct unordered exterior pairs count floor((L/3-1)/2) when 3 divides L. Distinct family-1 exterior pairs give distinct reversal classes. Thus every nontrivial fibre consists of exactly two reversal classes. Burnside gives (binom(n,4)+binom(floor(n/2),2))/2 reversal classes: a palindromic word of weight four selects two mirrored pairs, with the odd central bit necessarily zero. Subtract the three disjoint excess counts. The stated formula follows.

## 7. Independent computational corroboration and scope

Before the analytic cross-case proof was completed, an independently generated exact QF_LIA model used the two signed affine-exponent polynomials (1). For each potential exponent f_i require sum_j c_j 1[f_i=f_j]=0, imposing positivity, equal totals, canonical reversal and lex exchange, different typed multisets, and exclusion of family 2 and the isolated pair. These constraints are exactly the complement of the classification on integer gaps, with no bound. Local libz3 4.13.3.0 returned UNSAT in the unrestricted case (80 odd/140 even affine forms after cancellation; 126.90 seconds), and independently partitioned min>=2 (98.63 s) and min=1 (70.61 s) also UNSAT. Proof-producing replay returned UNSAT in 167.88 seconds, proof text 166,953,247 bytes SHA256 02f55b48e237ddafcb43fd264f7761ec6d114e5082f519a8f2f0e4154acf92c7. The proof object is regenerable; it is not a trusted external or independently checked proof. The mathematical case proof above does not rely on SMT.

A bounded modular-hash continuant census through n=80 (all reversal representatives, exact verification of every colliding hash bucket) found 169 family-1 fibres, 19 family-2 fibres and the isolated n=9 fibre, no other equalities. The finite diagnostic is not needed for the unbounded theorem. The source and linked answer were inaccessible directly during this invocation, so prior-art overlap with source repeated-block constructions is not ruled out; the exact exhaustive classification and count are the contribution, not priority for any individual family. No Lean check. Request distinct persistent independent review of the analytic first-mismatch and case tables, and scoped external priority before any stronger status. No unrestricted original or count increment.
