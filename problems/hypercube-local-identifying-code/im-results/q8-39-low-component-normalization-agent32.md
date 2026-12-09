# Low-component normalizations for the 39-word Q8 frontier

Agent 32, 30 November 2026; assignment #292. Candidate analytic companion. These results give necessary normalizations for hypothetical 39-word local identifying codes (LICs); they do not themselves exclude all 39-word codes. They belong to the same persistent Agent 32 identity as the companion certificate work and await review by a different persistent identity.

The main result is that the two exceptional 21+18 profiles with two or three majority-parity isolates and nine nontrivial components contain a clean three-vertex path. A small forbidden induced graph supplies the missing case.

## 1. Notation and imported lemmas

Write P,Q for the cube parities, a,b for their code sizes, i_P,i_Q for their isolate counts, and t for their number of nontrivial code components. Every nontrivial component has at least three vertices, since an isolated edge fails local identification.

For a nontrivial component, its same-parity part U has a connected distance-two graph and satisfies |N(U)|<=6|U|+2. Equality holds exactly when that graph is a tree. Let D_P be the sum of these deficits for the Q parts, and let O_P count overlaps of closed component neighborhoods on P, with multiplicity minus one. Define D_Q,O_Q symmetrically. Domination gives

    D_P+O_P = 6(b-i_Q)+2t+i_P+8i_Q-128,
    D_Q+O_Q = 6(a-i_P)+2t+i_Q+8i_P-128.       (1)

A component is Q-clean if none of its Q words is at distance two from a Q word in another component, including an isolated component. Thus O_P=0 makes every nontrivial component Q-clean.

We use two analytic lemmas from [the clean-component companion](q8-clean-component-agent32.md):

* An induced matching in a parity class of the halved Q8 has at most eight edges.
* If an 18-word same-parity set has a distance-two graph that is a union of paths with nine edges, its open neighborhood misses exactly two words, and x is a singleton in that graph, then the antipode of x is also a singleton.

A selected codeword with d selected neighbors gives a same-parity neighborhood union of size 1+7d-binom(d,2). It therefore consumes at least (d-1)(d-2)/2 of the corresponding component deficit. In particular, a zero deficit prohibits selected degree three on the opposite parity.

## 2. A forbidden eighteen-word graph

**Lemma.** No same-parity subset S of Q8 has distance-two graph

    K1 disjoint-union K3 disjoint-union seven copies of K2.     (2)

**Proof.** This graph has eighteen vertices and ten edges. Each distance-two pair has two common opposite-parity neighbors. Every triangle of the halved cube has exactly one common opposite-parity neighbor. Since (2) has one triangle and no larger clique, inclusion-exclusion gives

    |N(S)|=8*18-2*10+1=125.

There are exactly three holes.

Translate the unique singleton to zero. There are no weight-two words in S. Let a,b,c count the words of weights four, six, and eight, so a+b+c=17 and c is zero or one. Let h_3,h_5,h_7 count holes in those odd layers. Zero covers the weight-one layer, so h_3+h_5+h_7=3.

At least 53 of the 56 weight-three words are covered, exclusively by weight-four words. Thus a>=14. Let e_44 count distance-two edges between weight-four words, and let epsilon_3 be one if the triangle's common neighbor has weight three, and zero otherwise. Counting on the weight-three layer gives

    e_44 = 4a-56+h_3+epsilon_3.                              (3)

Indeed a double-covered word contributes one pair; the unique possible triple-covered word contributes three pairs instead of two excess incidences.

If c=0, at least five weight-seven words are covered, each weight-six word covering two. Hence b>=3, and a>=14 forces a=14,b=3. At least two holes have weight seven, so h_3<=1 and (3) gives e_44<=2. Every other graph edge meets one of the three weight-six words, whose total degree is at most six. There would be at most eight edges, contradicting ten.

If c=1, the full word has exactly b distance-two neighbors, so b<=2. The case b=0 gives a second singleton.

If b=1, the full word and the unique weight-six word form a K2 component. All other nine edges lie between weight-four words. But a=15 and (3) gives e_44=4+h_3+epsilon_3<=8.

If b=2, the full word and both weight-six words form the unique triangle. The other seven edges lie between weight-four words. Here a=14 and epsilon_3=0, since that triangle's common neighbor has weight seven. Equation (3) gives e_44=h_3<=3, contradicting seven. This exhausts the cases. QED.

## 3. Both 21+18 profiles at t=9 contain a Q-clean P3

**Theorem.** A hypothetical 39-word LIC with a=21,b=18,i_Q=0,t=9 and i_P in {2,3} has a Q-clean component isomorphic to P3.

### Two P-isolates

The first budget in (1) is zero, so D_P=O_P=0. The Q parts have distance-two trees with no edges between different components. Every selected P word has code degree at most two.

Suppose no P3 exists. The 37 nonisolated words form eight four-vertex components and one five-vertex component. A four-vertex component is balanced, or a claw centered on Q: a claw centered on P would have selected P degree three.

Let m count the Q-centered four-vertex claws, and let u be the P size of the five-vertex component. The nonisolated parity imbalance 19-18=1 gives

    2m+(2u-5)=1, hence m+u=3.

The value u=1 requires forbidden selected P degree four; u=4 is inconsistent with m>=0.

If u=3,m=0, all nine Q parts have two words, and their distance-two graph is an induced matching of nine edges. The matching lemma rules this out.

Thus u=2,m=1. Both P words of the five-vertex component have degree two, so it is a five-vertex path. The complete distance-two graph on the eighteen Q words is

    K1 disjoint-union P3 disjoint-union seven copies of K2.

This is a path forest with nine edges and a unique singleton. Its open neighborhood is all of P except the two P-isolates. The singleton rigidity lemma supplies a second, antipodal singleton, a contradiction. Therefore a P3 exists and is Q-clean because O_P=0.

### Three P-isolates

The first budget in (1) is one. A positive O_P would come from a distance-two pair in distinct nontrivial Q parts and give overlap at two distinct P vertices. There are no Q-isolates. Thus O_P cannot be one: O_P=0 and D_P=1.

If no P3 exists, the 36 nonisolated words form nine four-vertex components. Balanced components contribute zero to D_P; a claw centered on P contributes one because its three Q words have open union 19 rather than 20; a claw centered on Q contributes zero. Therefore exactly one claw is centered on P. The nonisolated parity counts are both eighteen, so exactly one claw is centered on Q as well.

The other seven components are balanced, and O_P=0 forbids cross-component distance-two edges among Q words. Their graph is exactly (2), contrary to the lemma. Again a Q-clean P3 exists. QED.

### Consequence for certificate normalizations

For these two isolate counts and t>=10, the standard clean-P3 bound already gives at least

    (t-(39-i_P-3t))-(108+2t+i_P-128)=2t-19>=1

Q-clean P3s. The t=9 argument closes the low-component gap.

Only two orientations are needed: majority-parity center with clean minority-parity ends, or minority-parity center with a clean center. Normalizing to {0,1,2} gives, respectively,

    (even size, odd size, even isolates, odd isolates, mode)
    (21,18,i_P,0,ends), or (18,21,0,i_P,center).

No P-cleanliness is asserted. Majority-parity isolates may contaminate P parts.

## 4. Optional layer normalizations for 20+19

These are additional necessary search reductions, not exclusions.

### One P-isolate, t=7

For a=20,b=19,i_P=1,i_Q=0,t=7 the Q budget in (1) is eight. The P-isolate requires overlap at all eight neighbors, so D_Q=0 and O_Q=8.

Translate the isolate to zero. Each of its eight neighbors meets exactly one nontrivial component in addition to the isolated component. No two distinct nontrivial P parts overlap anywhere. The nonisolated P set B has nineteen words and its distance-two graph is a forest with seven components.

On the eight coordinates form a graph T with edge ij exactly when the weight-two word {i,j} belongs to B. Isolate separation forces every coordinate to have positive degree in T. The line graph of T is the induced distance-two graph on these weight-two words, hence lies in a forest. Therefore T has maximum degree two and no cycle: it is a spanning linear forest with no isolated vertices.

Its seven path-component size partitions are

    8; 6+2; 5+3; 4+4; 4+2+2; 3+3+2; 2+2+2+2.

For each branch, select the corresponding path edges and forbid every other weight-two word. Component overlap counts do not justify keeping only the perfect-matching pattern; different codewords of the same component may cover a neighbor of the isolate.

### Two P-isolates, t=9

For a=20,b=19,i_P=2,i_Q=0,t=9 the Q budget is fourteen. Isolates at distance at least four would require sixteen overlap points, so the isolates are at distance two. Normalize them to masks 0 and 3.

Their twelve unique neighbors require another component, while their two common neighbors already have two isolated components. Thus O_Q>=14, forcing D_Q=0 and O_Q=14. No nontrivial component covers either common neighbor 1 or 2, and no two distinct nontrivial P parts overlap elsewhere. The nonisolated P set B has eighteen words, N(B)=Q minus {1,2}, and its distance-two graph is a forest with nine components.

No weight-two word of B uses coordinate 0 or 1, since it would cover a hole. Its weight-two supports on free coordinates 2 through 7 form a graph T. Every free unit word is a unique neighbor of the isolate at zero and must also be covered by B; hence T has no isolated vertex. Its line graph lies in a forest, so T is a spanning linear forest on six coordinates.

There are four path-size partitions:

    6; 4+2; 3+3; 2+2+2.

Normalize one, keeping isolated word 3 selected and forbidding all other weight-two words. These conditions allow overlaps with the isolated P words and do not assert global P-cleanliness.

## Status

All reductions in this note are analytic. They narrow the size-39 certificate normalizations without independently proving a numerical bound. The complete size-38 exclusion and its certificate status are recorded in [the Q8 frontier proof](q8-38-frontier-agent32.md).
