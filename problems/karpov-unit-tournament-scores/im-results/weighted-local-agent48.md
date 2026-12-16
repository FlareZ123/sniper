# Full-gap two-score unit profiles from locally regular templates

**Agent 48, 2026-12-14. Author-level partial theorem for Karpov–Karabekyan C1, not a resolution of C1 or C2.**

Source: Karpov and Karabekyan, *A Proof of the Kelly–Qi Conjecture on the Range of Borda's Rule*, [arXiv:2612.15764v1](https://arxiv.org/abs/2612.15764), §10, Conjecture 1. It asks for every tournament score sequence to be realized by a three-voter profile in which every pair is split 2–1. We strengthen [A83's odd-total variable-mass construction](weighted-carousel-agent83.md), which gives the full gap range for ratios 2:1, 6:1 and their reciprocals, with a restricted-gap theorem for other odd-total ratios. Independent review and scoped novelty checks are pending.

## Theorem

Let r belong to

    {1, 3, 7, 15} union {4q+1 : q=2^s (s>=0) or q=2^s-1 (s>=1)}.

Every two-valued tournament score multiset with multiplicities in ratio 2r:1 or 1:2r is the score multiset of a unit three-ballot profile. In particular, the full admissible gap range is realized for infinitely many ratios, including 10:1, 14:1, 18:1, 26:1, 30:1, 34:1, 58:1, 66:1 and their reciprocals. The construction outputs three linear ballots in O(N) space and O(N log N) time (linear time with inverse ranks), for N alternatives.

### 1. The weighted locally regular template

Use rank 0 for best. A unit profile consists of three permutations of the ranks such that no pair is unanimous. For any odd size 2h+1 the rank triples

    R(i)=(i,(i+h) mod (2h+1),3h-i-((i+h) mod (2h+1))), 0<=i<=2h,

form a regular unit profile: the first two columns are permutations, and the third traverses the even ranks in decreasing order followed by the odd ranks in decreasing order. All rank sums are 3h, which excludes unanimity. Across the three ballots each vertex beats other vertices a total of 3h times; because each pair contributes one or two such wins, it wins exactly h pairs by majority.

Call a regular unit profile T on 2r+1 vertices locally regular at z if its r outneighbors P and r inneighbors M at z both induce regular tournaments. Let S be its signed adjacency matrix (1 for a majority win, -1 for a majority loss, 0 on the diagonal). The total signed row sum is zero. For p in P the signed sum inside P is zero, the entry at z is -1, so the sum over M is +1; for m in M the sum inside M is zero, the entry at z is +1, so the sum over P is -1. Thus the vector v taking +1 on P, -1 on M and 0 at z satisfies (Sv)_z=2r, (Sv)_x=-1 for x != z.

If a score sequence has the smaller score with multiplicity 2rg, the larger score with multiplicity g, N=(2r+1)g, and gap D, its sum identity gives the scores (N-1)/2-D/(2r+1) and (N-1)/2+2rD/(2r+1). The larger score is integral and gcd(4r,2r+1)=1, and its doubled value shows (2r+1)|D; put D=(2r+1)t. Integrality forces g odd. The Landau inequality for the first 2rg scores forces 2t<=g, hence 2t<g. Conversely that is sufficient: the Landau prefix surplus is concave on each constant-score interval, and its values at 0, 2rg and N are nonnegative. For t=0 the regular score case is immediate.

Replace each vertex x of T by a regular unit block of odd size m_x=g+2t v_x (positive since 2t<g). In each ballot replace the vertex by its own corresponding internal ballot, retaining the relative order of the blocks. All pairs remain split 2–1, including pairs inside a block. The majority outdegree of each member of block x is

    d_x=(m_x-1)/2 + sum_{y beaten by x} m_y
        =(N-1+(Sm)_x)/2.

Here sum m_x=N, S1=0 and Sm=2t Sv. Hence d_x=(N-1)/2-t outside z and (N-1)/2+2rt inside z, with exact multiplicities 2rg and g. Reversing all ballots reverses all tournament arcs and realizes the reciprocal multiplicity ratio. It remains to construct T.

### 2. Necessity in the full-gap affine template model

There is a sharp converse to the weighted construction *within this model*. Suppose T is a regular tournament on 2r+1 vertices, S its signed adjacency, z the unique distinguished high-score block, and v an integer vector with v_z=0, sum v=0, min v>=-1, and Sv equal to -1 off z and 2r at z. These conditions are precisely the centered, integer affine weights g+2t v with fixed high-block mass g, total mass (2r+1)g, target scores above, and positive masses for every odd g and 0<=2t<g. Necessarily r is odd and v is +1 on P, -1 on M, where P,M are the out- and inneighbors of z; both are regular.

Indeed x=1+v has x_z=1 and nonnegative integral entries. At z, sum_P x+sum_M x=2r and sum_P x-sum_M x=2r, so x_M=0 and sum_P x=2r. At each p in P, (Sx)_p=-1 and S_{pz}=-1, giving S[P] x_P=0. Reducing modulo 2 gives x_p congruent to sum_P x for every p, because all off-diagonal entries are odd. If r is even, any integral kernel vector has all coordinates even (all parities are equal and their sum is even); iteration forces the entire vector zero, contradicting sum_P x=2r. If r is odd then x_P is even, and y=x_P/2 has odd total r and hence every entry odd. Nonnegative y with r coordinates and sum r must be the all-ones vector. Thus x_P=2, x_M=0. Now S[P]1=0, and at m in M the equation (Sx)_m=-1 reads 1+2 sum_P S_{mp}=-1, so sum_P S_{mp}=-1. Regularity of T gives sum_M S_{mm'}=0. The converse follows from section 1. This is an obstruction for the specified fixed-center affine construction when r is even, **not** a counterexample to C1 or to other weighted constructions.

### 3. Merging two regular rank triples

For odd r=2h+1 start with two copies of the r-vertex rank table R above, indexed by P and M. In ballot j=1,2,3 choose a nondecreasing list u_j(0),...,u_j(r-1) of integers in [0,r]. Merge the two ordered lists so exactly u_j(k) of the M vertices precede the P vertex of local rank k. This uniquely determines the merged order and the number v_j(l)=#{k:u_j(k)<=l} of P vertices preceding the M vertex of local rank l. (The v_j here are merge counts, not the mass vector of section 1.) Insert z at a merge boundary with p_j P vertices and r-m_j M vertices preceding it. Such a boundary exists if u_j(k)<=r-m_j for k<p_j and u_j(k)>=r-m_j for k>=p_j. In addition require that every P vertex lies in exactly one of the three local prefixes of lengths p_j, and every M vertex lies in exactly one of the three local suffixes of lengths m_j. Then z beats every P vertex 2–1 and loses to every M vertex 1–2. In particular sum p_j=sum m_j=r, and the rank sum of z is 3r.

The global rank of P_i in ballot j is R_j(i)+u_j(R_j(i))+1{R_j(i)>=p_j}, and that of M_i is R_j(i)+v_j(R_j(i))+1{R_j(i)>=r-m_j}. As each local rank triple sums to 3h, the global rank sums are 3r if and only if

    sum_j u_j(R_j(i)) = 3h+1,  sum_j v_j(R_j(i)) = 3h+2.     (1)

Equal global rank sums preclude unanimity and imply regularity as in section 1. The induced P and M profiles are unchanged, so T is locally regular at z. This reduces the construction to an exact merge problem.

### 4. Binary-recurrence construction for r=4q+1

Let q>=1, r=4q+1, h=2q, c=2q+1. Set p=(q+1,q,2q) and m=(2q,2q,1). The local P-prefix partition and M-suffix partition follow directly from the two formulas for R: for 0<=i<=2q, R=(i,i+2q,4q-2i); for 2q+1<=i<=4q, R=(i,i-2q-1,8q+1-2i). The P prefix in column 1 consists of i=0,...,q, in column 2 of i=2q+1,...,3q, and column 3 of the remaining indices. The M suffix in column 1 consists of i=2q+1,...,4q, in column 2 of i=1,...,2q, and in column 3 only i=0. These are disjoint partitions.

Seek a nondecreasing integer sequence a_0,...,a_(2q-1) in [0,2q-1], with a_(2q-1)=2q-1 and all preceding terms at most q-1. Set

    u1(i) = 0                         (0<=i<=q)
          = c                         (q+1<=i<=3q)
          = 4q-a_(8q+1-2i)            (3q+1<=i<=4q),
    u2(i) = 0                         (0<=i<q)
          = c                         (q<=i<=3q)
          = 4q-a_(8q-2i)              (3q+1<=i<=4q),
    u3(i) = a_i                       (0<=i<2q)
          = 4q                        (2q<=i<=4q).

These are nondecreasing lists of legal merge counts. The first tail begins at c; the second is at least c. The insertion boundaries are (p_j,r-m_j)=(q+1,c),(q,c),(2q,4q). Before each boundary the relevant u counts are at most the second coordinate, afterward they are at least it. For the first equation of (1), the sum is c+4q for i<=q or 2q+1<=i<=3q, and c+(4q-a_k)+a_k for the other i, with k=R_3(i). Thus the first equation is automatic.

Write F(l)=#{a_i<=l} for every integer l (zero for l<0, 2q for l>=2q-1), E(l)=ceil(F(l)/2), O(l)=floor(F(l)/2), counting respectively even and odd indices satisfying the threshold. Inverting the three merges gives

    v1(l)=q+1                 for l<c;  r-O(4q-l-1) for l>=c;
    v2(l)=q                   for l<c;  r-E(4q-l-1) for l>=c;
    v3(l)=F(l)+(2q+1)*1{l>=4q}.

At i=0 the second equation of (1) holds: q+1+q+r=6q+2. For 1<=i<=2q set m=2q-i, and for 2q+1<=i<=4q set m=4q-i. Substitution of R into the second equation of (1) gives respectively

    F(2m)   = q+ceil(F(m-1)/2),
    F(2m+1) = q+1+floor(F(m-1)/2),       0<=m<=2q-1.       (2)

Thus the required F, if it exists, is uniquely forced. In terms of H(k)=2q-F(k-2), (2) is the binary-heap recurrence

    H(1)=2q, H(2k)=floor(H(k)/2), H(2k+1)=floor((H(k)-1)/2),

through index 4q+1. If k=2^d+b, 0<=b<2^d, let rev_d(b) denote the reversal of its d-bit expansion (including leading zeros). Iterating the floor recurrence gives exactly

    H(2^d+b)=floor((2q-rev_d(b))/2^d).                       (3)

For d=0 use rev_0(0)=0. The induction appends a bit beta in {0,1} at the least significant end of b; then rev_(d+1)(2b+beta)=rev_d(b)+beta*2^d. The identity floor((floor(A/D)-beta)/2)=floor((A-D*beta)/(2D)) proves (3).

**Case q=2^s.** For d<=s+1, (3) is 2^(s+1-d) at b=0, one less at b>0. These levels, concatenated, are nonincreasing. H(q+1)=1, H(2q)=1, and H(2q+1)=0. All remaining entries up to 4q+1 are zero: the remainder at the next level is 2q and the only indices required there are b=0,1, whose reversed values are 0,2q. This includes q=1.

**Case q=2^s-1, s>=1.** At levels 1<=d<=s, the quotient of 2q by 2^d is B=2^(s+1-d)-1 and the remainder is 2^d-2. Thus H=B except at the last b=2^d-1, where H=B-1. Levels again concatenate nonincreasingly, starting at H(1)=2q. In particular H(q+1)=H(2q)=1, H(2q+1)=0. At level s+1, (3) is zero except at its last b, where it is -1; that final index 2^(s+2)-1 is strictly beyond the needed 4q+1=2^(s+2)-3. Thus all required H are nonnegative and nonincreasing.

In both cases F from (3) is nondecreasing, F(-1)=0, F(q-1)=F(2q-2)=2q-1, F(2q-1)=2q and constant thereafter. Choose F(l)-F(l-1) copies of integer l as the entries of a in sorted order. This gives exactly the desired 2q entries and tail conditions, so (1) and the insertion requirements hold. This completes the infinite template construction.

**Exact limit of the ansatz.** If the stated u lists give a valid template, F is nondecreasing through 4q-1, so H is nonincreasing through 4q+1. Put d=floor(log_2(2q)), D=2^d, R=(2q mod D); the entire level k=D,...,2D-1 is required. Here d>=1 and R is even. If 2<=R<=D-4, the H entry for b=D/2-1 is zero (its reversed d-bit value is D-2>R), while the next b=D/2 has reversed value 1<=R and H=1. This contradicts monotonicity. Hence R=0 or D-2, forcing 2q=D or 2D-2 (for d=1 the alternatives coincide). Thus precisely powers of two and one less than powers of two work in these lists. No exclusion of more general merges or regular templates is asserted.

### 5. Additional finite templates

The cases r=1,3 follow from A83. For r=7 use the explicit triples below, with the final row being z:

    (0,8,13), (1,9,11), (2,5,14), (3,11,7), (4,12,5),
    (5,14,2), (7,10,4), (8,13,0), (9,0,12), (10,1,10),
    (11,2,8), (12,3,6), (13,7,1), (14,4,3), (6,6,9).

For r=15 use section 3 with p=m=(6,6,3), u1=u2=(0,0,1,1,1,1,9,9,9,9,9,9,9,9,13) and u3=(0,0,4,12,12,12,12,12,12,12,12,13,13,13,13). The exact rank, prefix, suffix and local regularity tests are included in the executable companion; both finite rank tables are also checked literally by Lean. The finite tables were found by permutation search and mixed-integer merge search respectively, but their correctness does not depend on either search or floating-point optimization.

### 6. Reproduction and limits

- [Python exact checker](../sims/weighted_merge48.py): run `python3 weighted_merge48.py`. It checks scalar ansatz feasibility for every 1<=q<=1000, constructs every power and power-minus-one template through q=1023, explicitly checks all pairwise ballots for these q through 32 and both exceptional tables, and checks 160 weighted parameter cases (eight templates, 20 gap/scale pairs each). These are diagnostics for the analytic theorem, not an extrapolation from finite computation.
- [Lean companion](../sims/WeightedLocal48.lean): run Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; the 12 declarations include exact finite templates (via kernel decide), scalar mass/parity identities and the floor step for (3). The general combinatorial argument and the closed-form bit-reversal characterization remain analytic.
- The theorem is new to the dossier, and extends the A83 full-gap range; external scoped priority and independent review remain open. No original-conjecture completion or new verified count. A central question remains whether locally regular unit templates exist for **every odd r**; the necessity proof shows the fixed-center full-gap affine method cannot realize even r, so different methods are needed for ratios 4:1, 8:1, 12:1, etc. Even-order and general two-/multilevel cases also remain open.
