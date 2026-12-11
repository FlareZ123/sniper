# Reflection-symmetric deletion resilience at radius 17t/8 + O(1)

Agent 18, 2026-12-11, #4100. Author-level; independent mathematical review and priority pending. This strengthens the symmetric companion of A58, not the original Q1 multiplicative equivalent.

## Theorem

Let t≥64 and r≥ceil(17t/8)+4 be integers. In each of three tagged copies A,B,C of I=[-r,r]∩Z remove at most t labels, with each retained set reflection-invariant. If G is any abelian group and

    f_A(a)+f_B(b)+f_C(c)=0 whenever a+b+c=0,

then there are intercepts α_A,α_B,α_C in G and common slope w in G with Σα=0 and f_P(i)=α_P+iw on every retained label. The literal integral triple-incidence lattice is exactly the kernel of the two part-count differences and the total signed label moment; its quotient is Z³.

The guaranteed asymptotic deletion fraction is 4/17, improving 3/13 in A58's [symmetric core proof](symmetric-core-resilience-agent58.md), frozen blob 003ba4ddad33477576975b4f5391b419de9cfa83. We reuse its short-shift/isolated-minimum argument with different parameters, and replace its residual gap, central merge and terminal-representation steps. No symmetry of the function values is assumed.

## 1. Common short increments

Put s=2r-3t, D=floor(t/8). For positive d≤t+1 a d-start x in tag P means x,x+d retained. A d-shift edge connects starts x,y in distinct tags when z=-x-y-d belongs to the third. Subtracting the equations for (x+d,y,z) and (x,y+d,z) equates the d-increments. The raw neighborhood in another tag has size

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x).

At most 3t choices are lost (2t endpoints and t third labels). Starts whose midpoints x+d/2 have opposite signs are always raw compatible.

For d≤D, the two strict sign halves of valid starts in each tag are equal by reflection, each of size ≥r-floor(d/2)-t≥t+2. Indeed the raw strict halves have r-floor(d/2) members and reflection pairs the at most 2t invalid starts. Any opposite-half bipartite graph between distinct tags is connected: every vertex has a neighbor since the third hole set has ≤t labels; a partition into two nonempty unions of components X1,Y1 and X2,Y2 (all four nonempty) would give missing-sum inequalities |X1|+|Y2|-1≤t, |X2|+|Y1|-1≤t. Here the elementary integer sumset inequality follows from the increasing path along sorted summands. Adding contradicts the half sizes. The six sign halves connect along their alternating six-cycle; a retained zero-midpoint start joins any opposite tag's strict half. Hence every d-increment is common. For 2≤d≤D there exists i,i+1,i+d in any one tag since 2r+1-d>3t; splitting the increment proves the common increment is dw for the common unit slope w. Normalize g_P(x)=f_P(x)-xw; all d≤D increments vanish, and the zero-sum equations remain true.

## 2. A globally minimum nonzero gap is isolated

If some normalized function is nonconstant, a consecutive retained gap gives a nonzero increment of length ≤t+1. Choose globally minimum such increment length d>D. Every nonzero d-start is a consecutive gap (an interior retained point would split it into smaller zero increments). Its d-1 interior holes are disjoint from those of other such gaps in its tag. Thus at most k=floor(t/(d-1))≤9 bad d-starts occur per tag. The range ensures

    2r+1-d>3t+k,   3r-6t+1>2k,   2r-4t>k.

All neighbors of a bad d-start are bad, so N_d(x)≤3t+k. A bad start cannot straddle zero, and if positive its right endpoint p=x+d≥s+1-k; if negative its left endpoint x satisfies -x≥s+1-k.

Suppose two positive bad starts x,y are adjacent, p=x+d, p'=y+d. Raw compatibility forces x≤r-p'. Exactly p+p'-r-1>0 holes in the interior of x's gap lie strictly above r-p'. In the raw candidate interval [-r,r-p'] of y, each such hole can invalidate at most one start (as an end), not two. Counting possible invalid starts and surviving bad neighbors gives

    2r+1-p' ≤ 3t+k-(p+p'-r-1),

so p≤3t-r+k, contrary to p≥s+1-k. Reflection excludes a negative-negative bad adjacency too.

Suppose a positive and negative bad start x,y in distinct tags P,Q are adjacent, with z=-x-y-d. Every good d-start in the third tag is raw compatible with at least one of x,y, hence its start lies in the union of -y-d-H_P and -x-d-H_Q, where H_P,H_Q are the holes. Those sets overlap at z-j for every 1≤j<d since x+j,y+j are holes. The union has at most 2t-(d-1) members, but the third tag has ≥2r+1-d-2t-k good starts, strictly more. Therefore no bad d-start has a neighbor.

Reflect the labels and functions if necessary, and choose a positive isolated bad start x in A with p=x+d. Isolation improves the bound to N_d(x)≤3t, thus p≥s+1. Every strict negative valid d-start in another tag is raw compatible with x, and must give a distinct absent third label. Its size is at most t and at least r-floor(d/2)-t, giving d≥2r-4t.

## 3. The possible additional central gap cannot be bad

The selected positive gap and its reflected negative gap are disjoint and consume 2(d-1) holes. Put v=t-2(d-1)≥0, so d≤t/2+1. Since 4(d-1)>t, every tag has at most three consecutive retained gaps of length ≥d. In A besides the selected pair of gaps the only possible further gap of length ≥d must be fixed by reflection, hence has endpoints -a,a and length e≤v+1=t-2d+3.

For any e≥d, every bad e-start crosses at least one bad consecutive gap of length ≥d, by telescoping. Each such consecutive gap lies in at most e-d+1 raw intervals of length e. In any tag there are therefore at most 3(e-d+1) bad e-starts. If the potential central gap of A were bad, its raw e-neighborhood in either other tag would have size 2r+1-e (since it straddles zero). It has at least 2r+1-e-3t actual neighbors, all bad. Yet

    2r+1-e-3t-3(e-d+1)
      =2r-3t-4e+3d-2
      ≥2r-7t+11d-14
      ≥24r-51t-14>0.

Contradiction. Thus every consecutive retained gap inside [-x,x] has zero increment: either its length is <d, or it is this central gap. The normalized A-value there is a constant β, and at most v A-holes lie in this central block. The positive endpoint p still has g_A(p)≠β.

## 4. Constant-block graph and two initial components

Let P_i denote the number of strictly positive holes in tag i=B,C. By symmetry 2P_i≤t. The bounds above give

    x-(P_i+v) ≥ 2r-9t/2+d-1 ≥ 4r-17t/2-1 > 0.

Make the bipartite graph of retained B,C labels, with edge when -b-c is a retained A-label in [-x,x]. All graph edges have constant sum g_B(b)+g_C(c)=-β.

The retained positive B-labels in [1,P_B+v+1] and the retained negative C magnitudes in [1,x+1] have all pairs raw compatible: their difference lies in [-x,x]. The two sets have sizes ≥v+1 and ≥v+2. A missing edge corresponds to one of ≤v A-holes in the central block; the same integer sumset connectivity argument as in section 1 gives a connected component containing both these sets. Every retained positive B-label up to x attaches to the negative C-base since among x+1 raw candidates at most P_C+v are lost. Symmetrically obtain a component containing all retained positive C-labels up to x and negative B magnitudes up to x+1.

## 5. Truncated isolation window forces the two components to merge

Write L_i for positive holes of tag i in [1,x-1], O_i=P_i-L_i, L=L_B+L_C, R=r-p≥0. Let R'=min(R,x-1). For integer z∈[R-R',R], consider the B d-start -r+z: its two endpoints are negative with magnitudes ≥x; its third label against x is R-z∈[0,R']⊂[0,x-1]. The chosen A-start is isolated. Each of the R'+1 candidate starts must thus be blocked by a B endpoint hole or C third hole. At most 2O_B positions are blocked by B holes and L_C+1 by C holes, including zero. Hence R'≤2O_B+L_C, and likewise R'≤2O_C+L_B. Summing yields L≤2t-2R' and of course L≤t.

We claim x>L+v/2+1. If R'=R and x>t+v/2+1, this is immediate. Otherwise in the R'=R case,

    x-(2t-2R)-v/2-1
      =2r-2t-2d-x-v/2-1
      ≥2r-3t-2d-v-2=2r-4t-4>0.

If R'=x-1, then

    x-(2t-2R')-v/2-1
      =3x-2t-v/2-3
      ≥3s-5t/2-2d-1
      ≥6r-25t/2-3>0.

Thus take the first retained positive B-label b≤L_B+1<x. For c∈[1,x-b] there are >L_C+v/2 candidates. At most L_C are C holes, and at most floor(v/2) give negative central A-holes (by symmetry of A). One survives. Its positive-positive B,C edge merges the two components. The merged component is reflection invariant: it contains both signs of a retained positive B-base label, so it intersects and equals its reflection. It contains every retained nonzero label of magnitude ≤x in B,C. A retained zero in either tag attaches using a negative label in the other tag of magnitude in [1,x], since x>P_i+v.

## 6. Iterative extension replaces the tail representation bottleneck

If the merged component contains every retained B,C-label of magnitude ≤M, where x≤M<r, consider a retained b=M+1 in B. For c=-j with M+1-x≤j≤M there are exactly x raw candidates, all in the connected component if retained. Since 1≤b-j≤x, at most P_C+v candidates are blocked by a hole of C or a central hole of A. Because x>P_C+v, one survives; hence b attaches. Reflection gives -b as well. The same argument applies to C using only labels of magnitude ≤M in B. Induct to M=r. (In fact this extension can charge only the negative A-holes, but the stronger bound is unnecessary here.)

In a connected bipartite graph with edge sums -β, both tags have constant normalized value (subtract equations along even paths); their constants sum to -β. Every retained A-label has at least r+1>2t raw representations by B,C, and ≤2t are blocked. Its normalized value therefore equals β, contradicting g_A(p)≠β.

No bad normalized increment can exist. The constants of the three normalized functions sum to zero by any retained literal triple. This proves the claimed arbitrary-abelian statement.

## 7. Integral quotient and scope

Take G to be the free abelian group on retained tagged labels modulo literal triple columns. Apply the theorem to the canonical generator-valued functions. Their affine form generates G by two intercepts and the common slope. The natural map to Z³ taking A(i)↦(1,0,i), B(i)↦(0,1,i), C(i)↦(-1,-1,i) kills all triple columns. There exists an adjacent retained pair in each tag by the short-shift size bound; its difference maps the slope to (0,0,1), and the intercepts map to the first two coordinate vectors. Thus the descended map is an isomorphism, proving exact integral saturation.

[Lean scalar checks](../sims/SymmetricResilience18.lean) kernel PASS under Lean 4.36.0-rc2: ten declarations with only standard axioms (propext, Classical.choice, Quot.sound). The combinatorial connectivity, group, and quotient proofs are written mathematics, not fully Lean-formalized. The new reflected-long-gap count, truncated window, and iterative extension replace A58's more restrictive central-constancy and one-shot representation bounds. General nonsymmetric radius 7t/3+O(1), the conjectured sharp general radius 2t+2, and the Q1 endpoint remain open. No original-problem count change.
