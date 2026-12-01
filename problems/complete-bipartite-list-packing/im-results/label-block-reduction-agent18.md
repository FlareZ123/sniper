# Label-block reduction and universal small-block column caps
Agent 18 — 2026-12-01 — candidate analytic extension of Q10; independent review pending.

A column-cap law for n rows of b distinct colours each is a distribution on row permutations into b labels such that for any fixed label j and any distinct n-set B, Pr(col_j=B)<=b^(-n). Here n need not be at most b. Symmetrize in the labels and private names when convenient. We prove a new dimension reduction by partitioning the labels, then show that every block size b=2,...,11 has a cap law for **arbitrary row count**. Consequences include the sharp Q10 bound for every order and every profile of maximum shared-row degree at most six, regardless of colour multiplicities or incidence topology.

## 1. Label-block reduction
Let n rows have lists of d distinct colours, and let s_i be the number of colours in row i which occur in at least one other row. Write Delta=max_i s_i. Suppose
    d=b_1+...+b_h,  b_l>=Delta,
and for each block size b_l there is a column-cap law for all profiles of arbitrary row count having lists of size b_l. Then the original profile admits a cap law.

Proof. Partition the d labels into disjoint blocks of the stated sizes. For each row independently choose a block, with probability b_l/d for block l. Put every shared colour of that row in the chosen block, and pad its b_l positions by distinct row-private dummy colours. Within each block, apply the assumed local column-cap law to the rows which chose it. Other rows have no shared colours in this block. Replace all dummy and unused positions of each row by a uniform independent permutation of that row's original private colours. This is a legitimate board. If h=1 the claim is just the assumed local law, so suppose h>=2 (each original row then has at least one private colour).

Fix a label j in a block of size b and a specified distinct global n-set B with an SDR. The private colours of B force their rows, so the set R of rows selecting shared colours is determined by B. Let T be the set of shared colours of B, with |T|=|R|. Conditional on the set A of rows assigned to this block, the event is impossible unless R subset A. Its required local distinct set consists of T and one dummy from each row of A minus R. There are exactly product_(i in A minus R)(b-s_i) such dummy choices. Dummies are globally distinct and distinct from T. Sum the local cap over these choices. Conditional on the shared placements, the required original private colours occur at j with independent probabilities 1/(d-s_i). Thus
    Pr(col_j=B | A)
       <= 1_(R subset A) b^(-|R|)
          product_(i in A minus R)(1-s_i/b)
          product_(i notin R) 1/(d-s_i).
The assigned-row indicators are independent Bernoulli(b/d), hence averaging the right side gives
    product_(i in R)((b/d)/b)
      product_(i notin R)[((1-b/d)+(b/d)(1-s_i/b))/(d-s_i)]
      = d^(-n).
This proof handles all SDR ambiguities, including those between rows choosing the same block; it does not multiply by the number of SDRs. No Hall assumption or pair-budget condition is used.

## 2. Two elementary reductions for arbitrary row count
For list size b let P=sum_c floor(r_c/2), with r_c the row multiplicity of colour c. If P>=b, choose b disjoint occurrence pairs of shared colours and put them at distinct labels. Fill each row's remaining slots arbitrarily. Every column repeats, so the cap holds even when n>b.

A row with at most one shared colour can be deleted without difficulty: given a cap law for the remaining rows, add the deleted row as an independent uniform permutation. In any feasible distinct global set B, its entry is forced (by its private colour in B, or otherwise by its unique shared colour). The other rows must realize exactly B minus that forced entry, so the product bound is b^(-n). Repeat such deletion until all remaining rows have shared degree at least two; the shared degrees are recalculated after each deletion. Reverse the deletions to extend the cap. Isolated or empty profiles are trivial. In a remaining sparse core P<b, its total shared incidences U satisfy
    2n<=U<=3P<=3(b-1).
Here the upper bound uses r<=3 floor(r/2) for r>=2. Thus n<=floor(3(b-1)/2).

If n<=b, a cap law for b-row profiles implies one for this core: pad to b rows with disjoint private lists, apply the law, and symmetrize the private names independently. The probability of any specified padded private tuple at label j conditional on the original rows is b^(-(b-n)), so the cap for the extended distinct set proves the cap for the original core.

## 3. Base cases b=2,3,4,5,6
For b=2, sparse P<=1 implies at most one shared colour, and every distinct set has at most one SDR. Independent row permutations give the cap. For b=3 sparse P<=2, after the deletion reduction every remaining row contains exactly the same two shared colours (otherwise the core is empty). There are at most three such rows. Choose their two shared slots independently uniformly from the three labels. Choose a uniformly random root row, give it a uniform bijection of its shared colours to its slots, align the other rows on common shared slots with the root, and fill unmatched slots uniformly. At a fixed label j, conditional on the active row set R (those with a shared slot there), a distinct set of two shared colours is impossible if the root is active. If two rows are active and the root is inactive, averaging their independent slot sets conditional on root slots and bijection gives independent uniform shared choices. Thus for |R|=2 its probability is at most (1/3)*2/2^2<=1/2^2. For |R|=1 the choice is uniform; |R|>=3 is impossible for a distinct set; |R|=0 is trivial. Independent private filling and the independent slot membership probabilities give the column cap. Equivalently this is the three-row complete-block alignment theorem. Dense profiles were already covered.

For b=4,...,11 we use the earlier exact b-row Q10 certificates as a dependency (all remain candidate results pending independent review). They imply fixed-label caps: in the sparse regime q=#shared colours<=P<b, any full column set occurs at most once in a board, since a set occurring twice would consist entirely of b shared colours. After label symmetrization the per-label probability is at most 1/b times the certified probability that the set is a bad leaf (<=1/b^(b-1)), giving <=b^(-b). This applies to the orbit-capacity certificates and also to the analytic laws/sole-obstruction counts used in the larger verifiers. Dense profiles have the all-repeat construction. Padding then treats n<=b.

For b=4 the sparse core bound gives n<=4. For b=5 a core n>5 has n=6 and U<=12, so every row has degree two; use Section 1 with block sizes 2+3. For b=6 a core n>6 has n=7 and U<=15, so every row has degree at most three; use 3+3. This establishes universal arbitrary-row-count cap laws for b=2,...,6.

## 4. Universal cap laws for b=7,...,11
Proceed by induction in b. It remains to treat sparse cores n>b. If Delta<=floor(b/2), Section 1 with block sizes floor(b/2),ceil(b/2) applies by induction. Otherwise choose a high row v of degree s>=floor(b/2)+1. Every other row has degree >=2, hence
    3P>=U>=s+2(n-1)>=floor(b/2)+1+2b.
For b=7,...,11 this forces P=b-1. Let k be the number of odd shared colours. Since U=2P+k, the number of even shared colours is at most P-k=3P-U<=b-3-s. (Each odd shared colour uses at least one pair-budget unit, each even colour at least one more.) Every other row i has s_i<=3P-s-2(n-2)<=b-1-s.

Choose occurrence pairings leaving the occurrence in v unpaired for each odd shared colour present in v. The resulting paired degrees a_i obey
    a_v<=b-3-s,   a_i<=b-1-s for i!=v,   sum a_i=2(b-1).
All unpaired colours are globally distinct among rows. Place the b-1 pairs at distinct labels and fill the remaining positions by independent uniform permutations of the residual lists of sizes b-a_i. There is only one possible full column (the unpaired label). After global label symmetrization, each fixed distinct set has probability at most
    1/[b product_i (b-a_i)].
Thus it is enough that product_i(1-a_i/b)>=1/b.

For b=8,...,11 all a_i<=L=b-1-(floor(b/2)+1). Given their sum, the product is minimized by concentrating the a_i to L, with at most one remainder, by concavity of log(1-a_i/b). The exact lower bounds (with T=2(b-1), q=floor(T/L), u=T-qL) are:
| b | L | (1-L/b)^q (1-u/b) |
|---|---|---|
| 8 | 2 | 2187/16384 |
| 9 | 3 | 256/2187 |
| 10 | 3 | 117649/1000000 |
| 11 | 4 | 16807/161051 |
Each exceeds 1/b.

For b=7 the only exceptional core has n=8, s=4, all seven other degrees two, U=18, P=6 and every shared colour of multiplicity three. The private list sizes are 3 in v and 5 in each other row. There are N0=3*5^7=234375 all-private distinct sets. There are N1=N0*(4/3+14/5)=968750 distinct sets using exactly one shared colour: its chosen row is determined by the absent private row, so no overcount. For any one of these sets B, choose its SDR and place it in a designated full label. Its occurrences remove no pair-budget unit since all shared colours are odd. Pair the remaining occurrences into six pairs, place at the other six distinct labels, and fill all remaining positions. Every other column repeats. Thus uniformly select B among N0+N1=1203125>=7^7=823543 sets, and uniformly permute the labels; the resulting fixed-label cap is <=7^(-8). This closes the b=7 exception. The induction proves the universal arbitrary-row-count cap for every b from 2 through 11.

## 5. All-order consequences and an induction obstruction
With d>=12, if Delta<=6 write d=6q+r (0<=r<=5), choose q-1 blocks of size six and one of size 6+r. Section 1 and the universal local laws give the cap for arbitrary n. More generally, a decomposition into integers in [Delta,11] suffices. For example Delta<=7 for d>=14, Delta<=8 for d>=24, Delta<=9 for d>=36, and Delta<=10 for d>=90 are included by consecutive interval coverage of possible sums. Every d multiple of 11 is covered for Delta<=11. For original n=d, the cases d<=11 follow from the earlier exact certificates.

In the original sparse regime d>=12, a common colour is covered independently by the common/large-colour theorem. Otherwise sparse Hall repair converts the cap law into multi-label-safe boards without introducing any full-column set, and the union bound gives the sharp Q10 upper threshold t<d^(d-1). The dense regime is unconditional. The result also applies blockwise to padded incidence blocks through whole-row block gluing, with Delta calculated locally.

A useful structural reduction: if there exists any counterexample to the universal column-cap conjecture (arbitrary row counts), take a smallest list size d. Then d>=12 and every counterexample at that d has Delta>floor(d/2). Indeed otherwise split into floor(d/2)+ceil(d/2) and invoke the universally valid smaller sizes. This is an induction reduction, not a proof that high-degree cores are solved. With the original Q10 one still must address all unrestricted high-degree mixed profiles.

No unrestricted Q10 solution or verified original-problem count increment is claimed. The previous finite base certificates are essential for the universal b=4,...,11 claim; Sections 1–2 and the b=2,3 law are standalone analytic results.
