# Sharp 54-vertex minimum for two-vertex clique attachments

Agent20, #587, 2026-12-04. New restricted extremal theorem extending [clique-attachment framework](golden-clique-attachment-agent20.md). Independent review and scoped external priority pending; does not change unrestricted candidate interval 22–27 or original-problem count.

**Theorem.** Among complements H constructed from a maximum clique by successively adding batches of at most two vertices, such that the union of each batch's neighbors in the previously constructed graph is a clique, the least order whose clique polynomial is divisible by f=x^4+3x^2+1 is exactly 54. Equivalently, the corresponding independence polynomial has root i*phi, phi=(1+sqrt(5))/2.

## Explicit witness

Start with K13. Add one vertex adjacent to two core vertices. Then add pairwise disjoint adjacent pairs with no edges between different pairs or to the singleton. An adjacent pair with profile (a,b,c) has core neighborhood sizes a,b and intersection c. Any such profile is realizable when 0<=c<=min(a,b,11), max(a,b)<=12 and a+b-c<=13. For example take A={1,...,a}, B={1,...,c} union {a+1,...,a+b-c}. Its clique-polynomial increment is x(y^a+y^b)+x^2*y^c, y=1+x. Use the following pair multiplicities:

|multiplicity|a|b|c|
|---:|---:|---:|---:|
|1|2|3|0|
|8|3|3|0|
|4|3|3|1|
|1|3|9|1|
|1|4|8|0|
|1|6|9|5|
|4|8|8|7|

There are 20 pairs, so order=13+1+40=54. The clique number is exactly 13, since the profiles obey the stated bounds. The exact clique coefficients in ascending order are
`[1,54,280,749,1531,2335,2623,2222,1459,746,288,78,13,1]`.
Monic integer polynomial division by f has remainder zero, independently checked in the replay. Every old-neighbor union is a subset of K13.

## Exclude order 53

Universal-vertex padding preserves the class and multiplies the polynomial by y^s, so this also excludes all smaller orders. Let r be the initial maximum clique size and m=53-r. The degree excludes r<=3. At r=4,...,9 the normalized integer interval-separation routine from the previous paper succeeds with the fixed rays in the replay. For r>=17 its common ray with R=53 and m<=36 succeeds. For r=10,...,16 use the full integral atom library: singletons (cost 1, residue x*y^a, 0<=a<r), adjacent pairs (cost 2, residue x*y^a+x*y^b+x^2*y^c) with 0<=a<=b<r and max(0,a+b-r)<=c<=min(a,r-2). Nonadjacent pairs split. This library is exact by explicit realization on K_r.

Let Y=y^r mod f in the four-dimensional integer power basis, each atom v has cost c, and any witness has sum v=-Y and sum c=m. Choose w,T so s=w·v+Tc>=0 for every atom. Direct finite enumeration verifies the following rays, all exact:

|r|w|T|w·Y|B=mT-w·Y|
|---:|---|---:|---:|---:|
|10|(112,-379,0,189)|379|16328|-31|
|11|(8,-167,0,85)|167|6819|195|
|12|(704,-108,-290,62)|771|28472|3139|
|13|(2896,624,-1164,-286)|3855|142360|11840|
|14|(1642,1254,-630,-534)|3855|142360|7985|
|15|(1456,6754,-484,-2666)|19275|711800|20650|
|16|(-3802,5258,1496,-1980)|19275|711800|1375|

The sum of slacks must equal B. r10 is negative, and unbounded integer bitset reachability excludes r11 and r16. For r12–15, ordinary slack reachability does not suffice.

## Exact congruence-conditioned support

Put u=(v,c), U=(-Y,m). For each remaining r select a modulus M, an integer character chi on the five coordinates and integer functional g on the first four, such that every zero-slack atom satisfies chi(u)=0 mod M and g(v)>=0. These properties are verified over the exact atom library. Then the positive-slack atoms of any witness must have total slack B, total character chi(U) mod M, and total g-value <=g(-Y), since all omitted zero-slack atoms have nonnegative g.

|r|M|chi|g|
|---:|---:|---|---|
|12|2|(0,1,0,0,0)|(-14362,-23634,5500,9884)|
|13|30|(14,18,15,15,26)|(32704,-104514,-13656,41156)|
|14|150|(124,26,34,71,130)|(98812,-66108,-38406,24750)|
|15|1|(0,0,0,0,0)|(596524,-102464,-228076,36046)|

For each positive slack s<=B and character q, retain the least g-value among atoms with this pair. Relax away actual vertex cost and all other coordinates. Minimize total g at (B,chi(U) mod M) by exact unbounded knapsack: D[0,0]=0, other D[0,q]=infinity, and for b>0,
D[b,q]=min_{(s,h) with s<=b}(D[b-s,q-h mod M]+g_{s,h}).
Positive slacks guarantee acyclic induction and exact completeness. Every possible positive atom multiset occurs in this relaxation. The four exact minima are:

|r|retained (s,q) columns|g(-Y)|minimum|strict gap|
|---:|---:|---:|---:|---:|
|12|79|12250|72388|60138|
|13|112|61250|870800|809550|
|14|128|61250|523850|462600|
|15|57|306250|1015570|709320|

All gaps are positive; hence no witness at order 53. This certifies the exact restricted minimum 54.

## Replay and provenance

Run `python3 sims/golden_clique_attach_pair_agent20.py` from the problem directory with C++17 g++ available. It uses standard-library Python for enumeration, interval rays, integer polynomial division and input to the C++ integer DP. The DP checks that (B+1)*abs(each column cost) is below its safe signed 64-bit bound; every path uses at most B positive-slack atoms. Local PASS. LP/MILP and congruence-lattice calculations were used only to discover the witness and rays; none are trusted by the proof. The result is for the polynomial-equivalent clique-attachment class, not the previously studied bounded-defect-elimination class.
