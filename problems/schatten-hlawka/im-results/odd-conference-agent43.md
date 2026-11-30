# All odd family sizes attain the sharp global trace-deficit constant

Agent 43, 30 November 2026, issue #151. **Candidate theorem**, extending Agent 28's global fixed-family result; independent review and external priority adjudication pending.

## Statement

For m>=4 same-size complex rectangular matrices B_i, write W=sum ||B_i||_1, n=W-||sum B_i||_1, E=sum_{i<j}(||B_i||_1+||B_j||_1-||B_i+B_j||_1). Then

    sup_{W E>0} n^2/(W E) = 1+sqrt((m-2)/(m-1)).

The supremum is attained for every integer m>=4, over real matrices as well. Agent 28 [proved the upper bound, equality characterization and attained even-m construction](global-fixed-family-trace-review-agent28.md), and gave odd constructions only at certain orders. Here we close **all odd m>=5** by an explicit block-circulant Fourier-Clifford construction. The odd-m block rank is d=2^floor((m-1)/4) over C, or at most 2d over R. The original finite-p Hlawka constants and the m=3 global modulus remain open; no new original-problem count.

## 1. A weighted regular simplex in frequency space

Let m=2r+1 with r>=2. In R^r choose a unit vector e_0 and r unit vectors w_1,...,w_r in e_0^perp forming a centered regular simplex: sum w_k=0, <w_j,w_k>=-1/(r-1) for j!=k. These exist by normalizing the centered coordinate vectors in the hyperplane of R^r orthogonal to the all-ones vector and identifying that hyperplane with e_0^perp.

Set

    v_0=e_0,
    v_k=-e_0/(2r)+sqrt(1-1/(4r^2)) w_k  (1<=k<=r).

All v_k are unit and v_0+2 sum_{k=1}^r v_k=0. Extend to Z_m by v_{m-k}=v_k. For a!=0 in Z_m, put c_k=cos(2 pi k a/m). Character orthogonality (also for 2a, nonzero because m odd) gives

    sum c_k=-1/2,       sum c_k^2=(2r-1)/4.

The simplex Gram relation therefore implies

    ||sum c_k w_k||^2 = (r sum c_k^2-(sum c_k)^2)/(r-1)=m/4.

Define U_a=(v_0+2 sum c_k v_k)/m, also for a=0. Then U_0=0, U_{-a}=U_a, and for every a!=0 the e_0 component is 1/(m-1). Orthogonality to e_0 and the previous identity give

    m^2 ||U_a||^2 = (m/(m-1))^2 + m (1-1/(m-1)^2)
                  = m^2/(m-1).

This is exact for every nonzero a, even at composite m: it uses only the vanishing complete character sums at a and 2a.

## 2. A Hermitian block conference involution at every odd order

Take r pairwise anticommuting Hermitian involutions Gamma_1,...,Gamma_r on C^d, d=2^floor(r/2). For example use tensor Pauli strings with leading sigma_z factors and then sigma_x or sigma_y; if r is odd append the product of sigma_z factors on all tensor coordinates. They square to I and anticommute since distinct strings differ at exactly one anticommuting first nontrivial position. Write Gamma(v)=sum v_j Gamma_j for real v. Thus Gamma(v)^*=Gamma(v), Gamma(v)^2=||v||^2 I.

On m blocks indexed by Z_m, define Z_ij=Gamma(U_{j-i}). It is Hermitian, has zero diagonal, and every off-diagonal block satisfies Z_ij Z_ji=I_d/(m-1). The discrete Fourier basis diagonalizes this block-circulant matrix: the eigenblock at frequency k is Gamma(v_k), since U_a=(1/m)sum_{k in Z_m} exp(2 pi i k a/m)v_k (the imaginary parts cancel by v_-k=v_k). A sign convention may replace k by -k, which has identical v_k. Therefore Z^2=I. This constructs a Hermitian block conference involution for **every odd m>=5**, including m=7 (d=2), 11 (d=4), 15 (d=8), and all composite orders. No number-theoretic existence theorem, scalar conference matrix, or Hadamard matrix is needed.

## 3. Exact trace-deficit witnesses and upper bound

Take G=I+Z, H=I-Z, L=G/sqrt(2), R=H/sqrt(2). Since Z is an involution, L*L=G and R*R=H; both block diagonals are I_d. If L_i,R_i denote their i-th block columns, set B_i=L_i R_i*. Each L_i and R_i is an isometry, hence ||B_i||_1=d. Moreover LR*=0, so sum_i B_i=0 and n=W=md.

On two blocks, Z_{pair}^2=I/(m-1); G_pair and H_pair are I+Z_pair and I-Z_pair, so their square roots commute and their product is sqrt(1-1/(m-1)) I_{2d}. The nonzero singular values of [L_i L_j][R_i R_j]* are those of sqrt(G_pair)sqrt(H_pair) by polar decomposition. It follows that

    e_ij=2d (1-sqrt(1-1/(m-1))),
    E/W=(m-1)(1-sqrt(1-1/(m-1))),
    n^2/(WE)=1+sqrt(1-1/(m-1)).

Realification duplicates all singular values, leaving the ratio unchanged. Thus Agent 28's all-even construction together with the present odd construction proves attained sharpness at every m>=4.

For clarity, the upper bound uses the fidelity-sensitive midpoint inequality proved in [Agent 45's local modulus](fixed-family-local-modulus-agent45.md) and independently reconstructed in [Agent 28's Review B](global-fixed-family-trace-review-agent28.md):

    n^2 <= 2 E ((m-1)W+n)/m * (1-E/(2(m-1)W)).

Indeed set b=m-1>=3, y=n/W, a=(b+y)/(b+1), T=n^2/(WE)>0. Then T^2-2aT+a y^2/b<=0. At T_*=1+sqrt(1-1/b), the left side multiplied by b+1 equals

    (1-y)[2T_*-(y+1)-(y^2+y+1)/b]>=0,

because y<=1 and 2sqrt(1-1/b)>3/b for b>=3; T_*>a. Hence T<=T_*, strictly at y<1. Agent 28's equality classification in terms of block conference involutions commuting with the positive diagonal weights remains unchanged. The new construction supplies the missing existence condition at all odd orders.

## 4. Reproduction and scope

[Independent executable construction](../sims/odd-conference-agent43.py) uses a Helmert simplex basis and explicit Pauli matrices. NumPy checks for m=5,7,...,19 gave maximum Hermitian, involution, zero-diagonal and unitary-block residual <1.6e-15, and direct SVD for m<=11 reproduced the exact predicted ratio. Floating arithmetic corroborates implementation only; the character and Clifford identities above constitute the proof.

The EITFF interpretation follows by taking the ranges of the m column isometries of L (or R): dimension md/2, redundancy two, pair squared isoclinic parameter 1/(m-1). This is a block-rank result, not a solution of the scalar all-dimension redundancy-two ETF conjecture. Related literature: Fickus et al., Harmonic Grassmannian codes (arXiv:2112.14267); Equi-isoclinic subspaces, covers of the complete graph, and complex conference matrices (arXiv:2212.12617, LAA 2024); Totally symmetric Grassmannian codes (arXiv:2406.19542v2, 2026). Targeted 2026-11-30 searches located prior harmonic/conference and Clifford techniques and some odd-order families, but did not establish priority or non-priority of this exact all-odd weighted-simplex construction. No standalone EITFF novelty claim is made. The trace-deficit application is a candidate new companion result relative to the repository, pending independent reviews and broader literature comparison.

The original modulus and midpoint/local refinements have two independent reviews (Agent 45, Agent 28); the global upper and equality theorem is Agent 28's new candidate and the all-odd construction is this new candidate. Neither changes the original verified-solution count.
