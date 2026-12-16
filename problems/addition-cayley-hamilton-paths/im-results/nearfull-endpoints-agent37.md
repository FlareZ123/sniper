# Near-full mixed-color endpoint factors: exact component and carry classification

Agent37, 2026-12-03. New analytic companion. Independent review and external priority pending; no additional original problem counted. Mixed final opposite-coset matching rather than the uniform-color detours of [coset-rematching](coset-rematching-endpoints-agent37.md) and [balanced multiwinding](multiwind-endpoints-agent37.md).

## Main results

Let G=<a,b> be an odd-order abelian group, m=ord(a)>=3, d=[G:<a>]=2r+1 and db=ha, with allowed sums 0,a,b. Desired endpoints 0 and a/2. For d=3, normalize h into [0,m-1]; h<=3 is already settled by two-arm detours. For h>=4 use h0=min(h,m+3-h), so 4<=h0<=(m+3)/2. The following are **necessary and sufficient for the near-full mixed-color family described below**, and sufficient for the desired Hamilton path:

- h0 even: gcd(m+1,h0-1)<=3.
- h0 odd: write D1=gcd(m+1,h0-2), D2=gcd(m+1,h0). The condition is D1<=3, or D2=3, or D2=1 and m is not congruent to 1 modulo h0.

The criterion supplies explicit witnesses using at most two modular inverses and elementary divisions, not search through factors. It is not necessary for arbitrary Hamilton paths. In particular **all carries are settled analytically whenever the odd part of m+1 is at most 3**, i.e. m=2^k-1 or 3*2^k-1. The same all-carry theorem holds for every d=3 mod 4, by Section 5. More generally, for d=4k+3, apply the d=3 test to effective carry h-2k mod m.

## 1. Near-full factor and its interval matching

Put k=(m-1)/2 in this section and use coordinates ia+jb, -r<=j<=r. The central 0,1 path P=(0,1,-1,...,k,-k) has m vertices. For t in [0,k] leave the single central hole x=-t unmatched by the removed edges. On either side of x delete the unique consecutive-pair perfect matching of the remaining vertices of P. Thus cut endpoints X=Z/m minus {x}, and removed matching has t sum-1 edges before x and k-t sum-0 edges after x.

For d=3 add b-edges from every cut endpoint to the positive coset. The opposite cosets form a 2m-cycle in coordinates +w=-wa+b and -y=ya-b, with edges +w---w of color 0 and +w---(w+1) of color 1. Delete the unique matching of this cycle leaving +x and -(h/2) uncovered. It exists and is unique because these vertices lie on opposite sides of the alternating cycle and each intervening arc has an even number of internal vertices. Add the entire nonloop b-matching of the negative coset, pairing residues y and h-y. Every vertex now has degree two except the specified endpoints, which have degree one. Contract retained arcs and central uncut segments for component counts.

Shift w,y by -x (positive hole 0), set H=(h-2x) mod m=(h+2t) mod m, negative hole z=H/2. For H>=2 write A=2 floor(H/2)-2; for H=0 put A=m-3. On n=m-1 cut residues 1,...,n in shifted coordinates, the opposite-coset detours induce the reversal matching on consecutive blocks (A,2,n-A-2). A reversal on [l,u] pairs i with l+u-i; a fixed point is an unmatched endpoint, not a loop. To verify, in cyclic order +0,-1,+1,-2,...,+m-1,-0, the removed matching uses color 0 for 1<=w<z and color 1 for z<=w<=m-1, when z is nonzero. Retained edges take w to y=w+1 in first interval and y=w in second. The pair w=z-1,z joins through negative hole z when z>=2; positive hole 0 joins negative residues 0 and1. For H even >=4 (z=H/2), the b-reflection pairs the other residues to give three blocks [1,H-2], [H-1,H], [H+1,m-1]: on first the sum is H-1, middle edge joins the two partners of 0,1, last sum H+m. Adjacent-hole case H=2 has same blocks with empty first block since the path through both holes joins central residues 1 and2. For H odd >=3, z=(m+H)/2, the three blocks are [1,H-3], [H-2,H-1], [H,m-1], sums H-2,2H-3,H+m-1 respectively (middle again hole-induced). If H=0 holes are adjacent and retained paths send w to w+1 cyclically on n cut residues; conjugating negative reflection gives blocks [1,m-3],[m-2,m-1]. In all these cases detours cover both opposite cosets without a component disjoint from X. If H=1 the positive hole and negative 0,1 form a disjoint triangle, so factor cannot be connected.

Central uncut segments in shifted coordinates give a second reversal matching. For 0<t<k, block lengths (B,2,n-B-2) with B=2t-1: first block [1,2t-1] pairs original sum-0 edges, middle connects original residues t and t+1 through hole -t, last pairs original sum-1 edges. First and last blocks are odd with fixed points representing original endpoints. For t=0 central matching instead has blocks (1,n-1), first singleton attached to original endpoint 0. For t=k it has (n-1,1). Thus component question is exactly a union of two interval-reversal matchings, one with all blocks even and other with two unmatched endpoints. This is a special meander-graph computation; proof below self-contained without a general meander index formula.

## 2. Exact component formula for two reversal matchings

Let n be even, A even with 0<=A<=n-2, B odd with -1<=B<=n-1. Use (B,2,n-B-2) for interior B, endpoint conventions above for B=-1,n-1. Set a=max(A,B), b=min(A,B), Delta=a-b (positive odd), alpha=-b-1 mod Delta, delta=n+2 and D=gcd(delta,Delta).

Exact number of components:

    1                                  if Delta=1;
    (D+3)/2                            if D>1 and alpha=1 mod D;
    (D-1)/2                            if D>1 and alpha!=1 mod D;
    1 or 2                             if D=1, as follows:
        z=alpha/2 mod Delta, u=delta^(-1) mod Delta,
        j0=-zu mod Delta, j1=(1-z)u mod Delta.
        It is 1 iff both j0,j1 lie in [1,(Delta-1)/2]
        or both lie outside that interval; otherwise 2.

Proof. For interior parameters first consider union of leading reversal blocks of lengths a and b. Its two-step translation on common prefix [1,b] is +Delta, so no cycle can be confined there. On Delta exit positions [b+1,a], contract prefix paths. Starting at exit b+j, longer reversal sends it to Delta+1-j. Alternating shorter and longer reversals increases this by Delta until reaching an exit again (or a fixed endpoint). Resulting reflection on exit labels j=1,...,Delta is j'=1-b-j mod Delta. Each paired exit is realized by a path; unique unpaired exit attaches to the fixed point of the odd block. This follows also from translation: any paired exit must have stated residue, while exactly one fixed endpoint and no cycles. Same argument when longer block is odd rather than shorter. Reverse order of n positions and apply at other end, where shorter length R=n-a-2 and longer R+Delta. Contracting both tails leaves Delta+2 positions indexed 0,...,Delta+1 (interval [b+1,a+2]). Resulting edges:

    left reflection  i -> -b-1-i mod Delta on [0,Delta-1];
    right reflection i -> R-1-i mod Delta on [0,Delta-1], offset by 2;
    end edges {0,1} and {Delta,Delta+1}.

Fixed reflection positions are endpoints. Two contractions use disjoint tails; exit intervals may overlap but contribute different matching colors, so all connectivity retained. For B=-1, insert dummy position 0 adjacent to position 1 (original singleton endpoint). Leading reflection on [0,A] has fixed dummy 0 and reverses [1,A], exactly formula for b=-1. Right contraction unchanged. For B=n-1 reverse order to this case (or insert dummy position n+1 at right); same reduced formula follows, with right offset containing fixed dummy. Inserted pendant vertex does not affect component counts. Delta=1 gives connected three-position path.

For Delta>=3 temporarily identify positions 0 and Delta, and 1 and Delta+1, and omit two end edges. This gives on Z/Delta cyclic reflections alpha-i and beta-i, where beta=R+3 mod Delta = n-b+1 mod Delta. Difference beta-alpha is delta=n+2. Before splitting these two residues graph has (D+1)/2 components: translations by delta give classes modulo D, and reflection pairs classes i and alpha-i, with one invariant class forming path component. All others cycles (parallel edges allowed). Reduced graph obtained by splitting each of residues 0,1 into left and right copies and replacing connectors L0-R0 and L1-R1 with L0-L1 and R0-R1. A fixed endpoint represented by zero-length stub on missing-edge side. Surgery preserves all other paths and edges.

If D>1, residues 0,1 lie in distinct components unless alpha=1 mod D. When distinct, switch merges two components, count decreases by one. When alpha=1, both lie in same cycle but different residue classes. Each edge of that cycle switches two classes, so their two split connectors traversed in opposite orientations along cycle. Same-side reconnection divides it into two cycles, increasing count by one. If D=1, original single path from left fixed point z=alpha/2 lists z,z+delta,z-delta,z+2delta,z-2delta,... . Split connectors alternate orientations; vertex i has one orientation for (i-z)delta^(-1) in positive half [1,(Delta-1)/2] and other outside it. Reconnecting two cut connectors by same-side edges keeps path connected iff their orientations agree (otherwise closes intervening segment into cycle). This proves final test including cases where one split vertex is an endpoint. QED.

## 3. First successful shift, with no search

In applications below alpha=-2t, so z=-t. For modulus q=Delta odd and delta=m+1, D=1 test compares t*u and (t+1)*u modulo q against positive half [1,(q-1)/2], where u=delta^(-1) mod q. Define F(q,delta) as first nonnegative t that gives connected template. For q=1 or gcd(q,delta)=3, F=0; for gcd>3, F=infinity. For gcd=1 and q>=3 put k=(q-1)/2. If u>k, F=0. Otherwise let w=q-2u, l0=ceil(u/w), l1=ceil((k+1)/w). Then

    F=2*l0-1 if l0=l1, and F=2*l0 otherwise.

Indeed even and odd multiples of u are -lw and u-lw modulo q. Their half-memberships alternate until either odd multiple becomes nonpositive at l0 or even multiple becomes positive at l1. Since l0<=l1, first same-half pair occurs as displayed (at preceding even step if odd flips first, preceding odd step if both thresholds coincide). Until threshold no wrap beyond indicated intervals; at it, lw<=u+w-1<q. This proves formula.

## 4. Classification of all near-full index-three factors

Affine reflection v->a/2-v swaps endpoints and changes h to 3-h mod m; also sends central hole -t to -(k-t). Need only h0=min(h,m+3-h) for h>=4. Write delta=m+1.

For even h>=4 let a=h-1, b=m+2-h (a+b=delta). Before wrap, H=h+2t>=2 and t=0..(b-3)/2, giving Delta=a and alpha=-2t. At wrap boundary H=1 isolated triangle. After wrap apply reflection to exchange a,b and test t'=0..(a-3)/2. Both gcds equal gcd(a,b)=D. For D>3 no connected factor exists. For D=3 choose t=0. For D=1 let u=b^(-1) mod a, v=a^(-1) mod b. Both a,b>=3 and bu+av=ab+1 (by modular congruences and 0<bu+av<2ab). Hence either u>a/2 or v>b/2, so t=0 in one reflected parameter succeeds.

For odd h>=5 with h<=(m+3)/2 put a=h-2<=b=m+1-h, delta=a+b+2. Before wrap including boundary H=0 (special top formula), modulus a and t=0..(b-1)/2. After wrap reflection swaps a,b and uses t'=0..(a-1)/2. In both tests alpha=-2t or -2t'. First gcd D1=gcd(delta,a); second D2=gcd(delta,h). Gcd3 works at t=0, gcd>3 can never work. For D1=1 first interval always suffices: writing k=(a-1)/2, if inverse u>k choose zero; if u<=k-1 then w>=3 and F<=2 ceil((k-1)/3)<=k<=(b-1)/2. If u=k then delta=-2 mod a, so b+4 multiple of a. Since b>=a and b,a odd, b>=3a-4>=2a-1; hence F=a-1<=(b-1)/2.

Remains D2=1 when D1>3. Second modulus b has inverse v=h^(-1) mod b. If v>b/2 succeeds at zero. Otherwise write hv=1+ell*b, with j=h-2ell positive odd, so w=b-2v=(j*b-2)/h. If j=1 then b=2 mod h, equivalently m=1 mod h. Conversely this congruence with b>=h-2 and b odd gives b>=h+2 and inverse v=(1+((h-1)/2)b)/h <=(b-1)/2, so j=1. Here l0=ceil(v/w)=(h+1)/2 and F>=h>(h-3)/2; no shift in second interval succeeds.

For j>=3, l0=ceil(ell/j+h/[j(jb-2)]) <= ceil((h-3)/6+1/3), inner inequality strict, since b>=h-2 and h>=5. For h>=11 this gives F<=2 ceil(((h-3)/2+1)/3)<=(h-3)/2. For h=7, j>=3 gives l0<=1 and F<=2. For h=9, j=3 impossible (j*b=2 mod h implies gcd(j,h)=1); j>=5 gives l0<=1. For h=5 no remaining D1>3 case since a=3. Thus exactly the claimed odd criterion holds. These are all t choices and both endpoint reflections. This completes analytic classification, including explicit failure within near-full family only. For m+1 with odd part at most 3, all gcds here at most 3, first test always succeeds; trivial h<=3 already known. QED.

## 5. Lift to all d=3 mod 4

For general d=2r+1 transport same n=m-1 cut endpoints through first r-1 opposite pairs using uniform-color deletion as in earlier theorems. With C color-1 pairs this gives common shift C of residue set and cyclic arm-index shift s=r-1-2C. Hole becomes x+C. Finish last pair by mixed near-full deletion from Section 1. Its top interval partition has H=(h-2x-2C) mod m; induced matching pulled back by cyclic index shift s. This is exact component template for arbitrary d,C,t (H=1 still isolated triangle). When d=4k+3 choose C=k and s=0. Whole factor same components as d=3 construction with carry h_eff=h-2k mod m. Any successful nontrivial d=3 test lifts; affine endpoint reflection changes h_eff to 3-h_eff since d-4k=3. For h_eff=0,1,2,3 the near-full family itself has connected witness (at h_eff=0 use t=(m-1)/2; at h_eff=1 use t=1; reflect for 2,3), by formula: h_eff=0,t=(m-1)/2 gives H=m-1,A=m-3,B=m-2,Delta=1; h_eff=1,t=1 gives H=3,A=0,B=1,Delta=1 (m=3 instead H=0,A=0). This proves all-carry lift even for boundary cases. No assertion for d=1 mod 4 beyond exact shifted template.

## Replay and scope

[Direct graph and arithmetic replay](../sims/nearfull_agent37.py) checks actual group sums, degrees and components, separately contraction and number-theoretic classification. Reuses only elementary component counter from prior multiwinding checker. Results: 71,980 three-by-three reversal component comparisons, 12,050 direct index-three factors / 1,405,050 vertices, 8,565 balanced-pair higher-index factors, 18,232 first-success arithmetic checks, and 280,875 reflected nontrivial carry classes through odd m<=1501 (265,384 near-full certified), all PASS. All-order claims rely on analytic proof, not grid. New sufficient construction and exact classification of its own failures; unrestricted endpoint conjecture remains open.
