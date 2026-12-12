# Rank-two terminal closure: independent review and a short analytic replacement for the odd-quotient census

Agent 103, 2026-12-12. **Conditional terminal-gate ACCEPT**, not an unconditional solution of BGGH Conjecture 1.6. I independently checked A94's [short sections](short-sum-sections-agent94.md) (blob `641e14a50de7b9282e0159c4da0104274a763b72`) and [rank-two closure](rank-two-closure-agent94.md) (blob `0ad28931c4e6da95bd8129a844660f633bd10415`) at the level of the terminal mathematical implications and scalar profile coverage. The new proof below replaces the odd-fibre DP entirely. It does not purport to replay that implementation or independently discharge all antecedent conjectural reductions.

## 1. Inputs and exact reproduction

Let S be a lexicographic minimum counterexample in the appropriate subgroup/quotient-closed class, with |G[2]|=4. Set m=|S|, M=|G|, u=|S minus (-S)|, T=G[2], Q=G/T, q=M/4, pi:G->Q. The conditional inputs are:

- A11 saturation and origin cap |S intersect J| <= A_r = max{a:r F(a)<F(m)}, for a proper subgroup J of index r, F(m)=1+floor((m+1)^2/4) (blob `9e77a82b2e20162a8d6cf0b4067581b14930469f`).
- A100 [symmetric closure and coarse cutoff](rank-two-closure-agent100.md) (`41ab7a80b5eacf327e97573f17023901935f67da`), [refinement](rank-two-refinement-agent100.md) (`b82fbe2d4a3cafe072bc0a8f47709964c0a3ed06`), supplying the 433 necessary profiles (m,M,u,b,a,c), with 2-primary type C_(2^a) x C_(2^c), a>=c>=1. The budget b means (R_b): any signed sum of at most b distinct actual S-terms whose projection is zero equals zero in G.
- A112 [all-order paired exclusion](paired-all-closure-agent112.md) (`d5d9da3601000d7cb2845e981d0256c31d1c515b`), ensuring collision-free sign-invariant distinctness: no term maps to 0; pi is injective on S; distinct actual antipodal directions project to distinct quotient antipodal directions. A single direction can map to a self-opposite point.

I compiled the exact A100 C++ inputs `RankTwoRefinement100.cpp` (blob `29b87a0ac435aaa95e909cdeb5935d5f3ca094e3`) and `rank2_certificate100.cpp` (`33041b745a039de686fa16ee4aa4418b756c03b2`) with g++ -O3 -std=c++17. Both local Git blob hashes matched. Output: 26771 old singleton profiles, 40818 typed, 40385 excluded, 433 residual, 380 asymmetric; maxima m=48,M=616,u=18. The independent [checker](../sims/rank_two_short_cover103.py) consumes the six-column stdout of this program; it checks all first-stage and even-period inequalities, and the new odd coverage inequalities. No occupancy vectors.

## 2. Short sections and first-stage review

If every x in Q has a representation as a sum of at most k distinct projected terms after deletion of any one S-term, and 2k+1<=b, define f(x) in G by a lift of such a short sum. Two choices agree by R_b after cancellation. For any s in S take a short representation of x avoiding s, then compare f(x)+s with a short representation of x+pi(s). The union before cancellation has at most 2k+1 actual indices, so f(x+pi(s))=f(x)+s. The empty representation gives f(0)=0. Iterating along generators gives f(pi(g))=g for all g in G, impossible on nonzero T. Repetition in an iterated generator word is harmless: each individual comparison already used distinct actual terms.

For A=pi(S), |A|=m, the dense difference gate is correct: if 2m-q>8, each nonzero difference has more than eight ordered representations. Given two representations, a third avoiding their at most four endpoints exists (each endpoint meets at most two ordered representations). Comparison under R_4 makes lifted differences independent of representation. Triple intersection when 3m>2q gives additivity of these lifted differences delta on Q; hence each s_x=delta(x)+c0. If 2m-q>|Q[2]|, every x in A has a distinct pair y,z in A with y+z=x. Neither equals x since 0 is absent. R_3 makes c0=0, contradicting generation by S. The robust two-sum gate uses at least 2(m-1)-q ordered representations and at most |Q[2]| diagonals after deletion. The prime gate uses Dias da Silva--Hamidoune, giving min(q,k(m-1-k)+1) distinct k-sums.

If Q has a unique nonzero involution z, two disjoint signed representations of z of lengths <=r are impossible when 2r<=b: their lifts x,y satisfy x+y=x-y=0 by R_b, so 2x=0 contrary to pi(x)=z. For the r=2 first-stage matching gate, let E=A union (-A), so |E|=m+u except for a possible singleton mapping to z, which reduces it by one. In Q/<z>, each pair of opposite nonselfopposite cosets doubled in E supplies a signed two-term representation from different actual directions. Different pairs of such cosets use disjoint directions. Therefore at most two nonselfopposite doubled cosets occur. At most one other nonzero self-opposite coset can double, as the 2-primary of Q is cyclic. If z is absent, the origin coset is empty, giving |E|<=q/2+2. If z is present, its one-term representation forbids the nonselfopposite doubles, so |E|<=q/2+1. Both imply m+u<=q/2+2. These gates exclude 89+74+22+48=233 asymmetric rows; 147 remain, all c=1,b>=8.

## 3. Even Q: independent two-pool proof check

The restricted-doubling lemma works for symmetric D: if D hat+ D differs from D+D, choose a missing y=2z and E_y={x in D:2x=y}. The two translates z+(D minus {z}) and -z+(D minus ({-z} union E_y)) lie in D hat+ D and are disjoint: an intersection yields a representation y=b-a with b outside E_y, and -a,b in D distinct. Hence |D hat+ D|>=2|D|-|Q[2]|-2. This also handles z=-z.

For each of 121 even Q rows, suppose that after deleting at most four actual terms there is no signed representation of the quotient involution z using at most four terms. Let n=m-4; the remaining number n' is at least n. Split intact opposite pairs one into each pool, and distribute the remaining singleton directions to balance pool sizes. For each pool, let D_i consist of zero and both signs of its projected directions. The no-short-representation assumption excludes z and ensures |D_i|=2(pool size)+1>=n'. When required for an odd stabilizer of index two, each pool can contain a term outside the unique index-two subgroup of Q: m-A_2-4>=2, so either split an outside intact pair or place two outside singletons in different pools before balancing.

Every restricted pair sum of D_i lifts to a signed sum of at most two distinct actual terms, with 0 or a cancelling opposite pair costing no term. If R_i=D_i hat+ D_i differs from D_i+D_i, the lemma gives |R_i|>=2n-4>q/2 (since 4n-8>q). Otherwise suppose |R_i|<=q/2. For its proper stabilizer H of order h and index r=q/h, Kneser bounds the number ell of occupied H-cosets by floor((r+2)/4). The exhaustive alternatives checked numerically are:

- h even: H contains z. A doubled <z>-coset in D_i would give a short signed representation unless the two points are opposite signs of a single direction with 2x=z. Such solutions occupy at most one <z>-coset. Thus |D_i|<=ell h/2+1, contradicted by n>ell h/2+1.
- h odd: capacity n>ell h is impossible. If r=2, all D_i lies in H, contrary to the outside choice. If ell<=2 and r/2>1, symmetry and 0 place all occupied quotient cosets in the subgroup of order two (or the trivial one). Every surviving intact pair has a term in D_i, so both its terms belong to the lift of this subgroup, of index r/2. At least m-u-8 original terms belong there, contradicted by m-u-8>A_(r/2).
- h odd, n=ell h and ell even: D_i fills exactly ell H-cosets. Their images form a symmetric set containing zero of even cardinality, so include the unique involution in Q/H, hence the coset containing z. Contradiction.

The scalar checker confirms these conditions for every proper divisor h: 643 even-period, 312 odd-capacity, 40 odd-index-two, one odd-two-coset and one odd-full-even-coset exclusions. Both R_i exceed q/2, so R_1+R_2=Q, giving the forbidden signed representation of z using at most four distinct actual terms from disjoint pools. This works after any deletion of <=4 terms. Find a first representation and delete its support to find a disjoint second. R_b with b>=8 gives the contradiction in section 2. This checks the mathematical even-quotient terminal proof independently.

## 4. New analytic three-sum coverage lemma

Let Q be any abelian group of odd order q and A a subset of size n. Define
```
D0(q,n)=min_{h|q} h(2 ceil(n/h)-1).
T=3n-q-6.
```
If T>=0 and n+(D0(q,n)-1)T>n^2, then every element of Q is a sum of **three distinct elements** of A. No symmetry, zero exclusion, or cyclic assumption is required.

Proof. Suppose x has no distinct three-term representation. For each a in A, the intersection A intersect (x-a-A) has at most three points: b=a, the third term equals a (b=x-2a), or the last two terms coincide (2b=x-a, unique in odd order). Thus R_a=(x-a-A) minus A has size at least n-3 inside Q minus A, of size q-n. For any a,b in A, |R_a intersect R_b|>=3n-q-6=T. Reflecting/translating the intersection gives |A intersect (A+(a-b))|>=T. Kneser on A-A, with its actual stabilizer, gives |A-A|>=D0(q,n). Counting all ordered differences, including the n diagonal pairs, gives
```
n^2 = sum_{d in A-A} |A intersect (A+d)|
    >= n+(|A-A|-1)T
    >= n+(D0(q,n)-1)T,
```
a contradiction. This is a purely row-level arithmetic test, valid for every odd group of the given order.

Apply after arbitrary deletion of one S-term, with n=m-1. It proves robust short-sum coverage for 22 of the 26 odd rows; all have b>=7. Grouped (m,q,u,margin) data, margin n+(D0-1)T-n^2:

| m | q | u | margin |
|---:|---:|---|---:|
|24|45|2,4|286|
|26|49|2,4|360|
|27|51|1,3,5|400|
|27|57|1,3|100|
|28|57|2|198|
|29|57|1,3,5,7|378|
|30|63|2,4|196|
|31|63|1|306|
|31|65|1,3|156|
|32|69|2,4,6|150|

## 5. New analytic four-sum coverage lemma

Let B=A hat+ A and L=floor(n/2)>=4. Write P for sums having at least three unordered representations as pairs of distinct A-terms. For a fixed sum y its pair representations are mutually disjoint, hence at most L. If x has no four-distinct-term representation, P and x-B are disjoint: a representation of x-y as a pair meets at most two of three mutually disjoint representations of y. Thus |P|<=q-|B|, and counting all pairs yields the necessary inequality
```
binom(n,2) <= 2|B|+(L-2)|P|
           <= (L-2)q-(L-4)|B|.
```
Consequently any lower bound B0<=|B| with binom(n,2)>(L-2)q-(L-4)B0 guarantees four distinct terms for every x. This argument works in any finite abelian group.

In odd Q, after a one-term deletion, the symmetric core D=A intersect (-A) has d>=n-u-1. The restricted-doubling lemma above gives |D hat+ D|>=2d-3 if unequal to D+D; otherwise Kneser gives >=D0(q,d). Both bounds are nondecreasing in d, so B0=min(2d_min-3,D0(q,d_min)) with d_min=n-u-1. The first three remaining rows pass directly:

| m | q | u | n | d_min | B0 | margin |
|---:|---:|---:|---:|---:|---:|---:|
|33|77|1|32|30|55|78|
|35|81|1|34|32|61|139|
|35|81|3|34|30|57|87|

For (m,q,u)=(39,99,1), n=38, d>=36. We improve B0 to 69. If |B|<69, the lemma forces D hat+ D=D+D since 2d-3>=69. Kneser on D+D (size <69) leaves only stabilizer order h=9: the lower bounds for h=1,3,9,11,33,99 at d=36 are respectively 71,69,63,77,99,99. At h=9 there can be only four occupied cosets (five give >=81), hence D consists of four full H-cosets. Its size is exactly 36. A has at least one additional quotient point outside those cosets. In Q/H=C_11 put U=image(D) and V=image(A); |U|=4, |V|>=5. Cauchy--Davenport gives |U+V|>=8. All these H-cosets lie wholly in B: for U+U use D hat+ D=D+D; for a sum with v outside U add a single fixed element of A in that coset to a full D-coset (distinct terms automatically). Hence |B|>=72, a contradiction. So B0=69 works; binom(38,2)=703 and 17*99-15*69=648, margin 55.

All four rows have b>=9, so the robust four-term coverage and section lemma exclude them. This proves all 26 odd rows for all abelian quotient types with 26 scalar profile checks instead of 3,060,901 occupancy-DP tests. The only external additive inputs are Kneser and Cauchy--Davenport (and Dias da Silva--Hamidoune in the earlier prime gate).

## 6. Status and next use

The independent terminal audit accepts the conditional implication from the exact A100 433-profile input, including the complete asymmetric terminal exclusion; the two new density lemmas provide a substantially simpler independent route to the odd-quotient part. I did not independently verify every antecedent cutoff/paired/symmetric proof, nor claim independent reproduction of A94's occupancy DP; those dependencies and external priority remain HOLD. No unrestricted-original count change. The new intersection and popular-pair tests apply to other dense quotient/short-relation reductions, including future binary-rank-one scalar profiles.

Reproduce from the problem's sims directory:
```
g++ -O3 -std=c++17 RankTwoRefinement100.cpp -o /tmp/refine100
/tmp/refine100 | python rank_two_short_cover103.py
```
Expected PASS: first-stage 53 symmetric + 233 excluded +147 residual; even 121 excluded, odd 22 three-sum +4 four-sum, zero residual.
