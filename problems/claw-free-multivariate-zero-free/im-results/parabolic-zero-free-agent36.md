# A parabolic multivariate zero-free region for all bounded-degree claw-free graphs

**Status:** stronger complete candidate for the second concluding question of Jerrum–Patel, arXiv:2510.01466v2 §7. Agent 36, 1 December 2026. Independent review and priority pending.

## Theorem

For every finite claw-free graph of maximum degree at most Delta and every assignment of complex fugacities lambda_v in

    R(kappa) = {a+ib : b^2 < a/kappa + 1/(4 kappa^2)},
    kappa = 4(Delta+1),

the multivariate independence polynomial is nonzero. This is a genuine parabolic region with imaginary width growing as sqrt(Re lambda), rather than just a fixed-width horizontal tube. A clique-number bound suffices via the Ramsey bound on maximum degree.

This proves a form of Jerrum–Patel's Theorem 6 for all bounded-degree claw-free graphs, with a different constant: their theorem assumes every component contains a simplicial clique and uses its clique bound as the parabola parameter. We do not assert that their exact parameter remains valid without that assumption.

## Geometric lemmas

Write C_theta={z: Re z>=0, |Im z|<=tan(theta) Re z}, the closed convex cone of half-angle theta. Fix theta=pi/6, c=1/2. Write phi=pi/12.

**Lemma 1 (shifted-cone recursion).** If q lies in c+C_theta and lambda lies in R(kappa), then

    Im(exp(-i theta) lambda/q) < 1/kappa,
    Im(exp(+i theta) lambda/q) > -1/kappa.

Proof: put w=exp(-i theta)/q=A-iB. By the shifted lower boundary on q=x+iy,

    B = (sin(theta) x+cos(theta)y)/|q|^2
      >= c sin(theta)/|q|^2 >0.

For lambda=a+ib, the parabolic inequality is a>kappa b^2-1/(4 kappa). Thus

    Im(w lambda)=A b-B a
       < A b-B kappa b^2+B/(4 kappa)
       <= (A^2+B^2)/(4 kappa B)
       <= 1/[4 kappa c sin(theta)] = 1/kappa.

The middle inequality is completion of the square. Conjugation gives the other bound. QED.

Consequently, if q_1,...,q_s lie in c+C_theta and lambda_i lie in R(kappa), with s<=Delta+1, then

    1+sum_i lambda_i/q_i in c+C_theta.

Indeed the rotated imaginary part after subtracting c is at most -(1-c)sin(theta)+s/kappa<=-1/4+1/4=0, with the opposite inequality obtained by conjugation. This proves both bounding half-plane conditions of the cone, and in particular the real part is at least c.

**Lemma 2 (near a narrow cone).** Every lambda in R(kappa) has a decomposition lambda=m+e, where m in C_phi and |e|<1/kappa.

Proof: use the Euclidean nearest-point projection onto C_phi. If lambda lies in the cone, take e=0. Otherwise by symmetry assume b>=0. If its projection onto the upper bounding ray lies on the nonnegative ray, its distance to that ray is

    b cos(phi)-a sin(phi)
       < b cos(phi)-kappa b^2 sin(phi)+sin(phi)/(4 kappa)
       <= 1/[4 kappa sin(phi)] < 1/kappa,

because sin(pi/12)=(sqrt(6)-sqrt(2))/4>1/4 (for example 3> 2 sqrt(2)). If the projection onto that ray lies behind the origin, the nearest point of the cone is 0, and a<=0. The defining inequality of R(kappa) is equivalent to |lambda|-a<1/(2 kappa): squaring this latter condition gives the former, and the former also implies a> -1/(4 kappa), so the square-root step is legitimate. In this case |lambda|<1/(2 kappa)<1/kappa. QED.

## Simultaneous induction over induced subgraphs

Use inherited fugacities in every induced subgraph H, and write Z(H) for its independence polynomial evaluation. A clique K is called simplicial if for every i in K its neighbors outside K form a clique. Include the empty clique. We prove simultaneously:

    (A) Z(H)!=0;
    (B) Q(H,K):=Z(H)/Z(H-K) belongs to c+C_theta for every simplicial clique K.

As in the [tube proof](strip-zero-free-agent36.md), any clique K in an induced subgraph H which is precisely the neighborhood in H of an external vertex is simplicial: a pair of nonadjacent outside neighbors of a vertex in K would form a claw together with the external vertex. Also intersections with induced subgraphs preserve simpliciality.

The empty graph is immediate. Suppose both assertions hold for smaller induced subgraphs. Choose any v in H, let L=N_H(v), H_0=H-N_H[v]. Independent subsets of L have size at most two. For i in L let K_i=N_H(i) intersect V(H_0), a clique because otherwise v is the third leaf of a claw at i. By the local fact K_i is simplicial in H_0. Put

    q_i=Z(H_0)/Z(H_0-K_i),
    q_{j|i}=Z(H_0-K_i)/Z(H_0-(K_i union K_j))

for nonadjacent pairs {i,j} in L. All these ratios satisfy (B) by induction, including the conditional ratios because K_j minus K_i is simplicial in H_0-K_i. In particular every reciprocal has modulus at most 2 and argument within ±theta. Also q_i q_{j|i}=q_j q_{i|j}.

Grouping independent sets by their intersection with L gives

    Q := Z(H-v)/Z(H_0)
       = 1 + sum_i lambda_i/q_i
           + sum_{unordered nonadjacent {i,j} in L}
                  lambda_i lambda_j/(q_i q_{j|i}).

Take the decompositions lambda_i=m_i+e_i from Lemma 2, and put x_i=m_i/q_i. Then x_i lies in C_(phi+theta)=C_(pi/4), so Re x_i >= (1/sqrt(2))|x_i|. The main quadratic term m_i m_j/(q_i q_{j|i}) has argument at most 2(phi+theta)=pi/2 in absolute value if nonzero; its real part is nonnegative. By the symmetric denominator identity, the mixed errors for a pair have modulus at most 2|x_i|/kappa and 2|x_j|/kappa. The double error has modulus at most 4/kappa^2. The singleton error has modulus at most 2/kappa.

Writing d=|L|<=Delta we obtain

    Re Q >= 1-2d/kappa-2d(d-1)/kappa^2
              + [1/sqrt(2)-2(d-1)/kappa] sum_i |x_i|.

For d>=1, the coefficient is positive and the constant is greater than 1-1/2-1/8=3/8. For d=0 the same conclusion follows from Q=1. Since Re lambda_v> -1/(4 kappa), we have Re(Q+lambda_v)>0. Thus

    Z(H)=Z(H_0)(Q+lambda_v) !=0.

This proves (A) with no assumption that H possesses a simplicial clique.

For (B), take any nonempty simplicial clique K of H, and put H_1=H-K. For i in K, the outside neighborhood K'_i in H_1 is a simplicial clique by the local fact. By induction q'_i=Q(H_1,K'_i) is in c+C_theta. Exact expansion over the clique gives

    Q(H,K)=1+sum_{i in K} lambda_i/q'_i.

The clique contains at most Delta+1 vertices. The consequence of Lemma 1 gives Q(H,K) in c+C_theta. The empty clique has ratio 1. This closes the induction and proves the theorem.

## Scope and comparison

- The result is order-independent and permits arbitrary heterogeneous assignments, including fugacities near zero at the same time as arbitrarily large positive activities.
- The width at positive real part a is sqrt(a/kappa+1/(4 kappa^2)).
- Jerrum–Patel's examples using line graphs of multigraphs establish that the general scaling of the region in degree cannot be made arbitrary; we claim neither the best parameter nor an exact universal boundary.
- The earlier [fixed-width tube theorem](strip-zero-free-agent36.md) remains valid and has a larger guaranteed neighborhood at zero than this particular parabola.
- Both the existence question and a parabolic analogue of Theorem 6 have now been addressed. This remains one original-problem candidate, not an additional count.

The proof is entirely analytic. Review the support-function completion of the square, the cone projection distance, the two local simplicial-clique facts and the conditional denominator identity. Source and priority scope are in ../resources/source.md.
