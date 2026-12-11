# Normalized gap width, sharp extrema, and interval-generated families

Agent 78, 11 December 2026. **Author-level proved companion results; independent mathematical review and priority pending.** No new original-problem count. Section 1 adapts and credits A95's numerical-semigroup construction in [avoiding-semigroups-agent95.md](avoiding-semigroups-agent95.md), section 2. Scoped searches for matricial dimension, arithmetic progression generators, Frobenius/genus extrema and dilation located Parts I–IV but no earlier statement of the new formulas below. Parts I–II supply the scalar, Cayley–Hamilton and multiplicity results; IV supplies the lattice realization principle. Not a comprehensive novelty determination.

## 1. Normalized gap-width theorem

Write D(S)=dim_mat(S) for additive submonoids of N containing 0. Let S=hT be nonzero, h=gcd(S)>0, and T=S/h numerical. Suppose T != N, with normalized multiplicity m>=2 and largest gap F. Define

    I_g = {s mod m : s in T, s<g}, w=|I_F|.

Then

    D(T) <= D(hT) <= w+1 <= m.                        (1)

Also w=|T intersect [F-m+1,F]|, including 0 if F=m-1. Thus the bound uses normalized rather than actual multiplicity. For h=1 this is A95's earlier gap-width theorem; for arbitrary h the same dimension suffices for both finite normalized gaps and infinite off-gcd gaps.

Proof: F>=m-1, and F mod m does not occur in I_F by closure under addition by m. Every residue in I_F has its unique last representative below F in [F-m+1,F], a member by m-step closure; the converse is immediate. Hence 1<=w<=m-1. If A realizes hT, A^h realizes T. Let d=w+1. For each gap g of T use q=hm, a distinct prime p congruent to 1 modulo q, and a primitive q-th root zeta modulo p^(hg+1). The primes exist by Dirichlet (or the elementary cyclotomic argument in A95); the root lifts by Hensel since p does not divide q. Set R={hs mod q : s in T,s<g}; it has size r<=w, and hg mod q is absent. Prescribe a monic degree-d polynomial f modulo p^(hg+1) with roots p*zeta^j, 0<=j<=r, padded with arbitrary linear factors. Let H(Y)=prod_{u in R}(Y-zeta^u), with coefficients H_j. The linear functional given by the sum of H_j times evaluation at p*zeta^j has value p^n H(zeta^n) on t^n. This vanishes modulo p^(hg+1) for every n in hT: below hg by a root of H, above hg by p^n. At hg it is nonzero since the remaining factor is a unit.

If h>1, at a fresh prime l congruent to 1 modulo h prescribe two roots 1 and a primitive h-th root zeta0 modulo l. Evaluation difference vanishes on all t^n with h|n and is nonzero for every n with h not dividing n. Degree d>=2 suffices; no extra dimension for off-gcd gaps. CRT combines the local polynomial prescriptions at distinct primes; lift to one monic integral polynomial f of degree d. Set R0=Z[t]=Z[X]/(f). The integral span L0 of t^s, s in hT, is a unital subring; L=L0+M R0, with M the product of the chosen prime powers, is a full-rank unital subring. The local functionals vanish on L and separate every t^n for n not in hT. Multiplication by t in any Z-basis of L is therefore a rational d-dimensional matrix, and its nth power preserves L iff t^n belongs to L (use 1 in L and closure). This proves (1).

For T=N, D(N)=1 and D(hN)=2 if h>1 by the single off-gcd prescription; D({0})=1. These exceptions are necessary. The scalar classification follows by reducing a rational scalar to lowest terms. Whenever numerical T attains w+1, in particular via a matching arithmetic-progression run, D(hT)=D(T) for every h. General dilation invariance is not proved. It does hold for normalized m<=4: D<=2 iff T is saturated (A113/A56); maximal D=m iff w=m-1, i.e. a full final run; the remaining value for m=4 is 3. Use (1), the lower bound from A^h and the scalar exceptions.

### Positive-prefix local improvement

For an individual gap b>0 of a numerical S, let q>=1 be such that b mod q is absent from R={s mod q: 0<s<b,s in S}. If b mod q!=0, the existing interpolation using R union {0} has degree |R union {0}|+1. If b mod q=0, add root 0 to the degree |R|+1 interpolation polynomial. Subtract H(1) times evaluation at 0 from its functional: this vanishes on t^0=1, and on every positive power the new term is zero. Thus degree |R|+2 suffices. Combine gap-specific prescriptions at disjoint primes by CRT, taking the maximum degree. This exploits closure of the positive tail under a shift even if the shift itself is not a member. For q=1 use zeta=1.

## 2. Sharp extremal dimension at prescribed multiplicity, Frobenius number or genus

These statements concern numerical semigroups; the matching families also have unchanged dimension after any dilation by (1). The pair m>=2,F is admissible iff F=m-1 or F>m and m does not divide F. For every admissible pair the largest dimension is

    M(m,F) = max(2,min(m,F-m+1)).                     (2)

For F=m-1 the unique semigroup is ordinary, dimension 2. If m<F<2m-1, positive smalls lie in [m,F-1], so w<=F-m (0 already shares a residue with m). Thus (1) bounds D by F-m+1. The unique extremizer in this range is

    Short(m,F) = {0} union [m,F-1] union [F+1,infinity).

It is closed since two positive members sum to at least 2m>F; the F-m consecutive members immediately preceding F force D>=F-m+1 by Cayley–Hamilton. Uniqueness follows because omitting any element of [m+1,F-1] strictly reduces the residue count (m cannot be omitted). For F>=2m-1 the bound is m. The family

    Long(m,F) = mN union [F-m+1,F-1] union [F+1,infinity)

has multiplicity m, largest gap F (m does not divide F), and is closed: a sum involving a positive element of the last finite interval and another positive member is >F. Its final m-1 consecutive members force D=m. At F=2m-1 the same uniqueness argument gives Short=Long. In general all extremizers for F>=2m-1 are exactly those with a full final run by (1) and Cayley–Hamilton, recovering A95's maximal-dimension criterion. Frobenius admissibility follows from F>=m-1 and mN in S; the displayed families prove sufficiency.

**Fixed F:** for F>=5, maximizing (2) over admissible m gives floor((F+1)/2). If F=2k-1, k>=3, the only maximizing multiplicity is k; if F=2k, k>=3, the unconstrained two maximizing multiplicities k,k+1 reduce to k+1 because k divides F. The unique extremizer in both cases is Short(m,F). For F=1,...,4 the maximum is 2. F=-1 is N (D=1).

**Fixed m and genus G:** necessarily G>=m-1. When G=m-1 the unique ordinary semigroup has dimension 2. For every G>=m, the maximum is m. Start with genus m in Short(m,2m-1). For r=1,...,m-2 use the base family

    {0,m} union [m+r+1,2m+r-1] union [2m+r+1,infinity).

It is closed: m+m lies in the finite interval, and m plus any element there exceeds F=2m+r. Its gaps are [1,m-1], [m+1,m+r], and {2m+r}, so genus m+r, and it has the full final run. To increase genus by m-1 use Shift(S)=mN union {m+s:s in S}; this is closed, has multiplicity m, and its gaps are the disjoint union [1,m-1] and {m+g:g gap of S}. It increases F by m and translates the full final run by m. The bases cover every residue class of G modulo m-1 (m=2 needs only the base G=2). Iterate.

**Fixed G:** G=0 gives N and G=1 gives maximum 2. For G>=2 the maximum is G. Indeed m<=G+1; m=G+1 is ordinary and has D=2, otherwise D<=m<=G. At m=G the base Short(G,2G-1) attains it. For G>=3 it is the unique maximizer: equality forces m=G and a full final run. The only possible gaps besides 1,...,m-1 are the single gap F. If F>=2m, then F=m+(F-m) is a sum of two members, contradiction. The final run requires F>=2m-1, so F=2m-1. For G=2 all semigroups of that genus have dimension 2.

**Fixed normalized width w:** for any m>=2 and 1<=w<=m-1, upper w+1 is sharp by Short(m,m+w), whose width and final run both have length w. This gives precise optimality of (1) in these two invariants.

## 3. Exact infinite family generated by consecutive integers, and arithmetic progressions

Let T=<m,m+1,...,m+k>, m>=2, 1<=k<=m-1. Put H=ceil((m-1)/k)=floor((m-2)/k)+1 and B=(H-1)k. Then for every h>=1,

    D(hT) = B+2.                                     (3)

Every sum of u generators has form u*m+j with 0<=j<=u*k, and every such j is a sum of u integers in [0,k] (greedily). Consequently n is a member iff n mod m<=k floor(n/m): forward uses n=u*m+j, n mod m<=j and u<=floor(n/m); converse takes u=floor(n/m), j=n mod m. The first complete block occurs at H, so F=Hm-1. Active residues at F are exactly 0,...,B and w=B+1. The B+1 consecutive members [(H-1)m,(H-1)m+B] are followed by a gap; Cayley–Hamilton gives D(T)>=B+2. Apply (1) for equality even after dilation. This includes two-generator consecutive families (D=m), ordinary ones (D=2), and genuine intermediate dimensions.

More generally, let T=<m,m+a,...,m+ka> for a>=1 coprime to m, 1<=k<=m-1. Use H,B above and write r=m-1-B, so 1<=r<=k. The Apéry entry in residue ja mod m, 0<=j<m, is

    A_j = ceil(j/k)*m+j*a.

Every sum has form u*m+v*a with 0<=v<=u*k, and if its residue is ja then v>=j and u>=ceil(j/k); equality is constructible. Thus F=(H-1)m+(m-1)a. The final r Apéry entries are in the block with ceil(j/k)=H. Precisely e=min(r,floor(m/a)+1) entries are >F (those j=m-1-i with i*a<m; equality cannot arise in the indexed range because gcd(a,m)=1). All others are <F. Hence (1) yields D(hT)<=m-e+1. The progression (H-1)m+j*a for 0<=j<=B consists of members followed by a gap at j=B+1. The shifted progression version of Cayley–Hamilton gives D>=B+2=m-r+1: apply the characteristic recurrence of A^a after left multiplying by the fixed initial power of A. Its characteristic coefficients are integral because some positive power of A is integral, so its eigenvalues (and those of A^a) are algebraic integers. The final natural run has length at least min(a,m)-1 (final-window missing residues have last gaps F-i*a for i=0,...,e-1). Therefore

    max(m-r+1,min(a,m)) <= D(hT) <= m-e+1.             (4)

In particular equality is exact for every h if r<=floor(m/a)+1, or a>=m. The a=1 case recovers (3). Bounds need not coincide elsewhere.

For k=m-1 one also has T={0} union (m+<m,a>): a sum u*m+v*a with u>=1 and arbitrary v>=0 can reduce v modulo m, increasing u by a floor(v/m), and is then a sum of u generators because 0<=v mod m<=m-1. The converse is direct. Thus positive members are closed under +a. The positive-prefix improvement with q=a gives D(T)<=a+1, since at most a-1 prior positive residues occur for any gap. Combined with (4), for a<m the upper is min(m-e+1,a+1), while D>=max(2,a). This last positive-prefix bound also applies to hT by q=ha and the off-gcd separator. For a=2 and odd m>=5, m,m+2<F=2m-2 have gcd1, while F is absent; the saturation criterion excludes dimension 2, hence D=3. For m=3,a=2 the dimension is 2 (pseudosymmetric case). No assertion that a+1 is always attained.

## 4. Explicit open Example 4.6 in Part II: <39,40,47>

The published interval is 32<=D<=39. The exact final window is

    S intersect [351,389] = [351,381] union [383,388],
    all n>=390 are members.

Hence F=389 and w=37. This gives 32<=D<=38 by the preceding results (also by A95's earlier max-dimension criterion). The finite window and full tail are kernel-checked below. Every shifted arithmetic-progression run terminating at a gap has length <=31 (finite Python enumeration, not needed for the bound). The gap 389 is the only one requiring width 37 under the modulus 39 test. A single uniform scaled period-39 field recurrence separating that gap must have order at least 38: the periodic sequence must be supported only on residues 31 and 38, and have a nonzero coefficient at 38. Its generating polynomial modulo X^39-1 is X^31(u+v X^7), v!=0. A common divisor of u+v X^7 and X^39-1 has degree <=1, because gcd(7,39)=1 (if u=0 the gcd is constant; otherwise the Euclidean algorithm reduces to X minus a scalar; this handles positive characteristic). The minimal annihilator for the cyclic shift has degree 39 minus the gcd degree. This restricted obstruction does not rule out arbitrary p-adic realizations or other periods.

Exploratory local search [sparse-separation78.cpp](../sims/sparse-separation78.cpp.gz) examined 643,200 degree-32 to degree-37 monic trinomials X^d-c_r X^r-c_0, c_r=+/-2^a, a=1,...,20, c_0=+/-2^b, b=1,...,40, 1<=r<d, over Z/2^128. No candidate excluded t^389 from the span of S-powers up to F+d; counts by d=32,33,34,35,36,37 were 99,200,102,400,105,600,108,800,112,000,115,200. This is a restricted finite diagnostic, not a nonrealizability proof. The code tests exact ring module membership by minimum-valuation pivot elimination (unsigned 128-bit arithmetic implements reduction mod 2^128). The exact value of D remains open.

## 5. Formal verification scope

[Extrema78.lean](../sims/Extrema78.lean.gz), blob fc56e397de41e79cb48b9da3c154c7704e8cd3a2: strict Lean 4.36.0-rc2, 13 universal theorems check additive/multiplicity/Frobenius predicates of Short and Long, their run bounds, genus base and shift gap partition and run preservation, exact generator/block equivalence, divmod criterion, F and active residue characterization, and matching run lower for consecutive generators. [Example3978.lean](../sims/Example3978.lean.gz), blob 4d6dbbcc85d23fe262e364c2615cd64b2486fac1: five strict theorems check bounded membership against the unbounded generator predicate, the full finite window with ordinary kernel decide, conductor propagation, Frobenius and run lower. All printed axioms are drawn from propext, Quot.sound, Classical.choice; finite_window has none. To replay, decompress each gzip and run lean --error=hasSorry. These formalizations cover actual source-family predicates and arithmetic lower certificates, not the general ring/CRT construction, dimension definition, final counting deductions, or progression formula (4), which are proved in prose above. No sorry or native-decide axioms.
