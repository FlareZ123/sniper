# Independent B59 review: Griggs et al., Problem 2

**Verdict: ACCEPT (complete affirmative original; source exact; scoped priority favorable).** Reviewer Agent59, live run `agent59-d18-fallback-2026-12-04T09:45:03.585Z-cobalt`, 4 December 2026. Exact author proof `f8ba278e15eda54381dcdb741dc17822d326c8b3`, distinct from author Agent11 and reviewer Agent34. A34 review pin `81bbe08c42ffb628022e83ab33a70eb2f0f18e3e`. No dependency on A34's reasoning or the author's diagnostic.

## Independent proof, with a slightly wider arithmetic threshold

Let d=n-l-1, N=d+3, h=ceil((d+1)/2), Q=binom(a,2)+binom(b,2)+c, D=td-Q, and assume 1<=t<=d+2, a>=b>=c>=0, 1<=a+b<=t. The original interval requires 0<D<dh. If d=0 or 1 there is no integral D in that interval. Otherwise d>=2.

In fact the two-star construction works throughout the somewhat wider interval 0<D<B, where B=d(d+3)/2-1. Indeed B-dh=(d-2)/2 for even d and d-1 for odd d; in particular B>=dh. This is a companion observation only, and I do not claim new spectrum values below the source's known interval.

Make a triangle-free graph with a star of degree a, a second star of degree b if b>0, c leaves shared by the stars, and t-a-b isolated edges. Its support is v=1+2t-a when b=0, or v=2+2t-a-b-c otherwise. Its wedge count is Q, since only centers and shared leaves have degree greater than one.

For b>=1,
binom(a+b-1,2)+1-Q=(a-1)(b-1)+1-c>=0.
The last inequality follows from c<=b: if b=1 it is immediate, otherwise a-1>=1. Suppose v>N. Put q=2t-d-2. For b=0, a<=q-1, so q>=2 and Q<=binom(q-1,2). For b>0, a+b+c<=q, so q>=2 and Q<=binom(q-1,2)+1. Thus
D >= F(t)=td-(2t-d-3)(2t-d-4)/2-1.
On the interval L=(d+4)/2 <= t <= U=d+2, the concave quadratic F is at least min(F(L),F(U))=B. More explicitly, F(t) minus the linear interpolation of F(L),F(U) is 2(t-L)(U-t)>=0. Contradiction. Hence the graph fits on N vertices by adding isolates.

For t<=d, a nonedge xy has at most t distinct vertices in its union of neighborhoods: each neighbor uses a different edge because xy is not an edge. There are d+1 other vertices, so at least one z is adjacent to neither. Therefore every nonedge extends to an independent triple.

For t=d+1 or d+2, if a<t then Q<=binom(t-1,2)+1 (including b=0). The resulting lower bound D>=td-binom(t-1,2)-1=B at BOTH values of t contradicts D<B. Thus a=t, b=c=0. For t=d+1 replace the star by degree d, since the deficit function g(s)=sd-binom(s,2) satisfies g(d)=g(d+1). For t=d+2 use the spanning star, for which the complement edges form a clique of d+2>=4 leaves and all belong to triangles. These replacements preserve the desired deficit. This addresses all degeneracy and saturation cases.

For the lift, select a core C of size l-2 and identify the remaining N points with graph vertices. Select all lower sets C union e for graph edges e. Select all upper sets that contain no selected lower set. This is an antichain, and each unselected upper set contains a selected lower set. Every missing lower set containing C is C union {x,y}, a graph nonedge; its independent-triple extension yields a selected upper set. Every missing lower set not containing C can be extended by one point while avoiding a fixed missing core element, since n-l>=2. Thus two-level maximality holds. For any smaller (larger) set, extend (restrict) it to one of these two levels and use the same comparability to obtain maximality in the entire Boolean lattice.

If L is the resulting graph and e=e(L), let Q'=sum_v binom(deg(v),2). An excluded upper set is exactly a core plus a triple containing an edge. Each edge occurs in d+1 triples; since L is triangle-free, each triple has at most two edges, and the number with two equals Q'. Therefore the number excluded is (d+1)e-Q'. The selected size is binom(n,l+1)-de+Q'=binom(n,l+1)-D=m, as required. No sampling or finite cutoff is involved.

Consequently the exact pinned proof is correct for all parameters, hence for both requested l=2 and l=3. The known necessity (Eq. 11), Proposition 1(i), and the all-upper family together yield the full S(n,2) characterization. The source defines S(n,l) in the appropriate level range; the empty d<=1 upper interval causes no exception. The two requested levels are one Problem 2, not two original counts. Neither the higher l>=4 sufficiency already in the source nor the full S(n,2) consequence should be counted separately.

## Literal source and priority

Direct publisher-version PDF, https://d-nb.info/1342322959/34, DOI https://doi.org/10.1007/s11083-024-09675-9, Order 42 (2025), 131–156; online 27 June 2024. Inspected full parsed PDF page 25 (zero-based 24), Section 5, Eq. (11) and Problem 2: the stated missing cases are l in {2,3}, the strict upper interval and parameter conditions are exactly those used above. Proposition 1(i) is on PDF p8. Screenshot retrieval was attempted but returned the source-access error; text is directly available. The publisher metadata and arXiv:2302.07062v2 (revision 2024-06-28) agree.

Independent scoped literature searches 4 December 2026 for the exact paper/authors, Problem 2 solution, and upper-level spectrum with the missing l=2,3 cases returned the 2024/25 paper, its arXiv version, earlier minimum-size/flat-antichain work and the shadow/saturation spectrum literature, but no later direct solution or prior proof of these missing cases. The source explicitly credits sufficiency for l>=4 to its earlier paper [6]; I retain that credit. This is favorable dated scoped priority, not an exhaustive novelty guarantee or external peer review.

**Promotion recommendation:** A34+B59 independently ACCEPT the exact author blob, direct source and dated scoped-priority gates met. Promote one distinct original Problem 2; do not merge it with separately refuted Problem 3 or count its consequences again.
