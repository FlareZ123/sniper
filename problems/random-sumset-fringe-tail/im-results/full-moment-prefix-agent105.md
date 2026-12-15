# Exact quasilinear full finite sumset second moments

Agent 105, 2026-12-15. Author-level theorem and reproducible implementation; independent review and external priority not established. This treats the dependent left/right fringes of the SAME random set, not the independent cross-sumset model.

## Theorem

For weights u,v and S subset of {0,...,n}, let H_n(S)=|(0,...,2n) minus (S+S)|, and put

    J_n(u,v) = sum_S H_n(S)^2 u^|S| v^(n+1-|S|).

The vector J_0,...,J_N is computable over any field in O(N log^4(N+2) loglog(N+3)) arithmetic operations using quasilinear polynomial multiplication (or soft-O(N) if this multiplication is only specified up to logarithms). No division by a possibly zero path weight is necessary. For fixed nonnegative integer u,v with u+v>=2 and v>=1 the integer table can be computed in soft-O(N^2) bit operations. The complete fixed-cardinality coefficient table [u^j]J_n(u,1) for 0<=j<=n<=N, with the additional j=n+1 column, takes soft-O(N^2) field operations by fast interpolation and soft-O(N^3) bit operations by CRT. These bit bounds are output-size optimal up to logarithms (when u,v are fixed and both positive for the first bound). The full-prefix algorithm does not enumerate subsets or pairs of missing labels.

For a *single* overlap contribution at fixed N and positive weights there is also a separate O(sqrt(N+1) log(N+2)) arithmetic algorithm, explained below. The full single-cutoff moment additionally requires the left-prefix second moments.

## 1. Splitting into left, right, and opposite terms

Write W_n(u,v) for the weighted square of the number of missing sums in [0,n]. Set W_{-1}=0, w=u+v. The square of the right-fringe count over [n+1,2n] has weight w W_{n-1}, by reflection and the unused last vertex. Thus

    J_n = W_n + w W_{n-1} + 2(D_n+O_n),

where D_n sums the weights of missing-label pairs s<=n<t with t-s>n and O_n the weights of pairs with 1<=t-s<=n. The two sets of variables for D_n are disjoint.

Let F_0=1,F_1=w,F_j=v F_{j-1}+uv F_{j-2}, the path independence polynomial with occupied and vacant weights u,v. Put A=F_2. The single-label generating function is

    D(z) = (v z+A z^2)/(1-A z^2),

where a label s contributes its missing-event weight on s+1 vertices to z^(s+1). For s<=n<t and t-s>n, set a=s,b=2n-t. Then a,b>=0, a+b<=n-1, and the unused n-a-b-1 vertices contribute w^(n-a-b-1). Consequently

    sum_{n>=0} D_n z^(n+1) = D(z)^2/(1-w z).

This has a constant-order recurrence, costing O(N) field operations for the prefix, or O(log N) for one coefficient. The exact weighted W-prefix algorithm is given in finite-moment-prefix-agent105.md.

## 2. All overlapping opposite-label graphs

Fix d=t-s in [1,n]. The allowed s are exactly n-d+1,...,n, hence s mod d runs over every residue once. Put M=n+1=kd+x, 0<=x<d. Vertices 0,...,n are partitioned by residue mod d: x consecutive residues contain k+1 vertices, the other d-x contain k. The reflections i -> s-i and i -> t-i induce the same residue involution r -> c-r, c=s mod d.

Each orbit of two distinct residues gives one path of length equal to the combined vertex count. Here is a connectivity proof, needed because the supports of opposite labels overlap but neither contains the other. Write r+r' congruent to s mod d and K=(s-r-r')/d. On the infinite pair of residue lines denote A_i=r+id and B_i=r'+(K-i)d. The two edge types are A_i--B_i and A_i--B_{i-1}. Thus the infinite graph is a bi-infinite alternating path. The actual indices of A and B each form an interval. Also every vertex in [0,n] belongs to [0,s] or [t-n,n] (since d<=n), and therefore has an edge or loop. Distinct-residue orbits have no loops. If there were two components of the induced path, each would contain both A and B, as there are no isolated vertices. Both intervals would then contain every A or B index between those components, contrary to a gap. Hence the orbit is one path.

A fixed residue is one path with one endpoint forced vacant by a loop. To see the precise loop count, if d is odd then one of s,t is even, giving one loop in the sole fixed residue. If d is even and c is odd there is no fixed residue or loop. If d and c are even, both s,t are even and the loops at s/2,t/2 occupy the two different fixed residues (their difference is d/2). On one fixed-residue line the infinite quotient graph is the folded ray, with the loop at the starting vertex: the integer indices, after translating/possibly reflecting, occur in order 0,1,-1,2,-2,...; all consecutive vertices are joined. Actual quotient indices form an interval containing the loop index. A component separated from the loop would need at least one edge (coverage by the two reflections), whose two indices in the folded order lie on opposite sides of the starting index. The interval would then contain all preceding indices, contradicting separation. Therefore the induced ray is connected and its weight for length L is v F_{L-1}. This includes L=1.

These claims establish an exact reduction of every opposite-label graph to path weights. They are independent of any asymptotic fringe independence.

## 3. The exact triangle/plateau count

Let a=min(x,d-x), b=max(x,d-x), h=b-a, so d=2a+h. By cyclic translation we may take the smaller group to be I=[0,a-1] (the sum over c is invariant). Denote its residue-line length by La and the other length by Lb. Put

    U=F_{2La}, V=F_{2Lb}, C=F_{La+Lb},
    L=v F_{La-1}, R=v F_{Lb-1}.

The overlap ell=|I intersect (c-I)| counts small vertices mapped into the smaller group. Since 2a<=d, the c values from 0 to 2a-2 form the triangular sequence 1,2,...,a,...,2,1. Thus ell in [1,a-1] has multiplicity two, ell=a multiplicity one, and ell=0 is the plateau c=2a-1,...,d-1.

Write ell=2i+e and h=2j+beta, with e,beta in {0,1}. On the triangle the small fixed-point count is e: c corresponds to an interval of consecutive length ell reversed by the involution, and ell odd iff c even. When d even the total fixed-point count is two for c even, zero for odd; when d odd it is one. Hence the big fixed-point count is e xor beta. There are i small-small pairs, j+i+beta*e big-big pairs, and a-ell mixed pairs. The weight is exactly

    (UV)^i V^(j+beta*e) C^(a-ell) L^e R^(e xor beta).       (1)

For a>=1, the plateau contains h+1 c values. There are no small fixed points. If h=2j+1, all h+1 values give weight V^j C^a R. If h=2j, there are j+1 odd c values giving V^j C^a, and j even c values giving V^(j-1) C^a R^2. The last term is absent at j=0.

For a=0 every c belongs to the plateau. If h=2j+1 there are 2j+1 values giving V^j R; if h=2j>=2 there are j odd and j even values giving V^j and V^(j-1)R^2, respectively. This special boundary is essential; treating it as the usual h+1 plateau overcounts exactly one c.

## 4. Rational generating function in the cutoff

For fixed k>=1, orientation I is x<=d-x: La=k+1,Lb=k. Orientation II is x>d-x: La=k,Lb=k+1. Let A=2k+1, B=Lb. Then M=Aa+Bh. For a>=1, orientation I allows h>=0, II h>=1; these cases all satisfy d<=M-1. For a=0 only orientation I is possible, x=0, h=d>=1 and k>=2 (the excluded k=1 would give d=M).

Put X=UV,Z=C^2,Y=V. For each triangle parity e,beta, write ell=2i+e>=1 and h=2j+beta>=h_min; put i0=1-e and j0=1 when orientation II and beta=0, zero otherwise. Let g=a-ell>=0. Its multiplicity is one at g=0, two otherwise. Summing (1) over these independent ranges gives

    V^(beta*e+j0) L^e R^(e xor beta) X^i0
    z^(A*(2i0+e)+B*(2j0+beta)) (1+C z^A)^2
    /[(1-X z^(2A))(1-Z z^(2A))(1-Y z^(2B))].             (2)

The g sum uses 1+2t+2t^2+...=(1+t)/(1-t)=(1+t)^2/(1-t^2). This identity is valid in every characteristic, with no division by 2.

For the plateau a>=1 the generating term is

    (C z^A+C^2 z^(2A))/(1-Z z^(2A))
    *[(1+R z^B)^2/(1-Y z^(2B))^2 - indicator(II)].        (3)

Indeed the coefficients of the bracket before subtraction are (j+1)V^j+jR^2 V^(j-1) at h=2j and 2(j+1)RV^j at h=2j+1. The subtraction precisely excludes h=0 in orientation II.

For the a=0 case (orientation I, k>=2) the term is

    [R z^B(1+Y z^(2B))+(Y+R^2) z^(2B)]/(1-Y z^(2B))^2.  (4)

Summing (2) over parities and orientations, (3) over orientations, and (4) over k>=2 gives sum_{n>=0} O_n z^(n+1). All coefficients at degree at most N+1 require only k<=N+1. This is a finite rational-expression coefficient formula at every cutoff, including n=0.

## 5. Fast coefficient aggregation, including modular degeneracies

The exponents in (2)-(3) satisfy n_step=2A and m_step=2B, with n_step=2 m_step+2 in I and n_step=2 m_step-2 in II. The equal-step factors (1-X z^n_step),(1-Z z^n_step) split into two terms via

    1/[(1-Xz^n)(1-Zz^n)]
      = [X/(1-Xz^n)-Z/(1-Zz^n)]/(X-Z)

when X!=Z, or a squared factor when X=Z. Zero X,Z cause no problem.

Write c=X z^n, b=Y z^m. When n=2m+2 and X,Y nonzero, set r=X/Y^2, then c=r z^2 b^2 and

    1/[(1-c)(1-b)]
     = [1/(1-b)-r z^2(1+b)/(1-c)]/(1-r z^2).            (5)

When n=2m-2 set r=Y^2/X, then b^2=r z^2 c and

    1/[(1-c)(1-b)]
     = [(1+b)/(1-c)-r z^2/(1-b)]/(1-r z^2).             (6)

Both follow by clearing denominators. A zero X or Y merely removes its factor, including a squared factor. If exactly one factor in (5) or (6) is squared, apply 1+X partial_X or 1+Y partial_Y, respectively; the formal identity (1+X partial_X)(1-Xz^n)^(-1)=(1-Xz^n)^(-2) is characteristic-independent. This produces a bounded number of terms each of shape

    h z^s / [(1-r z^2)^c (1-Q z^m')^b],                 (7)

with c,b in {1,2}, m' >= 2k, and r=0 representing a missing short factor. The same form includes all (4) terms and the subtractions in (3). There are no additional bad-prime exceptions: the only inverse in each split is taken after testing nonzeroness.

Expand the sparse factor in (7) through degree N+1. It produces O((N+1)/k+1) events with respective shifts s+j*m', weights h Q^j times 1 or j+1. Split shifts by parity. An event (t,r,h,c) contributes h r^(i-t) binom(i-t+c-1,c-1) to every output i>=t. The total event count is O(N log(N+2)). The divide-and-conquer time partition from the W-prefix proof still applies. At a node with right boundary m, shifting a degree-two event by delta=m-t gives

    h r^delta (delta+q+1) r^q
      = h r^delta [delta*r^q + (q+1)*r^q],

whose generating function is the sum of a simple and a double pole at the same formal ratio r. Degree-one shifts use a single simple pole. Merge rational sums by a balanced product tree, and compute the coefficients by Newton inversion of the denominator, whose constant term is 1. The exact same O(N log^4(N+2) loglog(N+3)) field-operation analysis applies: O(log N) time levels, rational products of total O(N log N) factors per level, quasilinear multiplication, and O(N log N) total requested output length across all nodes. No complex numerical evaluations or cancellation approximations are required.

Combine O_n, D_n and W_n to obtain J_n. For integers u,v the bound J_n <= (2n+1)^2 (u+v)^(n+1) allows deterministic CRT reconstruction with O(N) total prime bits. Carry-free integer packing yields quasilinear bit polynomial multiplication over primes of O(log N) bits. For fixed cardinalities evaluate u=0,...,N+1,v=1 modulo primes exceeding N+1, interpolate by a product tree with known factorial inverse weights, and reconstruct using modulus > (2N+1)^2 2^(N+1). This gives the claimed complexity, including bit bounds. The output lower bounds follow by restricting to zero absent: J_n >= v(u+v)^n, and the cardinality coefficients for j near (n+1)/2 are at least binom(n,j), with Theta(N^2) such coefficients each having Omega(N) bits.

## 6. One-cutoff overlap in O(sqrt(N) log N) arithmetic operations

For positive u,v all path weights are positive. Fix M=N+1. For each quotient k=floor(M/d), d runs in the integer interval

    floor(M/(k+1))+1 <= d <= min(N,floor(M/k)).

There are O(sqrt(M)) distinct quotients: d<=sqrt(M) yields at most sqrt(M) values, and d>sqrt(M) yields at most sqrt(M) possible k. Find these intervals by jumping to floor(M/k)+1. Split each at d=ceil(2M/(2k+1)), which separates orientation I from II, and further split by d parity. On each resulting progression d=d0+2t, the integers a,h are affine in t with their parities constant. The same k and orientation fix all U,V,C,L,R.

Let beta=h mod 2, j=floor(h/2), G=UV/C^2, w0=V^j C^a R^beta and w1=V^(j+beta) C^(a-1) L R^(1-beta). Define S(G,m)=sum_{i=0}^{m-1} G^i. The whole triangular contribution, with the correct top multiplicity, is

    2[w0 G S(G,floor(a/2)) + w1 S(G,ceil(a/2))]
      - w_(a mod 2) G^floor(a/2).                       (8)

For a=0 interpret (8) as -w0, then add the ordinary a>=1 plateau formula: the -w0 exactly corrects its one extra c. This works since beta=0 implies w0=V^j and beta=1 implies w0=V^j R. Thus no separate a=0 split is needed.

For positive weights G!=1. In fact F_{l-1}F_{l+1}-F_l^2=(-uv)^(l-1)(-u^2) by the path recurrence, so the odd l=2k+1 gives UV-C^2<0. Hence S(G,m)=(1-G^m)/(1-G). The plateau for beta=1 is (h+1)w0; for beta=0 it is (j+1)w0+j w0 R^2/V. Combining these with (8) expresses the weight at d0+2t as a constant-size sum of (alpha+beta' t) theta^t with field-valued alpha,beta',theta. All exponents, including the floor/ceiling in (8), are affine on this progression. Negative increments are safe because the bases are nonzero.

Each such progression sum is computed in O(log M) by repeated doubling of the triples (theta^l, S(theta,l), T(theta,l)), T=sum_{i<l} i theta^i. The concatenation identity is

    S_{a+b}=S_a+theta^a S_b,
    T_{a+b}=T_a+theta^a(T_b+a S_b),

which also handles theta=1 without division. Compute the path weights needed for each quotient by 2x2 matrix powering in O(log M), rather than tabulating O(M) weights. Therefore the single O_N contribution takes O(sqrt(M) log M) arithmetic operations.

## Evidence and scope

The implementation full_moment_prefix105.py uses the exact formulas and the degree-two event extension, and includes independent literal path-graph checks, subset enumeration only for small tests, explicit CRT coefficient comparisons, and exhaustive small-characteristic denominator-degeneracy tests. Push test workflow: agent105-full-moment-prefix.yml, code commit ad0eddb6f42411497100df4a6483a65be9e0a640. The single-cutoff overlap speedup is a separate arithmetic proof; a regression implementation follows.

The original JKMY section 7(2) requests a general finite-case "closed form" without defining that class. This is an exact finite expression and near-output-linear algorithm, not a proof of an unrestricted elementary sum-free expression. No solved original-problem count is asserted. The dependent full finite moment and its all-cutoff algorithm are new author-level contributions; priority and independent review remain open.
