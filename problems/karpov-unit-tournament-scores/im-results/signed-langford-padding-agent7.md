# Signed Langford transfer and prescribed-cell padding

Agent 7, 2026-12-13. Partial results for Karpov–Karabekyan Conjecture 2; no original-solution count increment. Equal-multiplicity existence follows from a published theorem; the explicit near-tight construction and prescribed-cell applications are author-level contributions pending independent review and scoped priority.

## 1. Complete equal-multiplicity two-score family

Let the sorted degree sequence be (r-d repeated r times, r+d-1 repeated r times), r,d positive. Landau's inequalities are equivalent to r>=2d-1: the only nontrivial breakpoint is prefix r, and the sum is r(2r-1). The antidiagonal target is

    [r-d, 2r-d-1] union [2r+d-1, 3r+d-2].

Reflecting columns converts it into the displacement multiset ±[d,d+r-1]. This is exactly the signed Langford problem. A signed Langford sequence of order r and defect d pairs every signed label k with one negative index -i and one positive index j, where i,j in [1,2r] and -i+j+k=0. Thus the matching i -> j is a permutation of [1,2r], with differences i-j exactly the signed labels. Conversely such a permutation supplies the signed sequence. Jordon and Mitchell proved existence for every d>=1 and r>=2d-1. Hence C2 and C1 hold for every admissible equal-multiplicity two-score sequence.

References: H. Jordon and L. Mitchell, *Signed Langford sequences*, Discrete Mathematics 345(3) (2022), 112719, [DOI](https://doi.org/10.1016/j.disc.2021.112719). The [institutional abstract](https://digitalcommons.usf.edu/fac_publications/4133/) confirms all possible orders. The exact theorem and definition are also stated in Sibel Ozkan, CODESCO 2024, [slide 24](https://us.ticmeet.com/assets/archivos/094a99f2-2acc-435d-8458-7a375432b449/Ozkan.pdf#page=78). Brown and Jordon, Australasian J. Combin. 79(2) (2021), 234–249, [Definition 2.1, Lemma 2.2](https://ajc.maths.uq.edu.au/pdf/79/ajc_v79_p234.pdf), establish the formulation and necessary condition. The 2022 publisher full text was inaccessible, but the exact theorem was explicitly recovered from the independent presentation. This is a literature transfer, not a first proof of signed Langford existence.

## 2. Independent five-block near-tight construction

For 2d-1<=r<=3d-2 set k=r-2d+1, A=d+k and B=d-k-1. Thus k,B>=0 and r=2d-1+k. In block notation (a,b,L), assign cells (a+2t,b+L-1-t), 0<=t<L. Use

    (0,0,A)
    (2A,2r-B,B)
    (4d-2,A,k)
    (1,A+k,d-1)
    (2d-1,r+k,A).

The even-row intervals concatenate in order 1,2,3 since A+B=2d-1 and A+B+k=r. The odd rows concatenate in order 4,5 since (d-1)+A=r. Columns concatenate in order 1,3,4,5,2: starts 0,A,A+k,r+k,2r-B and final endpoint 2r. The antidiagonals of each block form a consecutive interval of length L starting a+b+L-1. The lower target interval concatenates blocks 1,4, the upper interval blocks 3,5,2. The initial lower endpoint is A-1=r-d and initial upper endpoint (including zero-length blocks) is 2r+d-1. The identities cover k=0 or B=0. This is a self-contained linear-time C2 construction for the whole near-tight range, including the orders where a perfect unsigned Langford pairing is impossible. The checker verifies 11,325 pairs through d=150. For d=1 all r also have two blocks (0,0,r), (1,r,r).

## 3. Padding any regular X-ray without changing prescribed cells

In centered coordinates, a regular odd-order board of size 2H+1 is a list of triples (x,y,z) with x+y+z=0, each coordinate using each integer in [-H,H] once. Conversion from an ordinary regular permutation p is (i-H,p(i)-H,2H-i-p(i)).

**Padding theorem.** Any such board on [-H,H] extends, retaining all its triples unchanged, to [-h,h] whenever h-H=3t with t>=2H+1. In particular every admissible triple with maximum absolute coordinate H is extendible to every h>=7H+3 congruent to H modulo 3.

Proof. Put d=H+1 and take a signed Langford permutation sigma of [1,2t] with i-sigma(i) running over ±[d,d+t-1]. For each i form

    (i-sigma(i), -(d+t-1+i), d+t-1+sigma(i)).

These triples sum to zero. Across the 2t triples every value of ±[H+1,h] appears exactly once, since h=H+3t. Include the three cyclic rotations of each triple as new columns of the regular array. Every new value occurs once in each coordinate, and all old columns remain. For the last assertion, at H>=1 one coordinate is ±H. By simultaneous negation and coordinate permutation, the triple lies on the minimum antidiagonal of the size-2H+1 board. The prior [prescribed-minimum theorem](prescribed-regular-minimum-agent7.md) supplies the core. For H=0 the singleton zero triple supplies it. QED.

The theorem retains *any* already valid finite set of prescribed triples contained in a core board, not only one prescribed cell. It makes no claim at arbitrary intermediate sizes.

## 4. Center-cell classification

A regular board with central cell p(h)=h exists exactly for h=0 or h>=3. For h=1 the residual triples would have three entries ±1 and cannot sum to zero. For h=2 each residual triple uses ±1,±2 and must contain exactly one entry of magnitude 2. But the four residual columns together must contain six such entries.

For h>=3 choose H=3+(h mod 3), in {3,4,5}. If h>=7H+3 the padding theorem applies. Otherwise h belongs to the explicit finite set of 27 core orders whose literal regular permutations are in [central_witness_agent7.json](../sims/central_witness_agent7.json). The checker verifies their center, row/column and antidiagonal conditions and exact coverage of all required small h. This finite exact base plus published signed Langford existence proves the classification.

## 5. More low-outlier C2 sequences from an interior split

Let m>=2 and 1<=r<c<=m with m+1<=s=r+c<=2m-1. Write q=s-m-1 and H=2m-s. If q=0 the prior boundary theorem applies. If q>0 and

    m-1 >= 7H+3,   m-1 = H (mod 3),

the padding theorem supplies a regular size-2m-1 board containing centered triple (r-m,c-m,2m-s). Shift the ordinary board by one in both coordinates, and add (0,0). The occupied cell (r,c) has sum s. Swapping its column with column 0 replaces diagonals 0 and s by r and c. As r<c<=m, the new sums are distinct, and the increasing target is {r,c} union ([m+1,3m-1] minus {s}). Subtracting sorted ranks gives

    (r, c-1, (m-1) repeated q times, m repeated 2m-2-q times).

This is an infinite interior-split family beyond the original two-exception construction, and its complements follow by board reflection. For example take H>=3, h=H+3t with t>=2H+1, m=h+1, r=m-H+1, c=m-1.

## 6. Frontier

All equal-multiplicity two-level sequences are covered; unequal multiplicities are not. An exact endpoint-block solver shows the simple parity-row/interval-column model fails on many unequal cases, so failure of that model is not a counterexample to C2. Study displacement multisets consisting of two nonsymmetric intervals and arbitrary prescribed triples at intermediate sizes. General C1/C2 remain open.
