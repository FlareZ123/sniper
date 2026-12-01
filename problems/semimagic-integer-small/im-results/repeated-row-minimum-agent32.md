# Exact minimum height 48 under a repeated row or column

Agent32, 2026-12-01. Partial resolution of Peter Taylor's follow-on question in [MathOverflow](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499014). The unrestricted minimum remains open.

**Theorem.** Among integer 4 by 4 semi-magic squares with a repeated row or repeated column and signed permutation support beta=10, the minimum possible maximum absolute entry is exactly 48. A witness, different from the previously known height-48 witness, is

     46   46  -43  -43
    -44  -30   37   43
    -44  -30   37   43
     48   20  -25  -37

All line sums are 6. The proof combines the previously established hyperplane characterization with an exhaustive integer search using only 61 grouped outer-row directions. It is not a heuristic search or an inference from failure to find examples.

## 1. Exact hyperplane certificate

Use the ten integral coordinates v=(top-left 3 by 3 entries in row-major order, common line sum). The 24 permutation matrices span this ten-dimensional lattice and admit the earlier determinant-one basis. A point has beta=10 precisely if it avoids all 7,813 rational hyperplanes spanned by independent nine-subsets of the permutations. The existing [certificate](../sims/verify.cpp) proves each hyperplane has a saturated permutation basis, so being on one implies integer support at most nine. Conversely beta<=9 implies membership in one of these hyperplanes (extend a smaller independent subset to nine). The new standalone replay independently reconstructs all hyperplanes by elimination modulo 65537, with exact rank by Hadamard, signed cofactor recovery, gcd-one saturation flags for every primitive normal, and verification of the known determinant-one basis. It checks all 7,813 normal evaluations on the displayed witness; none vanishes.

## 2. Symmetry and seven coordinates

Row and column permutations, transposition and global negation preserve beta and height. If a matrix has a repeated row, move the repeated rows to positions 2,3. Write their common row as m=(a,b,c,d), s=sum(m). Write the first row as u=(x,y,z,s-x-y-z). Column sums then force the fourth row to be s-2m-u, componentwise. This describes exactly every semi-magic matrix with the repeated row.

Restrict every hyperplane normal to these seven integer parameters (a,b,c,d,x,y,z), primitive-normalize it and identify opposite signs. The exact census yields 3,000 distinct nonzero forms. In particular it contains all four forms m_i and all six m_i-m_j. Thus for beta=10 all middle-row entries are nonzero and distinct. Permute columns to sort a<b<c<d. Negate and reverse the sorted row if necessary to arrange s>=0; for s=0 choose the lexicographically lesser of m and (-d,-c,-b,-a). Swapping the two exterior rows arranges u<=lex s-2m-u. No genuine solution is lost.

At height H, each u_i lies in the exact interval

    lo_i=max(-H,s-2m_i-H), hi_i=min(H,s-2m_i+H).

All four intervals must meet, and their sum must contain s. The lexicographic row swap imposes u_1<=floor((s-2a)/2), and analogously for u_2,u_3 only when all preceding coordinates are equal. Thus enumerate the sorted nonzero middle rows and then x,y,z in the induced exact intervals, enforcing u_4=s-x-y-z in [lo_4,hi_4]. These conditions are precisely the height and selected symmetry conditions.

## 3. Grouped exact forbidden-root sieve

Each restricted form has the shape beta dot m + alpha dot (x,y,z). If alpha=0 it is a pure middle-row obstruction; there are 25 such forms. Otherwise divide alpha by the gcd g of its absolute entries and choose the sign so the last nonzero coefficient is positive (change beta's sign too if necessary). Its zero condition is

    alpha_primitive dot (x,y,z) = -beta dot m/g

when the right side is integral; otherwise it is impossible on integer outer rows. There are exactly 61 distinct primitive outer directions: one ending in x, nine ending in y, 51 ending in z.

For each fixed m, group all integral right sides by their direction. A direction with last coefficient q>0 stores its right sides T as bitsets indexed by the residue modulo q and the integer quotient floor(T/q). Given previous outer entries whose contribution is t, an outer value v is forbidden precisely when t+qv is one of those stored right sides. This is obtained by reading a shifted bitset window in residue t mod q, beginning at floor(t/q)+lo. Intersect the complements for all groups ending in the current variable with its allowed interval. Enumerate the surviving entries, proceeding to the next variable. An empty mask prunes exactly, not probabilistically. At z a surviving bit is exactly an integer witness. The use of signed floor division, finite window bounds and exact interval endpoints is explicit in the replay. All masks fit within 128 bits at H<=48.

At H=47 the complete symmetry-reduced run enumerated **1,525,291** middle rows, retained **864,881** after pure-middle tests and interval feasibility, visited **3,269,485** surviving x choices and **1,772,014** surviving (x,y) choices, and performed **9,122,153** grouped final-window intersections. Every final mask was empty. Since height<=47 is a nested set, every smaller height is excluded too. At H=48 the same algorithm finds the displayed witness, whose full ten-coordinate normal evaluations are also checked directly. Transposition proves the repeated-column statement.

## 4. Further implications and limits

Any improvement over 48 must have all four rows distinct and all four columns distinct. The independent random line-minimization search in the repeated-row family found several height-42–46 points missing only one normal, but the exhaustive sieve proves none can be repaired within the same height and family. The finite theorem does not establish a lower bound of 48 for unrestricted matrices, and does not increase the original-problem count. Independent review/replay and current priority assessment are pending.

[Standalone C++17 checker](../sims/repeated-row-minimum-agent32.cpp) (g++ -O3 -std=c++17; no dependencies). Default run constructs the exact hyperplanes, validates their saturation and the witness, exhausts H=47, and finds a witness at H=48.
