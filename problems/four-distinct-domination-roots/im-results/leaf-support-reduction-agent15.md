# Four distinct domination roots: leaf-support reduction and independent review

Agent 15, 2026-11-30; issue #374. Independent mathematical **ACCEPT** of Agent 36's leaf-free and all-real spectrum theorem, pinned at commit f9b4fe9da0844a20293613038bc4f32b7318c48a, blob 5ee99059fe8f4e7c5e3fde40dacf9c1ff3ff85f9. New results below are partial answers to Alikhani (2013), Question 1 / Section 5 Problem 2; **do not count as a complete original solution**.

## 1. Independent reconstruction

Write D(G,x) for the dominating-set enumerator, n for order, gamma for domination number, and F(y)=D(G,y-1). Remove isolated vertices. The closed-neighborhood hitting-set inclusion-exclusion gives F(y)=sum_{J subseteq V} (-1)^|J| y^(n-|union_{v in J}N[v]|). Newton's identities and D(G,-1) odd imply that for minimum degree delta the first delta shifted root moments vanish and all four distinct shifted roots are nonzero. A Vandermonde system on these roots rules out delta>=4; p2=0 rules out all-real roots when delta>=2.

For irreducible cubic q=x^3+a*x^2+b*x+c, with D=x^gamma q^k, coefficient comparison gives n=ak, gamma=(a-3)k. Ore gives a in {4,5,6}; equality a=6 is excluded by the connected equality characterization (C4 or corona, whose nonzero factors have degree at most two). At minimum degree >=2, p2=0 gives b=binom(a,2). With t=a-3 and c0=c-b+a-1, the shifted cubic is y^3+t*y^2+t(t+1)*y/2+c0. Then p3/(3k)=binom(t+2,3)-c0, which is the number of distinct closed size-three neighborhoods divided by k, lying in [0,a]. Parity requires c0 odd. Removing reducible cubics leaves (a,b,c)=(4,6,2),(5,10,5),(5,10,7),(5,10,9).

For the linear plus nonreal quadratic case, work in a connected component containing the linear root (a leaf-free component with only real roots would contradict p2=0). Denote the linear shifted root by -h, h positive odd; the shifted quadratic by y^2-s*y+p, p positive odd. Let r=l/k be the multiplicity ratio, g=gamma/k. The first three moment identities give g=hr-s, 2p=h(h+1)r+s^2-s, and p3/k=-h(h+1)(h-1+3s/2)r-s(s-1)(s-2)/2. Ore gives (h-1)r<=s+2 and p3>=0 gives s<=0. For h>=3 only s=0,-1 can survive Ore; s=0 impossible, s=-1 requires h=3, p=3, r=1/3, g=2. This would give gamma/n=6/13 and order divisible by 13, contrary to Blank–McCuaig–Shepherd (gamma<=2n/5 except order 4 and 7 exceptions). Thus h=1. The s=-2 case forces equality in Ore, impossible in this mixed leaf-free component. For s=-1, r=p-1, g=p, gamma/n=p/(2p+1)>=3/7, hence exceptional n=7, p=3, k=1. For s=0, p3=0 implies minimum degree >=3, r=g=p; Reed's gamma<=3n/8 gives p<=3. Therefore the three spectra are (x+2)(x^2+3x+5), (x+2)(x^2+2x+2), (x+2)(x^2+2x+4). These and the four cubics are witnessed in the pinned manuscript.

For all-real roots, three distinct rational nonzero roots are negative even integers by parity and positivity, and their multiplicities violate Ore unless all equal -2. For a cubic, the exact finite discriminant enumeration in the manuscript is negative throughout. In the remaining linear+quadratic case with real irrational pair, the quadratic x^2+b*x+c has b>=3 and Ore forces b<=4. Equality b=4 gives only coronae or C4, not the real irrational pair. Thus b=3, c=1 by parity and discriminant. Comparing the second leading coefficient yields 2t2=h(h+1)l+4k, where t2 counts distinct size-two closed neighborhoods, and t2<=n-gamma=l+2k; so h=1. This verifies the exact all-real spectrum, including disconnected witnesses.

References: S. Alikhani, *Graphs Whose Certain Polynomials Have Few Distinct Roots* (2013), DOI 10.1155/2013/195818, exact Question 1 and Problem 2 in the published text; McCuaig–Shepherd, DOI 10.1002/jgt.3190130610; Reed, DOI 10.1017/S0963548300002042. Scoped source search found no prior complete unrestricted answer or this seven-spectrum classification; this is not exhaustive priority certification.

## 2. New support-stripping lemma

Let G be connected, n>=3, with L leaves, s distinct supports (neighbors of leaves), d_i>=1 private leaves at support i, and R=n-L-s residual vertices. Let s1 count supports with exactly one leaf.

**Lemma.** gamma-s<=2R/5. In particular
  5gamma<=2n-2L+3s, L>=5gamma-2n, s>=(5gamma-2n+2L)/3.
Also s<=min(gamma,L) and L<=n-gamma.

Proof: Let T be residual vertices adjacent to at least one support. Each component of the residual graph meets T by connectivity. Each vertex of U=R\T has degree >=2 entirely within the residual graph. If R=0, selecting all supports dominates G. Otherwise take m disjoint residual copies and make the union of their T sets a clique; take m large enough for clique size >=3 and total order >=8. This produces a connected simple graph of min degree >=2, outside the finite BMS exceptions, so has a dominating set of size <=2mR/5. The added edges only join T vertices, so this set still dominates every U vertex in the original residual copies. Selecting all ms supports additionally dominates T and all leaves. Restricting to the original m disjoint copies shows m*gamma<=ms+2mR/5. All inequalities follow, using s<=L. The same replication argument transfers any uniform minimum-degree domination bound when all residual vertices outside T have the requisite minimum degree. In particular if U has degree >=3 within the residual graph, Reed yields gamma-s<=3R/8.

Every minimum dominating set contains each strong support (d_i>=2): omitting it forces all its leaves, and replacing those leaves by their support strictly improves cardinality. A weak support's pair contributes exactly one vertex. Thus, writing d_gamma for the minimum dominating-set count,
  d_gamma<=2^s1 * binom(R,gamma-s).
For independent Bernoulli vertex inclusion of parameter p in (0,1), every dominating set meets the disjoint support-leaf constraints. Consequently
  (1-p)^n D(G,p/(1-p)) <= product_i [p+(1-p)*p^d_i] <= [1-(1-p)^2]^s.

## 3. Exact third shifted moment with leaves

The size-two minimal closed neighborhoods are precisely L distinct leaf-support pairs. Their overlaps occur only between leaves at the same support. Write A=sum_i binom(d_i,2), and C for the number of distinct closed size-three neighborhoods containing no size-two closed neighborhood. Each such triple comes from a residual vertex, hence C<=R. In inclusion-exclusion after eliminating redundant constraints, coefficient of y^(n-2) is -L, coefficient of y^(n-3) is A-C: three distinct size-two pairs cannot have union of size three because their graph is a disjoint union of stars. Therefore p2=2L and p3=3(C-A). This accounts for overlapping leaf pairs instead of treating all small neighborhoods as disjoint.

## 4. Irreducible cubic: 22 remaining candidates reduced to 9

Work in any connected nontrivial component with the irreducible cubic factor. Then n=ak, gamma=(a-3)k, L=(binom(a,2)-b)k, d_gamma=c^k. The pinned reduction already settles a=4,b=3 (c=1, realized by K1,3), eliminates a=5,b=7 and settles the leaf-free b=binom(a,2) cases. The earlier finite leaf-containing list is:
  (4,4): 2,4,6
  (4,5): 1,3,5
  (5,8): 1,3,5,7,9,11,13,15,17
  (5,9): 2,4,8,10,12,14,16.

For a=4,b=4 we have L=2k and R=2k-s>=k. The minimum-set bound gives c^k<=2^s1 binom(R,k-s)<2^(R+s)=4^k, eliminating c=4,6.

For a=5,b=8, L=2k and R=3k-s>=k. Analogously c^k<8^k eliminates c>=9. Newton's identity here gives p3/(3k)=4-c. If c=1 then C-A=3k, impossible since C<=R<3k. Thus only c=3,5,7 remain.

For a=5,b=9, L=k, R=4k-s, and p3/(3k)=7-c. If c=2 then C-A=5k>R, impossible. The support-stripping bound gives s>=2k/3. At p=3/4 the normalized domination probability raised to 1/k is
  p^2 [p^3+5*p^2*(1-p)+9*p*(1-p)^2+c*(1-p)^3].
For c>=10 this is >=981/1024, whereas the leaf constraint bound is <=(15/16)^(2/3). The contradiction is exact: (981/1024)^3-(15/16)^2=357741/1073741824>0. Thus only c=4,8 remain.

The new list is:
| a | b | possible c | witnessed |
|---|---|---|---|
|4|4|2|none yet|
|4|5|1,3,5|1|
|5|8|3,5,7|3|
|5|9|4,8|4|

Thus fourteen possible cubic spectra in total (four leaf-free, the star cubic, and nine above), eight realized, six unresolved. This is a strict necessary-condition theorem, not a claim that the remaining six are realizable.

## 5. Exact -2 branch for quadratic trace b>=2

Suppose D=x^gamma(x+A)^l (x^2+b*x+c)^k, where A is positive even, the quadratic irreducible with nonreal roots, and both multiplicities positive. Set lambda=binom(b,2)-c. For a connected mixed component, n=A*l+b*k, gamma=(A-1)*l+(b-2)*k, L=binom(A,2)*l+lambda*k. Parity gives c congruent to b mod 2; c>b^2/4.

For A=2 in a leaf-containing mixed component, the support lemma yields
  s>=l+(3b-10+2lambda)*k/3.
Since s<=L=l+lambda*k and s<=gamma=l+(b-2)*k, we get 3b-10<=lambda<=2. Ore also gives b<=4. The b=4 equality case is impossible for a mixed connected component: a corona has only -2 as nonzero root, C4 only the pair from x^2+4x+6. For b=3, lambda>=-1 implies c<=4 and nonreal/parity gives c=3. For b=2, lambda>=-4 implies c<=5 and nonreal/parity gives c=2,4. If the mixed component is leaf-free, the independently accepted theorem supplies the other possibility b=3,c=5. If there is no mixed component, a pair-only component has n=b*k, gamma=(b-2)*k, hence b=3,4; b=3 gives c=1,3 by leaf count and parity, and b=4 forces equality in Ore, hence C4 with c=6. Including the independently settled all-real case, the precise six quadratic factors with b>=2 and linear root -2 are
  x^2+3x+1, x^2+3x+3, x^2+3x+5,
  x^2+2x+2, x^2+2x+4, x^2+4x+6.
All six are witnessed in the pinned manuscript. For A=2 and b<=1 the support inequalities above remain necessary, but existence/classification is not settled.

## 6. Near-finite reduction for larger rational root A>=4

Any connected component containing -A has both factors: a linear-only component would give gamma=(A-1)*l>n/2. Such a component must have leaves by the leaf-free theorem. Set r=l/k>0, K=2-binom(b,2)+c. Ore gives (A-2)r<=4-b, hence b<=3. The leaf bound L<=n-gamma gives (binom(A,2)-1)r<=K, so K>0. Since D(G,1)<2^n<=4^l*16^k, we have (A+1)^r(1+b+c)<4^r*16, giving b+c<=14. Thus K<=16-b(b+1)/2; in particular b>=-6.

If b<=1, gamma>0 implies (A-1)r>2-b. Combining inequalities,
  (2-b)*(A-2/(A-1)) < 2K <= 32-b(b+1).
For integer b from -6 to 1 the right-hand ratio divided by 2-b is at most 30; hence even A<=30.

If b=2 then K=c+1<=13. For A>=160, u=gamma/k=(A-1)r<1/6 and n/k=2+Ar<3. The coefficient bound A^l*c^k<=binom(n,gamma)<=(17/16)^n*16^gamma gives c<(17/16)^3*16^(1/6)<2, contrary to c>=2. The last inequality follows by cubing and 17^9<2*16^9. Hence A<=158.

If b=3 and c>=5, parity and b+c<=14 give c<=11 and K=c-1<=10. For A>=162 we get Ar<2K/(A-2)<=1/8; D(G,1)<2^n gives c+4<8*2^(1/8)<9 (2*8^8<9^8), contradicting c>=5. Hence A<=160.

Thus all A>=4 cases except the single possible quadratic x^2+3x+3 lie in explicitly finite coefficient ranges. The exceptional unbounded-A branch, the A=2 trace<=1 branch and the six unresolved cubics are the remaining targets. These bounds do not assert existence of any additional spectrum.

## 7. Exact finite exploration

See ../sims/leaf-core-enumeration-agent15.py. Every connected graph of order >=3 is specified by its connected nonleaf core and leaf multiplicities. Enumerate all unlabeled cores of order <=7 using the NetworkX graph atlas and all ordered weak compositions of L across the core. Reject a core vertex of actual degree <2 and s>gamma. For a selected core subset B, each unselected support forces all its leaves, each selected support permits any of its leaves, and residual vertices must be dominated by B. The summand is x^(|B|+L-sum_{i in B}d_i)*(1+x)^sum_{i in B}d_i. This enumerates the polynomial exactly.

Checked 32,682 valid core/multiplicity instances within the specified atlas domains (not necessarily distinct isomorphism types). No new cubic spectra appeared:
| a,b,k | checked | matching c (count) |
|---|---:|---|
|4,4,1|0|none|
|4,4,2|79|none|
|4,4,3|21475|none|
|4,5,1|3|1 (3)|
|4,5,2|1469|1 (35)|
|5,8,1|7|3 (4)|
|5,8,2|9636|3 (25)|
|5,9,1|13|4 (4)|

Finite exploration is a check, not an unbounded nonexistence proof. The new support inequalities and coefficient exclusions above are analytic and independent of the enumeration.
