# All-genus monotonicity for ordinarization number five

Agent 138, 2026-12-14. Author-level complete fixed-r theorem; original all-r conjecture remains open. Independent proof, computation and external priority reviews pending. Sources and exact scope: [dossier](../README.md); the [four-gap theorem](fixed-four-agent138.md) supplies the gap encoding and shift method.

**Theorem.** For every integer g>=1, n(g,5)<=n(g+1,5), with equality exactly for g=1,...,8,10,12.

## 1. Generic exact count

Use the exact gap encoding of the four-gap proof with |A|=|B|=5. Write A={a<b<c<d<e} and F_A for the forbidden positive offsets x+y-g. B is an order ideal under z -> z-x whenever x in A and z>x, avoiding F_A. For generic A (2a>g), each upper z>a has all its predecessors in [1,a]. Let M=a-|F_A intersect [1,a]|>=a-15. An upper offset z in I_j=(a_j,a_(j+1)] intersect [1,g-1] (j=1,...,4) is eligible if both z and all j predecessors avoid F_A. Let E_j be this set, n_j=|E_j|. No offset z>a_5 can occur in B. Three upper offsets force at least three distinct minimal offsets, so at most two uppers occur.

Write n12 for pairs (z,w) in E1 x E2 with overlapping predecessor sets; n13 for E1 x E3 overlap; n22 for unordered distinct E2 pairs with overlap; n23 for E2 x E3 pairs with P(z) subset P(w). Explicitly,
- n12 counts w=z+b-a.
- n13 counts w=z+b-a or z+c-a; disjoint alternatives.
- n22 counts w>z, w=z+b-a.
- n23 is zero unless b-a=c-b, in which case counts w=z+b-a.

These follow by comparing the ordered predecessor sets z-a_1,...,z-a_j; the largest predecessor w-a of the later upper is strictly larger than all predecessors of z. All remaining overlapping configurations are impossible for two uppers, since at most three minimal predecessors may occur. The exact count is
N_g(A)=C(M,5)+n1 C(M-1,3)+n2 C(M-2,2)+n3 C(M-3,1)+n4
+C(n1,2) C(M-2,1)+n1*n2+n12*(M-3)+n13+n22+n23.
The n1*n2 base counts one completion per pair with three distinct predecessors; overlap instead has M-2 completions, hence correction M-3. If M<3, the same combined term is valid (nonoverlapping eligible pairs then impossible; at M=2 the overlap terms cancel). The other binomial factors are interpreted as zero when the upper argument is insufficient.

## 2. Generic shift lower bound

Shift A'=A+1 as g increments. M'=M+1; upper offsets shift one but all predecessor coordinates stay fixed. As in the four-gap proof, at most j*C(j+1,2) eligible offsets in bin j are lost: only forbidden sums of the first j entries can hit a predecessor. Thus losses in n1,...,n4 are at most 1,6,18,40 respectively. For pair counts, the explicit shift equations imply respective losses at most 7,38,12,24: n12 has at most one partner per lost endpoint, n13 has at most two, n22 at most two, n23 at most one.

For M>=7, compare terms in the exact formula. All-minimal gain C(M,4). The single-upper terms gain at least
n1 C(M-1,2)-C(M,3) + n2(M-2)-6 C(M-1,2) + n3-18(M-2)-40.
The C(n1,2) term changes by at least C(n1,2)-n1(M-1); n1*n2 changes by at least -n2-6n1; the n12 term changes by at least n12-7(M-2). The remaining n13+n22+n23 lose at most 38+12+24. Collect n1 terms: coefficient C(M-1,2)-(M-1)-6>=0 for M>=7. Collect n2: coefficient M-3>=0; discard the other nonnegative terms. This proves
N_(g+1)(A')-N_g(A)>=H5(M)=C(M,4)-C(M,3)-6 C(M-1,2)-25(M-2)-114.
Its forward difference C(M,3)-C(M,2)-6(M-1)-25 is nonnegative for M>=11 (and increasing thereafter). For g>=99, M>=a-15>=35. The generic total surplus is at least
L5(g)=sum_{a=floor(g/2)+1}^{g-4} C(g-a,4) H5(a-15).

## 3. Exact classification of nongeneric low sets

Now 2a<=g and a>g/6. Let T(g,a) count all low-closed A of size five with minimum a; R count those containing a pair summing to g+1 (including doubles). The following formulas hold for g>=51, in particular throughout the infinite certificate. Put k=g-a-floor(g/2), h=g mod 2.

Case I: 2a<=g<3a. Mandatory elements a,2a. Each extra t<=g-a forces t+a>g-a; since g<3a there is room for at most one such length-two chain (three extras). If no chain, choose three of the a-1 high nonmultiples in (g-a,g]. If a<t<=floor(g/2), the third extra must be 2t, distinct from a,2a,t,t+a and high because 2t>2a>g-a; all other sums involving extras exceed g. If g/2<t<=g-a, choose any high nonmultiple u distinct from t+a (a-2 possibilities). Conversely all these sets are closed. Hence
T=C(a-1,3)+k(a-2)+floor(g/2)-a.
If 3a=g+1 every set is bad. Otherwise a bad no-chain set contains g+1-a, giving C(a-2,2) choices. A chain with t<=g/2 cannot be bad: the only additional potentially small sums besides a+a and a+t are 2t, all <=g; t+2a and 3t are >=3a+1>g+1. A chain with t>g/2 is bad iff u=g+1-a or 2t=g+1. The first is a unique allowed u for every such t (cannot be t+a since t+2a>g+1); the second occurs only when g odd and contributes a-2 choices, of which one is already counted. Thus otherwise R=C(a-2,2)+k+h(a-3).

Case II: 3a<=g<4a. Mandatory a,2a,3a. Two high extras give C(a-1,2). Otherwise a chain t,t+a requires t>g-2a (else t+2a would be forced). If 2t<=g, closure forces 2t=3a, as 2t cannot equal a,2a,t,t+a. This exceptional chain exists exactly for even a and 7a>2g. If t>g/2, choose t<=g-a excluding 2a, giving k-1 choices; t>g-2a is automatic. All listed possibilities are closed. Therefore
T=C(a-1,2)+k-1+1{a even,7a>2g}.
If 4a=g+1 all are bad. Otherwise high extras must include g+1-a (a-2 choices); regular chains are bad exactly when 2t=g+1 (h choices); exceptional chain is bad exactly when t+2a=g+1, i.e. 7a=2g+2. Indeed the remaining pair sums are either already <=g or at least g+2; here 2a>g/2 and 5a>5g/4>g+1. Thus
R=a-2+h+1{a even,7a=2g+2}
outside the all-bad exception.

Case III: 4a<=g<5a. Four mandatory multiples a,...,4a, one high extra in (g-a,g] distinct from 4a. T=a-1; R=T if 5a=g+1, else 1 (the extra g+1-a).

Case IV: 5a<=g<6a. Unique set a,...,5a; T=1 and R=1{6a=g+1}.

These cases are disjoint and exhaustive: each low extra forces its +a successor, and the chains consume the available nonmultiple positions. The exact finite replay also checks the T,R formulas for all nongeneric minima at genera 51,...,99 and compares the case generation against literal enumeration of all five-element low sets through genus 35.

## 4. Nongeneric losses and positive residue-polynomial certificate

For a good low set (no pair sum g+1), the four-gap proof's injection B→B-1 for 1 not in B works unchanged. Lost B containing 1 are bounded by C(a-1,4) if all minimal, C(g-3,3) for z=a+1, and (g-a-2)C(g-4,2) for the other possible upper z (1,z,z-a distinct). For bad A, bound its full count by C(a,5)+(g-1-a)C(g-3,3), by choosing an upper and its forced predecessor. Set
Ug=C(a-1,4)+C(g-3,3)+(g-a-2)C(g-4,2),
Ub=C(a,5)+(g-1-a)C(g-3,3),
U5(g)=sum_{a=floor(g/6)+1}^{floor(g/2)} [(T-R)Ug+R Ub].
The good nongeneric images are disjoint from generic shifted images. Hence n(g+1,5)-n(g,5)>=D5(g)=L5(g)-U5(g).

For each fixed g0 in [99,518], D5(g0+420j) is a polynomial in j of degree <=9. The ordinary summation ranges have endpoints affine in j and summands total degree <=8. The only parity-restricted subrange is the exceptional Case II chain: 2g/7<a<=g/3, a even. Its lower and upper endpoints advance by 120 and 140, both even, when g advances by 420, so summation over even a also gives a polynomial. The single-point bad exceptions for ka=g+1 (k=3,4,5,6) and 7a=2g+2 occur on fixed residues, and any parity restriction there is either constant or irrelevant (4a=g+1 lies outside the exceptional chain range for g>=99). Thus polynomiality is established for every j>=0, not inferred from a finite fit.

[Exact certificate](../sims/ordinarization-five-bound.py) evaluates forward differences of D5(g0+420j), j=0,...,9. The minima of differences orders 0,...,9 across the 420 residues are all positive:
22740691018,
2851304805904813032,
667990240383005340130,
17663014208308171382245,
152926053651868525923085,
608452200368260646368576,
1272882066260284811187500,
1451010338184960770000000,
853987912215116000000000,
203335691924736000000000.
Newton expansion in C(j,k) proves D5(g)>0 for every g>=99. The values were evaluated independently in Python and JavaScript BigInt.

## 5. Exact finite census

[Replay program](../sims/ordinarization-five-exact.cpp) exhausts genera 1,...,99. For generic A it counts directly from Section 1 using 128-bit masks for eligible offsets. Overlap counts are intersections of masks with shifted masks. For nongeneric A it generates exactly the closed low sets of Section 3 and uses principal ideals as in the four-gap proof; up to four upper offsets can occur, since any upper has a minimal predecessor. The recursive enumeration adds uppers in increasing order and rejects a union whose upper part contains an unselected upper: all extra predecessors of the current z are smaller than z, and so could not be selected later. This does not omit any ideal. The remaining minimal offsets are chosen by a binomial coefficient. No bit position exceeds 127, and the genus 99 naive product C(99,5)C(98,5) is <2^63. The program checks literal additive closure for every low set through genus 16, generic exact formula against general ideal DP through 30, and complete low-set generation against direct five-subset tests through 35.

Local exact replay in consecutive batches passed all 98 comparisons. Equality only at lower genus 1,...,8,10,12. In particular n(98,5)=4487662046301, n(99,5)=5099952884056; the difference is 612290837755. [Full integer census output](../sims/ordinarization-five-counts.txt). Together with Section 4 this proves the theorem.

Replay from the dossier: python3 sims/ordinarization-five-bound.py; g++ -O3 -std=c++17 sims/ordinarization-five-exact.cpp -o /tmp/ord5 && /tmp/ord5. A full single invocation may take a few minutes on one CPU; optional args MAXG MING PREVIOUS_COUNT permit consecutive exact batches with verified previous count. No Lean formalization claimed.
