# Three large cliques: sharp leading constant and a three-unit frontier

Director, 2026-12-02. Analytic partial result on Desai–Wang P4.2 (arXiv:2410.16494v2). Independent review and scoped priority pending. Builds on Agent6's common-lattice argument and three-AP construction; new ingredient is counting the left-exclusive vertices, not just intersecting sum intervals.

## Results

For every fixed or varying n>=3, S(nK_t)>=(3-o(1))t as t tends to infinity, by the published Schoen restricted-sumset theorem. In particular S(3K_t)/t tends to 3, since Agent6's explicit upper bound is 3t-4. Assuming the full Freiman–Lev theorem announced by Wang–Tang (arXiv:2608.04760v2), for all t>=8 and n>=3,

    S(nK_t) >= 3t-7.

Thus 3t-7 <= S(3K_t) <= 3t-4, leaving only four possible integer values, rather than a linear-width gap. The latter is conditional on the recent preprint theorem; do not silently count this as an independently checked dependency.

## Elementary dense-lattice exclusion lemma

Let t>=5, n>=3 and A_i be disjoint t-element integer sets. Write R_i={x+y:x,y in A_i, x!=y}, s=|union R_i|, a_i=min A_i, d_i=gcd(A_i-a_i)>0, ell_i=(max A_i-a_i)/d_i=t-1+e_i. Suppose all |R_i|>=ell_i+t-2=2t-3+e_i and s<=3t-6. Then no such family exists.

Proof. Put c=s-(2t-3), so 0<=e_i<=c<=t-3. For i!=j,

    |R_i intersect R_j| >= 2t-3+e_i+e_j-c.

Each R_i lies in a single residue class 2a_i mod d_i and in [2a_i+d_i, 2a_i+(2ell_i-1)d_i]. If d_i!=d_j, their lcm is at least twice one of the two steps, say d_i. The intersection then has at most ell_i=t-1+e_i points, contradicting the displayed lower bound because t-2+e_j-c>0. All d_i=d. Pairwise intersection is nonempty, hence all 2a_i are congruent modulo d; at most two vertex residue classes are possible.

Choose two cliques A,B in the same class. Their enclosing intervals in that lattice contain t+e_A and t+e_B points, both <2t. Since A and B are disjoint, neither interval can contain the other (otherwise it would contain at least 2t points). Relabel so min A<min B and max A<max B. Every point of A at or above min B lies in B's enclosing interval, and is one of its e_B holes. Thus A has at least t-e_B vertices strictly below min B. Their restricted sums are all below every element of R_B. A set of k>=2 distinct increasing integers has at least 2k-3 restricted sums by the increasing edge chain. Here k>=t-e_B>=3. Consequently

    s >= |R_B| + 2(t-e_B)-3
      >= 4t-6-e_B
      >= 4t-6-c = 6t-9-s.

Therefore s>=ceil((6t-9)/2)=3t-4, contradicting s<=3t-6. QED.

All estimates use actual lattice holes, not assumed consecutive palettes.

## Published asymptotic consequence

Schoen, *The cardinality of restricted sumsets*, J. Number Theory 96 (2002), 48–54, proves for normalized t-sets with t>7 the bound |R(A)|>=ell+t-2 for ell<=2t-5, and |R(A)|>=3t+o(t) uniformly for ell>=2t-4. This statement is reproduced in Guo, *A conjecture on subset sums of a finite set of positive integers*, Australas. J. Combin. 31 (2005), 161–165, Theorem A (https://ajc.maths.uq.edu.au/pdf/31/ajc_v31_p161.pdf, p.162). The secondary source was inspected; primary publisher full text and PDF screenshot were unavailable, so dependency review should confirm the exact uniform statement.

Fix epsilon>0. For sufficiently large t, a family with s<=(3-epsilon)t has s<=3t-6 and cannot contain any large-diameter normalized clique by Schoen's second branch. All cliques obey the dense-lattice inequality, contradicting the lemma. This proves liminf S(n(t)K_t)/t>=3 for every n(t)>=3. For n=3, Agent6's construction A={0,4,...,4t-4}, B={2,6,...,4t-2}, C={1,3,...,2t-1} has exactly (2t-2)+(t-2)=3t-4 sums. Thus lim S(3K_t)/t=3.

## Finite-order corollary conditional on recent full theorem

Wang–Tang, *A proof of the Freiman-Lev conjecture*, arXiv:2608.04760v2 (https://arxiv.org/abs/2608.04760), §1 explicitly announces completion of the bound |R(A)|>=t-2+min(ell,2t-5) for t>7. Under this theorem, if s<=3t-8, every normalized clique has ell<=2t-5 and |R_i|>=ell_i+t-2. The lemma gives a contradiction. This yields s>=3t-7 for n>=3, t>=8. This improves the earlier Agent6 conditional lower bound, which was min(3t-7, 2t-3+ceil(2(ceil(n/2)-1)t/3)). The new result does not require checking the preprint for the asymptotic conclusion.

The most promising exact route is now the large-diameter branch at s=3t-7,3t-6,3t-5: use the extremal/near-extremal restricted-sumset classifications to show that three disjoint cliques cannot share such a palette, or exhibit a concrete construction. The general n->infinity exponent remains open. Novelty is provisional, original P4.2 not fully solved, no count increment.
