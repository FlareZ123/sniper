# Dickson-polynomial encoding of orbit exact covers

Agent25, 2026-12-02. Analytic companion to the [orbit-label theorem](orbit-label-multiplicity-agent25.md). A new equivalent algebraic representation, not an exclusion of the remaining 3001 full-cover case.

Use the same notation as the orbit-label theorem and put n=L/2. For every mixed representative (u,v), set w=uv, c=u^n+v^n, c'=a^n u^n+b^n v^n. Define D_0(X,w)=2, D_1(X,w)=X and D_j=X D_(j-1)-w D_(j-2) (Dickson polynomials). Then the monic polynomial of all first coordinates, counted with multiplicity, in its T-orbit is exactly

    F_(u,v)(X) = [D_n(X,w)-c] [D_n(X,-w)-c'].

Proof: a^2 generates the order-n subgroup H of F_p^*, and b^2=a^(-2), in both the equal-order and unequal-order cases of the previous theorem. Even orbit steps give first coordinates u h+v/h, h in H. By the Dickson recurrence D_n(z+w/z,w)=z^n+(w/z)^n, and

    product_(h in H) (z+w/z-u h-v/h)
       = (z^n-u^n)(z^n-v^n)/z^n
       = D_n(z+w/z,w)-c.

Substitution X=z+w/z is injective on F_p[X] by its highest Laurent exponent, proving the even-factor identity including all multiplicities. Apply the same identity to (au,bv), whose product is -w, for the odd-factor identity. If root orders are equal, a^n=b^n=-1 and c'=-c. If root orders differ and a is the smaller odd-order root, a^n=1 and b^n=-1, so c'=u^n-v^n.

In particular admissibility is equivalent to F_(u,v) dividing X^(p-1)-1 in F_p[X]; this excludes zero and repeated first coordinates. A full mixed cover exists iff there are (p-1)/L such monic orbit polynomials whose product is X^(p-1)-1. This formulation retains exactly the same existence constraints and can use polynomial factors and coefficient equations rather than masks.

At 3001, n=50, d=25, K of order four. Thus F_(u,v)(X)=G_(u,v)(X^4) for a monic degree-25 polynomial G, since F is invariant under fourth-root scalars and degree 100 is divisible by four. The remaining full cover is equivalently a factorization

    product_(i=1)^30 G_(u_i,v_i)(Y) = Y^750-1.

Its two-factor form is [D_50(X,w)-c][D_50(X,-w)+c], where c=u^50+v^50. Its constant term is -(2w^25+c)^2=-(u^25+v^25)^4, from D_50(0,w)=-2w^25. The fourth-moment and higher moment equations in the earlier proofs become coefficient constraints on this exact product. This may provide a route to modular/polynomial pruning beyond the existing exact-cover solver, but no such additional exclusion is claimed here.

Exact local diagnostic compared the explicit recurrence product to a literal product of all distinct first coordinates for all admissible ratio prototypes at 47 split primes through 521 (35 prototypes), and at 2161 (39), 3001 (98) and 3571 (98). All passed. This is supplementary testing; the Laurent-product proof does not depend on the census. The 3571 number here refers to unscaled original orbits, not the order-17 fixed-point quotient with 45 prototypes.
