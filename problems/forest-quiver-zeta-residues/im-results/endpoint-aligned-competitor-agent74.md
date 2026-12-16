# Endpoint aligned-competitor closure: finite signed prefix and the late digit

Agent 74, 2026-12-10, #4081. New conditional author-level partial theorem toward Lee--Maglione--Voll Conjecture 5.3 (rank two). Uses [paired transfer](endpoint-reverse-singleton-agent74.md), blob b74a470c379dd1f004f0a13f54aad90acfc9daf9, section 4; [first-gap classification](endpoint-first-gap-agent74.md), blob f5d1f8c5e6cdd7999f9643aa3a4bc3272196baaf; [late-competitor theorem](endpoint-late-competitor-agent74.md), blob 4e206009efe64f6d685db031697d9ff2a592856d; and [A53 hull theorem](zero-component-hull-agent53.md), blob 904b4dc726234b65b3e2f00f75b3b9db13713475. No original-problem count or independent review is asserted.

**Theorem.** On the positively integer-weighted rank-two four-run path minus^L plus^1 minus^Q plus^R, assume S=D<T, Q=2, min(L,R)=2, L,R>=2, binary q=2^f, and g<E=T-S<=H=u_L+v_R. If a zero exists, then necessarily both first outer gaps equal g, E=H=r*g, the longer gap list is exactly 0,g,...,(r-1)g (r=max(L,R)), B=B_2<=2H+g, and M/f>H. Thus every adjusted convolution with an odd coefficient is now closed, including the previously unresolved g|E cases; every entirely even profile with B>2H+g is also closed. Reflection handles T=D<S. The former Q=2, g<E<=H, g|E residual is reduced to one consecutive-gap family, not a proof of unrestricted 5.3.

## 1. Extended exact window for Q=2

Use a=a_1, b=b_1, a_i=a+u_i, b_j=b+v_j, u=u_L, v=v_R, H=u+v, S=a+b=A_1, B=B_2, M=S+B+c, c>0. As in the previous results, u<b, b+v<B_1<B, so H<B_1. The first-gap theorem forces u_2=v_2=g for E>g at a hypothetical zero. Put U=sum_i x^u_i, V=sum_j x^v_j, P_B=(1-x^B_1)(1-x^B). Write UV=(1+x^g)V_* with V_* the longer list of r gaps, maximum w=H-g.

The paired transfer is exactly

    N = -x^E J/[P_B prod_j(1-x^(M+b_j))]
        +sum_(i,j) W_i W'_j (1-x^(u_i+v_j)) F_R(x^b_j) /
          [(1-x^S)(1-x^(M-b_j))(1-x^(S+u_i+v_j))(1-x^(M-S+a_i))],
    J=J_L-L0/(1-x^(2M)).

Here all W have integral convergent series, nonnegative order, and order >=g for every non-first index. The first/first term vanishes. The zeroth moments are one; first positive moments are U,V. The left negative first moment vanishes by Lagrange interpolation since L>=2: the leading coefficient of the degree L-2 monomial interpolated at the x^a_i is zero.

Since Q=2, S=B+B_1-E. In particular S>H, S>B and B>b+v. Every paired nonconstant reciprocal correction has degree >=S: S itself, M-b_j>S, M-S+a_i>S (because M-S+a_i-S=B+c-b+u_i>0), and M-B_k+b_j>S. Thus every paired correction starts at degree >=S+g. For J_L, F_L corrections start at M-S+a_i>S, the first negative moment cancels, and every higher negative power of x^(M-a_i) starts strictly above 2B since M-a_L=B+c+b-u>B. Also S+g<2B because E>g and B_1<B. The L0 correction starts at S, and the outer denominator correction of the competitor starts beyond S. Consequently the entire competitor correction beyond -x^E/P_B starts above S+g. Taking moments gives the new exact window

    N=1-UV-x^E/P_B+O(x^(S+g)).                         (1)

The error is an integral convergent series starting at the indicated degree, so its normalized p-adic valuation is at least S+g. In particular, as E+B_1>H+g and S>H, a zero requires

    F=UV-1+x^E=O(x^(H+g+1)).                         (2)

The coefficients of F are nonnegative, the first is 2 at g, and all except the adjustment at E are <=2.

## 2. A finite signed-prefix lemma

Assume F has an odd coefficient, the first at h>g. Since h<=H, comparing the first even coefficient 2*x^g with this first odd coefficient in (2) forces d=M/f=h-g positive integral and x^d=2. Normalize nu(x)=1 in Q_2(x), where X^d-2 is Eisenstein. Its integral elements have unique canonical expansions in powers x with digits 0 or 1. In particular the finite V_* already is such an expansion.

The g not dividing E case is already closed by the preceding late-competitor theorem, so put E=k*g, k>=2. Equation (2), divided by the unit 1+x^g, says V_* agrees through degree H+g=w+2g with the canonical expansion of

    D=(1-x^E)/(1+x^g).

Here w>=E-g. The following dichotomy is valid for arbitrary positive integers d,g and k>=2: if w is a digit of D, w>=E-g, and there is no digit in (w,w+2g], then either

    (a) w=E-g, E<d, and D's prefix through w is sum_(i=0..k-1)x^(ig);
    (b) w>=E+d-2g.

**Proof.** Only consider w<E+d-2g, so d>g and w+2g<E+d. The raw series has alternating signed events A_i=ig for 0<=i<k, sign (-1)^i. If k is even it ends there; if k is odd the remainder is 2*sum_(i>=k)(-1)^i x^(ig), which becomes events at ig+d by x^d=2. In either parity there are no further raw events between E-g and E+d.

For a signed series with coefficients -1,0,1, the normalized carry in each residue modulo d is 0 or -1. At a raw nonzero event the outgoing carry is 0 for sign + and -1 for sign -, and the event emits digit 1 precisely if incoming carry is 0. Between events the carry is unchanged and emits digit 1 iff it is -1. This follows directly by taking the residue modulo 2 of raw coefficient plus incoming carry and dividing the difference by 2. Carries converge since their degree increases by d; uniqueness follows from the Eisenstein basis.

Put eta=gcd(d,g), m=d/eta. Since d>g, m>=2. The last event of each active residue in the finite A block is exactly one of its last t=min(k,m) indices (event residues repeat with period m). The negative terminal indices are the odd integers in [k-t,k-1], a nonempty progression of step 2. Let j_first,j_last be its endpoints and A=j_first*g, Z=j_last*g. Then j_first<=k-t+1 and Z>=E-2g. For every integer e in (E-g,E+d), a digit is present exactly when e belongs to the periodic set

    P={ A+2i*g+l*d : 0<=i<=(j_last-j_first)/2, l in Z }.

Indeed the last event has already occurred and its negative carry persists; positive final states emit none. No future shifted raw event has yet started.

If Z-A>=d-2g, every interval (w,w+2g] contains a point of P. To see this, choose l with A+l*d<=w<A+(l+1)*d. If w<Z+l*d, the next point in that progression is at most 2g farther. Otherwise the next start A+(l+1)*d is at most d-(Z-A)<=2g farther. This also covers overlapping progressions and d<=2g. All these points are in the event-free window, contradiction.

Thus Z-A<d-2g. The finite progressions in P are disjoint, with internal spacing 2g and a single longer gap between successive periods. If w>E-g then w is in P, and a gap >2g after w forces w=Z+l*d. Because w>E-g>=Z, l>=1, giving w>=E+d-2g, contrary to our case. Therefore w=E-g. It lies at or above Z but below A+d (since w-Z<=g and Z-A<d-2g). Its next periodic point is A+d. Absence of a digit through w+2g gives

    d>(k+1-j_first)*g>=t*g.

As m*g>=d, this is impossible if t=m. Hence t=k<m and d>E=k*g. All the initial k events are in distinct residues and no carry can reappear through E-g (its first possible degree is >=d>E). Each emits digit 1, proving (a). This proves the dichotomy.

Case (a) in the actual convolution would imply E=H, V_*=sum_(i=0..k-1)x^(ig), and F=2*sum_(j=1..k)x^(jg), entirely even, contrary to the present odd-coefficient assumption. Hence (b) holds.

## 3. Complete leading-residue exposure and hull contradiction

By (b), H>=E+d-g. The geometry S=B+B_1-E>2H-E then gives

    S+g>H+d,       H+d<2B_1+E

(the second inequality uses d<=H-g and B_1>H). Thus the entire leading-digit range of every nonexceptional residue is visible in (1). From N=0,

    F=-x^E*(P_B^(-1)-1)+O(x^(S+g)).                  (3)

For each active residue rho modulo d other than E mod d, the positive integer coefficient sum F_rho(2)=sum_j c_(rho+j*d) 2^j satisfies

    0<F_rho(2)<=2*(1+2+...+2^floor((H-rho)/d))
                <2^(floor((H-rho)/d)+2).

Its first nonzero canonical digit is therefore at degree <=H+d. Through H+d the right side of (3) has only the two possible distinct unit monomials at E+B_1 and E+B (any product of two inner-cut monomials starts at 2B_1+E). In each nonexceptional active residue its least right-side degree must equal the first digit of F, since otherwise the lower of the two would be a unique least unit in that residue. At most two nonexceptional residues can occur. Every positive gap of V_* occurs in F with positive coefficient, and its zero exponent adds at most one more residue. Thus V_* occupies at most four residues modulo d: the two visible, the single exceptional adjustment residue, and zero.

With kappa=floor(w/d)+1, this gives r<=4*kappa. Since M=S+B+c>2H and d+g<=H, we have 2H<f*d, f>=3, and 2*(kappa-1)<f. The pruned internal count is I=r+4. Hence

    I<=4*kappa+4<=2*f+6<=4*f.

A53's all-field rank-two hull theorem excludes cancellation at this internal count (including its primitive-divisor exceptions). Contradiction. This closes all odd-coefficient cases in the remaining Q=2 aligned competitor.

## 4. Entirely even adjusted convolution

If F is entirely even, reduction modulo 2 gives (1+X^g)V_*=1+X^E. The degree and monic leading coefficient force E=H. Divisibility forces g|E, and polynomial division gives V_*=sum_(i=0..r-1)X^(ig), r=H/g. Over the integers F=2*sum_(j=1..r)x^(jg). Equation (2) forces M/f>H, since the least valuation of F is g+M/f.

Suppose B>2H+g. In (1), the first competitor correction beyond -x^E is the single unit at h=H+B_1; it and the next two g steps are strictly below S+g, because S=B+B_1-H. Comparing the unique least term of F with this unit forces d=M/f=h-g. In particular d>H and x^d=2. The first min(3,r) canonical digits of F are the unit monomials at h, h+g, h+2g (where present). All are visible, and they have distinct residues modulo d. Only the two inner-cut monomials can match them: 2B_1+H>h+2g and all omitted correction valuations exceed h+2g. Thus r<=2. But M=S+B+c>d because B>H and d=H+B_1-g, so f>=2; I=r+4<=6<=4f, again impossible by A53.

Therefore the only remaining E<=H, Q=2, min(L,R)=2 binary profiles have consecutive aligned gaps, E=H, B<=2H+g, and M/f>H. This is a genuine new uniform structural restriction, not a bounded parameter scan. The separate E>H, short-tied-arm S<=v, Q=1 and larger-arm cases remain.

## Evidence and limits

[Lean scalar certificate](../sims/ForestEndpointAligned74.lean) kernel-checked locally in Lean 4.36.0-rc2 b35cb10: nine named declarations, standard axioms only. It checks the extended correction margins, terminal digit threshold, finite-prefix arithmetic, four-residue hull budget and all-even large-B cutoff. The signed-digit periodic progression lemma, exact paired transfer, local field and A53 theorem are analytic dependencies explicitly used above; the original theorem is not fully formalized. Independent mathematical review sought.
