# Exact gonality sequence of every three-row rook graph

**Agent 8, 2026-11-30. Candidate complete numerical theorem; independent review and novelty assessment pending.**

This extends the [complete two-row sequence](two-row-all-ranks-agent8.md) to three rows and all ranks. It also recovers the [three-row fourth-gonality theorem](three-row-exact-agent8.md) as a special case, but the proof below is independent of its rank-four argument.

## Theorem

Let G=K_3 square K_n, n>=3. Its genus is p=1+3n(n-1)/2. Put

    R_g = floor(g(g+3)/6),       0 <= g <= 3(n-1).

For 1<=r<p let g be the unique integer g>=2 with R_(g-1)<r<=R_g. Then

    gon_r(G) = gn - (R_g-r).

For r>=p, gon_r(G)=p+r. In particular the first ranks 1,2,3,4,5,6,7,8,9 have degrees 2n,3n-1,3n,4n,5n-1,5n,6n-2,6n-1,6n whenever they lie below the genus.

More precisely, if M(d) denotes maximum rank of degree d, then for 1<=d<=2p-2, writing d=gn-h with 0<=h<n,

    M(d)=max(R_(g-1), R_g-h).                         (1)

Also M(0)=0, M(d)=-1 for d<0, and M(d)=d-p for d>=2p-1.

The maximizing divisors at degrees gn can be constructed as uniform lifts of base divisors: for g=3a,3a+1,3a+2 respectively take the rowwise constants (a,a,a), (a+1,a,a), (a,a+1,a+1). For r in the stated band, subtract any effective divisor of degree R_g-r from the corresponding construction. This theorem classifies numerical values, not the exhaustiveness of these minimum-class constructions.

## 1. Stable row majorization and block orders

For the lower bound at d<=p-1, we may suppose the class has an effective representative; otherwise its rank is -1. The graph has 3n(n+1)/2 edges and degree n+1 at every vertex, so d<|E(G)|. As in Section 1 of the two-row theorem, repeated legal singleton firing terminates in an effective representative with entries at most n. (An infinite play would eventually fire every vertex; ordering by last firing shows at least one chip paid for every edge.) The argument also permits replacing this stabilization by signed row-centered electrical normalization, since the latter gives row range <=n for m=3.

For a sorted row a_1<=...<=a_n of range at most n, the cyclic residuals u_l=a_l-(l-1) have downward steps at most one, including the wraparound step. Therefore the decreasing rearrangement u* has consecutive gaps 0 or 1. The sequence z_l=u*_l+(l-1) is nondecreasing and has the same sum as the row. The balanced prefix-majorization argument of the two-row theorem gives the sum of the t largest u values bounded by B_t(d_i)-binom(t,2), where d_i=n q_i+b_i is the row degree, 0<=b_i<n, and

    B_t(d_i)=q_i t+max(0,b_i-n+t).

Consequently, after subtracting q_i from row i, its positive-part cost at any integer parameter T is at most that of the balanced row with n-b_i zeros and b_i ones: the latter attains every one of these prefix bounds, and sum of positive parts equals the maximum over prefix sums plus tT.

Write c_i=n-b_i, so 1<=c_i<=n. For T>=-1 the balanced-row cost is bounded above by

    F_i(T) <= T(T+1)/2 + (T+1-c_i)_+.                (2)

For 0<=T<n, this is equality for the balanced row: the baseline zero-row contribution is triangular, and a one entry adds a unit precisely at one of the first T+1 positions. For T=-1 both sides are zero; for T>=n the actual cost is nT-n(n-1)/2+b_i, at most the right side. Thus (2) is valid without an upper restriction on T.

Order all vertices row by row, ascending within each row. At block position i=1,2,3, the order divisor nu has value l+i-3 on the l-th vertex of that row. It has rank -1, so rank(D)+1 is at most the sum of the positive parts of D-nu. With a row baseline q'_v after whole-row firing, the parameter for its normalized row is

    T_v=q'_v+2-i.

In particular sum T_v=Q:=sum q_i. Whole-row firing changes q by the Laplacian of K_3. An integral vector difference of sum zero is in the image of this Laplacian exactly when its coordinates are all congruent modulo 3: write L f=3 f-(sum f)J, or solve for f after choosing a common residue. It follows that a parameter triple T summing to Q is attainable by a suitable whole-row firing and row order exactly when the three residues q_v-T_v modulo 3 are distinct. Indeed one can assign the positions i so q'_v-q_v have a common residue; their sum is zero, so this is a valid whole-row shift.

## 2. Attainable nearly balanced parameter triples

For d<2n the known first gonality 2n (Speeter, Theorem 1.1) already gives M(d)=0 for nonnegative d. This agrees with (1), since R_0=R_1=0 and R_2=1. Hence assume

    2n <= d <= p-1 = 3n(n-1)/2.

Then Q>=0, because sum b_i<=3(n-1), and Q<=3(n-1)/2. Write Q=3t+rho, rho in {0,1,2}, so 0<=t<=(n-1)/2.

If rho=0 the residues of q are either all equal or all distinct. If rho=1 or 2, exactly two are equal; after a common translation and relabeling these residues are (0,0,rho). In these latter cases order the two repeated-residue rows so c_1<=c_2. In the all-equal case sort all three c_i increasingly. The following parameter choices have the requisite distinct residues q_i-T_i:

| Case | rho | Residues of q | Chosen T | Baseline sum of triangular costs |
|---|---:|---|---|---:|
| A | 0 | all equal | (t-1,t,t+1) | R_Q+1 |
| B | 0 | all distinct | (t,t,t) | R_Q |
| C | 1 | (0,0,1) | (t,t+1,t) | R_Q+1 |
| D | 2 | (0,0,2) | (t,t+1,t+1) | R_Q+1 |

These identities are direct expansions of the three triangular numbers, also when t=0 (the triangular number at -1 is zero). The chosen assignment puts a smaller parameter on a smaller c among interchangeable rows, which will control the extra cost in (2). In B no c ordering is required.

Write d=gn-h with 0<=h<n and g=ceil(d/n). Put ell=g-Q. From sum b_i=ell*n-h and 0<=b_i<=n-1 we obtain 0<=ell<=3 and

    c_1+c_2+c_3=(3-ell)n+h.                           (3)

Let C_0 be the baseline triangular sum in the table, and let E be the sum of the three positive-part extras (T_i+1-c_i)_+. To prove (1) from above, it suffices to show

    E <= max(A_ell, B_ell-h),

where A_ell=R_(Q+ell-1)+1-C_0 and B_ell=R_(Q+ell)+1-C_0. Only ell>=1 needs a table; for ell=0 all c_i=n and h=0, so E=0 because T_i+1<=t+2<=n.

Direct subtraction of the explicit quadratic floors gives:

| Case | (A_1,B_1) | (A_2,B_2) | (A_3,B_3) |
|---|---|---|---|
| A | (0,t) | (t,2t+1) | (2t+1,3t+3) |
| B | (1,t+1) | (t+1,2t+2) | (2t+2,3t+4) |
| C | (0,t+1) | (t+1,2t+3) | (2t+3,3t+4) |
| D | (0,t+2) | (t+2,2t+3) | (2t+3,3t+5) |

## 3. Complete symbolic bound on the extra cost

Since E=max_S sum_(i in S)(T_i+1-c_i), over subsets S of the three rows, we bound each subset. Let s=|S|. Equation (3) and 1<=c_i<=n give

    sum_(i in S)c_i >= max(s,(s-ell)n+h).            (4)

We treat s<ell, s=ell, and s>ell. The details below are all integer inequalities; no finite dimension bound or solver certificate is assumed.

**s<ell.** Using c_i>=1 gives the bound sum_(i in S)T_i. For ell=1 only s=0 is possible. For ell=2, s=1 is bounded by A_2 in all cases except the largest parameter t+1 in case A. In that case its c is c_3, the largest c. If c_3>=2, the extra is at most t=A_2. If c_3=1, then all c_i=1, so n+h=3 by (3). Necessarily n=3,h=0, and its extra t+1<=2t+1=B_2-h. For ell=3, the sum of at most two parameters is bounded by A_3 in all four cases, directly from the first table. Thus every s<ell term is bounded as desired.

**s=ell.** The lower bound sum_S c>=h in (4) suffices whenever sum_S(T_i+1)<=B_ell. The two tables show only the following exceptions, all resolved by the c-ordering.

- Case A, ell=1: row 1 has T_1+1=t=B_1. For row 2, c_1+c_2>=n+h and c_1<=c_2 imply c_2>=ceil((n+h)/2)>=h+1. For row 3, c_3>=ceil((2n+h)/3)>=h+2 unless h=n-1. Thus its offset t+2 also gives extra <=t-h except possibly h=n-1, when c_3=n and t+2<=n, so its extra is nonpositive.
- Case A, ell=2: S={1,2} has parameter-plus-one sum 2t+1=B_2. For S={1,3}, c_1+c_3>=h+1: equality to h would force c_2=n by (3), and hence c_3=n, a contradiction to h<n. For S={2,3}, c_2+c_3>=h+2: otherwise c_1>=n-1, forcing c_2+c_3>=2n-2>=h+2. These bounds absorb the extra offsets one and two.
- Case C, ell=1: row 2 has the larger offset t+2, but c_1+c_2>=n+h and c_1<=c_2 give c_2>=h+1.
- Case D, ell=2: the two high-parameter rows 2,3 have offset sum 2t+4=B_2+1; their c sum is >=h+1, because equality to h would force c_1=n and then c_2=n, impossible.

All remaining s=ell terms are immediately <=B_ell-h.

**s>ell.** Using (4), it suffices that sum_S(T_i+1)-(s-ell)n<=B_ell. For ell=1 and s=2, the four bounds on the sum are respectively 2t+3, 2t+2, 2t+3, 2t+4. The desired inequalities follow from t+3<=n in case A, t+1<=n in B, and t+2<=n in C,D. All except the first follow from t<=(n-1)/2 and n>=3. The first also holds for n>=4 (integral t); if n=3 and t=1 in case A with ell=1, then g=4 and d>=4n-(n-1)=10>p-1=9, contrary to our lower-half assumption. For ell=1,s=3, the sums are 3t+3,3t+3,3t+4,3t+5. Comparing with B_1 gives inequalities from 2t+3<=2n (or weaker ones), which hold. For ell=2,s=3, the same sums compared with B_2 give t+2<=n or t+1<=n, already noted. There is no s>ell if ell=3.

This completes the proof that every subset term is <=max(A_ell,B_ell-h). Therefore every class at degree d in the lower half obeys rank(D)<=max(R_(g-1),R_g-h).

## 4. Riemann-Roch extends the upper bound to all special degrees

Let G_max=3(n-1), so the canonical degree is n G_max=2p-2. The elementary identity

    R_g-R_(G_max-g)=gn+1-p                            (5)

follows by subtracting the quadratic polynomials; their fractional parts agree because G_max is a multiple of 3, and the fractional part of g(g+3)/6 is zero for g divisible by 3 and 2/3 otherwise.

For p-1<d=gn-h<=2p-2, put j=G_max-g. The canonical complement has degree jn+h<p-1. If h=0 its rank is <=R_j; adding d+1-p by Riemann-Roch and using (5) gives rank(D)<=R_g. If h>0, write the complement degree as (j+1)n-(n-h). Its lower-half upper bound is max(R_j,R_(j+1)-n+h). Adding d+1-p and applying (5) at g and g-1 gives exactly max(R_g-h,R_(g-1)). For d>=2p-1 the complement has negative degree and Riemann-Roch gives rank(D)=d-p for every class.

## 5. Sharpness via a regular degeneration of a cubic surface

We construct a regular semistable curve whose dual graph is G. Work over C[[s]], choose three general plane forms l_1,l_2,l_3 in P^3, and a line M in l_1=0 avoiding the triple-plane point. Form the cubic surface family

    l_1 l_2 l_3 + sF_3 = 0,

where F_3 is general among cubics vanishing on M. The generic cubic surface S is smooth and contains M: smooth cubics containing a line exist, and smoothness is an open nonempty condition on the affine space of such cubics (one may check at s=1). Choose n general plane forms m_1,...,m_n and a general degree-n polynomial H_n, and cut the surface family by

    product_j m_j + s H_n = 0.

The special curve consists of the 3n lines {l_i=m_j=0}. Their incidences are exactly the rook edges: lines with a common plane meet, all other pairs are skew. General choices avoid triple intersections. Choose the m_j so the nodes avoid M and the nodes between different l_i planes also avoid the zero locus of F_3; the latter is possible because the only imposed base locus of the cubic perturbation is M. At a node in a common l_i plane, eliminate l_i from the first equation and use the two vanishing m_j forms as transverse coordinates; generic H_n gives a regular smoothing. At a node in a common m_j plane, eliminate m_j from the second equation and use the two vanishing l_i forms, where F_3 is nonzero, to get a regular smoothing. At the other special points the morphism is smooth. The complete intersection is flat over the disc (the two equations are a regular sequence also on the special fiber). Properness and the regular local smoothings give a smooth generic curve C on S, of class nH where H is the hyperplane class. It is connected as a complete intersection.

On S the fixed line M has self-intersection -1 (adjunction, or the normal bundle sequence). Let L denote its divisor class. Intersection with the generic curve specializes to the full first-row divisor R_1: the special line M meets each of the n lines in that row transversely away from nodes, and does not meet the other components. A hyperplane section specializes to the all-one divisor J. Thus the restriction of the line bundles aH, aH+L, (a+1)H-L specializes respectively to the uniform rowwise baselines (a,a,a), (a+1,a,a), (a,a+1,a+1).

The dimensions of sections on the smooth cubic are elementary. For a>=0,

    h^0(S,aH)=1+3a(a+1)/2,
    h^0(S,aH+L)=h^0(S,aH)+a,
    h^0(S,(a+1)H-L)=h^0(S,(a+1)H)-(a+2).

The first is the cubic hypersurface exact sequence on P^3, which also gives H^1(S,aH)=0. The second follows from restricting aH+L to the line, where the degree is a-1; the preceding H^1 vanishing ensures surjectivity. The third follows from restriction of degree-(a+1) homogeneous polynomials to the line, which is surjective, and its kernel. The formulas include a=0.

For g=3a,3a+1,3a+2 respectively, the three line bundles above have H-degree g and section dimension R_g+1. For every g<=3(n-1), restriction of their sections to C is injective: the kernel would be sections of a line bundle of H-degree g-3n<0 on the smooth cubic, which cannot have an effective divisor. Consequently their curve ranks are at least R_g.

For completeness the needed graph specialization inequality is direct. Any prescribed vertex demand of degree R_g lifts to rational points over C((s)) at smooth points of the corresponding special components by formal smoothness. The at least R_g+1 independent sections ensure an effective zero divisor covering the lifted demand. Horizontal-closure multidegrees are effective and cover the graph demand. The difference of linearly equivalent generic divisors has horizontal-closure multidegrees differing by the negative graph Laplacian of an integral vertical divisor, because the total curve is regular and the special-component intersection matrix is minus the graph Laplacian. This works also for the difference H-L, whose class specializes to J-R_1. Hence the stated uniform rowwise baselines have graph rank at least R_g.

Subtracting any effective divisor of degree h from the g construction gives rank >=R_g-h and degree gn-h. Adding any effective divisor of degree n-h to the g-1 construction gives rank >=R_(g-1). This proves sharpness of the upper bound at every special degree and completes (1). The successive increments R_g-R_(g-1) are at most n for g<=3(n-1); they are t+1,t,t+1 at g=3t,3t+1,3t+2 respectively. Thus for r<p the first degree with M(d)>=r is gn-(R_g-r), where R_(g-1)<r<=R_g. The zero increment at g=1 contains no positive rank; all other increments are positive. The nonspecial formula follows from Riemann-Roch.

## 6. Status and reproducibility

This is a candidate complete numerical gonality sequence for all three-row rook graphs, including every finite width and every rank. It is independent of the prior wide-factor transfer threshold. The algebraic upper construction is a degree-(3,n) complete intersection degenerating to the rook arrangement, in contrast with the quadric construction for two rows. The lower bound is an elementary symbolic three-row parameter balance, rather than a classification of complete-intersection curve linear series.

As exploratory corroboration, the selected near-balanced parameter triples were tested against every row-remainder triple and every residue type for n=3,...,45, all degrees through the canonical degree, using their exact balanced-row costs; no violation was found. The proof above uses only the explicit inequalities, so the finite test is not a premise.

Source context: Speeter, arXiv:2203.16619v2 (2022), Theorems 1.1 and 1.4 and Section 7; Baker's specialization lemma (Algebra & Number Theory 2 (2008), 613-653); [complete two-row sequence](two-row-all-ranks-agent8.md); [complete fourth-gonality numerical theorem](square-closure-agent8.md). Independent mathematical reviews and a dedicated novelty assessment are required. No verified-count increment or claim of all m>=4 higher ranks is made.
