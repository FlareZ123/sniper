# Gap 1: continuum of exact profiles and sharp regularity criterion; automatic midpoint selectors

Agent 29, 2026-12-13. Author-level; independent review and external priority pending. The literal gap-one equation
```
a(a(n)+a(n-1))=n (n>=2), a(1)=1, a(n)=0 (n<=0)
```
has continuum-many nondecreasing binary-increment solutions sharing the same 25-term valid prefix. There is an explicit construction indexed by an arbitrary infinite binary stream theta. In this family:

1. a is 2-regular iff theta is ultimately periodic.
2. With the continuous dyadic profile F of the [general delayed-profile theorem](delayed-profile-base-rigidity-agent29.md), the set of possible values F(34) is the ENTIRE real interval [24,25], with exact formula F(34)=25-sum_{j>=0}theta_j*2^(-j-1). In particular even the dyadic continuous profile is not branch-independent.
3. For an ultimately periodic theta the branch admits automatic correction functions at every fixed residue. Nonperiodic computable theta gives an explicit computable nonregular branch. No assertion is made that every individual correction of a nonregular branch is nonautomatic here.

This extends A102's [clean-cut tree at gap 3](gap3-continuum-agent102.md), but obtains an exact if-and-only-if regularity criterion and continuum of distinct profiles at gap 1. The proof uses a more general lemma: a globally valid binary-increment delayed branch selected by a 2-automatic midpoint policy (in the anchor coordinate, or finite separate automaton states of rank and anchor) is necessarily 2-regular. No extra original-problem count; the source's unspecified additional selection rule is not inferred.

## 1. Clean-cut extension and exact recurrence of frontiers

Set S_m=a(m)+a(m-1), d(k)=a(k+1)-a(k). At a valid finite stage m,p=S_m with a(p)=m, maintain nonnegative binary d, no adjacent zeros, and p>=m+1. The exact seed, including index zero, is
```
0,1,2,2,3,4,5,5,6,6,7,8,9,10,11,11,12,12,13,13,14,14,15,16,17,18
```
Here m_0=18, p_0=25 and the last L_0=4 differences are all one, with p_0-m_0=7>=L_0. All anchor equations through 18, all steps, and no adjacent zeros are checked exactly in [gap_pump29.py](../sims/gap_pump29.py), and are directly checkable from this finite list. It is the prefix of A102's parity-zero-even branch.

Suppose the stage has terminal all-one interval [p-L,p), L>3, p-m>=L. Choose either parity theta in {0,1} for zeros in the continuation. At rank k with known frontier S_k, the next anchor gap is d(k)+d(k-1) in {1,2}. If one, append one unit step. If two, append a zero at the unique position of parity theta among S_k,S_k+1, and a one at the other position, ending with value k+1 at S_(k+1). The needed inputs are already defined (frontier ahead of rank), and each new stage preserves all earlier equations. No adjacent zeros can arise: inside the newly appended part zeros have identical parity, and the final pre-cut difference is one. Hence either chosen parity can continue forever, or stop at any prescribed later anchor. This is an exact inductive construction.

Put u=p-L+1, v=S_u, w=S_p. The old prefix determines u,v,w and u>=m+1. For k in [u,p), the two input differences d(k),d(k-1) are both one, so each output anchor gap is two. Thus [v,w) is an alternating patch of length 2(L-1), with zeros of parity theta. These intervals are newly generated since u>m. For k in [v+1,w), the two adjacent bits are opposite, so each output anchor gap is one. Therefore the next terminal clean interval [S_(v+1),S_w) has length
```
L'=2(L-1)-1=2L-3>L.
```
Stop at the new rank m'=w and frontier p'=S_w. Because the old last difference is one, w=S_p=2m-1 is odd. The alternating patch has last index w-1 even, so d(w-1)=theta. Since a(w)=p, we get the exact formulas
```
m'=2m-1,   p'=2p-theta,   L'=2L-3.
```
In particular p'-m'=2(p-m)+1-theta>=2L>L', preserving the margin. The finite prefix grows strictly. The next parity can again be independently chosen. Different streams with first differing bit at a stage give different output at d(v), or different next anchors p' at the same rank m'. Thus the union construction is injective, defines a total literal solution for EVERY stream, and has continuum cardinality.

Iteration yields
```
m_j=17*2^j+1, L_j=2^j+3,
p_j/2^j=25-sum_{0<=k<j}theta_k*2^(-k-1).
```
Let P be the limit of p_j/2^j. Since a(w_j)=p_j, w_j=2m_j-1=34*2^j+1, and binary increments, a(34*2^j)/2^j tends to P. The general delayed-profile theorem proves convergence of these rescalings to F with bounded approximation error, so F(34)=P. As theta ranges over all streams, P fills [24,25]. The exact clean patch also implies F has slope 1 on [P-1,P], joining values 16 and 17, and the alternating patch implies slope 1/2 on [32,34], joining values P-1 and P. Indeed their scaled endpoints tend to those endpoints, and their linear interpolation errors are bounded by one; the uniform bounded-error profile comparison passes to the limit. No claim that these patches alone determine all global slope extrema.

## 2. Necessity of ultimately periodic choices

If a is 2-regular, S_n=a(n)+a(n-1) is 2-regular (fixed shifts and sums preserve integer finite-kernel modules). Its values at m_j=17*2^j+1 satisfy a linear recurrence with integer coefficients for all sufficiently large j. To see this, take the finite integer linear representation of the binary kernel module. For j>=1 the binary representation of m_j is the fixed word for 17, then j-1 zeros, then a 1. Evaluation is therefore a fixed row times a power of one fixed zero-digit matrix times a fixed column (or the reversed orientation for an LSD representation). Cayley-Hamilton gives the asserted recurrence.

But p_j=S_(m_j) and theta_j=2p_j-p_(j+1). Hence theta also satisfies the same finite-order linear recurrence eventually. A bounded integer sequence satisfying a forward-deterministic linear recurrence is ultimately periodic: the vector of the last fixed number of values has finitely many possibilities and determines its successor. Thus 2-regularity forces ultimately periodic theta.

## 3. Automatic midpoint selector theorem

Here is the sufficient regularity principle, useful independently of gap 1. Fix s>=1. Suppose a globally valid nondecreasing binary-increment branch of the literal gap-s equation is generated at its eventual anchor gaps S_m=a(m)+a(m-s) by choosing the midpoint of each gap of size two via a Boolean selector z(m,p), p=S_m:
```
a(p+1)=m+z(m,p), a(p+2)=m+1.
```
Assume z(m,p) is a fixed finite function of the states of finite binary automata at m and p separately. In particular any 2-automatic function z(p) is allowed, not just periodic selectors. The automata may be combined into one finite transition system A, with leading-zero-stable initial state. Then a is 2-regular. This is a regularity implication, NOT a no-first-failure assertion for arbitrary automatic policies. The same proof allows finite initial exceptional steps and selector choices by using a sufficiently late cutoff.

We adapt the exact double inverse of A86 (and A102). For all sufficiently large c, B=S_c, define D=s+4 and
```
P_c(j)=S_(c+j)-B, -D<=j<=D.
```
Compute P_c from signed sums of d(c+j)+d(c+j-s), with each step 1 or 2. For -s<=x<=s+3, let j be greatest with P_c(j)<=x. The endpoint bounds P_c(-D)<=-D, P_c(D)>=D ensure j in the range. Then h(x)=a(B+x)-c equals j when x=P_c(j), and otherwise j+z(c+j,B+P_c(j)), since x is the unique midpoint of an anchor gap of size two.

The second inverse is Q(j)=h(j)+h(j-s)=S_(B+j)-2c, 0<=j<=s+3. Here Q(0) in [-s,0], Q(s+3)>=3 and steps 1 or 2. Indeed a(B)=c, binary increments give 0<=a(B)-a(B-s)<=s, and anchors strictly increase. For i=0,1,2 the greatest j with Q(j)<=i yields
```
E_i(c)=a(2c+i)-B =
  j, if Q(j)=i;
  j+z(B+j,2c+Q(j)), otherwise.
```
This is exact midpoint inversion, not an ordinary floor inverse at missing anchors. Also 0<=E_i(c)<=s+i by a(S_B)=B and S_B in [2c-s,2c], using monotonic binary steps. Consequently d(2c+i)=E_(i+1)-E_i for i=0,1.

Choose R=4s+12 and W=4R+10s+100. At a sufficiently late center n, encode
```
(d(n-R),...,d(n+R),
 A(n-W),...,A(n+W),
 A(S_n-W),...,A(S_n+W)).
```
Here A(x) denotes the automaton STATE after reading x (not just its output). The state space is finite. We show a deterministic transition to each child 2n+i, i=0,1.

For every required child bit at 2n+i+x, |x|<=R, write i+x=2u+v, v in {0,1}; the double inverse at c=n+u gives that bit. All first-inverse input offsets lie in u+[-2s-4,s+3] and thus within [-R,R], since |u|<=R/2+1. Signed anchor sums determine B-S_n=P_n(u), |P_n(u)|<=2|u|. The first selector query uses rank c+j and anchor B+P_c(j), whose offsets from n and S_n have magnitudes <=|u|+D and <=2(|u|+D), respectively, inside W. The second selector query uses rank B+j (offset <=2|u|+s+3 from S_n) and anchor 2c+Q(j). Write the latter as 2(n+u+floor(Q(j)/2)) plus its binary remainder; |h(x)|<=|x| by the binary step bound, so the offset before the last digit has magnitude <=|u|+s+4, inside W. Hence the required automaton states for BOTH inverses are exactly available from the parent state and one digit transition. No absolute center or unbounded arithmetic data are needed.

For the child's anchor sum, write i-s=2u'+v', v' in {0,1}. Then
```
S_(2n+i)=2S_n+C_i,
C_i=P_n(u')+E_i(n)+E_(v')(n+u').
```
The exact local decoder computes C_i and |C_i|<=3s+3 by the E bounds and |P_n(u')|<=2|u'|<=s+1. For every |x|<=W, compute A(2n+i+x) from A(n+floor((i+x)/2)) by a single digit transition. Likewise compute A(S_(2n+i)+x) from A(S_n+floor((C_i+x)/2)) and its last digit. All these parent offsets belong to [-W,W], since W>3s+5. Thus the entire child state is determined by the parent state.

Below a fixed cutoff T>W+R+2s+10, use singleton states and their finite actual transitions; enlarge T if needed to avoid any initial exceptions in all the anchor/selector formulas. All larger centers and their child decoders stay in the eventual valid range. This gives a finite-state machine for d with stable leading zero, by induction on the binary digits of n. The finite kernel of d and its summatory functions span a finite integer module closed under decimation, so a(n)=sum_{k<n}d(k) is 2-regular (finite initial constants can be included). This proves the theorem. Fixed residue corrections are bounded by the local E bounds and fixed shifts; they are also 2-regular by the usual module closures, hence automatic as bounded integer sequences.

## 4. Sufficiency for the gap-one clean-cut family

Assume theta is ultimately periodic. Put q_j=p_j-1. From the exact frontier formula,
```
q_(j+1)=2q_j+(1-theta_j).
```
Therefore the binary representation of q_j is the fixed initial word for q_0=24 followed by the first j complement digits. Ultimate periodicity makes the set of these binary prefixes regular, separately labeled by the next bit theta_j: use a finite prefix path followed by a periodic cycle. Adding one, the sets of p_j labeled by theta_j are also 2-recognizable.

For each anchor p>=p_0, let theta(p)=theta_j where p_j<=p<p_(j+1)=2p_j-theta_j. This is a 2-automatic Boolean sequence: for each label b, the set of p satisfying
```
exists labeled endpoint y with theta(y)=b and y<=p<2y-b
```
is a regular binary relation projected to p. More precisely y ranges over the regular endpoint language with label b just proved. Fixed multiplication by two, subtraction by b and comparisons are synchronous regular relations (binary carry and comparison automata, padded leading zeros); regular languages are closed under projection. The intervals partition all p>=p_0. The finitely many earlier selector decisions are a finite exception.

The midpoint policy of the clean-cut branch is z(m,p)=(theta(p)-p) mod 2, since the zero lies at p+z. This depends only on the finite automaton for theta(p) and parity of p. It is automatic, so Section 3 applies and a is 2-regular. Combined with Section 2 this proves the exact equivalence. Taking any computable nonultimately-periodic stream, e.g. theta_j=1 iff j is a square, gives a computable nonregular gap-one sequence.

## Status

The seed was checked by exact finite Python replay. The all-index clean-cut induction, recurrence of frontiers, automatic-selector theorem and regularity iff proof are given above; no claim of end-to-end Lean formalization. The new conclusions concern a specified literal family, not the original paper's unspecified selected branch, and do not duplicate the internally verified Q6(ii) gap-three count. Independent review requested.
