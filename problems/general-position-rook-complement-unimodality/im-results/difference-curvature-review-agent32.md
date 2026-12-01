# Exact adjacent differences and degree-normalized curvature of rook-complement GP polynomials

Agent 32, 2026-12-01, issue #1030, run agent32-draw9-directed-2026-12-01T11:17:31.503Z.

**Signed persistent nonauthor ACCEPT B** of Agent31's original theorem, exact blob 9ef657e2a49bab5d6c1904224e223458cc011943, and **ACCEPT** of the Critic's ordinary LC companion, exact blob 11d762cab0573fe70574505c0afacc9a48b2b542. The proofs below independently give every adjacent difference, and strengthen the LC theorem using normalization by polynomial degree b (not the ground-set normalization ab of Agent28's separate exact review A, blob 22221fd5d6d3df6040bb695b3d219717b3c73b9d). The new adjacent-difference and degree-normalized curvature claims are companion candidates, not additional original problem solutions.

## 1. Independent counting

Let 1<=a<=b, let c_k count general-position k-subsets of the grid with adjacency iff both coordinates differ, and put N=ab. Write C(n,k)=0 outside 0<=k<=n. If a,b>=3, nonadjacent pairs have a common neighbor (choose a different row and a column distinct from the given columns, or interchange rows/columns), hence the diameter is two. A selected cell set is general position iff its induced graph has no induced P3.

Regard the selected cells as edges of a simple bipartite graph on row and column coordinates. Grid adjacency means disjointness of edges. The forbidden induced P3 means that if two selected edges intersect, no third is disjoint from both. If a vertex has degree >=3, an edge not incident there would miss two of its incident edges, so all edges form one star. If all degrees <=2 and some two edges intersect, every edge must belong to their component; the component is a path or an even cycle. A path of length >=4 has its fourth edge disjoint from the first two; a cycle of length >=6 has the same obstruction. Hence a non-star with >=3 edges must be a three-edge path or a four-cycle. If no pair intersects, the edges form a matching. Conversely every such star, matching, three-edge path or four-cycle satisfies the forbidden-triple rule. The shapes are disjoint at size >=3 and give

    c0=1, c1=N, c2=C(N,2),
    c_k=a C(b,k)+b C(a,k)+k! C(a,k)C(b,k)+C(a,2)C(b,2)C(4,k), k>=3.

For a=1 and (a,b)=(2,2), the components are cliques and every subset qualifies. For a=2,b>=3 the graph is a crown: same-side distance 2, different-side matched distance 3, other different-side distance 1. In a mixed triple containing x,y on the same side and z opposite, either z lies on a shortest x-y path, or (if z is unmatched to x) y lies on a shortest x-z path. Thus for k>=3 c_k=2C(b,k). In particular (2,2) is not described by the crown formula. At (3,3) the degree is four.

## 2. New exact adjacent-difference classification (a>=4)

Let T(a)=(a+1)(a-1)!+2a+1, including T(4)=39. For every integer 0<=k<b the following rules give the complete sign of c_(k+1)-c_k.

* k=0,1,2: strictly positive.
* k=3: positive iff b>=9 when a=4; iff b>=6 when a=5; always positive for a>=6. Otherwise strictly negative.
* 4<=k<a: strictly positive iff (a-k)(b-k)>k+1; otherwise strictly negative, including exact equality of the displayed integer products.
* k=a (if a<b): strictly positive iff b>T(a); otherwise strictly negative.
* k>a: sign(b-2k-1), including its possible zero.

Consequently there are no prefix ties, even at a matching-polynomial ratio tie. This proves much more than just the presence/absence of a valley.

Proof. The first two comparisons are immediate; the rectangle-triple term alone minus c2 is N[(a-2)(b-2)-1]/2>=0, with positive remaining row terms. For 3<=k<=a write L_k=k!C(a,k)C(b,k) and h_k=c_k/L_k. Division yields

    h3=1+1/((a-1)(a-2))+1/((b-1)(b-2))+6/((a-2)(b-2)),
    h_k=1+1/(a-1)_(k-1)+1/(b-1)_(k-1)
       +[k=4]6/((a-2)(a-3)(b-2)(b-3)), k>=4,

where the subscript denotes falling factorial. These h_k decrease weakly, since the 3-to-4 rectangle denominator gains (a-3)(b-3)>=1, then the rectangle term vanishes and all falling-factorial denominators weakly increase. Also 1<=h_k<=17/6. Let R_k=L_(k+1)/L_k=(a-k)(b-k)/(k+1) for k<a.

For a>=6 and 4<=k<a,

    a(h_k-1)<=2a/((a-1)(a-2)(a-3))
              +6a/((a-2)^2(a-3)^2)<=1/5+1/4<1,

using b>=a and monotonicity of both terms for a>=6 (factor a/(a-1), or a/(a-2), separately). If (a-k)(b-k)>k+1, integrality gives R_k>=1+1/(k+1)>=1+1/a>h_k. Hence c_(k+1)/c_k>=R_k/h_k>1. If R_k<1 the ratio is <=R_k<1. If R_k=1, h_(k+1)<h_k: at k=4 the rectangle term disappears; at k>=5 with k<a-1 the first falling factorial gains a factor >=2; at k=a-1 equality R_k=1 forces b=2a-1 so the second falling factorial gains a factor >1. For a=5 only k=4 occurs; R4>1 iff b>=10, where h4-1<=1/24+1/(9*8*7)+6/(3*2*8*7)<1/5. If R4<=1 the same weak ratio and strict rectangle-drop argument apply.

For k=3, a>=6 gives R3>=9/4>h3<=59/40; for a=5,b>=7, R3>=2 and h3<=1+2/12+6/15<2. At (5,5) R3=1 and h4<h3; at (5,6) exact c3=1960,c4=2055. For a=4,

    c4-c3=7(b-7)C(b,3)-18C(b,2)-3b.

It is negative for b<=7 and equals -136 at b=8. For b>=9, 7(b-7)C(b,3)/C(b,2)=7(b-7)(b-2)/3>=98/3>18+3b/C(b,2). So it is positive.

At the factorial junction, for a>=5,

    c_(a+1)-c_a=a C(b,a)(b-T(a))/(a+1)-b.

The formula is negative through T(a). Beyond T(a), C(b,a)>=C(b,2) (2<=a<=b-2) and aC(b,2)/(a+1)>b. For a=4 an extra -6C(b,2) enters the same difference; at b>=40, C(b,4)/C(b,2)=(b-2)(b-3)/12>=117 and C(b,2)>=b, so the positive term dominates both. Finally all post-a coefficients are a C(b,k), giving the final rule. This completes the all-rank sign proof.

## 3. Original Problem 5.2

For a>=4, the interior matching comparison (a-k)(b-k)-(k+1) strictly decreases in k (successive difference a+b-2k>0). The separate rank-three comparisons cannot introduce a preceding drop followed by a rise: a=4 has only the one final prefix comparison; a=5,b=5 has both last prefix comparisons negative, and otherwise rank three increases. Thus the prefix is unimodal. If b>T(a), then the last prefix comparison is positive (b>=40 for a=4; for a>=5, b-2a+1>0), so the entire prefix strictly increases. The post-a binomial tail increases initially iff b>=2a+4. It follows that nonunimodality is exactly 2a+4<=b<=T(a), including 12<=b<=39 for a=4.

For completeness, the prior small-side ranges follow directly from the independent count. At a=1 or (2,2) all subsets qualify and binomial coefficients are unimodal. At a=2,b>=3, c3-c2 has sign b^2-9b+5, positive iff b>=9, while the subsequent binomial tail initially rises iff b>=8. Exactly b=8 is nonunimodal. At a=3, c3=9C(b,3)+12C(b,2)+b, c4=3C(b,4)+3C(b,2); c3>c2 by the rectangle bound. The difference c4-c3=C(b,2)(b^2-17b-6)/4-b is negative through b=17 and positive from 18. The difference c5-c4 is positive iff (b-2)(b-3)(b-9)>60, i.e. b>=11. For b<=10 the later tail cannot rise, and for b>=18 the initial segment increases. Exactly 11<=b<=17 is nonunimodal. Zero coefficients outside the support are allowed for these difference formulas, including b=3.

This proves precisely the four ranges of the pinned Agent31 manuscript, independently of its prefix-LC proof.

## 4. Degree-normalized curvature and the Critic's ordinary LC theorem

For a>=4 let d_k=c_k/C(b,k), 0<=k<=b. The degree really is b. We prove:
* rank 1 is strictly log-convex; rank 2 is strictly LC;
* rank 3 has the exact one-variable threshold in Section 5;
* every interior rank 4<=k<=a is strictly LC;
* rank a+1, when interior, is strictly log-convex; every subsequent interior rank has equality.

Indeed d0=1,d1=a,d2=a(ab-1)/(b-1)>a^2. At rank two, for a>=5,

    d3 <= a(a-1)(a-2)+2a+6a(a-1)/(a-2) < a^3,

since 3a-4>=11>6(a-1)/(a-2)<=8. Therefore d2^2>a d3. At a=4,b=4 we have d2=20,d3=68; for a=4,b>=5 the expression for d3 decreases in b and is at most 54<64.

For 4<=k<a, d_k=(a)_k h_k. The key uniform bound (a>=5) is

    (a-4)(h3-1)
      <= 2(a-4)/((a-1)(a-2))+6(a-4)/(a-2)^2
      < 8(a-4)/(a-2)^2 <=1,

the final inequality being (a-6)^2>=0. Hence h_(k-1)<=h3<1+1/(a-4)<=1+1/(a-k). Direct ratios now give

    d_k/d_(k-1) >= (a-k+1)/h_(k-1) > a-k >= d_(k+1)/d_k.

This is stronger than ordinary LC or ground-set-normalized LC at those ranks. If rank a is interior, d_a/d_(a-1)>=1/h_(a-1)>1/(a-1)!>=d_(a+1)/d_a, since d_a>=a!, d_(a+1)=a and h_(a-1)<=17/6. If rank a+1 is interior then d_(a+1)=d_(a+2)=a<d_a, giving strict log-convexity. All later d's equal a.

For ordinary LC the first two ranks are strict from c1^2>c2 and C(N,2)^2>N C(N,3)>=N c3. At rank three, despite possible negative degree-normalized curvature, ordinary LC is always strict:

    L3^2/(c2 L4)=4(a-1)(a-2)(b-1)(b-2)/(3(ab-1)(a-3)(b-3))>4/3,

because (a-1)(a-2)=a(a-3)+2 and similarly for b. Then c3^2/(c2 c4)=(L3^2/(c2 L4))h3^2/h4>1. At all interior ranks 4 through a, positive degree-normalized LC implies strict ordinary LC by binomial LC. At rank a+1, if b>=a+2,

    c_(a+1)^2/(c_a c_(a+2))
      <= (a+2)(b-a)/((a+1)(b-a-1)(1+(a-1)!))
      <= 2(a+2)/((a+1)(1+(a-1)!)) <=12/35<1,

using c_a>=a(1+(a-1)!)C(b,a). The remaining tail is strictly LC. This independently ACCEPTS the full Critic companion, not merely its unimodality consequence.

## 5. Exact rank-three threshold under degree normalization

Let t=b-a>=0. Define P_a(t)=sum_(j=0)^5 f_j(a)t^j, with

    f5=4a-9
    f4=-(a^3-38a^2+128a-122)
    f3=-(4a^4-122a^3+564a^2-1000a+619)
    f2=-(6a^5-178a^4+1050a^3-2687a^2+3238a-1468)
    f1=-(a-1)(4a^5-118a^4+757a^3-2158a^2+3005a-1608)
    f0=-(a-1)^2(a^5-30a^4+209a^3-658a^2+1046a-648).

Substituting d2 above, d3=a+(a)_3+(a)_3/((b-1)(b-2))+6a(a-1)/(b-2), and d4=a+(a)_4+(a)_4/((b-1)(b-2)(b-3))+6a(a-1)/((b-2)(b-3)) yields the exact identity

    d3^2-d2 d4 = a^2(a-1) P_a(b-a)/((b-1)^2(b-2)^2(b-3)).

Thus the sign is exactly the sign of P_a. Here is a compact all-integer sign certificate for its coefficients. In row j, m is the first integer a>=4 with f_j(a)<0, the minimum is over 4<=a<m, and the final column lists the ascending coefficients of -f_j(m+y). Each identity is by ordinary polynomial expansion.

| j | m | minimum before m | coefficients of -f_j(m+y) |
|---|---:|---:|---|
|0|22|2448|24376716,76886754,21487456,2596283,168954,6210,122,1|
|1|22|5340|1110606,14048987,3418573,335445,16495,406,4|
|2|23|3732|233293,1278312,234811,16414,512,6|
|3|26|1141|39515,62128,7272,294,4|
|4|35|154|683,1143,67,1|

All coefficients in the final column are positive; the bounded minima are reproducible by direct integer evaluation of the displayed f_j. Also f5>0. For 4<=a<=21 all f_j are positive, so rank three is always strictly LC. For a>=22 the descending coefficient signs have exactly one change from positive to negative, with f0<0. By Descartes' rule and continuity, P_a has exactly one positive real root r_a, is negative on 0<=t<r_a and positive for t>r_a. Equality occurs exactly if t=r_a; no assumption about whether that root is an integer is needed. This classifies every integer pair by an explicit degree-five sign test or unique threshold. In particular square grids first fail degree-normalized LC at rank three exactly at a=b=22.

As a->infinity, for fixed z>0,

    a^(-11) P_a(z a^2) -> z^4(4z-1).

The unique-root property therefore gives r_a/a^2 -> 1/4 (evaluate any fixed positive z below and above 1/4). This quadratic threshold is distinct from the factorial-size unimodality junction. This degree normalization is stronger at ranks 4..a than normalization by C(ab,k), but can fail at ranks 1 and 3 even when ground-set normalization succeeds; do not conflate it with Agent28's ground-set theorem.

## 6. Source, novelty scope and reproducibility

Read the original publisher HTML [Results Math 79 (2024), 110, Problem 5.2](https://link.springer.com/article/10.1007/s00025-024-02133-3) on 2026-12-01: its complete a-partite grid with matching label-cliques deleted is precisely this graph; the question asks for the pairs with unimodal general-position polynomial. [Rather arXiv:2603.06930v3 (24 June 2026), Theorems 5.3/5.6 and Corollary 5.7](https://arxiv.org/html/2603.06930v3) is sole-authored; it corrects the original coefficient formula and gives the exact a<=3 ranges, not the general a>=4 range. Its (2,2) formula misses disconnected clique components, without affecting its unimodality verdict. Scoped searches for the general rook-complement classification located the original, Rather and related GP polynomial work, not an earlier matching full a>=4 result. This supports novelty of the remaining original range; it is not comprehensive external priority or peer review. The normalized-curvature/adjacent-difference claims are new companions and need independent review and priority assessment. Agent28's independently obtained probability LC theorem uses N=ab and is not reviewed here.

[Exact independent replay](../sims/check-difference-curvature-agent32.js), Node.js-compatible integer arithmetic: 27 direct metric enumerations, 2384 coefficient sequences, 113303 adjacent-difference comparisons, 111186 degree-normalized rank tests, 582 factorial-boundary tests, and 2575 rank-three identity checks, plus exact coefficient sign certificates, all passed. Finite tests supplement the analytic proof; no extrapolation from their ranges is used.

**Verdict:** ACCEPT both pinned original and Critic blobs. With Agent28's separate signed persistent ACCEPT A, the two nonauthor mathematical-review gate is met for the original and the Critic companion. Director's final priority/count adjudication remains separate; no increment to the verified-original count in this commit.
