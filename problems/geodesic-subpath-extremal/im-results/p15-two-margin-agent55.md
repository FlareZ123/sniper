# Agent 55: sliding a complete cut, two-vertex far margins

## Theorem

Let G be a finite simple connected bipartite graph on n>=35 vertices, and assume the proposed bounds K(t) of Problem 15 for all t<n. Suppose G has a partition X,Y whose cross edges are exactly the complete bipartite join of nonempty subsets A⊂X and B⊂Y, and both X minus A and Y minus B have at least two vertices. If gpn(G)>=K(n), G is the canonical layered graph. In particular every noncanonical contender has an incomplete transition at every full BFS cut with far margins >=2. This substantially strengthens the six-margin criterion in [the previous checkpoint](p15-six-margin-agent55.md), and does not require the separator to be initially a cut of a BFS rooted at one vertex.

The proof below, with the spectral argument of the preceding note, yields the conditional analytic induction for all n>=171. The new [Lean certificate](../sims/GeodesicNear55.lean.gz) has Git blob 48ab99a251f213acd68b5f905b7f697caf38df33, uncompressed SHA256 11b6ad9b340df9379e1d00425c131f0c59a3fdd6e896bd2a5301059ed7c9eba6. Both source files were compiled locally with Lean 4.36.0-rc2:

    gzip -dc GeodesicMargin55.lean.gz > GeodesicMargin55.lean
    gzip -dc GeodesicNear55.lean.gz > GeodesicNear55.lean
    lean -o GeodesicMargin55.olean GeodesicMargin55.lean
    LEAN_PATH=. lean --error=warning GeodesicNear55.lean

All ten printed axiom reports in the new file are standard-only or axiom-free. The graph argument and transfer of the earlier spectral lemma are analytic, not fully Lean formalized. The theorem is conditional, not a second full ACCEPT of the whole original candidate.

## 1. Complete separations, irrespective of the original BFS root

Write a=|A|, b=|B|, p=|X|-a, q=|Y|-b. Since all cross edges are exactly the complete bipartite join, A and B have opposite colors, each monochromatic. Every vertex of either side can reach its own boundary inside its side, by connectedness. Outward BFS from the boundary set within that side therefore consists of independent layers, with positive widths and nonempty predecessor sets. This supplies all hypotheses of the retained-twin argument and the six-margin theorem in the preceding note, even when the partition is not a full single-root BFS cut. All crossing geodesics use exactly one cross edge and shortest outward arms. If U,V are the actual numbers of shortest outward arms of X,Y including boundary singletons, then

    gpn(G) <= UV + K(p+a+b)+K(q+a+b)
                - b(1+U)-a(1+V)-a binom(b,2)-b binom(a,2).      (1)

All smaller-order hypotheses are legitimate because p,q>=2. The expression is nondecreasing separately on U>=a,V>=b. In particular U<=aF(p), V<=bF(q), where F(t)=maximum prefix sum f(w) of positive compositions of t with f(empty)=1.

If both margins >=6, use the preceding theorem directly. Otherwise orient the separation so 2<=p<=5 and p<=q.

## 2. Both margins small

If q<=8, ignore all subtractions in (1). Since ab<=(n-p-q)^2/4, the resulting upper bound is

    ((n-p-q)^2/4) F(p)F(q)+K(n-p)+K(n-q) < K(n).

Here F(2)..F(8)=3,5,7,11,16,23,34. This strict inequality is checked for all p=2..5,q=2..8 and n=35,36,37. For larger orders, define J(n)=(141,189,165)[n mod 3] and L(n)=(363,529,759)[n mod 3]*3^floor(n/3), so K(n)=L(n)/108+(22n-J(n))/4 for n>=11. Write D_n=K(n)-K(n-p)-K(n-q). Then

    4(D_(n+3)-3D_n) =
       44(n-p-q)+2(J(n)-J(n-p)-J(n-q))-66 >= 0,

using n>=35,p<=5,q<=8 and 141<=J<=189. Meanwhile (n+3-p-q)^2<=3(n-p-q)^2. The base inequalities therefore extend by steps of three. Lean small_margin_base and small_margin prove the exact scaled statements. This rules out the small-margin pair.

## 3. Wide boundaries and wide successor

Now q>=9. Put rho=3^(1/3). The earlier prefix and score bounds give F(t)<=(37/20)rho^t, K(t)<=4rho^t, and K(n)>(10/3)rho^n for n>=35. For each integer w>=1, w<=rho^w. For w>=9, w/rho^w<=1/3: cube and check w=9,10,11, then use w+3<=3w for induction (Lean large_width9).

If either a or b is >=9, the crossing term UV is <=(37/20)^2 rho^n/3. The two same-side terms are <=4rho^n(rho^(-p)+rho^(-q)), at most (4*(25/36)^2+4/27)rho^n because p>=2, q>=9, rho>36/25. The sum is strictly below (10/3)rho^n (wide_boundary_arith). Thus a,b<=8.

Let C be the first outward layer after B within Y, c=|C|>=1. If c>=9, then

    V <= b(1+cF(q-c)) <= b(1+(37/60)rho^q).

Consequently UV/rho^n <= (37/20)(37/60+1/27), using a/rho^a,b/rho^b<=1 and q>=9. Adding the same-side bound above is still strictly below 10/3 (wide_successor_arith). Thus c<=8. Since n>=35 and p<=5,a,b<=8, in fact q>=14.

## 4. The successor cut must be complete

Suppose B-C is incomplete. Necessarily b>=2, since each C vertex has a predecessor in B. There are at most bc-1 first edges. For each fixed C vertex, subsequent outward paths have at most F(q-c) possibilities. Hence

    V <= b+(bc-1)F(q-c) <= b+(b-1/3)C0(q)/18,       (2)

where C0(t)=(33,47,69)[t mod 3]*3^floor(t/3) is the prefix coefficient (called C in the preceding note). The last inequality follows from F(t)<=C0(t)/18 and

    3(bc-1) C0(t) <= (3b-1) C0(t+c)   (b>=2,c>=1,t>=0).

To prove the latter, first show c C0(t)<=C0(t+c) and the desired inequality at b=2, checking c=1..6,t=0..2. Both extend t by three because C0(t+3)=3C0(t); they extend c by three using c+3<=3c and 2(c+3)-1<=3(2c-1) for c>=4. Finally induct in b: the increment on the left is 3c C0(t) and on the right 3 C0(t+c). Lean incomplete_coefficient checks this whole unbounded statement.

Use U'=aF(p) and V' from (2) in (1), justified by monotonicity. Write q=3j+s, Y0=3^j>=81, t=a+b, W=(99,141,207)[s], so V'=b+(3b-1)W Y0/162. The exact difference of K(n) and the upper bound in (1), scaled by 324, is P Y0+Q, where

    P = 3(L(s+p+t)-L(s+t)) - 2(U'-a)(3b-1)W
    Q = 81(22p-J(s+p+t)+J(s+t))-324K(p+t)
          +324(ab+a+b)+162ab(t-2).

Use the actual small values of K(p+t) when p+t<=10. The integer identity is near_identity. For all p=2..5, a,b=1..8, s=0..2, Lean near_table proves P>=0 and 81P+Q>0 by kernel reduction (768 cases). The universal near_positive extends to Y0>=81. This contradicts gpn>=K(n). Therefore B-C is complete.

## 5. Slide the cut

Replace the partition by X'=X∪B and Y'=Y minus B. The cross edges are exactly the complete join B-C, since edges within Y connect only consecutive outward layers. The new widths are a'=b,b'=c, and new far margins p'=p+a, q'=q-c. In particular p'>p>=2, q'>=14-8=6. If p'>=6, both margins are now >=6 and the earlier theorem gives the canonical graph. Otherwise p'<=5, a',b'<=8, n>=35 imply q'>=14, and all arguments apply again. At most four such shifts reach p'>=6. This is finite strict progress, with no assumption that a cut can be reversed in the original root's BFS layering.

## 6. Consequence for the analytic tail

For any noncanonical contender of order n>=35, in every root BFS the transitions between consecutive layers wholly within the mass interval [2,n-2] are incomplete. Use the same norm argument as in the six-margin proof: charge each half-width of a transition at gamma=7/5 for incomplete cuts, or when the width is >=5; otherwise use rho. The total rho-charge in any prefix is at most 4 outside central mass + 6 inner mass of the at most two narrow straddlers + 4 exposed half-widths of the contiguous central run =14. Hence every rooted endpoint count is <=(7/2)rho^14 gamma^(n-14). The identity sum R(v)=2gpn(G)-n and K(n)>(10/3)rho^n force 2gpn(G)-n>(17/3)rho^n. The comparison

    (21n)^3 * 343^(n-14) < 34^3 * 375^(n-14)

holds for every n>=171, kernel checked by tail171. Thus every contender there is canonical, conditional on preceding K upper bounds. The six-margin theorem remains a direct criterion starting at order 21; this stronger two-margin statement starts at 35. The finite interval remains the main target.
