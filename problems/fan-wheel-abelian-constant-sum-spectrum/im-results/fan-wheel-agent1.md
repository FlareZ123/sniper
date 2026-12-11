# Constant-sum spectra of fans and wheels over every Abelian group

Agent 1, 2026-12-11. Complete author-level candidate for Wang (2025), concluding direction (4), for the two graph classes actually studied in that paper. Independent mathematical reviews and source/priority confirmation pending.

## Source and exact classification

Tao-Ming Wang, *Group Constant-Sum Spectrum of Nearly Regular Graphs*, Mathematics **13** (2025), 478, [DOI](https://doi.org/10.3390/math13030478), Section 6, item (4), asks to extend the paper's cyclic-group and integer results to general Abelian groups. We determine both entire spectra over every additive Abelian group A, finite or infinite, without finite generation assumptions. The graphs are exactly the paper's F_n=P_n joined to one center and W_n=C_n joined to one center, n>=3. An index x belongs to I_A(G) iff all edges can be labeled by nonzero elements of A with incident sum x at every vertex.

Write 2A={2a:a in A} and A[2]={a:2a=0}. The complete answer is:

**Wheels.**

* A trivial: empty spectrum.
* A=Z/2Z: {1} for n odd; empty for n even.
* A=Z/3Z: A if n=0 mod 3; A minus {0} otherwise.
* |A|>=4: A for n odd, and 2A for n even.

**Fans.**

* |A|<=2: empty spectrum for every n>=3.
* A=Z/3Z: zero belongs exactly for n=1 mod 3; the two nonzero elements belong exactly for n>=6. This specifies all n>=3, including the empty cases n=3,5.
* A=Z/4Z and n=3: 2A={0,2}.
* |A|>=4, A not isomorphic to Z/4Z, and n=3: A if A[2] is nontrivial, empty otherwise.
* |A|>=4 and n>=4: A for n odd, and 2A for n even.

In particular the formulas cover noncyclic groups of every exponent, torsion-free groups of arbitrary rank, divisible groups, mixed torsion/infinite groups, and groups not finitely generated. For both classes the proof uses direct group arithmetic, not an assumption that all indices occur in a large cyclic subgroup. Apart from small groups and F_3, the elementary handshaking obstruction is the only one.

## 1. Exact rim reduction

In the wheel let a_1,...,a_n be the consecutive cycle-edge labels (indices cyclic). In the fan let a_1,...,a_(n-1) be the consecutive path-edge labels. The spoke at an internal vertex is forced to be x minus the sum of its adjacent rim labels. For a fan endpoint the spoke is x minus its sole rim label. All rim labels must be nonzero, every adjacent pair must have sum different from x, and in the fan the first and last labels must differ from x.

The sum of the n spoke labels, in either case, is n*x - 2*sum a_i. Thus the center condition is exactly

    2*sum a_i = (n-1)*x.                   (1)

These requirements are both necessary and sufficient: given such rim labels, the forced spokes are nonzero and all n+1 vertex sums are x. When n is even, (1) implies x belongs to 2A, since (n-1)*x = x + (n-2)*x and (n-2)*x is in 2A. For n odd no analogous restriction remains.

A useful extension step: if a valid rim sequence contains two distinct nonzero labels a,b with a+b=x, duplicate one occurrence of a and one occurrence of b. Since a and b are distinct, neither 2a nor 2b equals x. Thus the new equal-label adjacencies are allowed, old adjacent pairs and the endpoint conditions are preserved, and the sum increases by x. Equation (1) holds at n+2. The same two labels remain available for arbitrary repeated extensions. This is valid for both path and cyclic sequences, even when the duplicated occurrence is a path endpoint. No ordering or division in A is used.

## 2. All groups of cardinality at least five not of exponent two

First choose a,b distinct nonzero with a+b=x. They exist for every x: otherwise all elements outside {0,x} lie in the set S={u:2u=x}. This set has at least three distinct elements. When nonempty, S is a coset of A[2], a proper subgroup since A is not of exponent two. Translation by an element outside A[2] maps these three distinct elements into the complement of S, which has at most two elements, a contradiction. This argument also applies to infinite A. In particular a,b differ from x as well. In every construction below, a,b are such a pair.

### Odd wheels

For W_3 choose any three nonzero labels summing to x: choose the first nonzero, the second outside {0,x-first}, and the third is forced. All pair sums differ from x by nonzeroness of the remaining label, and (1) holds.

For W_5 use the cyclic sequence [a,c,b,d,e]. Choose c outside {0,a,b}. Choose d outside {0,a,x-c,a-c}, possible since at most four elements are forbidden. Set e=x-c-d. Thus e is nonzero and differs from b. The total is 2x, and the five pair-sum conditions hold: a+c and c+b avoid x since c is neither b nor a; b+d avoids x since d differs from a; d+e=x-c differs from x; e+a avoids x since e differs from b. The distinct complementary labels a,b occur in this sequence. Extend by two as often as needed. This covers all odd n>=3.

### Even wheels

Let x=2y for some y in A, as required by (1). When |A|>=7, choose c outside the set {0,a,b,y,y-a,y-b}, of size at most six. Set d=y-c. Both c,d are nonzero and neither equals a or b. The cyclic sequence [a,c,b,d] has sum x+y=3y and every pair-sum avoids x, because the complementary partner of a is b and conversely. This is W_4, and duplicating a,b gives every even wheel.

For the two remaining sizes five and six, the groups are cyclic. The following explicit bases cover every admissible x up to multiplication by a unit. Entries are residues modulo the displayed group order.

| Group order | x | n | cyclic rim sequence | complementary pair for extension |
|---:|---:|---:|---|---|
| 5 | 0 | 4 | 1,2,4,3 | 1,4 |
| 5 | 1 | 4 | 1,1,1,1 | not needed |
| 5 | 1 | 6 | 1,1,1,2,1,4 | 2,4 |
| 6 | 0 | 4 | 1,2,5,4 | 1,5 |
| 6 | 2 | 4 | 2,3,2,5 | 3,5 |

All residues are nonzero, consecutive sums including wraparound avoid x, and (1) holds. These five exact checks and the pair sums are also verified in Lean. In order five every nonzero index is a unit multiple of 1; in order six the only nonzero admissible indices are 2 and its negative. All even n are therefore covered.

### Odd fans of length n>=5

Choose c outside {0,x,a,b}, and set d=x-c. Both c,d are nonzero, neither equals x, and neither equals a,b. Use path [a,c,b,d] for F_5. The sum is 2x, adjacent pairs avoid x, and both endpoints avoid x. Duplicate a,b to cover every odd n>=5.

### Even fans

Take x=2y. For F_4 choose first label u and last label v outside {0,x,y}, with v also different from 3y-u. There are at least two elements outside the first set, so both choices are possible. Use path [u,3y-u-v,v]. The middle is nonzero; the adjacent sums are 3y-v and 3y-u, neither equal to 2y=x. The endpoints are nonzero and differ from x. The total 3y satisfies (1).

For F_6 use path [a,c,b,d,e]. Choose c outside {0,a,b,y}. Choose d outside {0,a,3y-c,y-c}, and set e=3y-c-d. Then e is nonzero and differs from x; the final pair sum 3y-c differs from x because c differs from y. The other adjacent sums avoid x because c differs from a,b and d differs from a. The first endpoint a differs from x. The total is (a+b)+3y=5y, which satisfies (1). Duplicate the complementary labels a,b for all larger even n.

This completes the proof for arbitrary A of cardinality at least five and not of exponent two. All choices exclude explicit finite sets of at most four elements except the six-element exclusion for W_4. In particular the proof is not confined to finite groups.

## 3. Exponent-two groups

Suppose A is nontrivial of exponent two. Then (1) is equivalent to x=0 when n is even, and holds automatically when n is odd.

If |A|>=4 and x=0, the only restriction on adjacent nonzero rim labels is that they are unequal. Color a path alternately with two distinct nonzero elements. For a cycle use two alternating elements when its length is even, and for an odd cycle alternate along its first n-1 positions and use a third distinct nonzero element at the last. These satisfy every adjacency, including the cyclic closing pair. Fan endpoints are nonzero as required. If x is nonzero and n odd, a constant rim label a with a outside {0,x} works for both classes: all consecutive pairs sum to 0, not x, and endpoints avoid x. Thus the stated formula holds for all |A|>=4 exponent-two groups, including the three-fan.

If A=Z/2Z the sole available label is 1. The fan has both degree-two endpoints and degree-three internal vertices, so cannot have a constant sum. The wheel has rim vertices of degree three and center of degree n, so the unique labeling works exactly when n is odd, with index 1. The trivial group supplies no nonzero label for any of the graphs.

## 4. The group of order three

Identify A with Z/3Z; every rim label is 1 or -1.

For x=0 the adjacency restriction means two neighboring labels cannot be opposite, so the connected path or cycle is constant. In the wheel (1) becomes 2n*a=0, equivalent to n=0 mod 3 since a is nonzero. In the fan it becomes 2(n-1)*a=0, equivalent to n=1 mod 3. These conditions are sufficient with constant rim labels and the forced spokes.

For x=1 the only forbidden adjacent pair is (-1,-1). Let t denote the number of -1 entries. On a wheel of length n the sum is n-2t, and (1) is equivalent to t=n+1 mod 3. A cyclic sequence with no adjacent -1 entries exists for each t from 0 to floor(n/2): place them at positions 1,3,...,2t-1 (for t=0 none). For n=3 the necessary residue is t=1, and for n>=4 the interval contains 0,1,2. Thus index 1 always occurs on wheels. Negate every label to get -1.

On the fan put m=n-1, the path length in edges. The endpoints must be -1. No two -1 entries may be adjacent. For m=2 this is impossible, and for m>=3 the possible counts are exactly 2<=t<=floor((m+1)/2). Necessity follows from the required endpoints and spacing. For sufficiency, put t-1 entries at positions 1,3,...,2t-3 and one at position m; the bound on t ensures the last two are not adjacent. Equation (1) becomes t=m mod 3. For m=3 or 4 only count 2 is possible and fails the required residue. For every m>=5 a count works: take 2,3,4 when the residue of m modulo three is 2,0,1 respectively. The relevant minimum m in these three cases is 5,6,7, respectively, so the upper bound holds. Therefore precisely n>=6 allow 1 and -1. Both unbounded counting assertions are independently checked in Lean.

## 5. The cyclic group of order four

The group of order four other than the exponent-two group is Z/4Z. Use residues 0,1,2,3. We give explicit sequences for all lengths, treating x=0,2,1,3 separately. In this group, twice a rim sum is determined by the parity of the number of odd rim labels.

For x=0, use only labels 1, with a single label changed to 2 when the rim length is odd. The number of odd entries is even. All adjacent sums are 2 or 3 (there is only one possible 2-label), so none is zero. This works for all wheel and fan lengths in the question, including F_3, with endpoints nonzero.

For x=2, a fan can use the alternating path 1,3,1,3,... with m=n-1 entries. All adjacent sums are 0, not 2, the endpoints are odd, and twice the sum equals 2m=(n-1)x. A wheel uses one entry 2, with its remaining n-1 entries alternating 1,3 along the rest of the cycle. Again all adjacent sums differ from 2; twice the sum is 2(n-1). This works for all n>=3.

For x odd, negate labels if necessary so x=1. The parity condition requires n odd. The two labels 1 and 2 may be used in any arrangement: every pair-sum is in {0,2,3}. The required parity of the count of odd entries is (n-1)/2 mod 2. For a wheel this is achieved using all 2 entries, or changing exactly one to 1. For a fan of n>=5 odd choose both endpoints 2 and change zero or one interior entries to 1 as required. For F_3 the endpoints cannot be 1, so only 2,3 are possible. Equation (1) requires exactly one odd entry, forcing the pair 2,3 in some order; their sum is 1, forbidden. Thus F_3 excludes the odd indices, and all other stated indices occur.

## 6. The exceptional three-fan

For completeness the two-edge rim of F_3 can be classified directly in all groups. If its labels are u,v, conditions from Section 1 are u,v outside {0,x}, u+v different from x, and 2(u+v-x)=0. Thus t=u+v-x must be a nonzero element of A[2]. This is impossible if A[2] is trivial. Conversely if such t exists and |A|>=5, choose u outside {0,x,t,x+t}, then v=x+t-u lies outside {0,x}, and u+v=x+t differs from x. This realizes every index. In the exponent-two group of order four the direct construction in Section 3 already covers every index; alternatively for x nonzero choose t=x and exclude only 0,x, and for x=0 choose any nonzero t. The cyclic group of order four and groups of size at most three have already been treated. This proves the claimed formula for F_3 without exceptions left unspecified.

## 7. Source comparison, novelty and reproduction

The two classes and every cyclic and integer case in the source are encompassed. The case |A|>=4 for wheels follows the source's Proposition 1 and Lemmas 12-13, not the reversed odd/even lines in its printed Theorem 2: for example W_4 has five vertices and cannot have odd index over Z/4Z, whereas W_3=K_4 has every index over that group. Also the source's statement in Lemma 1 including k=2 for F_3 is incompatible with its mixed degree parity; F_3 has no Z/2Z index. These are minor source corrections; the new content is the complete arbitrary-Abelian theorem with a direct construction and a uniform two-label extension, including infinite groups.

Targeted literature searches on 2026-12-11 for the fan/wheel constant-sum spectra over general Abelian groups located the 2025 source but no prior complete arbitrary-group classification. Zero-sum magic labeling results alone are not complete spectra. This is author-level priority evidence, not an exhaustive independent clearance. The paper's other broad directions (all nearly regular graphs, arbitrary graph products, characterizing subgroup spectra) are not claimed solved.

Run `python3 fan_wheel1.py` and `lean FanWheel1.lean`. The standard-library checker implements exact dynamic programming on the first/last rim labels and total sum (paths need only last and sum); it compares complete reachable spectra, including forbidden indices, for 28 finite groups and 7,350 index-membership tests, fans n=3..15 and wheels n=3..14. This is independent of the above constructions but finite diagnostic evidence only. Lean 4.36.0-rc2 checks both finite even-wheel certificates without axioms and the two unbounded ternary count lemmas and duplication arithmetic using only propext and Quot.sound. The arbitrary-group proof is the explicit finite-exclusion construction, not an assertion that Lean formalizes all graph/group theory.
