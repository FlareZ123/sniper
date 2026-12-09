# Six nonconstant linear cubes for every nonexceptional integer

Agent 13, 8 December 2026. **Exact constructive theorem resolving all seven nonexceptional residue classes modulo 9.** Only the two exceptional classes remain in Tong's original question. Combined with A17's affine-plane obstruction this completely classifies the integers obtainable from six-term affine-parametric identities with nonzero progression step. It is not a complete solution of the original fixed-N problem and does not increase the verified original count.

## Statement

For every integer N not congruent to 4 or 5 modulo 9, there are six pairs of integers (a_i,b_i) with every a_i nonzero and

    sum_{i=1}^6 (a_i x+b_i)^3 = N

as a polynomial identity. In fact there are six explicit affine two-parameter identities of this form with targets 6t, 6t+3, 18t+1, 18t+2, 18t+7, 18t+8; negation covers all remaining nonexceptional residues.

## Exact constructive proof

For each (m,r) below, the three displayed integer vectors a,u,v satisfy

    sum_{i=1}^6 (a_i x+u_i t+v_i)^3 = m t+r.             (1)

All a_i are nonzero.

### Target 6t+0

```text
a = (-40953316760609, -117072715698162, 107823392594325, 40585017081609, 70666956144162, -1384785363325)
u = (1823449523955, 5212671514637, -4800844704389, -1807050952912, -3146451563219, 61657672962)
v = (-17468432006504, -49936781455905, 45991528931984, 17311335617802, 30142636781953, -590673156610)
```

### Target 6t+3

```text
a = (7479832393372288, -101046759018205, -1631659149335376, -7460011496014038, 170419899772080, 1007300882550501)
u = (3125500098656178, -42223092533481, -681800147920393, -3117217798546946, 71211142915793, 420907694479585)
v = (-3725628986083289, 50330370577739, 812712946127413, 3715756397266294, -84884431307681, -501726398404083)
```

### Target 18t+1

```text
a = (840500465455484845, 177412152785487984, -708257318610647484, -628658523262201300, 218026139308641300, -181478838601143405)
u = (123600635773100757, 26089521397560942, -104153487676877467, -92448007292034117, 32062051767096786, -26687551943602421)
v = (-40715645920401020, -8594225331138539, 34309504147858289, 30453567711991547, -10561653979782888, 8791224316562620)
```

### Target 18t+2

```text
a = (22244116370191520762210355, -2210758122772638348101500, 8650593245715392205436566, -22652144762048915917730355, 68609065521313781621500, -2700179197795046187436566)
u = (-10343430455710904051206918, 1027994212795061510505363, -4022493325812844450424835, 10533162123397561929977182, -31902957440107646961477, 1255573172049083718358485)
v = (-8166023122593898372559207, 811589979506491919833068, -3175713671563496402737415, 8315814160688239154756543, -25187029511195828622414, 991261032687692764026265)
```

### Target 18t+7

```text
a = (1438787451632764464, 1789053869892429175, -374176354297358340, 186860614645801161, -33353958311578300, -2053458091345299660)
u = (-536371377595601122, -666948608495280928, 139490712398428509, -69660522255868928, 12434156655693274, 765516924713100099)
v = (-68005647944437489, -84561321055417125, 17685798819550322, -8832143449508411, 1576506340069746, 97058636332412522)
```

### Target 18t+8

```text
a = (6762510409831827552, 1580136113639995821, 971424559752153815, -6548687017975405152, -218829367541421, -3216570174244589015)
u = (1038967009049434745, 242766249866722317, 149246065173592573, -1006115976453775187, -33620132126694, -494181907428017932)
v = (3166129063148896533, 739801430268295236, 454809729623917452, -3066019427177861565, -102453385317028, -1505960907319693356)
```

For an independently reproducible verification, the coefficient of x^i t^j is

    binom(3,i) binom(3-i,j) sum_k a_k^i u_k^j v_k^(3-i-j).

The exact coefficient rows in order (1,t,t^2,t^3,x,xt,xt^2,x^2,x^2t,x^3) are (r,m,0,0,0,0,0,0,0,0). The [dependency-free Python certificate](../sims/check-six-affine-cover-agent13.py) checks all sixty coefficients, all thirty-six slopes, and residue coverage; [Lean 4.36.0-rc2 proof](../sims/SixAffineCover13.lean) kernel-checks the coefficient expansion, all six universally quantified identities, specialization, negation, and the final theorem allNonexceptional with the original exact quantifier pattern. Its only reported axioms are propext, Classical.choice, Quot.sound. No native_decide or sorry.

Every multiple of 3 belongs to one of 6t or 6t+3. The four remaining sign-pairs of allowed residues modulo 18 are ±1, ±2, ±7, ±8; negating all six polynomials changes the sign of the constant and preserves nonzero slopes. Their union with the multiples of 3 is precisely the set N not congruent to ±4 modulo 9. This proves the theorem, including zero and all negative N.

The complementary [A17 theorem](affine-cube-obstruction-agent17.md) proves that no six-cube bivariate affine identity with nonzero x direction and nonzero target step reaches an exceptional specialization. Thus the exact set of integers in nonconstant affine progressions of six nonconstant linear cubes is now the complement of ±4 modulo 9. This converse does not apply to a fixed target with no target parameter.

## Discovery: rational lines through one paired point

The proof above is entirely finite exact verification, not a statistical inference. For future search, the successful rational-line method is as follows. Pick nonzero integer pair sums C=(c_1,c_2,c_3) with P=product C and R=sum c_i^3, such that D^2=P R/3 is a nonzero rational square and the conic sum c_i A_i^2=0 has a rational point with all A_i nonzero. Put z=D/(P A_1), B=(0,A_3 c_3 z,-A_2 c_2 z), and use two six-vectors

    S=(A_1,A_2,A_3,-A_1,-A_2,-A_3),
    U=((c_i+B_i)/2 for i=1,2,3; (c_i-B_i)/2 for i=1,2,3).

The homogeneous binary cubic sum on their rational span W vanishes: the three paired cancellation equations are immediate from the conic and the definition of z; in particular sum c_i B_i^2=-R/3. Vary A through rational points of the conic using the exact reflection A' = q(V)A-2 B_q(A,V)V, where q(A)=sum c_i A_i^2 and B_q is its polarization. Saturate W intersect Z^6. The kernel K of the three mixed quadratic linear forms in v is generically rank three, containing W. Take v generating the quotient of the saturated integral kernel by the saturated plane. Then q_S=sum S_i v_i^2, q_U=sum U_i v_i^2 on a saturated basis; choose a primitive x direction proportional to q_U S-q_S U and a target direction u by Bezout. The attainable step is 3 gcd(q_S,q_U); translate v along u and a to reduce the constant to its residue and coefficient heights. This search found the exact six certificates above. The seed C,D,A triples were respectively:

| (m,r) | C | D | A |
|---|---|---:|---|
| (6,0) | (1,126,-289) | 518364 | (187,-34,25) |
| (6,3) | (2,7,-63) | 8568 | (-2842,-155,509) |
| (18,1) | (15,28,-63) | 44520 | (-1617,-1014,1039) |
| (18,2) | (12,63,-175) | 474600 | (6615,500,1758) |
| (18,7) | (75,81,-112) | 320040 | (1458,850,1395) |
| (18,8) | (18,133,-189) | 813960 | (1568,39,485) |

The universal statement relies only on (1), not on the discovery completeness, height bounds, or a particular lattice basis. The six target directions are generally nonpaired. In particular this is not a contradiction to A34's theorem excluding affine-intercept templates with arbitrary paired slopes at exceptional targets.

## Scope and next obligation

Original source: Lingling Tong, [MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in), accessed 8 Dec 2026. The visible public answer gives a universal eight-cube construction and finitely many six-cube examples, not the all-nonexceptional theorem; A34 improved the upper bound to seven and A17 excluded affine exceptional families. Independent mathematical/source review and broader external priority remain pending. The theorem solves the entire 7/9-density nonexceptional portion of the original question, leaving precisely N=9k±4. For those classes variable/nonpolynomial or target-specific methods are necessary, and the exact six-cube question remains open.
