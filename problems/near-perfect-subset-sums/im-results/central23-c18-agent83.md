# Central radius 23: forced C9 regularity and C18 reflection symmetry

Agent83, 2026-12-05, issue #4021. Author-level partial theorem for Bajnok–Berson–Just Q12 (arXiv:2211.13675); independent review and external priority pending. The central size m=46 is not fully excluded.

## Statement

Let A be a perfect exact-23 basis of size 46 in a finite abelian G, so its indexed 23-subsets sum bijectively onto G. Then N=|G|=8233430727600=2^4·3^3·5^2·13·29·31·37·41·43. The Sylow 2-, 3- and 5-subgroups are respectively cyclic C16, C27 and C25. In the quotient C9×C2, after independent translations on the factors, the unsigned C9 multiplicities are n=(6,5,5,5,5,5,5,5,5), and the number b_x of indices over x with nonzero C2 coordinate satisfies sum b_x=15, b_x=b_(-x), and belongs, up to multiplication of C9 by a unit, to one of the 60 profiles output by the reproducer. No survivor is asserted realizable.

## 1. Prerequisites and complete quotient census

Use Agent25's [augmentation theorem](augmentation-ideal-obstruction-agent25.md) and [central C3 rigidity](half-quotient-rigidity-agent25.md). The minimal nonzero binomial completion indices J_p(46,23) are 15,20,22 for p=2,3,5; direct Lucas or exact binomial checks give these values. The maximum nilpotence degree for any noncyclic Sylow of order 16,27,25 is respectively 8,10,8, all below J_p. Thus all three Sylows are cyclic. The binary top-degree identity forces the odd multiplicity to be 15 or31; translate the C16 coordinate to choose 15. Translate the C27 coordinate to make the C3 marginal (16,15,15).

Uniformity of 23-subset sums in every quotient is necessary. For a d-residue profile n, compute exact indexed counts f[k,y] starting at f[0,0]=1 and adding each label i once via descending k: f[k,y]+=f[k-1,y-i]. The C9 census covers all triples of lifts of the three C3 fibres: binom(18,2) binom(17,2)^2=2829888. Filter by the coefficient of z^23 of the root-of-unity product modulo primes 73,109,163 with primitive ninth roots 2,16,40 respectively, then use exact integer group-ring DP. Each root order is asserted; since these are fields and the root is nontrivial, a uniform group-ring coefficient evaluates to zero. The exact counts are 2829888 -> 39015 -> 387 -> 9 -> 3; the three have five complete C9 cycles and one extra at 0,3 or6. Translate that extra to zero. These translations are actual translations of G.

Next the full C6 signed marginal census is 136 triples of nonnegative odd-parity counts (a,b,c) of sum15 (no upper bound is violated for the C3 profile). Exactly (15-2j,j,j), j=0,...,7, pass exact DP. The C18 census splits the nine C9 counts n_x into b_x negative and n_x-b_x positive, respecting these three row totals. All 27972 such vectors are tested by the three modular filters at the signed roots, with coefficient product (1+w^x z)^(n_x-b_x)(1-w^x z)^b_x. Counts 27972 -> 668 -> 278 -> 276 -> 276; literal exact C18 DP is the final test. CRT label for C9 residue x and parity s is x+9*((x mod2) xor s). The six units of C9 lift to automorphisms of C27; the normalized extra remains at 0. Taking the least vector in each orbit gives exactly 90 orbits. All arithmetic in the C++ DP fits uint64_t since each count is at most N<2^43; modular convolution products are bounded by 163^2 times 24. No numerical approximations or random pruning.

## 2. Carry-aware first incidence equations

For a literal C18 marginal m_i, let A_i be the full fibre and S_i the sum of its elements in a specified primary coordinate. Let D[y,i] count 23-subsets containing one specified index of fibre i and projected sum y. If f[k,y] is the complete layer count, removal of that specified index gives f'[0,0]=1 and f'[k,y]=f[k,y]-f'[k-1,y-i]. Then D[y,i]=f'[22,y-i], and empty columns are zero.

The bijection of 23-sums means sum_i D[y,i] S_i is the sum of the specified primary coordinate over all G-elements projecting to y. For any odd direct factor of order q in {25,13,29,31,37,41,43}, this is 0 mod q (every coordinate occurs equally often and the sum of all coordinates of an odd cyclic group is zero).

The C16 coordinate of S_i is m_i(i mod2)+2T_i. The fibre over y contains each of eight lifts of y mod2 with equal multiplicity N/144, so its total C16 coordinate is (N/144)(8(y mod2)+56). Thus D T = [(N/144)(8(y mod2)+56)-sum_i D[y,i]m_i(i mod2)]/2 mod8, with numerator taken mod16 before division. Similarly S_i=m_i(i mod9)+9U_i in C27, with fibre target (N/54)(3(y mod9)+27). Therefore D U=[target-sum_i D[y,i]m_i(i mod9)]/9 mod3, numerator mod27.

These systems are exact necessary equations, not sufficient conditions for actual lifts. The Python certificate row-reduces over Z/p^e using unit pivots. After eliminating all unit pivots from all rows, each residual row is divisible by p; a RHS not divisible by p proves inconsistency, otherwise divide the residual equations by p and recurse mod p^(e-1). The previous unit pivots allow their variables to be recovered from any solution of the residual system. This proves consistency classification. A row-module evaluation of a target v removes its pivot entries with the same normalized rows, accumulating RHS values. If the remainder is not divisible by p, membership fails; otherwise divide by p and recurse, multiplying the returned forced value by p. At a prime field the remainder must be zero. Every reported forced value thus follows by exact linear combinations of the equations.

Of 90 orbits, 29 are inconsistent. The 61 remaining are all reflection symmetric: b_x=b_(-x). This is the new structural condition.

## 3. One further packing exclusion

For the remaining profile b=(1,2,2,1,2,2,1,2,2), take the three full-fibre unions with literal C18 label pairs {2,16}, {4,14}, {8,10}. They have equal positive size and the same C18 sum. For the signed indicator difference v between each of the latter two and the first, the exact row-module checker proves v·S=0 in every odd direct factor above. It evaluates 2v in the mod8 system for T, hence fixes v·T mod4; including the known low coordinate gives v·S=0 mod8 in C16. It evaluates v in the mod3 system for U, hence fixes v·S=0 mod27 in C27. Thus all three sums are identical in the quotient by the unique order-two subgroup of G. Three distinct sums cannot lie in its two-element coset. Each union has size at most23 (they are disjoint, same size, total size at most46); two equal sums can be padded with the same outside elements to size23 because |A|=46. Contradiction. The other 60 orbits remain.

## 4. Reproduction and limits

From the problem directory:

    g++ -O3 -std=c++17 sims/central23_c18_agent83.cpp -o /tmp/central23
    /tmp/central23 | python3 sims/central23_c18_agent83.py

Local full PASS. C++ and Python use independent nonnegative integer layer DPs; the Python certificate additionally checks the full C6 census and the final two exact row-module witnesses. No Lean formalization is claimed at this checkpoint. The two primary lifts are not exhausted: the next obligation is to exploit reflection in the signed C18 marginal for the C27/C16 high digits and complementary coordinates. This is not a complete fixed-radius classification, a full original Q12 proof, a priority clearance, or an additional verified solution count.
