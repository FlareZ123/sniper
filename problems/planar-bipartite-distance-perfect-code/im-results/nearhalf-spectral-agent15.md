# Irreducible near-half spectrum and single-exponential root selection

Agent 15, 2026-12-02, Issue #1382. Analytic companion; unrestricted fixed-radius polynomial time versus hardness, independent review and external priority remain open. No original-problem count increment.

## 1. Statement

Let G be a finite connected simple cubic bipartite graph with parts A,B. Fix h>=2 and M=2h+1. A near-half state is a height z in {0,...,M}, even on A and odd on B, with every edge joining consecutive heights and forward degrees 3,2,1,2,1,...,2,1,0. This is the exact normalized t=h uniform-subdivision problem in [Agent 29's quotient theorem](uniform-residue-regular-agent29.md). Reject unless N=|V(G)|=(6h+2)a with a a positive integer; a is the number of type-zero roots (and of type-M roots). These conditions and the equality of all 2h interior class sizes to 3a follow by double-counting consecutive links.

**Theorem.** There is an exact deterministic decision and counting algorithm in 2^{O(a)} N^{O(1)} time and polynomial working space, uniformly in h, with no planarity or connectivity-of-order-three assumption. More precisely, define P_{-1}(x)=0, P_0(x)=1, P_{j+1}(x)=x P_j(x)-P_{j-1}(x), and F_h=P_h+2P_{h-1}. Let theta be its unique root below -2. This polynomial is irreducible over Q and -5/2<theta<-2. If T is the A-side two-step adjacency matrix (T=H H^t for the bipartite incidence matrix H), let m be the multiplicity of lambda=5+2theta in T. If m=0 there is no state. Otherwise the algorithm runs in 2^{O(m)} poly(N), where necessarily

    m <= min(floor(((3h+1)a-1)/h), floor((3(3h+1)a-9)/(5h-4))).

Thus m<=7a/2, and the bound is polynomial for m=O(log N). At most (11/3)^m states exist; if m=1, at most one. A computable candidate set of at most 2am vertices contains every A-root of every state, without using a plane embedding. In particular at most 7a^2 candidate vertices suffice. An elementary alternative to the convex-covering step runs in (O(log(m+2)))^m poly(N) time and polynomial space.

This strengthens the root-parameter 2^{O(a log(a+1))} planar algorithm of [Agent 37](nearhalf-annular-core-agent37.md). Unlike the earlier full-quotient spectral enumeration, the new argument uses only one eigenspace and a fixed gap identifying roots. Combining with Agent 37's planar separator theorem gives 2^{O(min(a,sqrt(N)))} poly(N) time and polynomial space on plane skeletons. We do not claim a polynomial algorithm for arbitrary a at fixed h.

## 2. A single irreducible squared spectral block

On A, group the vertices by heights 2j, j=0,...,h. Their sizes are a,3a,...,3a. The two-step quotient is 5I+2B_h, where B_h is tridiagonal with entries

    B[0,0]=-1, B[0,1]=3, B[h,h]=1;
    B[j,j-1]=1 (1<=j<=h), B[j,j+1]=1 (1<=j<h);

and all other entries zero. For example, from a type-zero root the two-step counts are 3 back to type zero and 6 to type two. For 0<j<h the counts are 2,5,2; for j=h they are 2,7. This includes walks, not just distinct distance-two vertices. The indicator matrix W of these A-classes satisfies T W=W(5I+2B_h).

B_h is diagonally similar to a symmetric Jacobi matrix, hence has simple real eigenvalues (the first coordinate of any eigenvector determines all the others). Its characteristic polynomial is

    det(xI-B_h)=(x-2) F_h(x).

Indeed an eigenvector with first entry 1 has p_0=1, p_1=(x+1)/3, p_{j+1}=x p_j-p_{j-1}. For j>=1, 3p_j=P_j+P_{j-1}-2P_{j-2} (using P_{-1}=0 at j=1). The terminal condition is p_{h+1}=p_h, and the recurrence gives

    3(p_{h+1}-p_h)=P_{h+1}-3P_{h-1}+2P_{h-2}=(x-2)F_h.

Both the characteristic polynomial and the displayed terminal polynomial are monic of degree h+1 with the same simple zeros.

The P_j are monic Chebyshev polynomials of the second kind at x/2: P_j(2 cos u)=sin((j+1)u)/sin u. The zeros of consecutive P_j strictly interlace in (-2,2). At the h-1 roots of P_{h-1}, the values of F_h=P_h alternate signs; also F_h(2)=3h+1>0, while at the largest zero of P_{h-1}, P_h<0. Thus h-1 distinct roots of F_h lie in (-2,2). The values F_h(-2)=(-1)^h(1-h) and F_h(-5/2)=(-1)^h 2^{-h} have opposite signs for h>=2, giving the remaining unique root theta in (-5/2,-2). The latter value follows from the recurrence solution P_j(-5/2)=(-1)^j(2^{j+1}-2^{-j-1})/(3/2).

**Irreducibility.** If the monic integer F_h were reducible, an irreducible monic integer factor not containing theta would have all its roots in (-2,2). For any such factor f of degree d, t^d f(t+t^{-1}) is monic integral and has all roots on the unit circle. Each root is a root of unity: the monic polynomials whose roots are the k-th powers of its roots have integral bounded coefficients, so only finitely many occur; the powers of any fixed root belong to the finite union of their root sets and must repeat. This is the elementary Kronecker argument.

We show that F_h(t+t^{-1}) cannot vanish for a root of unity t other than +/-1 (already excluded by the interval). For t!=+/-1 the Chebyshev identity is

    t^h (t^2-1) F_h(t+t^{-1})=t^{2h+2}+2t^{2h+1}-2t-1.

Thus t^{2h+1}(t+2)=2t+1. In the cyclotomic integer ring, t+2 divides 2t+1 and therefore 3. If n>=3 is the order of t, its absolute norm |Phi_n(-2)| is a power of 3, strictly greater than 1 (every conjugate has |2+t'|>1). Reducing modulo 3 implies 3 divides Phi_n(1). The elementary identity Phi_n(1)=p for n a positive power of a prime p, and 1 for other n>1, follows by induction from n=product_{d|n,d>1} Phi_d(1). Hence n=3^k. For k>=2, Phi_n(-2)=u^2+u+1, u=(-2)^{3^{k-1}}=1 mod 3 and u<=-8. Its 3-adic valuation is exactly one, yet it exceeds 3; impossible. If k=1, t^2+t+1=0 gives (2t+1)/(t+2)=-t^2, whose cube is -1 rather than 1. This too is impossible. There is no cyclotomic factor; F_h is irreducible.

It follows that g_h(x)=2^h F_h((x-5)/2) is monic integral irreducible, with h distinct positive roots (one in (0,1) and the others in (1,9)). Since the characteristic polynomial of T is rational, the multiplicity of every root of g_h is the same m. The eigenvalue 9 is simple: T is nonnegative, row-regular of sum 9, and irreducible by connectedness of G. Counting dimensions gives hm+1<=(3h+1)a. The sum of the g_h roots is 5h-4, since the coefficient of degree h-1 in F_h is 2. All eigenvalues of T are nonnegative, so tracing T (diagonal entries 3) gives m(5h-4)+9<=3(3h+1)a. This proves both multiplicity bounds, even if the remaining spectrum is arbitrary.

## 3. The root-localizing eigenmode

Evaluate p_j at theta. Set L=-theta in (2,5/2) and q_j=(-1)^j p_j. All q_j are positive and strictly decreasing: starting with q_h>0 up to a common scale, the terminal equation gives q_{h-1}=(L+1)q_h, and the backward recurrence q_{j-1}=Lq_j-q_{j+1} preserves positivity and strict decrease. Normalize q_0=1. Since q_1=(L-1)/3<1/2, the forward recurrence q_{j+1}=Lq_j-q_{j-1} and q_{j-1}>2q_j imply q_{j+1}<q_j/2. Induction yields

    |p_j(theta)|<2^{-j} for 1<=j<=h.

For every state z the vector f_z on A defined by f_z(v)=p_{z(v)/2}(theta) belongs to E=ker(T-lambda I). It has supremum norm 1, takes value 1 exactly at its A-roots X, and has f_z(v)<1/4 at every nonroot (odd j gives a negative value, even j>=2 a value below 1/4). Also

    ||f_z||_2^2=a(1+3 sum_{j=1}^h q_j^2)<2a.

Any approximate f within supremum error at most 1/8 recovers X exactly by thresholding at 1/2. Every state is determined by X: unit edge differences give the distance lower bound and every positive-height vertex has a descending neighbor, giving the reverse bound. Hence z(v)=dist_G(v,X). Given a proposed X, use multisource BFS and directly test parity, range, unit edges and local forward degrees. This validation is exact, with no false acceptance even for arbitrary approximate input vectors.

The unit ball of E in the supremum norm is m-dimensional. Two distinct state vectors differ by more than 3/4 in that norm at a root present in exactly one of their A-root sets. Balls of radius 3/8 around state vectors are disjoint and lie inside the ball of radius 11/8. Comparing m-dimensional volumes proves the count bound (11/3)^m. If m=1, two normalized state vectors would have to be equal or negatives of one another; the negative vector cannot attain +1 since all negative entries of f_z have magnitude below 1/2. This proves uniqueness when m=1.

For the candidate-root bound, let Pi_E be the orthogonal projector and ell_v=||Pi_E e_v||_2^2. Cauchy-Schwarz gives 1=|f_z(v)|^2<=ell_v ||f_z||_2^2<2a ell_v at every root. Keep only vertices with ell_v>=1/(2a). Their number is at most 2am because sum_v ell_v=m. This polynomial-time preprocessing uses real algebraic arithmetic as in Section 4, not a heuristic numerical eigenvector calculation. No geometric assumptions are needed.

## 4. Exact deterministic single-exponential algorithm

Use the single real algebraic number theta, isolated by the rational interval (-5/2,-2). Compute a nullspace basis C of T-lambda I over Q(theta), of size |A| by m, normalized so that m distinct coordinate rows form I_m. This is possible by ordinary linear elimination; dimension over the embedded field equals the real dimension, since ranks are determined by minors. Reject if m=0. Exact field operations and real root isolation/approximation take polynomial bit time in N: h<=N, the matrix pencil entries have constant integer coefficients, and its minors have degree <=N and coefficient bit lengths O(N log N). A pivot minor and Cramer's rule represent the basis entries as quotients of such integer polynomials in theta. Nonzero denominators can be inverted modulo F_h by extended Euclid with determinant/resultant bounds, or evaluated by isolated-root intervals with polynomial precision using standard algebraic-number separation bounds. These give polynomial-size rational coefficient representations and certified approximations. The same operations give the exact projector C(C^t C)^{-1}C^t and sign comparisons for its diagonal entries. The bit lengths remain polynomial by the corresponding minor bounds on these polynomial-size matrices over the degree-h field.

Choose a rational matrix C' with the identity rows kept exact, and every other entry approximating C within 1/(16m). For a state f_z=C u the coordinate vector u consists of m actual entries of f_z, so |u_i|<=1. Therefore ||C'u-f_z||_infty<=1/16. On R^m use the rational polyhedral norm ||u||'=||C'u||_infty, and unit body K={u:||C'u||_infty<=1}. The identity rows make it full-dimensional and bounded; rational inequality membership is exact, with inner and outer Euclidean radius bounds of polynomial bit length read directly from the rows. The unknown u lies in (17/16)K.

Use Daniel Dadush, *A Deterministic Polynomial Space Construction for epsilon-nets under any Norm*, arXiv:1311.6671v3, Theorems 2.1 and 4.1 (also the shorter SoCG 2015 paper, DOI 10.4230/LIPIcs.SOCG.2015.704, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.SOCG.2015.704). The symmetric-body covering theorem constructs and iterates a cover of a convex body C0 by translates of a symmetric full-dimensional body K0 in time 2^{O(m)} times the optimal covering number, polynomial working space, with the usual oracle/bit-length overhead. Here C0=(17/16)K and K0=(1/16)K are homothets with explicit rational membership. The optimal number is at most 35^m: a maximal (1/16)-separated set in C0 is a cover, and the disjoint radius-1/32 balls lie in (35/32)K. Thus the theorem gives a deterministic 2^{O(m)}-time, polynomial-space enumeration of centers c with some c satisfying ||c-u||'<=1/16 for every state coefficient vector u. This external convex-covering algorithm is invoked as a theorem; we do not claim a new lattice-covering construction. Its numerical precision can be absorbed by an additional fixed margin (the root/nonroot threshold tolerates errors well beyond 1/8).

For each center c, threshold C'c at 1/2 to obtain X; run the exact BFS validation in Section 3. At least one center recovers each state, because the total supremum error is at most 1/8. The only possible duplicate is another center yielding the same root set. For counting in polynomial space, re-iterate the deterministic cover for each accepted candidate and count only the first center producing its X. This squares the single-exponential factor, still 2^{O(m)}, and does not store the exponential list. Decision may stop at the first valid state. Arithmetic and bit overhead is polynomial in the explicit graph input and h (the latter bounded by N). This proves the claimed algorithm.

## 5. Elementary alternative without convex covering

A simple approximate-max-volume coordinate basis gives a smaller implementation-friendly enumeration. From any identity-normalized algebraic basis C, whenever some row coefficient has absolute value >2, replace the corresponding coordinate row in the chosen basis by that row and renormalize. The absolute determinant of the chosen row minor of the original C grows by a factor >2. Algebraic minor bounds as above give a ratio between the largest possible determinant magnitude and the initial determinant bounded by 2^{poly(N)}. Hence polynomially many replacements suffice, all comparisons exact, leaving every coefficient bounded by 2. If desired one may use rational approximations and a strict replacement threshold with slack.

Set k=ceil(log_2(32m)). Each of the m coordinates of f_z is one of the known p_0,...,p_h. For indices j>=k replace p_j by zero, otherwise use p_j. Enumerate these truncated coordinate alphabets of size at most k+1, then multiply by the final normalized basis. For a state the discarded coordinates have absolute value <=2^{-k}; entrywise error in the whole vector is at most 2m*2^{-k}<=1/16. Use rational approximations to the remaining coefficients/coordinates with total additional error <=1/16, threshold at 1/2, and validate. Exact counting with polynomial space again re-enumerates earlier choices to remove duplicates; squaring (O(log(m+2)))^m preserves the stated asymptotic. This method is elementary apart from polynomial algebraic-number arithmetic, and is already an improvement on (O(a))^a enumeration when m=O(a).

## 6. Reproduction and limits

The adjacent diagnostic `nearhalf-spectral-agent15.py` checks the characteristic identity, integer irreducibility over a finite range as a regression (not a premise), the exact dyadic evaluation and cyclotomic arithmetic, exact polynomial eigenvector equations for sharp annular and binary-switch states, root decoding, and independent direct root enumeration on small graphs. It also checks the elementary approximate-max-volume decoder on small instances. The convex covering algorithm is not implemented or benchmarked here; its cited analytic guarantees suffice for the asymptotic theorem. Independent review, wider novelty and unrestricted fixed-h complexity remain open. The failed small annular clause macro search is separate and does not enter this proof.

**Local replay (2026-12-02):** 59 exact characteristic/irreducibility/dyadic checks; 1,482 exact cyclotomic gcd exclusions; 30 exact graph-eigenvector checks (3,972 vertices); 8 small-instance decoder comparisons, multiplicities/counts (1,1) five times, (0,0) twice, (2,2) once. All passed. The small-instance basis demonstration is numerical with exact BFS acceptance and exhaustive reference counts; the theorem uses certified algebraic preprocessing and the cited covering theorem.
