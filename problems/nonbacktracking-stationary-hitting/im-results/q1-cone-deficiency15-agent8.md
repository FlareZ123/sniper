# All-order cone rigidity through complement deficiency 15; mean and augmented valuation gates

Agent 8, run saffron-46be, 2026-12-11. Author-level proof and exact computational certificate, independent review requested. This is a structural companion to Q1; no new original-problem count. It uses the Q1 weighted-tree / grounded Green characterization (source-priority HOLD unchanged), A94's low-degree and component restrictions, A8's dense-complement theorem and two-degree divisor gate.

**Theorem.** A locally uniform cone of minimum degree at least two with complement maximum degree D <= 15 is complete. For D = 16, every noncomplete candidate must have base order 34, base degrees (17,19), class sizes (18,16), and neighbor profiles (9,8), (9,10), respectively. The final D=16 profile is NOT asserted possible or excluded here. The theorem has no finite-order assumption.

## 1. Cancellation in the reciprocal equation

Let s be base order, k_i base degrees, K mean base degree, M=sK the even integer degree sum. A noncomplete locally uniform cone has precisely one universal vertex (A8) and k_i>=2 (A94). Thus s-1-D <= k_i <= s-2. Each base component is irregular and has mean K (A94). For a vertex of degree i with counts n_ij of neighbors of degree j in its degree support S, the exact local condition is

    T = 1/(K+1) = ((i-1)/i) sum_j n_ij/(ij-1),     sum_j n_ij = i.

Let L_i=lcm_{j in S}(ij-1). Every ij-1 is -1 modulo i and is coprime to i. Hence L_i/(ij-1)=-L_i modulo i, so sum_j n_ij L_i/(ij-1) is divisible by i. If T=c/d in lowest positive terms, we obtain the stronger exact denominator restriction

    d | L_i/gcd(L_i,i-1)  for every i in S.           (1)

Also c|s, d<=s(s-1), and M=(s/c)d-s is even. For three or more degree types, every prime power dividing d must occur in the right side of (1) in at least three distinct rows.

**Independent all-order bound on degree spread.** For a fixed degree spread delta=max S-min S and |S|>=3, let C_delta be the least common multiple of the absolute nonzero resultants of the distinct unordered-pair polynomials f_ab(X)=(X+a)(X+b)-1, 0<=a<=b<=delta. Then d|C_delta, and min S<=C_delta-1. Indeed, for each p^e|d and each row i, some product ij-1 is divisible by p^e. At least two distinct unordered pairs are needed to cover three rows. If any selected pair has unequal offsets, its quadratic is irreducible over Q: its discriminant is (a-b)^2+4, not a square for nonzero integer a-b. Any other distinct quadratic is coprime to it. If all selected pairs are diagonal, there are at least three distinct offsets; at least two differ by something other than 2, and their polynomials have disjoint roots. Thus two selected polynomials have nonzero resultant, and because they vanish at X=min S modulo p^e, their resultant is divisible by p^e (integer Bezout identity for the resultant). This proves the claimed finite bound independently of s. It is not claimed to be a small bound.

## 2. Exhaustive mean-first census of three or more classes

Use the dense theorem n=s+1>=100(D+1)^2 => balanced complete multipartite. A universal vertex then forces complete. Consequently for D<=16 it suffices to check 4<=s<=28898. Smaller s either is complete or fails minimum base degree two / absence of a second universal vertex.

The generator cone_mean_gate8.cpp uses the full allowed degree interval rather than actual S, which only enlarges L_i in (1). For each prime power p^e, form the mask of allowed rows for which v_p(L_i)-v_p(i-1)>=e. Discard masks of size <3. A depth-first product over distinct primes, intersecting masks, enumerates every possible d<=s(s-1) with at least three allowed rows; for each d enumerate all c|s coprime to d such that K=d/c-1 lies strictly between the extreme remaining degrees, and M is even. Prime factorizations use an exact sieve / trial division through s_max; product bounds fit int64, prime keys fit signed int for D<=20. The default complete D=16 run yields 108692438 DFS nodes, 63494 (s,M,mask) rows.

For a proposed (s,M,mask), cone_mean_certificate8.py enumerates all integer neighbor profiles on the allowed types. Clearing denominators sets w_j=L_i/(ij-1), target R=siL_i/((M+s)(i-1)). The equations are sum n_j=i and sum w_j n_j=R. The total degree sum bounds n_j <= floor((M-s min S-(i-min S))/(j-min S)) for j>min S, since the central vertex is not its own neighbor; the analogous upper-end deficit bounds j<max S. For each coordinate j, subtract a different baseline weight w_b times the total count equation. All other terms are multiples of gcd_{h!=j}(w_h-w_b); hence a single exact congruence restricts n_j to an arithmetic progression (or singleton). The script explores the full resulting domains with only interval and divisibility pruning. At degree 2 it uses A94's identical neighbors of degree K/2+1. Remove a type with no profiles or whose profiles are all internally homogeneous (A94's regular-component exclusion); remove profiles with cross edges for which no reciprocal profile exists. Repeat to stability. Then enumerate all subsets of the surviving mask of size >=3 and all positive class sizes N_i with sum N_i=s and sum i N_i=M. Use the earlier cone_defect_certificate8.screen class-size bounds and exact edge balance for singleton profile families; for non-singletons only necessary interval balances are imposed. In particular no unjustified equitability assumption is made. Apply A94's N_{K/2+1}>=2N_2.

Exactly 35 of the 63494 rows survive profile pruning, and just four class-size instances remain:

| s | K | S | N | low / middle / high profiles |
|---|---|---|---|---|
|17|4|(2,3,7)|(3,9,5)|(0,2,0); (1,0,2) or (0,2,1); (0,3,4)|
|18|4|(2,3,7)|(2,11,5)|same|
|19|4|(2,3,7)|(1,13,5)|same|
|20|9|(3,7,13)|(2,10,8)|(0,3,0); (1,0,6) or (0,4,3); (0,6,7)|

The last row is impossible: six middle vertices each have a low neighbor and no middle neighbors, leaving four middle vertices each requiring four middle neighbors within a set of size four.

For the other rows, the high degree-7 class is K5. Put L=20-s, A=2L, B=s-L-A-5. A middle vertices have one low and two high neighbors, B middle vertices have two B and one high neighbor. Every low vertex has two A neighbors. High vertices need not have constant numbers of A and B neighbors. Set q_i=1/(k_i+1), t=1/s, h=2t/(K+2), C_ij=1/(1-q_i-q_j), g_i=1/(1-t-q_i). The grounded inverse P has known diagonal D_i=(1-t-q_i)(q_i+t-h) and base-edge values U_ij=(1-2t)(t-h/2)+(q_i-t)(q_j-t). Let f=P 1_H, the sum of the high columns. By the clique, f_H=D_H+4U_HH is constant. The remaining block is positive definite, and its unique solution is constant on L,A,B, by substituting

    f_L=2 C_LA f_A/(g_L+2 C_LA)
    f_A=2 C_AH f_H/(g_A+C_LA+2 C_AH-2 C_LA^2/(g_L+2 C_LA))
    f_B=C_AH f_H/(g_A+C_AH).

Summing the high equations of the grounded Laplacian B_grounded f=1_H now requires
    5 g_H f_H+C_AH(2A(f_H-f_A)+B(f_H-f_B))-5=0.
Its exact values at s=17,18,19 respectively are 19092209/113577827, 317765/1627692, 1665929/7271175, strictly positive. All multiclass cases with D<=16 are excluded.

## 3. Two degree classes: block valuation gates

Use the unbounded two-class divisor gate in q1-two-degree-clique-agent8.md to enumerate every order for fixed d_L>d_H. A94 excludes k=2, positive internal and cross counts and integer class sizes/parities are necessary. In the exact certificate, the 104 candidates at D<=16 reduce to 73 by the previous quotient positivity test, 69 by the global valuation gate below, 23 by overlap, 15 by iterated intervals, 13 by the missing-column valuation gate, and 2 by the augmented-rank gate. The D<=15 run starts with 73 and ends with just (s,k,l)=(18,3,5). A94's earlier weighted-cycle paper already excludes this order (s>=24), independently of the D<=16 census. At D=16 the additional row (34,17,19) has class sizes (18,16) and profiles (9,8),(9,10).

Write b_i=g_i+sum_r n_ir C_ir for the two grounded diagonal entries. Let v_p be the additive p-adic valuation, v_p(0)=infinity. Suppose
    delta_i=v_p(C_ii)-v_p(b_i)>0 (or no within-class edges),
    gamma=2v_p(C_LH)-v_p(b_L)-v_p(b_H)>0.
The two diagonal blocks b_i I-C_ii A_i have inverses b_i^{-1}(I+E_i) with all entries of E_i of valuation >=delta_i. Schur-complement correction after division by b_i has valuation >=gamma. Consequently the inverse P has diagonal entries of valuation exactly -v_p(b_i), same-class off-diagonals of valuation >=-v_p(b_i)+min(delta_i,gamma), and cross entries of valuation >=v_p(C_LH)-v_p(b_L)-v_p(b_H). Contradiction if any prescribed diagonal or edge value fails these bounds. This is an exact rational statement, proved by inverses over Z_p (Neumann series or reduction modulo p), not a floating-point estimate.

For the missing-column gate, fix v in class j. For w in W=F(v) define z_w=U_{ij}-P_wv, with i the type of w, and Z_i=sum_{w type i} z_w. By the previous overlap identity,

    lambda_i z_u + sum_{w in F(u) intersect W} C_{i,type(w)} z_w = C1_i,

where lambda_i=b_i+C_ii and C1_i is the known rational right side in cone_defect_certificate8.data. Put T_i=m_i C1_i-lambda_i Z_i, m_i=|W intersect class i|. All these scalars are fixed by the profiles. If C0_i>=0 for present classes, the previous positivity argument gives z_w>=0 and real intervals L_i<=z_w<=U_i. Then 2 C_ii L_i>T_i rules out all edges of F[W] within class i; C_LH L_H>T_L or C_LH L_L>T_H rules out cross edges. The degree caps can independently rule out edges. Apply the same strictly normalized block argument to lambda_i I+C_ii A_i and +C_LH cross blocks. If the cycle gain is positive and all present internal gains positive, with r_i=v_p(C1_i)-v_p(lambda_i), every coordinate of type i has valuation >=l_i=min(r_i,v_p(C_LH)-v_p(lambda_i)+r_other) (omit cross term if no cross edges). The class sum Z_i must have valuation >=l_i. The row equations summed in class i additionally give
    v_p(Z_i-m_i C1_i/lambda_i)>=min(delta_i+l_i,v_p(C_LH)-v_p(lambda_i)+l_other),
    v_p(T_i)>=min(v_p(C_ii)+l_i,v_p(C_LH)+l_other),
omitting terms corresponding to impossible edge types. These are the column valuation gates. Testing any finite set of primes is sufficient for sound exclusion; the script tests prime factors of the known scalars.

## 4. Augmented-rank block gate, including unknown higher-order poles

The missing-column equations can hold even if a same-class block is singular mod p, so a plain determinant test need not suffice. The following criterion uses the *prescribed class sums* as additional equations.

Let a_i=v_p(lambda_i), b_i=min(a_i,v_p(C_ii)) if within-class edges may exist and b_i=a_i otherwise, c=v_p(C_LH). Suppose 2c-b_L-b_H>0. Choose w_i=min(v_p(C1_i)-b_i,v_p(Z_i)), then replace simultaneously w_i by min(w_i,c-b_i+w_other). This ensures e_i=c-b_i+w_other-w_i>=0 with at least one e_i>0. Set y_i=p^{-w_i} z_i, and divide row block i by p^{b_i+w_i}. The resulting system, including the prescribed class sums, has p-integral coefficients and RHS:

    M_i y_i + p^{e_i} R_i y_other = r_i 1,      1^T y_i = q_i,

where M_i=(p^{-b_i}lambda_i)I+(p^{-b_i}C_ii)A_i, and R_i is integral (unit times a zero-one matrix). Mod p the block system is triangular; for at least one i the cross term vanishes. If both augmented blocks [M_i;1^T] have full column rank mod p, then all y_i are integral. Otherwise, multiply by p^a for the maximum pole order a>0 among their coordinates. Reduction yields a nonzero homogeneous vector with both class sums zero. The decoupled block forces its component to vanish, then the other augmented block forces the remaining component to vanish: contradiction. Therefore integrality follows even when M_i itself is singular. Reducing the original inhomogeneous equations now demands consistency of [M_i;1^T] y_i=[r_i 1;q_i] for a decoupled block. If none of its admissible adjacency blocks is consistent, the profile is impossible.

To make this a rigorous universal test, the earlier real intervals provide necessary finite sets of within-class edge counts. Indeed summing the overlap equations gives T_i=sum_r C_ir sum_{w type r} deg_{F[W],i}(w) z_w. If E_ii counts twice the within-class edges and E_ij counts cross edges, then sum_r C_ir L_r E_ir <= T_i <= sum_r C_ir U_r E_ir. Enumerate the three integer edge counts within degree caps, retaining their projections to each class. Enumerate **all labeled graphs** of the prescribed size m_i<=6 with those counts and degree bounds. For every p and every admissible block, use exact modular Gaussian elimination to check augmented full column rank and (separately) consistency. When the normalized off-diagonal coefficient is zero and diagonal a unit, no graph enumeration is needed regardless of size. Larger undecided blocks are conservatively skipped. Every actual block is included. This does not enumerate full bases, and does not assume pole orders known.

## 5. Reproduction and limitations

From sims/:

    g++ -O3 -std=c++17 cone_mean_gate8.cpp -o /tmp/cone_mean_gate8
    /tmp/cone_mean_gate8 16 > /tmp/means16.txt
    python cone_mean_certificate8.py /tmp/means16.txt
    python cone_augmented_gate8.py 15
    python cone_augmented_gate8.py 16

The local runs used C++17, exact Python Fraction and SymPy integer factorization; mean run ~6.4 seconds, exact profiles ~0.6 seconds, two-class gates ~1 second. Expected mean counts [63494,35,4] and three positive high-row residuals, plus the 20-vertex counting contradiction. Expected two-class residual sets after A94: [] for D=15 and [(34,(17,19),(18,16))] for D=16. Counts include profiles, not graphs. No claim is made for D>=17 or the final D=16 profile. Earlier Lean checks cover scalar identities of the D<=12 theorem and two-degree divisor gate; the new finite certificate and valuation proof here have not been formalized in Lean and need independent review. This extends the D<=12 all-order theorem without changing the open status of general irregular cones.
