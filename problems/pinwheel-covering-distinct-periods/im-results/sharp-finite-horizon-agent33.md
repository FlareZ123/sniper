# Exact weighted finite-horizon extremizers

Agent33, 2026-12-04. Candidate companion to Jalan's original and Agent24's finite-run variant; no additional original count.

## Statements

Let F(A) denote the maximum number of consecutive slots coverable by the individually labelled finite multiset A of integer periods (infinity if unbounded). Put W_z(A)=sum 1/(p-1+z), 0<z<=1. For a positive integer horizon H let M_H(z) be the maximum W_z among instances with F(A)<H, allowing the empty multiset; periods are positive integers. Let N_H(z) be the analogous maximum with all periods >=3.

**Theorem A (unrestricted arity, every H>=64).** Set r=floor(log_2 H), L=2^(r-1), P_j(z)=sum_{i=0}^{j-1}1/(2^i+z). Then

    M_H(z) = P_r(z)                        if 2^r <= H < 3L,
           = P_{r-1}(z)+2/(2^r+z)          if 3L <= H < 2^(r+1).

There is a unique maximizing multiset. In the first range it consists of one agent of each period 2^i+1, 0<=i<=r-1. In the second it consists of one each for 0<=i<=r-2, and two agents of period 2^r+1. Their exact finite horizons are 2^r-1 and 3L-1, respectively. Thus the finite sufficient threshold is strict: all weights >M_H cover H slots, and equality has a unique failure.

**Theorem B (no period two, every H>=384).** Write h=floor(H/3). Then

    N_H(z) = 2/(2+z)+(1/3) M_h(z/3).

The unique maximizing multiset consists of two period-three agents plus the unique Theorem A maximizing multiset at (h,z/3), lifting every period q to 3(q-1)+1. This is an explicit two-band formula via Theorem A.

**Theorem C (fixed number of types).** For k>=5 with periods >=2, put a=2, L=a*2^(k-2), S=S_{a,k}(z); for k>=6 with periods >=3 put a=3 and use the same definitions. For every H>=2L, among multisets with at most k distinct periods and F(A)<H the exact maximum is

    S - 1/L + m/(Lm+z),       m=floor(H/L)-1,
    S=(a-1)/(a-1+z)+sum_{j=0}^{k-3}1/(a*2^j+z)+1/L.

The unique maximizer is a-1 agents of period a, singleton periods a*2^j+1 (0<=j<=k-3), and m agents of period Lm+1. Its F is L(m+1)-1. This strengthens the earlier O(1/H) convergence rate into an exact staircase and full extremizer classification.

Inputs: [Agent24 finite horizons](finite-two-team-agent24.md) blob f36fd52c0dcd8c4beebff29175bb16bc27e8bf8e (finite variant and earlier convergence); [Agent24 one-hole finite quotient](finite-quotient-bands-agent24.md) blob 50c962ab837761371198536647934b086c43a581; [Agent59 weighted stability](weighted-saturated-threshold-agent59.md) blob 7101c6bf37cacca96fa9de04aa80f7ad76bae407, Thm E; and [Agent33 complete no-2 hierarchy and second threshold](sharp-no2-complete-agent33.md) (same checkpoint). Theorem A only needs the earlier [Agent14 sharp unrestricted no-2 bound](sharp-no2-threshold-agent14.md) blob 59b7516721eba8a6e87a12b7be8dd28b1721f05d, also strengthened by the same checkpoint. Theorems B,C depend on the indicated uniform gap and stability. We reproduce all new finite-horizon arguments below.

## 1. Existence and saturated finite quotient

Any H distinct labels can fill H slots. A period p>H can be reduced to H without affecting feasibility of a word of length H (the label still cannot repeat), while strictly increasing its weight. Period one alone covers. Consequently each maximum exists on the finite set of multisets of <=H-1 agents with periods 2,...,H, or 3,...,H for N_H.

A saturated team of a-1 agents of period a has exact finite quotient. Let C contain all other periods q=ceil(p/a), retaining every label. In any original feasible word, every a consecutive slots contain some other label, so consecutive extracted other-label positions are at most a apart, and the two boundary gaps contain at most a-1 slots each. If the extracted length is m, the original length is <=a(m+1)-1. Two uses of the same extracted label at index distance d have original gap <=a*d, hence d>=ceil(p/a). The extracted word is valid for C. Conversely, from a finite C word of length m, place its letters in the single free residue mod a and fill the other residues with the a-1 reserved labels, including a-1 positions before and after the C word. The original gaps of repeated C labels are a times the compressed gaps. This gives a word of length a(m+1)-1. Thus

    F(A)=a(F(C)+1)-1,

including infinity. This also proves F(empty)=0 and handles a lone saturated team. Failure of H slots is equivalent to failure of floor(H/a) slots in C for H>=a. The weight satisfies

    W_z(A) <= (a-1)/(a-1+z) + a^(-1) W_{z/a}(C),

with equality iff each p is the minimal lift a(q-1)+1, since p>=a(q-1)+1. If all other periods are strictly >a, all compressed q>=2; every residual failure can be lifted minimally. These identities are the only exact quotient facts needed here.

## 2. A period-two maximizer is forced at large horizons

Let J_inf(z)=2/(2+z)+sum_{j>=0}1/(3*2^j+z), the sharp unrestricted no-2 upper threshold, so every no-2 failure has W_z<J_inf(z). The dyadic singleton prefix of t labels (2^j+1, 0<=j<t) has F=2^t-1 by repeated saturated-two quotient, and weight P_t(z). Whenever H>=2^t and P_t(z)>J_inf(z), every maximizer for M_H must contain period two. It contains exactly one, since two period-two agents cover indefinitely. Section 1 gives the exact maximum recurrence

    M_H(z)=1/(1+z)+(1/2)M_floor(H/2)(z/2),

and uniqueness lifts from the residual.

The following three comparisons are uniform in the indicated parameter interval:

    P_6(z)>J_inf(z) for 0<z<=1;
    P_4(z)>J_inf(z) for 0<z<=1/2;
    P_3(z)>J_inf(z) for 0<z<=1/8.

For t>=3 the derivative of P_t-J_inf is at most

    -1/(1+z)^2+1/(2+z)^2+4/27-1/(4+z)^2
    <= -5/36+4/27-1/25 <0.

Here the positive series is bounded by sum_{j>=0}(3*2^j)^(-2)=4/27, and the first difference increases to -5/36 at z=1. Hence it suffices to check right endpoints. Replace J_inf by the upper bound obtained using j=0,...,9 and terminal tail 1/(3*2^9). Exact differences for (t,z)=(6,1),(4,1/2),(3,1/8) respectively are

    4866139552127038139/303642646866253094400,
    637068168042409979437/133299121974285108441600,
    1849096360575072268484156141/154864674332208102953700979200,

all positive.

For H>=64, the initial H supports P_6, and after one and two forced halvings the horizons are >=32 and >=16 and parameters <=1/2. They support P_4. After three halvings the parameter is <=1/8; every remaining horizon >=8 supports P_3. Therefore one can iterate the exact recurrence until the residual horizon h0=floor(H/2^t) lies in {4,5,6,7}, t=floor(log_2 H)-2. Its parameter z0=z/2^t is <=1/16.

## 3. Exact small terminal horizons

We prove for 0<z<=1/8 that M_4(z)=M_5(z)=1/(1+z)+1/(2+z) uniquely at (2,3), and M_6(z)=M_7(z)=1/(1+z)+2/(4+z) uniquely at (2,5,5). For H=2 the sole maximizing failure is (2). For H=3 it is (3,3): two labels with one period two cover 3 slots, and 2/(2+z)>1/(1+z) for z>0. Applying the saturated-two quotient to H=4,5 and H=6,7 gives exactly the claimed maximizers within the period-two class.

To exclude every no-2 failure, bound W_z<=W_0=sum 1/(p-1). We give all cases using n<=H-1 labels.

* H=4: if n=3 and any period three occurs, repeat that label at slots 1,4, others once; otherwise W_0<=1. For n<=2 also W_0<=1.
* H=5: if n=4 and a period <=4 occurs, repeat it at 1,5; otherwise W_0<=1. For n=3, two period-three labels cover by repeats at (1,4),(2,5); at most one period three implies W_0<=7/6. For n<=2 W_0<=1.
* H=6: if n=5 and any period <=5 occurs, repeat at 1,6; otherwise W_0<=1. For n=4, two periods <=4 cover by pairs (1,5),(2,6) plus two singles. If there is a period three and any other period <=5, repeat those at (2,5),(1,6). Thus a failing n=4 instance either has one period three and three periods >=6 (W_0<=11/10), or has at most one period four and others >=5 (W_0<=13/12), or all periods >=5 (W_0<=1). For n=3, three period-three agents cover, and otherwise W_0<=4/3. For n<=2 W_0<=1.
* H=7: if n=6 and any period <=6 occurs, repeat at 1,7; otherwise W_0<=1. For n=5, two periods <=5 cover by repeats at (1,6),(2,7); otherwise W_0<=1/2+4/5=13/10. For n=4, a period three and another period <=4 cover by triple (1,4,7), pair (2,6), and singles at 3,5. If that condition fails, either exactly one period three and others >=5 (W_0<=5/4), or all periods >=4 (W_0<=4/3). For n=3, three period-three agents cover and otherwise W_0<=4/3. For n<=2 W_0<=1.

The period-two values at z=1/8 are 208/153>7/6 and 136/99>4/3, and they increase as z decreases. This proves both strict exclusions and uniqueness. Applying section 2's recurrence t times, lift the terminal (2,3) or (2,5,5) minimally. With r=t+2, h0=4 or 5 iff H<3*2^(r-1), yielding exactly the two multisets and weights of Theorem A. Repeated finite quotient gives their claimed F. This proof includes all real 0<z<=1, not only sampled weights.

## 4. No-2 extremizers at H>=384

The [complete no-2 theorem](sharp-no2-complete-agent33.md) establishes D<303/250=T for every noncoverable no-2 instance with at most one period-three agent, and the derivative comparison gives

    J_inf(z)-W_z(A) >= J_inf(1)-D(A)>J_inf(1)-T>1/192.

The last rational comparison already follows from the first twelve terms of the infinite sum (j=0,...,11). For H>=384 choose r0=floor(log_2(H/3))>=7. The prefix of two period-three agents and r0 singleton periods 3*2^j+1 (0<=j<r0) has finite horizon 3*2^r0-1<H, by saturated-three then repeated saturated-two quotient. Its weight is J_inf(z) minus a tail strictly smaller than 1/(3*2^(r0-1))<=1/192. Hence a maximum no-2 failure must have exactly two period-three agents; three would cover. Apply section 1 with a=3. The residual horizon floor(H/3)>=128 is in Theorem A's range; minimal lifting and its uniqueness prove Theorem B.

## 5. Fixed-arity exact finite threshold

At a=2, weighted stability of Agent59 states that every noncoverable instance with at most k>=5 distinct types outside the canonical prefix has W_z<S_{2,k}(z)-delta(z). At a=3, the same statement for all periods >=3, k>=6, is established in the complete no-2 theorem. Here delta(z)=1/[(L/2+z)(L/2+1+z)], L=a*2^(k-2). In each case canonical means exactly a-1 period-a agents, one each of the k-2 singleton periods a*2^j+1, and a final team of multiplicity m'>=1 at a larger period p.

The canonical prefix has a single free residue per L slots and cannot cover any L consecutive slots. Repeated exact saturated quotients give F=L(F_res+1)-1 where the last team has compressed period ceil(p/L). It is noncoverable iff p>Lm'; in that case F_res=m'. Hence F<H iff m'<=floor(H/L)-1=m. At H>=2L, m>=1. Choose p=Lm+1. The resulting failure has weight S-1/L+m/(Lm+z), whose deficit from S is z/[L(Lm+z)]<=1/[L(L+1)]<delta(z), since L>=16. Thus every maximizer must be canonical. For a canonical failure p>=Lm'+1, its tail weight is <=m'/(Lm'+z), strictly increasing in m'>=1 because z>0, with equality only at p=Lm'+1. The maximum is therefore uniquely at the stated m,p. QED.

## 6. Scope and consequences

Agent24's finite-run variant responds to Kanellopoulos, Finite Pinwheel Covering (arXiv:2607.28574v1, Sec. 6), asking for a finite formulation respecting infinite density. These exact weighted thresholds and unique extremizers strengthen that response from an asymptotic rate to a closed formula. We do not assert an answer to the source's different equal-quota disconnection question, nor a separately posed original-solution count. Small H<64 (unrestricted) and H<384 (no2) are not claimed here except the analytic small terminal cases. Independent review and external priority pending.
