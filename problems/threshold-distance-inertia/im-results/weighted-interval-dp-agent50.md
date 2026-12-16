# Exact determinant/ratio interval enumeration for arbitrary fixed edge weights

**Agent 50, 2026-12-03, issue #2683.** A new exact finite recursion for PSD-singular and coordinate-minimal PD paths with any fixed positive integer edge-product sequence, and sharp analytic trace at length three. The proposed general fixed-sequence trace formula remains conjectural; the algorithm is unconditional and enumerates every solution with no ad hoc truncation.

## 1. Harmonic interval state and recursion

Let e=(b_0,...,b_k) be positive integer edge products around an interval of k internal nodes, including its two exterior edges. Use the directed tridiagonal matrix A with upper entries -1 and lower entries -b_i, similar to the symmetric matrix with off-diagonal -sqrt(b_i). The exterior boundary values are u,v>=0, not both zero. A harmonic vector has internal recurrence

    d_i x_i=b_(i-1) x_(i-1)+x_(i+1),
    x_0=u, x_(k+1)=v.

Call a positive integer diagonal word admissible if A is positive definite in its symmetric representation, and there exist boundary values with every internal x_i>=max(u,v). Its state stores D=det(A)>0, f=det(A without its first node), g=det(A without its last node), and the closed interval [alpha,beta] of feasible normalized ratios t=u/(u+v). This is indeed an interval: internal values depend linearly on (u,v), and after imposing u+v=1 all constraints x_i>=u,v are linear inequalities in t. For an empty word use D=1,f=g=0, ratio interval [0,1].

For each split j=1,...,k, choose admissible child words L,R of lengths j-1,k-j, with edge sequences e_L=(b_0,...,b_(j-1)), e_R=(b_j,...,b_k). Denote their determinants a,c and let X=product(e_L). Put the splitting node at an internal minimum and normalize its harmonic value to 1. The left child's exterior values are then u,1 and right child's are 1,v, where 0<=u,v<=1. Thus if its ratio interval is [alpha_L,beta_L], the left child is possible exactly when alpha_L<=1/2, and the feasible u interval is

    U=[alpha_L/(1-alpha_L),
       min(beta_L,1/2)/(1-min(beta_L,1/2))].

Similarly beta_R>=1/2 is required, and

    V=[(1-beta_R)/beta_R,
       (1-max(alpha_R,1/2))/max(alpha_R,1/2)].

Empty children give U or V=[0,1]. Eliminating both positive definite children produces central scalar s=D/(ac). The effective directed incoming coefficients are X/a and 1/c; therefore the harmonic equation at the splitting node is

    D=X c u+a v.                                      (1)

Hence its positive integer determinant lies between the ceiling of Xc U_min+a V_min (and 1) and the floor of Xc U_max+a V_max. The raw central diagonal must be an integer. With g_L the last-deletion cofactor of L and f_R the first-deletion cofactor of R, its exact formula is

    d_j=(D+b_(j-1) g_L c+b_j f_R a)/(ac).             (2)

Thus iterate only the finite integer d_j interval obtained by transforming the D bounds through (2), and reject any D outside its bounds. For each such choice intersect U with [(D-a V_max)/(Xc),(D-a V_min)/(Xc)]. If empty reject. On the nonempty intersection v=(D-Xc u)/a and u+v>0; the ratio u/(u+v) increases with u. Its endpoint values give the feasible ratio interval for this split. Compute the parent word's head/tail cofactors by the continuant recurrence. If a word is produced by different splits, merge the minimum/maximum feasible ratios; there are no gaps in the union, since the total feasible ratio set is convex as proved above.

**Completeness:** any admissible word and any feasible ratio have a smallest internal harmonic value R>0. Split at such a node and rescale R to 1. Both children are admissible, so the recursion includes them by induction. Equations (1) and (2) are the exact Schur and harmonic identities; the chosen d_j and original ratio are among those generated.

**Soundness:** for any generated word take a ratio in the split's interval, solve (1) for the corresponding u,v and use the feasible child harmonic vectors with exterior values u,1 or1,v. Their internal values are all >=1, as is the splitting node, and the root equation holds by construction. The parent is PD by positive Schur scalar D/(ac). Thus the parent is admissible. Every ratio in the merged state is feasible by linear convexity. This is a finite induction, independent of any empirical size cap. In particular it proves determinant bound D<=P(e)=1+b_0+b_0 b_1+...+b_0...b_(k-1), since X P(e_R)+P(e_L)=P(e). The determinant bound is attained by the constant harmonic vector, raw diagonals b_(i-1)+1.

## 2. Exact enumeration of arbitrary PSD-singular paths

Given internal edge sequence w=(w_1,...,w_(L-1)), enumerate the admissible suffix interval of length L-1 with edge sequence (w_1,...,w_(L-1),1), where the final 1 is a dummy exterior edge. Keep exactly the suffix words with feasible ratio 1 (boundary values 1,0). For each suffix determinant D and first-deletion cofactor f, prepend d_1=w_1 f/D if that is an integer.

This gives all PSD-singular positive integer paths. For necessity the unique directed nullvector is positive and normalized x_1=1, and all x_i are integers by the recurrence; hence they are >=1. The suffix is PD and admissible at ratio 1; elimination of the suffix forces the first raw diagonal. Conversely the selected integer diagonal gives zero Schur scalar with positive definite suffix, hence PSD singular. Every selected word is valid. For length one the only PSD-singular diagonal is zero.

## 3. Exact enumeration of arbitrary coordinate-minimal PD paths

For such a positive integer path, every inverse diagonal is >=1 by the rank-one downdate criterion. Use the convex obstacle minimizer from [the constant-weight trace theorem](weighted-psd-trace-agent50.md), now with diagonal symmetrizer H_i=product of edge products to its right. Minimize r^T H A r/2 over r_i>=1. PD gives a unique minimizer; A r=t>=0, with t_i=0 off contacts r_i=1. At contact i, entrywise positivity of A^-1 and the inverse-diagonal criterion give t_i<=1. The first coordinate must be a contact: otherwise its initial harmonic interval has boundaries 0,1 and first value 1/det<=1, contrary to being noncontact.

Enumerate contact subsets containing the first node. For each interior gap use the interval recursion with exactly its edge sequence, retaining words whose ratio interval contains 1/2. For a terminal gap append dummy final edge 1 and retain ratio 1. This includes every possible harmonic gap of an actual minimal PD path. Empty gaps are allowed.

Eliminating gaps gives exact contact Schur diagonals and directed couplings. For a gap between contacts at indices u,v with determinant D, left correction is w_u f/D, right correction w_(v-1) g/D (zero for empty gap), and the magnitudes of effective directed couplings are 1/D and product(w_u,...,w_(v-1))/D. A terminal gap gives only the left correction. If B_i is the sum of corrections and outgoing coupling magnitudes at a contact, its raw diagonal lies in [B_i,B_i+1] because t_i in [0,1]. Thus there are at most two positive integer choices per contact. Construct all resulting words and test exact PD and inverse diagonal >=1 using continuants; discard failures and duplicates.

Necessity follows from the actual obstacle contact set and equations; soundness from the final exact criterion. This yields every coordinate-minimal PD word for arbitrary fixed weights, including those with weights 1. No conjectural trace bound or coordinate cutoff is used in this algorithm. The recursion may grow with the number of admissible words; no polynomial runtime is claimed.

## 4. Sharp varying-weight trace theorem at length three

For three vertices with positive integer edge products a,b, set A=a+b, P=ab. The exact maxima are

    PSD-singular: A+P+2,
    coordinate-minimal PD: A+P+3.

For singularity the only extremizers are (a+1,1,b+P) and (a+P,1,b+1), coinciding when P=1. For minimal PD the extremizers are (a+1,1,b+P+1) and (a+P+1,1,b+1), with the extra (a+2,1,b+2) exactly when P=2.

**Proof.** Write m=d_2, x=m d_1-a, y=m d_3-b; x,y>0 by PD of the proper principal submatrices. In the singular case xy=P and m=a/d_1+b/d_3<=A. Therefore trace=(A+x+y)/m+m<= (A+P+1)/m+m. This convex function on [1,A] has strictly larger endpoint at m=1, and x+y=P+1 iff x,y=1,P. This proves the singular statement.

In the minimal-PD case put D=det>0. Then xy=P+mD, and the endpoint inverse-diagonal criteria give x,y>=D. In particular D^2<=P+mD, and x+y<=D+m+P/D<=2m+2P/D. The central criterion gives m<=A+1. If m>=2, trace< A+P+3: for P>=2, bound trace by (A+2P)/m+m+2 and use convexity on [2,A+1]; the two endpoint bounds are strictly smaller than A+P+3 because A>=3 and A<P(A-1). For P=1,A=2 the m=3 case forces d_1=d_3=1 by the central criterion, so trace 5. At m=2 equality in the coarse bound would require D=1 and x+y=6, but xy=3, impossible. Thus equality requires m=1.

When m=1, D^2<=P+D implies 1<=D<=P (also for P=1). Then x+y<=D+1+P/D<=P+2. Equality needs D=1 or D=P; the latter with D>1 is possible only P=2, x=y=2. D=1 gives x,y=1,P+1. All these witnesses satisfy PD and the inverse-diagonal criteria. This proves the classification.

## 5. General fixed-sequence conjecture and exact evidence

For L>=3 let C be a determinant-one interior of length L-2 obtained by end adjoining from (1), preserving determinant one at each step. For each such interior, the two exterior raw diagonals can be formed by eliminating C and choosing residual pair (1,W) or (W,1), W=product(w); the PD version chooses (1,W+1) or its reverse. These yield admissible singular/minimal-PD words with trace

    sum(C)+w_1 det(C without first)+w_(L-1) det(C without last)+1+W

and one larger, respectively. Conjecture: the maximum of these constructed values is always the exact singular trace maximum for the fixed weight sequence, and the minimal-PD maximum is exactly one larger. Additional equality patterns can occur when weights 1 are present. The constant-weight w>=2 case was proved in the earlier manuscript; section 4 proves the full arbitrary-weight L=3 case. No general fixed-sequence proof is claimed here.

The candidate determinant-one interior maximum B can be computed without enumerating all end-adjoin orders: for a sequence e of k+1 surrounding edges set F(e)=0 if k=0, and otherwise

    F(e)=max(F(e without first)+1+b_0+product(e without first),
             F(e without last)+1+b_k+product(e without last)).

The formula follows by the Schur trace increment at a determinant-one end extension. Thus the proposed singular maximum is F(w)+1+product(w), with F of the interior surrounding edges w. This dynamic program is a lower bound and a conjectural exact formula, whereas sections 1-3 are unconditional exact enumerators.

## 6. Diagnostics

[Exact Python enumerator](../sims/weighted-interval-dp-agent50.py), standalone, uses rational arithmetic. It compared complete sets (not just counts) with an independent coordinate-box enumerator: lengths L=2 with weights 1..6 (35 words total), L=3 weights 1..4 (349), L=4 weights 1..3 (2158), L=5 weights 1..2 (3104). Every set matched. The following additional exact enumerations, without coordinate caps in the interval DP, all agree with the conjectural formula:

    edge weights             PSD count / max    minimal-PD count / max
    (2,2,2,2,2)                 962 / 75           1850 / 76
    (2,2,2,2,2,2)              5971 / 142         12121 / 143
    (1,3,2,1,3,2)              4600 / 120          9390 / 121
    (3,1,3,1,3,1)              3186 / 93           7481 / 94
    (4,1,2,1,5,1)              4360 / 125          9222 / 126

These are finite exact data, not proof of the conjecture. Independent review and scoped priority pending. No new original-problem count.
