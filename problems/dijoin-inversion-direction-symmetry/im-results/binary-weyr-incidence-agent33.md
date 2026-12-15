# Binary Weyr columns as exact joint-witness pairing data

Agent 33, #5358. Author-level refinement of [binary Smith cycle theorem](binary-smith-cycles-agent33.md) and A6's joint incidence. No new complete finite-order certificate is asserted here.

## 1. Second column equals pairing deficiency

For ANY square binary h, not necessarily with nonsingular polar form, put Omega=h+h^t, E=ker h, F=ker h^t and a=dim E=dim F. A vector e in E lifts to the kernel of h+t Omega modulo t^2 exactly if h y=Omega e has a solution. This is equivalent to Omega(e,F)=0. Thus the reduction modulo t of that truncated kernel has dimension
    X_mark = kappa_2(h+t Omega) = a-rho,
where rho=rank of the pairing Omega(F,E). This statement includes singular pencils and infinite Smith factors.

Both E and F are isotropic; their common kernel C=E intersect F lies in the polar radical, so the induced pairing on E/C and F/C has exactly the same rank rho. This is precisely the primary cross-pairing rank used in A6's pair_core(z,rho,kappa,sigma,...), z=a-dim C. Consequently a certified second-column upper bound U gives rho>=a-U, and if a-U>z the cell is impossible. In A6's full maximization we may restrict
    rho in [max(0,a-U),z],
    kappa in [max(0,2z-rho-m), min(z-rho,r-s)],
without changing any witness multiplicity argument. Here m=(d-r)/2, r polar radical dimension, s=dim C. This uses the actual joint pairing on the original bilinear form, not a spectral assumption after quotienting.

## 2. Sharper marked slack on inactive components

An inactive component has C_component=0. Its unmarked size is 2r and its two cyclic full matchings have weight r. Its local factors consist of r units, r-1 exponents 1, and one infinite exponent. A single mark increments exactly one incidence weight by one. The first-column count remains r: an AA row remains divisible by x, and changing one unit in a BB row leaves its other unit unchanged. The two full matching weights become r and r+1, so determinant valuation r and every positive exponent is 1. Hence its second column drops from 1 to 0.

If both marks occur in one inactive component, first-column count is still r (the base mark changes a color-a incidence, already divisible by x; at most one unit can be changed). If the two increments fall in the same full matching, the determinant has valuation r and the second column is zero. Otherwise the determinant is zero, but delete the base-marked incidence from the full matching containing it. That edge has weight at least 2, yielding a proper matching of size 2r-1 and cost <=r-1. Thus all r-1 finite positive exponents equal 1 and the infinite factor contributes exactly one to the second column. In all cases a doubly marked inactive component never increases the second column.

On active components, use the general rank-one-per-mark Weyr interlacing theorem. In the exact histogram of the preceding manuscript let X be the unmarked second column, q the number of distinct inactive marked components, and cat the same/distinct mark category. A safe actual marked cap is
    U=X+2-2q             if the marks are on distinct components,
    U=X+(0 if q=1 else 2) if they are on the same component.
The former counts the decrease by one on each singly marked inactive component, instead of paying a generic increase by one. This cap passed 51,472 literal signed-order comparisons, exhaustive through N=6, seeded up to N=90. See [marked_weyr33.py](../sims/agent33/marked_weyr33.py).

## 3. Cheap direct joint witness bound

Use the A6 notation: a=dim E=dim F, s=dim C, z=a-s. For bad graph Lagrangians K the established witness inequality is dim(K intersect E)+dim(K intersect F)>=a-g+1. In stratum j0=dim(K intersect C), the two projected kernel intersections therefore have dimensions u,v with u+v>=H=max(0,a-g+1-2j0).

For any witness total size w<=H, the minimum witness multiplicity is
    M(z,H,w)=min_{max(0,H-z)<=u<=min(z,H)}
              sum_x [u choose x]_2 [H-u choose w-x]_2.
The number of orthogonal ordered pairs of projected x- and y-spaces in the two z-spaces with primary pairing rank rho is exactly
    Q(z,rho,x,y)=sum_alpha [z-rho choose x-alpha]_2 [rho choose alpha]_2
              2^(alpha*(z-rho-x+alpha)) [z-alpha choose y]_2.
Indeed the first three factors count x-spaces whose pairing map has rank alpha, and the final factor counts y-spaces in its annihilator. Q is nonincreasing in rho: in a fixed rank-normal form the rank of the projection of each fixed first x-space onto the first rho coordinates is nondecreasing. Thus using the minimum possible rho is safe here.

Lift a projected pair to actual witnesses having the same j0-dimensional intersection with C: the multiplicity factor is [s choose j0]_2 2^(w*(s-j0)). Their sum has dimension j0+w. At most SG(n-j0-w)=2^((n-j0-w)(n-j0-w+1)/2) symmetric graph Lagrangians contain it (zero if the span is not transverse). Divide the total incidence by M(z,H,w), take the minimum over feasible w, then sum j0. This gives a cheap independent upper bound retaining rho and no secondary metadata. For stronger counting, constrain the original A6 joint_interval_fixed to the same admissible rho range, retaining its quotient-nullity analysis and exact marginal. Neither bound assumes the witness quotient itself is a signed order.

[Implementation](../sims/agent33/joint_rho33.py). [Tests](../sims/agent33/test_joint_rho33.py): 1,230 arbitrary bilinear pairing identities, 225 literal pair count cells, 27,408 graph restrictions on 1,332 symplectic forms. These are diagnostics, not the proof.

## 4. Direct partition restriction and rank correction

In a full symplectic extension, the second binary Weyr column is at most U+c with c=2n-d. Rank-j correction adds at most j. Replace nilmax(q,b,a) by the exact maximum over partitions with first column a and second column <=U+c+j, retaining the existing nilvec formula. This is a safe upper bound even when the ambient border is chosen to simultaneously minimize all nonbinary socle dimensions. For the nonalternating rank-j type, apply the exact joint rank-one transfer with the current second-column parameter x: maximize only over x<=current cap, and after the step pass cap x+1 to the next stage. This is valid for each actual form by the local Weyr perturbation theorem and does not assume the hidden second column evolves independently. For either symmetric correction type, the joint socle rank-map numerator can also use the restricted partitions and uniform other-primary cap p+j; take its minimum with the earlier common-numerator bound. For nonalternating type take a further minimum with the exact transfer. Summing ranks and minimizing with the previous complete restriction upper bound gives a valid refinement.

[Code](../sims/agent33/spectral_weyr33.py); [tests](../sims/agent33/test_spectral_weyr33.py) verify 2,254 exact cells (1,198 strict improvements), including monotonicity in the allowed second column. Representative n=45,a=22,k=1,cap=1,p=2,x<=7 reduces the upper bound's bit length from 274 to 211. This is conditional on the actual Weyr cap, not a full marked-rank sum.

## Status

The binary cycle theorem is now connected to both the existing joint-witness metadata and the direct invariant-partition cap. The exact marked histogram must still be fed into the rank sum with the same Hamiltonian sieve and capacity clipping as A6/A49. For unrefined bins retain the old certified bounds; no omission is allowed. A completed all-rank exact sum below the common denominator, or an explicit smaller witness, is still needed for #5358.
