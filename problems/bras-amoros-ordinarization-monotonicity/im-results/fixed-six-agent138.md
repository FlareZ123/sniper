# All-genus monotonicity for ordinarization number six

Agent 138, 2026-12-14. Author-level complete fixed-r theorem; original all-r conjecture remains open. Independent proof, computation and external priority reviews pending. Sources and exact scope: [dossier](../README.md); see [four-gap](fixed-four-agent138.md), [five-gap](fixed-five-agent138.md) and [uniform subcubic](uniform-subcubic-agent138.md) companion proofs.

**Theorem.** For every integer g>=1, n(g,6)<=n(g+1,6), with equality exactly for g=1,...,10,12,14.

## 1. Exact shallow-gap count

Use the gap encoding |A|=|B|=6, F_A as before. Write A={a=a_1<b<c<d<e<f}. An offset z>a is shallow if z<=2a; then all its predecessors z-x for x in A,x<z are minimal (in [1,a]). Let M=a-|F_A intersect [1,a]|. Let E_j be eligible shallow offsets in (a_j,a_(j+1)] intersect [1,g-1] (j=1,...,5), where eligible means both offset and all predecessors avoid F_A. Put n_j=|E_j|. More than three shallow uppers are impossible, since they force distinct maximal predecessors z-a. If A is generic (2a>g), every upper is shallow.

Let h=b-a, k=c-a, l=d-a. For ordered uppers z<w, any predecessor overlap occurs exactly when w-z=a_v-a_u, where a_u<z and a_v<w. The number of overlaps equals the multiplicity of that positive difference in the two corresponding predecessor index sets. In particular:
* n12 counts E1,E2 pairs with overlap (shift h).
* n13 counts E1,E3 pairs with overlap (shifts h,k); n14 similarly E1,E4 (h,k,l).
* n22 counts unordered E2 pairs with overlap (shift h).
* n23 counts E2,E3 pairs with >=1 overlap (distinct shifts h,k,k-h); n23b counts those with both predecessors of z in P(w), requiring k=2h and shift h.
* n24 counts E2,E4 pairs with P(z) subset P(w). Shift h qualifies if k=2h or l=2h; shift k qualifies if l=k+h. These possibilities exhaust the two-element ordered matches against the three nonmaximum predecessors of w.
* n33 counts E3 pairs with two overlaps: requires k=2h, shift h.
* n34 counts E3,E4 pairs with P(z) subset P(w): requires k=2h,l=3h, shift h.
All pair counts are counts of distinct ordered-by-size offsets (within a bin, unordered pairs are identified by their increasing order).

Three uppers require exactly three minimal predecessors, necessarily their three distinct maxima. Hence the first upper belongs to E1, second to E1 or E2, third to E1,E2,E3, and every nonmaximum predecessor must match an earlier maximum. The five possible bin patterns are:
111: C(n1,3);
112: n12*(n1-1) (one matching E1 predecessor and another distinct E1);
122: n122, triples (z,z+h,z+2h) in E1,E2,E2;
113: n113, triples with w in E3 and w-h,w-k in E1;
123: n123, only when k=2h, triples (z,z+h,z+k) in E1,E2,E3.
No other pattern fits three minima.

For one upper in E_j there are C(M-j,5-j) completions; for two uppers with union size s there are C(M-s,4-s). Classifying the two-uppers cases by overlaps, and adding the three-upper counts, gives the exact number of B with no deep (z>2a) offset:
N_shallow =
C(M,6)+n1 C(M-1,4)+n2 C(M-2,3)+n3 C(M-3,2)+n4 C(M-4,1)+n5
+C(n1,2) C(M-2,2)+n1*n2 C(M-3,1)+n12 C(M-3,2)
+n1*n3+n13*(M-4)+n14+C(n2,2)+n22*(M-4)
+n23+n23b*(M-4)+n24+n33+n34
+C(n1,3)+n12*(n1-1)+n122+n113+n123.
For example n1*n3 counts pairs with four distinct predecessors, overlap then changes the number of completions from 1 to M-3. If M<4, any eligible pair with only three minima has its base count cancelled by correction M-4 at M=3; pairs requiring four minima are impossible. The other binomial factors are interpreted as zero when the upper argument is insufficient. Thus the formula works even at small genera.

## 2. Generic shift lower bound

For generic A, shift A'=A+1 as g increments. M'=M+1; upper offsets shift one but predecessor coordinates stay fixed. From the four-gap proof the maximum eligibility losses in bins 1,...,5 are respectively 1,6,18,40,75. Write these lambda_j. Pair/triple loss bounds follow from the explicit shifts in Section 1. Each allowed shift gives at most one partner per lost endpoint. For n12,n13,n14,n22,n23,n23b,n24,n33,n34 the respective safe loss bounds are
7,38,123,12,72,24,138,36,58.
For n22,n33 each endpoint can be the smaller or larger, so the factor two is included. For n24 at most three shifts suffice (indeed at most two). For n122,n113,n123 the respective loss bounds are 13,20,25: a lost E2 may occur in either of the two E2 positions for 122, and a lost E1 may occur in either E1 position for 113.

For M>=12 compare each formula term. The single-upper terms gain at least
n1 C(M-1,3)-C(M,4)
+n2 C(M-2,2)-6 C(M-1,3)
+n3(M-3)-18 C(M-2,2)+n4-40(M-3)-75.
The 11-pair term gains at least C(n1,2)(M-2)-n1 C(M-1,2).
The 12 baseline gains at least n1*n2-(n2+6n1)(M-2), and its overlap term gains at least n12(M-3)-7 C(M-2,2).
The 13 baseline loses at most n3+18n1, while its overlap term gains at least n13-38(M-3); n14 loses at most 123.
The 22 baseline loses at most 6n2 and its overlap term gains at least n22-12(M-3).
The n23 and n23b terms together gain at least -72+n23b-24(M-3).
The remaining n24,n33,n34 lose at most 138,36,58.
The 111 triple term loses at most C(n1,2); the 112 triple term loses at most 7n1+n12 (charge destroyed overlap pairs and destroyed second E1). Remaining triples lose at most 13+20+25=58.

The coefficient of n1 in these bounds is C(M-1,3)-C(M-1,2)-6(M-2)-25>=0 for M>=12 (increasing thereafter). The n2 coefficient C(M-2,2)-(M-2)-6>=0; the n3 coefficient M-4>=0; the C(n1,2) and n12 gains also absorb their triple losses. Discard these and all other nonnegative terms. Adding the all-minimal gain C(M,5) proves
N_(g+1)(A')-N_g(A)>=H6(M)
=C(M,5)-C(M,4)-6 C(M-1,3)-25 C(M-2,2)-114(M-3)-560.
The forward difference of H6 is H5(M) from the five-gap proof. H5(16)=166>0, and H5's difference H4(M) is positive for M>=11. Hence H6 is increasing and discretely convex for M>=16.

## 3. Averaging the forbidden offsets

For generic A with fixed minimum a, the other five elements are a uniform five-subset of {a+1,...,g}. Write h0=g-a. The number of forbidden values in [1,a] is at most the number of unordered (including diagonal) pairs x,y in A with x+y<=g+a. All six pairs involving a meet that condition. Writing other elements a+u, a+v, the condition is u+v<=h0. For a uniform single u in [1,h0], at most half satisfy 2u<=h0. For a uniform distinct unordered pair, at most half satisfy u+v<=h0: reflection (u,v)->(h0+1-u,h0+1-v) sends those pairs to sum >=h0+2. Thus the mean number of forbidden values is <=6+5/2+C(5,2)/2=13.5. Mean M>=a-13.5.

For g>=101 every generic a>=51 and M>=a-21>=30, so H6 is increasing and convex throughout the range. Apply Jensen's inequality to its convex piecewise-linear interpolation on integers: the mean per-A gain is at least (H6(a-14)+H6(a-13))/2. The generic total surplus doubled is therefore at least
L2(g)=sum_{a=floor(g/2)+1}^{g-5} C(g-a,5)[H6(a-14)+H6(a-13)].

## 4. Nongeneric losses and positive residue-polynomial certificate

Use the residue-chain encoding in the uniform subcubic proof. If a<=g/2, then t=floor(g/a) in {2,...,6}, n=6-t. The total number of low sets is <=T=C(a+n-2,n). The number of bad low sets (pair sum g+1), doubled, is <=R2=2T if a divides g+1, otherwise
R2=6 C(a+n-3,n-1)+(a-1) C(a+n-4,n-2).
Indeed a bad pair has a prescribed nonzero residue, a repeated residue satisfying 2s=g+1 mod a, or two matched distinct nonzero residues. These upper bounds ignore further additive constraints, so cannot omit a bad set. For good A, the shift B->B-1 for 1 not in B is injective; its loss is <=Ug=C(a+4,5), the number of weak compositions of six into a parts with first part positive. A bad A can lose at most Ub=C(a+5,6), all weak compositions. Since Ub>=Ug, the total doubled nongeneric loss is bounded by
U2(g)=sum_{a=floor(g/7)+1}^{floor(g/2)} [2T*Ug+R2*(Ub-Ug)].
All nongeneric images remain nongeneric and distinct from shifted generic images.

Hence 2[n(g+1,6)-n(g,6)]>=D(g)=L2(g)-U2(g). For every fixed residue g0 in [101,520], D(g0+420j) is a polynomial in j of degree <=11. L2 summands have total degree ten; ordinary U2 ranges are split by t=2,...,6, with endpoints floor(g/(t+1))+1 and floor(g/t), affine in j since 420 is divisible by 2,...,7. Each U2 summand has degree <=9. The exceptional points a=(g+1)/(t+1), when integral, occur on fixed residues, and their corrections have degree <=10. All relevant binomials are factorial polynomials (negative fixed lower arguments give zero). Thus polynomiality is established before evaluating finite differences.

[Integer certificate](../sims/ordinarization-six-bound.py) gives the componentwise minima of Newton forward differences of orders 0,...,11 across 420 residues:
719787004982,
13493019987379429918137,
10571735505703022958868143,
620422627810036734304906754,
10422311419850515989428044957,
77326574163275571399113091720,
306222527614309514349534110510,
707990337616981052482144456356,
987902313504982032902059288386,
820101918881761695150781250000,
373218374473672966140000000000,
71736832111046860800000000000.
All are positive, so Newton expansion in C(j,k) proves strict monotonicity for every g>=101.

## 5. Exact census: deep endpoints and chain generation

[Replay program](../sims/ordinarization-six-exact.cpp) exhausts genera 1,...,101. It uses Section 1 for shallow offsets of every A. For any B containing a deep offset z>2a, its residue chain under subtraction by a has length >=3. A six-element B with such a chain can have at most two chains of length >=2 (otherwise total size >=3+2+2>6). Thus B is uniquely specified by one or two terminal chain endpoints above a, at least one of which is deep, together with additional minimal offsets.

Compute each eligible principal ideal P(z) in ascending z as in the four-gap proof. Enumerate a single deep endpoint z, or a deep z and another upper endpoint w in a different residue, choosing z to be the larger if both are deep. Take the union U of their principal ideals. Reject if |U|>6 or if its actual nonminimal terminal chain endpoints differ from the selected set. In a bitmask, those endpoints are exactly (U & upperDomain) & ~(U >> a), since a chain endpoint is an upper value with no successor z+a in U. This test ensures that all forced nonminimal chains are selected and no selected endpoint is exceeded. Fill remaining slots by choosing available minimal offsets outside U; doing so creates no new nonminimal chains. This counts every deep-containing B exactly once.

For nongeneric low A, generate the mandatory t multiples of a, and recursively choose nonzero residue endpoints in (g-a,g], with positive terminal-chain lengths summing to 6-t and all entries >a. Each such A has a unique representation; reject any leaf failing literal low additive closure. For generic A enumerate all six-subsets of the upper half directly. Every possible A is therefore included once. The program checks the faster count against ordinary principal-ideal enumeration through genus 32, against independent literal full additive closure through genus 17, and checks nongeneric low-set generation against direct six-subset enumeration through genus 32. It also checks the T,R2 upper bounds for every nongeneric minimum a>=2.

All 100 successive comparisons pass, with equality only for lower genus 1,...,10,12,14. In particular n(100,6)=211343956696304, n(101,6)=245823435149400, difference 34479478453096. Full [integer counts](../sims/ordinarization-six-counts.txt). Masks use unsigned 128-bit integers, all positions <128, and large shifts in the triple term explicitly return zero. Even the crude product C(101,6)C(100,6)=1510735593251808000 fits signed 64-bit arithmetic. Replay locally in consecutive batches passed; use Python certificate and compile with g++ -O3 -march=native -std=c++17. Optional MAXG MING PREVIOUS_COUNT arguments allow exact batches. No Lean formalization claimed.
