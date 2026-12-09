# Sparse residual certificate for all-spider unimodality

Director, 2026-12-01. **New quantitative proof compression, not a new original-problem count.** The unconditional Agent36 all-spider candidate consists of [large-order proof](all-spider-entropy-agent36.md) (blob 8c7c5b1835e7783637f87d624cccbc48b0f16fd7) and [finite closure](all-spider-finite-closure-agent36.md) (blob cf4b61bc8b398229d50c898fedbd590372800500). We retain their analytic state lemmas, including the exact local 7/3 slope bound, and replace the exhaustive range N<=74 (53,419,130 leg multisets) by just **4,509,577** precisely specified multisets. Both new certificates were executed successfully. This gives an alternative finite closure conditional on the same analytic prerequisites, not an independent persistent review of the entire all-order proof.

## 1. No-valley framework

Use the notation of Agent36 finite closure: N is the number of nonhub vertices; R=U+xV, U=prod H_L, K=prod K_L, J=prod J_L, V=K-J, where H_1=1+x, K_1=1, J_1=0, H_2=K_2=1+2x, J_2=x. R reverses the domination polynomial. The large-order and 75<=N<=399 arguments are unchanged. The following compression only needs 10<=N<=74; N<10 is fully included in the residual.

A hypothetical weak decrease followed immediately by a strict increase has index i=j+2 with
    max(2,floor(3(N+2)/11)-1) <= j <= floor((N-5)/2).
Write E=(j+1)U_(j+1)/U_j, a0=K_j/U_j, q=V_j/U_j,
    A=(j+1)(N-j-1)/((j+2)(N-j)),
    B=(j+2)(N-j-2)/((j+3)(N-j-1)),
    C=1+(7/3)AB,
    x=1-E_V(j)/E, y=log(1/a0), x_K=1-E_K(j)/E.
The existing proof gives E>(j+1)/(AB), 0<q<=a0=e^(-y), and the necessary inequality
    1-B < q (B/A)(x-lambda1)(x-lambda2),
    lambda1=1-AB, lambda2=1-A, x>lambda1>=lambda2.        (1)
We use Agent36 section 3 event-weighted estimate for one H->K restriction. With discarded rank-j proportion p, its normalized loss is bounded by p m C/(j+1-m), m=1 for length one, m=2 for length>=3, zero for length two. Hence x_K<=b0 y, b0=2C/(j-1).

For ANY valid bound x<=b y+d with b>0, writing lambda=(lambda1+lambda2)/2, AM-GM and maximizing w^2 exp(-w) over w>=0 give
    q(x-lambda1)(x-lambda2) <= 4b^2 exp[-2+(d-lambda)/b].  (2)
Indeed x>lambda1 forces w=y+(d-lambda)/b>0, and x-lambda<=b w. Thus if
    F(b,d)=4b^2 B/[A(1-B) T_12(2+(lambda-d)/b)] < 1,      (3)
where T_12(z)=sum_{k=0}^{12}z^k/k! and z>=0, a valley is impossible. The following two new estimates exploit the short-leg multiplicities rather than using the same final restriction loss for all spiders.

## 2. At least one length-one leg

Let h be the number of length-one legs. Restrict these h free factors H_1=1+x first, in any order; each K_1=1. J=0, hence V=K and x=x_K (no final restriction loss). In a hypothetical valley K_j>0, so h<=N-j. After s of the free factors have been restricted, s=0,...,h-1, the next restriction changes (1+x)W into W, where W is a downset on at most N-s-1 active vertices. Its bad proportion p_s=W_(j-1)/(W_j+W_(j-1)). Double counting extensions gives W_j/W_(j-1)<=(N-s-j)/j and consequently p_s>=j/(N-s). All denominators are positive by K_j>0 and downward closure.

Let y1=sum_{s=0}^{h-1} -log(1-p_s). Then
    y1 >= log[binom(N,j)/binom(N-h,j)] = L.
The m=1 restriction bound is b1 p_s, b1=C/j, rather than b0 p_s. Using p<=-log(1-p) on every factor and telescoping good probabilities proves
    x=x_K <= b0(y-y1)+b1 y1 <= b0 y-(b0-b1)L.            (4)
Insert this in (2). The extra exponential factor exp[-(1-b1/b0)L] is at most exp(-L/2), since 1-b1/b0=(j+1)/(2j)>=1/2. Therefore (1) is impossible whenever the following rational inequality holds:
    F(b0,0)^2 * binom(N-h,j)/binom(N,j) < 1.              (5)
No logarithm or square-root arithmetic is necessary to certify (5).

## 3. No length-one leg; at least three length-two legs

Let r count length-two legs. J_2=x <= (1/2)K_2 coefficientwise, and every other J_L<=K_L coefficientwise. Consequently J<=delta K coefficientwise, delta=2^(-r). At a supported rank set t_j=J_j/K_j in [0,delta]. When K_(j+1)>0,
    E_V(j)/E_K(j)=(1-t_(j+1))/(1-t_j) >= 1-delta.
If K_(j+1)=0 both extension counts vanish, so the resulting inequality remains valid. It follows that
    x <= delta+(1-delta)x_K <= delta+(1-delta)b0 y.        (6)
Apply (3) with b=(1-delta)b0, d=delta. This is a separate improvement for the no-length-one class, even when J_j=0 and J_(j+1)>0; no division by J_j is used.

## 4. Exact residual

The [rational certificate](../sims/spider-reduced-director.py) checks (5) for every potentially remaining (N,j,h) outside the following cutoffs for h>=1:
    
    h:          1  2  3  4  5  6  7  8  9 10 11
    scan N<=:  49 45 41 38 34 30 27 23 23 19 16

For h>=12 there is no residual in N<=74. For h=0, scan N<=74 for r<=2, N<=60 for r=3, and N<=56 for r>=4. All N<10 are included. For every omitted multiset the rational checker excludes each permissible valley index: 17,752 length-one inequalities (worst squared bound 0.982698236666) and 7,722 length-two inequalities (worst bound 0.985353863587). All comparisons are exact rational; displayed decimals are diagnostics only.

Let p3(s) count integer partitions of s into parts at least 3, with p3(0)=1. Independently count the residual using
    sum_{N=1}^{74} sum_{r>=0,2r<=N,N<=cap(r)} p3(N-2r)
      = 4,253,603,
    sum_{h=1}^{11} sum_{N=h}^{cap(h)} sum_{r>=0,2r<=N-h} p3(N-h-2r)
      = 255,974.
Total **4,509,577**, a 91.56% reduction in exhaustive case count relative to 53,419,130.

The [separate C++ certificate](../sims/spider-reduced-director.cpp) recursively enumerates the unordered legs of lengths >=3 in nonincreasing order, adds every permitted r length-two legs and h length-one legs, and forms the exact reversed polynomial. For r length-two legs multiply U,K by (1+2x)^r, shift J by x^r; for h length-one legs multiply U by (1+x)^h and set J=0 (K unchanged). Each rank scan forbids a strict rise following a strict drop. A separate integer-partition DP checks both counts. All polynomial products are nonnegative counts of subsets of disjoint leg sets, so every intermediate product, partial sum, and coefficient is <=2^75; unsigned 128-bit arithmetic is exact. J<=K is asserted before subtraction. N=0 is the single vertex.

Executed:
    python3 sims/spider-reduced-director.py
    PASS one_checks=17752 two_checks=7722 residual=4509577
    worst squared one bound=0.982698236666; worst two bound=0.985353863587
    c++ -O3 -std=c++17 sims/spider-reduced-director.cpp -o /tmp/spider-reduced
    /tmp/spider-reduced
    PASS partitions=4509577 without_ones=4253603 with_ones=255974

This is a rigorous new finite reduction and successful reduced exhaustive replay, using the existing analytic prerequisites. It does not settle arbitrary-length leaf-mode adjacency, establish global log-concavity, substitute for two independent persistent reviews, or claim a Lean certificate. Reviewers #1244/#1245 can use the reduced certificate rather than repeat the full 53-million-partition computation, but must independently check the analytic proof and coverage.
