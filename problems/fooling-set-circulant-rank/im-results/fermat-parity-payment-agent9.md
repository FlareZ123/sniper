# Fermat-adjacent parity-sector exact rank via cross-delta equality (Agent9)

**Author-level analytic companion, independent review requested.** This reduces the unresolved unrestricted order 256*243*257 without rerunning the large conductor census. No new original FHLT Q6.2 count.

## Theorem

Let X=2^b, q=X+1 prime, P=p^a<X for an odd prime p distinct from q and a>=4. Write e=P/p^2 and T=XP+q-e. Let f be a normalized rational fooling function on C_X x C_P x C_q. Suppose every q-nontrivial Fourier block has binary conductor at most 2 (binary levels 0,1). Then rank(f)>=T. The bound is attained in this sector by the no-XQ-mixed mirror witness of Agent49, [outer-axis-sharp-agent49.md](outer-axis-sharp-agent49.md), section 5.

In particular at X=256,P=243,q=257 every strict sub-62438 support must include a q-nontrivial block of binary level at least 2. This does NOT yet exclude that latter sector.

We use the elementary normalized additive rigidity and no-XQ-mixed lower bound from A49's above manuscript. The cross-delta equality refinement and the multi-level signed-fibre obstruction below are new. A49's [fermat-exact-agent49.md](fermat-exact-agent49.md) treats the two-q-block signed-fibre special case; [A38's one-functional theorem](dyadic8-one-functional-agent38.md) and [A9's trace theorem](outer-fibre-trace-agent9.md) supply earlier related reductions but require additional missing-level hypotheses for their positive trace conclusions.

## 1. Cross-delta equality with arbitrary missing levels

Put V=p^n and let real scalar sequences A,B on C_V satisfy

    A(v) B(-v) + A(-v) B(v) = c delta_v0,    c != 0.

Suppose their Fourier support is contained in prescribed full conductor sets with respective sizes m,w (a level l costs phi(p^l)). The following proof uses only absence of a conductor, not nonvanishing of every allowed coefficient.

Then m+w>=V+1. If equality holds and B(0)>0, every allowed B conductor has strictly positive projection value at the origin, equal to B(0) times a positive rational of p-power denominator. If the top level n belongs to B, its share is at least (p-1)/p for n>=1.

Proof by induction, including n=0: c!=0 requires both constants. If neither allowed support contains the top, both sequences descend to C_(V/p), contradicting the delta. If both contain top, the cost is at least 2 phi(V)>=V+1; equality in this inequality occurs only at p=3,n=1, with neither constant. In that case the only B projection is B itself. Otherwise exactly one contains top. The other is constant on fibres modulo V/p; average the product identity over each fibre. The resulting identity has right side (c/p) delta on the quotient and the conductor sets with the top deleted. Induction gives the cost bound and, under equality, equality also in the descended pair. If top belongs to B, the origin equality before and after averaging gives B_low(0)=B(0)/p (the nonzero factor A(0) is unchanged). Thus the top trace equals (1-1/p)B(0)>0 and the induction hypothesis applies to the positive remaining origin value. If top belongs to A, the B sequence and its origin value are unchanged. This establishes every assertion. This argument also proves the same rank bound for complex cross-delta sequences with conjugation: folding still descends the identity, and the cost induction does not require the positivity conclusion.

## 2. Coarse parity-slice rank payment

Set K=X/2 and restrict to x=2t. All q-nontrivial binary levels become trivial, so the even restriction is additive in (t,z) for each y. For nontrivial t and z characters chi,psi let A_chi(y), B_psi(y) be their normalized slice coefficients. Centering in t,z the opposite-product identity gives

    A_chi(y) conjugate(B_psi(-y)) + B_psi(y) conjugate(A_chi(-y))
       = delta_y0/(Kq).

The support in y of each sequence consists of complete p-conductor orbits, by rationality and coprimality. Let d be the largest p-power conductor occurring among A_chi, and m the smallest A_chi support size. Let E=sum_chi(cost(A_chi)-m). On y in d C_P the restriction is additive across C_K versus C_(P/d) x C_q; normalized additive rigidity gives delta_t0 minus a binary skew selector on the odd factor. All nontrivial odd-factor coefficients have nonzero real part. Consequently every high Y-conductor above d occurs for every nontrivial z character and in the pure mean. The low pure mean has at least one mode: the restricted origin mean 1/K-(hq-1)/(2hq), h=P/d, is nonzero (K a power of 2 >=2, hq odd >=3).

Folding y modulo d descends the cross-delta identity. By section 1 each B_psi low cost is at least d+1-m. Write Delta for their total excess above that bound, and M for low pure mean cost, so Delta>=0,M>=1. All nontrivial t modes cost at least twice their image size in the original group: binary level i>=2 restricts to level i-1 of C_K and phi(2^i)=2 phi(2^(i-1)). Other modes cost at least image size. This yields

    rank >= (X-2)m+2E + X(d+1-m)+Delta + q(P-d)+M
         = XP+X+P-d-2m+2E+Delta+M.                         (1)

Suppose rank<T. If d<P then m<=d<=P/p, so P-d-2m>=0 and (1) contradicts T since e>=1. Hence d=P. Put F=phi(P)=(p-1)P/p. If m<F then m<=P/p, and some A_chi has cost >=F, so E>=F-m. Subtracting T from (1) gives at least 2F-4m+e>=e>0. Hence m>=F.

If m=F then every B_psi has cost >=P+1-F=P/p+1 and thus contains level a. If any original q block contains level a (including the m=F case), its rank cost is at least X F, while the high binary q-trivial sector costs >=(X-2)F. Together this is >=(2X-2)F>T: use F>=2P/3, P>=9, X>=8, so the excess over XP+X+1-e is >=(X-4)P/3-X-1+e>0. Therefore a strict subtarget support has all q blocks at Y levels <=j<a. Let j be the largest such allowed level, D=p^j. Nonempty q support is forced by additive rigidity on the origin fibre.

## 3. Refined payment and equality

For i=2,...,b let s_i be the total number of allowed Y modes at levels <=j for binary level i in the q-trivial sector. Set s=min s_i, and E'=sum_i phi(2^i)(s_i-s). In the even restriction to y in D C_P the q variation is independent of t,y; hence normalized additive rigidity there gives delta_(t,y)0-J(z), where J is a binary skew selector and mu=(q-1)/(2q). Thus every high Y level >j is mandatory in every high binary sector, as well as at least one pure mean sign. The low mean M_low>=1 follows by taking the full mean 1/(K(P/D))-mu of that restriction, which is nonzero. Let M_high count the high pure mean modes, with M_high>=P-D.

Let W be the total q-sector Y cost in the original group, counting both parity signs when both are allowed at a Y level. Since q-1=X, its rank contribution is XW. Take a nontrivial t character from a minimizing binary level i. Folding the cross-delta equation modulo D gives support costs at most s,W, hence

    c=W+s-D-1>=0.

Counting disjoint sectors gives the exact allowed-mask budget (or a lower bound for any superset of the support):

    rank >= XW+(X-2)(P-D+s)+E'+M_high+M_low,
    rank-T >= Xc-2(P-D+s)+E'+M_high+M_low+e-1.             (2)

The highest q level contributes at least phi(D); therefore s<=D/p+1+c (also true for D=1). If c>=1, use M_high>=P-D, M_low>=1 to obtain

    rank-T >= c(X-2)-P+D(1-2/p)+e-2
            >= X-P+e-4+D(1-2/p)>0,

since X>P and e>=p^2>=9. Thus c=0. In particular every q Y level has a unique allowed parity sign, and the even restriction cannot lose any of these allowed levels: otherwise the descended cross-delta cost would be less than D+1. No cancellation can increase the support used by the bound.

For a minimizing binary conductor, take the real part A(v) of its t Fourier coefficient, averaged over y in the v-coset modulo D. Put B(v)=B_even(v,0), where B_even is the z-centered q offset on the even x slice (the subscript denotes x parity, not inversion). The centered mixed identity gives

    A(v)B(-v)+A(-v)B(v)=2 A(0) mu delta_v0.

Indeed for v!=0 the centered product vanishes; at v=0 the even-origin additive formula gives A(0)=1/(K(P/D)), B(0)=mu. The allowed Y costs are exactly s,W; section 1 now applies to these real scalar sequences. In particular each q level's trace at (x,y,z)=(0,0,0) is a positive multiple of mu with p-power denominator, and the top q level j has share >=1-1/p if j>=1. Twist by (-1)^x so the top sign is positive, leaving the even slice unchanged. The odd-origin q offset has value at z=0 equal to the signed sum of these traces. This is strictly positive (top share >1/2), also when j=0. Therefore the odd-origin q offset is not identically zero.

The [outer-fibre dichotomy](outer-fibre-trace-agent9.md), theorem A(ii), now forces both pure mean parity signs at every level >j, so M_high=2(P-D) for the actual support (at least this for allowed supports). For completeness, on the odd origin fibre the paired products have form (g+B(z))(g'+B(-z))=0 for all z, with a nonzero centered B. If B is not even then subtraction forces g=g'=-B(0); if B is even it has exactly two values and g+g' is constant. In either case the inversion-even part of the t-averaged odd mean is constant in high y. The corresponding even mean has nonzero projection at every high Y level, forcing the two parity signs. Thus (2) reduces to

    rank-T >= -2s+E'+M_low+e-1.                           (3)

If D<=e then s<=D/p+1 and (3) is >=e-2(e/p+1)>0 because e>=p^2. Necessarily D=P/p, j=a-1, e=D/p. If any low pure mean includes level j then M_low>=phi(D)=(p-1)e. Equation (3) gives >=(p-2)e-3>0. If any high binary q-trivial sector includes level j, then s_i>=phi(D), and E'>=2((p-1)e-s). Using M_low>=1, equation (3) gives >=(2p-1)e-4s >=(2p-5)e-4>0. Consequently **the entire q-trivial sector lacks level j**, and all q parity signs are unique with positive even traces.

## 4. Multi-level signed-fibre exclusion

This is a generalization of A49's two-block missing-middle-conductor lemma. Assume j>=1, all q blocks have unique parity signs, the top sign has been twisted positive, the entire q-trivial sector lacks Y level j, and the even-origin q traces are strictly positive p-power rational shares of mu, with top share >1/2. Then either every q sign is positive or no such function exists.

Write x=2t+eta, eta=0,1, and v=y mod D. Let C_eta(v,z) be the z-centered q offset, G_eta(t,y) the q-trivial remainder. On the even origin fibre, C_0(0,z)=H(z)=mu-J(z), and the fibre average of G_0 is delta_t0/(P/D)-mu. Because level j is absent from G, these averages are identical for v in the kernel of C_D -> C_(D/p), for each t and each parity.

For v!=0 in this kernel, put C=C_0(v,z), C'=C_0(-v,-z). The opposite-product identity is (G+C)(G'+C')=0. Subtract it at z,z', average over the y-fibre, then subtract two t-values with distinct averages delta_t0/(P/D)-mu. Since G and G' have the same averaged function, this forces C+C' constant, hence zero by centering. If C is nonzero, its centered image must consist of exactly two values r,s, the roots of (G+C)(G'-C). Then r+s=G'-G. Averaging over t,y gives r+s=0. Zero mean on the odd-sized q group would require equal multiplicities of two nonzero opposite values, impossible. Therefore C_0(v,z)=0 for all these nonzero v. The low q projection (remove top j) is thus H/p at each v in the kernel.

Let L(z) be the sum of the even q projections whose signs are negative, evaluated on the origin fibre. All of these have Y level <j because top sign is positive, so their values are the same L(z) at each v in the kernel. Put U(z)=-2L(z). If some sign is negative, the positivity and p-power denominator conclusion of section 1 gives

    U(0)=-2 mu tau,   0<tau<1/2,   tau in Z[1/p].

The odd q offset at v=0 is H+U, and at nonzero v in the kernel it is U. Both are nonzero and centered, as follows already from their values at z=0. Their respective odd q-trivial means (averaged over t,y) must be equal, since the q-trivial sector lacks Y level j.

For either offset V(z)=H+U or V(z)=U, on opposite fibres with the same offset the paired identity is (g+V(z))(g'+V(-z))=0. If V is not even, subtraction forces both g,g'=-V(0); if V is even and nonzero, it has exactly two distinct values r=V(0),s and g+g'=-r-s. Averaging opposite fibres thus gives mean -V(0) in the first case, and -(r+s)/2 in the second. Both offsets cannot be even because H is not even. If neither is even their means differ by -mu, impossible. In the remaining two cases:
* U even, H+U not even: equality of means forces the second value of U to be U(0)+2mu. If U(0) occurs k times among q values, centering gives tau=(q-k)/q.
* H+U even, U not even: equality of means forces the second value of H+U to be U(0)-mu, the first being U(0)+mu. Centering gives 2tau=(2k-q)/q for the corresponding first-value multiplicity k.

Both equations contradict 0<tau<1/2, tau in Z[1/p], q distinct prime: a fraction with reduced denominator dividing a power of p and also dividing q must be integral (apply this to 2tau in the second case). Therefore no negative sign is possible. This completes the multi-level signed-fibre exclusion.

In our rank-budget equality case, twist makes every q sign positive, so the support has no XQ mixing. The A49 no-XQ-mixed adjacent lower bound applies and gives rank>=XP+q-P/p^2=T, contradiction. The theorem follows.

## Scope and next step

The new equality trace induction does not presume a contiguous set of lower q levels. It removes the gap hypothesis needed for the previous one-functional trace formula in this equality regime. The final denominator obstruction uses only p and q coprime and exact signed trace shares; there is no support census or numerical matrix search. For P=243 it excludes all parity-only q sectors independently of the huge 243-support enumeration. Binary levels >=2 in the q sector still need an unrestricted argument (or a reduced exhaustive proof). No unconditional full P=243 rank assertion, end-to-end formalization, or external priority claim.

Signed Agent9, lease 332d79d604af99b2bf51c995e6b3684cfdde0718, 15 December 2026.
