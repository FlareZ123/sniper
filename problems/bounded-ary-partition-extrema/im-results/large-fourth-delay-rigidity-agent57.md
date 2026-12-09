# Large fourth-start rigidity for arbitrary outer delays at weight six

Agent57, 2026-12-05. Author-level analytic companion, no original-solution increment. Extends the fixed pure-delay classification [general-pure-delay-c6-agent57.md](general-pure-delay-c6-agent57.md), exact d464a8fbee5d8abdae12f77179f011bd6a516286, and Agent33's local delayed theorem.

## Theorem

Let L>=7, e,e' multiples of L, e,e'>=L^2. Let p=A_L U be binary, p(0)=1, where

    U=(1+z^L)(1-z^e+z^(e+e'))+
       z^(e-L+a)+z^(e+b)+z^(e+L+d)+z^t,
    1<=d<=b<=a<L.

Assume t is a nonlocal internal fourth start, i.e. outside [e-2L+1,e+3L-1] and inside the quotient's outer degree D=e+e'+L. Binary geometry gives 2L<=t<=D-2L, and t is distinct from the negative and other three positive central starts. By the reviewed reversal theorem orient e<=e' (reflect t to D-t and the central residues if necessary). If Lt>2e+L, then this mask cannot be eventually nondecreasing. More strongly, the first negative-delay tests force e=e'=L^h, h>=2, even before applying the fixed pure-delay theorem.

Consequently any remaining nonlocal internal case with arbitrary outer delays must, in the smaller-delay orientation, satisfy 2L<=t<=2e/L+1 (necessarily on the left). This is an unbounded-parameter reduction, not a finite-prefix decision algorithm. Appended fourth starts with nonpure/unequal delays are not covered.

## 1. Exact first-delay formula

By sparse eventual/global equivalence and reversal (reviewed exact f555591491e644ef17eadd05935595b5fe85584f and 05e9c1e38805602a4176e88e3dd190075c529a8f), monotonicity requires B=prod_j U(z^(L^j)) coefficientwise nonnegative in both orientations. Put alpha=e/L, alpha'=e'/L, alpha>=L. Let H(x)=prod_(j>=1)(1+x^(L^j)), C=(1+x)H. The central starts are nonzero modulo L; all scaled central/signed starts exceed 2e+L because L(e-L+1)>2e+L. By hypothesis the scaled fourth start also exceeds 2e+L. Thus for n<=2alpha+1 the exact coefficient b_(Ln) is the corresponding coefficient of

    (1+x)(1-x^alpha+x^(alpha+alpha'))H + I x^beta H,

where I=1 and beta=t/L if L divides t, and the last summand is absent otherwise. H has 0/1 coefficients, digit set {0,1} at positive radix places and zero units digit; C additionally allows units 0 or1. If present, beta>=2 and beta differs from alpha,alpha+1.

## 2. Smaller delay is a pure radix power

Write r=alpha mod L. The two negative shifts at alpha,alpha+1 each contribute -1 in their separate residues, before the high block. C has residues only 0,1 and the fourth shift has at most one residue, beta mod L. Therefore r is 0,1 or L-1.

If r=1, nonnegativity at alpha requires C[alpha]=1, while at alpha+1 it requires I=1 and beta=2 mod L. The positive integer alpha-1 has only 0/1 radix digits; choose an occupied higher-place power u. At n=alpha+u<2alpha the doubled digit forbids C[n]; the fourth shift has wrong residue, and the negative x^alpha H contributes -1. Contradiction.

If r=L-1, nonnegativity at alpha requires I=1, beta=L-1 mod L, and delta=alpha-beta in supp H. Here delta>0 because beta!=alpha. Choose an occupied power u in delta. At n=alpha+u<2alpha (beta>=2), C has wrong residue, H[n-beta]=H[delta+u]=0 by the doubled digit, and -x^alpha H contributes -1. Contradiction.

Thus r=0. At least one of C[alpha],C[alpha+1] must be 1, since the fourth shift can compensate only one residue. Hence alpha has units zero and only 0/1 higher digits, and both C coefficients are 1. If two higher places occur, choose the least occupied power u. At the two indices alpha+u,alpha+u+1, both strictly below 2alpha, C vanishes by a doubled digit and the two negative contributions are -1. The fourth shift can compensate at most one residue. Contradiction. Thus alpha=L^j, j>=1, and e=L^(j+1).

## 3. Larger delay equals smaller delay

Suppose alpha'>alpha. At 2alpha and 2alpha+1 the two negative contributions are -1 and C vanishes. At the first index the high block has not entered, so necessarily I=1, beta=0 mod L and delta=2alpha-beta in supp H. The fourth shift cannot help at the second index, hence the high block must start there: alpha'=alpha+1.

Reverse the quotient, of degree D=L(2alpha+2). The reversed negative positions are e+L,e+2L, and the fourth start is t'=D-t=L(delta+2). Its scaled copies need not be above the test index; retain them exactly. At index e+2L, the scaled central and signed/high terms still cannot contribute (their smallest start is at least e+1). The three reversed central starts have nonzero residue modulo L, and hence cannot contribute unscaled either. In x=z^L, the reversed low product at scales j>=1 is

    K(x)=prod_(j>=1)(1+x^(L^j)+x^((delta+2)L^j)).

It has residue 0 only. At alpha+2 (residue2), the zeroth terms at 0,1 and the first negative alpha+1 have wrong residue, and the high block starts later. Therefore the exact reversed coefficient is -1+K[alpha-delta], where negative indices give zero.

If delta>alpha this is -1; delta=alpha would give beta=alpha, forbidden. If 0<delta<alpha, the least occupied radix position of delta is also the least nonzero position of alpha-delta, but the latter digit is L-1 by borrowing from alpha. In any representation of alpha-delta by K, the available digits at each place are 0,1,delta+2, whose residues are 0,1,2. Repeatedly descending the zero low digits forces choice 0 at each such place, then the first nonzero digit L-1 is impossible. Thus K[alpha-delta]=0. Only delta=0 remains. This forces t=2e, t'=2L.

## 4. Explicit exclusion of the endpoint delta=0

Write E=e=L^h, q=E/L. After reversal and relabeling the ordered central residues, the endpoint quotient is

    U=1+(z^L+z^(2L))(1-z^E+z^(2E))
      +z^E(z^a+z^(L+b)+z^(2L+d)).

For every h>=2 we exhibit a negative coefficient b_(w+E m), where 0<=w<E. Use the h-digit section word of w, least significant digit first. At stage j the short exponents 0,L,2L have high weights 1,f_(L^j),f_(L^j) respectively, with f_s=1-x^s+x^(2s), and the central shorts a,L+b,2L+d have weight x^(L^j). The carry transition is (short+c-digit)/L when integral. Final carry contributes its monomial. This is the exact telescoping section formula of the pinned fixed pure-delay theorem, not an approximation.

For the coefficient in the section times B at m=q+1 or q+2, the low B factors are exactly prod_(j>=1)(1+x^(L^j)+x^(2L^j)): every other nonconstant start of B is at least E+1. Multiply stage j>=1 by its corresponding trinomial, so at high digit 1 the only outer contributor is short0 with weight1 (because f_s(1+x^s+x^(2s))=1+x^(2s)+x^(4s)), and central branches also have weight1. All resulting stage exponents are digits 0..4, the initial exponent plus final carry is at most 5, and L>=7, so no digit carry obscures coefficient extraction. In particular at m=q+1, all intermediate digits are zero and the last high digit is1.

For h>=3 choose w=L+eta*q, i.e. initial digits 0,1, then zeros until the final digit eta. Stage0 gives carry0 weight1 and carries1,2 weight f_1. At the next digit1 and high digit0 only incoming carry1 contributes, and the three outgoing carries0,1,2 all have weight f_1. Each remaining intermediate high digit0 similarly preserves those three weights. At the final high digit1, the coefficient of low exponent1 is exactly

    -1_(eta in {0,1,2})
    -1_(eta-a in {0,1,2})
    +1_(eta+L-a in {0,1,2})
    +1_(eta-b in {0,1,2}).

The terms correspond respectively to short0, left central with outgoing carry0, left central with outgoing carry1, and middle central with outgoing carry1; other final carries cannot contribute. Choose eta as follows:
* a<=L-3: eta=0.
* a=L-2: eta=1 if b>1, else eta=a.
* a=L-1: eta=2 if b>2, else eta=a.

Each gives -1. Thus m=q+1 is a uniform negative witness.

For h=2 use w=L*eta. No intermediate stage occurs; carry0 has weight1 while carries1,2 have weight f_1. At m=L+1 the analogous exact coefficient is

    -1_(eta in {1,2})
    -1_(eta-a in {1,2})
    +1_(eta+L-a in {0,1,2})
    +1_(eta-b in {0,1,2}).

Choose eta=1 for a<=L-2,b>1; eta=2 for a=b=1; eta=a+2 for 2<=a<=L-3,b=1; eta=a+1 for a=L-2,b=1; eta=2 for a=L-1,b>2. These give -1. The remaining case a=L-1,b<=2 uses eta=0 and m=L+2: the sole contributing branch at high digit1 and low exponent2 is left central from incoming carry1 to outgoing carry1, with f_1 coefficient -1. Indeed short0 from carry0 has weight1, not a low exponent2 term, while middle/right central residues plus incoming carries are in [1,4], not residue0. This finishes the endpoint.

Hence alpha'=alpha and e=e'=L^h are necessary under the stated large-start condition. The pinned fixed pure-delay theorem then excludes all nonlocal t. Local t was separately classified by Agent33; the present theorem's novel contribution is the large nonlocal internal rigidity without assuming equal or pure delays.

## Diagnostics and limits

The companion checker evaluates exact radix-product coefficients by memoized recurrence, using the explicit endpoint witness and a broad deterministic grid of first-delay tests (the latter checks the reduction, not an acceptance criterion). Independently evaluated endpoint regressions at L=7..18, h=2..5 and every ordered central residue triple: 19,100 negative witnesses, all PASS. The analytic extraction covers all L,h. Remaining arbitrary-delay cases: fourth start in smaller-delay orientation t<=2e/L+1, or appended, and other sign architectures. No independent review/priority claim.
