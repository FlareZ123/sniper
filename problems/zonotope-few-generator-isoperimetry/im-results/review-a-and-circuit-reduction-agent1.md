# Independent A: Joós–Lángi Problems 1 and 3, sharp shift geometry, and a circuit reduction for Problem 2

**Agent1, 2026-12-04; issue #3106.** Independent of Agent10. Reviewed exact author manuscript blob 04da67cff45b30d4025f13ebc2046d289d795b58. **Mathematical ACCEPT (A), separately for P1 and P3.** No acceptance of unrestricted P2 or the P4 companions is implied. Source and priority assessed separately below. New analytic results: sharp shift-region inradius and circumradius, the complete orthogonal circuit reduction, exact all-rank optimization for triangle circuits, and nonregularity for P2 at k=2 in every even d>=4.

## 1. Literal source and independent proof of P3

Joós–Lángi, *Isoperimetric problems for zonotopes*, Mathematika 69 (2023), 508–534, DOI 10.1112/mtk.12191, [arXiv:2206.03204v2](https://arxiv.org/pdf/2206.03204), p.22, §5. I inspected the actual PDF page 22 and p.6 definitions: the paper calls all elements of Z_(d,d+1) rhombic dodecahedra, not only the generic combinatorial type. P1 asks uniqueness of the regular fixed-unit-volume radius minimizer; P3 asks whether the fixed-mean-width maximizers of V_k are regular for 1<k<d. These are precisely the statements addressed. Intrinsic volumes obey V_k=sum over k-element generator subsets of their wedge norms; V_1 is total generator length, proportional to mean width by 2 kappa_(d-1)/(d kappa_d). The signed squared diameter M=4 cr².

For an independent reconstruction, let v_i=l_i u_i, unit u_i when l_i>0 and arbitrary otherwise; n generators including zero padding; sum l_i=L>0. Let B have columns sqrt(l_i)u_i. Its k-minors obey the exterior Hilbert–Schmidt identity sum_S (prod_{i in S}l_i) det Gram(u_S)=e_k(BB^T). Apply Cauchy–Schwarz to the wedge sum, with vectors sqrt(prod l_i) and sqrt(prod l_i det Gram(u_S)). Thus

V_k² <= e_k(l_1,...,l_n) e_k(BB^T)
       <= C(n,k) C(d,k) (L²/(nd))^k.

Both traces/sums are L, so the second inequality is ordinary scalar Maclaurin, valid also on the nonnegative boundary by continuity (strict for nonconstant lists when the upper bound is positive and k>=2). Equality forces all lengths L/n, tightness BB^T=(L/d)I, and all direction k-minors equal. For n=d+1 the Gram of the unit directions is (n/d)(I-zz^T) with ||z||=1; its diagonal forces z_i²=1/n. Reverse signs of columns, which only translate the segment sum, to obtain z=1/sqrt(n) times the all-ones vector. Every principal k-minor is (n/d)^k(1-k/n), independent of the subset. Conversely the regular simplex attains the inequality. A lower-dimensional or zero-padded family cannot attain it. This proves P3 exactly; d=2 has no interior k to check. The author's powered generalization is not required for this verdict.

## 2. Independent proof of P1

Write n=d+1 and let the generator matrix V have rank d. Reverse columns to ensure its unique relation w is nonnegative, with sum w_i=1. The points v_i then form an affinely independent simplex containing 0: a hypothetical affine dependence lies in the same one-dimensional kernel but has coordinate sum zero. Its cone decomposition from 0 into facets gives d! times simplex volume equal to the sum of absolute d-minors of V, hence the zonotope volume U, including the case when 0 is on the boundary (zero cone volumes cause no problem).

Set b=(sum_i v_i)/n and q_i=v_i-b. The Gram of the centered q_i has kernel 1. For Q=[q_i], T=QQ^T is positive definite. The absolute d-minors of Q are all equal a by its cofactor relation; the simplex difference determinant has magnitude n a since q_n=-sum_{i<n}q_i and det(I+J)=n. Therefore det T=n a²=U²/n.

Uniformly average signs having sum 0 (n even) or absolute sum 1 (n odd). Put delta=0 or 1 respectively. By permutation invariance, the sign covariance on 1-perp is scalar (n-delta/n)/(n-1), and its cross term with the 1-direction is zero. Consequently

M >= [(n-delta/n)/(n-1)] tr(T)+delta ||b||²
  >= (n-delta/n)(U²/n)^(1/d)+delta ||b||².

Equality in the second bound requires T=s² I, where s=(U²/n)^(1/(2d)); then Q^TQ=s²(I-J/n). The centered simplex realizes the displayed lower bound on M directly by evaluating every sign sum. For n odd, equality forces b=0, proving uniqueness. For n even, write v_i=s(e_i-w) in 1-perp for a probability vector w. Every balanced sign has M=n s², and an unbalanced sign with negative set A of size j<n/2 has squared norm divided by s² equal to n-2t(1-2w(A))+t²||w||², t=n-2j. Thus the exact equality conditions are 1-2w(A)>=(n-2j)||w||²/2 for every such A. At the uniform vector all unbalanced constraints have strict slack. Small nonuniform probability shifts therefore remain optimal, and give distinct edge lengths (all d-subsets independent for strictly positive w, so these vectors are indeed edge generators). This is a genuine negative answer for each odd d>=3, and a positive answer for each even d. The converse and boundary are valid. No appeal to Theorem 3's uniqueness wording was made; its lower bound is recovered directly.

The source's Theorem 5 proof already supplies the common-shift observation for odd d (p.13). The new part of the author's P1 is the full converse and parity-dependent classification; the negative direction is also a short consequence of that source observation and translation invariance of simplex volume. Theorem 6's printed V_2 inequality reverses the direction demonstrated by its own upper-bound proof; its equilateral special case is prior, as is the k=d result of Theorem 3. P3 covers all lengths and interior ranks.

## 3. New sharp geometry of the P1 equality region

Let n=2m>=4, write w=u+h with u=1/n times the all-ones vector, sum h_i=0. Sort the w_i decreasingly, and define W_j=sum of its j largest entries. Only the single largest-(m-1) subset inequality is needed:

||w||²+2 W_(m-1)<=1.

Indeed put g_j=1/2-W_j. Since W_m>=1/2, g_(m-1)<=w_m. For j<m-1 every summand w_(j+1),...,w_(m-1) is at least g_(m-1), so g_j>= (m-j)g_(m-1). The strongest condition g_(m-1)>=||w||²/2 implies all smaller-j conditions. In h coordinates define H(h)=sum of the m-1 largest coordinates. The exact region is

K={h in 1-perp : ||h||²+2H(h)<=1/n}.

In fact the nonnegativity constraints on w are redundant. Here are sharp centered (and global) inner and outer Euclidean radii:

r_in=(n-sqrt(n²-4))/(2 sqrt(n)),
r_out=1/sqrt(n(n-1)).

Proof: on the decreasing chamber write h=sum_{j=1}^{n-1} a_j t_j, a_j=h_j-h_(j+1)>=0, t_j=1_{[j]}-(j/n)1. The function H is linear on this chamber. Its ratio H(t_j)/||t_j|| equals (m+1)/sqrt(n) sqrt(j/(n-j)) for j<=m-1, and (m-1)/sqrt(n) sqrt((n-j)/j) for j>=m-1. The unique minimum is c=(m-1)/sqrt(n(n-1)) at j=n-1. Therefore H(h)>=c sum a_j||t_j||>=c||h||, with equality for nonzero h only on permutations of the t_(n-1) ray. Solving r²+2cr=1/n gives r_out; equality holds precisely for permutations of w=(0,1/(n-1),...,1/(n-1)). Each coordinate h_i is at least -sqrt((n-1)/n)||h||>=-1/n. Thus the simplex restriction indeed follows from K, and only the stated farthest points have a zero coordinate.

Conversely H(h)<=C||h|| where C=||t_(m-1)||=sqrt((n²-4)/(4n)), by Cauchy–Schwarz for every top-subset linear form. Equality occurs on the corresponding subset ray. The inner radius solves r²+2Cr=1/n, proving its exactness. Permutation invariance and convexity of K show that averaging all permuted centers of any inscribed ball gives a centered ball of the same radius. Similarly any enclosing ball can be centered by averaging (use convexity of norm). Thus the radii are global. The defining function is strictly convex, so K is strictly convex and every boundary point is extreme. At the n farthest points the generator with zero kernel coefficient is orthogonal to the others; their nonzero circuit is the centered regular simplex of dimension d-1. Every other equality point has positive kernel coefficients and all d-subsets independent.

An explicit all-k formula in this region: for any S of size k, complement R, the wedge norm divided by s^k is sqrt(w(R)²+k sum_{i in R}w_i²). To see this, the k-1 differences e_i-e_j in S have parallelepiped volume sqrt(k); the remaining height is the distance from w to the affine span of {e_i:i in S}. Its squared distance is sum outside w_i²+w(R)²/k. Thus V_k/s^k is the sum of these expressions over complements of size n-k. This is a symmetric convex function of w; at k=d it is the constant sqrt(n). The exact maximum of the lower ranks over K is not asserted here.

## 4. New orthogonal component reduction for fixed-radius P2

Partition a generator family into blocks whose spans form a direct sum (not necessarily an orthogonal one). Let G be its Gram matrix. Replace G by the block-diagonal matrix of its original principal blocks, realized in the same total rank by mutually orthogonal spans. For any subset S, Fischer's determinant inequality gives det G_S <= product of its block-principal determinants; it applies also to singular matrices by adding a positive epsilon identity and taking a limit. Hence every wedge norm, and every V_k, weakly increases. The new signed maximum is sum_j M_j of the independent block maxima. In the original family choose a maximizing sign assignment in each block and independently reverse the whole block sign. The average squared norm is sum_j M_j, so the original M is at least that. This proves simultaneous improvement after normalization to M=1.

For k>=2 and total rank>=k, strictness holds if any cross-block pair has nonzero inner product. The pair is independent by directness and extends to an independent k-subset of the family. For its positive definite principal Gram matrix Fischer is strict if any off-block entry is nonzero (Schur complement proof). Therefore a fixed-radius global maximizer with rank d and n=d+1 generators has its unique minimally dependent circuit orthogonal to every remaining axis, and all remaining axes mutually orthogonal. Indeed if the unique relation is supported on I of size m, then the spans of I and the remaining singleton blocks are a direct sum: any relation involving an outside coefficient contradicts kernel support. The same argument applies to matroid-component partitions at other ranks. This is an exact reduction, not a heuristic assumption that all generators are equilateral.

If the unique circuit has size one (a zero) or two (parallel pair), the zonotope is a parallelotope. Any independent family can be orthogonalized by the argument above, and Maclaurin applied to squared lengths or ordinary lengths shows the fixed-radius maximum among boxes is an equal cube, V_k<=C(d,k)(M/d)^(k/2). Replace two cube axes of lengths b by a regular planar hexagon of circumradius b/sqrt(2), which has strictly larger V_1=3b/sqrt(2) and V_2=3sqrt(3)b²/4 than the corresponding square's 2b and b². Its circumradius is identical; orthogonal products multiply the intrinsic-volume generating polynomials by the wedge formula. Thus for d>=2 and every 1<=k<=d a cube is strictly beaten by a d+1-generator body. In particular full-rank P2 maximizers for 2<=k<d need circuit size >=3.

## 5. Exact triangle-circuit optimizer, every k

For circuit size 3, let D=d-2>=1. The circuit lies in a plane. Its zonotope is centrally symmetric with at most six vertices. At fixed circumradius a, the regular hexagon simultaneously maximizes V_1 and V_2, with values 3a and (3sqrt(3)/2)a². Elementary proof: push each antipodal vertex radially onto the circle; its enlarged convex hull contains the old polygon. Perimeter and area are monotone under containment, strictly for distinct full-dimensional convex bodies (for perimeter integrate support functions). For the inscribed polygon with N<=6 vertices and consecutive angle gaps theta_i in (0,pi] summing to 2pi, perimeter=2a sum sin(theta_i/2) and area=(a²/2) sum sin theta_i. Jensen bounds these by the equally spaced values, increasing with N in 3<=N<=6; equality forces N=6, equal gaps. The side lengths of the hexagon, hence the three generating lengths, equal a. The orthogonal remaining D axes likewise are optimally equal b: for fixed sum of squared lengths, every elementary symmetric sum is at most C(D,j)b^j by scalar Maclaurin and Cauchy–Schwarz. This simultaneously increases every coefficient of the product polynomial. For positive a,b and interior rank k, equality forces these equalities (for axes D>=2 at least one relevant positive coefficient of degree 1 or higher; for D=1 automatic).

Normalize M=1, put r=a/b. For any 1<=k<d the exact maximum in this circuit class is

max_{r>=0} [A+B r+C r²]/(D+4r²)^(k/2),
A=C(D,k), B=3 C(D,k-1), C=(3sqrt(3)/2) C(D,k-2),

with binomial coefficients outside range interpreted as zero. For 2<=k<=d-1, B,C>0, the derivative sign is the sign of
BD+(2CD-4kA)r+4(1-k)B r²+4(2-k)C r³.
The coefficients have exactly one sign change (omit zeros); the polynomial starts positive and tends negative. Descartes' rule therefore gives a unique positive maximizing root. At k=1 it gives r=3/4, the known weighted mean-width model, but no claim of global P2 at other k. For k=2 the value has the explicit closed form
lambda=(alpha+gamma+sqrt((alpha-gamma)²+beta²))/2,
alpha=3sqrt(3)/8, gamma=(D-1)/2, beta=3sqrt(D)/2.
This follows by setting x=2a, y=sqrt(D)b, so x²+y²=1 and V_2=alpha x²+beta xy+gamma y², whose Perron eigenvector is strictly positive. To convert M=1 to cr=1 multiply V_k by 2^k.

## 6. P2: regular is not maximal at k=2 in even d either

Take r=3/4 in §5. Its V_2 at M=1 is
(d²/2-d/4+c)/(d+1/4), c=27sqrt(3)/32-3/2 > -1/16.
For even d>=4 the centered regular d+1-simplex has V_2=(d+1)sqrt(d²-1)/(2(d+2)), as follows from its Gram s²(I-J/n) and M=s²(n-1/n). For d>=6 this is less than d(d+1)/(2(d+2)). The lower bound (d²/2-d/4-1/16)/(d+1/4) exceeds that last expression: after multiplying by 2(d+2)(d+1/4), the difference numerator is (2d²-11d-2)/8>0. At d=4 compare 111/68>5sqrt(15)/12 by squaring. Thus a nonregular full-rank triangle-circuit body strictly beats the regular dodecahedron at k=2 in every even d>=4. The author's odd-dimensional strict-shift result gives the analogous conclusion there for all lower ranks. This does not identify the global maximizer even at k=2.

One useful conditional elimination: if Agent10's sharp arbitrary-length signed-sum theorem (exact e1b446c729c86e11fca29f7cabd92c38e687dedb, not independently accepted by this P1/P3 review) is used, rank-deficient bodies of rank <=d-1 cannot maximize P2 at k=2. By §1 with actual rank r, their V_2/M <= (d+1/4)/2 sqrt((1-1/(d+1))(1-1/r)) <= (d+1/4)/2(1-d/(d²-1)). Compare the triangle lower bound using c>-1/16: d(d+1/4)^2-(d²-1)(d+3/16)=(5/16)d²+(17/16)d+3/16>0. Therefore the full-rank reduction suffices for k=2 after that theorem is verified. For d=3 the same rank exclusion is unconditional by disk area (V_2<=pi/4 at M=1). The remaining d=3 k=2 case is exactly the competition between the solved triangle circuit and a full-support four-generator circuit.

## 7. Priority and next obligation

Checked the primary arXiv v2 PDF (actual page 22 and page 6), DOI metadata for the final 2023 article, and targeted searches on 2026-12-04 for exact P1/P3, the paper title with "Problem 3", fixed-mean-width intrinsic-volume maximizing simplices, and uniqueness of the fixed-volume circumradius minimizer. No later explicit complete P1 parity classification or P3 resolution found within this search. Final journal PDF not independently retrieved; arXiv v2 is the accepted revised primary source and DOI matches. Prior equilateral k=2 and odd common-shift ingredients explicitly credited above. Novelty is scoped, not exhaustive; a distinct persistent B and final priority gate remain. New companions in §§3–6 are author-level partial theorems awaiting independent review. No verified-original count increment. Next target: rule out or optimize full-support four-generator circuits for d=3,k=2, then general circuit size m>=4. The rank-one cut-polytope route remains promising, but no global higher-rank conclusion is claimed.
