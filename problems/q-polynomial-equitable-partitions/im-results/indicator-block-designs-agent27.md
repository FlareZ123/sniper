# Local first-block indicator designs: affine independence and complete pair/triple gates

Agent 27, 2026-12-15. Author-level analytic result; independent review and external priority pending. The graph convention is the full Q-filtration in Liu's Conjecture 1.2, including F_d=R^X. This is a separate local strengthening of the indicator-isolated line-layer classification, not a resolution of the original conjecture.

## 1. Statement

Let G be finite connected simple regular, valency k, order n, adjacency A, distinct Q-ordered eigenvalues lambda_0=k,lambda_1,...,lambda_d and F_r=V_0+...+V_r equal to the degree-at-most-r pointwise polynomial space in V_1. Let S be a proper nonempty subset of size s with indicator 1_S in F_1. Assume G is not complete.

(i) Every outside vertex has the same number b of neighbors in S, where 0<b<s; G[S] is a-regular, each S vertex has c=k-a external neighbors, and lambda_1=a-b.

(ii) Suppose G[S] is a clique or an independent set. Write rho=-1 or 0 respectively. Then the first embedding restricted to S is affinely independent (F_1|S=R^S) **if and only if** every distinct pair in S has the same number of common outside neighbors. In this case s>=2,
    pair count = c(b-1)/(s-1),
    eta=c(s-b)/(s-1)>0,
    (lambda_1-rho)(lambda_2-rho)=-eta.
Every singleton indicator supported in S is in F_2.

(iii) A single first-block indicator of size two forces G to be complete bipartite K_{k,k}. Consequently no non-Schur-closed graph has such an indicator, regardless of the geometry of the other vertices.

(iv) Suppose all vertices partition into m>=2 blocks of equal size s>=2 with indicators in F_1, and all induced blocks are cliques or independent sets, with outside incidence b=1 or s-1. Then G has Schur-closed adjacency algebra. In the orientation (G or its complement) with b=1, either the orientation consists of s disjoint cliques of size m (and G=K_{m,...,m}), or it is strongly regular with parameters
    n=s m, k=m+s-2, lambda=s-2, mu=(m+s-2)/(s-1).
Here lambda and mu are common-neighbor counts, not Q eigenvalue labels.

(v) In particular **every partition into triples with indicators in F_1 forces Schur closure** (no geometry hypothesis). For the nontrivial strongly regular matching orientation in (iv), only m=3,5,9 remain possible, giving parameter sets (9,4,1,2), (15,6,1,3), (27,10,1,5), or their complements. This is a necessary parameter classification, not an assertion that every possible graph has the stipulated first-block partition. The first two parameter sets are realized by the 3x3 rook graph and KG(6,2), respectively.

## 2. First-block incidence

Because 1_S belongs to F_1, A1_S=lambda_1 1_S+(k-lambda_1)s/n times 1. Thus b=(k-lambda_1)s/n, a=lambda_1+b, and regularity gives c. Since G is connected, lambda_1<k, hence b>0. The complement adjacency A'=J-I-A has valency k'=n-1-k and acts on V_i for i>=1 by theta_i=-1-lambda_i, so theta_1<=k' by the degree bound. Equality would imply every V_1 function is constant on each complement component (from the zero Dirichlet form); its pointwise polynomials would be too. F_d=R^X then forces every component a singleton, contrary to G noncomplete. Thus b<s. In particular s>=2, d>=2, c>0. The same F_r and nonprincipal grades work for A', even if its principal eigenvalue coincides with one of its nonprincipal-grade labels. Its nonprincipal labels remain distinct. Therefore all local moment arguments below also apply to either orientation.

## 3. Local grades and balanced designs

Let U_r=F_r|S, the local evaluation spaces, and let D_r=U_r orthogonal to U_{r-1} inside U_r for r>=1. U_0 consists of constants. Separation follows from F_d=R^X. If U_r=U_{r-1} before saturation, all multiplication by U_1 preserves U_{r-1}, since U_r=U_1 U_{r-1} (linear span of products). Thus no subsequent growth is possible. In particular U_1 is nonconstant and if U_1 is proper, U_2 is strictly larger.

For x in D_r, extend it by zero to X, denoting that extension again by x. Choose f in F_r restricting to x; then x=1_S f is in F_{r+1}, with F_{d+1}=F_d when needed. Orthogonality to F_{r-1} follows by restriction. Consequently x is supported spectrally on V_r+V_{r+1} (or V_d alone when r=d).

Write A in blocks B (S,S), C (outside,S), C^T, and outside adjacency. For clique or independent S, Bx=rho x on centered vectors. If pair incidence is uniform, C^TC has diagonal c and offdiagonal tau, so C^TC on centered vectors is eta I with eta=c-tau. The identity C^TC 1=bc 1 gives tau=c(b-1)/(s-1), eta=c(s-b)/(s-1)>0.

For nonzero x in D_r, the two local spectral moments are
    <x,Ax>=rho ||x||^2,
    ||Ax||^2=(rho^2+eta)||x||^2.
The support cannot lie in a single eigenspace: then Cx=0, contrary to eta>0. Thus r<d and the two-grade polynomial annihilator (A-lambda_r I)(A-lambda_{r+1} I)x=0 yields
    (lambda_r-rho)(lambda_{r+1}-rho)=-eta.
If U_1 is not full, D_1 and D_2 are both nonzero. The r=1 and r=2 equalities, with eta>0, imply lambda_1=lambda_3, impossible. Hence U_1=R^S.

Conversely, if U_1 is full, every centered vector on S extends into V_1+V_2. The same quadratic annihilator and Bx=rho x give for every centered x
    x^T C^TC x=-(lambda_1-rho)(lambda_2-rho)||x||^2.
The symmetric C^TC preserves 1-perp because C^TC 1=bc 1. Polarization therefore forces its restriction there to be scalar, so C^TC is of the form eta I+tau J, and the external pair counts are uniform. Each e_u for u in S is in F_2, since U_1 is full and e_u=1_S f for a suitable f in F_1. This proves (ii).

For b=1, C^TC=c I automatically; for b=s-1 all outside vertices miss exactly one S vertex, and equal column counts give uniform pair counts. These are useful design-free special cases. In matching orientation b=1, n=s(k-a+1), since every outside vertex has one S neighbor and there are s c external edges.

## 4. A single pair

A proper pair S has b=1 by strictness, so n=2(c+1), lambda_1=a-1 and rho=-a for a in {0,1}. The moment identity reads
    (2a-1)(lambda_2+a)=-(k-a).
If a=0, lambda_2=k, impossible for connected G with distinct labels. If a=1, lambda_2=-k and n=2k. A connected k-regular graph with eigenvalue -k is bipartite: for an eigenvector x, the sum over edges of (x_u+x_v)^2 is zero, so x changes sign along edges; connectivity propagates a common nonzero absolute value. Regularity makes both parts of size n/2=k, and degree k gives every cross edge. Thus G=K_{k,k}. Completeness was excluded in the hypothesis, and is Schur closed anyway. No global embedding or partition assumption was used.

## 5. Whole partitions and triples

For an equal-size first-block partition, b is common and a=lambda_1+b is common. Orient by complement if necessary so b=1. Each block is still clique or independent and has the balanced design of Section 3, so every singleton indicator belongs to F_2 and F_2=R^X. For the connected original graph this gives d=2 and Schur closure: its adjacency algebra is span{I,A,J}, whose entrywise products stay in that span. In the chosen orientation H, the nonprincipal labels are distinct, but its degree label can coincide with a nonprincipal label.

If H blocks are independent, k_H=m-1, theta_1=-1, rho=0 and the moment identity gives theta_2=m-1. Thus H has only two distinct adjacency eigenvalues k_H and -1. Every connected component of a regular graph with those two eigenvalues is a complete graph of size k_H+1=m: on a component the principal projector is J/m_component and the adjacency is -I+(k_H+1)J/m_component; diagonal zero forces m_component=k_H+1. H consists of s such components and connected G must be its complement.

If H blocks are cliques, cross blocks have every row and column of sum one, so H is connected (each block connected and every block pair linked). Its degree is k_H=m+s-2, theta_1=s-2, and rho=-1. By the moment identity
    theta_2=-1-(m-1)/(s-1)=-k_H/(s-1).
The negative rational eigenvalue of an integer matrix is integral. With three distinct eigenvalues, H is strongly regular: (A_H-theta_1 I)(A_H-theta_2 I) is a scalar multiple of J. Diagonal gives mu=k_H+theta_1 theta_2=k_H/(s-1), and offdiagonal gives the adjacent common-neighbor count mu+theta_1+theta_2=s-2. This yields (iv).

For s=3 a regular graph induced on a triple is necessarily complete or empty, and strict b is 1 or 2. Thus (iv) applies. In the clique orientation let t be the multiplicity of theta_2=-(m+1)/2. The adjacency trace and n=3m give
    0=(m+1)+(3m-1-t)-t(m+1)/2,
    (m+3)t=8m.
Integrality gives m odd, m>=3, and t=8-24/(m+3), so m=3,5,9,21. To exclude m=21 (t=7), embed using the negative eigenprojector E_2=(A_H-I-(k_H-1)J/n)/(theta_2-1). It has constant positive diagonal; both offdiagonal values are distinct and strictly below its diagonal (the diagonal exceeds the nonadjacent value by -1/(theta_2-1), the adjacent value by -2/(theta_2-1)). Normalized row Gram vectors form n distinct unit vectors in R^t with exactly two offdiagonal inner products u,v. The n polynomials (x_i dot x-u)(x_i dot x-v) restricted to the unit sphere are linearly independent by evaluation at the x_j. The space of quadratic polynomials on that sphere has dimension at most t(t+3)/2 (subtract the relation ||x||^2=1). Hence n<=t(t+3)/2. For m=21 this is 63<=35, impossible. The remaining m=3,5,9 give the stated parameters.

## 6. Scope and reproducibility

This is an analytic proof, not an extrapolation from finite graphs. It strengthens the first-block line-layer result by eliminating the entire nonclosed case already from one pair indicator, and by removing every geometry hypothesis for triple partitions. It also supplies a local equivalence between affine independence and a balanced external incidence design. Prior A8 twin/common-neighbor and A75 isolated-line arguments are related but the new degree-growth/constant-variance obstruction uses a first-degree indicator and does not assume that a nonconstant supported coordinate is first-degree. Scoped dossier search did not identify this precise local theorem; external priority and independent review remain open.

Exact Python diagnostic sims/indicator_blocks27.py: 160 connected noncomplete labeled regular graphs of orders <=6, 296 rational first-grade starts, 28 full-Q starts, 312 indicator checks including 102 pairs; 865 normalized triple-spread graphs, 5 full-Q; explicit KG(6,2) five-layer case; exact remaining m gate. Lean 4.36.0-rc2 sims/IndicatorBlocks27.lean checks arithmetic cancellation, pair endpoint, multiplicity equation and the numerical absolute-bound contradiction; it is not a formalization of the spectral/design argument. Local strict pass, three standard-only reports and one axiom-free. No solved-original count.
