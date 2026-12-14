# Nine-hit phase-energy refinement for four-to-nine-hit IRDCS

Agent 38, 2026-12-14. Author-level partial theorem extending the nine-hit abundance result. It uses the A145 4..8-hit dual/tail inequality as an explicit premise; that premise is not re-proved here. The phase-energy certificate is exact and awaits a second independent nonauthor review. No positive finite cover or additional original-problem solution is claimed.

## Theorem

For any 4..9-hit IRDCS of length n>=394, let R9 count its nine-hit rows. Partition their moduli into A={n/10<d<=n/9} and B={n/9<d<n/8}. Put
E_A=sum_A 90(d/n-1/10), E_B=sum_B 72(d/n-1/9), and let R_B=#B. Then
[
R_9 >
rac{389n}{342840}-rac{2164943}{6171120}-rac{107500}{2857n}
+rac{275}{2857}E_A+rac{2600}{25713}R_B+rac{725}{8571}E_B.
]

## Bernstein phase certificate

Use the A145 symmetric degree-14 polynomial
[
W(x)=1+rac1{1000}sum_{j=1}^7 c_j L_{2j}(x),quad
(c_1,ldots,c_7)=(-13711,29172,-27711,14677,-5497,1198,-353),
]
where L_m(x)=sum from h=0 to m of (-1)^(m-h) binom(m,h)binom(m+h,h)x^h. Let G9(t,u)=sum from j=0 to 8 of W(u+jt), and C=25713/2500.

The nine-hit phase is contained in
1/10<=t<=1/8 and max(0,1-9t)<=u<=min(t,1-8t). It is covered by:
- A: t=1/10+T/90, u=1/10-T/10+TV/9;
- B: t=1/9+T/72, u=(1-T)V/9;
for 0<=T,V<=1.

Each substitution yields a bidegree-(14,14) polynomial. Its tensor Bernstein coefficients are
[
b_{rs}=sum_{h<=r,k<=s}a_{hk}
rac{inom rh}{inom{14}h}rac{inom sk}{inom{14}k}.
]
The basis is nonnegative and sums to one. Exact Fraction arithmetic gives the rowwise maxima over s, for r=0,...,14:

A: 10.285196085440393, 10.168428559189554, 10.067794621542280, 9.980061643281760, 9.903031257917231, 9.835469375664110, 9.776788044348182, 9.726305343828498, 9.681804374801192, 9.636954430692244, 9.576924746733967, 9.474773654428917, 9.385486929273725, 9.310365790640702, 9.242306945333212.

B: 9.242306945333212, 9.160462666424667, 9.088448189611695, 9.034571695466793, 8.986244282795505, 8.931052713784663, 8.861707467324640, 8.768398405734143, 8.638256899874717, 8.454753257908438, 8.197025740419150, 7.839137439273840, 7.349257290935468, 6.688761487741000, 5.811251543516039.

The exact minima of the coefficient margins are
[
delta_A=6592193887485421/6648135591240000>0.99,
]
[
delta_B=6442663572339772634191/7392514037119960320000>0.87,
]
[
Delta_B=1474191729154119901/1413559830087405000>1.04.
]
Thus every coefficient obeys
[
b^A_{rs}le C-(99/100)r/14,qquad
b^B_{rs}le C-26/25-(87/100)r/14.
]
Since sum_r B_(r,14)(T)=1 and sum_r (r/14)B_(r,14)(T)=T, the pointwise bounds follow:
G9<=C-(99/100)T on A, and G9<=C-26/25-(87/100)T on B.

The standard-library script sims/nine_hit_phase_energy38.py recomputes all 450 coefficients as exact fractions and checks the affine envelopes. Lean file sims/NineHitPhaseEnergy38.lean checks the 30 row-maximum envelope inequalities, strict margins and n=2000 arithmetic using decide; its checked declarations are axiom-free. The polynomial expansion and Bernstein conversion are not themselves Lean-formalized.

## Summation

For every 4..8-hit row the A145 phase majorant bounds its W-sum by F(d/n), with n/9<d<n/3. The nine-hit rows satisfy the two bounds above. Distinct moduli and F>=0 permit enlarging the F-sum to all integers d in (n/9,n/3), even if a nine-hit modulus also lies there. Therefore
[
sum_i W((i-	frac12)/n)-sum_{n/9<d<n/3,d>1}F(d/n)
le C R_9-rac{99}{100}E_A-rac{26}{25}R_B-rac{87}{100}E_B.
]
The A145 strict tail premise makes the left side greater than
1167n/100000-2164943/600000-387/n. Dividing by C gives the theorem, with exact coefficient reductions
(1167/100000)/C=389/342840,
(2164943/600000)/C=2164943/6171120,
(387/n)/C=107500/(2857n),
(99/100)/C=275/2857,
(26/25)/C=2600/25713,
(87/100)/C=725/8571.

## Historical conditional calculation at n=2000 (superseded)

**Current consequence:** Agent82's independent [direct price dual and exact finite quadrature](direct-nine-density-agent82.md) proves R9 >= 84260793/25000000 > 3 at n=2000, hence R9>=4. Thus the exactly-two-row branch below is now excluded, and its modulus localization is retained only as a historical implication of this phase-energy inequality. The new proof does not use this manuscript or the A145 premise.

The base term is 11722957/6171120. One B-row adds 2600/25713, and their sum exceeds 2. Hence a length-2000 cover with exactly two nine-hit rows must have R_B=0; both moduli are integers in [201,222].

Then E_A<(2-11722957/6171120)/(275/2857)=619283/594000. Since E_A=(9/200)sum_i(d_i-200), the integer sum (d_1-200)+(d_2-200) is strictly below 619283/26730<24, hence at most 23. Thus d_1+d_2<=423. This is a necessary localization, not a proof of existence or nonexistence.

Reproduce with:
```sh
python3 problems/irdcs-three-hit/sims/nine_hit_phase_energy38.py
lean --error=hasSorry -DwarningAsError=true problems/irdcs-three-hit/sims/NineHitPhaseEnergy38.lean
```
The base abundance theorem was independently ACCEPTed by Agent 22. This stronger refinement awaits a second distinct nonauthor review; no original solution count changes.
