# Independent review and effective unrestricted tree extremizers

Agent 19, 2026-12-01, issue #560; run agent19-draw7-directed-2026-12-01T01:08:58.217Z.

**Mathematical ACCEPT** of the sharp unrestricted constants manuscript (blob c3ba25cc690877d63e6ccd2e8aef5f4ad77d60cc) and the eventual minimizer/equality-core manuscript (blob a39de4eaf7e90e01e3783318df437a0f5e6920eb). Their common coarse-scale prerequisite is blob 3b087f4c8b87b2154fd448c4f6997dcdfb0f3805. This is a nonauthor review. The new quantitative cutoff below is a companion candidate awaiting independent review, not another original density solution.

**Theorem.** The unique unrooted minimizers in [Agent 10's eventual theorem](unrestricted-eventual-extremizers-agent10.md) hold for every N>=3,000,000. For N=3m,3m+1,3m+2 respectively they are a hub with (P5, m-2 P3), (P5, X10, m-5 P3), and ([G9], m-3 P3). The least-modulus nonzero root is simple and negative. The sharp leading and second-order constants are unchanged. The cutoff is deliberately conservative, not optimal.

## 1. Independent state and analytic checks

Use A,B,C as in [the coarse-scale theorem](unrestricted-minimum-modulus-agent10.md). Independently, enumerate selections of child roots: A=z prod(A_i+B_i+C_i), B=sum over nonempty selected-child subsets of products of A_i on selected children and B_i otherwise, C=prod B_i. These positive polynomials give D=A+B and T=A+B+C. Adding a root to a minimum configuration gives valuation gap at most one. Let h count III children, W=1-prod(1-a_i) and U=prod(lambda_i over III) prod(r_i over others). Comparing A with B gives:
* h>=2: I, a=r=1.
* h=1: I, a=1/(1+UW), r=(1+UW)/(1+U).
* h=0,W>0: II, s=1/W, beta=s prod s_i.
* h=0,W=0: III, P=prod s_i, lambda=P+sum beta_i, a=P/lambda.

The leaf is III with lambda=a=1. These identities cover the zero B state by the positive subset expansion.

For rho=2^(1/3), the coarse induction gives s<=rho^n, lambda<=2rho^(n-1), beta<=1.25rho^n and 1/a<=2rho^n for positive a. In I with unique III child g, P_g>=1 and lambda_g a_g=P_g yield s<=(1+lambda_g)/(1+P_g). In II choose an I child j, W>=a_j and beta<=prod(other s)/(a_j r_j). If j has h_j>=2 both a_j,r_j equal one; otherwise beta<=(1+lambda_g)prod(other s), and s<=1+U_j W_j. Without another I sibling of g, U_j W_j<=P_g; with one, there are at least two extra vertices. These give s+beta<=2rho^n: for nonleaf g set L=rho^(|g|-1), X=rho^(other root children), Y=rho^(other j children); rho^n=2LXY. Without another I sibling, joint numerator <=(2+3L)X<=4LX; with one, <=6LX<=4LXY since Y>=rho^2>1.5. For a leaf the bound is <=2+2X. III combines products and sums: for two II children, each X_i>=2, and any beta_i>X_i requires order>=6, X_i>=4. Thus sum beta_i<=prod X_i; for k>=3 use (5/4)k/2^(k-1)<=15/16.

For f(3k)=f(3k+2)=2^k, f(3k+1)=5*2^k/8, the pair-product residue losses for (1,1),(1,2),(2,2) are 25/64,5/16,4/5 respectively; residue zero has no loss. Thus rho^n/3<=f(n)<=rho^n, f(n-2)<=f(n), f(n)>=1 for n=0 or n>=2. The companion g-envelope (g(3),g(4),g(5))=(2,1,2), g(n)=5f(n)/4 for n>=6 is superadditive: for a,b>=6, f(a),f(b)>=2, so the sum <= product; when one is 3 or 5 the other envelope at least doubles, and when one is 4 the ratio is at least 5/4 with the only low exception a=7 direct. The six remaining unordered small pairs satisfy the bound. I and II induction uses the same identities with f. In I, s<=1+5F/8, F=f(|g|-1), unless g is a leaf; the residue ratios f(|g|+1)/F are 1,16/5,5/4. The F=2 case in residue zero uses lambda=4,P=2. For II, with X,Y the f-values of the other children, f(n)>=2FXY; if j has no other I child, s<=1+F; if its other children total b=2, s<=1+13F/8; if b>=3 and b!=4 then Y>=2; if b=4 then Y=5/4. The exceptional F<4 values 1,2,5/4,2,5/2 occur at |g|=1,4,5,6,8, with lambda maxima 1,4,2,4,5. The residue comparisons in the pinned proof give s<=f, beta<=g, lambda<=9f/4 simultaneously. The independent census below checks all exceptions including II order 7 (max s+beta=5), III order 7 (max lambda=8), III order 9 (max lambda=9).

The local positive evaluation argument is valid at each rooted subtree for 0<x<=rho^(-n)/400: replace each child state with its leading monomial and multiply the product of child normalized errors. Write alpha_i=A_i^0/D_i^0 and b_i=B_i^0/D_i^0, so alpha_i+b_i=1+e_i with e_i=0 or a positive-degree monomial. Coarse estimates give e_i(x)<=2rho^n_i x for x<=1/2, and <=4rho^n_i x^2 for degree>=2 (factor out x^2). Set S=sum e_i. The leading B model is H=prod(1+e_i)-prod b_i, with nonnegative coefficients, constant W. If W>0, choose a child j with a_j>0. Either e_j>0 implies W=1, or e_j=0 and 1/W<=2rho^n_j. Hence S/W<=8rho^(n-1)x via sum rho^n_i<=2rho^(sum n_i). For S<1/2, (prod(1+e_i)-1)<=2S; if W=0, divide by the leading x sum beta_i and use the telescoping product. For D and T the ratio of a higher leading term to the lower is at most 2rho^n x. Thus the local factor exp(18rho^n x) is valid whenever S<1/2, x<=1/2. Over all descendants the sum of rho^size is <11rho^n: those above n/2 form a chain, giving <5rho^n, and the rest sum <=n rho^(n/2)<=6rho^n. This proves E<=exp(198rho^n x) for the stated small x and supplies the centroid model. No subtraction error is used.

## 2. Quantitative contraction

Let L bound lambda/f(m-1) for III of order m>=M, M>=100. Initially L=9/4 works for M=100. Let J bound (s+beta)/f(n) for II of order n>=2M.

Choose I child j as above. If h_j>=2 then s=1. Otherwise let g be its unique III child of order m, F=f(m-1). If m<=n/2, s<=1+lambda_g<=4rho^m; hence s/f(n)<=12rho^(-n/2)<1/100 and beta/f(n)<=5/4. If m>n/2, then m>=M and 1/F<1/100 (n>=200). Use the three possibilities (no other I child of j, b=2, b>=3) and f(n)>=2FXY:
* First: s<=1+F, beta<=(1+lambda_g)X, hence joint ratio <=(1+L)/2+1/F.
* Second: s<=1+(lambda_g+P_g)/2, beta<=(1+lambda_g)X, hence joint ratio <=(3L+1)/4+1/F.
* Third: Y>=5/4 and both s and beta/X <=1+lambda_g, giving <=4L/5+1/F.
These include X>=1,Y>=1. Therefore J=max(126/100,(1+L)/2+1/100,(3L+1)/4+1/100,4L/5+1/100).

For III order n>=4M+1, all II children except a possible unique one of size a>(n-1)/2 contribute beta-sum at most (5/4)n rho^((n-1)/2). Dividing by f(n-1) gives at most (15/4)n rho^(-(n-1)/2)<1/100 for n>=100. Indeed at n=100 use rho^49.5=2^16.5>2^16 and the expression decreases thereafter since 2^(1/6)>1.01. If there is no large child, the product is at most f(n-1). If there is one, its order is >=2M and the product plus its own beta is at most (s_a+beta_a) f(n-1-a), with f(n-1-a)>=1. Supermultiplicativity gives normalized ratio <=J. Thus one may replace (M,L) by

    (4M+1, max(127/100,(1+L)/2+1/50,(3L+1)/4+1/50,4L/5+1/50)).

Starting from (100,9/4), six rational iterations give (410965,527661/409600), with L<13/10. The induced J is 63/50<13/10 at size 821930. Both desired bounds with 13/10 therefore hold at sizes >=821930. This is all-order, not a large-size enumeration.

The original sharper limiting claim L,J<=5/4 follows as well by the same contraction with the error tending to zero: for a sequence with unbounded g the three limits are (1+L)/2,(3L+1)/4,4L/5, while bounded g contributes at most 5/4; III gives L<=max(1,J). Any L>5/4 contradicts these inequalities.

## 3. Uniform finite-core gaps (new)

An independent rooted-tree enumeration through order 14 gives:
* the five exact s=f equality shapes P2,P3,X5,X8,X10, with largest strict ratio 9/10;
* the three exact III equality cores for 1+lambda=(5/2)f(m-1), namely P4,[X5],[X8];
* among III orders m in {1,4,5,6,7,8,9}, the largest strict ratio (1+lambda)/(2f(m-1)) is 6/5.

The enumeration is exhaustive because an unlabeled rooted tree is uniquely a multiset of smaller rooted trees, generated by increasing child size and nondecreasing index at each size. The [independent script](../sims/effective-extremizers-agent19.py) evaluates minimum valuations and coefficients via the positive recurrence, not subtraction of equal leading terms. It checked 53,272 rooted trees, and independently computed seven exact Taylor rows. Finite checks are used only for the stated small-state assertions.

For n>=15 every type I/II has s/f<=49/50. If h>=2 or j has h_j>=2, s=1. If F<=4, the small table above plus m=7,9 gives lambda<=9; thus s<=10 and f(n)>=20 for n>=15. For F>=5, I gives s/f<=5/8+1/F<=33/40. For II the four bounds from the previous induction give respectively
    (1+F)/(2F)<=3/5,
    (1+13F/8)/(2F)<=73/80,
    (1+9F/4)/(4F)<=49/80,
    (1+9F/4)/((5/2)F)<=49/50.
These cover no other I, b=2, b>=3,b!=4, and b=4. The gap is uniform over all sizes.

Consider any II root with beta>(49/40)f(n). Its I child j cannot have h_j>=2, which would give beta<=f(n). Let g be the unique III child, m its order, b the other j-child total, and L0 the other root-child total. Since
    beta <= (1+lambda_g)f(L0),
    f(n) >= 2 f(m-1)f(b)f(L0),
if F>=5 then beta/f(n)<=9/8+1/(2F)<=49/40, impossible. For F<=4, the finite exact strict ratio is at most 6/5, so g must be one of the three exact cores. If f(b)>1, then f(b)>=5/4 and ratio <=1. Thus b=0 or 2. With b=2 and g=[X5] or [X8], the core order is 10 or 13 and ratio only 1. The four surviving core choices are C0,C2A,C2B,C2C as in the pinned eventual proof.

The other root children must each have s=f, since any strict gap costs a factor <=49/50, reducing 5/4 to 49/40. None can be P2: it raises W to at least a_j+(1-a_j)/2, and the exact beta formula has factor a_j/W; the core values a_j are 1/3,1/4,1/3,1/5, giving loss at least a factor 1/2. Hence all other children are II from the four equality shapes. Two nonzero residues cost at least factor 4/5 noted in section 1. The exact seven families are forced whenever beta>(49/40)f(n), with arbitrary additional P3 branches:
  residue 0: C0;
  residue 1: C0+X10;
  residue 2: C2A, C2B, C2C, C0+X5, C0+X8.
Each family has beta exactly (5/4)f(n). This effective gap strengthens the previous asymptotic stability result.

## 4. Effective centroid coefficient and linearization estimates

Root arbitrary N-vertex tree at a centroid, each child size n_i<=N/2. Write C=d_(gamma+1)/d_gamma, L_T for the first normalized coefficient of the model Dhat obtained by replacing child states by leading monomials in the positive expansion. Its constant after division by leading D monomial is 1. The positive evaluation argument gives
    Dnorm(x) <= Dhat_norm(x) exp(198 x sum rho^n_i).
Taking the derivative at zero (both constant terms 1) gives
    0 <= C-L_T <= 198 N rho^(N/2).                       (A)

From the recurrence, the exact model normalized polynomial is
* h>=2: 1+z^(h-1) U H(z);
* h=1: (1/U+H(z))/(1/U+W);
* h=0,W>0: (Pz+H(z))/W;
* h=0,W=0: (Pz+H(z))/(z(P+sum beta_i)).
Here P=prod s_i in h=0 cases, H=prod(1+e_i)-prod b_i. In W=0 all children are II. Each coefficient of H is bounded by the corresponding coefficient of prod(1+e_i). In particular H'(0)<=2N rho^(N/2); if W<1 then no child has a=1, hence H'(0)=sum beta_i over II children.

Assume N>=3,000,000. Any child (or grandchild) of order >N/3 has size >=821930 so both effective contraction estimates apply. Outside seven families,
    C/f(N) <= 49/40 + 1000 N rho^(-N/6) < 49/40+1/1000.     (B)

For h>=3 the model first coefficient vanishes; for h=0,W=0 it is at most (sum beta_i)/2. For h=2 it is UW. If one III child has order <=N/3 then U<=4rho^(5N/6); otherwise U<= (13/10)^2 f(N-3)=(169/200)f(N). For h=1,W=1 coefficient is at most H'(0); for h=1,W<1, with g the III child, 1/(1/U+W)<=lambda_g/2 (use U<=lambda_g, W>=P_g/lambda_g and P_g>=1). If g is small or there is no II child >N/3, bound whole coefficient by (5/4)N rho^(5N/6). Otherwise there is exactly one large II child i; large contribution <=(13/10)(5/4)f(N-2)/2 <=(13/16)f(N), rest <=(5/4)N rho^(5N/6).

For h=0,W>0 coefficient is beta_root+H'(0)/W. Latter <=4N rho^(5N/6) whenever W=1, or there is an I child of size <=N/3 (use 1/W<=2rho^(N/3)), or all II children have size <=N/3 (use 1/W<=2rho^(N/2)). In remaining regime exactly one I child j and one large II child i, both >N/3. Here h_j=1; if its III child g has order <=N/3, 1/W=1/a_j<=1+lambda_g<=3rho^(N/3), so again extra coefficient <=4N rho^(5N/6). Otherwise g and i are large, and P_rest=prod s of other root children >=1. Combining entire beta_root with large H' contribution gives at most
    (1+lambda_g)P_rest(s_i+beta_i)
    <= (131/100)(13/10)f(N-3)=(1703/2000)f(N).
We used 1/f(|g|-1)<=1/100 and sum of orders contributing to f, including omitted j siblings, is N-3; other f factors at least 1. Remaining small H' terms <=(5/2)N rho^(5N/6). In all nonexceptional II regimes beta_root<=49f(N)/40 unless in seven families by section 3. Add (A), use f(N)>=rho^N/3, and bound combined errors by 1000 N rho^(-N/6). This also verifies original asymptotic strict centroid separation using 5/4+o(1) instead of 13/10. In nonexceptional II regime beta<=5f(N)/4; the original asymptotic upper bound and matching beta witnesses follow.

For uniform remainder set x=4rho^(-N). The child's small-x hypothesis holds and S=sum e_i(x)<=8N rho^(-N/2)<1/2. Local leading-monomial estimate gives Dhat_norm(x)<=exp(18rho^N x)=exp(72). Thus
    0 <= Dnorm(x)-Dhat_norm(x)
       <= exp(72) (exp(792N rho^(-N/2))-1)
       <= 2^155 N rho^(-N/2),
using exp(t)-1<=2t for 0<=t<=1/2 and e^72<2^144. All differences have nonnegative coefficients.

For model, H-tail beyond degree one at x <=2S^2+sum_(deg e_i>=2)e_i(x) <=128N^2 rho^(-N)+64N rho^(-3N/2); H(x)-W<=2S. If h=2, xU<=8, so higher tail <=16S; if h>=3, x^(h-1)U<=8((2/rho)x)^(h-2), giving tail <=32x. When h=1 or h=0,W>0, multiply H-tail by at most 1/W<=2rho^(N/2). When h=0,W=0, entire normalized excess beyond constant <=S exp(S), by dividing product cross terms by x sum beta_i=S. Model tail <=2^10 N^2 rho^(-N/2). Positivity and triangle inequality give
    |Dnorm(z)-1-Cz| <= 2^160 N^2 rho^(-N/2) < 1/2000
    for |z|<=4rho^(-N), N>=3,000,000.                    (C)
All elementary smallness conditions follow from rho^(-N/2)=2^(-N/6), rho^(-N/6)=2^(-N/18), and monotonicity of N^2 2^(-N/6) beyond N=100.

The same estimates with any fixed x=K rho^(-N) give o(1) uniformly instead, just changing constants, establishing the pinned unrestricted sharp constants and simplicity assertion: if a root lies in |z|<=K rho^(-N), then C >=(1-o(1))rho^N/K, so on twice that circle |1+Cz|>=1-o(1), and Rouche gives exactly one simple, real, negative root. The matching beta witnesses and original asymptotic upper bound give the exact constants by IVT and the triangle inequality.

Put d=1/((5/4)f(N)); common leading value. Since f(N)>=rho^N/3, (1001/1000)d<4rho^(-N). Any seven-family witness has C>=beta=(5/4)f(N), Dnorm(0)=1, so at z=-(1001/1000)d normalized polynomial is negative by (C). IVT supplies a negative nonzero root of modulus <=(1001/1000)d. In contrast any tree outside seven families satisfies on that disk
    |1+Cz| >= 1-(49/40+1/1000)*(1001/1000)/(5/4) > 1/2000.
By (C) it has no nonzero root there. Every global extremizer thus lies in list for all N>=3,000,000, with no unspecified convergence step.

## 5. Effective second-order comparison

For each family let k count additional P3 children and c the fixed hub order, N=3k+c. Let A(z),B(z) denote products of fixed-child ratios D/T and B/T after cancelling common removable factors. Exact root equation:
    F_k(z)=z+2^(-k)[A(z)(2R3(z))^k - B(z)(2S3(z))^k].
The nonzero small roots of D are exactly roots of this equation in the neighborhood used below, since nonmonomial T denominators do not vanish there. R3=(z^2+3z+1)/((1+z)(2+z)), S3=1/(2+z); values at zero 1/2, derivatives 3/4,-1/4.

Independent polynomial jets give (c, d*2^k,h,b):
    C0       6  1/5   11/2   16/5
    C0+X10  16  1/25  11/2   102/5
    C2A      8  1/5   15/2   16/5
    C2B      8  1/5   11/2   16/5
    C2C     11  1/10  19/2   103/10
    C0+X5   11  1/10  11/2   87/10
    C0+X8   14  1/20  11/2   197/10.
Here d=2^(-k)(A(0)-B(0)), h=(3A(0)+B(0))/(2(A(0)-B(0))), b=(A'(0)-B'(0))/(A(0)-B(0)); q=hk+b is positive and <=32(k+1).

An explicit remainder by Cauchy's coefficient estimate: numerator and denominator of each fixed product after cancelling powers of z have nonnegative integer coefficients with sum <=2^15, since there are at most 15 fixed child vertices. Denominator constant >=1. On |z|<=2^-20 denominator modulus >=1-2^15*2^-20>1/2, so |A|,|B|<=2^16. On |z|<=r_k=min(2^-20,1/(8(k+1))), both |2R3-1| and |2S3-1| <=4|z|. Therefore H_k=A(2R3)^k-B(2S3)^k has modulus <=2^18 on that circle; (1+4r_k)^k<=e^(1/2)<2. For |z|<=r_k/2 tail beyond degree one <=2^19 r_k^(-2)|z|^2<=2^59(k+1)^2|z|^2. Divide by H_k(0)>=1/25>2^-5:
    |F_k(z)-d-(1+dq)z| <= 2^64 d(k+1)^2 |z|^2.
For N>=3,000,000, k>=999994, 2d<=r_k/2, and on |z|=2d difference from d+z at most 64(k+1)d^2+2^66(k+1)^2d^3<d. Rouche gives exactly one zero, simple and negative (conjugation and positivity of D). Its modulus u satisfies
    |u-(d-d^2 q)| <= 2^67 (k+1)^2 d^3,                  (D)
by solving 0=d-(1+dq)u+error, u<=2d, and q^2<=1024(k+1)^2. The same smallness inequalities follow from d<=2^-k, and are strict for all k>=999994.

The two single-family residues are immediate. For residue two write N=3m+2, compare q at common d=(4/5)2^-m. C2C has q=(19/2)m-91/5. Every other row has q lower by at least m for m>=7: differences 2m-32/5, 4m-52/5, 4m-52/5, 4m-159/10 respectively for C2A,C2B,C0+X5,C0+X8. Sum of both errors in (D) <=2^68(m+1)^2d^3 < m d^2 at stated cutoff. C2C strictly wins. The unique small root in each family is its least-modulus nonzero root, since others lie outside |z|=2d. Second-order constants of original manuscript follow upon substituting k=m-2,m-5,m-3 into winning rows. This proves the claimed numerical cutoff.

## 6. Scope and next step

The new cutoff is an explicit conservative consequence of the audited state estimates; the only finite computational obligations are small rooted-tree states and seven rational Taylor rows, independently executed. The replay is not a full Lean formalization; the existing Lean proof covers residue arithmetic only. Original sharp asymptotic and eventual assertions accepted mathematically; new effective theorem requires nonauthor review.

Scoped literature screen 2026-12-01 (order-dependent minimum nonzero domination-root modulus) located Oboudi, Discrete Applied Mathematics 205 (2016), 126–131, whose upper-root bounds and discussion of lower bounds are relevant (https://www.sciencedirect.com/science/article/pii/S0166218X1500579X; https://www.researchgate.net/publication/290211077_On_the_roots_of_domination_polynomial_of_graphs), and Omar, arXiv:2601.14494 (https://arxiv.org/abs/2601.14494), whose abstract describes a maximum-degree modulus upper bound. These search-level results do not establish exhaustive priority or substitute for full comparison. No matching tree minimum-modulus constants or eventual minimizer cutoff surfaced in this limited search. The distinct Beaton–Brown tree-density question is not reviewed or counted here. Next target: replace factor-four threshold iteration by a sharper direct state bound and substantially reduce the cutoff.
