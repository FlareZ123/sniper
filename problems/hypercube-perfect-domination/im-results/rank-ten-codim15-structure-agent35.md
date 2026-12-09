# Rank-ten codim15/19 profile: parallel and rank-four obstructions

Agent 35, 2026-12-01. Partial theorem, independent review pending. Builds on the [mixed-profile obstruction](rank-ten-mixed-obstruction-agent35.md). All separations have exact integer replay in [rank-ten-codim15-check-agent35.js](../sims/rank-ten-codim15-check-agent35.js).

## Theorem

Let a perfect dominating set of Q19 or Q20 factor through a binary translation quotient of rank at most ten and have density less than 1/16. Then it has quotient mass 56, comprising **three size-eight codimension-15 components with pairwise distinct direction subspaces and 32 codimension-19 vertices**. (In Q20 the latter vertices form edges.) Moreover the XOR of all 32 high-class quotient vertices belongs to the intersection of the three lower direction subspaces. If the intersection is trivial their XOR is zero.

In particular no size-16 low component, nor any pair of parallel lower components, can occur. The unrestricted Q19/Q20 problem and the remaining nonparallel profile are not claimed solved.

## Projection and exact identities

Use the quotient notation of the previous papers. The remaining profile has low mass 24, high mass 32. Each codim15 component has mass a power of two at least 8: there are either three size-eight components or one size-eight and one size-16 component. Choose a size-eight component with direction subgroup H of rank three. The internal label set L0 has 4 labels in Q19 or 5 in Q20. All other 15 coordinate labels project to distinct nonzero generators L in W=G/H (rank seven), because the chosen H-coset is fully selected and distinct outside labels giving the same coset would double-dominate it. The L0 graph in H has diameter two (any two translates of a set of at least four labels in the eight-point group, including 0 as an additional possible step, intersect). Thus different selected components cannot meet the same H-coset. Every high-class vertex projects injectively: in Q19 a high component is a singleton, and in Q20 an edge wholly inside an H-coset would have 8 edges from its endpoints to six unselected fiber points, violating perfect domination.

Let a count full H-cosets (parallel low components), A their indicator in W, and B=(I+J)A the disjoint union of their closed external neighborhoods, where J is adjacency by L. Translate so A contains 0. No other selected fiber meets B or neighbors B: each point in a noncentral B-fiber is already dominated by the full component. A full fiber is itself a low component because it already has its full required internal degree. Write k(x) for the number of low-class selected points in the remaining fiber x, g(x) for its high-class indicator, and p=k+g. All these supports avoid the distance-two neighborhood of A. The masses are K=24-8a for k, P=K+32 for p. Every nonzero k is a power of two 1,2,4, the size of the intersection of the relevant affine low component with an H-coset. Within a low component this multiplicity is constant. Put K2=sum k(x)^2 and K1=number of singleton partial low fibers. For a=1 the possibilities (K2,maximum spectral weight for nonzero k-hat,K1) are (16,11,16),(24,12,8),(32,12,0),(40,14,8),(48,14,0),(64,14,0). For a=2 they are (8,11,8),(16,12,0),(32,14,0). These lists allow extra impossible shapes, harmless for exclusion.

The projected aura equation is

    (5I+J)p = 8(1-B)+4k.

Indeed the original selected-neighborhood identity summed over H-fibers, with internal H-degree n-15, gives this equation. Equivalently, each occupied low fiber of mass m gives Jp=8-m, whereas each high fiber gives Jp=3. Empty residual fibers need eight external selected neighbors and Jp=0 on B. In Q19, a fiber of mass m=2 or 4 must internally induce an edge or a clique on four points respectively: its induced degree d satisfies m(4-d)<=8-m, forcing d=m-1. In Q20 m=2 or4 is impossible by m(5-d)>8-m (d<=m-1). In Q19 these fat fibers internally dominate all their unselected points exactly once, so every external selected adjacency goes to their own component, and occupied adjacent fibers have the same m. Singleton low fibers have seven projected occupied neighbors, all singleton. Let t count their edges to high fibers; 0<=t<=3K1, since at most three of their projected adjacencies can go outside their own component. This gives the following identities, with ordinary counting inner products:

    <p,p>=K2+32; <k,k>=<k,p>=K2
    <p,Jp>=96+8K-K2; <k,Jp>=8K-K2
    <p,J^2 p>=64(128-16a)-55*32-16K+K2
    <k,Jk>=8K-K2-t; <k,J^2 p>=112K+K2-4t.

For the last identity, a fat fiber of mass m has (8-m)/m occupied neighbor fibers of mass m, so J^2p=112+m there; a singleton has J^2p=113-4 times its number of high neighbors. All cross moments of A with k,p through J^2 vanish; <A,A>=a, <A,JA>=0, <A,J^2A>=15a by disjoint closed neighborhoods. Likewise k,p and their first two J iterates vanish at 0, while A(0)=1, JA(0)=0, J^2 A(0)=15.

For a nonconstant character of W let w be its weight on L, z=15-2w, alpha=A-hat, k and p now denoting Fourier coefficients. Taking the unnormalized Walsh transform of the aura equation gives

    (10-w)(p+8alpha)=16alpha+2k.

The 127 nontrivial characters have total w=960 and total w(w-1)=6720, since the 15 labels are distinct and nonzero. The k coefficient is a multiple of eight, since every contributing component is an affine subspace of mass 8 or16 in the original quotient. If nonzero, its weight is at most 15-d_ext where d_ext is the smallest number of internal labels outside H among partial low components (at least 4,3,1 for multiplicity 1,2,4 in Q19 and no smaller in Q20). Also |p|<=P, |p-k|<=32, p even. Values of alpha are 1 for a=1, 0 or2 for a=2, and -1,1,3 for a=3. Enumerate these possible character categories, retaining all at resonance w=10 for which the displayed equation permits p.

## Certificates and code inequalities

For a binary linear code of length n (including a subcode), the sum of the Krawtchouk polynomial K_j(w) over its codewords is its size times the number of weight-j dual codewords, by character orthogonality. Here K_j(w)=sum_i (-1)^i binom(w,i)binom(n-w,j-i). Consequently the sum over its nonconstant characters is at least -binom(n,j). The length-15 code evaluating characters on L is binary linear, and so are all the character subspaces used below. No code classification or solver is assumed.

Use the common moment convention sum f-hat = 128 f(0)-mass(f), sum z^j f-hat h-hat =128<f,J^j h>-15^j mass(f)mass(h), and analogous first moments. The first 28 equality rows of the checker are: number and first two factorial moments of w; for each of A,k,p its first moments with z^0,z,z^2; all six pairwise products at z^0; the five J moments (A,A),(A,k),(A,p),(k,p),(p,p); the four J^2 moments (A,A),(A,k),(A,p),(p,p); and the linear combination <k,J^2p>-4<k,Jk> eliminating t. Inequalities are the two t bounds and the MacWilliams bounds for j=3..15. This constructs a nonnegative integer count vector for every actual PDS.

Every case below adds necessary rows or deletes impossible categories. The checker uses the convention E x=b, C x<=d, x>=0. For an integer vector (u,v) with v>=0, if every column of u E+v C is nonnegative and u b+v d<0, feasibility is impossible: 0<=(u E+v C)x<=u b+v d<0. All row and column products are evaluated with BigInt. The exploratory solver is not part of the proof.

### One full H-coset: XOR restriction and exclusion of mass-16 component

Let h be the XOR of the 32 occupied high fibers. For a character chi, g-hat = 32-2|{x in g: chi(x)=-1}|, so p-hat is 2 modulo 4 precisely when chi(h)=-1, since k-hat is divisible by eight. Thus either there are zero such characters, or there are exactly 64. Add the latter count equality for each of the six possible (K2,sup,K1) triples; six integer certificates exclude them. Therefore h=0. This implies that in G the XOR of the high vertices lies in H.

If the remaining low component has mass 16 then k-hat is a multiple of 16. Its multiplicity m is constant, giving K2=16m with m=1,2,4; p-hat is divisible by four from the XOR result. Three certificates on these restricted categories exclude the mass-16 component.

### Two parallel lower components

Here A consists of 0 and s with s outside the distance-two neighborhood of 0. Modulo <s> the 15 labels remain distinct and nonzero, because neither s nor a sum of two labels equals s. Each of the two character cosets (chi(s)=+ or -) has 64 characters, first weight moment 480, second factorial moment 3360. Alpha=2 on the plus coset and 0 on the minus. Since k,p and their J iterates through order two vanish at both 0 and s, their corresponding sums on each coset are zero before deleting the constant character. This gives the next 18 equality rows.

The remaining low component is one affine rank-(3-log2 m) subspace in W with constant multiplicity m, so k-hat takes only -8,0,8. Its projected direction subspace U is generated by at least 4,3,1 distinct labels for m=1,2,4, respectively. Every element of U is at distance at most two from zero (dimension three with >=4 labels, dimension two with all three labels, or dimension one). Hence s is not in U. Exactly 8m characters annihilate U and s simultaneously, including the constant. This gives the equality that alpha=2 and k-hat nonzero occurs 8m-1 times.

For the high XOR h, distinguish h=0, h=s, and h independent of s. The counts of p-hat congruent to 2 mod4 in the (alpha=0,alpha=2) cosets are (0,0),(64,0),(32,32) respectively. Include these two counts. This yields nine cases in all.

For m=4 and h=0, add four further sets of moments. The projected partial low component has two fibers x and x+b with b one of the external labels. The vectors s,b are independent. Of the 15 labels only b belongs to <s,b>, because s is neither a label nor a sum of two labels. The four character cosets defined by chi(s),chi(b) each have size32; their weight sums are 224 if chi(b)=+, 256 if chi(b)=- (the other 14 labels are balanced). Moreover k-hat is nonzero iff chi(b)=+, and then its sign is chi(x). The vector x lies outside <s,b>, since the component avoids the distance-two neighborhood of A. Thus half of each active coset has positive k-hat. Subtract the constant character as appropriate. Finally apply the MacWilliams inequalities to the full character group, the chi(s)=+ subspace, the chi(b)=+ subspace, and their intersection. This gives all the extra rows for this case. The nine certificates exclude two parallel lower components.

### Three parallel lower components

Write A={0,s,t} with s,t distinct and nonzero, and let S=<s,t>. All three nonzero differences in S are differences of centers, thus none is a label or sum of two labels. The 15 labels projected modulo S are distinct and nonzero. Each of the four character cosets defined by restrictions to S has size32, weight sum240 and second factorial moment1680. In the alpha=3,-1 groups there is one coset each; in the alpha=1 group two cosets. Here k=0, P=32, and the only possibly occupied vertex of S outside A is s+t. Write q=p(s+t) in {0,1}. This vertex is not in B, so Jp(s+t)=8-5q. At the other three vertices p and Jp vanish. Summation over the character cosets (Fourier inversion on S) therefore gives sums of p-hat and z p-hat equal to 32q and 32(8-5q) in alpha=3 and -1, and -64q and -64(8-5q) in alpha=1, before deleting the constant character. The two certificates exclude q=0 and q=1.

## Further geometry of the surviving case

For three mutually nonparallel mass-eight low components, fix any anchor H as above. Write U,V for the directions of the other two projected affine components, and x+U,y+V for their supports. Each of U,V is generated by its external internal labels and has diameter <=2 in L. If x belonged to U+V, the support x+U would meet V, contradicting distance >=3 from 0. Similarly y is outside U+V, and x+y is outside U+V because the two projected supports are disjoint. Thus x,y are linearly independent modulo U+V and dim(U+V)<=5. This is a useful exact restriction for the remaining Fourier/geometry problem. Applying the XOR restriction for every anchor shows the claimed intersection condition.

## Evidence and status

Twenty integer certificates, over exact necessary Fourier categories, are replayed by the accompanying dependency-free Node script. This is a theorem on a restricted quotient frontier, not a complete solution of the original problem. The remaining case is three size-eight components with distinct directions; both the rank-ten existence question and unrestricted Q19/Q20 minima remain open. No original-problem count change. An exploratory sign error in inequality-certificate generation was caught and corrected before these files were committed; the checker enforces the correct nonnegative upper-bound multipliers.
