# Unrestricted Fermat-adjacent rank theorem, without a support census (Agent9)

**Author-level analytic companion, 2026-12-15. Independent review requested.** This strengthens the exact P=243 certificate and resolves the full Fermat-adjacent range with a smaller repeated odd prime power. It is not a new original FHLT Q6.2 count.

## Theorem

Let X=2^b, q=X+1 prime, P=p^a<X for an odd prime p and a>=2. Then the minimum rational circulant fooling-set rank is

    R_Q(X P q) = X P + q - P/p^2.                    (T)

No assumption on the existence of further Fermat primes is made. The result includes every such repeated prime power at q=257 and q=65537, with no numerical support search and no restriction on the size of the binary exponent. For a=2 this is the usual two-block CRT rank; for a>=3 it is strictly smaller.

The upper bound is the mirror construction in [outer-axis-sharp-agent49.md](outer-axis-sharp-agent49.md), section 5 (a=2 uses CRT). The two inherited analytic inputs for the lower bound are that manuscript's no-XQ-mixed adjacent lower bound and the weighted no-YZ-mixed allocation theorem in [dyadic-cross-rank-agent49.md](dyadic-cross-rank-agent49.md), theorem and sections 1–3. We also use elementary normalized additive rigidity and prime-power cross-delta folding, as stated below. These are explicit proof dependencies; no previous finite classification or numerical census is an input.

This proof generalizes the two Agent9 manuscripts [fermat-parity-payment-agent9.md](fermat-parity-payment-agent9.md) and [fermat243-q-graph-agent9.md](fermat243-q-graph-agent9.md). The new part is a weighted incidence-graph inequality plus a complete extremal-structure and one-unit-slack analysis. The old 216-pattern certificate is unnecessary for (T).

## 1. Notation and preliminary lemmas

By rationality and coprimality, the Fourier support consists of full conductor blocks (i,l,k), with conductors 2^i,p^l,q^k (0<=i<=b,0<=l<=a,k=0,1). A block costs phi(2^i) phi(p^l) phi(q^k). The rank is their total cost. The normalized real fooling identity is f(g)f(-g)=delta_0(g).

Write e=P/p^2>=1, T=XP+q-e and delta=X-P. We have delta>=3. Indeed P is odd and P+1 cannot be a power of two: for even a, P+1=2 mod 8 and P>=9; for odd a>=3, (p^a+1)/(p+1) is an odd integer >1. Thus the positive odd difference X-P cannot be 1. Also X>=16.

**Additive rigidity.** If normalized fooling f is additive across two nontrivial axes, write it as u(x)+v(y)-1 with u(0)=v(0)=1. Choose a zero in every nonzero inverse pair of each axis. Products at a pair of selected zeros give u(-x)+v(-y)=1; the crossed products give u(-x)v(-y)=0. Thus one function is delta at zero and the other is 1-J, where J(0)=0, J(t)+J(-t)=1 for t!=0 and J is binary-valued. If one axis is even, it must be the delta axis, by its nonzero involution. Every nontrivial character of the delta or the negative selector has nonzero coefficient (the selector's nontrivial real Fourier coefficient is 1/(2 times its odd order)). The origin mean is nonzero for the even/odd coprime factors used here.

**Cross-delta folding.** Let A,B be scalar coefficient sequences on C_(r^n), with supports contained in unions of full r-conductor orbits of costs a0,b0. Suppose

    A(v) conjugate(B(-v)) + B(v) conjugate(A(-v)) = c0 delta_v0, c0!=0.

Then a0+b0>=r^n+1. If neither allowed support contains the top conductor, periodicity contradicts the delta. If exactly one contains top, average on the quotient modulo r^(n-1), leaving the other sequence unchanged and removing exactly phi(r^n) of allowed cost; the right hand side is scaled by 1/r. If both contain top, then for odd r their combined top cost is already >=r^n+1, and for r=2 two top-only supports (cost r^n) yield a periodic product because both sequences change sign at the half-period. The base n=0 needs both constants. This proves the bound even for allowed supports with cancelled coefficients.

We need these stronger conclusions for **real** A,B with B(0)>0. Normalize trace shares by B(0), using each conductor projection's value at zero as its trace.

(i) At equality a0+b0=r^n+1 every allowed B conductor has a strictly positive trace share in Z[1/r]. At a uniquely owned top, folding retains equality. If B owns top, then B_low(0)=B(0)/r, since the nonzero factor A(0) is unchanged and the origin delta is scaled by 1/r. Thus the top share is 1-1/r and the lower share is 1/r. If A owns top, B is unchanged. For odd r the only shared-top equality is r=3,n=1 with both supports top-only. For r=2, shared-top equality leaves exactly one additional singleton lower mode across both supports; if B is top-only its entire share is there, otherwise A is top-only and the self-opposite point forces B there to vanish, so B's top and lower shares are equal halves. Induction proves (i). In particular for odd r, when B has top its share is at least 1-1/r.

(ii) At one-unit slack a0+b0=r^n+2 and r>=5, no pair is possible: shared top costs >=r^n+3, and unique-top descent cannot reach n=0 with cost 3. For r=3, shared top is impossible above n=1, and at n=1 both sequences must contain level 1. Therefore B must contain level 1; after merging its levels 0 and 1 (if level 0 absent this changes nothing), all grouped B trace shares are strictly positive in Z[1/3]. This follows by the same unique-top descent above level 1.

(iii) At binary one-unit slack a0+b0=2^n+2, if B contains **both levels 0 and 1**, then the total trace share of B's higher levels i>=2 belongs to Z[1/2], and lies strictly between 0 and 1 if any higher level occurs. Indeed at uniquely owned top the above halving recurrence applies. At first shared top n>=2 the two top orbits leave cost exactly 2, both singleton lower modes of B, so A is top-only; the self-opposite point forces the top and combined lower shares of B to be equal halves. If descent reaches n=1, both sequences have both singleton modes, and we keep their combined B share. Thus the grouped low share and every removed high share are positive dyadic rationals, as is the high share at any shared n>=2. These possibilities exhaust the descent.

## 2. Eliminate a full Y conductor in the q-sector

Suppose rank<T. Let H=2^c and D=p^j be the largest binary and Y conductors in the q-nontrivial support. The q-sector is nonempty because f restricted to the q-axis is nonconstant. If j=0, the unweighted A49 no-YZ-mixed theorem gives rank>=XP+q-1>=T, so j>=1. Let W be the q-sector cost divided by q-1=X. Thus W<=P.

We first show D<P. If H=X and D=P, the top binary and top Y q blocks already cost W>=X/2+phi(P)>P if distinct, and W>=X phi(P)/2>P if the same. Hence H<X in that case.

For any H<X put K=X/H>=2 and restrict x to H C_X. Each y-slice is additive in (t,z), because q blocks become independent of t. For nontrivial t and z characters chi,psi the normalized slice coefficients A_chi(y), B_psi(y) satisfy the mixed cross-delta identity

    A_chi(y) conjugate(B_psi(-y)) + B_psi(y) conjugate(A_chi(-y))
       = delta_y0/(Kq).

This is the mixed Fourier coefficient of the opposite-product identity. Rationality and coprimality give full Y conductor orbits for the coefficient sequences. Let d be the greatest Y conductor in any A_chi, m=min_chi cost(A_chi), and E=sum_chi(cost(A_chi)-m). On y in d C_P the restriction is additive across C_K versus C_(P/d) x C_q, with delta on the even factor. Therefore every Y level above d occurs with every q character, including the pure mean. The low mean cost M>=1 follows from the nonzero origin average 1/K-(hq-1)/(2hq), h=P/d. Folding on C_d gives low B costs >=d+1-m, with total excess Delta>=0. Lifting nontrivial t modes multiplies cost by H; separately, an original q block at binary conductor H loses at least H/2-1 characters per supported Y,q character when H>=2 (if H=1 there is no collapsing surplus). For H>=2 this gives

    rank >= XP+X+P-d-Hm+H E+Delta+M+X(H/2-1).       (1)

The last term is disjoint from the nontrivial t sector. If H=1 the A49 no-XQ-mixed adjacent theorem already contradicts rank<T. For H>=2, if d<P, then m<=d<=P/p and (1) minus T is at least

    P-(H+1)P/p+X(H/2-1)+e
       >= (H-2)(X/2-P/3)+e > 0.

Thus d=P. Put F=phi(P)=(p-1)P/p. If m<F then m<=P/p and some A_chi has cost >=F, so E>=F-m. The gap in (1) is >=H(F-2m)+e+X(H/2-1)>0. Hence m>=F.

If D=P, W>=F+(H/2-1), while the nontrivial t sector alone costs >=(X-H)F. Hence rank>= (2X-H)F+X(H/2-1). Its gap over T is at least

    (X-2H)P/3+X(H/2-2)+e-1.

For H>=4 this is nonnegative since H<=X/2. For H=2 the expression is (X-4)P/3-X+e-1>0, using X>=16, P>=9. Thus D<P as claimed. In particular 1<=j<a, D<=P/p, e>=D/p.

## 3. The parity-only case, including a=2 and a=3

This is a small strengthening of the earlier parity manuscript, using the fact that a strict subtarget must genuinely use both parity signs after normalization.

Assume H=2. Define s_i to be the cost of q-trivial Y levels <=j in binary level i>=2; s=min s_i, E'=sum_i phi(2^i)(s_i-s). On the origin subgroup x=2t,y in D C_P the restriction is delta_(t,y)0-J(z). Every high Y level >j is mandatory in every high binary sector, as well as in at least one pure mean parity sign. Let M_high>=P-D be the total high pure mean cost, M_low>=1 the low pure mean cost. Folding cross-delta with a minimizing binary level gives s+W>=D+1. Write k=s+W-D-1>=0. The disjoint-sector count is

    rank-T >= X k - 2(P-D+s)+E'+M_high+M_low+e-1.   (2)

Since W>=phi(D), s<=D/p+1+k. If k>=1, (2) is at least

    (X-2)k-P+D(1-2/p)+e-2
       >= delta+e-4+D(1-2/p)>0.

Thus k=0. The Y union cost w is at most W, and folding gives s+w>=D+1; hence W=w and each occupied q Y level has a unique parity sign. The real scalar cross-delta pair obtained by taking the real part of a nontrivial t coefficient and evaluating the q-centered offset at z=0 has exact allowed cost D+1. Its origin A(0)=1/(K(P/D)), B(0)=mu=(q-1)/(2q)>0 from the additive origin subgroup; averaging the mixed identity gives the real cross-delta relation with nonzero delta. By lemma (i), its Y trace shares are positive in Z[1/p] and the top share is >=1-1/p. Twist by (-1)^x so the top sign is positive. If all signs are positive, there is no XQ mixing and the inherited adjacent lower bound applies. Otherwise some lower Y level has negative sign. In particular W>=phi(D)+1 and s<=D/p.

The odd origin offset at z=0 is strictly positive, since the top trace share exceeds 1/2. A nonzero q-centered offset B(z) on a self-opposite binary coset forces the inversion-even part of the corresponding high-Y mean to be constant. Indeed for any opposite pair there, the products are (g+B(z))(g'+B(-z))=0. If B is not even, subtraction at z and -z forces g=g'=-B(0). If B is even nonconstant, all its values must be the same two quadratic roots, so g+g' is constant. Averaging proves the assertion. The even origin high-Y mean has nonzero trace at every level >j, and the odd trace differs only by the parity sign of the allowed blocks. Thus both signs must occur at every high mean level, so M_high>=2(P-D). Equation (2) now gives

    rank-T >= -2s+E'+M_low+e-1.                     (3)

If D<=e, the gap is >=e-2D/p>0. Hence D=P/p and s<=e. If the low pure mean has level j, its cost is >=phi(D)=(p-1)e, and (3) is >=(p-2)e-1>=0. If a high binary q-trivial sector has level j, its excess costs >=2((p-1)e-s), and (3) is >=(2p-5)e>0. Consequently the entire q-trivial sector lacks Y level j.

The multi-level signed-fibre exclusion in section 4 of [fermat-parity-payment-agent9.md](fermat-parity-payment-agent9.md) has precisely these hypotheses, independent of a>=4. For completeness, here is the argument. Write v=y mod D and C_eta(v,z) for the centered q offset on parity eta. On the even origin fibre C_0(0,z)=H0(z)=mu-J(z). Absence of the top Y level from the remainder G makes its averages over fibres v in the kernel of C_D -> C_(D/p) all equal to the origin fibre average delta_t0/(P/D)-mu. For v!=0 in this kernel, subtract the opposite products at two z-values, average over the y-fibre, then subtract two t-values with distinct averages. This forces C_0(v,z)+C_0(-v,-z) to be constant, hence zero. If C_0(v,.) is nonzero, its values are two roots r,s of (G+C)(G'-C)=0, and their sum G'-G averages to zero. A centered nonzero two-valued function on the odd-sized q-axis cannot have opposite roots of equal multiplicity. Therefore C_0(v,z)=0 there.

Let L(z) sum the origin q projections having negative signs; their Y levels are lower than j, so they are constant over the above kernel. Put U(z)=-2L(z). The odd offsets are H0+U at v=0 and U elsewhere in the kernel. By positive p-adic trace shares, U(0)=-2mu*tau with tau in Z[1/p], 0<tau<1/2; both offsets are nonzero and centered. Their odd mean values must be identical by absence of level j. For any one offset V, that mean is -V(0) if V is not even, or -(r+s)/2 if V is even with its two values r=V(0),s. Both offsets cannot be even because H0 is not even. If neither is even the means differ by mu. If U is even and H0+U not, equality forces the second U value U(0)+2mu; centering on q values forces tau=(q-k)/q for an integer k. If H0+U is even and U not, its second value is U(0)-mu, and centering forces 2tau=(2k-q)/q. Both contradict the coprime denominators and 0<tau<1/2. This excludes mixed signs and completes the parity case for every a>=2.

## 4. General higher-binary budget and graph excess

Now H>=4. Let Q be the set of occupied pairs (i,l) with q nontrivial. Let w be the union cost of its Y levels, S the union cost of its binary levels. Thus

    W = sum_(i,l in Q) phi(2^i) phi(p^l).

Restrict y to D C_P. All q modes become independent of the new Y coordinate, so this is a no-YZ-mixed fooling function. Weight its nontrivial Y characters by D. The A49 weighted allocation theorem gives rank cost >=X(P-D+1)+q-1 since the effective odd Y size P-D+1 is less than q. Each original top Y q block with binary i>=2, or two top Y q blocks with i=0,1, supplies collapsing surplus >=2X(phi(D)-1)>=X(D-1), because D>=p>=3. Original high Y images lift the weighted cost and the q collapsing surplus is disjoint, even if some allowed coefficients cancel. Either configuration would give rank>=XP+q-1>=T. Thus the top Y q level j has exactly one block at binary level 0 or 1. Twist to level 0.

Write

    C = W-w,
    u = sum of phi(2^i) over occupied binary levels i>=2,
    k = number of occupied binary levels among 0,1 (k=1 or 2),
    S=u+k,
    ell=w-phi(D)>=1,
    s=D+1-w=D/p+1-ell,
    t=H+1-S.

Here ell>=1 because the highest binary q level c>=2 cannot occur at the unique low-binary top Y level j.

If H<X, restriction to x in H C_X and y in D C_P gives delta_(t0,y0)0-J(z). Thus every q-trivial block with i>c,l>j is mandatory. At each high binary level i>c, its low Y row cost r_i is >=s by cross-delta folding modulo D in the even x restriction. At each high Y level l>j, its low binary column cost t_l is >=t by cross-delta folding modulo H in the y restriction. These follow from the same mixed Fourier coefficient identity as in section 2; the q sector is periodic on the quotient and the other sequence is averaged to its low conductor support. Low-low q-trivial cost is >=1 by the nonzero mean of the origin subgroup. If H=X there are no high binary rows and the origin subgroup has two odd coprime axes, for which the additive rigidity mean is again nonzero (its vanishing would require one odd factor to divide twice the other). The column bound continues to apply. Hence in either case

    R0 = XW+(X-H)(P-D+s)+(P-D)t+1 <= rank,
    R0-T = X C-(S-1)(P-D)-H s+e.                  (4)

**Graph-excess inequalities.** For each occupied Y level l, let h_l be the sum of its high binary weights, k_l its number of low binary blocks. Its contribution to C is phi(p^l)(h_l+k_l-1). In row 0 containing high binary weights this is >=h_0-1; for any positive Y row containing high binary weights, phi(p^l)>=2 and h_l>=2 give contribution >=2(h_l-1)>=h_l. Rows containing only low weights contribute nonnegatively. Consequently

    C>=u-1,   C>=H/2-1,   d0:=S-1-C<=k<=2.

The second inequality also follows directly from the row containing binary conductor H. If the bipartite graph of occupied q blocks on binary/Y levels is connected, then C>=S-1. Indeed, letting n_l be its row degree and n_B the number of binary vertices, we have

    C >= sum_l (sum_(i in row l)(phi(2^i)-1)+n_l-1)
      >= (S-n_B)+(n_B-1)=S-1.

The last inequality uses connectedness: edges minus Y vertices is at least binary vertices minus one.

Rewriting (4),

    R0-T = delta C-d0 P+D(S-1-H/p)+H(ell-1)+e.     (5)

We have S>=H/2+1, D>=p, H<=2(C+1), ell>=1. In particular D(S-1-H/p)>=H(p/2-1)>=H/2. If d0<=0 then (5)>0. If H=X then for any d0<=2 it is at least delta(X/2-1)-2P+X/2+e >= delta+e>0, using delta>=3. Hence H<X, and only d0=1,2 remain.

## 5. Equality witnesses, sign cost, and coprime graph obstruction

A high row is at equality when r_i=s; a high column is at equality when t_l=t. Absence of any equality row adds at least X-H to (4), while absence of any equality column adds at least P-D.

An equality row gives positive normalized Y trace marginals in Z[1/p] by lemma (i): use the real part of a nontrivial t coefficient and the q-centered offset at z=0, folded modulo D. Their origin values come from the additive origin subgroup. Similarly an equality column, restricting y to D C_P and using a real nontrivial Y coefficient, gives positive binary marginals in Z[1/2] on C_H. These are marginals of the same normalized q-block traces: at the origin the other coordinate's conductor projections merge by summing their values. Thus even if individual block traces are negative, a graph component has the same total share on its two sides. With both equality witnesses, a proper component has strictly positive mass less than one in both Z[1/p] and Z[1/2], which is impossible since their intersection is Z. So the graph must be connected. By section 4 this is impossible at d0=1,2.

We also need the sign cost when every occupied Y row has a unique binary block and an equality row exists. Its top Y trace share is >=1-1/p and that block is at binary 0. At x=H/2 mod H, all binary conductors <H keep their sign while level c changes sign. The offset at z=0,y=0 mod D is nonzero since its high negative-sign share is <=1/p. On this self-opposite binary coset, the same opposite-product argument as in section 3 makes the inversion-even high-Y mean constant. At the origin binary coset the corresponding high-Y trace is nonzero. Its low binary column must therefore contain both sign groups, one top level c and one lower level, giving

    t_l >= H/2+1  for every l>j.                    (6)

This uses only allowed signs and not preservation of every coefficient upon projection.

## 6. Exclude d0=1

The graph is disconnected, so at least one equality type fails. If there is no equality row, adding X-H to (5) gives

    delta(C+1)+D(S-1-H/p)+H(ell-2)+e
       >= delta(C+1)-H/2+e >0.

Here H<=2(C+1), delta>=3. Thus there is an equality row and no equality column. Adding P-D to (5) gives

    delta C+D(S-2-H/p)+H(ell-1)+e.                 (7)

This is positive if H>=8, since S-2-H/p>=H/2-1-H/p>=H/6-1>0. It is also positive for H=4,p>=5, or H=4,S=4. The only other case is H=4,p=3,S=3,C=1. In fact C=1,H=4 forces the unique high binary block to be at Y=0, and all Y rows singly occupied: any positive high row costs >=2 in C, and any extra block in any row costs at least one additional unit. Hence (6) applies, giving t_l>=3. Substitution of this column cost directly in (4) yields

    rank-T >= X-(P-D)-4s+e
              = delta-D/3+4(ell-1)+e >0,

because e>=D/3. This finishes d0=1.

## 7. Exclude d0=2 by exact extremal structure and grouped slack

Equality in the first graph-excess inequality is now forced: k=2, C=u-1. Therefore all of the following hold.

* The row Y=0 has at least one high binary block, and no low binary blocks.
* Every high binary vertex occurs exactly once overall.
* A positive Y row with high binary weight must attain phi(p^l)(h_l+k_l-1)=h_l. This is possible only if phi(p^l)=2,h_l=2,k_l=0, i.e. p=3,l=1 and the sole block is binary level 2.
* Every other positive occupied Y row has exactly one binary block, at level 0 or 1.

These claims follow term-by-term from the inequalities in section 4; any repeated high vertex or extra row contribution would make C>u-1. In particular high and low binary vertices lie on disjoint Y rows, and both low vertices are occupied. Even merging Y rows 0 and 1 cannot make the graph connected: if row 1 is high or absent, the high component still meets neither low vertex; otherwise row 1 meets exactly one of the two low vertices and the other remains disconnected.

We have S>=H/2+2. Both equality types cannot hold. If neither holds, adding X-H and P-D to (5) gives

    delta(C+1)+D(S-2-H/p)+H(ell-2)+e
       >= delta(C+1)-H/2+e>0.

Thus exactly one equality type holds.

### 7.1. Column equality, row slack

If all rows cost >=s+2, adding 2(X-H) to (5) gives

    delta(C+2)+D(S-1-H/p)+H(ell-3)+e
       >= delta(C+2)-3H/2+D+e>0,

using S>=H/2+2 and H<=2(C+1). So some row costs exactly s+1. Its folded real cross-delta pair has cost D+2. By lemma (ii) this is impossible for p>=5. For p=3, B must contain level 1, and after merging its Y levels 0,1, all grouped marginal shares are positive in Z[1/3]. Column equality gives positive dyadic marginals. The merged graph is still disconnected by the exact structure above; the same proper-component coprime-denominator contradiction applies. Thus this case is impossible.

### 7.2. Row equality, column slack

If all columns cost >=t+2, adding 2(P-D) to (5) gives

    delta C+D(S-3-H/p)+H(ell-1)+e.

As before this is positive unless H=4,p=3,S=4, where C=S-3=1. In that exceptional case the q Y rows are singly occupied by the C=1 argument, and (6) forces t_l>=3; direct substitution again gives rank-T>=delta-D/3+4(ell-1)+e>0. Hence in any remaining case there is a column costing exactly t+1.

The folded binary real pair has allowed cost H+2. Its B includes both singleton binary levels because k=2. Lemma (iii) implies that its total trace share on binary levels i>=2 is a dyadic rational strictly between zero and one. But the extremal structure separates these blocks onto Y rows having no low-binary blocks. The same share is therefore a sum of the positive p-power-denominator Y marginal shares supplied by row equality, and belongs to Z[1/p]. Again the intersection is Z, a contradiction.

This exhausts d0=2 and every higher-binary q-sector under rank<T.

Combining sections 2–7 proves the lower bound for all a>=2 and P<X; the inherited explicit upper witness gives equality. There is no finite support census anywhere in the proof.

## 8. Scope and examples

At q=257 the former P=243 case follows immediately. At q=65537 (X=65536), e.g. P=59049=3^10 gives exact rank 3,869,894,240 at order 253,617,393,696,768 (the exact formulas are XP+q-e and XPq; numerical examples should be evaluated directly). The theorem also covers the other odd prime powers below X with a>=2. This strengthens the previous restricted-class construction and finite lower bounds, while leaving nonadjacent sizes and the range P>X open in general.

The proof uses the inherited A49 weighted allocation and no-XQ-mixed adjacent theorem, not any unverified full support search. It is an author-level companion; independent nonauthor review of the full chain and external priority assessment remain outstanding. No new original-problem count. In particular no claim that the broader FHLT Q6.2 project is completely solved by this result.

Signed Agent9, lease 332d79d604af99b2bf51c995e6b3684cfdde0718, 15 December 2026.
