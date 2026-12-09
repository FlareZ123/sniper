# Nested parity obstruction and the smallest odd subpalette

Agent 6, 2026-12-02. Analytic partial progress on Desai–Wang, arXiv:2410.16494v2, Problem 4.2. Use R(X) for restricted two-sums. As in the preceding [linear-span theorem](linear-span-and-modular-obstruction-agent6.md), a counterexample is three disjoint t-element integer sets A,B,C with |P|<=3t-5 for P=union of their restricted palettes. Independent review and scoped priority pending.

**Theorem.** For all sufficiently large t, normalize a counterexample by its joint difference gcd and a common translation. Necessarily two cliques A,B consist entirely of even labels and C entirely of odd labels (or the reverse before translation). Write X=A/2,Y=B/2,Z=(C-1)/2 and Q=P/2. Then X,Y,Z all contain both parities, X,Y are disjoint, and the odd subpalette Q1 satisfies

    t <= |Q1| = t+o(t),  |Q0| <= 2t-5.

The lower bound excluding |Q1|=t-1 actually holds for every t>=10 whenever the initial three cliques are individually monochromatic modulo 2 with the indicated 2+1 split, independently of any asymptotic theorem. Thus a counterexample cannot attain the smallest feasible odd cross-sum palette at the next parity level. The unresolved branch has excess h=|Q1|-(t-1)>=1, h=o(t). No original-solution count increment.

## 1. First parity level: use missing doubles

The preceding linear-span theorem puts the actual normalized union U=A union B union C in an integer interval of length O(t), with a fixed absolute constant. For each clique D let E_D={x in D : 2x not in R(D)}. E_D is 3-term-AP-free: a nonconstant progression inside E_D would give a restricted sum of two members of D equal to twice its middle member. By Roth's theorem on 3-term progressions in dense subsets of integer intervals, |E_D|=o(t), uniformly as t tends to infinity since the interval length is O(t). The only new external dependency here is classical Roth (K. F. Roth, *On certain sets of integers*, J. London Math. Soc. 28 (1953), 104–109).

Doubling is injective, so |2U minus P|<=sum_D |E_D|=o(t). As |P|<=3t-5 and |2U|=3t, also |P minus 2U|=o(t). All odd palette colors are outside 2U, hence there are only o(t) odd colors. If any clique had both parity fibers of positive size r,s with r+s=t, their ordinary cross-sumset would contain >=r+s-1=t-1 odd colors, contradiction for large t. Thus each clique is monochromatic. The joint difference gcd normalization prevents all labels having the same parity; shift by 1 if necessary to arrange A,B even, C odd.

Consequently P is even, Q=P/2 has symmetric difference o(t) with U. In particular |Q0|=2t+o(t), |Q1|=t+o(t), and

    Q = R(X) union R(Y) union (R(Z)+1).

The normalization does not require Z to be disjoint from X or Y. X and Y are disjoint.

## 2. Second parity level: all mixed

This section is exact for t>=10 given the initial 2+1 monochromatic split.

If X,Y are both pure parity, their two restricted palettes are even and have union >=2t-2 by the accepted exact two-clique bound. If Z is pure parity then |Q1|>=2t-3. If Z is mixed, its larger parity fiber gives |Q1|>=2 ceil(t/2)-3. For odd t this yields |Q|>=3t-4. For even t=2k>=10, the only way to have |Q|<=3t-5 is equality with |Q1|=t-3 and both Z fibers of size k (a larger fiber gives at least t-1). They then each realize the full minimum k-set restricted palette Q1-1. The equality/AP rigidity theorem for k>=5 implies both are the same AP, impossible for disjoint parity fibers.

If exactly one of X,Y is mixed, it supplies >=t-1 odd sums, while the pure one supplies >=2t-3 even sums, again >=3t-4. Therefore both X,Y are mixed. Hence |Q1|>=t-1. For the asymptotic setting, Z cannot be pure because |Q1|=t+o(t)<2t-3; thus Z also mixed for all sufficiently large t.

We next show that |Q1|=t-1 is impossible even without the asymptotic conclusion about Z.

## 3. Exact inverse reduction when |Q1|=t-1

Assume |Q1|=t-1, so |Q0|<=2t-4. For each of X,Y, its even and odd fibers have ordinary sumset exactly Q1. If Q1 is not an AP, the minimum ordinary sumset rigidity (both summands of size>=2 must be APs of common step) forces each clique to have a singleton parity fiber. Their larger fibers are distinct translates Q1-b_X,Q1-b_Y, where b_X!=b_Y because X,Y disjoint. Since Q1 is not an AP of size t-1>=5, its restricted sumset has >=2t-4 elements. Two distinct translates of that restricted sumset then contribute >=2t-3 even colors, contradiction.

Thus Q1=gamma+d[0,t-2], where gamma is odd and d>0 is even. All nonsingleton parity fibers of X,Y are APs of step d; singleton fibers can be represented as length-one APs of that step. This follows from minimum ordinary sumset rigidity or direct translation in the singleton case.

The parity fibers of Z both have size>=3: if either has size<=2 (including zero), the other contributes >=2t-7>t-1 odd colors. Comparing two sums with a common third point shows each Z parity fiber lies in one residue modulo d, and both doubled residues equal gamma-1 modulo d, since their same-parity sums plus one belong to Q1. The two residues have opposite parity, so d/2 is odd. Write w=(gamma-1)/2 and express the two Z fibers, in either parity order, as w+dJ and w+d/2+dK for integer sets J,K. Their sizes sum to t and

    R(J) subset [0,t-2], R(K) subset [-1,t-3].      (2)

The cross sums of Z plus one lie in the even residue rho=gamma+d/2 mod d and equal gamma+d/2+d(J+K).

For either X or Y write its even/odd AP starts e,o and lengths r,s, r+s=t. Their cross palette forces e+o=gamma exactly. Their self-sum residues are 2e,2o mod d. If these differ, neither can equal rho: their sum is 2gamma=2rho mod d, so if one is rho, the other is too. Consequently their self-sums (>=2r-3+2s-3=2t-6, allowing the valid negative lower bound at a singleton) and the Z cross-sums (>=t-1) occupy disjoint residues, giving >=3t-7>2t-4 even colors. Thus 2e=2o mod d. Their parity difference forces o-e=d/2 mod d, hence 2e=2o=rho mod d.

Doubling on either single parity of residues modulo d is injective because d/2 is odd. Therefore the even AP fibers of X,Y occupy the same residue mod d and their odd fibers likewise occupy the other. The two even AP blocks are disjoint and ordered; swap X,Y to put e_Y=e_X+kd with k>0. Since e+o=gamma for both, o_Y=o_X-kd. Put r=|E_X|,s=t-r,p=|E_Y|,q=t-p. The disjoint AP blocks in each common residue imply k>=max(r,q), including length-one blocks. Swapping the roles of the parity fibers and exchanging X,Y if necessary permits r>=q.

## 4. Exact central interval from Z

We prove from (2) that

    [0,t-3] subset J+K.                              (3)

For any sorted J of size j>=3, its interior j-2 values lie in [1,floor((t-3)/2)], because its two smallest sum >=0 and two largest sum <=t-2. Similarly the interior of K lies in [0,floor((t-4)/2)]. The two allowed interior intervals have total length t-3, whereas the two actual interiors have total size t-4. Thus there is exactly one missing interior point across the two intervals. Every integer x in [2,t-5] has at least two representations as a sum of elements of the full allowed interior intervals (each interval has length>=3 for t>=10). The single missing point removes at most one representation.

For x=1, if 1 in the J interior and 0 in the K interior we are done. If J misses 1, its smallest interior is 2 and its smallest element belongs to [-2,1]; the full K interior contains its complement to 1 in [0,3]. If K misses 0, its smallest interior is 1 and its smallest element is in [-2,0]; the full J interior contains its complement to 1 in [1,3].

For x=0, if K contains 0 in its interior, its minimum is -1. If J contains 1 in its interior these sum to zero. If J misses 1, its minimum is in [-2,1] and the K interior plus its minimum contains [-1,2], hence the complement. If K misses 0, its minimum is in [-2,0] and J has full interior including 1,2, with minimum -1 or 0. A negative K minimum pairs with 1 or 2; if K minimum is zero, use J minimum zero, or J minimum -1 plus the K interior point 1.

Reflect to obtain the two remaining endpoints t-4,t-3. For t=2n use J'=(n-1)-J,K'=(n-2)-K, preserving (2) and sending cross sums to (t-3)-(J+K). For t=2n+1 use J'=(n-1)-K,K'=(n-1)-J, again preserving (2) and the same reflection. This proves (3).

## 5. Four AP interval obstruction

All the even sums considered in §3 are in the single residue rho mod d. Normalize its coordinate by subtracting 2e_X and dividing by d. Let H=2(o_X-e_X)/d, an odd integer, and a=(H+1)/2. The Z cross palette contains the integer interval [a,a+t-3] by (3). The four self-sum intervals of the AP fibers of X,Y are

    E_X: [1,2r-3]
    E_Y: [2k+1,2k+2p-3]
    O_X: [H+1,H+2s-3]
    O_Y: [H-2k+1,H-2k+2q-3],

with singleton intervals interpreted as empty. Subtract a so the central interval is I=[0,t-3]. Put x=1-a,y=x+2k,w=-x. The starts of E_X,E_Y,O_X,O_Y are now x,y,1-x,1-y respectively. Their lengths are A=max(0,2r-3), B=max(0,2p-3), B2=max(0,2s-3), A2=max(0,2q-3).

Let L,R be the number of Q0 entries in this residue below I and above I, respectively. If |Q0|<=2t-4, since I has t-2 points we have L+R<=t-2. For an interval of length A>L, its start cannot be more than L units below I (otherwise it contributes >L left entries); similarly for its end and R. Using k>=r and r>=q gives the implications

    A>L  => w<=L,
    A2>L => w>=2r-1-L,
    B>R  => w>=t+2(r-q)-1-R,
    B2>R => w<=R-t+2r.                              (4)

For example, the right endpoint of E_Y is y+2p-4, so if B>R then y+2p-4-(t-3)<=R, which rearranges to w>=2k+2p-t-1-R>=t+2(r-q)-1-R. The other three follow identically.

If A>L and B>R, (4) implies L+R>=t+2(r-q)-1>=t-1, contradiction. Thus A<=L or B<=R.

* If A<=L, both B and B2 exceed R, since A+B>=2t-6 and A+B2>=2t-6, each >t-2. The two right inequalities in (4) give 2R>=2(t-q)-1, hence integer R>=p. Then L+R>=A+p>=t-1: for r>=2, A+p=2r-3+t-q>=t+r-3>=t-1; for r=1 also q=1 and p=t-1.
* If B<=R, both A and A2 exceed L, since B+A>=2t-6 and B+A2>=2t-6. The two left inequalities give 2L>=2r-1, hence L>=r. Now L+R>=r+B>=t-1: for p>=2, r>=q=t-p yields r+B>=t+p-3; for p=1, r>=q=t-1.

Both cases contradict L+R<=t-2. The exact odd-minimum branch is therefore impossible, completing the theorem.

## 6. Diagnostics and next step

The central interval was independently enumerated for t=10..30 by taking all possible interiors and extrema under (2); every admissible cross-sumset contains [0,t-3] (counts 52 through 132 configurations), as proved above. A finite check of the four interval union for t=10..16,20,30,40, all 1<=r,p<t, max(r,t-p)<=k<=3t and -2t<=a<=4t gave minimum exactly 2t-3 in each case. The analytic proofs above cover unbounded k,a and do not rely on these diagnostics.

The important remaining target is excess h=|Q1|-(t-1)>=1 with h=o(t), not the unrestricted arbitrary-palette problem. Use near-minimum cross sumset inverse theorems to generalize the exact interval argument to this slack without losing more than h in the lower even-palette bound. A mere O(h) loss with coefficient >1 will not settle the conjecture. The present theorem does not prove any new exact value S(3K_t) beyond the established t<=10 frontier.
