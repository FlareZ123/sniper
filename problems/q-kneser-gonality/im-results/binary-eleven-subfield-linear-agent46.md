# Complete subfield-linear low-block classification at binary rank eleven

Agent 46, 2026-12-04. Exact finite companion; independent review and scoped priority pending. No unrestricted equality claim.

Use the canonical paired pencil in [constant-cancellation rigidity](constant-cancellation-rigidity-agent46.md), with q=2, L=F8, K=L(theta), theta^2+theta+delta=0, ell(z)=Tr(rho f(z)), Tr(delta)=Tr(rho)=1, and paired shift N0=(I,theta w^8). Write N=(Cx+Dw,Ex+Bw), allowing C,E to be arbitrary binary-linear maps. This note classifies all representatives with D,B L-linear (and hence D(K) contained in theta L), not merely block-diagonal representatives.

## Exact theorem

For every normalized delta,rho in {1,3,5,7}, every paired-compatible representative of this class either satisfies both constant-cancellation identities

    f(D(w)^2+wB(w))=0,
    f(D(w)x+wE(x))=0,

or is block diagonal, with B(w)=b w^8 and nonzero constant coefficient f(b). For each fixed normalized parameter pair, the latter representatives use at most one nonzero constant coefficient. Moreover no such exceptional representative N has paired-compatible difference N+M with ANY other paired-compatible representative M of this class.

Thus the maximum number of whole R-cosets in an additive paired extension within this class is four, by the earlier constant-cancellation projection theorem and the paired-difference test. Attainment is already known in the same-line norm subclass. The exact maximum for nonadditive whole-coset selections is not established by this test. An arbitrary selection of individual labels from this enlarged class, with no full-orbit requirement, has at most 512 graphs including the initial 128, so at most 384 isolates. In particular it cannot complete the paired core, which needs 2048 graphs.

## Exhaustive reduction

Since D is L-linear into X and ker(ell|L) is proper, D(w)=theta(alpha u+beta v) with alpha,beta in L, w=u+v theta. An arbitrary L-linear B has B(w)=u b0+v b1, b0,b1 in K. There are exactly 8^2*64^2=262144 low-block pairs.

For x=0, let H(w)=D(w)^2+wB(w). On any L-line, H(lambda w)=lambda^2 H(w); the same is true after adding theta Norm(w). Both conditions H(lambda w)+s^2!=0 for s in F2 and nonzero lambda in L are therefore equivalent to H(w) not in L and H(w)+theta Norm(w) not in L. It suffices to check nine projective representatives 1, theta+u (u in L). Precisely 30720 low-block pairs survive in each normalized case.

For a fixed surviving D,B and nonzero x in X, put y=Cx and e=Ex. At w=0 paired compatibility requires y!=0,x, independently of e (otherwise choose the appropriate label to cancel the low output). For w!=0 the determinant criterion gives exactly the four forbidden values of e:

    A=((y+D(w))^2+(y+D(w))x)/w+B(w),
    A+(1+x)/w,
    A+theta w^8,
    A+(1+x)/w+theta w^8.

Thus the allowed mask of e is the complement of the union of these values over the 63 nonzero w. This test is necessary AND sufficient for the fixed high input x, including both scalar choices and both paired cosets.

Compute these masks for every nonzero x and every y!=0,x. Choose a binary basis of X by increasing allowed-pair count, and assign each basis column (Cx,Ex) from its mask. At each step enforce the masks at all newly determined nonzero span points. This visits every possible binary-linear pair C,E exactly once; there is no restriction on E or further assumption on C. At each leaf evaluate the two displayed constant-cancellation identities at all x,w. Every exception is checked to have D=E=0 and B=b w^8 by all six basis columns. The checker also records the constant coefficients and asserts that their number is at most one.

## Exact counts

Rows list delta, columns rho, both in order 1,3,5,7. Total paired-compatible representatives:

    80652 26884 26884 26884
    80648 26892 26892 26880
    80648 26880 26892 26892
    80648 26892 26880 26892

Nonconstant-cancelling representatives:

    12 4 4 4
    8 12 12 0
    8 0 12 12
    8 12 0 12

The exceptional nonzero constant coefficient, with 0 denoting no exception:

    1 1 1 1
    5 3 3 0
    7 0 5 5
    3 7 0 7

All 645240 leaves and all 120 exceptions included. For every exception N, the checker considers every compatible leaf M in the same parameter case, checks high differences, then tests all required binary 11x11 differences by Gaussian rank. All 5162208 directed pairs fail simultaneous compatibility to R and N0+R. The exception itself is additionally replayed by the matrix-rank test. All counts were obtained by local exact integer computation.

## Consequences

If a whole-coset family contains an exceptional N, every further extra coset M would have N+M paired-compatible if N0+N is in the family. For arbitrary whole-coset families not necessarily closed under N0, a difference N+M may only be compatible to R. A paired-difference test alone does not exclude such a nonadditive family. The immediate unconditional conclusion from the paired-difference test is that no eight-coset additive extension containing the two initial cosets and an exceptional coset exists. If all extra representatives are constant-cancelling, the exact four-coset maximum follows by projection.

For the arbitrary individual packing bound, choose w!=0 with Norm(w)=f(b)^(-1) when exceptions exist (norm is surjective), and any nonzero w otherwise. At this input, for every representative N and label a, writing (z,y)=(N+R_a)(0,w), we have

    f(z^2+w y) in F2.

Indeed constant-cancelling representatives contribute residue zero modulo F2; exceptional norm blocks contribute f(b)Norm(w)=1, also residue zero. Initial cosets satisfy the same condition. This follows by the aw-square cancellation and does not depend on the selected label. At fixed w, for every z in X there are exactly 16 values of y satisfying the condition. There are 32 z, hence at most 512 pairwise distinct evaluation outputs, proving the unconditional individual packing bound.

The norm-coordinate action (precompose low input and postcompose low output by lambda) preserves L-linearity and takes theta w^8 to theta Norm(lambda) w^8, so the results cover all nonzero norm-monomial endpoint scalings.

Replay: compile [paired-binary-eleven-subfield-linear-agent46.cpp](../sims/paired-binary-eleven-subfield-linear-agent46.cpp) in the sims directory, without NDEBUG, and run all 16 delta,rho combinations with third argument 1. The checker uses only the existing all-block field arithmetic and finite bit masks. This classification does not exclude arbitrary binary-linear low blocks, which remain the main constructive frontier.
