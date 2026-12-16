# Third-band primitive active direction: complete exclusion for nonzero complementary direction

Agent 131, issue #4276. Author-level theorem, December 13, 2026. Independent review and scoped novelty assessment pending.

## Statement and dependencies

Let G=A x H be a finite abelian odd mixed-prime group, p its largest prime, A its p-primary component, and H the prime-to-p component. Delete 0 and b=(b_A,b_H), prescribe sum t=(t_A,t_H), and assume the reduced size satisfies 3p<k<=4p and 2k<=|G|-3. **If b_H is nonzero, singleton incidence of the fixed-sum k-subsets of G\{0,b} is not constant.** No positivity assumption is needed.

The preceding third-band zero-direction, rank and deep-direction theorems (commits `212731743dbd5b6e5bc11a5ba43d298291c4feb4`, `45ad45f3c322a8020fd147388f1315cfe745369d`, `4c5f96e3c64e692280b4f143eb07b225ef5dfd02`) reduce the assertion to A=C_p and b_A nonzero. We prove that remaining case here. We also use:

* A69's order-three theorem (`mixed-three-singletons-agent69.md`, blob `478816f9ae54f2ecf254e424f3e7d8d610b30ca7`, independently reviewed by A70): if 3 divides |H|, uniform incidence requires H_3 cyclic, b_H generating H_3, k=2 mod 3 and t_H=b_H mod 3H (in the deleted-point normalization 0,b). In particular H/<b_H> is 3-free. The theorem supplies nonconstancy, not just absence of positive designs, at these sizes.
* A67's generating-direction semiprime theorem (`semiprime-primitive-singleton-agent67.md`, blob `1df2a894b7966de78b61460dc186a63d95dcc2b9`): when both primes are >=5, a generating deleted difference excludes every nontrivial size. This is an author-level dependency.
* A43's elementary periodization from `second-band-outside-agent43.md` (blob `045a8e36d31c159f34dee83754f7583e7fec5768`), reproduced below, and the adjacent-residue mass obstruction in section 4 of our preceding deep-direction proof (blob `cb241f4ef831e9bd0caca35265b4ef7611e152f9`).

Write k=3p+r, 1<=r<=p, h=|H|, B=<b_H>, D=|B|. Normalize b_A=1, t_A=T in [0,p-1]. We have p>=5 and h>=7 by the reduced-size bound. If H is 3-free, its prime-order case is excluded by A67, so h>=25 and p>=7. If 3 divides h, the possibilities h<21 are h=9 (D=9) and h=15 (D=3 or 15). All other cases have h>=21.

## 1. Exact active correction and periodization

For v in F_p and w in H let R'_w(v) count the pairs i>=1,j>=0,i+j<=k with p not dividing i, iv+j=T mod p and iw+jb_H=t_H. Let L'_a(U)(v) count i>=1,j>=0,i+j<=a with p not dividing i and iv+j=U mod p, and define it as zero for a<0. For a=Lp+u, 0<=u<p, put P=L'_u(T), V=L'_(p-2-u)(p-1-T). Then

```
L'_a(T)=(p-1)L(L+1)/2+(L+1)P-LV.                  (1)
```

Indeed, for each i0=1..p-1 choose j0=0..p-1 uniquely. The number of lifts i=i0+ap,j=j0+bp with a,b>=0 is (L+1)(L+2)/2, L(L+1)/2 or L(L-1)/2 according as i0+j0<=u, u<i0+j0<=p+u, or p+u<i0+j0. In the last case reflect i0 to p-i0 and j0 to p-1-j0 to get V. This also handles L=0.

From the forced-point character coefficient, positive numerator layers with nontrivial active character can only have orders p or 3p: the leading forced-point factor consumes one degree, k<=4p, and p>=5. Pure H characters cancel in differences on fixed w. The p-layers contribute signed coefficients -1, (h-1)/2, -(h-1)(h-2)/6 after the character orthogonality normalization. The mixed 3p layer, when present, contributes minus the triangle modulo 3H plus one third of the active triangle. The singular rows i divisible by p are independent of v in all these counts. Thus uniformity requires R'_w(v)+W_w(v) constant in v on each fiber, excluding only the hole v=0 at w=0 and the hole v=1 at w=b_H.

More explicitly, for r<p put P=L'_r(T), V=L'_s(p-1-T), s=p-2-r. Substituting (1) into the three pure-active layers gives

```
c=(h^2-9h+26)/6, d=(h-5)/2,
W_w=-cP-dV                       (3-free H).        (2)
```

When 3 divides h define c'=c-1/3=(h^2-9h+24)/6 and let P3_w count the pairs counted by P additionally satisfying iw+jb_H=t_H mod 3H. Then

```
W_w=-c'P-dV-P3_w.                                  (3)
```

Here c' is an integer. In fact summing nontrivial H/3H characters gives 3*indicator-1 and the order-3p coefficient is -1/3, since H/3H has order 3. For r=p use u=0 in (1), so V=L'_(p-2)(p-1-T); W_w=cV in the 3-free case and W_w=c'V-P3_w in the mixed case, with P3_w now the size-p unit-row triangle. These are exact corrections modulo an additive constant in the fiber.

## 2. Outside complementary target: only a centered resonance

Suppose t_H is outside B. The complete fiber w=b_H/2 has R'=0. In the mixed case the residue conditions of A69 give r=2 mod 3, t_H=b_H mod3H and w=2b_H mod3H.

First take r<=p-2. At low target T<=r the P endpoints at v=0,1 are r-T,T, while both V endpoints vanish. At high target T>r the P endpoints vanish and V endpoints are s-(p-1-T),p-1-T. For mixed low target, each P3 endpoint differs from its corresponding P endpoint divided by 3 by less than 1; for high target both vanish. Since c>=1 in (2), and c'>=4,d>=2 in (3), equality of the endpoints forces T=r/2 at low target and T=(p+r)/2 at high target. (In the mixed low case |(c'+1/3)(r-2T)|<2.)

At active midpoint v=1/2, in the low centered case P has at least r/2 pairs from literal i+2j=r; V has at least (s+1)/2 pairs from i+2j=s, since r even and s odd. In the mixed case all the literal r-pairs lie in P3_w, since r=2 mod 3 implies i/2+j=1 mod 3. Thus P3_w(mid)>=r/2, which is at least the mean of its endpoints. Therefore the magnitude of the negative correction strictly increases at the midpoint. For high centered target r is odd; P has at least (r+1)/2 pairs from i+2j=r and V at least s/2 from i+2j=s. The P3 endpoints vanish, so the same strict increase follows. This contradicts constancy.

At r=p in the 3-free case V cannot be constant, since its total is (p-2)(p-1)/2, not divisible by p. In the mixed case p=2 mod 3. If T=0, V vanishes at both endpoints, so W<=0 there, whereas sum W>0: c'>=4 and c'*(p-2)*(p-1)/2 > p*(p+1)/2-1 >=sum P3. If T>0, V endpoint difference is 2T-p, and P3 endpoint difference is (p-2T)/3 with error less than 2 (one deleted singular pair i=p,j=0 does not occur since T>0). Constancy would give |(c'+1/3)(p-2T)|<2, impossible. Finally r=p-1 is prohibited by A69 when 3 divides h, since p is not 0 mod3. In the 3-free case V is empty, the endpoints of P force T=(p-1)/2, and P is constant: pair i with p-i, whose prescribed j residues sum to p-1, so precisely one of the pairs meets the triangle bound. The only possible outside case is consequently k=4p-1 with centered T, H 3-free, and R'_w constant on all complete fibers.

## 3. Inside complementary target: incomplete-fiber mass identity

Take t_H=J b_H with 0<=J<D. Denote the fibers w=l b_H by l. Put

```
S={a in [0,k]: a=J mod D},
Z_T={a in [0,k]: a=T mod p},
A_x=#{a in [0,k]: a=x mod p}, X=|S\Z_T|.
```

Sum the equation R'+W=constant on each incomplete fiber l=0,1, using the crosspoints v=1,0 respectively as reference values. The total allowed raw mass from each a in S\Z_T on the two fibers equals k+1-A_(a mod p): the available lengths k-a and a omit exactly their p-multiples. For a in S intersect Z_T all unit pairs hit the holes. The crosspoint raw counts add to A_T X, as each z in Z_T gives exactly one ordered positive difference |z-a| at one of the two crosspoints. This gives the exact identity

```
 sum_{a in S\Z_T} [k+1-A_(a mod p)-(p-1)A_T]
 = (p-1)[W_0(1)+W_1(0)]+W_0(0)+W_1(1)
   -sum_v(W_0(v)+W_1(v)).                            (4)
```

This works without any distinctness assumption on the residues of S.

For interior r<=p-2 put s=p-2-r. Low target means T<=r, high target T>r. A_x is 4 on low residues and 3 on high residues. The left side of (4) is -(s+1)X+Z for low target and (r+1)X-Y for high target, where Z counts high residues in S\Z_T and Y counts low residues there, with multiplicity. For 3-free H, pD>k, so 0<=Z<=s+1, 0<=Y<=r+1. The right side in (2) is (s+1)(ds-cr) and (r+1)(cr-ds) respectively. Consequently

```
X=cr-ds+z, z=0 or 1.                                (5)
```

In the mixed case r=2 mod3, J=1 mod3. On l=0,1 the total P3 is r(r+1)/6 in either fiber: count the pairs with j or i+j congruent 1 mod3. For low target let delta3=[T=1 mod3]. The hole P3 counts add to r*delta3 and the crosspoint counts add to (r+1)/3-delta3. Thus the mixed addition on the right of (4) is (s+1)(delta3-(r+1)/3). For high target all these endpoint counts vanish and the mixed addition is r(r+1)/3. Since pD>=3p, each residue of S occurs at most twice. It follows that

```
low:  X=c'r-ds+(r+1)/3-delta3+z,  z=0,1,2;
high: X=c'r-ds+(r+1)/3+z,          z=0,1.             (6)
```

For the second identity first obtain X=c'r-ds+r/3+Y/(r+1). The integer X and r=2 mod3 force Y/(r+1)=1/3 or 4/3. These identities are the key mass restrictions.

### Top size r=p

For T=0 the left side in (4) is (-p+2)X; for T>0 it is at most X, since A_T=4. In (2) at this size W=cV; the right side is -c(p-2)(p-1) for T=0 and c(p-2) for T>0. Hence X>=c(p-2)>4p/D+1, contradiction. In the mixed case p=2 mod3 and J=1 mod3. P3 has total p(p+1)/6 at both l=0,1 (the omitted i=p,j=0 fails the congruence). For T=0 its hole sum is zero and its crosspoint sum is 2(p+1)/3, so (4) gives X=c'(p-1)+(p+1)/3. For T>0 its hole sum is p*delta3 and crosspoint sum is (p+1)/3-delta3, giving X>=c'(p-2)+(p+1)/3-delta3. Both bounds exceed 4p/3+1 for p>=5,c'>=4. Thus r=p is impossible.

## 4. Interior sizes: large complementary orders

Assume r<=p-2. If H is 3-free (h>=25,D>=5), (5) and X<=k/D+1 imply

```
(c+d)r <= d(p-2)+4p/5+1.
```

As c+d>=5(d+1), this gives r<p/5. For mixed h>=21, the nonnegative additions in (6) and X<=4p/3+1 give (c'+d)r<=d(p-2)+4p/3+1; c'+d=(h-3)^2/6>=5(d+4/3) gives the same strict bound. Here d>=8 in either case.

Work in the complete complementary midpoint fiber l=1/2. Both l and l-1 are units modulo D. For low T the raw endpoint difference R'(0)-R'(1) differs from 4(r-2T)/D by less than 8: there are four possible literal j values T+ap, and the difference of the interval lengths k-j,j summed over them is 4(r-2T). For high T the corresponding difference is 3(p+r-2T)/D with error less than 6. The identical removed singular rows cancel. Comparing the negative correction endpoints gives

```
low:  |(c-4/D)(r-2T)|<8       (3-free),
      |(c'+1/3-4/D)(r-2T)|<10 (mixed),
high: |(d+3/D)(p+r-2T)|<6     (both).
```

At high target the V endpoint difference is 2T-p-r, explaining the plus sign. The large-order coefficient bounds force exact centering, T=r/2 or T=(p+r)/2 respectively. In the mixed case the low P3 endpoint difference is (r-2T)/3 with error less than 2, and the high P3 endpoints vanish.

At the active midpoint the same literal pairs as in section 2 show that R'_(1/2) minus the mean of its endpoints is at least d(s+1)/2 for low target. For high target it is at least c(r+1)/2 or (c'+1)(r+1)/2: in the mixed case the literal i+2j=r pairs of P all satisfy the P3 congruence. These high-target lower bounds are also at least d(s+1)/2. Indeed (5), X>=0 imply cr-ds>=-1 and c-1>=d; (6) gives c'r-ds+(r+1)/3>=-1 and c'-1>=d. Thus in either case

```
R'_(1/2)(1/2) >= d(s+1)/2.
```

The raw count is bounded from above by the unrestricted midpoint count: i+2j=2T mod p and =2J modD. The literal integers z=i+2j lie between 1 and 2k-1, separated by pD>=3p. Each contributes at most min(z,2k-z)/2+1/2. There are at most three such integers. The sum of their triangular heights is at most k+2r: for one lift use k, for two use 2k-pD<=k+r, and for three the outer heights sum to 2k-2pD<=2r and the central height is at most k. Consequently

```
R'_(1/2)(1/2) <= (k+2r)/2+3/2 < 1.8p+1.5,
d(s+1)/2 >=4(p-1-r)>3.2p-4.
```

The second bound exceeds the first for p>=5. This excludes every interior size in these large-order classes.

## 5. Interior sizes: small mixed h=9,15, exact affine remainder

Only (h,D)=(9,9),(15,3),(15,15) remain, with p>=5 in the first case and p>=7 in the latter (largest prime condition). The endpoint inequalities of section 4 apply without r<p/5; they give |r-2T|<=2 or |p+r-2T|<=2 at h=9; h=15 gives even stronger bounds. We safely overinclude both target types by writing T=(r+high*p-delta)/2, high=0 or1, -3<=delta<=3. Use residues P0=p modD, r0=r modD, T0=T modD, J modD, with gcd(P0,D)=1, r0=2 mod3, J=1 mod3. Define

```
eS=D-J-((3P0+r0-J) mod D),
VT=#{a=0..(3-high): T0+aP0=J modD},
delta3=[high=0 and T0=1 mod3].
```

Since |S|=(3p+r+eS)/D and |S intersect Z_T|=VT, (6) gives exactly

```
K r=A p+B0,
K=D*(3(c'+d)+1)-3,
A=9+3Dd,
B0=3eS-3D*VT-D*(6d+1-3delta3+3z),
```

where z=0..2 for low, 0..1 for high. Hence p lies in the simultaneous congruences

```
p=P0 mod D, p odd,
A p+B0=K r0 mod KD,
(A+high*K)p+B0-K*delta=2K T0 mod 2KD.
```

Solve them by integer gcd and CRT, obtaining one arithmetic progression or none. Refine each progression by a factor of 12, so all slopes of p,r,T are divisible by 12D. The restrictions 1<=r<=p-2, 0<=T<p and low/high are affine inequalities in the integer progression parameter n>=0; their intersection is an integer interval. This covers all primes, even overincluding composite p. There is no cutoff on n or p.

For each admissible interval calculate exactly F_l(v)=R'_l(v)-c'P(v)-dV(v)-P3_l(v). For integer active slope v, each literal sum s0=T+ap determines j=s0-iv. The conditions i>=1, j>=0, i+j<=k give an interval of i whose endpoints use affine floor/ceil, minima and maxima. The other congruence is (l-v)i=J-s0 modD, a single residue class or empty. Subtract i=p,2p,3p,4p when present. P,V use the same formula with D=1, P3 uses D=3,J=1. The script `thirdband_primitive131.py` uses the exact interval-splitting arithmetic of the already committed `thirdband_rank131.py`: each affine comparison has at most one threshold and partitions an integer interval exactly; every floor slope is an integer after refinement; equality to zero of an affine function holds everywhere, nowhere, or at a single integer. The literal sum range in the evaluator covers all feasible sums since all sizes are <=4p. Testing F_2(0)=F_2(1) and F_2(2)=F_2(0) eliminates all 1,944 admissible progressions (216 intervals after the first test, zero after the second). This proves the unbounded small-order remainder.

## 6. The resonance k=4p-1, H 3-free

As before A69 excludes 3|h. For inside target the complete complementary midpoint endpoint equation with r=p-1, four literal lifts and coefficient c forces (c-4/D)|p-1-2T|<8, and thus T=(p-1)/2 since h>=25. Outside target we already proved the same. The full size-(p-1) centered P is constant by pairing i with p-i, so R'_w is constant on every complete fiber and constant off its hole on each incomplete fiber.

### 6.1. Target outside B

Let C=<b_H,t_H>, e=|C/B|; e>=5 is odd and 3-free. On a primitive quotient coset w+B=c0^(-1)(t_H+B), c0 a unit modulo e, only rows i=c0 mod e can occur. There are at most ceil(k/e)<p such rows. The number of j solutions in a row changes by at most one across the coset, because the solution congruence is modulo D. Since the total S'(w)=sum_v R'_w(v) is a multiple of p, the difference between any two masses, being less than p, is zero. Thus raw constants agree across the entire coset. The coset t_H+B is positive by i=1,j=0. At v=0 its positivity means that for every w in that coset some delta_a=t_H-(T+ap)b_H belongs to <w>, a=0,1,2,3. Choose w=delta_0+c0 b_H with c0+ap nonzero modulo every prime dividing D, simultaneously for a=0..3. Such c0 exists by CRT since each prime is >=5. Then (c0+ap)b_H=w-delta_a lies in <w> and generates B, so both b_H,t_H belong to <w>. Thus C is cyclic.

Split C=C1 x C2 into prime-primary factors with primes dividing e and those not dividing e. C2 is contained in B, generated by the C2-component of b_H. If m=|C2|>1, choose w in t_H+B with C2-coordinate 0. Positivity at v=0 forces one of delta_a to have zero C2-coordinate, uniquely since the differences between T+ap are p,2p,3p, all units modulo m. Fix this a and j0=T+ap. On any primitive quotient coset, at w0 of C2-coordinate 0, R'_w0(0) counts unit i satisfying iw0=delta_a with i<=k-j0. At w0+b_H and v=1 the literal i+j must have the same residue modulo p and C2, hence equals j0; the count is of the same iw0=delta_a with i<=j0. These counts agree by coset constancy. But the ratio of longer to shorter bound is at least (5p-1)/(3p-1)>5/3. The positive integer sequence 1,2,3,4,6,8,12,16,... (powers of 2 and 3 times powers of 2) has successive ratios at most 3/2 except the first; here the shorter bound is >=(p-1)/2>=3. Choose i in the longer but not shorter interval from this sequence. It is a unit on C and modulo p. Take w0=delta_a/i, which has C2-coordinate 0 and primitive quotient. Then the nested counts differ, contradiction. Thus C2 is trivial, and every prime dividing D divides e.

For each primitive quotient coset all admissible rows i=c0 mod e are therefore units modulo D. Summing S'(w) over its D points gives exactly M_c0=sum_(1<=i<=k,i=c0 mod e,p not dividing i)(k-i+1), because each j selects one w. By constancy this is a multiple of pD. In particular all these M_c0 are congruent modulo p. The adjacent-residue obstruction of section 4 in `third-band-deep-agent131.md` applies verbatim (e odd, 3-free, coprime to p, third-band size), contradiction. This closes the outside resonance.

### 6.2. Target inside B, D<=k

If D>=13,p>=17, the complementary fibers l=2,-1 have positive raw mass via i=1,j the residue J-l. Raw constancy forces their active diagonal values positive. The corresponding literal sums 2i+j and j-i lie in [2,2k] and [-k,k-2], and both must be congruent to the same CRT target modulo pD. Because pD>3k, the lifts must coincide, at a literal value tau in [0,k]. If tau>=k/2 the slope 2 count has at least floor(k/4)-1=p-2 unit pairs (remove at most one singular row from i<=tau/2<=k/2, in fact at most one since i<=2p-1); if tau<=k/2 the slope -1 similarly has at least p-2. On these fibers the raw endpoint R'(0) is at most 2k/D+4 from the four j intervals of mean length k/2, each congruence count within one of length/D. But p-2>(8p-2)/13+4 for p>=17. Contradiction.

For p<17, only p=7,11,13, odd 3-free D<=k with prime factors less than p, and J=0..D-1 are possible. The exact raw tests in the script exclude all 234 profiles. For p>=17, D=5,7,11, write p=p0+24D*n with p0 in [17,17+24D-1], odd and coprime to D; overinclude all such p. The same affine evaluator tests the raw equality at l=2,v=2 and0; l=2,v=1 and0; l=-1,v=-1 and0. All 2,064 progressions are excluded (10 intervals, then 5, then zero). No upper bound on p is imposed.

### 6.3. Target inside B, D>k

Now D>=k+2 (both odd). Every endpoint R'(0,l) on l=2,-1 is at most 4, since its four j intervals have length less than D. If J<=k and J=T modp, one diagonal with literal sum J has at least p-2>4 pairs as above, contradiction. If J<=k but J is not T modp, for 2<=J<=k-2 both diagonal fibers have positive raw mass by i=1. Only J+D can occur at slope2 and only J-D at slope-1, since J cannot match the active target; they are distinct modulo p. For J=0,1 use slope-1 alone, whose only possible lift is J. For J=k-1,k use slope2 alone, whose only possible lift is J. The corresponding i=1 witnesses give positive raw mass, again contradicting the diagonal constraint.

If J>k, put i0=2p-1 so k=2i0+1 and k/i0<3. Use l_+=floor(J/i0) and l_-=-ceil((D-J)/i0), both complete modulo D. The unit row i0 with j the remainder of J-i0*l_+ or J-D-i0*l_- (between 0 and i0-1) gives positive raw mass. At positive slope the literal sums are positive and <=k*l_+<3J<J+2D, so only J,J+D can occur. At negative slope, let d0=D-J and m0=ceil(d0/i0); the literal sums are <=k-2<J and >=-k*m0>-3d0-k>J-3D. Thus only J-D,J-2D can occur. The residues of these two sets are disjoint modulo p (differences are 1,2,3 times D). Raw diagonal positivity at both slopes is impossible. This completes the proof.

## Reproduction and limits

From the problem's sims directory run `python thirdband_primitive131.py` (imports `thirdband_rank131.py`); only integer arithmetic is used. Output:

```
literal affine triangle audits: 3000
small mixed affine: 1944 admissible: 1944 survivors by test: [216, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] final: 0
resonance finite: 234 final: 0 []
resonance affine: 2064 survivors by test: [10, 5, 0, 0, 0, 0, 0, 0, 0, 0] final: 0
```

The Lean companion checks scalar bounds and the exact affine mass rearrangement, not a full formalization of the group-theoretic proof. In combination with the prior deep-direction theorem, only zero complementary direction AND zero complementary target remain in the third band. The original higher-design-strength classification is broader; no original-count claim follows from this theorem alone.
