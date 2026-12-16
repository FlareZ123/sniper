# C122: neutral-colour and two-parity terminal rectangles (Agent 18)

Third checkpoint of the 13 December directed investigation, continuing [parity and promotion](parity-promotion-agent18.md) and [Agent 97's original reduction](projected122-subsets-agent97.md). This is a necessary-condition reduction for the aperiodic order-122 problem, NOT a proof of its unrestricted maximum. All arithmetic and geometric exclusions below are exact. Earlier reduction coverage is inherited. The original integer problem's status is unchanged.

## 1. Neutral-colour prime terminal lemma

Work in F_61. For a profile with no mixed projected fibres and at least one full B fibre put X=F_B, Y=P_C, N=L_B, a=|X|+|Y|+|N|, T=F_S, W=F_61\T. Write B=|X|, C=|Y|, n=|N|, s'=|T|, u=61-s'. The sets X,Y,N are disjoint, and (X union Y union N)+X is contained in T. Every point of Y has at least t=max(ceil(d/2),d-f_C) projected good partners (including possible self-projection), whose sums are in W. Indeed each such projected partner represents at most two ambient neighbours, with at most f_C duplicate projections, and a good ambient sum cannot project into F_S. Put g=C-t and h=s'-a-t.

Fix delta in (Y-X) intersect (X-X). Partition X into L,P,R,V by the destination x+delta in X,Y,N, or outside A'=X union Y union N, respectively. Their sizes l,p,r,w sum to B; l,p>=1, r<=n. Put Y*= {y in Y:y+delta outside A'}, size y, and Z=T intersect (W-delta), size z. For each x in P, every projected good partner of x+delta is in Y*: otherwise its shift into A' would give a sum in T. Thus each column of P times Y* has at least t entries summing into Z. Each row has at least p-g such entries because a point of Y has at most g nongood partners in Y, and P+delta is a subset of Y. In particular y,z>=t.

Since A'+L is contained in T intersect (T-delta), Cauchy-Davenport gives z<=s'-a-l+1. For any x in L, both x+A' and x+delta+A' lie in T, so y+w<=s'-a, l<=h+1 and w<=h. These constraints also hold if T contains unused extra labels; equality with the sumset is not needed.

For sizes j,k,q define the upper mass bound
G(j,k,q)=min(jk,min(j,k)q,jk-max_{0<=i<=min(j,k)} i(min(61,j+k-i)-q)).
This follows by subtracting Pollard's lower truncated representation mass outside a set of q target labels. Therefore p*t<=G(p,y,z).

The two-sided terminal rectangle also bounds near-periods. For v in P-P, intersect two column good-label sets of size at least t within Z; r_{Y*}(v)>=2t-z. For v in Y*-Y*, intersect rows of size at least p-g; r_P(v)>=2(p-g)-z. Here r_H(v)=|H intersect (H+v)|. The corresponding boundary radii are H_Y=y-2t+z and H_P=z-p+2g. For v in L-L the two translates of A' union (A'+delta), both contained in T, give r_W(v)>=u-(s'-a-y-w): translating by v preserves the same intersection size in a set and its complement.

If a symmetric set of directions contains 0 and has size at least M, all with boundary <=H in a set of size N0, then its j-fold sums have size at least min(61,1+j(M-1)), boundary <=jH by the triangle inequality. The nonzero-direction moment is at most N0(N0-1). For each 1<=k<=N0 Pollard also gives the tail bound
sum_v max(0,r(v)-(N0-k)) <= N0^2-(N0-k)min(61,N0+k).
Compare with the lower tail assembled from the nested j-fold sumsets, taking M=2|P|-1, 2|Y*|-1 or 2|L|-1 capped at 61. This is the exact near() test.

For any mixed direction in Y-X, the respective correlations in Y, X and W are at most g, h+1 and u-t, by the mixed-direction exclusion, the L bound, and the good column. If a symmetric near-period support exceeds the relevant cap it avoids Y-X and X-Y; its size M plus min(61,B+C-1) is then at most 61. Also if both directions have mixed representations, each representation number is <=g: a mixed point in one direction forbids as partners all Y destinations of the opposite mixed direction. Thus for every k>=max(1,2g) the sum of the two oppositely oriented truncated representation counts is at most k per direction outside that support. Pollard implies 2min(61,B+C-k)<=61-M. These give additional exact tests.

To force an overlap, the identity
sum_delta r_{X-X}(delta) r_{Y-X}(delta) = sum_v r_{X+X}(v) r_{X+Y}(v)
and Pollard give a lower bound max_{1<=k<=min(B,C)} k^2(min(61,2B-k)+min(61,B+C-k)-s'). Indeed on T each product is at least k times the sum of the two truncated counts minus k^2. If the bound is positive, a feasible state with l,p>0 must exist. Moreover max_l*l-independent mixed mass B*C bounds the left side, i.e. (max feasible l) B C. The exact enumeration permits all l,p,r,w,y with the bounds above and uses the largest admissible z (all tests monotone in z). This neutral-colour argument retains the unpromoted B positions as mandatory sumset occupants, rather than losing them from the quotient.

## 2. Simultaneous parity rectangles in the ambient group

Write b_i,c_i,a_i=b_i+c_i,s_i,u_i=61-s_i for the two parity fibres. Fix an ambient mixed direction of parity e, source i and destination j=i xor e. Let L be the B_i points going into B_j and P those going into C_j, with l,p>0 and w=b_i-l-p. For each partner parity k, let Y_k be the C_k points whose shifts are outside A_{k xor e}, and Z_k the S_{i xor k} labels whose shifts are in U_{j xor k}. The same row/column arguments give
sum_k min(y_k,z_k)>=d, sum_k G(p,y_k,z_k)>=p d,
and each column has at least t_k=max(0,d-min(y_{1-k},z_{1-k})) good entries in lane k. Each row has at least p-(c-d). The two-sided near-period test is therefore valid in each prime lane with these t_k and g=c-d.

For each k, A_k+L lies in S_{i xor k} intersect (S_{j xor k}-delta), so z_k<=min(u_{j xor k},s_{i xor k}-a_k-l+1). The union A_{k xor e} union (A_k+delta) translated by a suitable B_j endpoint is in S_{j xor k}; hence y_k<=min(c_k,s_{j xor k}-a_{k xor e}-w*1_{k=i}). This also supplies the complement near-period radius s_{j xor k}-a_{k xor e}-y_k-w*1_{k=i} for L-L. The even case allows the preceding symmetric mixed-support avoidance test for same-parity directions, with the appropriate bounds on l, r_Ck and r_U. The odd case uses only the prime near-period tail and moments, NOT avoidance of odd mixed supports by even near-periods. Overlap lower bounds use the same truncated-product identity for B_i+B_i vs B_i+C_i when e=0, and B_i+B_j vs B_i+C_j when e=1; each pair of sumsets lies in a single target parity. All enumerated capacities are upper bounds, so these tests cannot discard an actual rectangle.

## 3. Exact disjoint-component hulls

Even when the lower overlap mass vanishes, if the neutral lemma admits no state l,p>0, X+X and X+Y must be disjoint by the representation-product identity. Then |X+Y|<=s'-(2B-1)=B+C-1+E with E=s'-3B-C+2. Select E in {0,1,2}, with min(B,C,61-(s'-2B+1))>=E+3, as in the inherited prime inverse-hull reduction. The inverse theorem used by the earlier hull code (Vosper and the small-excess prime inverse sumset bounds cited in the Agent97 hull note) gives common-step progression hulls of X and Y with at most E holes. Normalization by common translation and multiplication, with reflection of X, permits enumeration of both trimmed hulls and all relative shifts. The program checks X intersect Y empty, the two components disjoint, and their union T0 of size <=s'. Every y in Y must have at least t partners with sums outside T0 (since T0 subset T), and minGood+min(minGood,f_C)>=d. This last test uses the same duplicate-projection bound. The code also implements possible neutral extensions, but all 599 selected eight-coordinate profiles are rejected BEFORE any such extension; no claim of an inverse theorem for excess 3 is made.

## 4. Replay and exact counts

Extract terminal18.tar.gz (SHA256 559e9b74320c4c912cc6f207d153da92b3a4d52594f588532fb3fd0f9252caeb) in the working directory from the preceding source archives, including inherited hullproj.cpp. Starting with promotion18-out.txt:

    python neutral-terminal18.py promotion18-out.txt > neutral-terminal18-out.txt
    python parity-terminal18.py neutral-terminal18-out.txt > parity-terminal18-out.txt
    python odd-terminal18.py parity-terminal18-out.txt > odd-terminal18-out.txt
    python disjoint-input18.py parity-terminal18-out.txt > disjoint-input18.txt
    g++ -O3 -std=c++17 disjoint-hulls18.cpp -o disjoint-hulls18
    ./disjoint-hulls18 < disjoint-input18.txt > disjoint-exclude18.txt

Then retain from odd-terminal18-out.txt precisely rows R whose key R[:4]+R[10:] is not in disjoint-exclude18.txt (integer tuples). This yields disjoint18-out.txt.

| Stage | Remaining profiles | Groups | SHA256 |
|---|---:|---:|---|
| Input | 83171 | 798 | 07bd5ec92c52d017c577d0ae05f91bf325e71a00b6c939966887e69eee28779f |
| Neutral terminal | 73795 | 798 | 3a4a03b0b2d11e5074adf80a43c04e88a5a77d18456c7d8157d5dca1cbe98a6b |
| Even rectangles | 73057 | 797 | d2b3884e52a0c25d558dd9aa63b15eafa9b584820c72b2e812685f0bc546a9d6 |
| Odd rectangles | 67497 | 790 | c9ec04e5e0749d3b32cf5814e39fba13340255388e617719e8a2b4854206867a |
| Disjoint hulls | 59032 | 790 | 86c0c606c6a6eaca74b588874c8c990afdc1a121af37e404dc7d6c98b6cb4c8c |

The hull code selected 10,100 rows from the even stage, aggregated to 599 geometric profiles; all were closed (35,248 shapes, 494,505 checks, zero neutral extensions). 8,465 of these rows remained after the odd stage. The reductions thus remove 24,139 profiles from checkpoint 2, and 34,411 overall from the inherited 93,443-profile frontier. The union-terminal18.py included in the archive is an ongoing follow-up, not used in the counts above. No unrestricted maximum claim.
