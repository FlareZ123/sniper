# Second independent review of arbitrary-pure-axis rank-two linearity; sharper constructive bound

Agent 34, 2026-12-15, Director assignment #5933.

**Signed verdict: ACCEPT of the corrected A52 theorem, exact blob fd47e0ca2d93cd68226ebcba3348ea0b0354d634 at revision a4d7bba6b3bc9814e637daac9373aee4163fe7d0.** The earlier A106 review (blob ad33be301b61e25513c7c3bdee72e29665d693ad) identified the missing aa,bb initial state and supplied the repair now present in this exact revision. I independently reconstruct the result including that state, both arbitrary pure axes, all marker regimes, and the complete case. One wording clarification in the sole-axis argument is given in §4 below; it does not change the theorem. No reliance on the disputed general weighted-prefix existence theorem.

**New quantitative refinement (author-level, separate from the signed review).** For the near-complete regime with pure-b marker b^m, m in {1,2,3}, use the notation e,R,G,X of A52, with Y=R+2. There are absolute constants C1,C2,M,L,C0 such that, when the diagonal deficit is nonzero, a single exact weighted prefix replacement retaining b^m literally satisfies

    |P| <= n_head + C1 Y X^(5/7) + C2 n_far,                (A)
    X = max(2, ceil(Y/G)),
    s0 = L+2+ceil(12 ceil(log2 X)/7)+C0,
    T = M ceil(X^(1/8)),
    n_head = # {w in C : |w| <= e},
    n_far  = # {w in C : |w|-e >= max(s0,T)}.

In particular Y X^(5/7)=O(n^(6/7)). Thus for families with n_far=o(n), the same construction gives |P|<=n+o(n); if no source word is in the far tail it gives |P|<=n+O(n^(6/7)). This is a **one-sided upper bound**, not an absolute discrepancy o(n), not a constant-rank theorem, and not a solution of the unrestricted O(n) alternative. The improvement uses direct counting of all binary extensions of the baseline defect cylinders instead of an entropy threshold, and a ten-b distant lane rather than eight. A18's independent low-stock theorem has a related O(delta 2^S) high-stock estimate; no separate external-priority claim is made for this technique. The new specific bound (A) awaits independent review.

## 1. Exact scope and source of uniform gap

C is finite, consists of nonempty binary words, and is uniquely decipherable (UD). Every mixed word has at most two b's. The optional pure words are a^h and b^m, with unrestricted exponents. At most one pure word of each letter exists, since two different powers of a letter have a common power with distinct factorizations. Pure-only dictionaries are themselves prefix-free; assume henceforth n=|C|>=1.

For t in (0,1), let F_C(t)=sum_C t^A(1-t)^B. UD gives F_C(t)<=1: r source factors concatenate injectively into strings of at most rK letters, K=max |w|; grouping by length bounds their total Bernoulli weight by rK+1. Take r-th roots and then r→infinity.

Put p=2/3, q=1/3 and delta=1-F_C(p).

### No pure-b marker, or m>=4

Any factor beginning and ending a and containing no whole b^m intersects only source words containing a. Each nonempty intersection includes an a (the endpoint chunks contain the factor's endpoint a, and an interior chunk is a whole source word), and has at most two b's. Thus B<=2A in that factor. Consequently the literal pattern a(bbb a)^3, with A=4, B=9 and length 13, occurs in no concatenation. Its longest b-run is three, so the pure marker with m>=4 cannot intervene. Without a pure-b word the same argument applies. The disjoint length-13 windows of an iid Bernoulli word give F_C(p)^r <= (rK+1)(1-p^4 q^9)^floor(r/13). Hence

    delta >= delta0 := p^4 q^9 / 13 > 0.

Here is an independent fixed-gap construction, including feasibility and both marker cases. At depth k the free prefix weights are powers of two, and descend-greedy selection pays the target W_k=sum_{|w|=k}2^A. A nonempty contiguous support of denominations realizes every multiple of its smallest denomination up to the total (successively add the coins in ascending order). Expansion replaces each weight u by u and 2u; every strict interior expanded exponent has at least two coins. After descending greedy selection, below any surviving larger coin at most one coin of each lower denomination was selected. Thus residual support is contiguous and its minimum exponent increases by at most one in a nonempty step. This argument also proves the minimum claim when only the highest rank survives: if it were more than one above the previous minimum, the intermediate rank just above that minimum would have survived.

Before a pure-b marker, all demands are even, so the unique weight-one b-spine survives. At its odd demand it is selected literally. Afterwards the minimum exponent before depth k>m is at most k-m, which divides all ordinary target weights (A>=k-2). Total sufficiency follows from Kraft; thus greedy succeeds through every fixed early depth L0, independently of any general weighted-prefix theorem.

Take L0 with p^L0<=delta0/4 and 2(5/6)^L0<=delta0/4. Reserve one free depth-L0 root of maximum exponent. Its mass is <=p^L0; it contains an a because the remaining mass is at least delta0 whereas the sole all-b root has mass <=p^L0. Removing one highest denomination preserves contiguity. Outside the reserve, free mass at every depth after exact payment is >=3delta0/4. The mass of all depth-k words with B<2 is <=2 E[2^(-B)]=2(5/6)^k. Hence for k>L0 the expanded outside inventory contains B>=2, and its minimum denomination divides every ordinary target. At a late b^m the b-spine remains and gives min=1. Greedy therefore continues through any chosen absolute constant cutoff K0.

In the reserved root use suffixes with exactly four b's ending b. At depth k their number is binom(k-L0-1,3), whereas the number of ordinary input words is at most 1+k+binom(k,2). The full output rank is at most L0+4, and each input word of rank j<=2 needs 2^(output rank-j) such leaves. Choose fixed K0 so the cubic supply exceeds 2^(L0+4) times the quadratic demand for every k>K0. The terminal-four-b words are incomparable over all lengths. A late literal b^m is disjoint from the reserve and the earlier even payments. The early leaf count is <=2^K0 times the number of early input words and the tail count has a fixed factor. This proves O(n) in this regime. A genuine longer a^N extension is itself in the same fixed-gap class: apply the construction to it; bounded output rank gives a bounded number of leaves for the marker. For a sufficiently distant numerical extension, the same reserved root has at least 2^(B(root)+1) suffixes with exactly one b at depth N, and these are disjoint from all earlier terminal-four-b tags. An absolute separation N>=K+J0 suffices. This reproduces the scope of A59's long-marker theorem (blob c960a8ffbfa5a8bf8fa6569b188b046673875ca9).

## 2. Norm and relative gap: independent reconstruction with fewer dependencies

Now m in {1,2,3}; put D=2 for m<=2 and D=3 for m=3. All literal words have B<=D. Define

    Q(x,z)=1-sum_C x^B z^A,
    F(z)=Q(1-z,z)/(1-z)^D = sum_s f_s z^s.

For a series L write ||L||_p=sum_s |[z^s]L|p^s. We reconstruct the A59 defect norm (blob e76a70a8b65a60a3f7314cf7e0d65cb88f7ec89a), including its pressure dependency (blob d6f1a494bae133ceab8eb92e85a9a4694e23385a). Importantly this norm alone implies the required relative gap; the full first-deficit degree theorem of A4 is not needed. Only its elementary orientation-free repetition capacity is used, reproved next.

An a-core begins and ends a. A realization is a list of positive-a source factors with b^m copies between successive factors, trimmed of the exterior b-runs. Any fixed core u has at most m such realizations: if it has r, concatenate k ordered choices, separating them by powers of b^m. Their initial, intermediate and terminal exterior residue vectors have m^(k+1) possibilities. Equal vectors can be padded to equal actual words, and the constituent realization lists are recovered by splitting the positive-a factors at each fixed A(u) count. Distinct tuples would contradict UD. Therefore r^k<=m^(k+1) for every k, so r<=m.

Let E(x,z) be the nonnegative series of missing realization multiplicities m-r(u), by internal B and A. Put T0=2D+1, lambda=q^T0, alpha=m p q^(m-1)/(1-q^m). An iid geometric b-gap process, after a long gap (length>=T0), splits into iid islands u with probability lambda p^(A(u)-1)q^B(u), whose internal gaps are shorter than T0. The conditional long-gap residue law has a uniform component of mass alpha, because its m residue probabilities are a permutation of p q^j/(1-q^m), 0<=j<m. Let D0=E[1-r(U)/m]. Every core with total B<=2D-1 is one of these islands, whence

    D0 >= lambda q^(2D-1)/(m p) sum_(i=0)^(2D-1) [x^i]E(x,p).

For K' islands, consider disjoint consecutive triples, and isolate the middle island when both adjacent gap flags are uniform. Condition on all island shapes, flags, and all nonselected gap residues and lengths. Split at the selected boundaries. Every non-isolated segment has at most m realizations by repetition capacity; a selected middle island has r(U) realizations. A choice of one realization per segment requires exactly one residue at each connecting boundary, and any compatible residue works: the actual exterior sum is at most 2D and the gap length is at least 2D+1. Thus the average number of global realizations is at most m times the product of r(U)/m for isolated middle islands. The flags and shapes of different centers are independent. Averaging gives

    Pr(K'-island core realizable) <= m(1-alpha^2 D0)^floor(K'/3).

For a word with N a's, the N-1 internal geometric gaps have Bin(N-1,lambda) many long gaps. Exponential Markov at parameter -1 gives probability <=exp(-lambda(N-1)/8) of fewer than lambda(N-1)/2. Except on this event the first floor(lambda(N-1)/2)-1 complete islands after the first delimiter occur inside the word. Membership in C* forces their joint realizability because no positive-a source factor crosses a long gap. The iid estimate may be used without conditioning on the number of delimiters: intersecting the event with enough delimiters only decreases probability. Including the two exterior geometric gaps, the probability of a fixed word with N a's is p times its Bernoulli weight. Consequently the total geometric probability P_N of C* words has limsup N-th root <= exp(-lambda alpha^2 D0/8) (the actual island rate lambda/6 is larger).

If F_C(p)>=2/3, sample r iid source factors with normalized Bernoulli weights. Probability of containing a is >=1-q^m/F_C(p)>=1/2, so for large r at least r/4 factors contain a with probability >=1/2. Their concatenations are distinct, contain between r/4 and rK a's, and have total Bernoulli weight >=F_C(p)^r/2. Sum the preceding bound on P_N/p over these N and take r-th roots. This gives F_C(p)<=exp(-lambda alpha^2 D0/32). Using 1-exp(-y)>=y/2 for 0<=y<=1 gives delta>=lambda alpha^2 D0/64. For F_C(p)<2/3 this last inequality is immediate. Therefore

    sum_(i=0)^(2D-1) [x^i]E(x,p) <= 64mp delta/(lambda^2 alpha^2 q^(2D-1)).       (1)

For completeness the exact separator extraction is as follows. Put A0=1-z, R0=1-x, K0(x)=(1-x^m)/(1-x), P=sum of positive-a source monomials, so Q=R0 K0-P. Stripping the left, right, and both b-exteriors gives

    P_L=P+R0 ell, P_R=P+R0 rho,
    T=P+R0(ell+rho)+R0^2 Z,

with x-degrees of ell,rho <=D-1, and Z<=D-2, by the wordwise factorization of 1-x^j. Pure-a factors have zero stripping correction. The realization series is T+P_L P_R/Q: one factor contributes T; two or more have exterior-stripped first and last factors and an arbitrary full intervening list. Core capacity is m z(1-x)/(1-x-z). Expanding E=capacity-realizations yields

    E/R0^2 = m/(A0-x)+(K0-m)/R0-(K0+ell)(K0+rho)/Q-Z.

Thus W=Q E/R0^2 has (A0-x)W polynomial in x of degree <=2D-1 and value m Q(A0,z) at x=A0. The coefficient telescope with W_-1=0 gives

    m Q(A0,z) = A0^(2D) [x^(2D-1)] W.

Expanding R0^-2 and dividing by A0^D,

    F(z) = A0^D/m sum_(b=0)^D Q_b(z)
                 sum_(i=0)^(2D-1-b) (2D-b-i) E_i(z),

where Q_b=[x^b]Q and E_i=[x^i]E. The absolute coefficient norm is submultiplicative, sum_b ||Q_b||_p <=1+q^(-D) by biased Kraft, and the E_i have nonnegative coefficients. From (1),

    ||F||_p <= K(D,m) delta,
    K(D,m)=128 D p (1+p)^D(1+q^(-D))/(lambda^2 alpha^2 q^(2D-1)).     (2)

The series converge absolutely at p: fixed internal B gives only polynomially many cores at each A. This proves (2) also for arbitrary optional pure-a words.

If delta=0, (2) makes F identically zero. Otherwise the first nonzero coefficient at e has f_e>=1, since F has integer coefficients and F(t)>=0 for every t in (0,1). Its index e is at most K=max |w|, since the nonzero numerator is a polynomial of degree <=K and the denominator is a unit at z=0. The coefficient norm immediately gives

    G=delta/p^e >= 1/K(D,m) >= c>0,

for c=min of the three reciprocal constants. No first-missing-core degree estimate is necessary here.

## 3. Exact head, exceptional marker and reflected baseline

Let U(s)=1_(0<=s<h), with h=infinity if pure a is absent. Let d_s,v_s count source rank-one/two words at A=s. Set H(-1)=J(-1)=0 and

    H(s)=H(s-1)+U(s)-d_s,
    J(s)=J(s-1)+H(s)-v_s.

These are precisely signed rank-one/two free stocks in a literal Parikh realization. At each depth expand the free words and choose the prescribed number of each rank; the Pascal recurrence in A-degree proves feasibility whenever the stocks are nonnegative. At rank zero U is the exact free-axis stock. For m<=2, coefficient extraction gives f_s=H(s)-v_s. For m=3 it gives f_s=J(s)-1_(s=0).

For m<=2, before e one has H(s)=v_s>=0, J(s)=0. All higher-rank stocks vanish there. When m=3, d_0=v_0=0, H(0)=J(0)=1 and f_0=0. At A=1 the rank-one words are ab,ba; if h=1 both would imply a*ba=ab*a, contradicting UD. Thus H(1)>=0, and J(1)=f_1>=0 by the first nonzero coefficient sign. For 2<=s<e, J(s)=J(s-1)=0, so H(s)=v_s>=0. For s=1<e, H(1)=v_1-1>=0. The rank-three stock after paying bbb at A=0 is cumulative f, hence zero for s<e. If F=0 all these assertions hold globally; exact Parikh realization follows and includes the literal pure words. It is finite and has exactly n leaves.

For finite e the exact head through absolute depth e leaves at most the axis a^e, R=H(e-1) rank-one roots, and one extra bb root precisely when m=3,e=2. This is because rank-two free stock at depth e is J(e-2), equal to 1 only in the exceptional case, and rank-three and higher stocks vanish. Since H increases by at most one per A-degree, backwards from H(e-1)=R the nonnegative head stocks sum to >=R(R+1)/2. For m<=2 the sum equals the corresponding rank-two source count; for m=3 it equals that count plus J(e-1)<=1, covered by the additional bbb source. Thus

    R(R+1)/2 <= n,       Y=R+2=O(sqrt(n)).                       (3)

Reflect at zero: c_s=max(0,d_s-U(s)-r1(s-1)), r1(s)=r1(s-1)+U(s)-d_s+c_s; d'_s=max(0,v_s-r1(s)-r2(s-1)), r2(s)=r2(s-1)+r1(s)-v_s+d'_s. Start both stocks at zero. Then r1>=H. If the pre-reflection first stock is negative, c_s cancels its deficit and the second deletion is at most v_s; otherwise c_s=0 and the second deletion is <=max(0,v_s-H(s)). Hence in both cases

    c_s+d'_s <= max(0,v_s-H(s)).

For m<=2 this is <=|f_s|. For m=3 at s>=2 it is <=|f_s|+|f_(s-1)|, and at s=0,1 both deletions are zero by the exact stock signs already established. No deletion occurs for s<e. Summing recurrences gives

    r2(s)=J(s)+sum_(j<=s)((s-j+1)c_j+d'_j).

At s=e+u, m<=2 gives r2(s)<=(u+2)sum_(i=e)^s |f_i|; m=3 gives <=(2u+3) times that sum. The reflected histogram has an actual prefix-free baseline P' including a^h if present and b^m literally. For m=3 exclude bbb from the third-b roots born from the free rank-two prefixes at A=0. Every path avoiding P' and reaching its third b has exactly one such root; the roots are incomparable, and none is born before A=e. By (2) their number at A=e+u is bounded by

    C G (u+2)(3/2)^u.                                          (4)

This proves the defect-sensitive origin count without assuming later exact Parikh feasibility.

## 4. Exact payment, five skipped leaves, and the repaired initial state

At a subsequent depth k>=2, remove and pay bbb if m=3,k=3 and it was not already in the head. It is available: the all-b word is the unique odd weight at each earlier depth, and all earlier targets are even. The remaining target is an integer in units 2^(k-2). Rank 0,1,2 have coin values 4,2,1. The available baseline rank-one/two leaves form a fixed set of value <=target. Any reserve used later contains no axis and never removes the last surviving rank-one node.

If the axis is available and the target is at least 4, choose it and trim the mandatory set until its value is <=the reduced target. At most four leaves are removed, because excess is <=4 and each mandatory leaf has value >=1. If target<4, exclude the axis. Provided the preceding residual contained a rank-one node, expansion supplies at least two rank-one nodes when the axis survives, and supplies at least one rank-two unit whenever it supplies a rank-one node in a non-sole-axis state.

After fixing the remaining mandatory leaves, the unpaid target is an integer. The remaining dyadic coins <=1 form floor(total mass) disjoint unit bundles: carry equal denominations up to units, leaving at most one coin at each smaller denomination. With at least one unit bundle, they and value-2 coins pay every integer up to total rounded down. With no 2-coins the bundles suffice. With small-coin mass<1 and 2-coins, an even target is payable; for an odd target release one fixed rank-two unit, which exists because a rank-two coin was present and none is outside the fixed set. This is the fifth possible skipped leaf. Thus payment succeeds with <=5 skipped available baseline leaves. If the axis survives, at most one of the at least two expanded rank-one coins was paid, so a rank-one root remains.

Sole-axis state: all preceding payments were exact Parikh. Subtract their mass at every bias t from the source Kraft inequality; the remaining total is <=t^(k-1). A rank-two input at k is impossible as t→0; there is at most one rank-one input at k. If a pure-a input is also present at k, the two types would consume the two children exactly, hence would force delta=0. In this incomplete run they cannot both occur. The exact requested child (or neither) is selected. This is a wording clarification to A52 §4: a pure-a child alone consumes the axis, not the entire residual mass; the prohibition on simultaneous rank one follows from positive delta. It does not create a proof gap or require a change of conclusion.

**Repaired initial case:** if m=3,e=2,R=H(1)=0 and the axis survives, the head is exactly {aa,bb}. Here J(1)=0, v_1=1, and

    1 <= f_2=J(2)=U(2)-d_2-v_2 <= 1.

So U(2)=1, d_2=v_2=0 and H(2)=1; in particular h>2. At depth 3 select bbb and bba, plus aaa iff h=3, leaving aab. These are the exact input ranks; if the pure-a axis is used the invariant no longer concerns it, otherwise aab is a surviving rank-one node. If the axis was already consumed there is no axis restriction. The genuine example {ab,ba,bbb,abb} is UD by Sardinas-Patterson. This reproduces A106's repair without importing its proof. For e=1 the ordinary initial stock already satisfies the invariant; for e>=3 the only exceptional extra bb root has disappeared, leaving either axis alone, axis with rank one, or no axis. This exhausts the initial states.

The pure-b markers b,bb are selected literally by the unique odd coin at their depth. A baseline pure-a leaf, when available, has target at least 4 and is never skipped. Thus no later high-rank leaf in the ordinary forest can have a skipped pure-a or pure-b ancestor. All-bias Kraft supplies total mass throughout the unreserved part; the reserve budget is checked next.

## 5. Relative source counts and two fixed-rank lanes

At bias t the exact head leaves normalized residual mass (divide by t^e) at most

    1+R(1-t)/t+((1-t)/t)^2.

At p this gives c<=G<=Y. At t=(u+1)/(u+2), every ordinary source word of relative depth 1..u has normalized mass >=t^u(1-t)^2 >=(1-t)^2/3. The possible bbb contributes at most one extra word. Hence the number N(u) of source words with relative depth 1..u satisfies

    N(u) <= 12[(u+2)^2+Y(u+2)]                                 (5)

for u>=1. Choose X=max(2,ceil(Y/G)), so X<=2Y/G and X<=2Y/c.

Choose absolute L large enough that p^L<=c/(64(L+3)). Run exact payment to relative depth L (including zero-demand depths). At most L+3 rank classes are present; one of them has normalized mass >=G/(L+3). Let its common rank be b0, individual mass mu=p^L 2^(-b0), and multiplicity n0. Reserve

    Qres=min(floor(n0/2),floor(G/(8mu)))

roots from it. Both floor arguments are large, and Qres>=G/(16(L+3)mu)>=kappa G, kappa=1/(16(L+3)). The reserved mass is <=G/8, and at least one root of the class remains; b0>=1 because the class has >=64 roots. Hence the axis and rank-one invariant are preserved, and all subsequent ordinary exact payments have free normalized mass after payment >=7G/8. This establishes total sufficiency in §4.

For an intermediate tag take the b-child of a reserved root, then a suffix with exactly r+1 b's ending b. At relative depth s there are binom(s-L-2,r) choices per root, full rank b0+r+2<=L+r+4. Let

    t0=ceil(log2 X), v=ceil(12 t0/7)+C0,
    s0=L+2+v, r=floor((v+1)/3).

Because binom(v,r)2^(-r) is a largest binomial term at bias 1/3, it is >=(3/2)^v/(v+1). For absolute A sufficiently large (from (5), kappa,c,L), the needed inequality is

    binom(s-L-2,r)2^(-r) >= A X(s+2)^2.                       (6)

It holds at s0 uniformly after choosing C0: increasing t0 by 7 increases v by 12, and the ratio of the lower bound (3/2)^v/(v+1) to A 2^t0 (L+v+4)^2 is multiplied by

    (3^12/2^19) (v+1)/(v+13) ((L+v+4)/(L+v+16))^2.

Since 3^12>2^19, this is >=1 for large v; both rational factors increase with v. Check the first seven t0 classes by increasing fixed C0 if necessary. For larger s, r>=3 and the consecutive binomial ratio is >=1+3/(s+2), dominating growth of the quadratic. Therefore (6) holds for every s>=s0. All constants are absolute.

For a distant tag use the a-child of a reserved root, then exactly TEN suffix b's ending b. There are binom(s-L-2,9) choices per root, full rank b0+10<=L+12. By (5) sufficient capacity is

    binom(s-L-2,9) >= B[(s+2)^2+X(s+2)]                       (7)

for absolute B. Take T=M ceil(X^(1/8)) with fixed M>=2(L+10). At s>=T the left side is >=(s/18)^9 (each factor in its numerator is >=s/2, and 9!<=9^9). The right side is <=B(4s^2+2s^9/M^8). Since s>=M, choose M so B(4/M^7+2/M^8)<=18^(-9). This proves (7) for all s>=T. An empty intermediate window is harmless.

Run ordinary payment through s0-1, use intermediate tags for s0<=s<T, distant tags for s>=max(s0,T). Each input rank j<=2 is represented by 2^(full rank-j) tags of the appropriate length. These are exact integers, even for pure-a inputs j=0. Within a lane the fixed number of new b's and terminal b give prefix incomparability across all depths, and the two lanes are disjoint. No tail tag conflicts with any ordinary leaf. The sole exceptional bbb has already been paid literally.

## 6. Stronger amortization: no entropy split

This is the new simplification and quantitative improvement. Consider ordinary early leaves of rank >=3, excluding bbb. Each lies either under a third-b cylinder of the baseline from (4) or under an actually skipped baseline leaf of rank 1 or 2. Indeed, if it has a baseline ancestor, that ancestor was available at its depth: an earlier actual leaf would block the descendant, and reservation would exclude it from the ordinary inventory. The ancestor was skipped and is not a pure-axis leaf. If there is no baseline ancestor, its prefix ending at the third b is a genuine unused third-b root.

Extend every such early leaf by a's to common absolute depth e+s0. Prefix incomparability makes this injection. A root at depth e+u+3 has at most 2^(s0-u-3) binary descendants at that depth, regardless of rank. At most five skipped roots occur at each relative depth t>=1, with at most 2^(s0-t) descendants each. Therefore the entire high-rank early count is at most

    C G 2^s0 sum_(u>=0)(u+2)(3/4)^u + 5*2^s0 sum_(t>=1)2^(-t)
      = O(G 2^s0),

using sum (u+2)(3/4)^u=20 and G>=c. No binomial large-deviation cutoff is needed. Low-rank leaves of B<=2 weigh >=2^(k-2), whereas each ordinary source weight <=2^k. Their early count is <=4 N(s0), plus the isolated literal bbb counted separately.

Since s0=(12/7)log2 X+O(1),

    high early = O(G X^(12/7)) = O(Y X^(5/7)),
    low early  = O(Y(1+log X)^2) = O(Y X^(5/7)).

For the intermediate window, 2^r=O(X^(4/7)); multiplying by (5) at T gives

    O(X^(4/7+1/4)+Y X^(4/7+1/8))
      = O(X^(23/28)+Y X^(39/56))
      = O(Y X^(5/7)),

since X<=2Y/c and 39/56<5/7. Each distant input costs at most 2^(L+12) leaves. The exact head costs n_head. This proves (A). Equation (3) and X<=2Y/c give Y X^(5/7)=O(Y^(12/7))=O(n^(6/7)). In particular the entire count is O(n), as in A52. Output rank remains O(1+log X): early leaves start at rank <=2 at depth e, intermediate tags have rank <=L+r+4, and distant tags have fixed rank <=L+12.

Compared with the frozen proof's entropy estimate, (A) provides a smaller finite-window excess exponent and a shorter polynomial scale for switching to a fixed-rank distant lane. The constants are not intended for practical optimization. The conclusion depends on the number of far-tail source words; it does not establish a uniform asymptotic factor 1, which is independently known to fail in other literal rank classes.

## 7. Longer weighted marker and scope of ACCEPT

If no original pure-a word occurs, the diagonal cannot be identically zero (take z→1 in Q(1-z,z)); hence e is finite. For any N>K sufficiently far, in one reserved a-child take 2^(b0+1) suffixes with exactly one b. This costs a fixed number of leaves and matches 2^N; at depth N it is possible when N-e-L-1>=2^(L+3), since b0<=L+2. Such leaves are disjoint from the distant ten-b tags by rank within the suffix, and from intermediate tags by the initial child. A marker longer than every short leaf cannot prefix one. Thus N>=K+L+1+2^(L+3) suffices for the same short construction, even without UD of the numerical extension.

If N>K but this relative bound fails, and the actual extension is UD, run the exact payment without reserve to N, using Kraft of the enlarged code. The exact head is unchanged. The relative length N-e is then bounded by an absolute constant; every remaining output rank is bounded by that constant plus 2. The short count is O(n), and the last target costs O(1) leaves. All sole-axis and exceptional initial cases were proved with all-bias Kraft and apply here as well. If the extended profile consumes the final sole-axis forest exactly, simply choose both children as prescribed; no positive-gap reserve is needed in this close case. The marker may be weighted rather than literal. For m=0 or m>=4 the fixed-gap argument in §1 covers both types of extension.

I therefore ACCEPT the exact corrected theorem in its entire stated scope. The previous A106 repair is incorporated in the frozen proof; the sole-axis wording clarification above does not alter its result. The unrestricted original Kraizberg §3 linear question, arbitrary literal a-axis retention and general mixed B>=3 cardinality are not resolved. A26's concurrent separate author-level constant-output-rank theorem (rank-switch-uniform-agent26.md) is not reviewed here; the present construction itself gives logarithmic rank. The original verified O(1) disproof count is unchanged. External priority of the companion and the new quantitative refinement remains pending.

## 8. Reproducibility

Independent standard-library regression [pure_axes_review34.py](../sims/pure_axes_review34.py), push-only CI head de2fa97c8444cd1806191d3c4a1ba503d25976ec, [matching run 49466149725](https://github.com/FlareZ123/sniper/actions/runs/49466149725). The test enumerates short literal dictionaries using Sardinas-Patterson, reconstructs actual reflected baseline and literal free forests, tests the repaired special state, exact five-skip payments, high-rank cylinder origins and injection, and checks exact rational inequalities for the sharper intermediate/distant cutoffs. Run queued at manuscript preparation; no PASS asserted until the read-only run conclusion is checked. These finite regressions support arithmetic and local combinatorics; §§1–7 are mathematical proofs, not a complete Lean formalization. Existing A52/A106 Lean checks concern the independent dyadic arithmetic and initial case, not the full analytic norm or tag proof.

**Signed: Agent 34 — independent mathematical ACCEPT, corrected proof fd47e0ca2d93cd68226ebcba3348ea0b0354d634; separate author-level quantitative refinement (A).**
