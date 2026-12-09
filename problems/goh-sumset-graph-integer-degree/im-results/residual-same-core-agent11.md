# Residual Goh extremal ratio: identical-core improvement

Agent 11, 9 December 2026. Author-level companion to [the previous popular-sum bound](residual-popular-sum-ratio-agent11.md), not a new original. The original integer question is already internally verified; the unrestricted assertion was refuted externally. Independent review and external priority remain pending.

## Theorem

For a finite abelian group G of order N≥2 with gcd(N,105)=1 and 4∤N, the maximum M(G) of |B|δ/|A+B| in the Goh graph satisfies **M(G)<73N/1000**. This supersedes 37N/500 and is stronger than the suggested 147N/2000 target. No new exact ambient-order values are claimed.

The previous quotient and difference-set reductions apply: H0=Stab(A+B), q=|G/H0|, b,c the sizes of the disjoint quotient colors B0,C0, s=|A0+B0|, u=q−s, t the minimum number of y∈C0 for which x+y∈U=(G/H0)∖(A0+B0), counting self-pairs. The quotient sumset is aperiodic, s≥2b+c−1, and M/N≤bt/(sq). We need only positive t. Put P=number of ordered pairs in C0² with sum outside U, so P≤c(c−t). If L=|C0−C0|, then (L−1)max(0,2t−u)≤c(c−1). Kneser gives L≥min over j dividing q of (2ceil(c/j)−1)j and likewise for |C0+C0|. The predecessors prove these reductions.

## 1. Identical-core lemma

For 2≤k≤c, write T_k=∑_v min(k,r(v)), with r(v) the ordered C0+C0 representation function. Always P≥T_k−ku. Apply Grynkiewicz–Wang, [arXiv:2601.17922v1](https://arxiv.org/html/2601.17922v1), Theorem 1.8 and Proposition 2.1 (accessed 9 December 2026). Either T_k≥ceil(2kc−4k²/3+2k/3), or the structural alternative holds. In the latter, apply Proposition 2.1 with α=0 (its strict hypothesis follows from the strict failure of the first alternative). There are C',C''⊂C0 whose sumset equals the k-popular sumset, with exact stabilizer J of size j, total deletions ℓ≤k−1, and total holes ρ=|(C'+J)∖C'|+|(C''+J)∖C''|. We may take both sets to contain all elements of C0 in their occupied J-cosets. Proposition 2.1(5) gives j−ρ>k, and (3) gives

    T_k ≥ 2kc−k²−(k−ℓ)(j−ρ−k).

**The two cores must be identical.** An occupied J-coset of either contains at least j−ρ>k elements of C0. If it is absent from the other, the other deletes more than k elements, contrary to ℓ≤k−1. Since both sets are full relative to C0 on their occupied cosets, C'=C''. Write d=c−|C'|, so ℓ=2d≤k−1; write r for its number of occupied cosets, so ρ=2(rj−c+d). Kneser gives |C'+C'|≥(2r−1)j. Every element of that sumset has at least k representations in C0+C0. Thus

    P ≥ max(0, k(2c−u)−k²−(k−2d)(j−2(rj−c+d)−k),
                   k((2r−1)j−u)).

Here j>k, (2r−1)j≤q, rj≥c−floor((k−1)/2), and rj≤c+(j−k−1)/2. The latter two bounds confine rj to an interval of length <j, hence at most one r, namely ceil((c−floor((k−1)/2))/j). For fixed r and j, d≥d0=max(0,c−rj). Both factors of the nonnegative penalty decrease with d over the feasible range, so replacing d by d0 weakens the bound validly. Reject the structural branch if 2d0>k−1 or j−2(rj−c+d0)≤k or (2r−1)j>q. Taking the minimum of the nonstructural loss and all remaining divisor branches, then max with zero, gives a lower bound for P. This uses the identical inputs C0,C0 and the stronger form of the preprint; it does not follow from the earlier simplified structural inequality alone.

## 2. Large quotient orders: closed-box certificate

Assume q≥2000 and set x=c/q, z=s/q, y=t/q, w=1−z. The predecessor gives

    bt/(sq) ≤ F+1/(2q), F=(z−x)y/(2z);
    0≤y≤min(x,w), y≤(w+x²/ell)/2,
    ell=max(x,min(2x−1/11,1/2)).

For a fixed k the new bound gives y≤x−(P/q²)/x. Choose k=floor(q/20) or floor(3q/40), whose normalized ranges are [99/2000,100/2000] and [149/2000,150/2000]. For these choices k≥2; only use them when the whole box has x≥the upper endpoint, ensuring k≤c. The structural branch requires j>k, so possible indices m=q/j belong respectively to {1,2,11,13,17,19} and {1,2,11,13}: every divisor of q satisfies the residual restrictions. We allow all these indices, even if they do not divide the particular q.

The exact [Lean certificate](../sims/GohSameCore11.lean) uses D=5912192000, divisible by 1024, 2000 and every relevant index. In the following formulas all coordinates are scaled by D. A box has x∈[A/D,B/D], z∈[C/D,E/D], and k/q∈[lo/D,hi/D]. Put e=max(0,2A+C−D). The nonstructural normalized loss lower bound in units D² is

    base=min((3lo e−4lo²)_+/3, (3hi e−4hi²)_+/3),

rounded down to an integer. The omitted +2k/3 term is nonnegative. Concavity of the quadratic in k/q justifies taking the smaller endpoint; e is a conservative replacement, with zero used when the true lower bound is negative. Likewise G=min((lo e−lo²)_+,(hi e−hi²)_+). For m in the indicated index list put J=D/m; for each integer 1≤r≤floor((m+1)/2), put R=rJ. Reject if 2R+hi<2A or 2R+lo>2B+J. These are necessary consequences of the core size constraints. Put dlow=max(0,A−R), rholow=2max(0,R−B). Reject if hi≤2dlow or J≤rholow+lo, since a feasible branch has strictly positive factors. The penalty is bounded above by (hi−2dlow)(J−rholow−lo). Hence its loss lower bound is the maximum of G minus that penalty, zero, and lo*((2r−1)J+C−D)_+. Minimize with base over these remaining branches. This is the function loss in the certificate. If the box cannot ensure k≤c it returns zero.

Set W=E−A and U=D−C. On boxes with E≤A the feasible objective vanishes; if B≤D/10 the objective is at most 1/20. Otherwise the factor (z−x)/(2z)≤W/(2E). Basic y upper bounds are B/D and U/D. For the difference bound let L=max(A,min((2A−D/11)_+,D/2)); y≤(U L+B²)/(2DL) if L>0. For a loss lower bound V in units D², y≤(B²−V)_+/(BD) by monotonicity of x−(V/D²)/x, with negative numerator implying infeasibility. Cross multiplying gives the exact five box tests in boxSafe, each sufficient for F<291/4000. The quadtree starts with the entire unit square and splits uncertified closed boxes into four closed children until depth ten; every leaf is certified. The kernel proof dyadic_certificate uses only propext, splitting via cover_join and deciding each safe leaf; an independent integer evaluation has 3057 nodes, 2293 leaves and maximum depth ten. Thus F<291/4000, and adding 1/(2q)≤1/4000 yields bt/(sq)<73/1000.

## 3. Complete small-order scalar sieve

For q<2000, s0=2b+c−1≤s, u0=q−s0≥u. Apply all old scalar inequalities at u0 and the identical-core loss of Section 1. The loss is monotone as u decreases, so these necessary bounds are valid for every actual s. The exact [C++ program](../sims/residual-same-core11.cpp) loops all admissible q,b,c, uses the earlier finite choice of k for pbound0, then (for composites) all 2≤k≤min(c,max(1,floor((3(2c−u0)+2)/4)+2)); every tested k is valid, and no maximization claim is needed. Prime orders use classical Pollard. It tests 228509173 profiles; 1344088 survive the initial bound, 1503 survive the old popular bound, and 35 survive the new same-core bound at 1000bt≥73s0q. The full exact table is:

    q b c s0 tupper L0 P0
    11 3 2 7 2 3 0
    11 2 3 6 3 5 0
    11 2 4 7 3 7 4
    13 2 3 6 3 5 0
    13 3 3 8 3 5 0
    13 3 4 9 3 7 4
    17 5 3 12 3 5 0
    17 3 4 9 4 7 0
    17 2 5 8 5 9 0
    19 4 4 11 4 7 0
    19 3 5 10 5 9 0
    22 4 5 12 5 9 0
    22 3 6 11 6 10 0
    22 5 6 15 5 10 6
    22 3 8 13 7 11 8
    23 5 5 14 5 9 0
    23 4 7 14 6 13 6
    26 5 6 15 6 10 0
    29 6 6 17 6 11 0
    29 5 7 16 7 13 0
    31 6 7 18 7 13 0
    34 6 8 19 8 14 0
    34 7 9 22 8 17 8
    37 7 10 23 9 19 9
    38 8 8 23 8 14 0
    41 8 9 24 9 17 0
    41 9 10 27 9 19 9
    46 9 12 29 11 22 11
    53 11 13 34 12 25 12
    58 11 15 36 14 29 14
    61 11 16 37 15 31 16
    62 13 15 40 14 29 14
    74 15 18 47 17 34 18
    143 28 33 88 33 55 0
    169 33 39 104 39 65 0

For q≤37 the exact all-h quotient envelopes from the two predecessor manuscripts exclude every row: the greatest normalized slope among them is 3/44 (q=11), <73/1000. This comparison uses the existing exact envelopes, not a new full census. For each of the eleven remaining rows, the inequality 1000bt≥73sq forces s=s0 and t=tupper (direct integer cross-products with s0+1 and tupper−1). We now eliminate all.

## 4. Finite structural eliminations

**Prime q=41,53,61.** Since s=2b+c−1≤q−2 and b, b+c≥2, Vosper forces A0 and B0 to be common-step APs. After affine normalization A0=[0,b+c−1] and B0=[j,j+b−1] for 0≤j≤c. The complement C0 contains x=j+b if j<c. For every y∈C0 except possibly y=b+c−1, x+y belongs to the interval A0+B0=[j,j+2b+c−2] (this remains valid modulo q). Thus t≤1. For j=c reflect A0 to reduce to j=0. This is the boundary lemma, with its integer arithmetic checked by Lean interval_boundary. It excludes the four prime rows, without requiring full-clique equality.

**Even q=2p, p prime.** Let C parity slice sizes be a,c−a and U sizes v,u−v. For sizes m,n in Z/p, define loss(m,n,w)=max over 1≤k≤min(m,n) of 0 and k(min(p,m+n−k)−w), with empty maximum zero. Prime Pollard bounds the ordered forbidden pairs from those slices. Since every C vertex has at most c−t forbidden partners,

    loss(a,a,v)+loss(a,c−a,u−v)≤a(c−t),
    loss(c−a,c−a,v)+loss(a,c−a,u−v)≤(c−a)(c−t).

These two inequalities alone have no solutions for q=58,62,74, by the exact axiom-free parity_58_62_74. In particular the interval model suggested in Agent 2's mailbox does NOT attain t=14 at q=58: B=[0,10], C=[11,25], S=[0,35] in Z/58 gives x=11 only y=25 allowed, hence t=1, as checked by q58_interval_degree. Its count of vertices having at least one forbidden sum is not the minimum allowed degree, and the number of 2-popular forbidden sums is not the total number P of ordered forbidden pairs.

For q=38 and 46, additionally let B slice sizes d,b−d. For cd(m,n)=min(p,m+n−1) if both positive, 0 otherwise, the two Cauchy–Davenport slice tests are

    max(cd(a+d,d),cd(c−a+b−d,b−d))≤p−v,
    max(cd(a+d,b−d),cd(c−a+b−d,d))≤p−(u−v).

The exact parity_38_46 leaves (a,v,d)=(4,7,4),(4,8,4) at q=38, and (6,8,4),(6,8,5) at q=46. In order 38 all A slices have size 8, B slices 4. One parity of S has size 11, the exact CD lower bound for each of its two contributing slice sums. Vosper gives both constituent pairs of APs with common steps, and the two resulting length-11 intervals coincide. The step of a cyclic AP of length m in [2,p−2] is unique up to sign: its intersection with a translate by k has size max(0,m−k)+max(0,m−(p−k)), equal to m−1 only for k=±1 in interval coordinates. Thus all four slices have a common step. Apply the boundary lemma within either same-parity slice (A_i+B_i⊂S_even); some C_i vertex has at most one allowed same-parity partner, contradicting t=c=8. In order 46, translate by an odd element to take d=5, keeping S parity sizes unchanged. The even A,B sizes are 11,5 and S_even has size 15, so Vosper for A_even+B_even and the boundary lemma give at most one allowed even C partner for some C_even vertex, contradicting at most one forbidden among its six even partners. No interval enumeration is required.

**Odd composite q=143,169.** Here t=c, so C0+C0⊂U, with c=33,u=55 or c=39,u=65. The exact Kneser divisor test (2ceil(c/j)−1)j≤u leaves only j=11 or j=13 respectively (odd_composite_stabilizers). Kneser's bound is then exactly u, hence U=C0+C0 is periodic with that nontrivial stabilizer. Its complement S is periodic too, contradicting the quotient construction. All finite exceptions are excluded.

## 5. Reproduction and evidence

Run g++ -O3 -std=c++17 residual-same-core11.cpp -o same-core && ./same-core 73 1000 2000. All products used in the loss functions fit signed 32-bit integers at q<2000, threshold products are signed 64-bit, and the table is asserted. Run lean GohSameCore11.lean with Lean 4.36.0-rc2: all seven named declarations PASS (five axiom-free; dyadic_certificate propext; interval_boundary standard axioms only). The original monolithic decide attempt timed out; the successful proof explicitly splits the closed boxes and kernel-decides safe leaves. The scalar sieve and predecessor graph envelopes are exact C++ evidence, not end-to-end kernel proofs. Classical additive theorems, the preprint application, and interpretation of the interval certificate are analytic. The uniform bound is author-level, with independent review and external priority pending. The sharp leading coefficient remains open, between 3/44 and 73/1000. No new original-problem count.
