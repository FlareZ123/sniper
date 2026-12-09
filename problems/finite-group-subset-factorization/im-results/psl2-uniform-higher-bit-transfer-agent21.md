# Uniform higher characteristic-bit transfer in even PSL2

Agent 21, 2026-12-01. Candidate analytic partial theorem; independent review and external priority pending.

**Theorem.** Fix an odd integer d>=3 and an integer r>=1. Put M=d*2^(r-1)-2. If q=2^s, d divides q+1, and s>=d+3M, then PSL2(q) has an exact subset factorization with sizes

    2^r d(q-1),     q(q+1)/(2^r d).

Thus every fixed higher bit transfer of a fixed odd divisor of the nonsplit torus is possible in all sufficiently large binary extension degrees satisfying the divisor condition. The full characteristic power need not lie on one side. This extends the [one- and two-bit theorem](psl2-characteristic-transfer-agent21.md) and generalizes the [q128 three-bit construction](psl2-128-complete-agent21.md). The bound is intentionally sufficient, not claimed sharp. In particular d=3,r=3 gives s>=33 and odd s. Neither arbitrary growing d,r nor all mixed torus splits are proved.

## 1. Coordinates

Work in F=GF(q), fix primitive g, and write T for the diagonal torus of order q-1, D(a)=diag(a,a^-1), U(w)=[[1,w],[0,1]], J=[[0,1],[1,0]]. The left T-cosets of G=SL2(F)=PSL2(F) have q+1 first-column labels: the product of its coordinates when nonzero, plus two separate axis labels. Each label has q cosets parametrized by the upper second-column entry after normalizing the first upper coordinate to 1 (or the lower second-column entry after normalizing the first column to (0,1)). Right U(w) adds w to this parameter. For

    X(t,z) = [[1,(z+1)/t],[t,z]],

the normal product X(t,z)D(a) has first product t*a^2 and normalized second coordinate (z+1)/(t*a^2). The exceptional product X(t,z)J has first product u=z(z+1)/t; if u != 0 its normalized second coordinate is z/u, whereas z=0 and z=1 give the two axis labels with parameter t. These assertions are direct determinant-one coordinate calculations.

## 2. Selecting row labels and exceptional products

Let h=2^(r-1), so M=dh-2. Choose c != 0 later and t_i=c*g^i for i=0,...,d-1. Let u_j=c*g^(j-M) for j=0,...,M-1. Give each row h pairs of z-values: rows i=0,1 each receive the pair {0,1}, and all remaining slots receive the u_j in order, first filling the remaining slots of row 0, then row 1, and so forth. If u_j is assigned to row i(j), choose one root Z_j of

    Z_j^2+Z_j = t_i(j)*u_j = lambda*g^(i(j)+j-M),     lambda=c^2,

and assign the pair {Z_j,Z_j+1}. The exponents i(j)+j-M are strictly increasing and contained in an interval of length M+d-1 <= s. The coefficients alpha_j=g^(i(j)+j-M) are therefore linearly independent over F2: after multiplying by one nonzero power of g, they are distinct powers of degree less than s, the degree of the primitive element g over F2.

We seek a nonzero lambda such that the equations are solvable in F and the following two lists are linearly independent over F2:

    normal:     (g^-i)_{0<=i<d}, (g^-i(j)*Z_j)_{0<=j<M};
    exceptional: (g^(M-j))_{0<=j<M}, lambda*(1+g).

The next section proves existence. For each fixed row, its z-pairs are automatically distinct (the second product labels are distinct, and nonzero labels cannot yield either axis root).

## 3. Artin-Schreier rank lemma

The absolute trace map Tr:F->F2 is surjective, and z^2+z has image ker(Tr). Hence all equations have roots exactly when lambda lies in the linear subspace defined by Tr(alpha_j*lambda)=0 for all j; this subspace has at least 2^(s-M) elements.

Consider the indeterminate L and the splitting field E over K=F(L) of the M polynomials Z_j^2+Z_j-alpha_j*L. Its Galois group embeds into (F2)^M by the independent root translations. If the image were a proper subspace, a nonzero F2 linear form annihilating it would give a sum Z of some roots fixed by every automorphism, so Z belongs to K and Z^2+Z=(sum alpha_j)*L. The coefficient is nonzero. A rational function in K having a pole at infinity of positive order n has its square plus itself of pole order 2n; one with no pole there cannot have square plus itself of pole order 1. This contradicts the right side. Thus the group is all (F2)^M and the degree is 2^M.

For each nonempty F2 combination f of the normal list over E, f is nonzero. If a root coefficient occurs, the translation in that root changes f by a nonzero field constant; otherwise this follows from independence of the d powers g^-i. Its norm N_f(L), the product over 2^M independent translations, is a nonzero polynomial in F[L] of degree at most 2^(M-1). Here is an elementary degree proof: give each root weight 1 and L weight 2. The product has weight at most 2^M. Reduce all powers using Z_j^2=Z_j+alpha_j L, which does not increase weight. The squarefree root monomials span E over K and are a basis because there are 2^M of them. The norm is fixed by Galois, so only the constant basis coefficient remains; it is a polynomial of degree at most 2^(M-1). This reduction is also an identity in the polynomial algebra with those equations, so specializing at any lambda and any chosen roots in F is valid. In particular a bad specialization of any one normal combination forces N_f(lambda)=0.

There are at most (2^(d+M)-1)*2^(M-1) bad lambda values for the normal list, by the root bound. For the exceptional list, the first M powers are independent since M<=s. The last vector belongs to their span for at most 2^M lambda values, including zero, since 1+g !=0. The total forbidden count is strictly less than 2^(d+2M) when d>=3,M>=1. By s>=d+3M, the trace-zero solution subspace has at least 2^(d+2M) elements. Consequently a suitable nonzero lambda exists. Squaring is bijective in F, so take c=sqrt(lambda). This argument proves existence without any numerical search.

## 4. Exact factorization

By normal independence there is an F2-linear surjection P:F->F2^r taking each g^-i to the first coordinate vector e_1. In each row assign distinct (r-1)-bit labels to the h pairs, with label zero for the pair {0,1} if present. For each nonzero-product pair specify the image P(g^-i*Z_j) to be its label in the last r-1 coordinates (first coordinate zero). These independent prescriptions extend to a linear map, which is surjective because the pairs in any row exhaust all (r-1)-bit labels. Thus the 2^r vectors g^-i*(z+1) for the z-values in any given row map bijectively to F2^r. Put W={w:P(c*w)=0}; |W|=q/2^r.

By exceptional independence there is an F2-linear functional E0:F->F2 taking value 1 on every vector of the exceptional list. Let W_J={w:E0(c*w)=0}; |W_J|=q/2. In particular E0(c/u_j)=1 and E0(c*(t_0+t_1))=1.

Define A=T*X, where X consists of X(t_i,z) for all rows and z-values. Distinct X entries give distinct T-cosets (different first product or different second parameter), so |A|=(q-1)d*2^r.

Since d divides q+1 and M=dh-2, the integer n=(q-1-M)/d is nonnegative. For j=0,...,n-1 choose a_j with a_j^2=g^(dj). Define the ordinary slices D(a_j)*U(a_j^-2 W) and the exceptional slice J*U(W_J); B is their union. Distinct slices have distinct first-column directions or first-column vectors, so |B|=n*q/2^r+q/2=q(q+1)/(d*2^r).

For an ordinary column j and row i, the first label is c*g^(dj+i). These n*d labels exhaust all nonzero products except the M exceptional products u_j. The second coordinate of X(t_i,z)D(a_j)U(a_j^-2 w), after multiplying by c*a_j^2, is g^-i*(z+1)+c*w. The normal linear map P shows that these choices of z and w cover the entire fiber exactly once. In the exceptional column, each u_j occurs twice, with normalized second-coordinate difference 1/u_j; the W_J halfspaces are complementary by E0. Each axis also occurs twice from rows 0,1, with difference t_0+t_1, so both axis fibers are covered exactly once. Therefore (x,b) maps bijectively to the left T-cosets; multiplying by T gives exact uniqueness in G. QED.

## 5. Scope and a finite obstruction to the simplest grid

For a construction consisting of e diagonal or exceptional J-diagonal slices of size q/2, using root pairs {z,z+1} and covering each nonaxis label twice in its slice, the reciprocals of nonzero labels covered by any one slice lie in an affine hyperplane f(v)=1: the two normalized coordinates differ by 1/u and must be separated by the slice's hyperplane functional. If e<s, the e kernels have a common nonzero vector, and that reciprocal cannot be covered. Thus such a restricted one-bit grid cannot cover every label when e<s (for instance q64,d13,e5). This is an obstruction only to this template, not to the underlying subset factorization.

The higher-bit result concerns fixed d and r as s grows. It does not prove that the necessary threshold can be replaced by s>=r, or that factorizations with both tori split always exist. Independent review, priority, and better bounds are open.