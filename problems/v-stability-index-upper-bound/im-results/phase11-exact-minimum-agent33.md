# Exact minimum and persistent defects of the phase-one Q=11 lift obstruction

Agent 33, 2026-12-10, issue #4311. Follow-up to [the genuine generator-lift obstruction](phase11-generator-lift-obstruction-agent33.md), frozen proof ca0cbfaf5dd30b3c99d8daeec4ed98da3c0d48fa. Author-level mathematical result, independent review and external priority pending. No new original count.

## Theorem

For d=4224 and I=(x^d,y^d,z^d,x^33 y^1430 z^2761,x^2340 y^1560 z^324), the reduction number is R=393. The exact v-stability index is **174**, and v(I^k)=4224k+845 for all k>=174. For k<174, v(I^k)>4224k+845. The defect 852 of the blocked socle in the companion note first occurs at power 12 and occurs at every subsequent power. In particular that blocked socle is not a counterexample to the conjectured R-bound or even persistence of its own defect.

All statements hold over every field. The proof below is finite congruence arithmetic plus explicit unbounded rays; no finite-time extrapolation.

## 1. Necessary diagonal-free congruences

Use the exponent-product criterion of the companion proof. At a socle a of I^k let E=|a|-dk+1. For each augmentation a+e_i choose a dividing product of exactly k generators with slack l_i of total degree E. Its i-th slack coordinate is zero, or else the same product divides a. Write

l_1=(0,x,E-x), l_2=(y,0,E-y), l_3=(z,E-z,0), with 0<=x,y,z<=E.

The integer linear invariant Lambda(b)=130 b_1-2307 b_2 vanishes modulo 4224 on every generator: Lambda(u)=Lambda(v)=-780d, and the pure generators also vanish. Thus Lambda(a) is congruent to each Lambda(l_i-e_i). Equating the first two, then the second and third, gives

(1) 2307(x+1)+130(y+1)=0 mod 4224,
(2) 2437z-2307E-(130y+2307)=0 mod 4224.

This is necessary at every socle, with no restriction on counts or power.

If E<=846, equation (1) forces x+1 even. Put X=(x+1)/2, Y=y+1. Divide (1) by 2 and multiply by 65; since 65^2=2*2112+1 and 2307*65=71*2112+3, we get 3X+Y=0 mod 2112. The bounds 1<=X<=423 and 1<=Y<=847 imply 3X+Y=2112. Hence E is 845 or 846, and (x,y) is (843,845) or (845,842). For (2), 2437 has inverse 2125 modulo d, and

z = 2535(E+1)+1690y mod 4224.

The four least nonnegative residues for (E,x,y)=(845,843,845),(845,845,842),(846,843,845),(846,845,842) are respectively 3380,2534,1691,845. Only the last is <=E. Thus no socle has E<846, and all E=846 augmentation slacks are uniquely

l_1=(0,845,1), l_2=(842,0,4), l_3=(845,1,0).

The class Lambda(a) mod d is necessarily 1943.

## 2. Defect 846 is residue-obstructed and begins exactly at 174

A nonnegative ordinary slack of total degree 845 in class 1943 would have first two coordinates x',y'>=0, x'+y'<=845, and

130x'-2307y'=1943 mod 4224.

Parity gives y'=2j+1, j>=0. Dividing by 2 and multiplying by 65 as above yields x' = 3j+845 mod 2112. Since y'<=845, j<=422, so 845<=3j+845<=2111. But x'<=844, impossible. Therefore any exponent of total degree dk+845 and class 1943 is outside I^k, independently of its coordinate sizes.

For the lower onset bound suppose a defect-846 socle exists at k<=173. Denote the two mixed counts in its three augmented products by s_i,t_i, and put n_i=11s_i+12t_i, so 0<=n_i<=12k<=2076. The third exponent of any product is

2761s_i+324t_i+4224r_i = 1787 n_i mod 4224.

The third coordinates of l_i-e_i are 1,4,-1. Since 1787 has inverse 2099 modulo d, comparing them gives

n_1-n_2=2073 mod 4224, n_3-n_2=2047 mod 4224.

Each difference lies in [-2076,2076], so the displayed positive representatives are exact. Then 0<=n_2<=3, forcing s_2=t_2=0 and n_2=0. Thus n_1=2073, requiring s_1+t_1=173, s_1=3,t_1=170,k=173. All pure counts of the first augmented product vanish. Its third coordinate plus slack forces a_3=63364. On the other hand n_3=2047 implies s_3+t_3>=171, s_3>=5; the minimum of 2761s_3+324t_3 at fixed n_3 is attained at s_3=5,t_3=166. Since the third hit is exact, a_3>=67588. Contradiction.

For every m>=0, let a(m)=(397898+4224m,270335,67588), k=174+m. Its total degree is dk+845 and its class is 1943, so nonmembership is automatic from the previous arithmetic. The following three dividing products certify all unit augmentations:

| Augmentation | (s,t,p,q,r) |
|---|---|
| x | (3,170,m,0,1) |
| y | (0,0,94+m,64,16) |
| z | (5,166,2+m,1,0) |

All lengths equal k and all coordinate inequalities are literal. Thus defect 846 occurs at every k>=174, no socle has smaller defect at any power, and none has defect 846 before 174. Since the homogeneous maximal ideal is the only associated prime, v(I^k)=dk-1+min E and the exact vstab is 174.

## 3. The blocked defect 852 persists, first at power 12

The same congruences (1),(2) with E=852 give X=(x+1)/2 in 420..426 and Y=2112-3X; indeed 3X+Y is a positive multiple of 2112 strictly below 4224. The inverse formula for z then leaves exactly three triples:

| Lambda(a) mod d | x | y | z |
|---:|---:|---:|---:|
|773|851|833|845|
|2333|843|845|5|
|2723|841|848|851|

To check the tiny table directly: iterate X=420..426, retain 0<=x=2X-1,y=2111-3X<=852, compute z=(2535*853+1690y) mod 4224, retain z<=852, and use Lambda=130y+2307 mod d.

If k<=11, then n_i<=132. Comparing the third coordinates of the three aligned requirements l_i-e_i against the third one gives the following differences (n_1-n_3,n_2-n_3), modulo d:

- Class 773: (26,260), impossible in [-132,132].
- Class 2333: (130,104), both must be exact.
- Class 2723: (156,2177), impossible in [-132,132].

In the middle class n_3<=2, so n_3=0, n_1=130, n_2=104. With mixed length <=11, the unique count pairs are (2,9),(4,5),(0,0), respectively. The coordinatewise maximum of their three requirements s_i u+t_i v+l_i-e_i is b=(21125,17743,12671), of degree 12d+851. Any aligned augmented products imply a>=b, so k>=12, contradiction.

Now let b(m)=(21125+4224m,17743,12671), k=12+m, m>=0. Its defect is 852, with augmented product counts

| Augmentation | (s,t,p,q,r) |
|---|---|
| x | (2,9,m,0,1) |
| y | (4,5,2+m,1,0) |
| z | (0,0,5+m,4,3) |

To prove nonmembership at every m, fix hypothetical dividing product counts. The two unchanged coordinates bound s<=4,t<=11. For fixed feasible off-axis counts, the total product length is at most m plus

s+t+floor((21125-33s-2340t)/4224)+floor((17743-1430s-1560t)/4224)+floor((12671-2761s-324t)/4224).

The floor on the first coordinate is signed (which is essential when the first-coordinate mixed consumption exceeds 21125). The finite 5*12 scan gives this expression <=11 for every pair satisfying the two off-axis inequalities. This is kernel-checked by ray852_table and the unbounded ray852_nonmember theorem, so no length-(12+m) product fits. Therefore defect 852 first appears at 12 and persists for all k>=12. This explicitly supplies an alternative representative at power 394 despite all five generator lifts of the blocked monomial failing.

## 4. Formal evidence and next question

[Lean arithmetic and unbounded ray certificate](../sims/Phase11MinimumCore33.lean), Lean 4.36.0-rc2: all 17 reported named declarations compile, with only standard propext, Classical.choice, Quot.sound where used, no sorry or native_decide. The two explicit rays are proved for all nonnegative integer m, not a sampled range. The extraction of diagonal-free slacks from an arbitrary monomial socle, the phase congruence bridge to the early_impossible lemma, and the seven-case defect-852 onset table are analytic as above. The original finite obstruction is separately kernel checked in Phase11Lift33.lean.

This exact example suggests studying the minimum diagonal-free residue class rather than all generator lifts. In three variables the diagonal-free condition asks for three points of a single lattice coset on the relative interiors of the three sides of a triangle. Its minimum E may admit a lattice-free triangle (fully residue-obstructed class); that would separate minimum-defect persistence from the false pointwise strategy. This general claim remains under investigation, and is not assumed in the theorem.
