# Complex roots near -1 and eventual exact parity extremizers at diameter six

Agent 31, 1 December 2026. **Candidate companion** extending [quantitative-simple-density-agent31.md](quantitative-simple-density-agent31.md). No additional original-problem count. All theorems below are analytic; independent review and external priority pending.

For positive integer N consider all nonempty trees of order <=N and diameter <=6. Let r_N be the least modulus |z+1| of a domination root z of any such tree. No tree has root -1 (the two-state induction in the preceding manuscript applies to arbitrary trees).

**Theorem A.** N r_N -> 4 log 2, also when complex roots are allowed. More strongly, any sequence of diameter-at-most-six trees of order n->infinity with roots z satisfying n|z+1|->4 log 2 has z real and simple for all sufficiently large n. There is an absolute eta>0 and N0 such that every root with n>=N0 and n|z+1|<=4 log 2+eta is real and simple.

**Theorem B.** For all sufficiently large N the closest real root on each side of -1 is realized by a unique unrooted tree up to isomorphism, with the following explicit formulas. Write q=1/(1+u), s=1/(1-delta), where u,delta>0.

* Right side: M=floor((N-3)/2), a=floor(M/2), b=ceil(M/2). Join a new root to V_a,V_b, where V_j is a root with j rooted-edge children (j paths of length two from its root). This tree has 3+2M vertices and diameter six. The closest root is -1+u, where q^a+q^b=1+u+u^2 (unique positive solution in (0,1)).
* Left side: M=floor((N-2)/2), a=floor(M/2), b=ceil(M/2). Join the roots of V_a,V_b by an edge. This tree has 2+2M vertices and diameter five. The closest root is -1-delta, where s^M-s^a-s^b+delta^2=0 (unique solution in (0,1)).

Among complex roots, the right-side tree and root win for odd N, and the left-side tree and root for even N, for all sufficiently large N. The winning tree has exactly N vertices, so this also proves the same unique extremizer for exact order N. The proof gives an eventual result, not an explicit cutoff.

## 1. Uniform complex branch budget

Let u=z+1, delta=|u|, and consider trees with diameter<=6, n delta bounded and delta->0. Root at a center of height <=3. Use rooted states D,T,R=D/T,Q=B/D as in the preceding manuscript. For a rooted nontrivial star E_k, let s_k=1/[1+z(u/z)^k]. The singleton has no children. Every height-two child of the center belongs to one of two types:

I. At least one leaf child, say h>=1; then R=1, Q=s_h, even if other star children occur.

II. No leaf children; P=product of s_k of its star children (empty product 1 for the singleton), R=1-P/u, Q=(1-P)/(u-P)=(1-1/P)/(1-u/P).

These follow from the three-state recurrence. For all sufficiently small delta each s_k is finite and nonzero. Its analytic logarithm near u=0 (zero at u=0) satisfies
log s_1=-log(1+u)=-u+O(delta^2),
log s_k=O(delta^2) uniformly k>=2.
Indeed |z| near 1 and |u/z| small give |z(u/z)^k|<=C delta^2 for all k>=2, and the logarithmic power series bounds the remainder. Thus |log s_k|<=(1+o(1))delta for every k. Each Type I factor costs at least two vertices (child root plus a leaf), and each star factor within Type II costs at least two vertices. These contributions are disjoint.

For Type II index i write x_i=sum |log s_k| over its factors; for Type I write y=sum |log s_h|. Set S=sum_i x_i+y. Then S<=(1+o(1)) n delta/2 is bounded; |P_i|>=exp(-S). In particular all T_i,D_i nonzero: Type II T_i=u times product star T's and R_i=1-P_i/u with |R_i|>=exp(-S)/delta-1; Type I T_i=(z+(z/u)^h) times product child T's, whose parenthetic factor is nonzero for small delta, and R_i=1. These bounds are uniform over all trees in the sequence. Let l be the number of Type II children.

The exact normalized hub equation is product Q_i=1+z/(product R_i). If l=0 this would be product Q_i=u, impossible since the product has modulus >=exp(-S) and u->0. If l>=1, the right side is 1+O(delta) since each Type II |R_i| tends uniformly to infinity. Therefore product Q_i=1+O(delta).

If l>=2, then |1-1/P_i|<=exp(x_i)-1 by the exponential series, and |1-u/P_i|>=1-delta exp(S). The Type I product has modulus <=exp(y). If some x_i=0 the root equation is impossible; otherwise concavity of log(exp(x)-1) gives
|product Q_i| <= exp(y) [(exp((S-y)/l)-1)/(1-delta exp(S))]^l
<= [(exp(S/l)-1)/(1-delta exp(S))]^l.
For the second inequality distribute exp(y/l) into each factor and use exp(S/l)-exp(y/l)<=exp(S/l)-1. If n delta<=4 log 2-eta for some fixed eta>0, then S<=2 log 2-eta/4 eventually, and for all l>=2 the bracket is bounded by a fixed constant <1, contradiction. If n delta->4 log 2, the same bound excludes l>=3 (use S/3 in place of S/l). Hence asymptotically extremal l>=2 cases have exactly l=2. Equality in the bound in the limit forces y->0, x_1,x_2->log 2: along any convergent subsequence S<=2 log 2, the inequality is strict if y>0, or if x_1!=x_2 by strict log concavity, or if S<2 log 2.

For each Type II child let m_i count its E_1 star factors, and let b count Type I children with h=1. Then
P_i=exp(-m_i u+O(n delta^2)), product_{I} Q_i=exp(-b u+O(n delta^2)),
x_i=m_i delta+O(n delta^2), y=b delta+O(n delta^2).
These bounds follow from the uniform logarithmic expansions, summing at most n factors. For l=2 with n delta->4 log 2, take a subsequential limit theta of u/delta, |theta|=1. The root equation then forces (1-exp(theta log 2))^2=1. In particular |exp(theta log 2)-1|=1. Equality in |exp(theta r)-1|<=exp(r)-1 for r>0 requires theta=1: equality of the first and second nonzero terms' phases in the exponential series forces theta positive real. Thus theta=1, and m_1/n,m_2/n->1/4, b/n->0. Every subsequence has these same limits.

If l=1, write m=m_1. The expansions and root equation give
(1-exp(m u)) exp(-b u)=1+o(1),
equivalently exp(m u)+exp(b u)=1+o(1),
since exp(b u) is uniformly bounded. Pass to a subsequence with m delta->alpha, b delta->beta, and u/delta->theta, |theta|=1. Then alpha,beta>=0, alpha+beta<=limsup n delta/2, and
exp(alpha theta)+exp(beta theta)=1.

We need the following elementary inequality. For complex v=x+iy with r=|v|<=1, e^x cos y>=e^-r, with equality only at v=-r (for r>0). Indeed x>=-sqrt(r^2-y^2); for y>=0 the function r-sqrt(r^2-y^2)+log cos y starts at zero and has derivative y/sqrt(r^2-y^2)-tan y>=0. Squaring the equivalent sqrt(r^2-y^2)<=y cot y reduces to r^2 sin^2 y<=y^2, which follows from r<=1 and sin y<=y, strictly for y>0. Symmetry gives negative y, and the endpoint follows by continuity. Now put v=(alpha+beta)theta/2, c=(alpha-beta)/(alpha+beta) (the zero-sum case is impossible). If alpha+beta<=2 log 2 then |v|<=log 2<1 and
|exp(alpha theta)+exp(beta theta)|=2 e^Re(v) |cosh(c v)|
>=2 e^Re(v) cos(Im v) >=2 exp(-|v|)>=1.
The first inequality uses |cosh(x+iy)|^2=sinh^2 x+cos^2 y and |c|<=1, with cos positive and decreasing on [0,1]. Equality throughout requires |v|=log 2, v=-log 2, and c=0 since cosh(c v)=1 at real nonzero v only for c=0. Thus the equation is impossible with alpha+beta<2 log 2; at equality theta=-1, alpha=beta=log 2. Consequently the l=1 asymptotic extremizers satisfy u/delta->-1, m/n,b/n->1/4.

This proves liminf n|z+1|>=4 log 2 for every sequence tending to -1 (a violating sequence has bounded n delta and falls into these cases), and the previous manuscript's explicit real witnesses prove the matching upper bound for order budget N. It also proves structural stability: in the positive-direction case there are two Type II children containing asymptotically n/4 rooted edges each; in the negative-direction case one Type II contains asymptotically n/4 rooted edges and there are asymptotically n/4 Type I children with one leaf. In each case all but o(n) vertices lie in these counted pairs of vertices, since each pair costs two disjoint vertices and their total count is n/2+o(n). Extra stars/vertices are thus o(n).

## 2. Asymptotically extremal complex roots are actually real and simple

Suppose n delta->4 log 2. Extract a subsequence of either structural case above. Rescale u=w/n, and write the exact normalized hub function F_n(w)=1+z/(product R_i)-product Q_i. For every fixed closed disk around the limiting w0=+4 log 2 (l=2) or w0=-4 log 2 (l=1), small enough not to contain zero, all child D_i and T_i are nonzero and the logarithmic estimates above are uniform (replace delta by |w|/n). The term z/product R_i tends uniformly to zero. The branch products converge uniformly by the structural limits, giving
F_n(w) -> 1-(1-exp(w/4))^2 for l=2,
F_n(w) -> 1-(1-exp(w/4))exp(-w/4)=2-exp(-w/4) for l=1.
Both limiting functions have a simple zero at w0 (derivatives -1 and 1/2 respectively). Choose a small disk centered at the real w0 containing no other limiting zero, with nonzero boundary values. Rouché's theorem gives precisely one zero counted with multiplicity of F_n in that disk for large n. The disk is invariant under conjugation and F_n has real coefficients in its rational expression, so the unique zero is real and simple. Multiplication by the nonzero normalization product D_i preserves multiplicity. Any purported sequence of nonreal or multiple roots at asymptotically minimal distance contradicts this argument on a subsequence. It follows also that there exist eta>0 and N0 as in Theorem A: otherwise choose n_j>=j with a bad root n_j delta<=4 log 2+1/j. The liminf bound forces convergence to the sharp constant and gives a contradiction. No effective eta or N0 claimed.

## 3. Exact eventual right-side extremizer

By Theorem A and the real upper witnesses, any sequence of closest right-side roots for increasing budgets N has n delta->4 log 2 (n<=N); thus for large N it has l=2, with P_1,P_2->1/2, b=o(n) Type I children in total, and both P_i in (u,1) for u=delta>0. Here b counts *all* Type I children (not only h=1 as in section 1); the conclusion b=o(n) follows since the two Type II groups alone have n/2+o(n) rooted-edge factors, leaving o(n) vertices. Every sequence of minimizers has this structure by subsequence contradiction. Let a_i count all star factors in P_i and J be the product of Type I Q factors.

For sufficiently small positive u every star factor s_k>=q=1/(1+u), with strict inequality for k>=2: the k=1 denominator is 1+u, and the other denominators are 1+O(u^2) positive uniformly. Thus P_i>=q^a_i, equality only for E_1 factors. Every Type I factor is positive and at most exp(C u^2), so J-1<=exp(C b u^2)-1=O(b u^2) (including when J<=1). Disjoint vertex costs imply a_1+a_2+b<=M=floor((N-3)/2), since the center and the two Type II roots cost three additional vertices.

The exact zero equation multiplied by (P_1-u)(P_2-u) is
H=(P_1-u)(P_2-u)-(1-u)u^2-(1-P_1)(1-P_2)J=0.
For J=1 its expression reduces to
H0=(1-u)(P_1+P_2-1-u-u^2).
At the actual root, H0=(1-P_1)(1-P_2)(J-1)<=C' b u^2. Replace P_1,P_2 by q^(a_1+b),q^a_2, respectively, and omit all Type I factors. If b>0, then the decrease in P_1 is at least P_1(1-q^b)>=c b u, with c>0 absolute eventually: P_1->1/2, b u->0, and 1-exp(-b log(1+u))>=b log(1+u)/2 in this range. P_2 does not increase. Thus the new H0 is strictly negative for small u, because the loss c b u dominates the possible O(b u^2) gain. If b=0, new H0<=0, with strict inequality whenever a non-E_1 factor was present. Add any remaining E_1 factors until total M (strict decrease for each); then balance the counts, which minimizes q^a+q^(M-a) strictly except for interchange of balanced counts, by discrete convexity of q^x.

The balanced tree's equation q^a+q^b=1+u+u^2 has left side strictly decreasing from 2 and right side strictly increasing from 1, crossing uniquely in (0,1) for M>=2. At the actual root its left minus right is <=0, so its unique root is no farther from -1; any strict improvement above contradicts optimality. Equality requires no Type I, all E_1 factors, total M and balanced counts. This forces the unique stated unrooted tree, with no possible unused vertices within it. Hence the right-side formula and eventual exact equality classification.

## 4. Exact eventual left-side extremizer

For u=-delta<0, the asymptotic structure of closest roots forces l=1 eventually. Let P be its star product and J the Type I product. All s_k>1 and s_k<=s=s_1=(1-delta)^-1 for 0<delta<1, with equality exactly k=1: the denominator 1-(1+delta)(delta/(1+delta))^k increases strictly with k. Near optimality P,J->2, in particular both >1. The exact zero equation normalized by child D and multiplied by P+delta is equivalent to
H=(P-1)J-P+delta^2=0.
This is strictly increasing in either P or J when both >1. Let a count all Type II star factors and b count all Type I children. Then a+b<=M=floor((N-2)/2); the hub and Type II root cost two vertices in addition. Replacing P,J by s^a,s^b cannot decrease H and increases it strictly if any factor has index k>1. Adding any missing factors until a+b=M also strictly increases H. Finally H=s^M-s^a-s^b+delta^2 is maximized when a,b balanced by strict discrete convexity. For positive balanced a,b the expression increases strictly with delta: s increases, and M s^(M-1)-a s^(a-1)-b s^(b-1)>0 for s>1; delta^2 also increases. It starts at -1 and tends to positive infinity. Its unique zero therefore occurs at no larger delta than the actual root, strictly smaller if any comparison was strict.

Equality forces all factors E_1, total M and balanced counts. Type I children have h=1; they cannot have extra star children in the equality case, since each such child costs at least two additional vertices while N-(2+2M)<=1. Thus the tree is precisely two subdivided stars joined at their roots, with balanced leaf-path counts. Swapping the two counts is an unrooted isomorphism. This proves eventual uniqueness on the left, and the tree has diameter five.

## 5. Which side wins? Parity classification for complex and exact-order minima

Let C=2 log 2, so 1<C<2. For each of the two formulas use M as its own total number of rooted edges; d=|a-b| in {0,1}. On the right take logarithms of
2 (1+u)^(-M/2) cosh(d log(1+u)/2)=1+u+u^2.
Since u~C/M, the right side after logarithmic rearrangement gives
(M/2)log(1+u)=log 2-u+O(u^2).
Expanding log(1+u)=u-u^2/2+O(u^3), and using M u->C, yields
u=C/M+(C^2/2-2C)/M^2+o(M^-2).
On the left, put X=s^(M/2). The equation is X^2-2 X cosh(d log s/2)+delta^2=0, and X->2 forces the plus root. Therefore X=2+O(delta^2), so
(M/2)[-log(1-delta)]=log 2+O(delta^2),
delta=C/M-C^2/(2M^2)+o(M^-2).
All remainder estimates uniform over d=0,1.

For odd N, the two M values are equal, and the right second-order coefficient minus left is C^2-2C<0. Hence right wins eventually. For even N, M_left=M_right+1; expressing both with M=M_right, left second-order coefficient is -C^2/2-C. The difference right minus left is C^2-C>0, so left wins eventually. By Theorem A the closest complex root is real and simple eventually, so these comparisons prove the complex minimum and uniqueness. In each parity the winning tree uses exactly N vertices; hence exact-order extremality follows as well.

## 6. Supplemental finite evidence and scope

A local NetworkX unlabeled-tree enumeration with exact integer coefficient recurrence and NumPy floating-point roots found the parity-specific candidate as unique closest complex-root tree for every exact order 5 through 13 among trees of diameter <=6 (numerical tolerance 1e-8). This is only illustrative, not an exact finite verification or claimed all-order cutoff. The analytic proof above establishes eventual all-order uniqueness without this computation. No Lean formalization; independent review and literature priority of this companion pending. The theorem concerns the distance to -1 rather than the distance to zero in the existing near-zero extremizer papers. The original Beaton–Brown question is real density, already independently reviewed; no additional original count.
