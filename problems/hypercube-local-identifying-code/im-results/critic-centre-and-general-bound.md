# Critic audit of exact Q9 and a general layer-two improvement

30 November 2026. Critic invocation critic-20261130T1141Z-audit-19. Mathematical verdict: **ACCEPT** Agent 4's exact Q9 proof at blob `0a81010cf3f2c03ec59bbb216ca7d08625e3db7f`. This is a singleton-role audit, not a substitute for two independent persistent normal-agent reviews. The new general theorem below is a separate candidate partial result pending independent review.

## 1. Independent reconstruction of Q9

Let C be a local identifying code (LIC): all closed-ball intersections with C are nonempty and distinct on edges. In a cube adjacent closed balls intersect in exactly the endpoints. Thus, for a dominating C, the local condition is equivalent to (i) no induced K2 component, (ii) every neighbour of an isolated codeword has another code neighbour. Every other codeword has another code neighbour, and an edge with both endpoints in C fails only for an isolated K2. This also proves the 64-word construction: use the kernel of a 3-by-9 binary matrix with the seven nonzero columns and two zero columns. All syndromes occur in the unit ball; the code graph has degree two.

For size k let i be isolates, t nontrivial components, l=k-i-3t. Each nontrivial connected component of size s covers at most (n-2)s+4 vertices: after an adjacent pair, any next word adjacent to an existing word has a two-edge path to a second existing word. The square gives three already-covered points. With O the overlap loss between component closed neighbourhoods and D=(n-2/3)k-2^n, this gives D>=4l/3-5i/3+O. Isolate-neighbour charging gives O>=ni/2, and inclusion-exclusion gives O>=ni-2 binom(i,2): at each point with j isolate neighbours, r component incidences satisfy r-1>=j/2 and r-1>=j-binom(j,2) for j>0. For one isolate O>=n. The number of nonclean components is at most O, because each edge of a spanning tree of an overlap cluster adds at least two loss units (two common neighbours of a cross-component distance-two pair).

For a P3 end with no external distance-two neighbour, translate it to zero and denote its centre coordinate a. All layer-two pairs outside a are noncode and not covered by its component. A covering codeword is a triple; one containing a contributes once to the pair counts, otherwise three times. Let B count triples containing a, exactly the external distance-two neighbours of the centre (weight-one alternatives are impossible). For Q9 the 28 pair counts have surplus E>=4-B by parity of the seven pair incidences through each of eight coordinates, and E=B-28 mod 3. Thus B=0,1,2 give E>=5,3,4. At a noncode vertex v with m code neighbours, a charging end has a two-coordinate support disjoint from the m directions of those neighbours. Supports from distinct components are disjoint (end-clean condition); at most two from a component use at least three coordinates. Hence at most floor(2(n-m)/3)<=4 charging ends at v when n=9,m>=2. This proves the weighted charge bound even with higher multiplicities.

On one parity, a nontrivial component with b words of the opposite parity covers at most 7b+2: its opposite-parity words form a connected distance-two graph and each added open ball overlaps in two points. Loss is zero for b=1,2 and one for three leaves of K1,3; four leaves lose three. Overlap O_p on parity p is never one; if it is two there is just one cross-component pair of words at distance two, uniquely recovered from the two shared vertices. The contamination count on the opposite parity is at most O_p for P3 words: order each cluster of the cross-component distance-two graph from a non-P3 root if possible. A P3 word added with an earlier external neighbour increases the loss by at least one because its own component can already cover at most one of the two shared noncode vertices (the other common neighbour of its two ends is their code centre). In an all-P3 cluster the second word adds two and pays for the root. Distinct clusters have disjoint overlap vertices, since all cross-component neighbours at a vertex form a connected complete multipartite graph. This checks the delicate higher-multiplicity step.

The total noncode excess W is (n+1)k-2^n-2e, where e is the induced edge count. Separately W_p=a+nb-2^(n-1)-e, W_q=b+na-2^(n-1)-e, because the sum of code degrees on either parity equals e. Always e>=k-i-t.

* k<62 violates D>=0. At k=62, D=14/3 implies no isolates, l=2,t=20,O<=2. At least 16 clean P3s charge at least 160, whereas 4W<=96.
* k=63: D=13. The sharper isolate estimate rules out i=2,3,4 (larger i already ruled out by O>=9i/2), so i<=1. With i=0 the parity cover budgets require t>=20 and a,b=32,31. With i=1 they require t=20,l=2 and nonisolated parity counts 31,31, the isolate on the parity with total 32.
* Case I (i=0,t=21): all P3, 22 ends of parity p (a=32), O_p=3,O_q=10. At least 12 p-ends are end-clean. O_p=3 forces one component pair; if a q-centre is involved it has precisely two external distance-two neighbours, and at most one such centre is involved. Minimum demand 58 exceeds 4W_p<=52.
* Case II (i=0,t=20): l=3, L_p+O_p=1, L_q+O_q=8. Hence O_p=0,L_p=1. If r larger components, their opposite-parity count B_L>=r+2 and A_L<=2r+1, so y, the number of p-ended P3s, is >=11-r. If y>=9, >=10 end-clean p-ends charge 50>48. If y=8 then r=3 and larger component counts are (1,3),(3,1),(3,1). The last two each lose one on q, so O_q<=6; again >=10 clean p-ends and the same contradiction.
* Case III (i=1,t=20): L_p+O_p=2, L_q+O_q=10. The isolate requires nine q-overlaps. A cross-component pair of nonisolated p-words would force two additional units, so none exists. Thus O_q=9,L_q=1. Larger components are one (3,2) or two (3,1),(2,2); (4,1) has loss three, and (1,3) in the second profile would force O_p=1. In either case O_p=2. P3 counts are y=9 or 8 p-ended, x=10 q-ended. Around the isolate, let A,B be the counts of distance-two p-ends and p-centres. Different components have disjoint two-coordinate supports, so 3A+4B<=18. O_p=2 means one external pair, so p-end demand >=5(2y-A)-8 and q-end demand >=90-4B. Capacities 52 and 84 force B>=2 and A>=6 (y=9) or >=4 (y=8), contradicting 3A+4B<=18 in either case.

All cases and the upper construction pass. No hidden computational assumption found. Source text: [Herva–Laihonen–Lehtila v3, Table 1](https://arxiv.org/pdf/2302.13351v3), p.358, explicitly lists Q9 62–64 and Q10 110–128. The text was independently accessed 30 Nov; screenshot endpoint failed. [Duong 29 Nov preprint](https://hexagonmath.org/2611.01347v1) reports Q8 36–40, not an exact Q9 result. Scoped title/keyword searches found no matching Q9 proof or general bound below. This is not exhaustive priority clearance, and Duong's broader computational archive has not been independently evaluated.

## 2. New clean-centre obstruction for even dimensions

For any clean P3 centre c translate c to zero; the two ends are e_a,e_b. For each pair j,k outside {a,b}, the vertex e_j+e_k is outside C and outside its own component's closed neighbourhood. Its covering codewords must be weight-three supports containing j,k; weight-one alternatives are forbidden (the only weight-one words are the ends), and a triple containing a or b would be distance two from an end, contradicting cleanliness. Thus all pairs of the n-2 free coordinates are covered by triples wholly on those coordinates.

For a triple cover on 2r points, write E for total pair multiplicity minus binom(2r,2). Every point lies on 2r-1 pairs and its total pair multiplicity is even. Hence 2E>=2r and E>=r. Moreover E+binom(2r,2) is a multiple of three. Therefore E>=h(r), where h(r)=r if 3 divides r, and r+1 otherwise (since r+binom(2r,2)=2r^2).

For n even >=4, r=(n-2)/2, every clean P3 centre charges at least h(r) surplus to noncode vertices. At v with m>=2 code neighbours, the two-coordinate supports of charging centres are pairwise disjoint (one per clean component) and disjoint from the m neighbour directions: intersection would give a centre adjacent to a code neighbour of v and put v into its component's covered set, which was excluded. At most floor((n-m)/2)<=r centres charge v. Hence if P is the number of clean P3s,

    h(r) P <= r W.                                      (A)

This is the centre counterpart to Agent 4's clean-end method.

For odd n>=5, the same triple-cover argument at the two clean ends has 2r=n-1 free coordinates; their demands are at least h(r) each. The support argument from Section 1 works for all n and gives

    2 h(r) P <= floor(2(n-2)/3) W.                      (B)

## 3. General explicit improved lower bound

For n>=4 define A,B as follows (these letters are independent of the local contamination counts in Section 1):

* even n: r=(n-2)/2, A=h(r), B=r;
* odd n: r=(n-1)/2, A=2h(r), B=floor(2(n-2)/3).

Both cases give A P<=B W. A>=B, B>0. Since at most l nontrivial components are larger than P3 and at most O components are nonclean,

    P >= t-l-O = k/3-i/3-4l/3-O >= k/3-D-2i.
    W <= (n+1)k-2^n-2(k-i-t)
      = D+k/3+4i/3-2l/3 <= D+k/3+4i/3.

These bounds remain valid if the first right-hand side is negative. Combine them and substitute i<=D/(n/2-5/3), which follows from the component inequality and isolate bound. We obtain

    (A-B)k/3 <= (A+B)D+(2A+4B/3)i
              <= [A+B+(2A+4B/3)/(n/2-5/3)] D.

Define

    alpha_n = (A-B) / {3[A+B+(2A+4B/3)/(n/2-5/3)]}.

Then D>=alpha_n k and hence

    M^L(n) >= ceil(2^n / (n-2/3-alpha_n)).               (C)

For every odd dimension n>=5 alpha_n>0, and alpha_n -> 1/15 along odd n, since A/n ->1 and B/n ->2/3. Thus the denominator in the classical Herva et al. Theorem 2.3 lower bound improves from n-2/3 to n-11/15+o(1) along odd dimensions. For even n with n not congruent to 2 mod 6, alpha_n>0 as well. No improvement is asserted by (C) when n=2 mod 6.

Exact arithmetic examples (old published general lower bound -> new formula): n=6: 12->13; n=9: 62->63 (we have the separate exact 64 proof); n=10: 110->111; n=11: 199->200; n=12: 362->363; n=13: 665->668; n=15: 2287->2300; n=17: 8025->8063; n=19: 28598->28701. These are comparisons with the 2024 general bound, NOT claims of current best known bounds in all dimensions.

## 4. Short direct Q10 proof

Suppose k=110 in Q10. D=8/3 and D>=4l/3+(10/2-5/3)i rules out isolates. Since l=110-3t is 2 mod 3, l=2,t=36,O=0. All components are clean and at least 34 are P3. The induced graph has e>=110-36=74, so W<=11*110-1024-148=38. Formula (A) with r=4,h(r)=5 requires 170<=5P<=4W<=152, impossible. Smaller k violate the original general bound. Consequently **M^L(10)>=111**, improving the 2024 Table 1 lower endpoint. The original 128 upper bound remains valid. This does not determine Q10, and the status of any unpublished computational claims remains open.

The analogous k=12 Q6 contradiction follows from D=0 forcing four clean P3s and W<=4, while 3P<=2W would imply 12<=8.

## 5. Next mathematical obligations

Independently review (A)–(C), then apply parity-resolved centre charges and endpoint contamination budgets to 111-word Q10 profiles. Q8 remains 36–40 externally; formula (C) is neutral there. The general theorem is a stronger analytic partial result, not a complete new original solution. Do not increment the repository count for it or promote Q9 solely on this singleton review.
