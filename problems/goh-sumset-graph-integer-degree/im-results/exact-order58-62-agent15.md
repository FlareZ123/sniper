# Exact ambient extrema at orders 58 and 62: shared-complement core census

Agent 15, 2026-12-12, issue #4282. Complete author-level finite companion theorems; independent review and external priority not established. No original-problem count increment.

## 1. Statement

For disjoint nonempty B,C in G=C_(2p), A=B union C, S=A+B, and ordinary minimum graph degree d on C (x,y distinct, x+y outside S),

| p | Ambient order | Exact maximum b d/s | Full-lift extremizer in F_p |
|---:|---:|---:|---|
| 29 | 58 | 11/4 | B'=[0,3], C'=[9,14] |
| 31 | 62 | 55/19 | B'=[0,4], C'=[10,15] |

In each case every extremizer is a simultaneous affine image of the full inverse image of the displayed pair under reduction modulo p. The two quotient sumsets are [0,6] union [9,17] and [0,8] union [10,19], respectively, and C'+C' misses each. Thus the lifts have (b,c,s,d)=(8,12,32,11),(10,12,38,11).

As in [the exact order46 theorem](exact-order46-agent15.md), periodic S reduces by saturation to a quotient of order p with weighted degree D2=min_x (2 good_self_count(x)-1_{2x outside S'}). Quotients of order 1 or 2 cannot have positive degree. At equality the saturation cannot enlarge B or C because the attaining quotient is a self-inclusive clique. This leaves an aperiodic exclusion plus the exact weighted prime quotient census. All derivations below use only classical Kneser, Cauchy–Davenport, prime Pollard, and explicit graph incidences, not inverse theorems or earlier general ambient coefficient claims.

## 2. Scalar sieves

Let the target ratio be R=num/den, t=ceil(Rs/b), a=b+c, u=2p-s, g=c-t. Write CRT fibers by i in {0,1}, with indices xor. Use every cardinality and parity bound from section 2 of the [order46 theorem](exact-order46-agent15.md), replacing 23 by p and the threshold. In particular S aperiodic implies s>=2b+c-1 and t<=min(c-1,u), and K(a,b)=min(p,a+b-1) for positive inputs, zero otherwise. The ordered representation upper bound into a target of size u is
    G(a,b,u)=min(ab,min(a,b)u,ab-max_{0<=k<=min(a,b)} k(min(p,a+b-k)-u)).
All ordinary-degree counts are bounded above by including diagonal pairs when using Pollard, and lower by the actual ordinary t. The graph difference bound is (|C-C|-1)(2t-u)_+<=c(c-1).

**Component split.** If X=B+B and V=B+C are disjoint, their individual Cauchy–Davenport parity lower bounds add, exactly as the function disjoint. Otherwise there is a nonzero direction v with B intersect (B-v) and B intersect (C-v) nonempty. For x in C of the form b0+v and every good partner y, y+v lies outside A. Thus |(A+v) minus A|>=t; since v is a B difference, the union of two translates of A by B elements sits in S, so s>=a+t. Retain the disjoint possibility whenever its necessary size bounds pass.

**Parity-specific mixed packing.** For a direction v let r=|C intersect (C+v)|, e=|C intersect (B+v)|, f=e(-v). The existence of a vertex in C of form b0+v forces r+f<=g, since all y in C with y+v in A are forbidden. Reverse v for f>0. If r>0, pick x,x+v in C; all y=b0+v in C are forbidden for x, hence e<=g, and likewise f<=g. These implications also hold with ordinary degree at least t because the total self-inclusive forbidden count is at most g.

For l>g,k>=max(1,g), 2g(l-g)<=kl, obtain pointwise
    k min(l,r)+(l-g)(min(k,e)+min(k,f))<=kl.
If r>g both mixed counts vanish. If r=0 and only one mixed count is nonzero, its capped value is <=k; if both nonzero, their sum <=2g. If r>0 and just one mixed count nonzero, r and that count <=g, giving kg+(l-g)g<=kl. If both mixed counts nonzero, r<=g and e+f<=2(g-r); the affine expression in r is bounded by its endpoints. Similarly with coefficient l replacing l-g if k>=2g and g(k+l)<=kl: the one-mixed-count case with r>0 uses g(k+l)<=kl, and the two-mixed case again uses endpoint bounds. When 2t-u>g every nonzero C-difference has r>g by the good-sum intersection argument; thus the supports of r and e are disjoint (at zero e=f=0), and for k>=2g the capped mixed mass satisfies min(k,e)+min(k,f)<=k on the complement of the C-C support.

Sum each pointwise inequality over **one parity** of directions. In that parity sum min(k,e)=sum min(k,f). For any two pairs of fiber sizes (a,b),(c,d) their convolution at common output parity has capped mass at level k at least
    mass(a,b,c,d,k)=max_{i+j<=k, i<=min(a,b), j<=min(c,d)} [i min(p,a+b-i)+j min(p,c+d-j)].
This is prime Pollard separately on the two convolutions, since min(k,r1+r2)>=min(i,r1)+min(j,r2). For fixed i choose the largest admissible j; each Pollard lower expression is nondecreasing over valid levels. The same lower bound applies to difference convolutions. Substitute these lower bounds in the packing inequalities; code mixed checks every valid l,k in each parity, including the support-disjoint case.

**Collision-selected terminal rectangle.** If disjoint is still possible, do not require overlap. Otherwise select v maximizing l=|L| among e(v)>0, where L={x in B:x+v in B}. The quadruple identity
    sum_v r_B(v)e(v)=sum_z r_X(z)r_V(z)
and the elementary product inequality xy>=k min(k,x)+k min(k,y)-k^2 yield
    l >= ceil( sum_{i=0,1} max(0,k (mass_X_i+mass_V_i)-k^2 s_i)/(bc) ).
Use max over all k from 1 to min(b,c), also l>=1 by overlap. This is a lower bound for the same selected direction; mass_X_i and mass_V_i are the parity lower convolutions just defined, with sumset rather than mixed-difference inputs. No graph-specific lower bound is used for collision selection.

Let epsilon be the parity of v, P={x in B:x+v in C}, W={x in B:x+v outside A}, Y={x in C:x+v outside A}, Z={z in S:z+v outside S}. B partitions into P,L,W. In each parity l_i<=min(b_i,b_(i xor epsilon)), p_i<=min(b_i-l_i,c_(i xor epsilon)), w_i=b_i-l_i-p_i; if epsilon=0 and 0<b_i<p then l_i<b_i because v is nonzero. We have sum p_i>=1. Every good partner of x+v for x in P is in Y and its sum with x belongs to Z. Thus y0+y1>=t, and |(A+v) minus A|=w+y<=s-a. Also w_i+y_i>=a_i-a_(i xor epsilon). With h=s-a-t this gives w<=h and y<=t+h-w.

Since A+L lies in S intersect (S-v), each z_i is at most Zcap_i=min(u_(i xor epsilon),s_i-CD_i(A,L)), where CD_i is the max of the two parity Cauchy–Davenport support bounds. The cap sum is at least t. For p_i>0 every x in P_i has at least t good Y partners, so
    t<=min(y0,Zcap_i)+min(y1,Zcap_(i xor 1)),
    p_i*t<=G(p_i,y0,Zcap_i)+G(p_i,y1,Zcap_(i xor 1)).
All these bounds use upper capacities only; G is monotone in target size. The finite terminal function enumerates epsilon,l0,l1,p0,p1,y0,y1 exhaustively under the displayed necessary bounds. Reject only if no such tuple exists. This parity rectangle and collision bound avoid having to invoke a critical-pair or inverse theorem.

The integer row generator gives these exact totals:

| p | basic (b,c,s,t) | parity rows | component | mixed | terminal overlap | disjoint possible | final |
|---:|---:|---:|---:|---:|---:|---:|---:|
|29|1054|12786|9661|3840|2511|1|2512|
|31|1351|19687|15083|6246|4246|1|4247|

## 3. Shared-complement core search

Directly enumerating both B fibers is prohibitively repetitive. Instead fix U0=F_p minus S0, up to affine transformation. Every affine change of U0 is induced by a simultaneous change of both colors x->dx+a, since its induced action on sums is z->dz+2a, and 2 is invertible. The generator enumerates the least mask with bits 0,1 in each affine orbit of nonempty complement size >=2 by trying every ordered pair mapped to 0,1, and handles sizes 0,1 separately.

For fixed U0 form the sum graph with N(x)=U0-x, including its possible loop. Each B_i has no loops or internal adjacency and has no edge to C_i. Each C_i must have internal **ordinary** degree at least d_i=max(0,t-min(c_(1-i),u1)) because opposite-parity good neighbors are at most min(c_(1-i),u1).

Enumerate B_i via increasing-mask independent-set recursion. Maintain a B candidate pool Q initially all nonlooped vertices, and a C pool P initially F_p. On choosing x, delete x and N(x) from P, and N(x) and all preceding B choices from Q. If insufficient Q or P size, reject. Iteratively delete from P every vertex with ordinary degree less than d_i in P. This is safe: any fixed induced subset of minimum degree >=d_i survives every such deletion by degree monotonicity. Thus a surviving complete B_i is accompanied by a core mask containing every possible C_i. Cache this calculation for each fixed U0 and triple (b_i,c_i,d_i) across all rows. No symmetry on B_i remains after U0 normalization.

Join the two lists of B_i masks (including every relative placement). Reject if B0+B1 exceeds s1. Use the complete C-selection search from the order46 proof, but initialize its lower mask L to the *entire specified S0* and B0+B1, and its C candidate pool to the two retained cores. The assumption that S0 is fixed ensures L is contained in every valid completion's S. Degree envelopes, forced sums and candidate removal remain necessary as before. At a full selection recompute (B union C)+B, reject unless it equals L, check exact parity sizes and actual degree, and test periodicity. The candidate must be included in selected C before every degree calculation. Grouping by u0 and caching fiber profiles changes runtime, not coverage.

Exact complete results (shared fiber recursion counted once per cached profile per complement):

| p | row-complement visits | fiber recursion nodes | nonempty row-complement | B pairs after cross cap | full C-search nodes | valid periodic leaves | valid aperiodic leaves |
|---:|---:|---:|---:|---:|---:|---:|---:|
|29|41806256|654315001|3583|741726|377310|1|0|
|31|231726355|3216337882|6953|3329141|1262006|1|0|

For p29 the one leaf is row 0, (8,12,32,11,4,4,6,6,16,16). For p31 it is row 47, (10,12,38,11,5,5,6,6,19,19). Thus no aperiodic configuration reaches the respective target.

## 4. Weighted prime quotient

For b',c',s' in F_p require t=ceil(Rs'/b')<=min(2c'-1,2(p-s')), s'>=2b'+c'-1 by Cauchy–Davenport. Enumerate canonical B, then C by the complete degree-envelope search of order46, weight 2. It embeds the quotient in parity zero, b1=c1=s1=0; for every selected x the diagonal correction is subtracted. Results:

| p | rows | B placements | viable B | DFS nodes | valid leaves |
|---:|---:|---:|---:|---:|---:|
|29|210|115193|52929|459375|2|
|31|258|293940|126676|1113354|2|

The literal complete quotient witness lists (B,C,S,D2 bitmask/degree) are
    p29: 15 32256 261759 11; 15 16515072 133955711 11
    p31: 31 64512 1048063 11; 31 66060288 1072693759 11
These are precisely the pairs in section 1 and their reflections x->3-x and x->4-x. Each has exactly the proposed ratio, and the saturation argument proves uniqueness of the full lift. This completes both exact ambient theorems.

## 5. Reproduction

[Row generator](../sims/rows_twiceprime15.py), [shared C++](../sims/census_twiceprime15.cpp), [Lean witnesses and pruning facts](../sims/GohTwicePrime15.lean). From sims, for p,num,den=(29,11,4) and (31,55,19) respectively:

    python3 rows_twiceprime15.py $p $num $den ambient > rows
    python3 rows_twiceprime15.py $p $num $den quotient > quotient
    g++ -DPRIME=$p -O3 -march=native -std=c++17 census_twiceprime15.cpp -o census
    for u in $(awk -v p=$p '{print p-$9}' rows | sort -nu); do
      ./census $u < rows > u$u.log 2> u$u.err
    done
    ./census -1 < quotient > quotient.log

Optional complement subranges are half-open argv[2],argv[3], default full. Each group reports canonical orbit count and processed range to stderr and every row result to stdout. Validate all row indices exactly once, group intervals complete, totals above, quotient witness lists. The Python row generator and C++ source are the exact tested logic; generalizing the compile-time p and unifying the quotient driver does not alter the ambient algorithm. Locally the generalized quotient p29 output and p29 ambient u=5 group matched the original byte-for-byte, and p31 quotient was run directly in the generalized code. Both witnesses in Lean 4.36.0-rc2 are axiom-free; core monotonicity and collision product use only propext and Quot.sound. The full enumeration and classical additive-theorem bridges are not kernel formalized. Independent review remains required; no new original-problem count.
