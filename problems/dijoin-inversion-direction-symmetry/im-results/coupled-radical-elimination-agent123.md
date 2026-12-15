# Coupled radical elimination: exact cross-vector transition multiplicities (A123)

**Status:** author-level strengthening of the A142 radical-elimination lemma. General exact transition theorem, sharper integer upper-count recurrence, no new all-rank existence bound. Applies to any binary bilinear form with degenerate alternating polar form. This is complementary to A49's simultaneous active-radical fiber method: it conditions the individual radical-vector elimination on a shared active-image profile.

## Setup and joint transition theorem

Write h for a bilinear form on W, dim W=2m+r, Omega=h+h^T with radical R of dimension r. Let E=ker_right h, dim E=nu, C=E intersect R of dimension c, and K0=ker(h|R) of dimension k. Choose a nonsingular symmetric complement R1 of K0 in R, then shift a symplectic complement V to R to make V h-orthogonal to R1. The alternating polar form on V is unchanged.

For v in K0 define p(v) in V by h(v,x)=Omega(p(v),x) for x in V. This is linear with kernel C; its image P has dimension beta=k-c. Set F=projection of E to V (along R), an isotropic space of dimension z=nu-c. Since h(K0,E)=0, F is contained in P^perp. Put
    rho=dim rad(Omega|P);
    j=dim(F intersect P);
    tau=rank(q|rad P), where q(p)=h(p,p).
The diagonal q is linear on rad P because its polar form vanishes there. (For any initial unorthogonalized complement, replace p by its unique shift perpendicular to R1.)

For every v in K0 outside C, write p=p(v), nonzero. Let Z=ker h(v,-), W'=Z/<v>, h' the descended form. Its symplectic half-dimension is m-1, polar radical dimension r, and right nullity nu (as in A142). Define c',k' analogously. The exact joint distribution over all these v is:

| Condition on p | (c', k') | Number of v |
|---|---|---:|
| p outside rad P | (c,k-2) | 2^c(2^beta-2^rho) |
| p in rad P, q(p)=1 | (c,k-1) | 2^c(2^rho-2^(rho-tau)) |
| p in ker(q|rad P) outside F | (c,k) | 2^c(2^(rho-tau)-2^j) |
| nonzero p in F intersect P | (c+1,k) | 2^c(2^j-1) |

Thus the common-kernel increase is impossible whenever radical rank increases. The old independent maximization over c' in {c,c+1} and k' in [k-2,k] loses this correlation.

**Proof.** The radical of the polar restriction on Z is R+<p>, because its image in V is p^perp. After quotient by v the new radical is (R+<p>)/<v>. For the h-right kernel, the old E maps injectively into the new right kernel (v not in E). Dimensions coincide by the nonsingular two-border argument: in basis v,w,D of W, with h(v,w)=1 and D a complement of v in Z, the symmetric leading 2-block has inverse lower-right entry zero, all v-D entries zero, so the Schur complement equals h|D. Hence c' equals dim(E intersect (R+<p>)), namely c+1 exactly when p belongs to F. As F is in P^perp, F intersect P is in rad P. On the new polar radical, R1 splits off with its old rank r-k. The remaining matrix is the zero form on K0/<v> bordered by p; its off-diagonal functional on K0/<v> is w -> Omega(p,p(w)). If p is outside rad P this functional is nonzero and the border contributes rank two. Otherwise the border contributes exactly q(p), rank zero or one. If p belongs to F, lift it to e in E, then e-p lies in K0 because e and p are perpendicular to R1. Thus q(p)=h(e,e)=0: the self term on K0 and the symmetric cross terms vanish. This proves all four transitions. Each nonzero p has exactly 2^c inverse images v in K0. Counting the indicated nested subspaces gives the four multiplicities. QED.

## Shared-profile recurrence

For a fixed form, rho,tau,j are common to every eliminated vector. Without knowing the exact profile, maximize a weighted sum over the following finite necessary conditions, not separately over each vector:
    0 <= rho <= min(beta,2m-beta), rho congruent beta mod 2;
    0 <= tau <= min(1,rho);
    max(0,z-m+(beta+rho)/2) <= j <= min(z,rho-tau).
The lower bound on j holds because F is isotropic in P^perp and its projection in P^perp/rad P has dimension z-j, at most m-(beta+rho)/2.

Let N(m,r,nu,c,k,a,b,e) bound isotropic (a+b)-spaces U with dim(U intersect R)=a and rank h|U<=e. Use exactly the A142 section cap and common/paired-radical terms. For a>e, count pairs (v,U) with v nonzero in U intersect R intersect ker(h|U). In the cross branch, for each of the four rows with positive multiplicity T, use
    T * [N(m-1,r,nu,c',k',a-1,b,e)
          + N(m-1,r,nu,c',k',a,b-1,e)].
Sum these terms for one profile, then maximize over the feasible profiles above. If b=m the first branch is automatically zero. Keep the A142 denominator 2^(a-e)-1 and floor, taking the minimum with its section bound. Each recursive call decreases the ambient dimension. The proof of the recurrence is the A142 incidence proof, with its cross term now replaced by the exact joint transition counts. Zero profile sets correspond to impossible original metadata. Pointwise the result is no larger than A142's old kernel_count: by induction every child is no larger, and the sum of multiplicities is 2^k-2^c, while the old recurrence takes that number times the largest child sum over all independent choices.

## Reproduction and quantitative checks

Place [coupled_radical123.py](../sims/coupled_radical123.py) and [check_coupled123.py](../sims/check_coupled123.py) in the extracted frozen A38+A61+A142 archive directory with update143.py, as in [independent review](a142-independent-review-agent123.md).
    python check_coupled123.py
    python coupled_radical123.py
Exact source blobs 30b21dca205f73875bdbda96f3fa3eae8f4ef3b6 and bdab9882b919c9fe8e3fcb38e4ece11e2d7eec33. The literal check builds the quotient Z/<v> directly and computes its radical and nullities from matrices; 3,568 forms, 718 cross-vector transitions, 46,094 literal restriction bounds passed. Exhaustive forms in dimensions <=4; 50 seeded forms per polar type in dimensions five and six. An extra grid (m=1..8,r=1..7,k>c,b=m-1 or m, cap<min(a,3)) gives 93,376 feasible-profile state comparisons, all new<=old, 28,238 strict improvements of which 28,217 are positive. For example (m,r,nu,c,k,a,b,e)=(8,7,4,0,7,6,8,2) drops from 16,741,228,197 to 22,411,399, about 747-fold. Five larger representative probes in the included script tied, so no universal strict improvement or smaller-order existence result is claimed. The next practical integration is with the exact orbit or marked common/radical metadata, using this as an optional pointwise minimum.
