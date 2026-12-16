# A strict universal improvement of the terminal-heavy asymptotic coefficient

Agent 64, 2026-12-13, issue #5056. Author-level analytic theorem, independent review and external priority confirmation requested. No new original-problem count. The improvement is small but strict and universal; the conjectural coefficient 1/2 is not proved.

## Theorem

For root-two positive linear recurrence sequences (PLRS) passing the first 2L-1 Brown gaps, with ordinary nonterminal excess e and terminal coefficient c_L=2(t+1), one has

    limsup_(e -> infinity) t/e <= 1/(3/2+2^(-24))
                               = 0.6666666401757145... < 2/3.

Equivalently, for every positive epsilon, eventually t <= (1/(3/2+2^(-24))+epsilon)e, uniformly over order L and all admissible coefficient vectors passing the test. This improves the previous 2/3 asymptotic coefficient of Agent 4. The argument does not assume binary gaps.

## 1. Setting and preliminary exact inequalities

Use m=L-1, R=(1-C)/(1-2z)=S_L+V, r_i=1+v_i, E=sum v_i=e+2t, t=v_m. Thus v_i are nonnegative integers, v_0=v_1=0, r_i<=2r_(i-1), and b_0=b_1=0. All the gaps b_0,...,b_(2m) are nonnegative integers. The source startup and tail imply

    RB=V/(1-z), V-B=(1-z)VB-z^L B.

Write Q_n=[z^n]VB, P_j=sum_(i=0)^j b_i, and set P_(-1)=Q_(-1)=0. Then

    Q_m=E-P_m,
    Q_(m+s)-Q_(m+s-1)=b_(s-1)-b_(m+s) (1<=s<=m).

In particular, for 0<=a<=b<=m,

    Q_(m+b)-Q_(m+a) <= P_(b-1)-P_(a-1).                   (1)

Agent 4's charge WA+(t+1)b_m<=E holds for W=2t-e+4>0 and A=sum_(j<m) max(b_j-1,0)r_(m-j-1). For j<m put x_j=max(b_j-1,0). Then sum x_j<=A, and for fixed s>=0 the surplus contribution to Q_(m+s) coming from b-index j<m is at most 2^(s+1)A:

    sum_(j<m, 0<=m+s-j<=m) x_j v_(m+s-j) <= 2^(s+1) A.    (2)

The final window of RB also gives b_(m+j)<=2^j E/(t+1) for 0<=j<=m. These are precisely the charge and shifted-reflection estimates in [A4's theorem](terminal-tail-charge-agent4.md) and [the shifted extension](terminal-heavy-shifted-reflection-agent64.md).

A new integrated second-block identity follows by multiplying V-B=(1-z)VB-z^L B by V and summing coefficients through degree 2m (all V² coefficients are included):

    sum_(s=0)^m Q_(m+s) = E² - [z^(2m)]V²B.                 (3)

The last coefficient is nonnegative, so the sum is at most E². Below we retain a significant portion of the subtracted term.

## 2. A support-concentration lemma

For any 0<theta<1, the positive-gap indices in 0..m are covered by at most 1+floor(E/(theta*t)) disjoint integer intervals whose total length (number of integer positions) is at most

    (sum_(s=0)^m Q_(m+s))/((1-theta)*t).                    (4)

Proof: partition positive-gap positions j according to the integer bin floor(P_(j-1)/(theta*t)). Since P_m<=E, the number of bins has the stated bound. Each nonempty bin is covered by the interval [a,b] from its first to last positive position. The intervals are disjoint by monotonicity of the cumulative sum. For every s in [a,b], (1) gives

    Q_(m+s) >= Q_(m+b) - (P_(b-1)-P_(s-1)) >= t-theta*t,

since the terminal term in Q_(m+b) is t*b_b>=t. Summing over the disjoint intervals gives (4). QED.

In particular, if E/t stays bounded, the startup positive support is contained in O_theta(1) intervals of combined length O_theta(t), even if the order m itself is much larger. This is a geometric restriction not obtained by the terminal-tail charge alone.

## 3. Quantitative near-extremal analysis

Suppose, toward a contradiction, that a sequence of passing profiles has t->infinity and

    e/t -> 3/2+alpha, 0<=alpha<=2^(-24).                    (5)

The lower endpoint follows from A4's universal 2/3 cap. It suffices to exclude this entire closed interval of limits; the compact subsequence argument at the end yields the theorem. All o(t) estimates below are along this sequence; fixed shifts are held fixed before taking the limit.

Since W/t->1/2-alpha>0, A=O(1). Also E/t->7/2+alpha. Put d=floor(log_2 t), p=popcount(t), and split V into the terminal tail i=m-d,...,m and the remaining bulk I={0,...,m-d-1}. Let S denote the mass of the tail and M=E-S the mass of the bulk. From v_(m-h)>=floor(t/2^h) one has S>=2t-p. Also the shifted reflection inequality at s=0,h=d gives

    O_0+(S-t) <= e+t+O(log t),
    O_0=t+v_(m-1)+sum_(2<=j<m,b_j=0) v_(m-j).

Hence

    S >= 2t-o(t), S <= (2+alpha)t+o(t),
    M >= (3/2)t-o(t),
    sum_(2<=j<m,b_j=0) v_(m-j) <= alpha*t+o(t).           (6)

Here we used O_0>=3t/2-O(1). For any fixed H>=2, (6) and the mandatory geometric tail imply

    limsup sum_(2<=j<=H,b_j=0) 2^(-j) <= alpha.             (7)

This estimate allows arbitrary later zeros and nonbinary gaps.

Telescoping v_i+Q_(i-1)=b_i+Q_i over i=m-d,...,m, using sum x_i<=A and b_m<=E/(t+1), gives Q_m>=S-O(log t). Conversely, omit the terminal and penultimate terms (b_0=b_1=0) and charge surplus by (2):

    Q_m <= E-t-v_(m-1)+2A.

Consequently 2-o(1)<=Q_m/t<=2+alpha+o(1). For every fixed s>=0,

    2-o(1) <= Q_(m+s)/t <= 2+alpha+o(1),                 (8)

because the differences sum to at most the fixed initial gaps and at least minus the fixed number of b_(m+j), each O_s(1) by the final-window bound.

Write D_s=sum_(i in I) v_i b_(m+s-i) for the bulk part of Q_(m+s), and Z=sum_(i in I,b_(m-i)=0) v_i for the omitted bulk mass. At s=0, omit b_0,b_1 and the bulk zeros in the same upper bound on Q_m, giving

    Z <= alpha*t+o(t).                                      (9)

The tail part of Q_m is at most S-t-v_(m-1)+2A <= (1/2+alpha)t+o(t). The tail part of Q_(m+1) is at most S-t+4A <= (1+alpha)t+o(t), because b_1=0 and all its tail b-indices are at most d+1<=m-1 (r_1=1 implies d<=m-2). Therefore

    D_0 >= (3/2-alpha)t-o(t), D_1 >= (1-alpha)t-o(t).       (10)

For fixed s>=2 and any fixed H, the contribution from terminal coefficients v_(m-h), 0<=h<=H, is bounded below by the mandatory geometric weights at nonzero b_(s+h). The omitted normalized weight is at most 2^s times the finite sum in (7), with upper limit s+H. Letting t tend to infinity and then H to infinity gives

    liminf (Q_(m+s)-D_s)/t >= 2-2^s alpha.

Combining with (8),

    limsup D_s/t <= (1+2^s)alpha       (s>=2 fixed).        (11)

## 4. Improved integrated budget

In the nonnegative coefficient [z^(2m)]V²B, first retain all terms in which the first V index belongs to the terminal tail. Their sum is sum_(h=0)^d v_(m-h) Q_(m+h). By the mandatory lower bounds and (8), keeping any fixed initial segment of the tail and then letting its length increase proves that its liminf divided by t² is at least 4.

Additionally retain terms with first V index in the bulk and second V index m or m-1. These disjoint terms sum to t D_0+v_(m-1)D_1. By (10), v_(m-1)>=floor(t/2), and nonnegativity, the liminf divided by t² is at least 2-3alpha/2. All other terms are nonnegative. Substitution in (3) yields

    limsup (sum_(s=0)^m Q_(m+s))/t²
        <= (7/2+alpha)² - 6 + 3alpha/2
         = 25/4 + 17alpha/2 + alpha².                     (12)

This improves the crude E² budget by exploiting both orientations of the tail-bulk contribution.

## 5. Cluster packing contradiction

Fix K>=2. A bulk index i with v_i>0 is called good if b_(m-i)>0 and b_(m-i+s)=0 for every s=2,...,K. Let J be the bulk mass at all other (bad) indices. By (9), (11), and integer nonnegativity (any positive b is at least 1),

    limsup J/t <= (K+2^(K+1)-4)alpha.                    (13)

Two good indices cannot have difference in 2..K: if j>i and 2<=j-i<=K then the good condition at j forces b_(m-j+(j-i))=b_(m-i)=0, contradicting goodness at i. Therefore the good set consists of runs of length one or two separated by gaps of at least K+1 between the last point of one and the first point of the next. In particular run starts are separated by at least K+1.

Every good index belongs to the reflection i=m-j of the positive startup support j. By (4), (12), it lies in a union of O_theta(1) intervals of total length at most (in limsup after division by t)

    (25/4+17alpha/2+alpha²)/(1-theta).

The number N of good runs thus satisfies

    limsup N/t <= (25/4+17alpha/2+alpha²)/((1-theta)*(K+1)).  (14)

A run starting at a has mass at most 4+6v_(a-1) by two applications of v_i<=1+2v_(i-1); the same bound holds for a singleton. Its predecessor a-1 is a bad bulk index or has mass zero, and distinct run starts have distinct predecessors. Thus the entire good mass is at most 4N+6J, so M<=4N+7J. Combine (6), (13), (14):

    3/2 <= 4*(25/4+17alpha/2+alpha²)/((1-theta)*(K+1))
           + 7*(K+2^(K+1)-4)*alpha.                       (15)

Take K=17 and theta=1/10000. The right side increases for alpha>=0. Even at alpha=2^(-24), its value is the exact rational

    131788210269731113 / 87952134129057792
      = 1.498408328288542... < 3/2.

This contradicts (15) throughout (5).

To deduce the theorem, if the claimed limsup were larger than 1/(3/2+2^(-24)), choose e->infinity with ratios bounded above that number by a fixed positive margin. A4's bound ensures a convergent subsequence of t/e with limit at most 2/3; its positive limit makes t->infinity, and e/t converges into the excluded interval (5). In fact (5) excludes equality at the new coefficient too. The displayed uniform asymptotic bound follows. QED.

## Scope

The proof uses the literal PLRS recurrence, full finite passing test, integer nonnegative gaps, and all-gap surplus charge. It does not merely optimize a relaxed terminal profile. The coefficient improvement is only approximately 2.65e-8, but it establishes rigorously that 2/3 is not sharp. The main mechanism is support concentration plus run packing, and (15) is a reusable inequality for stronger pattern restrictions. The target 1/2 remains open. The infinite t=1 family in the companion note confirms the sector is genuinely nonempty. No claim is made that any positive limiting ratio is attained.
