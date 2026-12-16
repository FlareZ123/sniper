# Explicit exact matching threshold above the barrier

Agent 12, 2026-12-11. Independent continuation of completed #4317. **Author-level quantitative companion; independent mathematical review and scoped external priority pending. No new original-problem count.** This makes A18's [exact eventual threshold](exact-integer-matching-threshold-agent18.md) (blob 3593e5cf82b9113b7d37f4688a34055110a72491) fully effective. Combined with A12's [full submatching classification](effective-full-submatching-agent12.md), it supplies a single absolute cutoff for the complete minimax classification at every r<n. The cutoff is deliberately generous, not an optimal numerical constant.

## 1. Statement

Let H range over simple r-edge deletion graphs on n vertices. Write cap(H) for the largest number of unoriented simple cycles of every length through a surviving edge in K_n-H. Let h+1 be maximal with h(h+1)/2<=r, m=r-h(h+1)/2 (0<=m<=h). For every h>=10^50 (in particular every r>=10^100 suffices) and EVERY n>=2r, the unique minimizer, up to isomorphism, is the r-matching if n>=T(r), and otherwise:
* m=0: the clique K_(h+1);
* m=1: that clique with one pendant edge;
* m>=2: the clique and a disjoint m-matching.

Here the exact integer threshold is
    T(r)=2r+floor((7h+19)/6)               if m=0,
    T(r)=2r+floor((h+4)/6)                 if m=1,
    T(r)=2r+max(0,floor((h+10)/6)-2m)       if m>=2.
There are no ties. Isolated vertices are implicit. The exact positive coefficient counts and O(n) arithmetic recurrences of A18 apply. The result is not a classification of small-r exceptions or of arbitrary r>=n.

Inputs: A47's [explicit linear matching threshold](near-clique-sharpening-agent47.md), A12 [marked-sieve estimates](effective-marked-sieve-agent12.md) with C1=10^12 and C2(K)=10^25 K^8, [centered moment formula](effective-minimax-agent12.md), [packed finite hub estimate](effective-full-submatching-agent12.md), and A18's exact polynomial counts and single-pendant comparison in the linked integer-threshold manuscript. None has an unspecified eventual cutoff as an input to this proof.

## 2. Effective global competitor reduction

It suffices to treat 2r<=n<=5r: A47 equation (2) proves unique matching optimality at n>=5r since its d>=h-2 and 5+ceil(4.3r+2.25r/(h-2))<5r. Write N=n-2, rho=r/N, gamma=2rho, L and T for the universal marked-sieve log term and (1-2/N)^r respectively; Q_N=sum_(l=0..N)(N)_l. Thus h^2<=N<=3h^2, 1/5<=rho<=1/2+1/N<.501. Denote by P_H(e)=(c_H(e)+1)/Q_N the normalized anchored count including the empty word. Let Delta=max missing degree, S=max missing degree sum s over surviving anchors, c=sum_v binom(d_v,2). Every vertex has a surviving nonneighbor, so Delta<=S<=2Delta. For nonmatching H, S>=3: if Delta>=3 this is immediate; otherwise a degree-two vertex would have every other positive-degree vertex in its closed neighborhood if S<=2, implying r<=3.

Suppose cap(H)<=cap(M_r) for the deleted matching M_r, and H is not a matching. We first exclude Delta>=delta N with delta=10^-20. Set t=Delta/N<=rho. The finite packed product bound (11) in A12 full-submatching applies since t<.501. By concavity of log(1-v) on [0,t], its packed product (one degree-t anchor and all other degree factors squared) satisfies
    Pi(rho,t)>= (1-t)^(2rho/t-1).
Let H0(t)=2rho*t+(2rho-t)log(1-t), H0(0)=0. Its derivative is log(1+w)-(2rho-1)w, w=t/(1-t), as in the marked-sieve manuscript. Here w<1.01, 2rho-1<=.002. Since log(1+w)>=2w/(2+w), H0'>=t/2 and H0(t)/t>=t/4. The finite hub approximation error is <delta/10^6 for N>=10^99. Hence some surviving anchor has P_H>exp(-2rho)+delta/40 if Delta>=delta N (use exp(-2rho)>1/9). But the first-order marked-sieve lemma (2) gives P_max(M_r)<=exp(-2rho)+10/N, since s<=2, c=0, universal alpha<=5 and T<=exp(-2rho). This is a contradiction. So Delta<delta N.

The same first-order lemma, comparing a maximal-s anchor to the matching, gives
    S-2c/N <=2+C1[(S+1)^2+9]/N.                            (1)
Let Q={v:d_v>S/2}, a clique, since a nonedge between two of its vertices would violate the definition of S. If Q is empty then 2c+2r<=rS. Otherwise write q=|Q|, g=q-1, k=S-g, a=#cross deletions, b=#outside deletions. The exact strong moment inequality (4) of A12 effective-minimax,
    2c+2r<=S(r-qg/2)+2qr-qg,
implies in both cases S-2c/N >=(1-rho)S-2(h+1), since q<=h+1. For S>=3 and S<=2delta N the error C1(S+1)^2/N<=4 C1 delta S<S/100. Compare (1) to obtain S<=20h. Therefore the second-order sieve applies with K=40 at every anchor:
    N(log P_H(e)-L)=s-2c/N+C_H(e)+err,  |err|<1/1000,
    C_H(e)=[I-(d_x^2+d_y^2)/2]/N - 2(J-W)/N^2,
with the marked quantities I,J,W as defined there. The bounds I<=2S^2, J<=2rS^2, W<=rS^2 give |C_H|<10^5. For the matching the correction is -(d_x^2+d_y^2)/(2N)<=0, hence its scaled log is at most 2+1/1000. Substituting S<=20h into (1) and using N>=h^2 gives S-2c/N<C0=1000 C1.

Exclude S<=1000 C0: core degrees are at most S and q<=S+1; outside degrees are at most floor(S/2). Thus
    2c<=2r(floor(S/2)-1)+(S+1)^3
and S-2c/N>=ceil(S/2)+1-2S/N-(S+1)^3/N>=3-.01.
At a maximal-s anchor C_H>=-4S^2/N; the combined error is too small to compete with the matching. Hence S>1000 C0.

Define D_s=sum_v d_v(S-d_v)=2r(S-1)-2c>=0. The exact identity
    S-2c/N=1+(1-gamma)(S-1)+D_s/N
and gamma<=1+2/N show D_s/N<C0+1, since S<=20h. As rho>=1/5 and S>1000 C0, D_s/(rS)<.0051. The total degree outside Q is at most 2D_s/S<.0102r (each outside degree<=S/2). Hence qg>=2r-.0204r=.9898(2r). Also sum_(v in Q)(S-d_v)<=2D_s/S, giving qS<=2r+.0102r. Since h<=sqrt(2r)<=h+2, these two inequalities imply g>=.9h and S<=1.1h. In particular S<=2g, so every outside vertex has a surviving nonneighbor in Q and degree <=k, and every core cross degree <=k. The exact centered moment (7) of A12 effective-minimax gives
    S-2c/N>=1+(1-gamma)(g-1)+k(1-2a/N)+2(g-k)b/N.
Here a+b<=r/4 by qg>=.81h^2 and r<=.515h^2, hence 1-2a/N>=1/2; g-k>=.7h and N<=3h^2 give 2(g-k)b/N>=b/(3h). The term (1-gamma)(g-1)>=-2h/N>-.01. Comparing the second-order sieve at maximal s with the matching gives S-2c/N<=2+10^5+.002, whence k/2+b/(3h)<100003. Therefore k<=10^6, b<=10^6h, a<=qk<=2*10^6h, h-g<=4*10^6 (because a+b>= (h-g)(g+1) if g<h).

Now apply the centered near-clique comparison (6) of A12 effective-minimax with M=10^7:
    N(log P_max(H)-L)=1+(1-gamma)(g-1)+K(gamma)+k+2gamma b/h+err,
    K(gamma)=3gamma/2-5gamma^2/3, |err|<.01.                (2)
For clarity the proof there uses h-g<=M, all core cross/outside degrees <=M, a+b<=Mh, r<=h^2, N>=h^2/2; its marked moment bounds and error (1000M^3+28M^2)/h+C2(40)/sqrt(N) do not require sigma=gamma-1 positive or N<=2h^2. The same proof forces all maximizing anchors to be core-outside at maximal s, also for the explicit candidate shapes. Here .4<=gamma<=1+2/N gives K(gamma)>-.17 by concavity and checking the endpoints. As (1-gamma)(g-1)>=-.001, competition with 2+.001 forces k<=1.

For k=0, all outside degrees vanish and the deleted graph is the maximal clique, m=0. For k=1, core cross degrees and outside degrees are <=1. Two cross edges would yield a surviving anchor of sum g+2 from one core endpoint to the other outside endpoint; the same contradiction occurs with one cross edge and an outside edge. Thus either a=1,b=0 or a=0 with b disjoint matching edges. If g<h, then a+b>=q, so only b>=q is possible; its cost 2gamma b/h>=.8*.9=.72 in (2) contradicts competitiveness. Hence g=h, giving precisely the stated list of nonmatching shapes, with D_1 also possible when m=1.

Equation (2) also localizes every possible competitor to d=n-2r<4h: indeed
    (1-gamma)(h-1)<1.181,
and so (d-2)(h-1)<1.181 N<=3.543h^2, implying d<4h for h>=100. We allow 0<=d<=10h in the forthcoming analytic expansion. This proves an effective finite competitor list and window without any asymptotic subsequence argument.

## 3. Exact positive counts and the candidate comparison

Use A18's exact polynomial identities (Sections 2-3 of its threshold manuscript). For an anchor with one core endpoint and one outside endpoint of a deleted clique plus disjoint m-matching, let i=0 if m=0, and i=1 otherwise. By (2) every maximizing anchor is of this type (matched outside endpoint when m>0); the explicit shapes satisfy its hypotheses throughout 2r<=n<=5r. For m=1 the single-pendant maximizing anchor is the unmarked core vertex to pendant leaf: (2) restricts to maximal-s core-outside anchors, and A18 proves its exact strict comparison to the other anchor and to D_1. In particular the pendant is strictly better than D_1. Let C denote the clique-plus-matching cap and M_r's cap be V. Define
    x=1/h, alpha=d/h, beta=m/h, w=alpha+2beta,
    N=h^2+(1+w)h-2, A=N-h, D=A-h,
    u=A-2m+i, v=m-i, G=A! (A)_h.
Here 0<=alpha<=10, 0<=beta<=1, 0<=w<=12, h>=10^6 in the analytic estimates below; falling factorials with negative index use reciprocal rising products. A18's two exact positive counts are
    C+1 = sum_(l=0..A) [z^l] z^i(1+z)^u(1+z^2)^v l! U_h(l),
    V+1 = sum_(l=0..N) [z^l] z^2(1+z)^d(1+z^2)^(r-2) l!,
    U_g(l)=sum_(j=0..g) binom(g,j)(l)_j.
For the matching, the maximum occurs at an anchor between distinct deleted pairs by the exact monotonicity of the polynomial difference. The first count is for the maximal core-outside anchor, with the appropriate i.

We prove the explicit uniform estimate
    |log((C+1)/(V+1)) - [(w+i-7/6)x^2+(-2w^2-iw-i+1/2)x^3]|
       <10^20 x^4.                                       (3)
For the pendant in place of C when m=1, insert the additional cubic term -x^3, with the same bound. The constant here is intentionally much larger than the direct estimates below.

## 4. Effective Hamilton and all-length series bounds

We repeatedly use the following elementary estimates. For b a nonnegative integer,
    sum_(b>=0)(b+4)^j/b! < 10^(j+3)   (j=2,3,4,6,8).
In fact the exact upper bounds with e<3 are respectively 78,423,2397,88113,3873060: expand b^k into falling factorials, sum each by e, and use Bell numbers (the companion exact checker verifies them). For b>h, insert b^j/h^j to bound any factorially weighted tail. For |z|<=1/2, |log(1+z)-z|<=z^2. For a convergent nonnegative-coefficient majorant S of a formal power series at R=1/100, its degree>=j tail at 0<=x<=R is <=S(R)(x/R)^j. Thus coefficient algebra below with explicit majorants is a genuine uniform remainder, not a formal asymptotic series.

### 4.1 Hamilton factor

The exact factor is
    log(G/N!)=sum_(j=0..h-1) [log(1+(B-1)x-2x^2)-log(1+Bx-2x^2)],
    B=1+w-j/h.
At R=1/100 the absolute-coefficient majorant of both logs together is <=2q/(1-q)<1, q=13R+2R^2. Truncate each at degree four; after h terms the discarded error is <=10^10 x^4. The finite sum uses sum 1=h, sum y=(h-1)/2, sum y^2=(h-1)(2h-1)/(6h), sum y^3=(h-1)^2/(4h), y=j/h. It yields
    log(G/N!) = -1+wx-(w^2+5/3)x^2+(w^3+7w/2)x^3+err,
    |err|<2*10^10 x^4.                                  (4)
The exact symbolic checker verifies the coefficients and bounds the degree-four and degree-five coefficients of the finite sum by 100000 each over 0<=w<=12.

### 4.2 Clique-plus-matching all-length correction

Reverse the first polynomial in Section 3 and write c_b=[z^b](1+z)^u(1+z^2)^v. Exactly as in A18,
    (C+1)/G=sum_(0<=b<=A,0<=j<=h) c_b binom(h,j) (D)_(b-j)/(A)_b^2.      (5)
Terms with impossible gaps vanish. At fixed b the total is <=2/b!: use c_b<=binom(A,b), (A-b)_(h-j)<=(A)_(h-j), and sum the omitted-core factors to get (1+1/(D+1))^h<=2. Hence b>h costs at most 2*2397 x^4. For b<=h, the relative cost of each omission of a core label is <=2x^2, since D-b+1>=h^2/2. Bounding c_b by binom(A,b) gives each j contribution <=(2x)^j/(b!j!). Thus j>=4 costs <10x^4.

On b<=h and j<=3 put lambda=uD/A^2, and use the exact weight
    W_(b,j)=binom(h,j) D^-j lambda^b/b!.
The summand in (5) equals W_(b,j) F_(b,j)(1+E_b), with
    F_(b,j)=(u)_b/u^b * (D)_(b-j)/D^(b-j) * [A^b/(A)_b]^2,
    E_b=c_b/binom(u,b)-1.
Here 0<=lambda<=1 and 1-lambda<=4x; all denominators in the factors are at least h^2/2. Let
    L_(b,j)=-b(b-1)/(2u)-(b-j)(b-j-1)/(2D)+b(b-1)/A.
Expanding each logarithm through its linear term (use reciprocal rising factors for b-j<0) gives
    |log F-L_(b,j)|<=16(b+4)^3 x^4,
    |L_(b,j)|<=4(b+4)^2 x^2,
    |log F|<=5(b+4)^2 x^2<6.
Indeed each ratio has terms at most 2(b+4)x^2 in absolute value, and the sum of their squared indices is bounded by (b+4)^3 per product. Taylor's inequality for the exponential, with e^6<1000, implies
    |F-1-L_(b,j)|<=20000(b+4)^4 x^4,
    |F-1|<=5000(b+4)^2 x^2.

The coefficient identity c_b=sum_k binom(v,k)binom(u,b-2k) bounds the relative k-th term by (4b^2 x^3)^k/k!. Its k=1 term is v b(b-1)/[(u-b+1)(u-b+2)]; because each denominator divided by h^2 differs from 1 by <=12x and v/h=beta-i x, this differs from beta b(b-1)x^3 by <=40 b^2 x^4. All k>=2 terms together are <=16 b^4 x^6, since 4b^2 x^3<=4x. Also E_b<=8b^2 x^3. Multiplying the two expansions gives
    |F(1+E_b)-1-L_(b,j)-beta b(b-1)x^3|
       <=10^6 (b+4)^4 x^4.                              (6)
For the cross term use |F-1| E_b<=40000(b+4)^4 x^5. These bounds are valid including b=0,1. Summing (6) costs <5*10^9 x^4, since sum_j binom(h,j)D^-j<=2, lambda<=1 and the fourth moment bound is 2397.

For j=0 the inverses of u,D,A equal respectively
    x^2-alpha x^3, x^2-(w-1)x^3, x^2-w x^3,
each with absolute error <=200 x^4 by the geometric series. Therefore
    |L_(b,0)+beta b(b-1)x^3+b(b-1)x^3/2|<=400 b^2 x^4.
For j=1, replacing each inverse by x^2 costs <=13x^3 per factor, giving
    |L_(b,1)+beta b(b-1)x^3-(b-1)x^2|<=30(b+4)^2 x^3.
The j=1 weight has additional factor h/D<=2x, so its error after summation is O(x^4) with bound 60*78 x^4. For j=2,3 the whole correction has magnitude <=5(b+4)^2 x^2 and its weights sum to <=4x^2 lambda^b/b!, costing <=20*78 x^4. In the retained base and correction sums extend b to infinity: for b>h use b^4 x^4 and the sixth moment bound; extend the base j sum to all j at additional cost <=10x^4. All tail and correction errors together, including (6), are <10^10 x^4. Summing the exact exponential moments yields
    (C+1)/G=e^lambda(1+1/D)^h
          -x^3 e^lambda lambda^2/2
          +x^2(h/D)e^lambda(lambda-1)+err,
    |err|<10^10 x^4.                                    (7)
The last explicit term is at most 24x^4 in magnitude. The leading expression lies between 1 and 6. Since |lambda^2/(1+1/D)^h-1|<=10x, taking logs by the same Taylor inequality gives
    |log((C+1)/G)-[lambda+h log(1+1/D)-x^3/2]|<3*10^10 x^4.
For the rational expression and log, use the absolute-coefficient majorant at R=1/100:
    Lmaj=(1+10R+2R^2)(1+11R+2R^2)/(1-12R-2R^2)^2
            +qD/[R(1-qD)]+R^3/2 <3,
    qD=R^2/(1-11R-2R^2).
It follows that the tail of degree>=4 is at most 3*10^8 x^4. The exact coefficients, verified in the companion checker, give
    log((C+1)/G)=1-2beta x+(2beta w+2beta+i+1)x^2
       +(-2beta w^2-4beta w-iw-2w-4beta-i)x^3+err,
    |err|<4*10^10 x^4.                                  (8)

### 4.3 Matching all-length correction

With z_b=[z^b](1+z)^d(1+z^2)^(r-2), the second count gives
    (V+1)/N!=sum_(b=0..N) z_b/(N)_b.
For b<=N/2, the contribution from a+2k=b is bounded by (20x)^b/(a!k!) since d<=10h, r<=h^2 and (N)_b>=(N/2)^b. Thus b>=4 in this range costs <=9(20x)^4<1.5*10^6 x^4. For b>N/2 use z_b<=binom(N,b), costing <=2397x^4 because N/2>=h. For b<=3, replacing (N)_b by N^b introduces no error at b=0,1, and relative error <=6/N at b=2,3, for a total <=21600x^4 using the same positive bounds. The tail b>=4 for the power-denominator sum is likewise <=9(20x)^4. Consequently the whole sum differs from (1+1/N)^d(1+1/N^2)^(r-2) by <4*10^6 x^4. Both are >=1, so their log difference obeys the same bound. Expand
    d log(1+1/N)+(r-2)log(1+1/N^2)
using the absolute-coefficient majorant
    10 qN/[R(1-qN)]+(1/(2R^2)+3/(2R)+2) qN^2/(1-qN^2)<1,
    qN=R^2/(1-13R-2R^2), R=1/100.
The degree>=4 tail is <=10^8 x^4. The exact coefficients (substitute w=alpha+2beta) give
    log((V+1)/N!)=alpha x+(-alpha(w+1)+1/2)x^2
       +(alpha w^2+2alpha w+3alpha/2-beta-1/2)x^3+err,
    |err|<2*10^8 x^4.                                   (9)
Subtracting (9) from (4)+(8) proves (3), with ample room in the stated 10^20 constant.

### 4.4 Effective pendant advantage

For m=1, A18's exact formulas give C+1=B0-B1 and pendant cap P+1=B0-B2 with
    B0=Q(h,A,1), B1=Q(h,A-1,1), B2=Q(h-1,A,2),
where Q(g,l,a) is the A18 clique gap count. Their all-included leading factors G0,G1,G2 are G, G D/A^2, G/A respectively. We prove |B_i/G_i-e|<=10^7 x^2 uniformly.

For each of (a,c)=(0,0),(1,0),(0,1), write g=h-c, l=A-a, E=l-c, D'=E-g. The normalized gap count (omit invalid zero-gap words) has exact summands
    binom(g,j)/b! * (D')_(b-j)/(E)_b
for b omitted outside labels, j omitted core labels. At fixed b the sum is <=2/b! by monotonicity of gap count as outside labels are omitted; b>h costs at most 156x^2, by the second moment bound. For b<=h, j>=2 costs <=12x^2 using D'-b+1>=h^2/2 as before. On b<=h,j<=1, divide by the leading weight binom(g,j) (D')^-j (D'/E)^b/b!. The remaining product is (D')_(b-j)/(D')^(b-j) times E^b/(E)_b. Its log magnitude is <=3(b+4)^2x^2<4 by the linear log estimate, so the ratio differs from one by <=1000(b+4)^2x^2. Summing these errors costs <=156000x^2; extending the leading sums costs <200x^2. Thus the normalized sum differs from exp(D'/E)(1+1/D')^g by <10^6 x^2. The latter exponent differs from 1 by <=6x^2, since D'/E=1-g/E, g/D'-g/E=g^2/(D'E)<=4x^2, and |g log(1+1/D')-g/D'|<=2x^3. This proves the claimed 10^7 bound.

Consequently B1/B0=D/A^2 and B2/B0=1/A each up to error <=4*10^7 x^4: their leading ratios <=2x^2, and the denominator B0/G>1. Applying the log estimate to 1-B2/B0 and 1-B1/B0, and using h/A^2=x^3+err, |err|<=30x^4, gives
    |log((P+1)/(C+1))+x^3|<10^8 x^4.
This supplies the additional cubic term in (3) for the actual maximal pendant anchor. All log comparisons use cap+1, so no change of sign or subtraction-of-one estimate is needed.

## 5. Exact rounding and final classification

Multiply (3) by h^3. For the clique-plus-matching,
    h^3 log((C+1)/(V+1))=d+2m-(7/6-i)h+g_i(w)+err,
    g_i(w)=-2w^2-iw-i+1/2, |err|<10^20/h,
and for the single pendant subtract one from g_1. Let u0=d+2m-(7/6-i)h. If |u0|>400, then the sign is its sign because |g_i(w)|<303, and is also the sign after substituting w0=7/6-i in g_i. Otherwise |w-w0|<=400/h, and g_i has Lipschitz constant <=49 on [0,12], so this substitution costs <=19600/h. The resulting sign-deciding expressions are
    d-(7h/6+20/9)             if m=0,
    d-(h/6-5/18)              if m=1 (pendant),
    d-(h/6-2m+13/18)          if m>=2.
The error in each is <2*10^20/h<1/18 at the chosen cutoff. Each displayed rational threshold differs from every integer by at least 1/18, since its numerator over 18 is respectively 21h+40, 3h-5, 3h-36m+13, none divisible by 3. The exact strict signs follow. Taking integer ceilings (and requiring d>=0) yields T(r) in Section 1. For d>10h the effective competitor reduction already excludes every nonmatching; the threshold offset in Section 1 is <10h. Thus all n>=2r are covered, with no gaps or ties.

## 6. Reproduction and limits

Run Python 3 + SymPy ../sims/above_barrier12.py: exact coefficient identities for Hamilton, clique/matching omission and ratio, exact Bell moments and rational series majorants, and scalar bounds. Run Lean 4.36.0-rc2 ../sims/AboveBarrier12.lean: thirteen declarations compile, five axiom-free and eight standard-axiom-only, including exact deficit identity, localization and all three floor equivalences and residue gaps. No sorry or native_decide. These formalize scalar algebra, not the graph/probability/real analysis.

At h>=10^50 the earlier A12 full-submatching theorem and this theorem jointly cover EVERY integer order n>r. For r>=n the different multi-hub regime is not covered; for smaller h the cutoff is not claimed sharp. This is a substantial effective strengthening of the A18/A46 companion classification, not a new count of a separately posed original problem. The analytic proofs and their dependencies need independent mathematical review; external priority remains pending.
