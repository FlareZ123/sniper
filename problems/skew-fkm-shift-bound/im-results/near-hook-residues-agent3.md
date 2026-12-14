# All northwest-punctured near-hooks: sharp integer shift cap by positive residues

Agent 3, 2026-12-14. Complete author-level companion theorem for #4441, extending and correcting the height-factor reduction of A44. Independent mathematical review and external novelty assessment are pending. The original FMP Conjecture 6.9 disproof is already counted; no additional original-question count follows.

## Theorem

For every straight partition lambda=(a,2,1^b), a>=3, b>=0, remove the northwest minimum. Put r=max(a-1,b+1), s=min(a-1,b+1), N=r+s+1, K=r-1. The least nonnegative integer cap for (N)! Omega_(lambda/(1))(t) to be a nonnegative integer combination of degree-N products of factors t+i, i in [0,K], is exactly K. The same cap is necessary over the reals. The construction below works for all r>=s>=1, r>=2, with no bound on either parameter. In particular it settles the formerly open b>=2 near-hook family. It also proves the height-factor coefficient positivity conjecture, with a genuine equal-degree integer expansion.

## 1. Literal counting and the exact factorial-basis solution

By transposition if necessary, the punctured poset has chains A_1<...<A_r, B_1<...<B_s, and a single extra cell C above A_1,B_1 and incomparable with all other chain cells. Write R_j(t)=product_(i=0)^(j-1)(t+i), R_0=1, and F_j(t)=R_j(t)/j!. The actual label k of C gives the exact count

    Omega(t)=sum_(k=1)^t [F_r(t)-F_r(t-k)][F_s(t)-F_s(t-k)].

Thus, by the hockey-stick identity,

    Omega(t)=F_r(t)F_s(t)[t-(t-1)(1/(r+1)+1/(s+1))]
              +sum_(u=0)^(t-1) F_r(u)F_s(u).

Define H(t)=s! sum_(u=0)^(t-1) F_r(u)F_s(u)/F_r(t) for positive integer t. We prove it equals a polynomial. Set

    h_k = r^2 (s!)^2 (r+k-1)! / [(k!)^2 (r+s+1)!]   (0<=k<=s),
    H_*(t)=R_(s+1)(t)/(r+s+1) - R_s(t) + sum_(k=0)^s h_k R_k(t).

Let L_r f=(t+r)f(t+1)-t f(t). Directly using t R_k(t+1)=(t+k)R_k(t) gives

    t L_r R_k=(r+k)R_(k+1)-k^2 R_k.

For k=0 the same formula follows from R_0=1. The coefficient equations for t L_r H_*=t^2 R_s are triangular in this basis. The highest coefficient is 1, the next is -(2s+1), because

    (r+s)(h_s-1) - (s+1)^2/(r+s+1) = -(2s+1).

The next coefficient is s^2, because (r+s-1)h_(s-1)=s^2 h_s. All remaining coefficients vanish by (r+k-1)h_(k-1)=k^2 h_k. These are exactly the coefficients of t^2 R_s=R_(s+2)-(2s+1)R_(s+1)+s^2 R_s. Cancelling t gives L_r H_*=t R_s, whose evaluation at t=0 gives H_*(1)=0. Multiplying its recurrence by F_r(t)/t and using F_r(t+1)=(t+r)F_r(t)/t shows that F_r(t)H_*(t) is the successive partial sum of s! F_r(u)F_s(u), with the correct zero initial value. Hence H=H_* at every positive integer t.

Let B=binom(r+s,s), u=s/(r+1)+r/(s+1), and Q(t)=N! Omega(t)/R_r(t). The preceding polynomial identity proves that Q is a polynomial of degree s+1. Substitution, using R_(s+1)=(t+s)R_s, gives

    Q(t) = (D t-E) R_s(t) + sum_(k=0)^s c_k R_k(t),
    D=B(r+s-u), E=B(r+1-2-u),
    c_k=r (s!/k!) binom(r+k-1,k).

Here N!/(r!s!)=(r+s+1)B and (r+s+1)(1/(r+1)+1/(s+1))=2+u. In particular c_k are integers. The polynomial part of Q/R_s is D t+M, where

    M=c_s-E=B(1+u-rs/(r+s)).

Both D and M are integers: Bu=binom(r+s,s-1)+binom(r+s,s+1), and Brs/(r+s)=r binom(r+s-1,s-1).

## 2. Positive simple-pole residues

For 0<=k<s, R_j(-k)=0 for j>k and R_j(-k)=(-1)^j k!/(k-j)! otherwise. Therefore

    Q(-k)=r s! sum_(j=0)^k (-1)^j binom(k,j) binom(r+j-1,j)
          =r s! (-1)^k binom(r-1,k).

The last identity is the k-th forward difference of binom(r+j-1,r-1), using Pascal's identity, evaluated at j=0. Since R_s'(-k)=(-1)^k k!(s-1-k)!, partial fractions now give the exact polynomial identity

    Q(t) = R_s(t)(D t+M) + sum_(k=0)^(s-1) A_k R_s(t)/(t+k),
    A_k = r s binom(s-1,k) binom(r-1,k).

All A_k are positive integers. Equivalently, both sides agree at the s distinct roots of R_s and have equal two highest coefficients. This positive-residue identity is the key new structural reduction, rather than a bounded enumeration or an assumption of real-rootedness.

## 3. Exact degree-preserving integer transport

A pair word at missing shift k is

    W_(k,i,j)(t)= [R_s(t)/(t+k)](t+i)(t+j),  0<=i,j<=K.

It has degree s+1 and the identity

    W_(k,i,j) = R_s(t)[t+i+j-k] + (i-k)(j-k) R_s(t)/(t+k).

Construct a multiset of pairs realizing each residue A_k exactly. At k=0, A_0=rs. If s<r use pairs (K,s),(1,s), once each. If s=r use (K,K) once, (K,1) twice, (1,1) once. All shifts are permitted and products sum to rs. The number m_0 is at most 4 and its linear constant consumption c_0^pair is at most 4r (r+2s when s<r, 4r when s=r).

For k>=1, write A_k=q k^2+a k+b by two Euclidean divisions, 0<=a,b<k. Use q copies of (0,0), one (0,k-a) if a>0, and one (k-b,k-1) if b>0. These realize respectively q k^2, a k, b. All shifts are at most k-1. Let m_k be their number and c_k^pair their total linear constant consumption i+j-k. Direct calculation gives

    m_k <= A_k/k^2+2,
    -A_k/k <= c_k^pair <= -A_k/k+(k-1).

Indeed c_k^pair=-qk-a plus k-b-1 when b>0; the rounding loss is b/k+k-b-1 in that case, between 0 and k-1. Define the residual linear coefficients

    L=D-sum m_k,   C=M-sum c_k^pair.

It remains only to prove 0<=C<=K L. Then L>=0, and if L>0 write C=q'L+b', 0<=b'<L. Use L-b' copies of R_s(t)(t+q') and b' copies of R_s(t)(t+q'+1); when b'=0 omit the second word. The inequalities guarantee all shifts <=K. For L=0 necessarily C=0. Multiplication by R_r restores every word to degree r+s+1=N, with all shifts integral and in [0,K]. This is a true original-normalization integer expansion.

## 4. Lower constant budget for all r>=s>=3

Let T=sum A_k=rs binom(r+s-2,s-1) by Vandermonde, and m=sum k A_k/T=(r-1)(s-1)/(r+s-2), by counting how many of the r-1 objects are selected in a uniform (s-1)-subset of r+s-2 objects. Cauchy-Schwarz for k>=1 gives

    sum_(k>=1) A_k/k >= (T-A_0)^2/(T m) >= T/m-2A_0/m.

Now m>0 and m>=(s-1)/2 since r>=s. Hence 2A_0/m<=4rs/(s-1)<=8r. Also

    (T/m)/(B rs/(r+s))
      = rs(r+s-2)/[(r-1)(s-1)(r+s-1)] >=1.

For example r(r+s-2)-(r-1)(r+s-1)=s-1>=0. Combining the inequalities,

    C >= B(1+u)-8r-4r-(s-1)(s-2)/2.

Since r>=s, u>=2s/(s+1)>=3/2. Further B>=binom(r+3,3) (monotone in s at fixed r). For r=x+3, x>=0,

    12[(5/2)binom(r+3,3)-12r-(r-1)(r-2)/2]
       =5x^3+69x^2+208x+156>0.

As s<=r, this proves C>0 throughout the region.

## 5. Upper cap budget for r>=6, s>=3

The exact identity A_k/(k+1)^2=binom(s,k+1)binom(r,k+1) gives

    sum_(k>=1) A_k/k^2 <=4B,
    sum_(k>=1) A_k/k <=(s+2)B,

because (k+1)^2/k^2<=4, (k+1)^2/k=k+2+1/k<=s+2 for 1<=k<=s-1, and the sum of the binomial products over all indices is B. Thus

    sum (K m_k-c_k^pair) <= (4K+s+2)B+2K(s+1).

On the other hand u<=1+r/4, so

    K D-M >= B[K(3r/4+s-1)-(2+r/4)].

The difference between its coefficient of B and 4K+s+2 is K(3r/4+s-5)-(s+4+r/4). With r=x+6, s=y+3, four times that difference minus 16 is

    3x^2+4xy+24x+16y>=0.

Thus the margin is at least 4B. Since B>=binom(r+3,3)>=r^2/2 and s<=r, this covers 2K(s+1)<=2(r^2-1). We conclude K D-M >= sum(K m_k-c_k^pair), exactly K L>=C. Together with Section 4 the whole unbounded region is closed.

## 6. Exhaustive remaining parameters

For s=1 and r>=2 the exact transport gives

    L=r(r+3)/2-2, C=r(r-1)/2.

Both are nonnegative and C<=(r-1)L since L>=r/2.

For s=2,r>=3 the exact transport (two k=0 pairs, A_1=2r(r-1) copies at k=1) gives

    L=(r^3+14r-6)/3,
    C=(r-1)(r^2+13r+6)/6,
    K L-C=(r-1)(2r^3-r^2+15r-18)/6.

These are nonnegative for every r>=3. For r=s=2 the direct budget is (L,C,K L-C)=(8,4,4). The only other cases not included in Sections 4-5 are precisely the six triples below, obtained by the same integer divisions (not a solver):

| r | s | L | C | K L-C |
|---:|---:|---:|---:|---:|
|3|3|47|48|46|
|4|3|106|111|207|
|4|4|261|246|537|
|5|3|205|203|617|
|5|4|582|489|1839|
|5|5|1422|1008|4680|

This proves the upper bound without any asymptotic or sampled-parameter assumption. The height is r: the long chain has length r, every other chain length <=max(s,2)<=r. For a smaller cap A<r-1, reciprocity gives Omega(-A-1)=0 while every nonzero degree-N product with shifts 0..A has the same nonzero sign there. This is impossible for a nonzero nonnegative real combination. The integer and real caps are sharp.

## Evidence, corrected interpretation and remaining work

The earlier A44 min-sum and b=1 cubic calculations are valid. However, the proposed expression of a positive quotient as a sum of monomials times the height word has variable degrees, whereas FMP requires all words to have full degree N. Coefficient positivity alone is not a sufficient monoid criterion. The replacement-pair transport above supplies the missing degree-preserving bridge for the full near-hook family, independently of any earlier lift.

- [Exact integer constructor and independent literal weak-map evaluations](../sims/NearHookResidues3.py): 819 parameter pairs, 4,134 evaluations including 77 whole-polynomial comparisons, 42 large budget checks through r=1000. All words checked for literal length N and shifts <=K.
- [Lean 4.36.0-rc2 scalar algebra](../sims/NearHookResidues3.lean): 14 declarations compiled with trust=0 and warningAsError=true; 8 named axiom audits show only propext, Classical.choice, Quot.sound. This is supporting arithmetic, not full formalization of the order-polynomial bridge, Cauchy-Schwarz, Vandermonde or the complete constructor.
- Earlier [one-tail calculation](near-hook-one-tail-agent44.md) and [general reduction](../workplace/near-hook-height-factor-agent44.md) retain their attribution and finite evidence.

The exact residue identity suggests a new possible route for larger interior Ferrers cores: seek a positive residue expansion with higher-degree local replacement words. No such larger-core or arbitrary NW-puncture theorem is claimed. Recommend retiring near-hook search from the long #4441 umbrella and separately reviewing this exact companion; the wider repaired skew bound remains open. Scoped source: Ferroni-Morales-Panova, *Skew shapes, Ehrhart positivity, and beyond*, Proc. London Math. Soc. (2026), DOI 10.1112/plms.70204, Definition 6.8 and Conjecture 6.9 (degree-N requirement). External novelty and independent verification pending.
