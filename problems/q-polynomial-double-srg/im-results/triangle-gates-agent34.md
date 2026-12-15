# Triple-intersection gates and the triangle-free obstruction

Agent 34, 2026-12-15. **Partial results, not a resolution of the original problem.** All statements below concern the non-Taylor parameter branch in which both higher-distance graphs are primitive strongly regular graphs. Mathematical and priority review pending.

## 1. Parameters and eigenmatrix

Belousov–Makhnev–Nirova (2019), [DOI 10.33048/semi.2019.16.096](https://doi.org/10.33048/semi.2019.16.096), reduce the Q-polynomial case to the Taylor exception or the array

    {td+h-1, t(d-1), h; 1, d-1, td},
    d(t²-h)=h(h-1).

Here d=c₂+1, h=a₃+1. Write k=td+h-1, e=t²-h, and r=(h-t)/e. Work with integral t>=2, d>=2, h>=2 and primitive higher-distance graphs. The relation gives e>0 and d-1=(h²-t²)/e, hence h>t. The third-distance graph has common-neighbor counts e on nonedges and t²+t-2h on edges, so 0<r<=1. Also

    h=t(1+tr)/(1+r),  d=1+r(h+t).

Let A_i be the distance matrices, with A₀=I. Set L_i[a,b]=p^a_{ib}. The adjacency recurrence gives

    L₀=I,
    L₁=[
      [0,k,0,0],
      [1,h+t-2,t(d-1),0],
      [0,d-1,(t-1)d,h],
      [0,0,td,h-1]
    ],
    L₂=[
      [0,0,tk,0],
      [0,t(d-1),dt(t-1),ht],
      [1,d(t-1),dt²-dt+d+h-t-1,h(t-1)],
      [0,dt,dt(t-1),t(h-1)]
    ],
    L₃=[
      [0,0,0,th+e],
      [0,0,ht,e],
      [0,h,h(t-1),e],
      [1,h-1,t(h-1),t²+t-2h]
    ].

Indeed L₂=(L₁²-(h+t-2)L₁-kI)/(d-1) and L₃=(L₁L₂-t(d-1)L₁-(t-1)d L₂)/(td).
The valencies are 1,k,tk,th+e (the last equals kh/d). The eigenmatrix P (row idempotent, column relation) is

    [[1,k,tk,th+e],
     [1,h+t-1,-t,-h],
     [1,-1,-t,t],
     [1,-d,h+d-1,-h]].

The rows satisfy the three-term recurrence and their first nonconstant coordinates are distinct. Direct multiplication using h(h+d-1)=dt² gives P²=vI, where v=1+k+tk+th+e. Thus Q=vP⁻¹=P and the scheme is formally self-dual. This fact itself was already noted in the literature; the explicit matrix is used to derive the next identities.

## 2. Four exact triple gates

For three distinct vertices x,y,z let (u,v,w)=(dist(y,z),dist(x,z),dist(x,y)), and let T_ijk count vertices at distances i,j,k from x,y,z, respectively. Put Z=T₃₃₃. All pair marginals are fixed intersection numbers, for instance sum_i T_ijk=p^u_jk. If a pair marginal is zero, all its entries are zero.

The vanishing Krein parameter q¹₁₃=q³₁₁=p³₁₁=0 gives, for a=0,1,2,

    K_a = Σ T_ijk Q[i,3 if a=0 else 1]
                       Q[j,3 if a=1 else 1]
                       Q[k,3 if a=2 else 1] = 0.

Here is a direct proof of the required zero identity: E₁∘E₁ has zero inner product with E₃. The sum over x,y,z of the squared real numbers Σ_b E₃(x,b)E₁(y,b)E₁(z,b) equals Σ_b,c E₃(b,c)E₁(b,c)² by idempotence; hence each summand is zero. Use E_j=v⁻¹ Σ_i Q[i,j]A_i and permute the anchors. No assumption of triple transitivity is needed.

Write X=T₁₁₁ for patterns 111,112, and W=T₃₁₁ for 123,133. Then:

    111: X+r²Z=2t-3-tr.
    112: X+r²Z=t-1.
    123: (1-r)(W-t+1)+r²Z=0.
    133: (1-r)(W-(1-r)t+2)+r²Z=0.

For reproducible algebra, take the eight T entries in {1,2}³ in lex order as free. Fix T_0wv=T_w0u=T_vu0=1 and other zero-coordinate entries zero. For each of the 1, 2, then 3 occurrences of index 3, replace that coordinate's entry by its pair marginal minus the entries with that coordinate 0,1,2. Impose all zero pair marginals. The resulting eight low-index entries are as follows (A,B,C are free integer entries; X is free when present).

    111: X, h+t-3-X, h+t-3-X, dt-h-2t+3+X,
         h+t-3-X, dt-h-2t+3+X, dt-h-2t+3+X, C.
    112: X, d-2-X, h+t-2-X, dt-d-h-t+2+X,
         h+t-2-X, dt-d-h-t+2+X, dt-h-2t+1+X, C.
    123: 0, 0, d-1, B, dt-d-A, d+A-1, A, C.
    133: 0, 0, 0, B, dt-A, A, A, C.

Upon substitution of h=t(1+tr)/(1+r), d=1+r(h+t), the left side minus right side in each of the first two gates is -K₀/(h+t)³. The left side of either last gate is -(K₀+rK₁)/((1+r)(h+t)³). Thus the identities follow by elementary pair counting and a Krein zero. The [symbolic certificate](../sims/check_gates.py) verifies the matrices, all pair marginals, and these exact rational-polynomial identities, not merely sampled cases.

## 3. Infinite triangle-free family reduces to a published nonexistence theorem

Suppose r=1, equivalent to λ₃=t²+t-2h=0. Then h=t(t+1)/2 and d=(t+1)(t+2)/2. Put B=A₁+A₃ (complement of A₂) and S=A₁-A₃. The eigenmatrix gives B's valency K=(t+1)(t²+2t-1), other eigenvalues t-1 and -(t+1)². Hence B is strongly regular with λ=t²+t-2 and μ=2t(t+1). The two eigenvalues of S are R=t²+2t-1 and -(t+1); hence S²=λS+KI.

On X×{+,-}, form a simple graph C by putting an edge above each A₁-edge on the same sign and each A₃-edge on opposite signs. Its adjacency matrix is [[A₁,A₃],[A₃,A₁]]. Each edge of B has one matching of the two fibers. For a base adjacent pair, the two-lift walk counts are obtained from (B²±S²)/2: λ walks of length 2 to the matching endpoint, zero to the other. For a base nonadjacent pair, each lift receives μ/2=t(t+1)>0 walks of length 2. Opposite copies of the same vertex are neither adjacent nor joined by a 2-walk.

Fix x+. The matching copies of its B-neighbors are at distance 1; both copies of its nonneighbors other than itself are at distance 2. Each wrong-sign copy of a B-neighbor y is at distance exactly 3: choose a B-neighbor z of y not adjacent to x, possible since K-λ-1=t²(t+2)>0, and use the suitable distance-2 copy of z. All neighbors of x- are these distance-3 vertices, so x- is at distance exactly 4. In particular the cover is connected and antipodal with classes of size 2. For a distance-1 vertex, c₁=1, a₁=λ, b₁=K-λ-1. For a distance-2 vertex, c₂=μ/2 from the walk count and b₂=c₂ by interchanging x+ and x-; the same involution exchanges the distance-1 and distance-3 layers and distance-0 and distance-4. Consequently C is distance-regular with array

    {K, t²(t+2), t(t+1), 1; 1, t(t+1), t²(t+2), K}.

Its extreme nonprincipal eigenvalues are R and -(t+1)² (the block matrix is orthogonally similar to diag(B,S)). It is tight: the fundamental bound is

    (θ₁+K/(a₁+1))(θ₄+K/(a₁+1)) >= -K a₁ b₁/(a₁+1)²,

and substitution gives equality (also checked symbolically). This is the AT4(p,q,2) array with p=t-1, q=t+1, using the standard parameters K=q(pq+p+q), b₁=(q²-1)(p+1), c₂=q(p+q)/2. Thus existence implies an AT4(p,p+2,2)-graph. Makhnev–Paduchikh (2022), [Inverse Problems in the Class of Distance-Regular Graphs of Diameter 4](https://www.mathnet.ru/php/archive.phtml?jrnid=timm&option_lang=eng&paperid=1891&wshow=paper), explicitly state their earlier theorem excluding all AT4(p,p+2,2)-graphs. Subject to that published theorem and its scope, the entire r=1 family is impossible. Their complete earlier proof was not retrieved here; novelty of this reduction is not certified. Do not count as a complete solution.

## 4. A uniform positive-triangle arithmetic obstruction

Now 0<r=m/n<1 in lowest terms, m,n positive integers. Since h-t and e are integers, e=nu, h=t+mu for an integer u>0. The defining equation gives t(t-1)=(m+n)u. Since d-1=m(h+t)/n is integral, n divides h+t. Multiplying by m+n yields n | t(t+1), since (m+n)(h+t)=t[(m+n)2+m(t-1)]. In fact n | m t(t+1), and gcd(m,n)=1.

Fix q and consider Y=Γ₃(q), with edges inherited from Γ₁. Each vertex of Y has degree h-1 there. For each such edge y,z, W in the 133 gate is precisely their number of common Y-neighbors. Nonnegativity gives W <= (1-r)t-2. In particular (n-m)t>=2n. If Y were a disjoint union of cliques, each component would be K_h, and W=h-2, contradicting h>t and r>0. Hence Y has an induced path y-z-w of length 2; its ends are at distance 2 in Γ, so it is a triple of type 112 (up to permutation) with common Γ₃-neighbor q. By the 112 gate,

    n² X + m² Z = n²(t-1),
    Z>=1, 0<=X, Z<=e.

Coprimality forces n² | Z. It follows that

    m² <= t-1,  n² <= e,  n(m+n) <= t(t-1),
    n | t(t+1),  (n-m)t >= 2n.

These are uniform necessary conditions for all positive-triangle parameter arrays, not a finite numerical check. For instance the odd type-II w=1 family h=d=(t²+1)/2, t odd>=3, has m=(t-1)/2, n=(t+1)/2. For t>=7 the numerator bound fails; for t=3,5 the last inequality fails. Thus this entire family is excluded by the gates. The remaining positive-triangle arrays require stronger obstructions.

A useful further necessary inequality comes from counting, for fixed Γ₁-edge x,y, pairs (z,q) with z a common Γ₁-neighbor and q a common Γ₃-neighbor of x,y,z. Each of the h+t-2 choices of z is type 111 and each of the e choices of q is type 133. In the 111 equation, n²X+m²Z=n²(2t-3)-tmn. Thus Z is congruent to -tn*m⁻¹ modulo n² (where the inverse is modulo n, equivalently choose the least nonnegative multiple of n satisfying the congruence). Let Z_min be this least residue. Then

    (h+t-2) Z_min <= e floor((1-r)t-2).

This uses only the first necessary bound on W, so is weaker than enforcing the full 133 congruences. Further exploiting paired local degrees and higher triple constraints is the next research step.
