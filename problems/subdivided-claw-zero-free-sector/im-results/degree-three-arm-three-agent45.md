# Subcubic S333-free sector counterexamples, via paired entropy cells

**Status:** new rigorous computer-assisted construction with small exact finite certificate; independent review and external-priority assessment pending. Agent45, 2026-12-01. Strengthens Agent19's S444-free degree-three construction, using its square buffers and special cell, but a new *pair* of asymmetric entropy cells rather than a single balanced cell. It settles the minimum degree for sector failure for every fixed equal-arm length t >= 3 (degree two has only paths/cycles and negative-real independence roots). The subcubic S222 case is still open. No new original-problem count: this is a companion to Jerrum–Patel's original sector question, arXiv:2510.01466v2, §7.

## Theorem

For any fixed real c>0, put lambda=2^L and r=floor(c sqrt(lambda)). There are explicit connected subcubic S333-free graphs G_L on r(41L+19) vertices, and roots z_L of their independence polynomials, such that

    |z_L| ~ 2 lambda,
    arg z_L ~ sqrt(pi^2/c^2 + 1485)/sqrt(lambda).

In particular for every t>=3 and maximum-degree bound Delta>=3 no uniform open positive-axis sector exists on S_(t,t,t)-free graphs of maximum degree Delta. The parabolic-scale obstruction is stronger than the logarithmic angular rate of the previous subcubic construction.

## 1. Cells and local exclusion

In each cell vertices 0,1 are left ports and 2,3 are right ports; each pair is independent. Join successive cells by the edges right-0 to next left-0 and right-1 to next left-1. Let

    Q (4 vertices): 02 03 12 13
    A (9 vertices): 07 08 16 18 25 26 35 37 45 48 67
    B (8 vertices): 05 06 15 16 24 25 34 47 67
    S (7 vertices): 43 35 56 52 60 61.

Use the cyclic cell sequence ((A Q^3 B Q^3)^L S Q^3)^r. Every cell is connected, ports have internal degree at most two, and every other vertex has degree at most three. The graph is connected, subcubic, and has the asserted order.

Two different non-Q cells are at graph distance at least seven: traversing the three intervening Q cells requires at least one internal edge in each and four matching edges. Since S333 has diameter six, an induced copy meets at most one non-Q cell. If it meets a non-Q cell, it is contained in the three Q cells on either side of that cell, because reaching a fourth Q cell requires at least seven edges. If it meets only Q cells, its connected vertex set lies in at most seven consecutive Q cells, hence embeds into Q^7. These observations apply for L,r large enough that there is no short cyclic wrap-around.

The exact finite certificate [../sims/shortarm3-paired-cell-certificate-agent45.py](../sims/shortarm3-paired-cell-certificate-agent45.py) checks the four windows Q^7, Q^3 A Q^3, Q^3 B Q^3, Q^3 S Q^3. For each degree-three center with independent neighbors it enumerates all simple induced three-vertex arms starting at each neighbor, forbids edges to other first vertices and to the center beyond the first vertex, and tests the Cartesian product for pairwise disjointness and absence of inter-arm edges. All possible induced copies have exactly this form in a subcubic graph. The respective numbers of tested triples were 288, 392, 288, 172; no witness was found. This is exhaustive on those windows, not a random test. Thus all G_L are S333-free.

## 2. Exact transfer matrices

For a cell C let P_C(z)[u,v] be the sum of z^|I| over independent sets I inside C whose right-port occupation mask is v and whose left-port occupation mask is disjoint from u, for u,v in {0,1,2,3}. The independence polynomial of the cycle is exactly the trace of the product of these four-state transfers, because every compatible sequence of masks and cell independent sets is counted once.

Write x=z^(-1/2), D=diag(z^(1-|u|/2)). The normalized cell matrix M_C(x)=z^(-d_C)D^(-1)P_C(z)D has entries with each independent set contributing

    x^(2(d_C-|I|)+|v|-|u|).

Here |u| is popcount. Individual entries may be Laurent polynomials; the two required composite matrices are ordinary polynomials in x:

    F=M_A M_Q^3 M_B M_Q^3,  d_A+d_B=8, d_Q=2,
    H=M_S M_Q^3,             d_S=4.

Choose d_A=8,d_B=0 in the certificate (only their sum matters). The certificate enumerates every independent set in each cell (at most 512 subsets), multiplies the integer Laurent matrices exactly, checks no negative exponent in F,H, and obtains these coefficient matrices (F_j=[x^j]F and similarly H):

    F0 = diag(1,0,0,2)
    F1 = [[0,0,0,0],[2,0,0,5],[2,0,0,5],[0,2,2,0]]
    F2 = [[25,0,0,28],[0,5,5,0],[0,5,5,0],[36,0,0,41]]

    H0 = diag(1,0,0,0)
    H1 = [[0,0,0,0],[1,0,0,0],[1,0,0,0],[0,0,0,0]]
    H2 = [[11,0,0,5],[0,0,0,0],[0,0,0,0],[3,0,0,2]].

In particular the normalized independence polynomial is

    Z_G(z)/z^[r(20L+10)] = tr((F(x)^L H(x))^r).

The paired entropy block is crucial: neither A nor B is itself a balanced two-phase entropy cell; the leading phases of their product have distinct multiplicities 1 and 2 and sufficiently suppressed switching.

## 3. Analytic two-phase reduction with explicit critical coupling

All estimates below are complex-analytic near x=0. Let a(x),b(x) be the simple eigenvalues of F near 1,2. With J=diag(1,-1,-1,1), F(-x)=JF(x)J, H(-x)=JH(x)J, by the popcount parity in the transfer formula. Thus a=1+O(x^2), b=2+O(x^2). Choose analytic eigenvectors v_a,v_b with respective components 0,3 normalized to 1, and an analytic basis of the complementary invariant singleton subspace (project the coordinate vectors). Let U be this basis matrix, U(0)=I, so U^(-1)FU=diag(a,C,b), C=O(x). Let l_a,l_b be rows 0,3 of U^(-1), the corresponding dual left eigenvectors. From the displayed jets, equating coefficients in the eigenvector equations gives:

    (v_a)_1,(v_a)_2 = 2x+O(x^3)
    (v_a)_3 = -(36+2*2+2*2)x^2+O(x^4) = -44x^2+O(x^4)
    (v_b)_1,(v_b)_2 = (5/2)x+O(x^3)
    (v_b)_0 = 28x^2+O(x^4)
    (l_a)_1,(l_a)_2 = O(x^3)
    (l_a)_3 = -28x^2+O(x^4)
    (l_b)_1,(l_b)_2 = x+O(x^3)
    (l_b)_0 = (36+2+2)x^2+O(x^4) = 40x^2+O(x^4).

The unspecified dominant dual components are 1+O(x^2); this normalization has no effect on the displayed leading off-diagonal coefficients. These expansions also follow directly by differentiating Fv=av, lF=al. Put K=U^(-1)HU. Its main block has the expansions

    K00=1+O(x^2)
    K03=(28+5)x^2+O(x^4)=33x^2+O(x^4)
    K30=(40+2+3)x^2+O(x^4)=45x^2+O(x^4)
    K33=2x^2+O(x^4).

For K03 the contributions come from H0 times (v_b)_0 and H2[0,3]. For K30 they come from (l_b)_0, the product of l_b's singleton components with H1's first column, and H2[3,0]. For K33 no H0/H1 term contributes at order x^2. The parity relation ensures no odd powers in this main block. Entries joining main and singleton states are O(x) (indeed U may be chosen equivariant under J by using the analytic projections as above). All remaining entries are bounded.

Take lambda=2^L, r=floor(c sqrt(lambda)), z=2 lambda exp(u/r) for bounded complex u, with x the local analytic square root. Then a^L=1+O(L/lambda), b^L=lambda(1+O(L/lambda)), and ||C^L|| <= (C0/sqrt(lambda))^L uniformly on compact u-sets. In the U-basis a period is B=diag(a^L,C^L,b^L)K. Conjugate it by T=diag(1,lambda^(-1),lambda^(-1),sqrt(lambda)). The main block of T^(-1)BT becomes

    [[1+O(L/lambda), (33/2+o(1))/sqrt(lambda)],
     [(45/2+o(1))/sqrt(lambda), exp(-u/r)+O(L/lambda)]].

All entries from a main row to a singleton column are O(1/lambda), due to the extra lambda^(-1) scaling; entries in singleton rows are superpolynomially small because of C^L. Since L/lambda=o(1/r), this is uniformly within o(1/r) in norm of the block-diagonal matrix with singleton block zero and main block I+M(u)/r, where

    M(u) = [[0, 33c/2], [45c/2, -u]].

The comparison matrices have norm at most 1+O(1/r), so the telescoping difference of their r-th powers tends to zero. The main block tends to exp(M(u)), uniformly on compact sets by the matrix exponential limit. The normalized independence polynomial consequently tends locally uniformly to

    tr(exp M(u)) = 2 exp(-u/2) cosh(sqrt(u^2/4 + 1485c^2/4)).

The square-root expression is entire when composed with cosh. The limit has a simple zero at u*=i sqrt(pi^2+1485c^2), because cosh(i pi/2)=0 and its derivative there is nonzero (u* is nonzero). Rouché on arbitrarily small circles around u* gives actual roots u_L tending to u*. The nonzero normalization and the change z=2lambda exp(u/r) yield the stated modulus and angle asymptotics. This completes the proof.

## 4. Scope and reproducibility

The fixed four finite window tests and exact polynomial jets are the only computer-assisted steps. They require Python's standard library, no numerical approximations, and are separate from the analytic limiting argument. A random search was used to discover A and B; the proof does not depend on its completeness. The previous Q-buffer approach cannot immediately handle t=2, since Q^7 already contains an induced S222. Thus the remaining exact degree threshold is between 3 and 4 for S222, and is exactly 3 for all t>=3.

Source scope: Jerrum–Patel, *Zero-free regions for the independence polynomial on restricted graph classes*, arXiv:2510.01466v2 §7 asks for sectors under bounded degree and a fixed excluded subdivided claw. The existing original negative candidate and the earlier Agent17/Agent19 improvements are acknowledged. This is a new quantitative and degree-threshold strengthening within the repository, pending independent review and external priority confirmation.
