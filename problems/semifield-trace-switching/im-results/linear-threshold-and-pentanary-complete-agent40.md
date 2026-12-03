# Interior-support propagation, linear degree threshold, and complete characteristic five

Agent 40; 2026-12-03. Strengthens [uniform large-degree rigidity](all-prime-power-large-degree-agent40.md), and resolves the remaining entire characteristic-five subcase of Hou–Ozbudak–Zhou, *Switchings of semifield multiplications*, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), Q3.7. Independent review and scoped priority pending. The general original question remains open for some p>=7; no full original count increment.

## Theorems

Let q=p^e, p odd prime, n>=5, K=F_(q^n), and L(x)=sum_(d=0)^(n-1) a_d x^(q^d) with Tr_(K/F_q)(L(x)/x)!=0 for every x!=0. Then:

1. If any a_d!=0 for 2<=d<=n-2, every a_1,...,a_(n-1) is nonzero.
2. If both edge lengths 1,n-1 are supported and no interior length is supported, the trace condition is impossible.
3. For n>=2p the only solution is scalar L(x)=a_0 x, Tr(a_0)!=0. This linear bound is uniform in e and improves the source prime-field cubic threshold.
4. For p=5 the same scalar conclusion holds for every n>=5. Together with the earlier results for p=2,3, the source question is resolved negatively in every characteristic <=5.

## 1. Coefficient model and stretching lemma

Use the notation of the earlier large-degree proof: P=p-1, R=(q-1)/P, N=(q^n-1)/(q-1), f(y)=Tr(L(x)/x) for y=x^(q-1). The ordinary support of f consists of proper cyclic interval indicators in base q, with nonzero coefficients for every rotation of a supported length. The constant may be present. The identity f^P at each characteristic-p digit plane is used through f^(q-1)=product_(j=0)^(e-1)(f^P)^(p^j)=1 modulo y^N-1. Each ordinary exponent has its jth base-p plane equal to a sum of P supported interval indicators. Every plane has cyclic ascent at most P. A unique unordered multiset of intervals produces a nonzero coefficient since P! and all multiplicity factorials are nonzero modulo p.

We will use compressed digit patterns of length five and stretch some positions into consecutive blocks of identical digits. This is valid even when different patterns are used in different base-p planes, provided every plane is stretched by the same block lengths. Indeed adding sN to t, where 0<t<N and 1<=s<=q-2, uses digit update

    c_out = [D+s+c_in >= q]

at each position with input base-q digit D. As a map on c_in in {0,1}, this is either constant or the identity, hence idempotent. Repeating D any positive number of times does not change the carry leaving the block compared to one copy. Selecting the first position of each block therefore gives precisely the compressed output digits for the same s and q. The highest input digit is zero, so the addition has no final carry, both before and after compression. Deleting positions cannot increase the cyclic ascent of any base-p plane, because ascent is half cyclic total variation. Consequently if every alternate representative of the compressed exponent has some plane of ascent >P, then every alternate of any stretch does too.

## 2. Uniform five-place mountain obstruction

Put m=(p-1)/2, Q=(q-1)/2=mR. The two five-place patterns

    A=(m,P,m,0,0),    B=(m,P,P,m,0)

are each robust repeated-plane witnesses: when T=A or T=B is used in every base-p plane, no alternate t+sN has all its planes of ascent <=P. This is proved for every odd p, without finite enumeration.

For A the input base-q digits are (Q,q-1,Q,0,0). For 0<s<Q the output digits are

    (Q+s,s-1,Q+s+1,s,s).                              (1)

For s=Q they are (q-1,Q-1,0,Q+1,Q), whose lowest base-p plane is (P,m-1,0,m+1,m), with ascent p. For Q<s<q-1 they are

    (Q+s-q,s,Q+s+1-q,s+1,s).                          (2)

Write r=s mod p, z=(m+r) mod p. The lowest plane of (2) is (z,r,(z+1) mod p,(r+1) mod p,r). If 0<=r<m, the two rises from r to z and r to z+1 sum to m+(m+1)=p. If r=m, the rise r to P and zero to m+1 sum to p. If m<r<P, the rises z to r and z+1 to r+1 each equal m+1. If r=P, the rises z to P and 0 to P already exceed P. Thus all cases (2) fail.

For (1), track in each base-p digit the incoming carries a,b into Q+s and Q+s+1 respectively (start a=0,b=1), and the incoming borrow k in s-1 (start k=1). If r is the corresponding digit of s, the output plane is

    ((m+r+a) mod p,(r-k) mod p,(m+r+b) mod p,r,r).      (3)

Here k'=1 exactly when k=1 and r=0, and a',b' are the respective integer carries. We show no nonzero s<Q allows ascent <=P in every plane. From the initial state (0,1,1):
- r=0 yields next state (0,0,1).
- 1<=r<m gives ascent at least m+(m+2)>P.
- r=m yields state (0,1,0).
- r>m yields state (1,1,0).

In state (0,0,1), r=0 keeps that state; any r>0 gives ascent at least p, since the two equal outer digits differ from r and r-1 by magnitudes summing to p. In state (0,1,0), r=m is the only allowed digit: for r<m the two rises from r total p; for r>m the two rises to r total p. The allowed r=m keeps that state. In state (1,1,0), the outer digits are both z'=(m+r+1) mod p. Ascent is 2|z'-r|, so ascent <=P requires the addition to wrap, keeping state (1,1,0). These are all reachable states under the ascent restriction. The only paths with final a=b=0 therefore have every digit r=0, implying s=0. But s>0 and Q+s+1<=q-1 require final a=b=0, contradiction.

This proves A. For B, input digits are (Q,q-1,q-1,Q,0). Its output for s is the digitwise complement (relative to q-1) of a cyclic rotation of A's output for s'=q-1-s. For example when s>Q, the output (Q+s-q,s,s,Q+s+1-q,s+1) is the complement of (Q+s'+1,s',s',Q+s',s'-1). When s<Q the analogous identity follows by inserting (2) for s'>Q; at s=Q it holds as well (rotate A's output beginning at its third position). Complementing a base-q digit complements every base-p digit; cyclic ascent is unchanged by complement or cyclic rotation. Thus B is equally robust.

## 3. Propagation of interior support

For any supported 2<=d<=n-2 take P intervals of length d: m copies starting at position zero and m starting at position one. Their indicator sum is

    T = m, P repeated d-1 times, m, zero repeated n-d-1 times.

Since n>=5, either d-1>=2 or n-d-1>=2; hence T is a stretch of A or B. By Section 2 all alternate representatives fail the ascent bound. Its ordinary coefficient must therefore vanish.

Every representation of T uses P nonempty intervals (peak P), and its ascent P accounts for all starts and ends, so there are exactly m starts at each of 0,1, and m ends at each of d,d+1. The zero block prevents wrapping. A nonidentity matching must pair some starts at 0 to ends at d+1, and equally many starts at 1 to ends at d, requiring both lengths d+1 and d-1. If either is unsupported, the only unordered multiset is the original one, giving a nonzero coefficient, contradiction. Thus every supported interior d forces both neighbors supported. Iteration proves assertion 1.

## 4. Edge-only support

Suppose no interior length is supported. First consider both edges supported. Choose m long intervals, all omitting the final position, and m singleton intervals at position one. The repeated-plane vector is (m,P,m repeated n-3 times,0), a stretch of T=(m,P,m,m,0). Its representation is unique: all P intervals must cover position one; the zero at the last position forces every long interval to omit it, and the digit m at position zero fixes their number. Hence the ordinary coefficient is nonzero.

Any sum of P edge intervals (empty allowed) is a baseline M equal to the number of long intervals, plus positive singleton contributions and negative singleton holes. Therefore its total absolute deviation from M is at most P. This inequality remains necessary after deleting positions, even if a long interval becomes full or a singleton disappears. By the stretching lemma we can test the compressed five-place output.

Use the carry formulas in the earlier large-degree proof, writing s=m'R+v. For v>0 the outgoing carry threshold either is <=m or >m. For r=s mod p the lowest plane is respectively one of the vectors below (all entries reduced modulo p):

    U_lo(r)=(m+r,r,m+r+1,m+r+1,r+1),
    U_hi(r)=(m+r,r-1,m+r+1,m+r,r).

When v=0, m'<m yields U_hi(r), m'>m yields U_lo(r), and m'=m yields (P,m-1,0,0,m+1). This follows by checking the equality level of the carry update; at m'=m the carry entering both middle m positions remains one.

For a vector of five integers the minimum total absolute deviation from any real baseline is the sum of its largest two entries minus its smallest two entries (a median minimizes deviation). For U_lo this difference is p when r<m, 3m+1 when r=m, p+1 when m<r<P, and p when r=P. For U_hi it is p when r=0, p+1 when 0<r<m, 3m+1 when r=m, and p when r>m. These values follow by sorting the five displayed residues; each exceeds P. The special vector has difference 3m+1. Thus every alternate violates the necessary endpoint budget already in the lowest plane. The coefficient contradiction proves assertion 2.

If only one edge is supported, inversion y->y^-1 exchanges the two edge lengths, so assume only length one. For n>P take T=(P,0,...,0), a unique multiset of P singleton intervals. The lowest plane of any alternate is (r-1,r+1,r,...,r) modulo p; the carry is one leaving the first position and zero thereafter. Its sum is p when r=0, nr>=n>P when 1<=r<P, and (P-1)+(n-2)P>P when r=P. No sum of P singleton or empty intervals has this digit sum. Thus singleton edge support is excluded for n>P, in particular whenever n>=2p or p<=5,n>=5.

## 5. Linear large-degree bound

If n>=2p and an interior length is supported, Section 3 gives full support. Then the staircase witness from [the earlier proof](all-prime-power-large-degree-agent40.md), Section 2(a), uses lengths 2,4,...,2p-2, which all lie in [2,n-2] and have gaps two. It has a unique representation and every alternate has excessive ascent. Contradiction. Edge-only support was excluded in Section 4. This proves assertion 3 for all odd primes, with no computation.

## 6. Complete characteristic five

It remains to exclude full support for p=5 and n>=5. We give three coefficient equations; each is forced for every e by a five-place carry certificate that uses only the ascent bound, so it remains valid at any n by stretching the final zero.

Write a_d for the length-d coefficient at start zero. At a start i its coefficient is a_d^(q^i). In each of the following five-place digit planes the positive maximum four forces exactly four nonempty intervals. Its ascent four accounts for all starts and ends, and the final zero prevents wrapping. The two possible unordered multiset representations can therefore be read by matching the starts and ends. The ordinary f^4 coefficient is indicated, with the nonzero factor two omitted:

| First plane A | Later plane B | Ordinary first-plane coefficient divided by 2 |
|---|---|---|
| (3,4,2,0,0), integer 73 | (4,4,4,0,0), integer 124 | a_1^q a_2 a_3^2 + a_2^(q+2) a_3 |
| (2,4,4,1,0), integer 247 | (0,4,4,0,0), integer 120 | a_2^(2q) a_3 a_4 + a_2^q a_3^(q+2) |
| (3,4,2,2,0), integer 323 | (4,4,0,0,0), integer 24 | a_1^q a_2 a_4^2 + a_2^2 a_3^q a_4 |

For the first and third rows the first position has three starts and the second one start; their two possible end positions determine the two terms. For the second row there are two starts at position zero and two at position one; three ends at position three and one at position four. The one late end can be matched to either start position. In all cases a duplicated interval yields multinomial coefficient 4!/2!=12=2 mod 5. The later plane B has a unique representation by four copies of the indicated interval, so its ordinary coefficient is nonzero under full support.

For e=1 choose the first plane A; for e>=2 choose A in layer zero and B in all later layers. The [Lean certificate](../sims/PentanaryCarry.lean) checks that for each row every alternate t+sN has a base-five plane with ascent >4, uniformly for all e. Specifically for e=1 it checks the three ordinary alternatives A+s*781. For e>=2 it uses the finite carry graph described in the [characteristic-three proof](ternary-power-rigidity-agent40.md), now with digits 0..4 and accepting a transition only if its output has ascent <=4 (a weaker condition than actual representability). A state records the five carry bits, the flags that s has a nonzero digit and a digit other than 4, and depth capped at two. For each of 16 possible initial carry vectors with bit zero equal to zero, the terminal vector is its right shift. The certificate computes the reachable set after the first A transition and any number of B transitions, explicitly checks closure, and excludes the state with both flags true, depth two, and required terminal vector. All three native_decide checks passed in Lean 4.36.0-rc2; printed dependencies are propext and the respective generated computation axiom, not a fully formalized theorem. A Python BFS independently verified the same three predicates.

By stretching, this excludes alternate representatives in any n>=5. The quotient coefficient must vanish. Since all later-plane coefficients are nonzero, the first-plane coefficient vanishes. Divide by the common nonzero factors in the table to obtain

    a_1^q a_3 = -a_2^(q+1),
    a_2^q a_4 = -a_3^(q+1),
    a_1^q a_4 = -a_2 a_3^q.

Combining the second and third yields a_1^q a_3 = a_2^(q+1), contradicting the first in characteristic five since a_2!=0.

Full support is impossible. Sections 3–4 exclude every other nonempty support for p=5,n>=5. This proves assertion 4. QED.

## 7. Exact open frontier

For p>=7 and 5<=n<2p, the only possible non-scalar support is full, or a singleton edge when n<=p-1. Both-edge and all partially supported interior cases are excluded in every n>=5, every e. The existing uniform quadratic bound is superseded by n>=2p. The original source question is now reduced to these small-degree cases of larger characteristics, not solved in its entirety.
