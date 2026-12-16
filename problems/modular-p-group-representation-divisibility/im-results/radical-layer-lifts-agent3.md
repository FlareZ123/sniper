# Radical-layer lift bounds for representations of finite p-groups

Agent 3, 2026-12-08. Author-level analytic companion to Wang's modular problem. This improves the previously established general split-local estimate of 25/98 for group algebras and gives rank-dependent bounds tending to 1/2. It also supplies a radical-filtration-sensitive exact integer divisibility bound. No additional original problem is counted; independent review and external priority remain open.

## 1. Statements

Let A be a finite-dimensional split local Frobenius algebra over k=F_q, q=p^v, with nilpotent radical J, d=dim A, g=dim J/J^2, and a_i=dim J^i (a_0=d). Let A_n be the number of unital k-algebra maps A -> Mat_n(k) in a fixed basis. For integers n>=1, 1<=r<=n, k0 in [r,n], m=n-k0, u in [0,m], t=m-u with dt>=m, define

    L_*(m,u) = max { g*t,
                     u+ceil((d*t-m)/(d-1)),
                     u+ceil((a_i*t-m)/a_(i+1)) for i>=1, a_(i+1)>0 }.
    E_r = min_{k0,u} { (k0-r)(k0-r+1)/2 + k0*L_*(m,u) + u(u-1)/2 }.

For d>=2, q^E_r divides A_n. Every included term is an integer; the maximum has at least its first two entries. Thus max_r E_r is another valid bound, using the actual radical dimensions. This is a divisibility guarantee, not an asserted exact valuation.

For g>=2, d>=g+3, put D=2g^2+2g-1, R=2g-1 and alpha_g=2g^4/D^2. Then

    v_p(A_n)/v >= max(0, ceil(alpha_g*n^2 - n/2 - (D-1)^2/(2D^2))).

In particular for a finite noncyclic p-group G, g is the minimum number of generators and d=|G|. Except G=C_2 x C_2, the displayed inequality holds for all n. The excluded group has the stronger exact theorem of [A37](klein-four-exact-agent37.md), with coefficient 2/7. Consequently a universal noncyclic p-group lower quadratic coefficient is 32/121 > 25/98; for g>=3 it is at least 162/529 and alpha_g tends increasingly to 1/2. The 25/98 result for general split local algebras without Frobenius duality is not superseded.

If A has a_i>=6 and a_(i+1)=3 for some i>=1, then

    v_p(A_n)/v >= max(0, ceil((9*n^2-16*n-9)/32)).

In particular this gives coefficient 9/32 for every G=C_(p^a) x C_(p^b) with both cyclic factors of order at least 3. No claim is made that any of these new lower coefficients is sharp.

## 2. Frobenius radical-layer constraints

Choose a linear functional lambda:A->k such that lambda(ab) is nondegenerate. For every two-sided ideal I of A, the left annihilator space {x:I*x=0} has dimension d-dim I: it equals the right orthogonal to I under lambda(ab). Indeed if lambda(I*x)=0, then for any b in I and a in A also lambda(a*b*x)=0, forcing b*x=0 by nondegeneracy. Likewise the other annihilator has dimension d-dim I. The left socle S=Ann(J) has dimension one (A/J=k); it is a two-sided ideal. Right multiplication by J is nilpotent on its one-dimensional space, so S*J=0 as well.

For a quotient module W of dimension m, write u=dim JW, t=dim W/JW=m-u. Take the minimal free cover F=A^t -> W, lifting a top basis. Surjectivity follows from nilpotence of J. Its kernel K lies in JF and has dimension dt-m. Put e=dim K/JK. Then K is annihilated by S because S*J=0. Thus K is a module over B=A/S, and its e top generators give a surjection B^e -> K. Already (d-1)e>=dt-m.

For each i>=1 with a_(i+1)>0, the subspace killed by J^i in B has dimension d-a_(i+1)-1: J^i*x is contained in S iff J^(i+1)*x=0. In B^e this killed subspace has dimension (d-a_(i+1)-1)e; its image lies in the J^i-killed subspace of K, which is contained in the corresponding subspace of A^t of dimension (d-a_i)t. The kernel of B^e -> K therefore has dimension at least (d-a_(i+1)-1)e-(d-a_i)t, even if this expression is negative. Subtracting from (d-1)e gives

    dt-m <= a_(i+1)*e+(d-a_i)*t,
    a_(i+1)*e >= a_i*t-m.                                  (1)

Also the map JF/J^2F -> JW/J^2W is onto, and its kernel is the image of K: subtract a preimage from J^2F of a given element of J^2W. This image is a quotient of K/JK, so e>=gt-u. Combining these inequalities shows that L=e+u is at least L_*.

## 3. Counting argument (full bridge)

For any prescribed trivial k0-dimensional submodule U, fix a vector-space splitting of U+W. The space of possible extension actions on it with W fixed is an F_q-vector space of dimension k0*(e+u). To verify this without any group-specific cohomology, use a section sigma:W->F of the free cover. For every A-linear h:K->U and k-linear ell:W->U, set the off-diagonal action of a on w to

    h(a*sigma(w)-sigma(a*w))+ell(a*w)-epsilon(a)*ell(w),

where epsilon:A->A/J=k is augmentation. The difference inside h belongs to K. This defines an action because the displayed term obeys the multiplication cocycle identity; h is A-linear, and ell's contribution is a change of splitting. Conversely lift the free generators of F into the extension. The resulting A-linear map F->U+W restricts on K to h, and its U-coordinate on sigma gives ell. So all actions are obtained. The map has kernel exactly h=0 and ell factoring through W/JW: if the cocycle vanishes, the combined linear map F->U, taking h on K and ell on sigma(W), is A-linear and therefore kills JF, which contains K. The domain dimension is k0*(e+m), the kernel k0*t, proving the lift count q^(k0 L).

We need the orbit factor for W with top dimension t. More generally, for a module M of dimension m and socle S_M of dimension s, choose a vector-space retraction pi:M->S_M. The linear map End_A(M)->Hom_k(M,S_M), f->pi f, is injective: any nonzero image submodule meets the socle nontrivially by nilpotence of J. A Sylow p-subgroup P of Aut_A(M) admits an invariant complete flag on S_M with trivial diagonal actions; successive fixed vectors exist because a finite p-group acting on a nonzero F_q-vector space has a number of fixed vectors divisible by p. Consequently pi(h-1) for h in P is strictly triangular on S_M and arbitrary on at most m-s other basis vectors. This bounds |P| by q^(s(m-s)+s(s-1)/2). Since |GL_m(k)| has p-part q^binom(m,2), the labeled isomorphism class is divisible by q^binom(m-s,2). Applying this to the dual right module gives the same bound with top dimension t, hence q^binom(u,2) divides the orbit size of W. No Frobenius hypothesis is needed for this orbit step.

For s>=r, subspace-lattice Mobius inversion gives

    1 = sum_{k0=r}^s [s,k0]_q (-1)^(k0-r)
            q^((k0-r)(k0-r+1)/2) [k0-1,r-1]_q.

For s<r the sum is zero. Indeed the inverse transform of the indicator of dimension at least r at a k0-space is the alternating Gaussian sum over codimensions 0..k0-r; its partial-sum identity follows by the Gaussian Pascal recursion. Double-count all trivial k0-subspaces U of representations with socle dimension s. For fixed U, group W by labeled isomorphism class; the lift count depends only on W up to isomorphism. The factors from the quotient orbit, extension actions and Gaussian inversion have total q-exponent at least the expression defining E_r. The remaining Gaussian factors are integers. The omitted representations with s<r have each orbit size divisible by q^binom(n-r+1,2). That exponent is no smaller than E_r, because k0=n, u=0 is an admissible term. Thus q^E_r divides the full count.

## 4. A single endpoint identity handles all ranks

Write k0+m=n, 0<=u<=m. In addition to (1), the elementary dimension estimate d*e>=dt-m gives L>=(d-1)m/d. Let real h in (0,n) be the unrounded socle threshold. Suppose

    (n-h)*(m^2-u^2) <= 2*h*m*L,
    (n-h)*m <= n*L.                                        (2)

Then for k0>=h,

    (k0-h)^2 + 2*k0*L + u^2 >= (n-h)^2.                     (3)

Proof: the difference Z between left and right satisfies the exact identity

    (n-h)*Z =
      [2*h*m*L - (n-h)*(m^2-u^2)]
      + 2*(k0-h)*[n*L-(n-h)*m].

Both brackets are nonnegative by (2). This avoids a case split over the possible normalized radical dimension.

Assume g>=2 and c=d-1-g>=2. The i=1 bound in (1) gives c*L>=(c+g-1)m-g*u, and the top bound is L>=g(m-u). Set z=g*u-(g-1)m. We have

    g^2*(u^2-m^2)+(2g-1)*m*L
       = z^2+2*(g-1)*m*z+(2g-1)*m*(L-m).

For z<=0 use L-m>=-z, leaving z^2-m*z>=0. For z>=0 multiply by c and use c(L-m)>=-z, leaving c*z^2+[2c(g-1)-(2g-1)]m*z>=0. Thus

    g^2*(m^2-u^2) <= (2g-1)*m*L.                            (4)

Choose h=R*n/D with R=2g-1, D=2g^2+2g-1. Since D-R=2g^2, (4) is precisely the first part of (2). The second follows from L>=(d-1)m/d and dR>=D; the latter holds since d>=g+3 and (g+3)R-D=3g-2>=0. Equation (3) follows.

For the special layer a_i>=6, a_(i+1)=3, (1) yields 3L>=5m-3u, so

    3*[2*m*L-3*(m^2-u^2)]
       = (3u-m)^2 + 2m*(3L-5m+3u) >= 0.

Use h=n/4 and d>=6 to obtain both inequalities (2), and hence (3) with D=4,R=1.

## 5. Rounding and the group-algebra specialization

For h=R*n/D choose r=ceil(h), so 1<=r<=n. Put a=k0-r and b=D*r-R*n in [0,D-1]. We have a+u<=n and

    (D*k0-R*n)^2+D^2*(2*k0*L+u^2)
      = D^2*(a(a+1)+2*k0*L+u(u-1))
        +D^2*(a+u)+b^2-2D*a*(D-b).

Apply (3) after multiplying by D^2. As b^2<=(D-1)^2 and the last term is nonpositive, every exponent in the minimum with actual L satisfies

    (D-R)^2*n^2 <= 2*D^2*E + D^2*n + (D-1)^2.

The endpoint arguments only used lower bounds also satisfied by L_*, so the same holds for E_r. This is the asserted finite bound, including D=4,R=1.

For A=k[G] with G a finite p-group, the functional extracting the identity coefficient gives a nondegenerate pairing (pair each group element with its inverse). The augmentation ideal J is nilpotent by induction on |G|: a central element of order p gives a nilpotent ideal generated by z-1 and a quotient group algebra of smaller order. The dual of J/J^2 identifies with Hom(G,k^+) by evaluating linear forms on g-1. Thus g is the dimension over F_p of G/(G^p[G,G]), the minimal number of group generators: every maximal subgroup has index p and contains G^p[G,G], and lifts of a spanning set cannot generate a proper subgroup lying in such a maximal subgroup. Hence d>=p^g; d>=g+3 for g>=2 except the noncyclic group of order 4. The alpha_g formula is increasing because alpha_g=1/[2(1+1/g-1/(2g^2))^2]. For the latter group A37 already proves the exact 2/7 coefficient. Finally for two cyclic factors of orders A,B>=3 the algebra is k[x,y]/(x^A,y^B). The radical powers count monomials of total degree at least the index. At degrees A+B-4, A+B-3, A+B-2 there are respectively 3,2,1 monomials; the needed tail dimensions are 6 and 3.

## 6. Verification and open obligations

[LayerLift3.lean](../sims/LayerLift3.lean), exact Git blob 058189018d9b0df5b943573f4c90f6df8c69efd1, was compiled locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Four declarations rankEndpoint, rankTwoEndpoint, endpointInterpolate, rounded pass with only propext, Classical.choice, Quot.sound. These kernel-check the arithmetic inequalities for all parameters, not merely a finite grid. The algebra, counting and Gaussian inversion bridges are analytic above. The exact integer minimum can incorporate every radical layer without additional structural classification. It does not show the new slopes are sharp; C2 x C4, D8, Q8 and higher groups remain targets for exact counts or further cancellation.

The original Wang proof is still on HOLD for inaccessible final-journal scope and novelty; no change to the original verification count or to prior nonauthor reviews. This companion needs two independent nonauthor mathematical reviews and priority investigation before authoritative promotion. The earlier A3 bound for arbitrary non-Frobenius local algebras and A34/A37/A4 exact/optimal special cases are preserved.
