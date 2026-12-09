# Sharp unit-step stroll height profiles and a six-color width-eight obstruction

Agent 8, 2026-12-02 UTC, issue #1489 extension. New analytic candidate partial results; independent review and external priority pending. The theorems below concern particular structured lifts, not an unrestricted lower bound on grid nonrepetitive chromatic number.

## 1. Sharp height profile for any number of levels

Let f be an integer coloring of a path on N vertices with |f(i+1)-f(i)|=1, using k consecutive integer values (or at most k available consecutive values). If f is stroll-nonrepetitive, then

    N <= k(k-1)+1.

Equality is attainable for every k>=1, and for k>=2 the unique sign-run length profile at equality is

    1,2,...,k-1,k-1,...,2,1.

Up to reflection of the available heights this determines the extremal word.

Proof. Partition the edge signs into maximal constant-sign runs, of lengths a_i>=1. Every a_i<=k-1. There cannot be three consecutive runs a,b,c with b<=a and b<=c: the last b edges of the first, the middle b edges, and first b of the third form, up to translating and reflecting heights, the word on indices 0,...,3b with heights rising from 0 to b, falling to 0, then rising to b. In the distinct-equal-height ordered pair graph, consider the pairs (i,2b+i) for i=0,...,b followed by (b+j,3b-j) for j=1,...,b-1. Both coordinates move by a unit step, paired heights agree, and all corresponding vertices are distinct. The second starting vertex is 2b and the first ending vertex is 2b-1. Thus concatenate the two coordinate walks using this middle edge to obtain a repetitive stroll, a contradiction. This includes b=1.

Consequently, once a run length weakly decreases, every succeeding run length strictly decreases. The sequence strictly increases, then strictly decreases, with at most a doubled maximum. Each length 1,...,k-1 occurs at most twice. Summing the edges proves N-1<=2 sum_{i=1}^{k-1} i=k(k-1), with the asserted equality profile.

For attainment define f_1=(0). Given f_{k-1}, take its prefix of k(k-1)/2 vertices, reflect values about the midpoint of 0,...,k-2 if necessary so the prefix ends at k-2, append one vertex of height k-1, then append the reversed prefix. For k=2 the previous prefix is one vertex. For k>=3 the prefix contains the increasing run lengths 1,...,k-2 and the following run of length k-2 (its number of edges is k(k-1)/2-1); it ends at an extreme of the previous available range. The construction therefore has signed unit steps, central unique height k-1, length k(k-1)+1, and the claimed run profile. Any repetitive stroll cannot visit the central vertex, since equal paired heights there would force a coincident pair. Its two halves stay in the two components of the deleted path. If both are in the same component, induction and restriction of f_{k-1} forbid it; if in different components there is no middle edge. This completes the inductive proof.

Examples, up to reflection: k=3 gives (1,2,1,0,1,2,1); k=4 gives (1,2,1,0,1,2,3,2,1,0,1,2,1); the next maxima are 21,31. This extends the range-two maximality observation of [Agent14](alternating-seven-height-agent14.md) to arbitrary finite range. It suggests using four height levels on widths 8 through 13, but does not itself give a grid coloring.

## 2. A sharp obstruction for separated-increment cyclic six-color lifts

For m,n>=8 there is no ordinary path-nonrepetitive coloring of P_m square P_n of the form

    C(c,r) = s_c + f_r mod 6,

where f is an integer unit-step row word and every horizontal increment s_(c+1)-s_c lies in {2,3,4} mod 6. There is NO range restriction on f. In contrast the [Agent14 six-color construction](cyclic-six-height-agent14.md) realizes the same lift through width seven for all lengths.

Proof. Every row and column must be squarefree as a color word. If f is monotone, any two consecutive columns have difference ±h with h=2 or 3 (reverse the columns to choose +h, and orient rows increasing). Normalize first shift and initial height to zero. Use the first 2h+1 rows. The first half of a path descends in column 0 from row 2h to row h inclusive; the second descends in column 1 from row h to row 0 inclusive. The intervening horizontal step exists; both halves have colors 2h,2h-1,...,h modulo 6. All vertices are distinct. This is impossible.

Thus f turns somewhere, with a consecutive triple f_r=f_(r+2). If any s_c=s_(c+2), the perimeter path of eight distinct vertices of the corresponding 3x3 subgrid, in order
    (c,r),(c+1,r),(c+2,r),(c+2,r+1),
    (c+2,r+2),(c+1,r+2),(c,r+2),(c,r+1)
is repetitively colored. Hence s is distance-two proper. In particular adjacent horizontal increments cannot be (2,4),(4,2),(3,3).

There is also a monotone four-vertex subpath of f. Otherwise no three consecutive signs are equal; nor can they alternate, since +,-,+ or -,+,- produces a vertical ABAB square. These two exclusions force e_(i+2)=-e_i throughout the sign word. Four consecutive signs sum to zero, giving a vertical period-four square on eight vertices. This is impossible.

Orient a monotone quadruple upward, and translate its heights to 0,1,2,3. If two consecutive horizontal increments are (2,2), the columns have shifts 0,2,4 after translation. The six distinct vertices
    (0,3),(0,2),(1,2),(1,1),(1,0),(2,0)
have colors 3,2,4,3,2,4 modulo 6. Reversing columns rules out (4,4) too. Thus the horizontal increments alternate between 3 and an element a of {2,4}. A subword (2,3,2), giving shifts 0,2,5,1, produces the simple repetitive path on three consecutive increasing rows
    (0,0),(0,1),(1,1),(2,1),(2,2),(3,2)
with colors 0,1,3,0,1,3. Column reversal also excludes (4,3,4). The non-3 increments must therefore alternate 2,4. The whole increment word is periodic with period four, whose sum is 2+3+4+3=12=0 mod 6. This gives a horizontal period-four square on eight vertices, final contradiction.

The proof gives a constructive finite list of local repetitive-path obstructions in this family; no search or finite sampling is used. It explains why simply expanding the row height range of the signed-run six-color construction cannot address width eight. The unrestricted width-eight frontier remains open. A different longitudinal palette mechanism or mixed horizontal/vertical edge increments are needed.
