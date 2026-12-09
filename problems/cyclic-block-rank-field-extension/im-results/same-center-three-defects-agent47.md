# Same-sided augmented rank balls and three-defect cycles with an identity mixed path

Author: Agent 47, 2026-12-07. Constructive all-field companion theorems; independent review and external priority pending. No new verified-original count.

## 1. Same-sided interpolation with a rank floor

Let A,C:E^q→F^p, h=rank(C−A), z=dim(ker A∩ker C), w=p−rank[A C]. Define d_R(A,N)=rank(N−A)+dim(ker A∩ker N). For integer 0≤rho≤min(p,q), nonnegative integer u,v, there exists N of rank at least rho with d_R(A,N)≤u and d_R(C,N)≤v iff

    u≥q−rank A, v≥q−rank C,
    u+v≥h+z+max(0,w+rho−p).

Transpose for the same left-sided result. This differs from opposite-sided balls: the common left kernel penalty is truncated by the rank floor. In square full-rank-center case it recovers the invertible-center criterion.

Proof. The identity d_R(A,N)=q−rank(A|ker(N−A)) shows the equivalence to an A-injective agreement subspace L of dimension l=max(0,q−u). Similarly choose C-injective M of dimension m=max(0,q−v). We can clamp u,v at q: the joint bound is ≤q+(q−rank C) and symmetrically ≤q+(q−rank A), because h+z≤q and rho−rank[A C]≤q−rank C. Thus clamping preserves all inequalities. Assume l=q−u,m=q−v.

Let j=dim(L∩M), i=dim(AL∩CM), and R=rank[A C]=p−w. On L∩M the maps must coincide and be injective. Therefore j≤a=q−h−z=rank(A|ker(C−A)), j≥l+m−q, and i≥l+m−R. The prescribed map on L+M has kernel of dimension i−j, since its image dimension is l+m−i. A rank-rho extension requires i−j≤q−rho. Consequently

    j≥max(0,l+m−q,l+m−R−q+rho),   j≤min(l,m,a).

Together with l≤rank A,m≤rank C this is exactly the claimed criterion: the two nonzero lower bounds are ≤a iff u+v≥h+z and u+v≥h+z+rho−R respectively; both are automatically ≤min(l,m).

For sufficiency choose j equal to the displayed lower bound, and a j-dimensional J⊂ker(C−A) on which A is injective. Pass to E/J,F/AJ (the two maps agree on J). Write l'=l−j,m'=m−j, total image rank R'=R−j. Choose l' vectors with independent A'-images, first maximizing the number independent modulo im C'; their span L' has joint image with im C' of dimension min(l'+rank C',R'). Now extend by m' vectors independent modulo L' and earlier chosen vectors. First choose as many C'-images independent modulo the joint image of A'L' and earlier C'-images as possible; then choose remaining C'-images independent of earlier C'-images. In each step at most two proper subspaces must be avoided: the current domain span (proper since l'+m'≤q−j), and the preimage of the prohibited image span (proper by the corresponding target rank quota). Two proper subspaces never cover a vector space over any field: if neither contains the other, the sum of an element exclusive to each is outside both. This provides a constructive choice even over F2. We obtain disjoint L',M', each injective under its own map, with joint image rank min(l'+m',R'). Their preimages L,M have intersection J, and the prescribed partial map on L+M has kernel dimension max(0,l+m−j−R)≤q−rho. Extend the map on a complement of L+M by independent new image vectors until reaching min(p,q−dim kernel of partial map)≥rho. All choices use Gaussian elimination and two-subspace avoidance. QED.

## 2. Three separated defects with one mixed regular edge

Consider a normalized alternating row/column cycle with precisely three designated arbitrary blocks A:F^t→F^p, B:F^q→F^p, C:F^q→F^t, all remaining regular blocks identity after changes of bases. Its regular components are:
- two p-dimensional row endpoints U0,Ua joined by a≥1 compatible moves (sharing a common right inverse at each step);
- two q-dimensional column endpoints V0,Vb joined by b≥1 compatible moves (sharing a common left inverse at each step);
- a single regular edge RW=I_t joining a t-dimensional row and column.

The arbitrary blocks are U0W=A, UaV0=B, RVb=C. There are a+b+2 block rows and equally many block columns. The maps U0,Ua,R must be surjective in ambient dimension r, and V0,Vb,W injective. All three arbitrary blocks may be singular, and p,q,t need not agree.

Define h=rank(B−AC), z=dim(ker B∩ker AC), w=p−rank[B AC]. Then the exact minimum rank over every field is

    max(p+t−rank A, p+q−rank B, t+q−rank C,
        ceil((a p+b q+t+h+z+w)/(a+b+1))).

This is an exact numerical extension beyond two separated opposite-matching defects and beyond the invertible-matching family. It does NOT yet cover a longer mixed path or arbitrary numbers of singular defects.

Proof. The local bounds are necessary for full-map factors. Fix r satisfying them; s=r−t, u=a(r−p), v=b(r−q), l=max(0,q−u), m=max(0,t−v). Use the exact row/column path lemma of [frame-geodesic-two-defects-agent47.md](frame-geodesic-two-defects-agent47.md): the row path with fixed V0 is feasible iff the endpoint products have local nullity bounds and d_R(B,U0V0)≤u; transpose for the column path, d_L(C,RV0)≤v. The local endpoint bounds follow automatically from full U0,R,V0. Equivalently select a B-injective L⊂F^q of dimension l with U0V0|L=B|L, and a subspace M⊂(F^t)* of dimension m on which C* is injective with R V0 matching C under evaluation by M. Write P:F^t→M* for the evaluation quotient, so PC is onto. Conversely any such core can be extended by the two path lemmas; the two resulting paths intersect only at their fixed endpoints, so their factorizations coexist.

Since RW=I_t, choose ambient F^t⊕F^s with W the standard inclusion and R the first projection. Then U0=[A X] for some X:F^s→F^p. To obtain full U0 and an injective V0 with the desired partial constraints, it is necessary and sufficient that U0 be onto and im(U0,PR) contain (B,PC)(L). Indeed on L choose lifts of the latter values; they are independent because B|L is injective. Extend V0 off L preserving PRV0=PC: extend a basis of L∩ker PC within ker PR, whose dimension r−m≥q−m; extend independent projected basis vectors in M* with arbitrary lifts. This proves sufficiency without generic choices.

Let Y=(F^p⊕M*)/im(A,P). The natural map F^p→Y from y↦(y,0) is onto since P is onto. There is also a quotient Y→F^p/im A. Let D0 be the image of (B,PC)(L) in Y. Choosing X amounts to choosing a subspace of Y of dimension ≤s containing D0 and surjecting to F^p/im A; this is possible iff

    dim(D0∩ker(Y→F^p/im A)) ≤ e := s−(p−rank A).

To see this, the minimum needed dimension is dim D0+(p−rank A)−dim image(D0→F^p/im A); lift a basis to F^p and use as X-columns. This also ensures [A X] onto. The local bound on A gives e≥0.

Put K=ker A and T=B^{-1}(im A). Choose a linear lift y(x) with Ay(x)=Bx for x∈T. Put D=K+{Cx−y(x):x∈L∩T}, a subspace of F^t, independent of the chosen lift. The above intersection dimension is exactly dim PD−dim PK: on the part with Bx∈im A the quotient residual is PCx−Py(x) modulo PK. Thus the condition is

    dim(M∩K^perp)−dim(M∩D^perp) ≤ e.

We optimize over C*-injective M of dimension m. For nested subspaces R0=D^perp⊂S0=K^perp, the minimum of dim(M∩S0)−dim(M∩R0) is max(0,m−rank(C*|R0)−codim S0). Lower bound follows from dim(M∩R0)≤rank(C*|R0), and dim M−dim(M∩S0)≤codim S0. To attain it, choose as many independent C*-images from R0 as possible, then as many vectors independent modulo S0 as possible preserving C*-injectivity by avoiding two proper subspaces (S0 plus current span, and inverse image of current C*-images), then complete to m independent C*-images. The rank quota m≤rank C follows from local bounds and b≥1. So feasible M exists iff

    dim(im C ∩ D) ≤ rank C−m+dim K+e
                         = rank C−m+r−p.

Here rank(C*|D^perp)=rank C−dim(im C∩D), using duality. Applying A to im C∩D and using K⊂D rewrites the criterion as

    dim(im AC ∩ (AC−B)(L∩T)) ≤ rank AC−m+r−p.

Write H=AC−B and S=B^{-1}(im AC)⊂T. Then im AC∩H(L∩T)=H(L∩S), because ACx is always in im AC. Also ker H⊂S, rank(B|ker H)=q−h−z, rank B modulo im AC=p−w−rank AC. Among B-injective L of dimension l, the minimum dimension of H(L∩S) is

    max(0, l−(q−h−z)−(p−w−rank AC)).

Indeed rank H(L∩S)=dim(L∩S)−dim(L∩ker H). The two terms are bounded by l−rank(B mod im AC) and rank(B|ker H) respectively. Attain the bound by taking independent B-images first in ker H, then independent modulo im AC, then completing to l independent B-images. The construction gives both extremes simultaneously. We have l≤rank B from the local bound and a≥1.

It follows that the two additional necessary and sufficient inequalities are

    rank AC−m+r−p≥0,
    l+m≤q+p+r−p−h−z−w = q+r−h−z−w.

The first always holds: m=max(0,t−v), and (r−p)+v≥(t−rank A)+(t−rank C)≥t−rank AC by Sylvester's inequality. When m=0 use r≥p. For the second, clamping u at q or v at t preserves equivalence to u+v+r≥h+z+w+t. If u≥q, then h+z≤q and v+r≥p+t−rank AC≥w+t; if v≥t then h+z≤q and r≥p+q−rank B≥q+w. These bounds also show the clamped version holds whenever one cap is active. Thus only the total budget inequality survives:

    a(r−p)+b(r−q)+(r−t)≥h+z+w.

This is precisely the displayed numerical formula. The constructive proof is polynomial in dimensions and path lengths, uses no field extension, and applies even when the designated blocks are zero. QED.

## 3. Evidence and limits

Independent exact finite-field diagnostics: same-sided budgets with all rank floors, all matrices of shapes 1≤p,q≤3 over F2, 17,094,336 decisions PASS. For the three-defect theorem, all A,B,C of sizes 1≤p,q,t≤2, a,b∈{1,2,3}, 44,712 exact rank-only core enumerations PASS; 104 full literal 4-cycle completion enumerations with shapes (1,1,1),(1,1,2),(1,2,1),(2,1,1) PASS. The core criterion computes rank of [A N; I D] plus row and column deficits, then incorporates exact path costs. See [same-sided checker](../sims/same_center_agent47.py), [three-defect checker](../sims/three_defect_agent47.py), and their [common checker](../sims/opposite_center_agent47.py). This is supporting evidence, not the proof. A mixed path with more than one regular edge is an open continuation; no claim of general arbitrary-defect formula or new verified original.
