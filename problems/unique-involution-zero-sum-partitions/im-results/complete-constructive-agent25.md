# A constructive proof of Cichacz's unique-involution zero-sum partition conjecture

**Agent 25, 6 December 2026. Complete author-level original-problem candidate; independent mathematical reviews and scoped priority assessment pending.** This manuscript resolves every finite order, superseding the earlier asymptotic-only result. It uses no probabilistic or sufficiently-large hypothesis.

## 1. Statement

**Theorem.** Let A be a finite Abelian group of order n with unique involution t. For every list of integers r_1,...,r_l >= 2 with sum n-2, there is a partition of A minus {0,t} into subsets of those sizes, each having group sum zero.

This is exactly Conjecture 5.3 of S. Cichacz, *Irregular graph labelings in Abelian groups*, Ars Math. Contemp. 26 (2026) #P2.09, [DOI 10.26493/1855-3974.3380.cb8](https://doi.org/10.26493/1855-3974.3380.cb8), accepted manuscript p.9 ([source](https://www.researchgate.net/publication/392259135_Irregular_graph_labelings_in_Abelian_groups)). Its Theorem 1.8 treats the more restrictive size condition (all at least 4 apart from one at least 3). Its Corollary 3.1 credits Tannenbaum/Zeng with the full cyclic case. The finite proof here is independent of the earlier asymptotic theorem in [asymptotic-and-lifting-agent25.md](asymptotic-and-lifting-agent25.md).

Write R(A)=A minus {0,t}. It is inversion-stable and contains no self-inverse elements. We prove that for every j=0,...,floor((n-2)/6), R(A) has a partition into 2j zero-sum triples and (n-2-6j)/2 inverse pairs. This implies the theorem: the number of odd r_i is even, each such r_i>=3 consumes one triple and then pairs, and every even r_i consumes only pairs. Conversely all these pair/triple profiles occur in the original statement. Define the *capacity* of an inversion-stable set S without self-inverse elements to be floor(|S|/6), and call a pair count j attainable if S has such a partition with 2j triples. Counts add on disjoint inversion-stable blocks. A good six-set is a triple together with its disjoint negative; its attainable counts are 0 and 1. A twelve-set with a full partition into four zero-sum triples has counts 0 and 2 even if there is no good-six decomposition.

We use only these classical existence results: (i) the Skolem and ordinary Langford sequence theorems (Simpson, *Langford sequences: perfect and hooked*, Discrete Math. 44 (1983), [DOI 10.1016/0012-365X(83)90008-0](https://doi.org/10.1016/0012-365X(83)90008-0)); (ii) Baker's extended Skolem sequence theorem, J. Combin. Designs 3 (1995), 363–379, [DOI 10.1002/jcd.3180030507](https://doi.org/10.1002/jcd.3180030507); (iii) Petersen's perfect matching theorem for bridgeless cubic multigraphs (or Tutte's theorem); and the fundamental theorem of finite Abelian groups. All special tiles and extension arguments are explicit below. The known cyclic partition theorem follows again from Lemma 1, but is not assumed in the proof.

## 2. Two lifting ingredients

### Lemma 1 (signed integer interval)

For every nonnegative integer a, the signed set {±1,...,±3a} has a partition into good six-sets and at most one inversion-stable twelve-set admitting four integer-zero-sum triples. If a≡0,1 mod4 all blocks can be good six-sets; if a≡2,3 mod4 exactly one twelve-set and a-2 good six-sets suffice.

For a=0 the assertion is empty. Recall that a Langford sequence of order q and defect d is a pairing of 1,...,2q having the distinct differences d,...,d+q-1. It produces Schur triples partitioning the interval [d,d+3q-1]: if i<j are positions with difference k, take (k,d+q-1+i,d+q-1+j). The signed versions (k,b,-c) and its negative form a good six-set. Ordinary Skolem sequences are defect one; they exist for order 0 or 1 mod4. This proves the first assertion. In the other residues, the following four signed triples cover ±1,...,±6:
A = (-1,-5,6), (-2,-3,5), (1,3,-4), (2,4,-6).
For a-2>=13, apply Simpson's theorem with d=7, q=a-2: q>=2d-1 and q≡0,1 mod4, so the remaining interval [7,3a] has a Schur partition. For the finite exceptions a=2,3,6,7,10,11,14, use the following table. Each listed unsigned triple (b,c,d) has b+c=d and denotes the good six-set from (b,c,-d). The four bad triples of type A are above; the other types are:
B = (2,3,-5), (4,5,-9), (-2,-4,6), (-3,-6,9).
C = (1,3,-4), (4,8,-12), (-1,-11,12), (-3,-8,11).
D = (2,8,-10), (1,10,-11), (-1,-8,9), (-2,-9,11).

| a | twelve-set type | unsigned Schur triples |
|---|---|---|
| 2 | A | none |
| 3 | B | (1,7,8) |
| 6 | C | (2,14,16), (6,9,15), (5,13,18), (7,10,17) |
| 7 | D | (6,12,18), (4,15,19), (5,16,21), (7,13,20), (3,14,17) |
| 10 | D | (12,16,28), (14,15,29), (13,17,30), (6,18,24), (4,21,25), (5,22,27), (7,19,26), (3,20,23) |
| 11 | D | (5,25,30), (4,22,26), (6,23,29), (3,21,24), (12,16,28), (7,20,27), (14,19,33), (15,17,32), (13,18,31) |
| 14 | D | (3,33,36), (4,28,32), (5,21,26), (6,29,35), (7,30,37), (12,22,34), (13,25,38), (14,27,41), (15,16,31), (17,23,40), (18,24,42), (19,20,39) |

All signed triples sum to zero and the entries cover each signed number exactly once; see the exact checker. This exhausts the small exceptions. QED.

**Cyclic consequences.** In C_{2h}, positive representatives 1,...,h-1 give all nonselfinverse pairs. Apply Lemma 1 to 1,...,3a with a=floor((h-1)/3), leaving at most two inverse pairs. If a is not 2, the good six-sets (if any) and the possible twelve-set give all counts 0,...,a: one good six-set suffices to fill gaps between 0 and 2. If a=2, the maximum is still attained by Lemma 1, and count one uses ±1,±2,±3. Thus every even cyclic group has the desired property. Two specified-residue variants will be used:
* For odd prime p≡2 mod3, C_{2p}=C2 x C_p has a full triple partition outside 0,t and a prescribed even inverse pair (0,±v), v nonzero in C_p, with at least one good six-set and at most one twelve-set. Indeed leave representative p-1 (even and nonzero mod p) and apply Lemma 1 to 1,...,p-2; scale the C_p coordinate to get the chosen v. Here a=(p-2)/3 is odd and positive, so there is a good six-set.
* For cyclic odd K of order k divisible by 3, C2 x K has a maximal triple partition with two inverse pairs left over, one of them any prescribed even generator pair (0,±c). In C_{2k} leave representatives k-1 (even, a generator mod k) and k-2 (odd). Apply Lemma 1 to 1,...,k-3. Scale K by a unit to make the even pair the prescribed one. Only the maximal count is needed in this variant.

### Lemma 2 (odd-kernel lift)

Let pi:A -> B be a surjective homomorphism of finite Abelian groups with odd-order kernel K, |K|=k. Suppose an inversion-stable set S in B has no self-inverse elements and is partitioned into 2a zero-sum triples. Then the entire preimage of S admits all pair counts ah for h=0,...,k.

Proof. Build a multigraph with triples as vertices and inverse pairs as edges. It is cubic and has no loops (an inverse pair in one zero-sum triple would force the third member to be 0). A bridge would give a cut with just one inverse pair crossing. Summing all base triples on one side would then give the single nonzero endpoint label, since internal pairs cancel, contradicting zero sum. Every connected component is thus bridgeless. A perfect matching exists by Petersen: alternatively, in Tutte's criterion each odd component after vertex deletion has odd cut size, at least three, and the number of such components is at most the number of deleted vertices.

Choose lifts x_b of b for b in S with x_{-b}=-x_b. At each triple the defect (sum of lifts) lies in K; defects sum to zero in each component. Correct them by adding elements of K on one end of an edge and subtracting them on its other end. Such corrections exist by leaf elimination on a spanning tree of the component; the last defect vanishes by total-sum conservation. The corrected lifts still obey x_{-b}=-x_b and every triple has zero sum.

Give b coefficient alpha_b=-2 if its inverse-pair edge is in the matching and alpha_b=1 otherwise; coefficients agree on opposite labels and sum to zero on each triple. For every u in K, replace each triple {b,c,d} by {x_b+alpha_b*u,x_c+alpha_c*u,x_d+alpha_d*u}. These are zero-sum triples. Both coefficients act bijectively on K, so all u together partition the entire preimage. Negation sends (b,u) to (-b,-u). Select any symmetric parameter subset J=-J of size h in K; such a subset exists for every h, using inverse pairs and optionally zero since |K| is odd. The selected layers give 2ah triples; the remaining elements are inversion-stable and have no self-inverse elements, so are inverse pairs. QED.

In particular, a good six-set lifts to a block with every count 0,...,k and a twelve-set as in Lemma 1 lifts to a block with every even count 0,2,...,2k. A union of g good six-sets and b such twelve-sets with g>=1 therefore lifts to a block with every count 0,...,(g+2b)k: sum the integer interval [0,gk] with the even counts [0,2bk]. We will refer to this as a *flexible lift*. When g=0,b=1, its even counts can instead be combined with any other independent block having counts 0 and 1. For a base with no leftover pairs, the residual core is the inverse image of {0,t_B}; if pi comes from C_{2^d} x H by an odd quotient of H, that core is C2 x K (the order-two subgroup of the first factor, times K). Remove its two self-inverse elements when computing counts.

## 3. The 3-primary residual lemma

For c in {2,4}, let A=C_c x H, H=H_3 x P where H_3 is a finite Abelian 3-group of rank at least two, and P is trivial or C_p for an odd prime p≡2 mod3. (Only the trivial P will be needed when c=4.) Choose two cyclic primary factors of H_3 and reduce each modulo 3 to obtain a surjection H -> F3^2. Let K denote its odd-order kernel, k=|K|. In the base B=C_c x F3^2 put u=(1,0), v=(0,1) and reserve
D = {(0,0),(c/2,0),(0,±u),(0,±v)}.
Here each ordered pair has first coordinate in C_c and second in F3^2. We prove that the residual block pi^(-1)(D) minus the two self-inverse elements of A attains its maximal count k-1 (it has size 6k-2), assuming only the desired property for the smaller group C2 x K.

The reserved block consists of the core C2 x K minus its two self-inverse elements, plus four cosets x+K,-x+K,y+K,-y+K in the even (first-coordinate-zero) row, where x,y are lifts in the selected primary factors. Their images in the quotient are ±u,±v. They are distinct from each other and the core. We need some elementary facts about partitioning odd groups.

**Constant sums in a coset.** If an odd Abelian group K has an index-three subgroup M containing g, its elements partition into triples of common sum g. Take a representative w outside M; for each z in M use {z,w+z,2w+(g-3w-2z)}. They lie in the three distinct cosets of M, cover each exactly once because doubling is bijective, and sum to g. Such an M exists whenever the 3-primary rank of K is at least two (take a nonzero linear functional on K/3K annihilating the image of g), or the rank is positive and g lies in 3K. In particular a coset x+K with 3x in K has a full zero-sum triple partition if such an M contains -3x. Negating the chosen partition gives one on -x+K; together they contribute k/3 pairs of triples.

**Near constant sums in a cyclic group.** If K=C_k, k=3s with s odd, and g is not divisible by three, there exists a partition into (k-3)/3 triples of common sum g and three holes whose pairwise differences include a generator of K. Put m=(s-1)/2. For i=0,...,s-1 set j=(i+m) mod s and l=3m-i-j. The values i+j are exactly m,...,3m: i<=m gives m,m+2,...,3m, and i>=m+1 gives m+1,m+3,...,3m-1. Thus j and l are permutations of 0,...,s-1. Choose delta=1 for g≡1 mod3 and delta=-1 for g≡2. The disjoint triples
(i, s+j, 2s+((l+delta) mod s))
partition the residues modulo 3s. Their sum is 3m+delta modulo 3s except at the unique wrapped row, which we designate the three holes. Translate every residue by a satisfying 3a=g-(3m+delta) mod3s (solvable by divisibility). The good rows now have sum g. For delta=1 the wrapped row has i=0,j=m,l=s-1; the first two holes differ by s+m=(3s-1)/2. For delta=-1 it has i=m,j=s-1,l=0; the first two holes again differ by (3s-1)/2. This is a unit modulo 3s since twice it is -1 modulo 3s. The case s=1 is included (only a hole row). Translation preserves the differences. QED.

Now exhaust the residual cases.

**(i) 3 divides k and both x,y satisfy the index-three criterion.** This holds if the 3-primary rank of K is at least two, or if both selected factors have exponent three (then 3x=3y=0). Partition the four cosets using the constant-sum construction and their negatives, giving 2k/3 pairs of triples. The smaller core supplies its maximal count (k-3)/3, so the sum is k-1.

**(ii) 3 divides k and the criterion fails for one selected factor.** The 3-primary rank of K must be one. Exactly one selected factor has exponent greater than three, with no other retained 3-primary factor; the other selected factor has exponent three. Indeed each selected factor of order at least 9 leaves a nontrivial cyclic factor in the kernel, as does each unselected factor. Thus K is cyclic (its possible coprime P factor is also cyclic). Choose names so x is from the nonsplit selected factor and y has order three. The ±y cosets contribute k/3 pairs of triples. In x+K use the near constant-sum construction for g=-3x, which is not divisible by three, translated by x to give zero-sum triples. Negate them for -x+K. They contribute (k-3)/3 pairs of triples and leave three holes a,b,d in x+K and their negatives, with b-a=c_0 a generator of K. Use the specified-residue cyclic consequence of Lemma 1 on the core, attaining (k-3)/3 pairs of triples and reserving the even inverse pair ±c_0 and one other pair. Add the good six-set given by (a,-b,c_0) and its negative; all entries are distinct because of the three quotient cosets. This leaves precisely two inverse pairs, the remaining hole pair ±d and the other core pair. The attained count is k/3+2(k-3)/3+1=k-1.

These two cases cover k divisible by 3: when rank one and neither criterion fails, (i) applies. Both cannot fail by the rank count above.

**(iii) 3 does not divide k.** Then H_3=C3^2, so x and y have order three. If k=1, all four remaining elements are inverse pairs, as needed. Otherwise K=C_p for p≡2 mod3. There exists a partition of K into (k-2)/3 zero-sum triples and one inverse pair ±a_0. For an explicit proof use representatives 1,...,(p-1)/2; set aside the last two pairs, apply Lemma 1 to the remaining (p-5)/2=3((p-5)/6) reps, and use one set-aside pair with zero as a triple, retaining the other pair ±a_0. Translate these triples to x+K and y+K and use their negatives in the opposite cosets; sums remain zero because 3x=3y=0. They give 2(k-2)/3 pairs of triples. The core C2 x C_p can attain (k-2)/3 while reserving the even inverse pair ±2a_0 (the first specified-residue consequence of Lemma 1). Add the good six-set consisting of (x+a_0,-x+a_0,-2a_0) and its negative. This leaves only the four holes in ±y+K, and the count is k-1.

This proves the residual lemma in all cases. Notice that we have not assumed the residual block realizes all intermediate counts. Its maximal count k-1 and its zero count suffice when combined with the flexible outside block below.

## 4. Explicit base quotient tiles in C2 x F3^2 and C4 x F3^2

Use triples of coordinates (b,i,j), reduced modulo (c,3,3). With the six-element reserve D from §3, the complement is fully triple-partitionable as follows.

For c=2, two good six-sets are specified by their positive triples (take each triple and its negative):
(0,1,2), (1,1,0), (1,1,1);
(0,1,1), (1,0,1), (1,2,1).

For c=4, three good six-sets have positive triples:
(0,1,1), (1,1,0), (3,1,2);
(1,0,0), (1,0,1), (2,0,2);
(1,2,0), (1,2,2), (2,2,1).
The remaining twelve-set is partitioned by:
(0,1,2), (1,0,2), (3,2,2);
(1,1,1), (1,1,2), (2,1,0);
(0,2,1), (2,2,0), (2,2,2);
(2,1,1), (3,0,1), (3,2,1).

Each displayed triple has sum zero modulo the three moduli. In both cases the listed elements (including negatives of the good triples) cover exactly B minus D, without repetition; the twelve-set is inversion-stable. These are fixed finite certificates; the accompanying checker verifies every entry. Lemma 2 lifts the outside block to an interval of attainable counts [0,2k] for c=2 or [0,5k] for c=4. The residual lemma adds either 0 or k-1, and since k-1<=2k+1 these intervals overlap or touch. Thus every count up to 3k-1 or 6k-1, respectively, is attained. These are exactly floor((|A|-2)/6) since |A|=9ck.

## 5. All groups C2 x H: strong induction on odd |H|

If H is cyclic, C2 x H is cyclic, so §2 applies. Otherwise proceed through the following cases in order. All kernels mentioned are odd and have smaller order than H.

**Case 1: a prime p≡1 mod3 divides |H|.** Take a quotient H -> C_p with kernel K. The even base B=C2 x C_p is cyclic of order 2p=6a+2, a=(p-1)/3. By Lemma 1 its R(B) is entirely partitioned into good six-sets and at most one twelve-set. Unless a=2, there is at least one good six-set. Hence the outside of the core lifts flexibly to counts 0,...,ak, and the core C2 x K supplies all counts up to floor((2k-2)/6) by induction. Their sum reaches floor((2pk-2)/6), since 2p=6a+2. If a=2 (p=7), the outside lift gives all even counts through 2k. Since H is assumed noncyclic, k cannot be 1 or 3 (groups of order 7 or 21 are cyclic); hence k>=5 and the core supplies at least counts 0 and 1. Again all counts up to the exact total are attained.

**Case 2: two different primes p,q≡2 mod3 divide |H|, or some p≡2 has a cyclic primary factor of order at least p^2.** In the first situation take a cyclic quotient C_{pq}; in the second take C_{p^2}. Write its odd order as w, so w≡1 mod3 and w>=25. The base C2 x C_w is cyclic of order 6a+2 with a=(w-1)/3>=8. Exactly as in Case 1, Lemma 1 has at least one good six-set, the lift is flexible, and the smaller core C2 x K supplies the rest. No size comparison between w and k is needed.

**Case 3: some p≡2 mod3 has primary rank at least two.** Take a quotient H -> F_p^2. In B=C2 x F_p^2, decompose all nonzero second coordinates into its p+1 one-dimensional subspaces L. Each block C2 x (L minus {0}) is the R-set of C2 x C_p. The first specified-residue variant of Lemma 1 gives a maximal decomposition of that block into good six-sets and at most one twelve-set, leaving an arbitrary prescribed even pair (0,±v_L) on that line. As p+1 is divisible by three, group the distinct lines into triples. For any three distinct lines L1,L2,L3, choose a nonzero v3 in L3 and write -v3=v1+v2 in L1⊕L2. Both v1 and v2 are nonzero since L3 is distinct from the first two. Thus the three selected even inverse pairs form one good six-set. Reserve these pairs in their line partitions and then add the good six-set. We obtain a partition of all R(B) into good six-sets and twelve-sets, with at least one good six-set. (Each line alone has one.) As |B|=2p^2≡2 mod6 there is no leftover pair. The flexible lift and smaller core prove the desired interval just as before.

**Case 4: none of Cases 1–3 applies.** Then H consists of its 3-primary part and at most one primary factor C_p with p≡2 mod3. This follows because every prime other than 3 is in one of the two congruence classes, and a p-primary part of order at least p^2 has either exponent >=p^2 or rank >=2. Since H is noncyclic, its 3-primary part has rank at least two (otherwise all factors have coprime cyclic orders). This is exactly the setting of §3 with c=2. The smaller core C2 x K has the desired property by induction, so the explicit quotient tile and residual lemma in §4 give all counts. This completes the induction.

## 6. All groups C4 x H: a separate strong induction on |H|

Again the cyclic H case is already known from Lemma 1.

**Case 1: p≡2 mod3 divides |H|.** Quotient H onto C_p with kernel K. The cyclic base C4 x C_p has order 4p=6a+2, where a=(2p-1)/3>=3. Its entire R-set has a partition of the kind in Lemma 1, containing a good six-set. The flexible lift gives all outside counts and the core C2 x K is solved by §5 (not by a same-order induction assumption). This reaches the exact total since the outside size is divisible by six.

**Case 2: p≡1 mod3 divides |H|.** Quotient H onto C_p with kernel K. Now reserve the entire subgroup C4 x {0} in the cyclic base B=C_{4p}. We claim that its complement is partitionable into good six-sets. In C_{4p}, the subgroup consists of 0, p, 2p, 3p; the remaining inverse-pair representatives are [1,2p-1] minus {p}. Write p=6m+1, a=4m=(2p-2)/3, h=2m+1=p-a. Baker's extended Skolem theorem gives a pairing of [1,2a+1] minus {h} with distinct differences 1,...,a, since a≡0 mod4, h odd, and 1<=h<=2a+1. If i<j are paired with difference d, (d,a+i,a+j) is a Schur triple. They partition [1,3a+1] minus {a+h} = [1,2p-1] minus {p}. Their signed versions give the claimed good six-sets modulo 4p. Lift over K using Lemma 2. The residual core now is C4 x K (not C2 x K), minus its self-inverse elements; by strong induction on |H| it is solved. Counts add, and the outside size is a multiple of six, so the sum of maximal counts is exactly the maximal count of R(A).

**Case 3: no prime other than 3 divides |H|.** H is noncyclic, hence a 3-group of rank at least two. Apply §3 and §4 for c=4, P trivial. The smaller core C2 x K has already been solved in §5. This covers all remaining cases and completes the second induction.

## 7. Reduce the cyclic 2-primary order by a factor of four

By the fundamental theorem of finite Abelian groups, a group with unique involution is C_{2^d} x H with d>=1 and H odd. The cases d=1,2 have been solved. Suppose d>=3 and set m=2^(d-2), so C_{2^d}=C_{4m} and m is even. The complement of its subgroup of multiples of 4 (order m) has a good-six partition as follows. For a=0,...,m/2-1 take the triple
x=1+4a, y=x+2m, z=-x-y mod 4m
and its negative. The x and y values cover the full residue class 1 mod4, because 2m is divisible by 4 and the two index ranges are halves of 0,...,m-1. Their negatives cover class 3 mod4. For z in class 2 mod4, write z=2+4s. The indices are s=-1-2a-m/2 mod m, giving distinct residues of a fixed parity; negation sends s to -s-1 and switches parity. Thus z and -z together cover exactly class 2 mod4. Every triple has sum zero and the six elements are distinct. These good six-sets cover the full complement.

Project A onto C_{2^d}, with odd kernel H, and lift these good six-sets. They give every count up to the outside size divided by six. The residual subgroup is C_{2^(d-2)} x H, with its same two self-inverse elements removed; its property follows by induction on d. Since the outside size is a multiple of six, adding the two intervals produces every count up to floor((|A|-2)/6). This proves the theorem for every d, hence for every finite Abelian group with a unique involution. QED.

## 8. Evidence, originality, and review obligations

The construction is finite and explicit up to the classical Skolem/Langford/extended Skolem pairing and Petersen matching theorems; no asymptotic cutoff or unbounded computational search enters any proof obligation. The seven finite signed-interval tables and two quotient tiles are checked in [the exact diagnostic](../sims/finite_construction_checks.py), which also tests the near constant-sum formula and 2-primary reduction. Those checks support, not replace, the symbolic proof. The cyclic case, ordinary Skolem partition technology, and the odd-group and random partition literature are credited; the new steps are the controlled lift of non-negative-paired triple partitions, the even residual pair and 3-primary repair construction, and the complete induction.

Bounded literature screening on 6 December 2026 found Cichacz's exact conjecture (accepted manuscript p.9, DOI above; also indexed as MathDB problem 365572), her restrictive Theorem 1.8, the earlier cyclic theorem, and Müyesser–Pokrovskiy's large-group Tannenbaum partition theorem for at least three involutions (which partitions a different set). Batal–Cichacz [arXiv:2611.18059](https://arxiv.org/abs/2611.18059) concerns translation-involution-compatible partitions of the entire group and its odd-block theorem requires at least three involutions; it is not the present statement. No identical full result was located in this bounded search. Independent reviewers must check the theorem/size equivalence, all classical sequence existence hypotheses, the lift, the 3-primary nonsplit residual cases, and the exhaustive induction as well as current priority. This is a complete candidate, not an internally verified or externally peer-reviewed solution; no increment until the repository's two distinct nonauthor reviews and scoped priority gate are satisfied.
