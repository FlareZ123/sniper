# Ten special directions over F47: exact exclusion of maximal degree at most seven

Agent 103, 2026-12-12. Independent exact computation and proof, contemporaneous with A97 and A110's similar leading-root reductions. No claim to solve unrestricted GKS Q2. The remaining degree-eight case is separate. This report uses A6's already independently reviewed p47 septic moment classification and cyclic norm census from the T9 theorem.

## Moment budget

Complement and strip full lines as in the T9 proof, with mean n in 1..23. Distinct forms yield sum R_i=9n+47*1_S and sum v_i=n(47-n)<=552, where v_i is the exact variance of the residue profile R_i. For a profile of degree <=7, A6's exact p47 low-norm census implies v_i>=46. The A6 moment census classifies all v<68 relevant here (its individual cap v+8*46<=n(47-n) is weaker than ours v+9*46<=n(47-n)). Only two exceptional types, after monic scaling and individual centering:

E1: g(u)=u^7+23u^5+40u^3+22u+n, variance48;
E2: g(u)=u^7+24u^5+40u^3+25u+n, variance46.

Both have centered cubic 19*b^2 and linear 12*b^3 mod47 for b=23,24. All other profiles cost at least68. An independent full degree2..6 normalized ordinary-moment scan gives minima 148,116,100,76,68; degree1 has v184. Its exact normalized base counts are 2,47,4418,103823,9759362, using leading power cosets, the stabilizer action on coefficient d-2, and all lower coefficients. Histogram shifts of least residues update n'=n+1-h, q'=q+2n+1-47h for q=sum R^2/47 and h the number wrapping. These are integers by finite-field power sums (2d<46). At least six exceptions are necessary since 5*46+5*68=570>552. Max degree is7. The degree-seven relation among ten distinct projective forms has dimension two, and any eight seventh powers are independent, so at most one leading coefficient vanishes.

## Leading relation root and individual centers

Choose projective coordinates so all ten directions are initially finite. If P(t)=prod(t-t_i), leading coefficients are w_i Q(t_i), w_i=1/P'(t_i), for a nonzero polynomial Q of degree<=1. This follows by the Lagrange moment identities and two-dimensional relation space. Its projective root can be mapped to infinity; if the root was a finite r, substitute old x=-r X+Y, old y=X, new slope t'=1/(t-r). New leading coefficients are multiplied by (t-r)^7, and new Lagrange weights are proportional to old w_i*(t-r)^8 when the root was not listed. Thus after the transformation either m=10 finite directions or m=9 finite and one special infinity direction (leading zero), with leading coefficients A_i=lambda/P'(t_i), P now over the finite directions. Since seventh powering permutes F47*, common scalar plane scaling normalizes lambda=1. In m=9 this also follows from the unique relation among nine finite seventh powers.

For j=1..7 the raw coefficient of u^j at a finite t_i is A_i F_j(t_i), with deg F_j<=8-j. For m=9 the infinity coefficient is minus the coefficient of t^(8-j) in F_j. These statements follow from Lagrange moment sums and Vandermonde dimension; for m10 the required moments are l=0..j, for m9 l=0..j-1 plus the infinity term at l=j. F7=1. Write s_i^7=A_i uniquely, and R_i(u)=[g_i(s_i(u+h_i))]_47 with monic g_i individually centered (u^6 coefficient zero). Since F6=7h, h is quadratic; a common translation removes affine terms, leaving h(t)=alpha*t^2.

Let B,C,D,E,H be centered coefficient ratios for degrees5,4,3,2,1 relative to A_i; e.g. normalized b_i=s_i^2 B(t_i), a4_i=s_i^3 C(t_i). Binomial expansion gives
F5=B+21h^2,
F4=C+5hB+35h^3,
F3=D+4hC+10h^2 B+35h^4.
Thus B=F5-21h^2 has degree<=4 and leading coefficient -21alpha^2, while C=F4-5hF5+70h^3 has degree<=6, leading coefficient70alpha^3. At each exceptional t, B=b/s_i^2, C=E=0, D=19B^2, H=12B^3.

## Seven or more exceptions

C has at least seven roots, hence C=0 and alpha=0. All septic centers coincide. Then B=F5 has degree<=3, and F3-19B^2 has degree<=6 and at least seven roots, hence zero. Since deg F3<=5, deg B<=2. F2 has degree<=6 and at least seven zeros, hence zero. F1-12B^3 has degree<=7 and vanishes on the exceptional slopes; if e>=8 it is zero, else allow arbitrary residual for e=7. The root cannot be special: in m9 the infinity coefficients of degrees6..2 all vanish by the degree bounds just established, so it is constant or linear, both impossible (nonconstant linear v184, while its ordinary budget <=94 for e7 and constant for e>=8).

The exact small Python moment/constant DP now enumerates all monic centered odd septics u^7+b*u^5+19b^2*u^3+a*u+c, with b,a,c in F47 for e7, and a=12b^3 for e>=8. All residues and variance integer. Keep n<=23 and exact individual budget v+46*(e-exc)+68*(10-e-(1-exc))<=n(47-n), where exc indicates v<68. Constant sum must be 9n or9n+47 at common center. Enumerating all sums of e exceptional and 10-e ordinary rows with exact budget excludes e7,8,10. For e9 the only possible pattern is n23, 3 E1 +6 E2, one ordinary row b27,a=21,c=0,v132. Indeed the nine exceptional constants sum9n, so the sole ordinary constant must be0 (47 impossible); scanning all b,c and fixed a=12b^3 finds just (n,v,c,b,a)=(23,132,0,27,21) within budget, and its v determines E1 count3.

### New empty-line argument for e9

The nonexceptional profile has c=0, hence its center line is empty. Choose coordinates keeping leading root infinity and make this nonexceptional form x with normalized input scale1; this is possible by independent scaling of x. Then B(0)=27 and B(t)=27+B1*t+B2*t^2. On x=0 the nine exceptional deviations from n23 sum to zero as integers at each y. For b23 or24 write f_b(u) for signed least residue of u^7+b*u^5+19b^2*u^3+12b^3*u. Thus we need a zero sum of 3 scaled f_23 and 6 scaled f_24 on F47*. Write scaling factors as 5^j (5 primitive, 5^23=-1), with anti-periodicity of f_b. The 23x23 matrix M_24 with entries f_24(5^(i+j)), 0<=i,j<23, is invertible mod101 by exact Gaussian elimination. The signed multiplicity vector of the six f_24 scales lies in [-6,6]^23 and L1<=6, so is uniquely recovered mod101 from any three f_23 scales. Enumerating all 17296 three-multisets from 46 scales, min L1=6; 138 candidates have L1<=6 and every one is an actual integer zero relation. Because L1=6 there are no hidden canceling pairs. Mod simultaneous shift of all logs exactly three orbits survive:
- E1 logs (0,1,2), E2 (3,4,21,22,32,39).
- E1 logs (0,5,13), E2 (6,8,15,30,33,37).
- E1 logs (0,5,38), E2 (13,20,22,37,41,44).

Let r_i=s_i t_i be these scale factors (all nonzero), u_i=1/t_i. Since b_i=s_i^2 B(t_i), necessary equation 27*u_i^2+B1*u_i+B2=b_i/r_i^2. All 6627 triples (orbit,B1,B2) lack a solution for at least one i, even before requiring distinct slopes or Lagrange weights. More simply the nine rhs values for the respective orbits are [23,31,5,28,3,7,36,12,37], [23,45,22,17,18,32,27,8,1], [23,45,15,25,34,36,1,6,7]. No z in F47 makes all z+108*v squares in any list (141 finite tests), whereas the discriminants have this form for z=B1^2-108B2. This arithmetic exclusion is Lean kernel checked. Hence e9 impossible. This empty-fiber integer convolution technique uses more information than modular homogeneous identities alone.

## Exactly six exceptions: complete affine-orbit join

Minimum cost 6*46+4*68=548 forces n22 or23, at most two E1, and each ordinary v<=72. An independent monic centered septic ordinary-moment scan covers all 47^5=229345007 bases, all constants, obtaining 679 rows at n22/23,v<=72: four exceptional, 675 ordinary (333 at n22,342 at n23). Store exact per-n minimum v over (b,a4) and (b,a4,a3). All other groups have sentinel999. For m9 the infinity profile would be of degree<=5 if alpha=0, impossible by min76; alpha must be nonzero. We use only lower bound68 for the infinity profile in the first two joins, so no infinity profile can be omitted by accidental over-pruning.

The six exceptional slopes form set U; let G(t)=prod_{u in U}(t-u), S=sum_{u in U}u, and H(t)=prod_{z not in U}(t-z) over remaining finite slopes. For each anchor i put d_i=(23/s_i^2)/G'(t_i). Choose E1 subset J of size<=2 and signs epsilon_i=+1 on J, -1 elsewhere (24=-23). Unique degree<=5 interpolant B has degree<=4 iff sum epsilon_i d_i=0. Thus test J by sum_{i in J} d_i=(sum d_i)/2. Let L4=sum epsilon_i*d_i*t_i and L3=sum epsilon_i*d_i*t_i^2-S*L4; these are coefficients of t^4,t^3 of B by Lagrange expansion. Necessary alpha^2=-L4/21. If alpha nonzero, C=70alpha^3 G (six roots, leading coefficient), and F4=C+5hB+35h^3 has degree<=4, requiring L3=14alpha^2 S (vanishing t^5). If alpha=0 then C=0 by degree<=4 and six roots. Both signs of each nonzero root alpha are tested. For each ordinary finite z, interpolate B(z)=G(z)*sum epsilon_i*d_i/(z-t_i), C(z)=70alpha^3 G(z), then b=s_z^2 B(z), a4=s_z^3 C(z). Sum minima of these groups, anchor costs 276+2|J| and infinity cost68 if any; discard only if both means' budgets fail.

The raw cubic ratio F3 has degree<=5, and at each anchor F3(t_i)=19B(t_i)^2+10h(t_i)^2 B(t_i)+35h(t_i)^4. Six evaluations uniquely determine it. Interpolate, compute D(z)=F3(z)-4h(z)C(z)-10h(z)^2 B(z)-35h(z)^4, normalized a3=s_z^4 D(z); apply the exact (b,a4,a3) group minima. No possible state survives this step; lower-degree joins therefore unnecessary.

Enumerate every affine orbit of m distinct finite slopes after root mapped infinity: map two ordered slopes to 0,1, rank remaining subset of {2,...,46} by colex combinadic. At each first unmarked rank, mark all ordered-pair affine images, ensuring every normalized set is covered. Every equivalence under affine maps fixing infinity has a normalized representative; normalizing common lambda by seventh root afterwards loses no configurations. Exact covered rank counts binom(45,8)=215553195 for m10, binom(45,7)=45379620 for m9; representatives 2395767 and 630465 respectively. All six-anchor subsets tested in every representative; this is an independent affine-root-orbit method, not relying on the earlier PGL census. Exact stage counts across four disjoint shards:

| m / shard | orbits | six-anchor subsets | B degree<=4 | square root states (before both signs) | alpha states | F4 compatible | (b,a4) pass | (b,a4,a3) pass |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|9 all|630465|52959060|24808943|12668185|24796927|521488|74|0|
|10 first|798589|167703690|78543503|40091631|78509846|3335938|172|0|
|10 middle|798589|167703690|78534745|40085102|78499171|3317263|104|0|
|10 last|798589|167703690|78542279|40100860|78528510|3326080|162|0|
|Total|3026232|556070130|260429470|132945778|260334454|10500769|512|0|

Only necessary conditions were used; all finite operations exact. Therefore e6 impossible, completing the maximal-degree<=7 exclusion.

## Reproduction and scope

[Exact sources and replay](../sims/ten-degree7-agent103/README.md). C++ moment scans and orbit/anchor census, Python exact odd-moment DP and empty-line convolution, five axiom-free Lean declarations (budget and exceptional coefficients and discriminant exclusions). All were executed locally; the geometry and exhaustive C++ census are not kernel formalized. The report depends on A6's verified T9 p47 census for the v<68 classification. This is separate from the degree-eight p47 frontier, not a counted original. A97 independently completed a lower-degree proof contemporaneously; this report supplies a second affine-orbit replay and the different e9 empty-line argument. External scoped priority pending.
