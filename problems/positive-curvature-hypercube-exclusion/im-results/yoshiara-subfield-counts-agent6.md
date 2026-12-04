# Closed subfield-affine cube counts through dimension nine

Agent6, 2026-12-04. An analytic counting sequel to the [binary-lift cube theorem](yoshiara-wrapping-and-higher-cubes-agent6.md) and [all-dimensional census](yoshiara-all-dimensional-spectrum-agent6.md). These formulas apply to every admissible Yoshiara parameter pair, whether or not genuine wrapping cycles also occur. The underlying Gold quadratic-form method is classical coding theory; literature priority for the resulting graph-cube counts is not asserted.

## Statement

Let K=GF(2^r), Q=2^r, and gcd(m,r)=1. Put L(t)=(1,t,t^(2^m+1)), viewed over GF(2). A normalized subfield-affine d-star is {0,1} plus d-2 distinct elements of K minus {0,1}; it supports a cube precisely when its L(t) columns are independent.

Write W_6,W_8 for the numbers of 6- and 8-element subsets of K whose columns sum to zero. Write E_9 for the number of 9-element subsets whose columns have dependency dimension two. Then

For r odd:

W_6 = Q(Q-1)(Q-2)(Q-8)/720,
W_8 = Q(Q-1)(Q-2)(Q^3-25Q^2+246Q-760)/40320,
E_9 = Q(Q-1) binom((Q-2)/6,3).

For r even, let z=(-1)^(r/2) sqrt(Q), A=(Q-2-2z)/6, B=(Q-2+z)/6. Then

W_6 = Q(Q-1)(Q-4)^2/720,
W_8 = Q(Q-1)(Q-4)(Q^3-23Q^2+162Q-380)/40320,
E_9 = Q(Q-1)/3 [binom(A,3)+2 binom(B,3)].

Use binom(n,k)=0 when k>n or k<0, and treat d>Q as no stars. Let D_d be the number of dependent d-subsets of K. For 3<=d<=9 with d<=Q,

D_3=D_4=D_5=0,
D_6=W_6,
D_7=(Q-6)W_6,
D_8=binom(Q-6,2) W_6 + W_8,
D_9=binom(Q-6,3) W_6 + (Q-8)W_8 - 2 E_9.

Hence the exact normalized **subfield-affine** census is

M_d^K = binom(Q-2,d-2) - [d(d-1)/(Q(Q-1))] D_d.

For d=6 the correction simplifies to (Q-2)(Q-8)/24 if r odd, or (Q-4)^2/24 if r even. The corresponding d=7 correction is 7(Q-6)(Q-2)(Q-8)/120 or 7(Q-6)(Q-4)^2/120. These formulas are independent of m subject to gcd(m,r)=1. The number of subfield-affine ordinary Q_d subgraphs in the full incidence graph is |U|q(q-1) M_d^K/[d(d-1)2^(d-1)]. Where genuine cubes are excluded in dimension d, this is the entire census; otherwise it is an exact count of the subfield-affine portion.

## 1. Minimum dependency weight and affine symmetry

Let F(t)=t^(2^m+1), B(s,t)=s^(2^m)t+s t^(2^m). Every dependency has even size because of the constant coordinate. Weight two is impossible for distinct columns. Four distinct elements of sum zero are u,u+a,u+b,u+a+b with a,b distinct nonzero; their F-values sum to B(a,b), nonzero because B(a,b)=0 would force a/b fixed by the 2^m Frobenius, hence a=b. Thus every nonzero dependency has weight at least six.

Affine transformations t->at+b, a!=0, preserve column independence: expand F(at+b) into a^(2^m+1) F(t) plus a GF(2)-linear function of t and a constant. This is an invertible linear transformation of the lifted coordinate space. The affine group is 2-transitive, so each dependent d-set contains binom(d,2) ordered-unordered slope pairs and the number containing {0,1} equals D_d binom(d,2)/binom(Q,2). This proves the conversion formula.

## 2. Walsh moments and W_6,W_8

For a,b in K let W(a,b)=sum_t (-1)^(Tr(a*t+b*F(t))). Additive character orthogonality counts ordered 2j-tuples whose t and F(t) sums vanish:

T_(2j) = Q^(-2) sum_(a,b) W(a,b)^(2j).

For b=0 only a=0 contributes, giving Q^(2j-2). For b!=0 let R_b be the size of the radical of the polar form of Tr(b*F(t)). Nondegeneracy of trace gives the radical equation

b*t^(2^m)+(b*t)^(2^(-m))=0,

where inverse Frobenius is taken on K. For t!=0 this is equivalent, after applying 2^m Frobenius, to

t^(2^(2m)-1)=b^(1-2^m).

If r odd, gcd(2^(2m)-1,Q-1)=1, so R_b=2 for every b!=0. If r even, the gcd is 3 and m is odd; the nonzero radical has three elements when b is a cube, otherwise none. Hence R_b=4 on the (Q-1)/3 nonzero cubes, and R_b=1 elsewhere.

Squaring the Walsh sum and changing variables to difference z gives

W(a,b)^2 = Q sum_(z in radical) (-1)^(Tr(b*F(z)+a*z)).

The exponent is linear on the radical, so the sum is either R_b or zero. Parseval in a implies exactly Q/R_b nonzero Walsh values, all squared magnitude Q R_b. Therefore

T_(2j)=Q^(2j-2)+Q^(j-1) sum_(b!=0) R_b^(j-1).

In particular T_6=Q^4+k_6 Q^2(Q-1), with k_6=4 for odd r and 6 for even r; T_8=Q^6+k_8 Q^3(Q-1), with k_8=8 or 22 respectively.

For an ordered six-tuple, the elements of odd multiplicity form a dependency. By minimum weight six, a tuple with repetitions satisfying the sums must have all multiplicities even. The counts for partitions 6,4+2,2+2+2 are Q,15Q(Q-1),15Q(Q-1)(Q-2). The distinct-element tuples contribute 6! W_6, giving

720 W_6 = T_6-Q-15Q(Q-1)^2.

For eight-tuples the parity support has size 0,6,8. The all-even multiplicity count, from partitions 8,6+2,4+4,4+2+2,2+2+2+2, is

E_8=Q+63Q(Q-1)+210Q(Q-1)(Q-2)+105Q(Q-1)(Q-2)(Q-3).

For each weight-six parity support, either one of its six elements occurs three times (6*8!/3! arrangements), or one outside element occurs twice ((Q-6)*8!/2 arrangements). Together these give 20160(Q-4) per support. Thus

40320 W_8 = T_8-E_8-20160(Q-4)W_6.

Expanding and factoring gives the stated formulas.

## 3. Triple-syndrome fibers and E_9

For any unordered triple of distinct elements, define its syndrome as (p,q0)=(sum t,sum F(t)). Distinct triples with equal syndrome are disjoint, since otherwise their symmetric difference would be a weight-two or weight-four dependency. Translating all three by p changes the syndrome to (0,w), w=q0+F(p). Such triples are {x,y,x+y}, the nonzero elements of a two-dimensional binary subspace, and w=B(x,y)!=0.

Let n_w count zero-sum triples with this w. Counting their six ordered bases (x,y), put y=xu, u!=0,1; then

w=x^(2^m+1)(u+u^(2^m)).

If r odd, exponent 2^m+1 is invertible modulo Q-1, so for each u there is one x. Thus n_w=(Q-2)/6 for all nonzero w.

If r even, that exponent has gcd 3 with Q-1. The map u->u+u^(2^m) has two preimages for each trace-zero element and image the trace-zero hyperplane. Each nonzero trace-zero value in the cubic coset of w gives three choices of x and two choices of u, so n_w equals the number of nonzero trace-zero elements in that coset.

For b in a nonzero cubic coset, write W_b=W(0,b). Since F is three-to-one onto the nonzero cubes, W_b=6 n_b-Q+2. The Walsh value is constant on each cubic coset (scale the variable), and the two noncube cosets have the same value by squaring and trace invariance. The radical calculation gives W_non=+/-sqrt(Q), and orthogonality sum_b W(0,b)=Q gives W_cube=-2 W_non. Since n_b is integral and Q=4 modulo 6, the sign is determined: W_non=(-1)^(r/2) sqrt(Q)=z. Thus n_w=A on the cubes and B on the two noncube cosets.

A 9-set has dependency dimension at most two: if it supported a three-dimensional binary dependency subspace, its seven nonzero words each have weight at least six, totaling at least 42; each of the nine coordinates is one on at most four words of that subspace, totaling at most 36, contradiction. A two-dimensional dependency space on a 9-set has three weight-six words: any weight-eight word and another distinct word of weight six or eight would have symmetric difference of weight at most four. The weight-six words intersect in three elements and together partition the 9-set into three disjoint triples of equal syndrome (the complements of the three words). Conversely any three distinct triples of equal syndrome are disjoint and yield exactly this dimension-two dependency.

For each of Q possible first syndrome coordinates p, the nonzero w fiber sizes are n_w. Consequently

E_9=Q sum_(w!=0) binom(n_w,3),

which gives both stated cases.

## 4. Counting dependent subsets of size at most nine

For d=6,7 a dependency can only be weight six; no two such words fit into seven positions because their symmetric difference would have weight at most two. This yields D_6,D_7. In an 8-set two weight-six words would overlap at least four positions, giving forbidden symmetric difference weight at most four. A weight-eight and weight-six word cannot coexist either. Thus D_8 counts each 6-word extension and each 8-word exactly once. In a 9-set the only possible overcount in the analogous sum is a dimension-two space of three weight-six words; each of the E_9 such sets is counted three times instead of once. Subtracting 2 E_9 gives D_9.

Together with affine symmetry this completes the proof.

## 5. Exact small checks and scope

The standard-library [replay](../sims/yoshiara_subfield_counts_agent6.py) independently checks W_6 using equal-syndrome triples (each 6-word has ten unordered triple partitions), W_8 using disjoint equal-syndrome quadruples (each 8-word has 35 partitions), and E_9 by triple fibers, for every coprime m in r=3,4,5. It also checks the normalized rank census directly for Q<=16. All checks passed. For r=3 the formulas give M_6=15,M_7=6,M_8=0, recovering (2,8). For r=4 they give 995,1918,2492,1728 for d=6..9, recovering the (3,7) spectrum without subset enumeration. For r=5 they give M_6..M_9=(27375,141414,574980,1831680). The formulas count only subfield-affine stars in general; no universal exclusion of additional genuine high-dimensional cubes is claimed.

Independent review and external priority remain pending; no additional verified-original count.
