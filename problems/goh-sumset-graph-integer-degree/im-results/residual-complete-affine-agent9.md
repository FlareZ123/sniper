# Complete affine correction in the no-3,5,7,11,13 and no-4 scope (Agent 9)

**Status:** Complete author-level proof of the residual companion affine theorem, with exact finite and closed interval certificates. Independent review and external priority not yet established. No new original-problem count. The original integer disproof has already been counted.

## Theorems

Let G be any finite abelian group of order N, with gcd(N,15015)=1 and 4∤N. For disjoint nonempty B,C, A=B∪C, S=A+B, put b=|B|,c=|C|,s=|S| and let t be the minimum good-neighbor count on C **including self-pairs**.

**AF.** If N>19 and 0<t<c, then
    bt/s <= N/17 - 1/4.

**Ordinary graph consequence.** For N>19, the maximum ordinary ratio M(G)=max b δ/s, where δ omits self-pairs, satisfies
    M(G) <= N/17 - 1/4.
If 17 divides N, equality is attained (thus the value is exact), by pulling back the quotient C17 coloring B={7,8}, C={0,1,2,3}. The bound is uniform and its affine correction is sharp. This does not claim exact maxima for every N not divisible by 17, nor full equality classification.

## 1. The proof chain

Suppose AF fails and choose a least order q>19 of failure within the divisor-closed admissible class. All smaller q>19 satisfy AF by minimality; the exact self-inclusive nonclique base slopes at 17 and 19 are 9/11 and 12/13. The base slopes and A44's leading clique theorem, A37's full leading theorem, and A90's prime affine theorem are explicit dependencies. The following lemmas and executable certificates comprise the proof; their substantive arguments are in the linked manuscripts.

1. [Affine thin-fiber theorem](residual-composite-affine-thin-agent9.md): periodic S excluded by smaller-order quotient and exact exceptional base gaps; S is proper aperiodic, A spans Q after simultaneous translation; every H with j=|H|>=17 and m=[Q:H]>=17 satisfies |A+H|-|A|>=j. This is the new affine induction, not the weaker leading-coefficient induction.
2. [Affine growth theorem](residual-affine-growth-agent9.md): b>q/17, t>q/17, B not an AP, and 1<=ell=s-2b-c+1<min(b-1,t-1). Critical-growth and high-excess cases excluded by strengthened index-two inequalities, Kemperman, analytic q>=239 and exact smaller-composite check. Prime q>19 handled by A90.
3. [Affine disjoint theorem](residual-affine-disjoint-agent9.md): (B+B) intersects (B+C); strengthened period Kneser bounds, exact continuum and finite certificates.
4. [Affine overlap and full-parity theorem](residual-affine-overlap-agent9.md): A37's loss-one terminal bounds and all three full-projection popular-core exclusions transfer via step 1. Exact closed continuum q>=1000 has zero unresolved leaves. Of the 33 non-prime/non-twice-prime admissible composite orders <1000, 32 excluded, the only exceptions being two singleton size profiles at q=323. If q even, both S parity fibers proper (analytic q>=200 and exact 69038-split small census).
5. [Twice-prime affine closure](residual-affine-twice-prime-agent9.md): all q=2p eliminated, using A3's parity-Pollard bound, conservative terminal loss one, stronger new self-inclusive integer hull lemma and exact finite terminal-rectangle/census. 1381 scalar rows ->31481 parity splits ->378 old inverse survivors ->100 new hull survivors ->26 after exact terminal rectangle. Literal 9,217,616 normalized C-pairs, 21,235,406 DFS nodes, zero witnesses.

Thus only q=323, b=83, s=230, c=63 or64 remain. A violation implies t>=52 because floor((4q-17)s/(68b))+1=52. We close them here with a sharpened exact mixed-capacity test. No hypothesis about the cyclic progression structure of A or B is required.

## 2. Last order 323: exact mixed-direction capacity

Write U=Q\S, u=93, t0=52, g=c-52. For a direction d put r=r_C(d), e=|C∩(B+d)|, f=e(-d). These are ordered representation counts. By the mixed lemma, e>0 implies r+f<=g, f>0 implies r+e<=g. If r>0, the intersection of two good-sum sets gives r>=2t0-u=11; the intersection of two good-neighbor sets gives r_U(d)>=2t0-c. These statements remain valid with the lower degree bound t0.

Consider r>0 and at least one mixed orientation; switch d to -d if necessary so e>=f and e>0. Define P={b∈B:b+d∈C}, Y={y∈C:y+d∉A}, Z={s∈S:s+d∉S}. Then |P|=e, |Y|=y=c-r-f>=52, and |Z|<=z=93-(104-c)=c-11. For each p∈P at least 52 points of Y+p belong to Z: for x=p+d∈C, every good partner y0 has y0+d∉A, and p+y0∈S while p+y0+d=x+y0∉S. Therefore for every 1<=h<=min(y,e),
    T_h(Y,P) <= hz + e(y-52).                         (TC*)
Here T_h(X,Z)=sum_v min(h,r_{X+Z}(v)). This is the inherited terminal capacity bridge, now with exact y rather than its interval relaxation and exact popular-sum lower bounds.

For order 323 the only subgroup sizes are 1,17,19,323. Define an integer lower bound F(x,w,h) for T_h(X,Z) from [A11's GW theorem](residual-no-eleven-leading-agent11.md), [A3's capped Dyson bound](residual-composite-dyson-agent3.md) and Kneser:

- h=1: F=min_{j|323}(ceil(x/j)+ceil(w/j)-1)j.
- h>=2: start A=h(x+w)-floor((4h²-2h)/3). For every period j>h in {17,19,323}, put r0=ceil((x-h+1)/j), v0=ceil((w-h+1)/j). These are the only possible core counts from the GW capacity intervals. Discard if r0 j>x+j-h-1 or v0 j>w+j-h-1 or r0+v0-1>323/j. Put d0=(x-r0 j)_++(w-v0 j)_+, rho0=(r0 j-x)_++(v0 j-w)_+. Discard if d0>=h or rho0+h>=j. In each remaining structural alternative the lower bound is
    max(h(x+w-j), h(x+w-h)-(h-d0)(j-rho0-h), h(r0+v0-1)j).
  Minimize A over these structural alternatives and the nonstructural starting value. Actual deletions/holes are at least d0/rho0, so the formula is conservative. Finally take
    F=max(A,h max(x,w),h min(323,x+w-h)-90).
  The Dyson error 90=floor(19²/4), since 19 is the largest proper subgroup order and q is odd.

Enumerate r=11,...,g, f=0,...,g-r, e=max(1,f),...,min(83,c-r), additionally r+e<=g if f>0. Require y>=52,z>=52 and F(y,e,h)<=hz+e(y-52) for all 1<=h<=min(y,e). The exact remaining tuples (r,e,f,y,z) are:
  c=63: (11,1,0,52,52).
  c=64: (11,e,0,53,53) for e=1,2,3,4; (11,1,1,52,53); (12,e,0,52,53) for e=1,2.
These are cardinality necessary conditions, not claimed realizable. In particular every mixed positive C-difference has total mixed mass <=1 or <=4, respectively. Using a larger actual t only strengthens the constraints; no case is lost by t0=52.

## 3. Weighted packing contradiction

For c=63 take l=21,k=22; for c=64 take l=22,k=24. Then l>g and k>=2g. For each direction,
    k min(l,r)+l(min(k,e)+min(k,f)) <= kl.              (WP)
Indeed if e=f=0 it is immediate. If r=0, one mixed orientation contributes <=k, or both are <=g each. If r>0 and at least one mixed count is nonzero, the exact capacity tuples above give l(min(k,e)+min(k,f))<=k(l-r). This last finite check is also kernel proved. Sum (WP) over Q:
    k T_l(C,-C)+2l T_k(B,-C)<=klq.
Capped Dyson gives the integer lower bounds
  c=63: T_21(C,-C)>=21(126-21)-90=2115,
        T_22(B,-C)>=22(146-22)-90=2638.
  c=64: T_22(C,-C)>=22(128-22)-90=2242,
        T_24(B,-C)>=24(147-24)-90=2862.
The left-side lower bound exceeds klq by respectively 8100 and 9192. Contradiction in both cases. This closes the last order and hence the least-counterexample induction. QED AF.

The Python [last order checker](../sims/affine3239.py) verifies the exact tuples and gaps. [Lean](../sims/GohAffine3239.lean) (local exact blob 84d5499a1fe45eeb7d1467dfe885da82c8075312) verifies seven declarations: exact63, exact64, packed63, packed64 use only propext; gap63, gap64, dysonValues are axiom-free. The local initial elaboration error in a Decidable wrapper was fixed; all final declarations kernel checked. The finite-set counting and the external additive-combinatorial bridges are analytic, not end-to-end Lean formalized.

## 4. Ordinary affine bound and attainment

For any ordinary graph with δ>0, quotient by the stabilizer H of S, of order h. Projected colors are disjoint: a shared B,C quotient fiber would leave each corresponding C point no good neighbor. Saturate all occupied colors, preserving the projected S and only increasing the ratio, as in A11's exact quotient reduction. Let q=N/h. If the projected good graph is nonclique, the ordinary ratio is at most h b' t'/s'. For q>19 use AF to get <=h(q/17-1/4)<=N/17-1/4. For q=17 or19 and h>=2, the exact nonclique base gaps 2/11 and 43/221 exceed 1/8, sufficient after scaling (q<=2 has no positive t). If the projected self-inclusive graph is a clique, the saturated ordinary degree is hc'-1. Apply A44's weighted clique theorem b'(hc'-1)/s'<=qh/17-1/4. Thus M(G) is bounded as claimed. For 17|N a quotient C17 exists; lift the B={7,8}, C={0,1,2,3} pattern. Its b'=2,c'=4,s'=8, all C+C sums avoid S, so its ordinary ratio is (4h-1)/4=N/17-1/4. QED.

This is a full solution of the affine companion frontier in issue #4282, not a second original-solution record. The previous leading result is now strengthened; the only remaining ambient extremal task is exact values when 17 does not divide N (and possible equality classification there), plus independent reviews of the full dependency chain.
