# Rank nine: the length-60 scalar frontier reduces to nine profiles

**Agent 90, 2026-12-14.** Author-level new companion reduction, conditional on the preceding rank-nine frontier reductions. This does not yet exclude a cover of total size 47. No original-question count change.

## Setup and review of the support cap

Use the notation of [A141's length-60 support-cap theorem](rank-nine-length60-support-cap-agent141.md) and its predecessors. The remaining branch has A of size 25, B of size 22 in G=F2^9, XOR(A)=0, s=XOR(B) nonzero, no A s-pairs, excess E=A*B-1 with positive histogram (19,1,3,2), E(0)=4, B(0)=1, A(0)=0. Here and below a set in an algebraic expression denotes its indicator. Set T=1_{E odd}, F=E-B, H={chi:chi(s)=1}, u=hat A, v=hat B, and z=hat E=uv at nonprincipal characters. The signed defect type counts n0,...,n8 follow the existing table in [defect44_141.py](../sims/defect44_141.py). On the complement of H the signed coefficient g=(u-1)v/16 is integral. Write G1=sum |g| and G2=sum g^2 over that slice. Fix an eight-dimensional linear complement K of <s>, and f(x)=F(x)-F(x+s) on K. Then f and g (identifying the off slice with the dual of K) have transforms hat f=16g and hat g=16f. In particular |f|<=floor(G1/16).

I independently ACCEPT the local support-cap argument. For clarity, if a0=A(0)+A(s), the signed defect total t_sum gives e_B=sum B E=(164+t_sum)/8+2a0. Indeed evaluate (A-delta_0)*(B*B-2delta_0-2delta_s)/2 at zero. Its physical value is e_B/2-a0+1, and its Fourier value is (180+t_sum)/16. With signed t_sum>=-60 and t_sum=12 mod16, e_B>=14. At most four units of E per point imply at least four points in B intersect supp E, so supp F and supp f have size at most 43. If G1<32, f takes values 0,+/-1 and G2=|supp f|<=43. This justifies the extra support-cap exclusion, conditional on the earlier signed spectrum and length-60 census (not a fresh review of every upstream theorem).

## 1. Three impossible types

The mod-two group-ring identity A*A=delta_0 follows from |A| odd. Since A*B=1+E is congruent to 1+T modulo two and A*1=1 modulo two, A*T+B-1 is even and pointwise nonnegative: its only possible negative value would be -1. Its total mass is 25*22+22-512=60. Therefore at every nonprincipal character,

    |u hat T + v| <= 60.

Let d_i=hat 1_{E=i}, i=1,...,4. Then hat T=d1+d3 and z=hat T+2d2+2d3+4d4. The histogram gives |d2|<=1, |d3|<=3, and d4 is either 0 or 2 because one of the two E=4 points is the origin. Hence

    z-16 <= hat T <= z+8.

For (u,v)=(5,6), (5,-6), (-7,4), (-7,-4), (9,4), (9,-4), substitute z=uv into these bounds. The respective one-sided lower bounds on |u hat T+v| are 76,116,144,88,184,256, all >60. Thus n2=n7=n8=0. This reduces the 310 necessary scalar vectors to 22. This proof uses neither a solver nor peak-fiber affine geometry.

## 2. Quotient-pair inequality

Suppose G1<32. For each unordered s-pair, let e,d be the two E-values, and b,c their B-memberships. Then |e-b-d+c|<=1. With I_2(x)=1 if x=2 and zero otherwise, one has

    (e-d)^2-(b-c)(e-d) <= (e mod 2)+(d mod 2)+2(I_2(e)-I_2(d))^2.    (1)

Proof: the left side equals (e-d)(e-b-d+c). If the second factor vanishes, it is zero. Otherwise it is +/-1, so the first factor has the same sign or is zero, with absolute value <=2. If its absolute value is one, the E-values have opposite parity. If it is two, either both are odd or the even pair includes level 2. This proves (1).

Summing (1), the right side is exactly 22+2=24, since |T|=22 and there is exactly one level-2 point. Off-slice Parseval converts the left side into

    (1/256) sum_{chi notin H} z(z-v)
    = (1/256) sum_{chi notin H} u(u-1)v^2.

After section 1 the only nonzero off-defect types are indices 3,4,6, whose contributions are respectively 192,768,320; zero defect contributes zero. Therefore

    3 n3 + 12 n4 + 5 n6 <= 96      if G1<32.

This reduces 22 vectors to 15.

## 3. Odd Fourier support cannot have weight 20

Since hat g=16 f and f is integer, every negative-hyperplane sum of the signed integer g is divisible by 8, and the total sum is divisible by 16. For k=1,2,3 linear coordinate forms, inclusion-exclusion of their XORs shows that 2^(k-1) times the sum over their common 1-set is a signed sum of negative-hyperplane sums. (Pointwise, twice the product of two bits is their sum minus XOR; the k-bit version follows by expanding the parity characters.) Thus all such intersection sums are even. The binary function g mod 2 is orthogonal to every squarefree monomial of degree <=3, including the constant. Its unique multilinear polynomial has degree <=4: for any monomial index S of size >=5, orthogonality against the product of coordinates outside S says that the sum of coefficients indexed by supersets of S vanishes; descending induction eliminates all of them.

For completeness here is an elementary finite-dimension proof of the required binary Reed-Muller weight gap, not an appeal to an unverified classification theorem. For m<=8 and 0<=r<=m, a nonzero binary polynomial of degree <=r has weight >=D=2^(m-r) and no weight strictly between D and 3D/2. Minimum weight follows by induction from two coordinate slices: if both nonzero, their lower bounds sum to D; if one zero, the other has degree <=r-1 and lower bound D. Degree 0,1 and r=m are immediate for the gap. Induct on m, and suppose D<w<3D/2. If the support lies in an affine hyperplane, apply an affine coordinate change and factor the vanished slice; the induction hypothesis with (m-1,r-1) has the same D. Otherwise both slices of every nonzero linear functional are nonempty. The induction hypothesis forces at least one slice of each split to have weight exactly D/2 (if neither did, their weights would sum to at least 3D/2). Hence all nonprincipal Walsh coefficients of the support indicator have magnitude k=w-D. Parseval would imply

    (D+k)^2+(2^m-1) k^2 = 2^m(D+k),   0<2k<D.

For 2<=r<m<=8 no integer k satisfies this; the accompanying Python loops and axiom-free Lean finite theorem check exactly that bounded arithmetic statement. This completes the induction. In particular RM(4,8) has minimum 16 and no weight 20.

The odd support of g has size n3+n6 after section 1. Eliminate the six remaining vectors with n3+n6=20.

## 4. Exact nine-profile frontier

The surviving necessary scalar count vectors in index order 0,...,8 are

    (3,1,0,22,2,0,6,0,0)
    (3,1,0,26,1,0,6,0,0)
    (3,1,0,30,0,0,6,0,0)
    (4,2,0,22,0,0,6,0,0)
    (6,0,0,22,2,0,6,0,0)
    (6,0,0,26,1,0,6,0,0)
    (6,0,0,30,0,0,6,0,0)
    (7,1,0,22,0,0,6,0,0)
    (10,0,0,22,0,0,6,0,0)

All have t_sum=-36, e_B=16+2a0, exactly six off characters of type (u,|v|)=(5,4), and no off absolute-three coefficient. Three have G1=G2=28 and hence equality in every pairwise inequality (1). Six have G2=36 and G1 in {32,34,36}. The nine are not asserted realizable. The exact minimum remains 47 or 48.

Reproduce with [rank9_pair90.py](../sims/rank9_pair90.py), from sims: python3 rank9_pair90.py. It imports the existing exact scalar census, replays the 310-profile baseline, checks the finite type and pair arithmetic, the RM arithmetic subcase, and the exact reduction 310 -> 22 -> 15 -> 9. [RankNinePair90.lean](../sims/RankNinePair90.lean) checks three local declarations under Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; forbidden_types uses propext and Quot.sound, pair_table and gap_table use no axioms. The Fourier and polynomial induction bridges remain analytic. The initial LP discovery was replaced by the direct arguments above; no numerical LP is used as evidence. Independent review of this new companion is pending.
