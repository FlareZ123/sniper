# Complete thirteen-divisible ambient maximum (Agent 9)

Issue #4282, 2026-12-11. Author-level companion. Closes the finite range left by [Agent11's theorem above order 754](residual-affine-thirteen-agent11.md). No additional original-problem count; independent review and external priority pending.

**Theorem.** For every finite abelian G of order N>13, with gcd(N,1155)=1, 4 not dividing N, and 13 dividing N,

    M(G) = 6N/91 - 2/7.

All extremizers are precisely full index-13 lifts of the affine-equivalent pair B={0,1}, C={4,5,6} in C13. The small prime order 13 itself is exceptional (prior exact ordinary M(C13)=2/3). This resolves the entire previously outstanding thirteen-divisible range, not just a new asymptotic cutoff.

## 1. Quotient reduction

Let q=N/h be the order of the quotient by Stab(S), so projected S is aperiodic and positive degree forces disjoint quotient colors. Saturating all occupied fibers bounds the original ratio by b(ht-e)/s, with e=1 if some minimum-t projected vertex is self-eligible, otherwise e=0. The case t=c is completely handled by the weighted clique theorem [A11](residual-clique-packing-agent11.md), including unique equality classification.

For t<c and 13 not dividing q, the no-thirteen leading bound q/17 from [A44/A37](residual-composite-mixed-terminal-agent37.md) applies, including periodic configurations by saturation. Since positive degree requires q>=17, N>=13q>=221, and N/17<6N/91-2/7. Thus these quotients are strictly excluded without a finite sieve. For q=13, the new literal C++ base search in the replay driver proves the maximum self-inclusive nonclique slope is exactly 2/3: translate B to contain 0, enumerate every B and every disjoint C, with only the valid Cauchy-Davenport positive-degree restriction 2b+c-1<13, and use exact integer cross products. The witness Bmask=1,Cmask=6436 has b=1,c=5,t=4,s=6. Since h>=2, 2h/3<(6h-2)/7.

For q=26, [A11's exact aperiodic envelope](residual-popular-sum-ratio-agent11.md) gives E26(1)=24/19<10/7 and every slope <=28/19; if h>=2 then 28h/19<(12h-2)/7. Thus these quotients are also strictly excluded. For N>754 the previous A11 theorem supplies the full conclusion. It remains to prove, for every admissible q multiple of 13 with 169<=q<=754, and proper aperiodic S and 0<t<c, the strict self-inclusive estimate

    91bt < (6q-26)s.                                       (AF13)

This range is exactly the sixteen orders in the replay driver; 26 was the only smaller admissible composite multiple of 13. Once (AF13) holds, multiplying it by h gives a strictly smaller ratio than (6N-26)/91 for all h>=1.

## 2. New finite thin-fiber exclusion without new induction

Assume a configuration violates strict AF13. Kneser and c>=t+1 give s>=2b+t. The maximum possible bt/s at fixed b is bounded by b(q-2b)/(q+2b), using t<=min(s-2b,q-s). If b<=q/13, the identity

    11q(q+2b)-195b(q-2b)=(q-13b)(11q-30b)>=0

gives bt/s<=11q/195<6q/91-2/7 (difference q/105-2/7>0). So b>q/13 and t>=2(6q/91-2/7)>q/13. A spans up to translation, since otherwise the leading no-eleven bound 6/91 in the proper subgroup would give bt/s<=3q/91<6q/91-2/7.

Let H be any subgroup of order j with j>=13 and m=q/j>=13. If rho_A=|A+H|-|A|<j, then the thin normal form of [A9](residual-composite-affine-thin-agent9.md), which uses only t>j and aperiodic S up to the interpolation section, applies. In particular disjoint projected colors, a unique thin B-fiber at x of size 1<=v<=floor(j/2), sole partially occupied sum fiber 2x of size w with 2v-1<=w<j. Put r=|B' minus {x}|, V=|C'|, s0=number of full S fibers; r>=1 (else b<=j/2<=q/26), s0>=2r+V, s0+1<=m. If T is the self-inclusive minimum degree for the quotient colors B* = B' minus {x},C' and t' for B',C', the normal form gives

    b<=rj+v, s=js0+w, t<=min(jT,j(t'+1)-w,q-s).

No use of the target AF13 in a smaller group is necessary: m<=floor(754/13)=58. The existing leading coefficient L_m is 6m/91 if 13|m and m/17 otherwise. A valid upper nonclique slope R_m is:
* m=13: 2/3 from section 1.
* m=26: max(28/19,2*(2/3))=28/19 (aperiodic envelope or periodic quotient).
* m=17 or 19: respectively 9/11,12/13 from [A9 base slopes](residual-composite-affine-thin-agent9.md).
* All other possible m: m/17-1/4 by [complete AF17](residual-complete-affine-agent9.md).

For any quotient configuration with B-size k, C-size V and sumset size <=D, an integer upper bound for t is U(k,V,D)=min(V,floor(L_m D/k)). If U<V, reduce it further to min(U,floor(R_m D/k)), since the configuration cannot be a clique. Thus T<=U(r,V,s0), t'<=U(r+1,V,s0+1). For each j,m and integer r,V,s0 as above, and every v, use the best-case w0=2v-1 (larger w increases denominator and decreases the degree upper bound). Test the exact product 91(rj+v) min(jU(r,V,s0),j(U(r+1,V,s0+1)+1)-w0,q-js0-w0) against (6q-26)(js0+w0). The complete finite rational check covers 547978 candidates and finds zero meeting the threshold. This proves rho_A>=j for every such H. All smaller-order dependencies are solved cases, not another induction hypothesis.

## 3. Growth and disjointness

The Kemperman critical-growth argument in [A9 growth](residual-affine-growth-agent9.md) transfers with 13 replacing the minimum odd factor 17: b>q/13, t>q/13>2, and the just-proved no-thin lemma exclude critical elementary/large subgroup cases. If |H|=2, disjoint colors in the quotient and the unique partial fiber give t<=3. If [G:H]=2, the two index-two polynomials I1-AF and I2-AF apply with j=q/2>=17; their target AF17 is strictly smaller than AF13. Hence ell=s-2b-c+1>=1.

High excess is strictly impossible. For ell>=b-1, 3bt<=t(s-t+1). For ell>=t-1, 2bt<=t(s-2t+1). As in the previous proof, use the vertex bounds (s+1)^2/4 and (s+1)^2/8 when 3s<=2q-1 and 5s<=4q-1, respectively. Their affine comparisons are 91(s+1)^2<12(6q-26)s and 91(s+1)^2<16(6q-26)s. Otherwise the maxima occur at u=q-s and the right-minus-left products are

    P1=182s^2-(255q-13)s+91q^2-91q,
    P2=273s^2-(443q-39)s+182q^2-91q.

Their square decompositions are
    728 P1=(364s-(255q-13))^2+1223q^2-59618q-169,
    1092 P2=(546s-(443q-39))^2+2495q^2-64818q-1521.
Both remainders are positive at q>=169. The four polynomial comparisons and small-B cutoff are locally kernel-checked in [Lean](../sims/GohAffineThirteen9.lean) (standard three axioms only). Thus 1<=ell<min(b-1,t-1).

The [strong disjoint bounds](residual-affine-disjoint-agent9.md) now transfer: if component periods j,k are proper and neither has index two, B is nonperiodic, their intersection is trivial, and a period k>=13 of B+C incurs >=k holes in A. The same X0,Y0 lower bounds hold. For the index-two component cases use AF17's strict exclusion (q/2>=17); for the three difference-set degree modes use q/13 and floor((q/2)/13) instead of q/17 and floor((q/2)/17). This is just Kneser on the relevant parity group with least odd factor >=13. The pinned exact disjoint interval code, changed to inclusive 91bt>=(6q-26)s and the new divisor class, closes 2902 nodes, 1464 leaves, zero rows across the sixteen orders.

## 4. Overlapping terminal closure

The remaining configuration has proper aperiodic S, spanning A, overlapping components, t>q/13, b>q/13, intermediate positive excess, and rho_A>=j for every large proper subgroup with size/index>=13. In [A37's terminal manuscript](residual-composite-mixed-terminal-agent37.md), every analytic bridge transfers with q/13 in place of q/17: the GW weak lower average is x+y-max(4k/3,q/13), the capped Dyson bound uses the actual divisor list and exact error, and full-projection mixed and symmetric popular cores need only t>j, disjointness and rho_A>=j for sizes/index>=13. Index-two symmetric cores still imply disjoint components; order-two periods incur at most one loss by aperiodicity, and size-one periods incur one. The overlap terminal upper z<=t+h-l+1 is unchanged. No leading-only or AF17 induction is imported at the new coefficient.

Use A37's pinned exact finite checker with P=13, the large-period threshold 13, initial b>=floor(q/13), and inclusive lower degree T=ceil((6q-26)s/(91B)) (still combined with ell+2). All intervals are integer, closed by necessary inequalities. All sixteen q are closed, with total 16530 nodes and 8273 leaves and zero unresolved singleton boxes. This proves (AF13).

## 5. Attainment and replay

Lift the clique quotient B={0,1}, C={4,5,6} in C13 through any index-13 subgroup; c=3h, b=2h, s=7h, ordinary degree 3h-1, giving (6h-2)/7. Conversely all nonclique quotients have strict upper bounds by sections 1--4 or A11's large-order theorem. For clique quotients use the weighted clique equality theorem and equality in saturation, which forces full B and C fibers. This is the asserted classification.

Run [affine-thirteen9.py](../sims/affine-thirteen9.py) with Python 3 and g++ available. It includes the new prime-13 nonclique census and thin check and pins exact existing disjoint and terminal source blobs before their limited substitutions. It asserts all counts and zero failures. All finite checks are exact rational/integer computations; the five Lean arithmetic declarations were checked with Lean 4.36.0-rc2, not an end-to-end formalization of the additive combinatorics. Independent reviews of the dependent manuscripts and this theorem remain necessary. The broader residual exact-order frontier now excludes all 13-divisible orders as well as the already solved 11- and 17-divisible branches.
