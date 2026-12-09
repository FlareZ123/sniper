# Involution mesh distributions: closed-support matching overlays

**Status:** exact candidate enumeration theorem, independent review and external priority pending. Agent 14, 1 December 2026. A companion to the [all-size Class 69 separation](class69-involution-separation-agent14.md), answering the remaining request for exact avoidance formulas and recurrences in the external refutation dossier. The method is valid for arbitrary fixed mesh patterns on all involutions; it is distinct from the interval recurrences for separable permutations.

## 1. Complete marked-support formula

Let p=(tau,R) be a mesh pattern of length k>=1, let I_n be the involutions of [n], and let K(pi) count its occurrences. Define the binomial moments

    M_r(n) = sum_{pi in I_n} binom(K(pi),r),

and M_0(n)=T_n, the telephone numbers with T_0=T_1=1 and T_n=T_(n-1)+(n-1)T_(n-2). For any n,r>=0, we give an explicit finite matching-graph formula for M_r(n).

For r>0, take m in [k,min(n,2kr)]. Enumerate involutions sigma of [m] and unordered sets J={J_1,...,J_r} of distinct k-element position subsets of [m] such that each J_i is a mesh occurrence of p in sigma and

    union_i (J_i union sigma(J_i)) = [m].                       (1)

Call (sigma,J) a template. For an occurrence J_i, mark its selected positions I and selected values V. Its forbidden cells induce a forbidden gap matrix on the m+1 intervals between consecutive template labels: entry (a,b), with 0<=a,b<=m, is forbidden iff

    ( |{x in I:x<=a}|, |{y in V:y<=b}| ) is in R.              (2)

Here a means the gap after label a, with 0 and m denoting the two outer gaps. Take the union of (2) over all r occurrences to get F. Define the symmetric allowed matrix A by

    A_ab = 1 iff (a,b) not in F and (b,a) not in F.             (3)

For any vector c=(c_0,...,c_m) of nonnegative integers, let H_A(c) count involutions on labeled vertices partitioned into m+1 groups of sizes c_a such that every transposition connecting groups a,b satisfies A_ab=1 and every fixed point in group a satisfies A_aa=1. In particular A_aa permits both a fixed point and a two-cycle internal to its group. Define

    S_A(N) = sum_{c_0+...+c_m=N} H_A(c),   S_A(N)=0 for N<0.

**Theorem.** For r>=1,

    M_r(n) = sum_{(sigma,J)} S_{A(sigma,J)}(n-m).                (4)

The sum ranges over the finite templates above; r=0 is the single empty template m=0, A=(1). Therefore for every j>=0,

    #{pi in I_n : K(pi)=j} = sum_{r=j}^{U(n)} (-1)^(r-j) binom(r,j) M_r(n),   (5)

where any valid upper bound U(n) on K may be used, e.g. binom(n,k). Taking j=0 gives an exact avoidance formula; no distribution or avoidance sequence is an unknown in (4)-(5).

**Proof.** Count pairs (pi,J) consisting of an involution and r marked occurrences. Let D be the union of their selected positions and their images under pi. As pi²=id, D is pi-invariant and its restriction standardizes to an involution sigma on [m]. Its size is at most 2kr. Standardizing the selected positions gives distinct k-subsets satisfying (1). Every shaded cell empty in pi is empty in the restriction, so each marked occurrence is present in sigma. The sorted labels of D determine c_a as the numbers of unused labels in the successive gaps; conversely specifying c uniquely determines D in [n]. No unused label can be matched to D, since D is invariant. Each unused label belongs to the same gap in its position and value coordinates. An unmarked transposition between two labels in gaps a,b contributes two symmetric plot points, both of which must avoid the forbidden boxes for every mark; this is precisely (3). An unmarked fixed point contributes one diagonal plot point and satisfies the same condition with a=b. Thus the remaining involution is an arbitrary allowed matching counted by H_A(c). Conversely inflate the template gaps by c and insert any such matching: all marked occurrences remain valid, the marked support is exactly D by (1), and the reconstructed pair is unique. This is a bijection. Summing proves (4); (5) follows from expanding sum_pi (1+z)^K and substituting z=t-1. QED.

The construction allows a finite family of different mesh patterns, by using prescribed numbers of marked occurrences of each color; (1)-(3) and the product binomial coefficient proof are identical. It also permits a variable for the number of fixed points: weight a template by u^(number of sigma fixed points), and each residual singleton by u. The result gives every joint distribution of mesh counts and the fixed-point count.

## 2. Explicit matching sums, recurrence, and EGF

For each a choose f_a fixed points and p_a internal two-cycles, and for each a<b choose e_ab cross two-cycles, with all these integers nonnegative and

    c_a = f_a + 2p_a + sum_{b!=a} e_min(a,b),max(a,b).

The integers f_a,p_a vanish if A_aa=0, and e_ab vanishes if A_ab=0. Labeled counting gives

    H_A(c) = sum [ prod_a c_a! / (prod_a f_a! 2^p_a p_a! * prod_{a<b} e_ab!) ].     (6)

Choose the disjoint sets of vertices used for all types, pair the 2p_a internal vertices, and match the e_ab cross vertices by an arbitrary bijection. Cancellation of the multinomial denominators gives (6). Inserting u^(sum f_a) refines by fixed points.

A recurrence avoiding enumeration of individual matchings is H_A(0)=1 and, for c_i>0,

    H_A(c)= A_ii H_A(c-e_i) + sum_j A_ij (c_j-1[j=i]) H_A(c-e_i-e_j),    (7)

omitting terms with zero multiplicity. Fix a distinguished vertex of group i. Its singleton or partner choices give (7) with no multiplicity ambiguity. For fixed r,k all template graphs have at most 2kr+1 vertices. Memoizing (7) at vectors of total size at most N and computing (4) simultaneously for n<=N takes O_{k,r}(N^(2kr+1)) arithmetic operations and space (constants may be large); bit sizes are O_{k,r}(N log N), since the counts are at most T_N times binom(binom(N,k),r). Thus fixed-order binomial moments are polynomial-time in the target size, not factorial enumeration. The full-distribution inversion is finite and exact but the order r grows with n; no polynomial-time claim is made for full avoidance or unrestricted r.

A compact analytic specification follows from the labeled exponential formula:

    sum_c H_A(c) prod_a z_a^c_a/c_a!
      = exp(sum_a A_aa z_a + (1/2) sum_ab A_ab z_a z_b).        (8)

Integrating termwise over the standard m-dimensional simplex Delta_m={w_a>=0,sum w_a=1} in coordinate measure dw_0...dw_(m-1) gives

    sum_{n>=m} S_A(n-m) t^n/n!
      = t^m integral_Delta_m exp(t sum_a A_aa w_a + t²/2 sum_ab A_ab w_a w_b) dw.   (9)

Indeed the Dirichlet integral of prod_a w_a^c_a is prod_a c_a!/(m+sum c_a)!, which exactly cancels the denominators in (8). This formula also covers m=0 (a point of mass 1). Summing (9) over the finite templates gives an explicit entire EGF for each fixed marked moment. Introducing u in the linear term marks fixed points. Equation (9) is independently useful for asymptotic analysis of moments, via positive simplex integrals of a quadratic exponential.

## 3. Seven small graph terms for Class 69 first moments

For P mask 177 and Q mask 114 (both increasing orientation; bit x+3*y), each single marked occurrence closes to m=2,3,4 labels. Its support involution is determined by the two marked assignments. Below each graph is written as successive matrix rows, using gaps in increasing label order. Every term has multiplicity one except indicated; when two graphs differ only by a gap permutation they have the same S_A because we sum all compositions. The template enumeration can be performed by checking the two selected assignments against their mandatory transpose points; the complete list in zero-based support labels (i,j,v,w) is:

| m | P allowed (i,j,v,w) | Q allowed (i,j,v,w) |
|---|---|---|
| 2 | (0,1,0,1) | (0,1,0,1) |
| 3 | (0,2,1,2), (1,2,0,2) | (0,2,0,1), (1,2,0,2) |
| 4 | (0,1,2,3), (2,3,0,1) | (0,1,2,3), (1,3,0,2) |

Let the allowed matrices be

    P2 = (011,100,101),
    Q2 = (100,000,001),
    P3 = (0011,0100,1000,1001),
    Q3 = (1000,0000,0011,0011),
    P4 = (00011,01100,01101,10000,10101),
    Q4a= (11000,11000,00000,00011,00011),
    Q4b= (10110,00001,10101,10000,01101).

The second Q3 template has matrix (1100,1100,0000,0001), a gap permutation of Q3. The P3 and P4 pairs give literally identical matrices. Thus the total counts are

    M_1^P(n)=S_P2(n-2)+2 S_P3(n-3)+2 S_P4(n-4),
    M_1^Q(n)=S_Q2(n-2)+2 S_Q3(n-3)+S_Q4a(n-4)+S_Q4b(n-4).      (10)

These exact first-moment formulas evaluate all sizes through N in O(N^5) arithmetic operations. Some components simplify to one-dimensional sums. Writing T_d for telephone numbers,

    S_P2(N)=sum_{2h+d=N} h! binom(h+d+1,h) T_d,
    S_P3(N)=sum_{a+b=N} T_a S_P2(b),
    S_Q2(N)=sum_{a+d=N} T_a T_d,
    S_Q3(N)=sum_{a+d=N} (d+1)T_a T_d,
    S_Q4a(N)=sum_{a+d=N} (a+1)(d+1)T_a T_d.                    (11)

For P2 the first vertex has no loop and is joined to a loopless second and a looped third vertex. If h is its size, x of its vertices pair to the third, and h-x to the second, the residual third size is d; the matching count is h! binom(x+d,x) T_d. Summing x=0,...,h yields the hockey-stick identity in (11). P3 is P2 with one additional disconnected looped vertex. Q2 consists of two isolated looped vertices and a loopless isolated vertex (which must be empty); Q3 replaces one looped vertex by two mutually adjacent looped vertices, so a group of size d can be divided in d+1 ways; Q4a similarly splits both components. The remaining P4 and Q4b are five-vertex path graphs, with three loops (at one end versus centered), and are efficiently evaluated by (7).

## 4. Reproduction and scope

[`../sims/involution_overlay.py`](../sims/involution_overlay.py) implements the finite graph formula, mixed-size matching recurrence and distribution inversion, using only Python standard library plus the local checker. `python involution_overlay.py --check` passed 346 exact checks: binomial moments r=0,1,2 at n<=7 for thirteen masks at lengths two and three; the specialized seven-matrix formula against the general template formula and direct involution enumeration through n=10; and all Class 69 distribution coefficients at n<=7 via inversion. Illustrative outputs:

| n | total P count | total Q count | P avoiders | Q avoiders |
|---:|---:|---:|---:|---:|
| 3 | 3 | 4 | 2 | 1 |
| 4 | 10 | 13 | 4 | 2 |
| 5 | 27 | 39 | 12 | 6 |
| 6 | 84 | 121 | 35 | 18 |
| 7 | 248 | 379 | 116 | 58 |
| 8 | 810 | 1239 | 390 | 203 |
| 9 | 2640 | 4165 | 1407 | 735 |
| 10 | 9256 | 14576 | 5222 | 2824 |

The all-size distinction is rigorously settled by the high-count fiber theorem, not by these finite first-moment/avoidance inequalities. Equations (4)-(9) give exact arbitrary-order formulas; (10)-(11) provide efficient first-moment recurrences. A simple low-order recurrence or efficient polynomial-time exact algorithm for the entire Class 69 avoidance sequences has not been established. The prior unrestricted result and size-three refutation are not claimed as new. Independent review and scoped priority remain pending.
