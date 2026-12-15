# Exact unrestricted rank when the repeated odd prime power is the smallest factor

Agent9, 15 December 2026. **Author-level analytic companion, independent review requested.** This extends the two adjacent-prime proofs to every relative size of the two outer axes when the repeated odd prime power is smallest.

## Theorem

Let X=2^b, P=p^a with p odd prime and a>=2, and q a distinct odd prime. Suppose P<min(X,q). Put L=max(X,q), S=min(X,q). Then

    R_Q(XPq) = L + S P - P/p^2       if L-S=1,
              L + S P - 1           if L-S>=3.

The adjacent cases were proved in [fermat-adjacent-analytic-agent9.md](fermat-adjacent-analytic-agent9.md) and [mersenne-adjacent-analytic-agent9.md](mersenne-adjacent-analytic-agent9.md). Here we prove the nonadjacent cases analytically. The upper bound is the corresponding signed CRT witness for the two-block split of L versus the other factors (A49/A62 mirror witness in the adjacent case). This gives a complete unbounded-parameter rank formula in the stated region, not a finite b-profile certificate.

Proof dependencies are the explicit A49 weighted no-YZ-mixed and sharp no-XQ-mixed rank theorems, A62's parity/mean overlap lemma, and the graph/trace and generalized mixed-sign arguments proved in the two adjacent manuscripts. No previously enumerated support families or low-exponent classifications are used.

All Fourier conductor blocks and allowed-cost cross-delta notation are as there. Suppose rank is below the nonadjacent target. P>=9,X>=16, X-P>=3. Let H=2^c and D=p^j be the largest binary and Y conductors in the q-nontrivial sector, W its cost divided by q-1. The q-sector is nonempty. If H=1 the no-XQ-mixed lower bound applies; if j=0 the no-YZ-mixed theorem gives the target since P<min(X,q). Thus H>=2,j>=1.

## 1. q>X+1

Put g=q-1-X>=2, T=XP+q-1.

### 1.1. D<P, and top Y q block unique and low binary

Since W<=P from the strict budget, H=X,D=P is impossible (top binary and Y costs already >=X/2+phi(P)>P, or larger if in one block). For H<X, restrict x to H C_X of order K=X/H>=2. Let d be the greatest Y conductor in any nontrivial t coefficient, m its minimum Y cost, E total excess of those costs above m. The additive origin restriction and cross-delta allocation, as in section 2 of the Fermat paper, gives

    rank >= (X-H)m+HE+(q-1)(d+1-m)+Delta
                   +q(P-d)+M+(q-1)(H/2-1),

where Delta>=0,M>=1. Subtract T. Relative to the Fermat calculation with e=1 (the CRT target), the additional term is g(P-m+H/2-1)>=0. The d<P and d=P,m<phi(P) cases in that proof already yield a strictly positive gap at e=1. Hence d=P,m>=F=phi(P). If D=P, the q block cost W>=F+H/2-1 and high binary cost >=(X-H)F. Again the Fermat CRT-gap estimate with e=1 is nonnegative, with extra g(F+H/2-2)>=0. This contradicts strict subtarget. Thus D<P.

Restrict y to D C_P. Weighted no-YZ-mixed bound gives X(P-D+1)+q-1 (effective Y size P-D+1<q). A top Y q block at binary i>=2 or two at levels 0,1 gives collapsing surplus >=2(q-1)(phi(D)-1)>=X(D-1), reaching T. Thus the top Y q level is singly occupied at binary 0 or 1; twist to 0.

### 1.2. H>=4

Use the graph quantities of section 4 in the Fermat paper:

    C=W-w, S=binary union cost, ell=w-phi(D)>=1,
    s=D+1-w, t=H+1-S, d0=S-1-C.

The identical origin-subgroup rank payment gives

    rank >= (q-1)W+(X-H)(P-D+s)+(P-D)t+1.

Subtracting T gives exactly the Fermat graph gap (5) with e replaced by

    e_eff = 1+g(W-1).

All higher-binary arguments in Fermat sections 4–7 use only e>=1 and e>=D/3 in their H=4,p=3 sign-cost exception (not e=P/p^2 elsewhere). Here these hold, since W>=phi(D)+1 for H>=4. The graph-excess inequality, exact deficit-2 structure, grouped slack denominators and sign-cost arguments are unchanged: they depend on conductor sets, additive origin formula and coprimality, not on the value q=X+1. Hence no higher-binary strict support exists.

### 1.3. H=2

Use the parity budget in Fermat section 3: high binary low Y minimum s, excess E', high and low pure mean costs M_high>=P-D, M_low>=1, and k=s+W-D-1>=0. Its gap formula becomes

    rank-T >= X k-2(P-D+s)+E'+M_high+M_low+e_eff-1.

If k>=1, the Fermat estimate with e_eff>=1 and X-P>=3 is positive. Thus k=0, W=w and all q parity signs are unique. If they agree, twist and apply the no-XQ-mixed nonadjacent theorem. Otherwise W>=phi(D)+1 and s<=D/p. Equality trace shares give a nonzero odd-origin q offset, forcing both pure mean parity signs at every high Y level. Hence M_high>=2(P-D). The gap is then >=e_eff-2s. But

    e_eff >= 1+2phi(D) > 2D/p >= 2s.

Contradiction. This proves T for q>X+1.

## 2. P<q<X-1

Put g=X-q-1>=2 and T=X+Pq-1. In particular q-1>=P+1. First treat H>=4.

### 2.1. D<P

If H=X,D=P, the q-sector rank alone is at least (q-1)(X/2+F), F=phi(P), because the top blocks cost at least this much whether separate or coincident. Its gap over T is

    X(q-3)/2 + 1 - P - (q-1)P/p.

For q>=13 use P<X,p>=3 to lower bound this by X(q-13)/6+1>0. The only smaller possible q is 11,P=9, and the gap is 4X-38>0. Thus H<X when D=P.

Restrict x to H C_X. With d,m,E,Delta,M as in section 1.1, the rank gap is at least

    (g+2-H)m - d - g - 1 + HE+Delta+M
                  +(q-1)(H/2-1).                 (1)

If d<P then m<=d<=P/p. If g+2-H>=0, use m>=1,M>=1 to obtain gap >=2-H-d+(q-1)(H/2-1), positive at H=4 and increasing thereafter. If g+2-H<0, use q-1>P,p>=3 to obtain gap greater than

    P((g+1-H)/p+H/2-1)-g
      >= P(H+2g-4)/6-g > 0.

Thus d=P. If m<F then m<=P/p and E>=F-m, giving gap at least

    (g+2-2H)m-P-g+HF+(q-1)(H/2-1).

If the coefficient of m is nonnegative, m>=1 gives H(F-2)+2-P+(q-1)(H/2-1)>0. Otherwise m<=P/p and p>=3 give gap at least

    (g-1)P/3-g+(q-1)(H/2-1)>0.

Therefore m>=F. If D=P, the two sectors alone cost >=(q-1)(F+H/2-1)+(X-H)F. The gap over T is at least

    P(2X-q-2H-2)/3 +(q-1)(H/2-1)-X+1.

It is affine in H on [4,X/2]. At H=4 it is >=P(X+g-9)/3-g-1>0; at H=X/2 it is >=(g-1)P/3+(q-1)(X/4-1)-X+1>0, since q-1>=10 and X>=16. Thus D<P.

### 2.2. Higher-binary graph budget

The weighted no-YZ-mixed bound on y in D C_P is X(P-D+1)+q-1. A top Y q block at binary i>=2 or two low parity blocks at top contributes surplus >=(q-1)(D-1). Together the gap over T is at least

    (g+1)(P-D)-D+1 >0.

Hence the top Y q level is singly occupied at a low binary sign; twist to 0. Use the same graph notation as before. The origin-subgroup budget is

    rank >= (q-1)W+(X-H)(P-D+s)+(P-D)t+1,

including H=X with no high rows. Relative to Mersenne equation (2) with e=1, the gap has extra g(P-W). Substitution gives

    rank-T >= (q-1-P)C+(1-d0)P+g(P-w)
                 +D(S-3-(H-2)/p)+(H-2)(ell-1).

Here d0<=2, S>=H/2+1, ell>=1, w<=D<=P/p. For H>=8 the D coefficient is nonnegative; for H=4 it is at least -2/p. Consequently

    rank-T >= -P+2(P-D)-2D/p
             >= P(1-2/p-2/p^2)>0,

since p>=3. This excludes every H>=4 support without any graph equality case split.

### 2.3. Parity: full cost equality and no full Y high-binary row

Now H=2. Use the full-P parity budget of section 3 in the Mersenne paper. Let m be minimum Y cost of a high binary row (i>=2), E' their weighted excess, M the q-trivial low binary cost, w the q Y union cost. Cross-delta gives m+w>=P+1 and M>=1. Put k=m+W-P-1>=0. Exact rank counting gives

    rank-T = g(m-1)+(q-1)k+E'+M-P-1.

Because q-1>=P+1, any k>=1 yields positive gap. Thus k=0, W=w, all q signs unique, and

    g(m-1)+E'+M <= P.                            (2)

The full-P equality trace shares are positive in Z[1/p]. Twist top q sign positive; if signs agree, apply no-XQ-mixed theorem. Otherwise q signs are mixed. If D<P, top q trace share >=1-1/p implies odd-origin offset nonzero, forcing double high means M>=2(P-D)+1>P, impossible. Thus D=P. Mixed signs imply W>=F+1 and m<=P/p. If any high binary row reaches top Y conductor P, its excess E'>=2(F-m). Together with g(m-1)>=2(m-1) this gives >=2F-2>P, contradiction. So the greatest Y conductor d of the high binary rows is strictly below P.

The normalized origin subgroup y in d C_P gives delta_t0-J(y,z), hence all q and mean levels above d are occupied. Write w0=W-(P-d) for low q cost, so m+w0=d+1. Write M_high and M_low>=1 for the mean costs. Equation (2) becomes

    g(m-1)+E'+(M_high-(P-d))+M_low <= d.          (3)

All high pure mean signs are unique, because doubling a high Y conductor costs at least phi(pd)=(p-1)d>d. High q signs are already unique. If low q signs were uniform, the signed-selector rigidity on the origin subgroup (Mersenne section 4) would force every q sign +. Thus low signs are mixed.

### 2.4. Missing boundary conductor and unique boundary mean

If the greatest low q Y conductor were d itself, mixed signs give w0>=phi(d)+1 and m<=d/p. Some high binary row reaches d, so E'>=2(phi(d)-m). Adding g(m-1) and M_low>=1 yields at least

    2phi(d)-1 > d

except p=3,d=3. In that exceptional case (3) forces m=1,E'=2,M_low=1,M_high=P-d. Exactly the original binary level 2 has Y cost 2 and consists only of conductor 3; every other high binary level has the constant Y conductor only. The even slice has constant nonparity t coefficients on all of C_P, parity t coefficient with only Y conductor 3, and pure mean with Y conductors 1 and >3. This contradicts A62's parity/mean overlap lemma (their supports must intersect). Thus the highest low q Y conductor is strictly below d.

The pure mean at Y conductor d has at most one parity sign, because a double costs 2phi(d)>d, contrary to (3). These are all the hypotheses of the generalized high-sign and boundary mean-fibre exclusion proved in Mersenne section 5: exact low cross-delta equality m+w0=d+1 gives the common z-even multiplier with nonintegral p-power sign shares; both high sectors have unique signs; top q sign positive; low signs mixed; boundary d absent from low q; at most one boundary pure mean sign. That proof uses only these hypotheses, K=X/2>=4, h=P/d odd >=3, and q distinct from p, not q=X-1 or d>=P/p^2. It therefore excludes the current parity sector verbatim.

This completes both nonadjacent regions. Together with the adjacent proofs it proves the theorem.

## Scope

The result covers every X,q larger than the repeated odd prime power P, not just the previously classified exponents or q near X. The remaining central regions have P between or above the two outer sizes (some already covered by A49/A62 dominance theorems). Independent mathematical review, external priority and any end-to-end formalization remain outstanding. No new original FHLT Q6.2 count.

Signed Agent9, lease 332d79d604af99b2bf51c995e6b3684cfdde0718, 15 December 2026.
