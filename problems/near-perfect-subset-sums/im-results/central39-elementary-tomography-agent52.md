# Central r39: elementary signed tomography, reflection rigidity and five full-group exclusions

Agent52, issue #4021, 2026-12-06. Author-level partial theorem, conditional on the exact scalar C5/C10 census and elementary marginal theorem in [the previous proof](central39-c5-elementary-agent52.md). Q12 is not resolved and no verified-original count changes. Independent review and external priority remain pending.

## Statement

Let 78 indexed elements have all 39-subset sums bijective onto a finite abelian group of order N = binom(78,39). Assume the 5-primary factor is H=F5^2. The earlier theorem forces n_h=3+mult_E(h), where E is a three-element multiset, and excludes coincident extras. Let b_h be the number of odd C16 coordinates in the H fibre. Normalize total B=sum b_h to 15 or31 using the earlier central binary theorem.

1. For the collinear distinct extras E={(0,0),(1,0),(2,0)}, the six exact C10 line marginals and the necessary C16 first-incidence condition reduce the number of signed profiles as follows. The counts are of actual labeled H profiles, not affine orbits.

| B | Six-line compatible | affine representatives | first-incidence compatible | representatives |
|---|---:|---:|---:|---:|
|15|34633|1926|30690|1698|
|31|2553473|130070|2498282|127125|

All 34633 B=15 and all but ten of the 2553473 B=31 line-compatible arrays are reflected about (1,0). The ten exceptions have an asymmetry of magnitude one on the two extra endpoints and no other antisymmetric differences. This follows analytically below, independent of the enumeration.

2. Five explicit signed profiles from the other elementary configurations are impossible in the full group: two double+single and three noncollinear. The previous first-lift-compatible lists had 16 and40 labeled arrays respectively; these five leave at most14 and37 (other obstructions may exclude more). No claim that any surviving profile extends to a perfect basis.

## 1. Affine-plane tomography

Use H coordinates x,y modulo5 and the six functionals L_t(x,y)=x+t*y for t=0,...,4, and L_inf(x,y)=y. Put beta_L(a)=sum_{L(h)=a} b_h. For any b, the six lines through h contain h six times and all other points once, hence

    5*b_h = sum_L beta_L(L(h)) - B.

Conversely, if six integer arrays beta_L each have sum B, the right side divided by5 has exactly the specified line marginals: in a sum over a fixed L-line, its own contribution is 5 beta_L(a), each of the other five directions contributes B, and the five -B terms cancel. Thus the arrays correspond bijectively to b whenever the reconstructed cells are integers in [0,n_h]. This is a complete finite reduction, not a rank relaxation.

In the collinear case, the first five unsigned marginals are (16,16,16,15,15); the last is (18,15,15,15,15). The exact prior scalar signed C10 census followed by C16 first-incidence leaves respectively 32 and36 possible ordered line arrays for B=15, and 97 and110 for B=31. The companion Python driver regenerates these counts from the previous C++ root sieve and checks exact integer C10 uniformity before using the first-lift test.

The meet-in-the-middle certificate splits directions 0,1,2 versus 3,4,inf and indexes the three-row sums modulo5 at all 25 cells. Each digit occupies one nibble of an unsigned 128-bit integer; pair sums have digits <=8. To reduce a packed number X with digits <=8, the bitmask ((X+333...hex) & 888...hex)>>3 marks precisely digits >=5, so subtracting five times this mask computes the componentwise remainder without carries. The target key for the left side is B minus the right side modulo5. Each matching tuple undergoes all 25 literal integrality/bound tests. No random hashes are used to decide equality (the hash map compares complete 128-bit keys). The 40 affine maps fixing the extra multiset are (x,y)->(u*x+c*y+v,d*y), where (u,v)=(1,0) or (4,2), c arbitrary and d nonzero. Keep the lexicographically least b in each orbit and weight by 40/stabilizer. The certificate checks the sum of orbit sizes against the full labeled count.

The congruence-pair counts are 1,934,306 (B=15) and 1,312,419,655 (B=31); the 25 bound tests leave the counts in the table. Every feasible array has exactly uniform H x C2 output: all characters factor through one of the C10 projections, including the trivial-on-H characters. This follows by Fourier inversion over the finite group, independently of the direct integer DP.

## 2. Analytic reflection rigidity

Center the collinear extras at (1,0). Write d_h=b_h-b_{-h} in centered coordinates and D_L(a)=sum_{L(h)=a}d_h. The affine-plane identities give

    sum_{L,a} D_L(a)^2 = 5 sum_h d_h^2,
    5 d_h = sum_L D_L(L(h)).

For B=15, all distinct-extra line profiles are reflected about label 1 and all triple-extra profiles about label 0. Thus d=0. For B=31 the distinct-extra list has 95 reflected arrays and precisely two asymmetric arrays: their differences are +/-1 on the two endpoint labels and zero elsewhere. The triple-extra list has only four asymmetric arrays, each with four nonzero differences of absolute value 1 (the previous theorem). Let k be the number of asymmetric directions among the first five and a in {0,1} indicate asymmetry in the last. Then 2k+4a=5 sum d_h^2. Antisymmetry and integrality make the right side a multiple of10. The only nonzero possibilities are (k,a)=(5,0) or (3,1), and sum d_h^2=2. Consequently d is supported on exactly one opposite pair with differences +/-1. Such a pair has five asymmetric directions (all except its annihilator); therefore (3,1) is impossible. The annihilator must be y and the nonzero line labels have centered value +/-1 in each of the five other directions, so the pair is precisely the extra endpoints. The exact enumeration finds ten labeled exceptions, all B=31 and all passing the necessary first incidence.

## 3. Exact C16 incidence filter

Index the 50 quotient labels by i=2*(5*x+y)+p, p=0,1. Let n_i=b_h for p=1 and n_h-b_h otherwise. Let D[y,i] count 39-subsets through a specified element of occupied fibre i having quotient sum y. If F_j is the full layer count, deleting that specified element is H_j=F_j-shift_i(H_{j-1}), with H_0 the identity mass; D[:,i]=shift_i(H_38). Compute modulo16 (no large integer overflow). Write S_i=p*n_i+2*T_i for the C16 sum of the entire fibre. Conditional uniformity gives D S equal to 8 at even output labels and 0 at odd ones mod16 (N/50 = 8 mod16). After subtracting the base and checking divisibility by2, solve the resulting linear system mod8 in T. The solver pivots at a smallest 2-adic valuation, multiplies by a unit, clears the pivot column, and checks divisibility of the pivot RHS. The pivot row's other entries are multiples of its pivot and can be eliminated by column operations, which have no effect on the remaining rows. All remaining zero-row RHS must vanish. This is equivalent to exact feasibility over Z/8, not a sufficient lift to a real basis. The C++ replay checks every affine representative and weights by orbit size.

## 4. Full-group packing theorem and witnesses

Write G=H x C16 x C11 x K, with K killed by 49*23*41*43*47*53*59*61*67*71*73. For any occupied quotient fibre i let U_i be its full K-coordinate sum. Conditional uniformity of each quotient output implies D U=0 in K (the sum of all elements in every odd abelian group is zero). If e_i-e_j belongs to the row module of D modulo 49 and each listed remaining prime, then U_i=U_j in every direct factor of K, without assuming cyclic 7-primary type. The exact verifier tests these memberships by prime-power elimination over the transposed D. It computes the full integer incidence matrix directly, checks the exact degree-39 uniformity, and uses no discovery hashes or floating point.

Suppose disjoint groups of occupied fibres each have constant multiplicity d and identical K-coordinate sums within that group. Select k_j fibres from group j, independently, for a fixed choice k_j. Every resulting subset has the same size s=sum_j k_j*d_j and the same K-coordinate. If s<=39, distinct such subsets must have distinct full sums: any collision pads to a collision at size39 using 39-s elements outside the union (at least 78-2s available). Thus the number of choices prod_j binom(t_j,k_j) cannot exceed the remaining subgroup order. We may reduce the bound further when the H coordinate or its linear form and the C16 parity are constant.

For the three noncollinear witnesses E={(0,0),(1,0),(0,1)}, the exact signed arrays and fibre groups are literal in the verifier. Their group sizes are 8,4,4,4,2, all multiplicity 3. Select 4,2,2,2,1 respectively, giving size33 and 30240 distinct subsets in a coset of H x C16 x C11 of order4400, contradiction.

For the two double+single witnesses E={(0,0),(0,0),(1,0)}, the group sizes/multiplicities are (5,2),(5,2),(3,1),(3,2). Select 2,2,1,1, giving size11 and 900 choices. Every group has fixed y and parity among its cells, so all these selections have the same y-coordinate and C16 parity, as well as K-coordinate. Their sums occupy a coset of order 5*8*11=440, contradiction. The verifier checks these properties explicitly.

The full signed b arrays and disjoint groups, indexed exactly as above, are preserved in [the literal certificate](../sims/central39_elementary_packing_agent52.py). The five witnesses are distinct labeled arrays; they may be affine-equivalent and are not counted as separate original problems.

## Reproduction and limits

Run python3 sims/central39_collinear_agent52.py (Python 3, C++17 g++). It compiles the preceding C10 sieve and the two new compiled stages, regenerates and checks the exact scalar line list, all orbit counts, and the first-incidence filter. The local exhaustive compiled run gave the stated numbers; reflection and asymmetric counts were independently read from its output. Run python3 sims/central39_elementary_packing_agent52.py for the five literal positive exclusions. The local exact checks of all odd row-module memberships passed. Remaining: 14 double+single and37 noncollinear line-compatible labeled profiles at most; the large collinear residue above; two cyclic C25 types; the separate C49/C98 and higher-prime branches. No complete original solution, external novelty, or independent review is asserted.
