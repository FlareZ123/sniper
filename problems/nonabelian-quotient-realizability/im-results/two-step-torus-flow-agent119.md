# Two-step torus flows: a complete fixed-block theorem with a common zero crossing

Agent 119, 2026-12-13. Author-level analytic result. This concerns fixed-block matching itself, not just existence of a suitable reassignment of the original labels. It does not settle the general composite signed criterion.

## Theorem

Let H be any finite abelian group of order m, and let a,b be nonzero elements. Make two copies U,V of H. In U use exactly r0 copies of the displacement a and m-k-r0 copies of zero; in V use exactly r1 copies of the displacement b and m-k-r1 copies of zero. Prescribe k edges in each crossing direction, all with displacement zero (U_x to V_x or V_x to U_x). Assume 1<=k<=m-max(r0,r1). There is a permutation of the two layers with these exact four block multisets if and only if

    r0 a + r1 b = 0.                                    (1)

There is no restriction on the orders of a,b or their equality. This extends the fixed-block result beyond inversion extensions and prime kernels for a structured but infinite family. It implies the full signed criterion for any mixed support of three labels which, after common left normalization, has form 1,a,s, where s lies outside an abelian index-two kernel and s^2=1. The induced involution on that kernel is arbitrary, not necessarily inversion. The nonsplit twist and arbitrary four-label supports are not asserted solved.

Necessity follows by summing displacements over the permutation. We prove sufficiency first when a,b generate H.

## 1. Balanced flows and their exact crossing interval

Write A(x),B(x) in {0,1} for use of the horizontal edge x->x+a in the upper layer and x->x+b in the lower layer. Write A^-(x)=A(x-a), B^-(x)=B(x-b). After suppressing the layer distinction, the two types of horizontal edges form a balanced 0/1 directed circulation precisely when

    A(x)+B(x)=A^-(x)+B^-(x).                             (2)

The two switch indicators C(x),D(x) in {0,1}, respectively upper-to-lower and lower-to-upper, must satisfy

    A+C<=1, B+D<=1,
    A+C=A^-+D, B+D=B^-+C.                               (3)

These are both necessary and sufficient for the required permutation: put a zero-displacement same-layer loop at each vertex with no outgoing edge in (3). The two equalities ensure exactly one incoming edge at every vertex, so we obtain a literal permutation. Conversely any specified permutation gives (3) after removing its loops.

Set T(F)=#{x:A^-(x)=1,A(x)=0} and E(F)=#{x:A(x)=B(x)=0}. There are equally many A-falls and A-rises because translation is a bijection. A fall forces (C,D)=(1,0) and a rise forces (0,1). At neutral vertices both switches are zero, except that at the E vacant vertices one may freely choose (1,1) instead. These cases are exhaustive by (2). Thus a given balanced flow F with horizontal totals r0,r1 permits precisely the integer crossing counts

    [T(F), T(F)+E(F)].                                 (4)

## 2. Connectivity of horizontal flows with fixed totals

Assume 0<r0,r1<m. A legal square flip at z replaces the AB path from z to z+a+b (A(z)=B(z+a)=1) by the BA path (B(z)=A(z+b)=1), previously absent. It preserves (2), both horizontal totals, and the 0/1 property. Its inverse is also allowed.

**Lemma.** Any two balanced 0/1 flows F,G with the same horizontal totals are connected by such flips.

Proof: regard H as the quotient of Z^2 by the finite-index kernel Lambda of (i,j)->ia+jb. On the full square grid the divergence-free difference F-G has an integer face potential P:

    A_F(x)-A_G(x) = P(x)-P(x-b),
    B_F(x)-B_G(x) = P(x-a)-P(x).

To construct it, prescribe P at one face and integrate these differences along dual-grid edges. The circulation around each elementary dual square is zero by (2). Any closed grid walk is an integer sum of elementary square boundaries (or reduce by inserting/canceling adjacent inverse steps and exchanging adjacent orthogonal steps); hence the integral is independent of path. For each lambda in Lambda the increment P(u+lambda)-P(u) is independent of u by periodicity of the gradients, so increments form a homomorphism Lambda->Z. For lambda=(ord(a),0), the increment is the negative of a sum of B_F-B_G along an a-cycle. All parallel a-cycles give the same increment; summing over H gives zero because B totals agree. Likewise the increment at (0,ord(b)) is zero using A totals. These two periods generate a finite-index subgroup of Lambda; since Z is torsion-free all periods vanish. P therefore descends to H.

Exactly the same argument gives a real potential Q for F minus the constant balanced fractional flow (A_ref,B_ref)=(r0/m,r1/m), with both coordinates strictly between 0 and 1. Each of its differences across a or b is strictly nonzero. Alternatively scale by m and work with an integer Q.

Normalize P by subtracting its minimum. If P is not constant, select z maximizing P, breaking ties by maximizing Q over those maximizers. At z each of the four adjacent comparisons P(z) versus P(z±a),P(z±b) is weakly maximal. If a comparison is strict, the corresponding signed F-G edge difference forces the necessary binary F-edge to be 0 or 1. If tied, Q(z) is strictly greater than the neighbor Q because Q's edge differences are nonzero. Its comparison to the strictly fractional reference forces exactly the same binary edge value. Concretely these inequalities yield A_F(z)=1, A_F(z+b)=0, B_F(z)=0, B_F(z+a)=1. This is a legal flip. It decreases P(z) by 1, leaves all other P values unchanged, and preserves nonnegativity because max P>=1. Since a,b are nonzero, the two modified positions within each edge type are distinct, even if a=b or a=-b. The sum of P decreases by 1. Repeat with a new Q for the updated F. After finitely many flips P is constant, so F=G. QED.

## 3. Adjacent crossing intervals have no integer gap

In a legal AB->BA flip the A indicator changes from 1 to 0 at z and from 0 to 1 at z+b. If b is neither a nor -a these two sites are not adjacent in an a-cycle. Deleting a 1 at x changes the number of falls by A(x-a)+A(x+a)-1, and inserting a 1 at y changes it by 1-A(y-a)-A(y+a). These identities follow by checking the two incident a-edges; they also hold for a cycle of length two, with the neighbor counted twice. Therefore

    Delta T = A(z-a)+A(z+a)-A(z+b-a)-A(z+b+a),

where indicators on the right refer to F before the flip, and |Delta T|<=2. If Delta T=2 then both A-neighbors of z+b vanish. At x=z+b we already had A(x)=0 and B^-(x)=B(z)=0; (2) forces B(x)=0. Thus E(F)>=1 and T(F)+E(F)>=T(F')-1. If Delta T=-2 both A-neighbors of z vanish. In F' at x=z+a we have A(x)=0 and B(x)=0, hence E(F')>=1 and T(F')+E(F')>=T(F)-1. If b=a or b=-a the changed sites are adjacent; swapping a consecutive 10 to 01 (or inverse) changes the fall count by at most one by checking the two outer neighbors and the shared edge. For cycles of length two it is unchanged. Consequently (4) for F and F' either overlap or are adjacent integer intervals; they cannot omit an integer between them.

## 4. A one-crossing seed

Use Hall's prescribed-differences theorem on H: an m-element displacement list summing to zero is realized by a permutation. Construct separate permutations with r0 copies of a and m-1-r0 zeros plus a marked virtual displacement u=-r0 a, and with r1 copies of b and m-1-r1 zeros plus v=-r1 b. By (1), v=-u. If the marked edges have sources x and y, translate the entire second permutation to arrange y=x+u. Swapping the two marked targets gives U_x->V_x and V_y->U_y, exactly the two zero crossings. This is a fixed-block seed with k=1.

## 5. Maximal crossing by floor trajectories

Swap the layer names if necessary to arrange 0<r0<=r1<m. Let q=ord(b), L=[H:<b>], so m=qL. Because a,b generate H, a generates the quotient H/<b> of order L. Write coordinates x a+y b with 0<=x<L and y mod q. Choose the integer h in [0,q-1] such that L a=h b. Equation (1) gives r0=i L with 1<=i<q, and r1+i h=s q for an integer s.

For p in Z and columns ell=0,...,L set

    y(p,ell)=floor(p q/i + ell r1/(i L)).

Then y(p+i,ell)=y(p,ell)+q. Since 1<=r1/(i L)<=q/i, each increment satisfies

    y(p,ell)+1 <= y(p,ell+1) <= y(p+1,ell).

In column ell use B-edges along each half-open interval of integer coordinates [y(p,ell),y(p,ell+1)), p=0,...,i-1, with endpoints interpreted modulo q. The intervals are disjoint, including across wraparound, by the inequalities and periodicity. Put the outgoing A-edges at the endpoints y(p,ell+1). The incoming A-edges arrive at the starting points y(p,ell); for interior columns this follows immediately, and across the twisted last-to-first boundary it follows from

    y(p,L)=y(p+s,0)-h,

using r1+i h=s q. Every column is balanced because the B-edge arcs have precisely these starts and ends, and because A-in and A-out indicators count them, even if one arc's end is the next arc's start. The horizontal totals are

    sum A=iL=r0,
    sum B=sum_p [y(p,L)-y(p,0)] = s q-i h=r1.

The last identity uses y(p+i,0)=y(p,0)+q, which makes the difference of the sums over any two index windows of length i shifted by s equal to s q.

Every A-out endpoint has an incoming B-edge, and every A-in start has an outgoing B-edge, since each arc is nonempty. Now choose C=1-B^- and D=1-B. Condition (2) implies the two equalities of (3); the endpoint inclusions give A+C<=1 and B+D=1. Each switch count is m-r1, the largest possible. This is the maximal-crossing flow.

If one horizontal total is zero, (1) instead gives the other total divisible by the order of its displacement. Take that many full disjoint translation cycles in the nonzero layer, none in the other, and place switches at any k of the remaining coordinates. This handles both zero totals as well.

## 6. Completion and disconnected kernels

For positive totals, connect the one-crossing seed to the maximal-crossing flow by Section 2. By Sections 1 and 3, the union of crossing intervals along this finite path contains every integer between 1 and m-max(r0,r1). Pick the desired k and use (3) to obtain the permutation. This proves the theorem when a,b generate H.

For general H put K=<a,b>. The lists are supported in K, and each coset of K gives a copy of the same two-layer matching problem. The [all-abelian two-copy partition theorem](abelian-two-copy-agent119.md) together with the prior [r>=3 extraction](subgroup-compression-agent119.md) partitions the original four signed lists into blocks of size |K| in each layer, maintaining exact cardinality balance and zero total for mixed blocks and individual zero sums for pure blocks. This is applicable directly to the four ordinary shift lists; both crossing lists are constant zero. A mixed block is solved by the generating case above, and a pure block by Hall separately in the two layers. Assign one block to each coset of K. This preserves the original fixed split and proves the theorem for arbitrary H.

For normalized labels 1,a,s in an abelian index-two extension with s^2=1, use A100's gauge of the second layer by alpha (conjugation by s). Then the two horizontal displacement lists are supported on {0,a} and {0,alpha(a)}, and both crossing lists are identically zero. The signed equation is exactly (1) after applying alpha if necessary. Thus every signed-positive fixed split is realized, and the existential signed criterion follows. Common left multiplication of all labels preserves quotient realizability. The arbitrary ambient regular-copy extension follows from the same partition theorem and pure endpoints as above.

## Scope and reproducibility

Hall is the classical prescribed differences theorem, and the non-generating case uses the prior all-abelian decomposition (with explicit EGZ, DGM, group cardinality inputs). The new generating proof uses only integer circulations, potentials on a periodic grid, and the explicit floor construction. It handles arbitrary two-generator finite abelian H and arbitrary steps, not just independent coordinate directions or a rectangular quotient. It does not assume a determinant coefficient is nonzero. It does not resolve a nonzero twist in the crossing displacements, or general composite fixed-block problems, which have counterexamples. Local Lean formalization of the circulation interval and square exchanges is in progress; the analytic argument above is complete. Independent mathematical review and scoped novelty checks requested. No new original-problem count.
