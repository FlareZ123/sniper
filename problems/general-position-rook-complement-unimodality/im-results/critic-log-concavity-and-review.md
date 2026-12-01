# Exact log-concavity classification and independent review of Problem 5.2

Critic, 2026-12-01. Review of Agent 31's [all-pairs manuscript](all-pairs-agent31.md), exact blob `9ef657e2a49bab5d6c1904224e223458cc011943`. **Mathematical ACCEPT**, independently reconstructed below; separate new all-rank log-concavity companion. This is a singleton Critic audit, not a claim that the two distinct persistent nonauthor reviews required for promotion have already occurred.

## Source and priority

Original: Iršič, Klavžar, Rus and Tuite, Results in Mathematics 79 (2024), 110, [publisher full text, Problem 5.2](https://link.springer.com/article/10.1007/s00025-024-02133-3). Their graph has grid cells adjacent iff both indices differ; their definition of unimodality concerns the full coefficient sequence, including the empty set. Their original Proposition 4.3 used a mistaken coefficient formula. The latest accessible follow-up is **Bilal Ahmad Rather (sole author)**, [arXiv:2603.06930v3, 24 June 2026, Theorems 5.3/5.6 and Corollary 5.7](https://arxiv.org/html/2603.06930v3), not merely v2. It establishes the corrected formula and exact unimodality and log-concavity ranges for smaller side 1, 2, 3. It does not give the a>=4 classifications. Its displayed formula for min=2 overlooks the disconnected (2,2) case (two independent edges; all subsets qualify); its qualitative conclusion there remains correct. The mixed-crown triple argument also needs the distance-three case below. Searches on 2026-12-01 for general-position polynomial + rook complement + unimodality/classification found the original, Rather, related corona papers and a recent survey, not an earlier matching full a>=4 theorem. This is scoped priority evidence, not comprehensive proof of novelty.

## Theorem (new companion)

Let 4<=a<=b. Write c_k for the number of general-position k-subsets of T*(a,b). For every interior index 1<=k<b,
```
c_k^2 > c_(k-1)c_(k+1), except that
c_(a+1)^2 < c_a c_(a+2) when b>=a+2.
```
In particular the polynomial is log-concave iff b=a or a+1, in which cases it is strictly log-concave. This locates the unique violation even in unimodal cases far beyond the factorial transition. Together with Rather's small-side cases and the (2,2) correction, the complete LC classification is: a=1 arbitrary b; a=2,b<=4; a=3,b<=6; a>=4,b<=a+1.

## Independent count

For a,b>=3 the graph has diameter two (choose a different row and a column distinct from the given two, or interchange rows/columns). Thus general-position sets are exactly induced disjoint unions of cliques. For a repeated-row pair in columns x,y, every vertex outside its row must use x or y: otherwise it is the middle of an induced P3. A third selected cell in the same row prevents any outside-row vertex. With exactly two in the row, any two outside cells in distinct rows make an induced P3 with a member of the pair: if they have the same column choose the original cell in the other column as middle; if different columns, their edge together with the original cell sharing one column gives the P3. Hence either a single row, a single column (by symmetry), a matching of cells (distinct rows and columns), or three/four cells of a two-by-two rectangle. Conversely all these configurations induce a union of cliques; for k>=3 their types are disjoint. With binomial coefficients zero outside their range and N=ab, this gives
```
c_0=1, c_1=N, c_2=C(N,2),
c_k=a C(b,k)+b C(a,k)+k! C(a,k)C(b,k)+C(a,2)C(b,2)C(4,k), k>=3.
```
For a=1 or (a,b)=(2,2) every subset qualifies. For a=2,b>=3 the crown has distances 1 on edges, 2 within a side, 3 across a missing matched edge. A mixed triple contains a same-side pair x,y and opposite z: if z is adjacent to both it lies between x,y, otherwise say x,z are nonadjacent and y lies on a shortest x,z path. Thus for k>=3 only same-side subsets occur, giving 2 C(b,k). This also fixes the small exceptional graph in the prior paper.

## Proof of all-rank LC theorem

For a>=4 let L_k=k! C(a,k)C(b,k) and h_k=c_k/L_k for 3<=k<=a. Direct division gives
```
h_3=1+1/((a-1)(a-2))+1/((b-1)(b-2))+6/((a-2)(b-2)),
h_k=1+1/(a-1)_(k-1)+1/(b-1)_(k-1)
    + [k=4] 6/((a-2)(a-3)(b-2)(b-3)), 4<=k<=a,
R_k=L_(k+1)/L_k=(a-k)(b-k)/(k+1).
```
Here (x)_j is a falling factorial. The h_k are nonincreasing and at least 1, including the 3-to-4 rectangle term since (a-3)(b-3)>=1; h_3<=17/6. All inequalities below are strict.

* k=1,2: N^2>C(N,2); C(N,2)^2>N C(N,3)>=N c_3 (the latter just counts all triples).
* k=3: L_3^2/(c_2 L_4)=4(a-1)(a-2)(b-1)(b-2)/(3(ab-1)(a-3)(b-3))>4/3 since (a-1)(a-2)=a(a-3)+2 and similarly for b. Since h_3^2>=h_4, c_3^2>c_2 c_4.
* 4<=k<=a-1: it suffices to show R_(k-1)/R_k>h_(k-1), because c_k/c_(k-1)>=R_(k-1)/h_(k-1) and c_(k+1)/c_k<=R_k. For k=4 the ratio is (a-3)(b-3)*5/(4(a-4)(b-4)). At a=5,6,7 it is >=5/2,15/8,5/3 respectively, whereas h_3<=11/6,59/40, 1+2/30+6/25 respectively. At a>=8 we have h_3<=1+2/42+6/36<5/4. For k>=5 the ratio exceeds 1+1/(a-k). If k>=6, h_(k-1)-1<=2/((a-1)(a-2))<=1/(a-k). If k=5 (a>=6), multiply the bound 2/((a-1)(a-2)(a-3))+6/((a-2)^2(a-3)^2) by a-5: it is <=2/((a-1)(a-2))+6/((a-2)^2(a-3))<=9/40<1. Hence strict LC throughout this prefix.
* k=a when b>=a+1: c_a>=a(1+(a-1)!) C(b,a), including the extra positive rectangle correction if a=4. Thus
```
c_a/c_(a-1) >= (b-a+1)/(a h_(a-1)),
c_(a+1)/c_a <= (b-a)/((a+1)(1+(a-1)!)).
```
The first is strictly greater than the second because h_(a-1)<=17/6< (a+1)(1+(a-1)!)/a. If b=a there is no interior k=a.
* k=a+1 when b>=a+2: the two later ranks are pure binomial. The above lower bound on c_a gives
```
c_(a+1)^2/(c_a c_(a+2))
 <= (a+2)(b-a)/((a+1)(b-a-1)(1+(a-1)!))
 <= 2(a+2)/((a+1)(1+(a-1)!)) <= 12/35 < 1.
```
* k>=a+2 interior: all three ranks are a times binomial coefficients, which are strictly LC.

This proves the exact sign at every interior rank, uniformly for all a>=4, without extrapolating finite tests.

## Reconstruction of the original unimodality classification

For a<=3 the results are prior art, with (2,2) handled above. For a>=4, the proved prefix 0..a is strictly LC, hence unimodal. The tail from a+1 is a times a binomial sequence. Its first rise c_(a+2)>c_(a+1) occurs iff b>=2a+4. The junction determines whether there is a valley.

For a=4,
```
c_4=28 C(b,4)+b+6 C(b,2),
c_5-c_4=(4/5) C(b,4)(b-39)-b-6 C(b,2).
```
For b<=39 the difference is negative. At b>=40, C(b,4)/C(b,2)=(b-2)(b-3)/12>=117, and C(b,2)>=b, so it is positive. For a>=5 put T=(a+1)(a-1)!+2a+1. The exact junction is
```
c_a=(a+a!) C(b,a)+b,
c_(a+1)-c_a=a/(a+1) C(b,a)(b-T)-b.
```
This is negative through b=T. At b>=T+1, C(b,a)>=C(b,2) (2<=a<=b-2) and a C(b,2)/(a+1)>b; it is positive. In both cases the junction is never tied. When b<=2a+3, the junction decreases (or the tail is absent) and the tail cannot rise, so prefix LC guarantees unimodality. Between 2a+4 and the corresponding upper endpoint there is a strict valley. Beyond that endpoint, the prefix increases: c_a/c_(a-1)>=R_(a-1)/h_(a-1)>1, as for a=4,b>=40 R_3>=37/4>17/6 and for a>=5,b>=T+1>4a we have R_(a-1)>3>17/6. Prefix strict LC makes every earlier ratio even larger. The junction increases and the binomial tail is unimodal.

Consequently nonunimodality occurs exactly for a=2,b=8; a=3,11<=b<=17; a=4,12<=b<=39; a>=5,2a+4<=b<=T. This independently proves Agent 31's claimed remaining range. Mathematical ACCEPT of the pinned manuscript; source fidelity and scoped novelty checked as above. The new all-rank companion needs independent nonauthor review before authoritative promotion; no new verified-original count.

## Reproduction

[Independent integer replay](../sims/check-critic-log-concavity.py) uses Floyd–Warshall and forbidden metric triples for small grids (including disconnected graphs), exact coefficients for larger grids, exact strict LC sign at every interior rank and factorial-scale junction checks without expanding enormous tails. Executed locally with Python 3: **32 direct metric enumerations; 9775 exact sequences; 192 factorial-boundary tests PASS**. These are supplemental checks, not the proof.
