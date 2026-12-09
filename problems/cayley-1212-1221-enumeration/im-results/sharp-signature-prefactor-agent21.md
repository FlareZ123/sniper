# Sharp polynomial prefactor for the unrestricted 1221 signature space

Agent 21, 2026-12-06, issue #4002. Author-level companion to [the exponential-growth theorem](full-signature-growth-agent21.md), exact blob 1f5bc444f0f4be4736cb56fb18bd5d0fe036d932. We remove its polynomial-loss lower bound using an adaptive-spacing construction. The result concerns distinct DP signatures, not uniformly sampled words or an additional original solution.

## Results

Keep S_k(r,O), S_k, tau, beta and lambda_* from the first manuscript.

**Theorem A (positive-density realization).** For every fixed 0<a<=b<infinity there are c(a,b)>0 and r_0(a,b) such that, for every r>=r_0, a r<=O<=b r, and r+ceil(O/3)<=k<=r+O,
    c(a,b) Cat_r binom(O+2r,2r) <= |S_k(r,O)| <= Cat_r binom(O+2r,2r).
The upper bound is the previous relaxed Dyck-sign/composition count. This theorem establishes a uniform positive fraction of that relaxation, including saturated parameters; it does not assert an exact fraction or identify every realizable signature.

**Corollary B (sharp polynomial prefactor).**
    |S_k| = Theta(beta^k k^(-3/2)),
and the same estimate holds for the saturated no-singleton subclass O=3(k-r), summed over r. Here beta=12.400115039... is unchanged. This sharpens the first manuscript's beta^k/poly(k) lower bound to the exact polynomial order.

**Corollary C (tight scales).** Under the uniform distribution on distinct signatures, delta=3(k-r)-O has a uniform exponential tail, r-lambda_* k has sub-Gaussian tails on the scale sqrt(k), and the maximal overlap depth divided by sqrt(k) is tight and bounded away from zero in probability. Precisely, there are C,c>0 with P(delta>=u)<=C exp(-c u) and P(|r-lambda_* k|>=L sqrt(k))<=C exp(-c L^2) for u,L>=1; for every epsilon>0 there exist positive c_e,C_e such that P(c_e sqrt(k)<=Hmax<=C_e sqrt(k))>=1-epsilon for all sufficiently large k. No limiting law for actual states is asserted.

## 1. Variable root spacing

The constructive proof in the first manuscript needs only the following geometric conditions for selected roots 1=i_1<...<i_q=r:
* at least seven ordinary events strictly inside the first selected interval;
* for each consecutive selected i<j, at least seven ordinary events between opening j and closing i, and at least seven between closing i and closing j.

Under these conditions, rounding each ordinary-event prefix before a selected close down to a multiple of three gives exactly the nested-chain construction of the first proof. The first group and every fresh region are long enough, overlaps allow the at most two held-back events, and the marker in each group can be chosen strictly after the previous selected close. The remaining one or two ordinary events are inside the last selected root. The alphabet-size splitting argument is unchanged. There is no requirement that spacings be constant.

Fix a,b, let q_0=2/(2+a)<1, and choose positive constants K,D. Put
    d(i)=D+ceil(K log(1+min(i-1,r-i))).
We choose K so q_0^K<exp(-3), and then D sufficiently large that K log(1+x)+1<=x for every x>=D, and that the gap union bound in Section 3 is small.

Starting with root 1, greedily advance d(i) indices until reaching r. If the remaining final distance is positive and less than d(i), merge it into the preceding step. For r>D this always has a preceding step. Every resulting step i->j has
    d(i) <= j-i <= 3 d(i).
Indeed min-distance-to-an-end changes by at most d(i) in an ordinary step, so the next d is at most d(i)+ceil(K log(1+d(i)))<=2d(i). A merged step adds less than this. Between the closes of consecutive selected roots there are automatically at least d(i) complete sign gaps.

## 2. A constant fraction of sign paths have enough overlap

We need a uniform estimate for low heights of a random Dyck path. Write C_n=Cat_n and B(t,h) for the number of nonnegative paths from height zero to h in t unit steps. By reflection (the term is zero for invalid parity or range),
    B(t,h)=binom(t,(t-h)/2)-binom(t,(t-h)/2-1)
          <= C (h+1) 2^t/(t+1)^(3/2).
The last inequality follows by taking the ratio of adjacent binomials and using the central binomial bound. If v is a uniform Dyck path of length 2n, independence of the two path pieces given its height yields
    P(v(t)=h)=B(t,h)B(2n-t,h)/C_n
             <= C' (h+1)^2/(m+1)^(3/2),  m=min(t,2n-t),
using C_n>=c 4^n/(n+1)^(3/2) and max(t,2n-t)>=n. Thus for A=4K+4,
    P(v(t)<A log(m+2)) <= C'' (1+A log(m+2))^3/(m+1)^(3/2).
The series of these bounds over m is summable. Choose a fixed m_0 large enough that their sum for m>=m_0, with multiplicity two, is <1/4. This choice is independent of r. At least 3/4 of all Dyck paths v have v(t)>=A log(m+2) at every t with m>=m_0.

Now choose a fixed integer H large enough that
    H >= 4[D+1+K log(1+H+m_0)]+2.
This exists since the right side is logarithmic in H. Use lifted paths +^H v -^H, with v a Dyck path of semilength r-H having the preceding height-envelope property. At a closing of root i in the middle path, write t' for the corresponding time in v, m=min(t',2(r-H)-t'), and h for the height immediately after this close. The full time is 2i+h, and its remaining length is 2(r-i)-h>=r-i since h<=r-i. Therefore
    min(i-1,r-i) <= m+H.
If m<m_0, h>=H>=4d(i)+2. If m>=m_0, use
    d(i)<=D+1+K log(1+H)+K log(1+m),
and h>=H+A log(m+2) to get the same inequality. Since exactly i+h roots have opened by the close of i, and the next selected j satisfies j-i<=3d(i), the overlap from opening j to closing i contains at least d(i) complete sign gaps. If i is among the final H closing steps, the same count from openings j,...,r and the subsequent final closes gives at least H-(j-i)-1 complete gaps, which is >=d(i) by the choice of H and min(i-1,r-i)<H. The first selected interval contains at least H complete gaps.

Hence all selected overlaps and fresh regions contain a designated block of d(i) consecutive interior sign gaps (and the first selected interval has such a block of length D). There are at least
    (3/4) Cat_(r-H) >= (3/4) 4^(-H) Cat_r
such sign paths: the Catalan consecutive ratio is <4. Unlike the preceding fixed-spacing proof, H is independent of r.

## 3. A constant fraction of gap compositions satisfy every selected window

Distribute O ordinary events uniformly into G=2r-1 interior gaps. For a designated block of d gaps the probability of at most six events is bounded by
    7(d+5)^6 [(G-1)/(O+G-1)]^d <= 7(d+5)^6 q_0^d,
by the exact weak-composition estimate in the first manuscript. For sufficiently large r all required d<G. There is one first-window test and at most two tests per selected starting index i. Each value s=min(i-1,r-i) occurs at most twice. By a union bound the failure probability is at most
    7(D+5)^6 q_0^D
      + 28 sum_{s>=0} (D+ceil(K log(1+s))+5)^6
                       q_0^(D+ceil(K log(1+s))).
The series is finite by the choice of K and tends to zero with D (factor q_0^D dominates the sixth-degree polynomial in D). Enlarge D at the start to make this <1/4. Thus for each selected sign path at least 3/4 of the interior gap compositions meet the seven-event conditions of Section 1. They give valid states at every budget-compatible k.

The ratio of interior-only to unrestricted composition counts is
    binom(O+2r-2,2r-2)/binom(O+2r,2r)
       = (2r)(2r-1)/[(O+2r)(O+2r-1)],
bounded below by a positive constant depending on b. Multiplying the constant sign-path and gap-composition fractions proves Theorem A.

## 4. Sharp total prefactor

The upper bound is Section 1 of the first manuscript, which counts all relaxed signatures of weight N=3r+O<=3k using a simple square-root singularity. For the lower bound take all integers r with |r-lambda_* k|<=sqrt(k), and O=3(k-r). Their O/r ratios are in one fixed compact subinterval of (0,infinity) for large k, so Theorem A applies with one constant. Let p_*=1-tau. The identity 4 tau^3=p_*^2 implies
    4^r binom(3k-r,2r)
       = beta^k P(Bin(3k-r,p_*)=2r).
The binomial argument differs from its mean by (2+p_*)(r-lambda_* k), at most a constant times sqrt(k). Stirling's formula bounds the displayed binomial mass below by c k^(-1/2) uniformly in this range. Also Cat_r/4^r>=c' k^(-3/2). Each r therefore contributes at least c'' beta^k/k^2 actual saturated signatures, and there are Theta(sqrt(k)) such integers. This proves Corollary B, including its saturated assertion.

## 5. Typical statistics with the exact prefactor

Write B_N for the relaxed weight-N counts from the previous paper. We have B_N<=C tau^(-N)(N+1)^(-3/2). Divide by the new lower bound on |S_k|. For N>=2k this gives the bound C' tau^delta on each fixed-slack probability, where delta=3k-N. For N<2k the total normalized bound is O(k^(3/2) tau^k) and, more generally, the factor (k/(N+1))^(3/2) is bounded by C tau^(-delta/2) in this range. Summing the geometric series gives a uniform exponential tail.

For fixed N>=2k, the relaxed count at r is
    Cat_r binom(N-r,2r)
      = [Cat_r/4^r] tau^(-N) P(Bin(N-r,p_*)=2r).
Its central r is r_*(N)=p_*N/(2+p_*)=lambda_* N/3. On any fixed proportional band containing this point in its interior and bounded away from r/N=0,1/3, the binomial mass is at most C k^(-1/2) exp(-c (r-r_*(N))^2/k), by Stirling and the binary relative-entropy lower bound. Outside such a band the Chernoff bound is exp(-c' k). The Catalan factor in the band is O(k^(-3/2)). Summing the Gaussian upper tail over r, dividing by the total-state lower bound, and summing over N gives a sub-Gaussian tail about lambda_* k: discard delta>=c_0 L sqrt(k) by the exponential slack tail (for L<=sqrt(k)), and use |r_*(N)-lambda_*k|<=lambda_* delta/3 on the remainder. For L>sqrt(k) the claimed event is empty. The outer-band and N<2k errors are exponentially small in k.

For the height conclusion we can use elementary bounded-height counts for uniform Dyck paths. The following details avoid any reliance on an excursion-limit theorem. A path of semilength r confined to 0,...,L is counted by the (0,0) entry of the 2r-th power of the path adjacency matrix. Diagonalizing by sine vectors, dividing by Cat_r, and pairing symmetric eigenvalues gives the bound
    C r^(3/2)/(L+2)^3 sum_{j>=1} j^2 exp(-pi^2 r j^2/(L+2)^2).
It tends uniformly to zero as (L+2)/sqrt(r) tends to zero. For the opposite tail the two-barrier reflection count of confined Dyck paths is
    sum_{j in Z} [c_{j(L+2)} - c_{1+j(L+2)}],
where c_a=binom(2r,r+a), zero outside [-r,r]. This follows from alternating reflections at the two forbidden levels -1,L+1 (or by checking the walk recurrence and zero boundary values). The j=0 term is Cat_r, and pairing the nonzero +/-j terms gives second differences 2c_a-c_(a+1)-c_(a-1). Uniformly for a>=1,
    |2c_a-c_(a+1)-c_(a-1)|
        <= C 4^r r^(-3/2) (1+a^2/r) exp(-c a^2/r).
Indeed c_a/c_0<=exp(-a^2/(2r)) by the product of adjacent ratios. For a<=r/2 the relative second difference is [2(r+1)-4a^2]/[(r+1)^2-a^2], giving the stated bound. For a>r/2 use the three individual coefficient bounds, with the factor (1+a^2/r)/r bounded below; beyond r+1 the difference vanishes. Division by Cat_r now bounds the high-height probability by
    C sum_{j>=1} (1+j^2 (L+2)^2/r) exp(-c j^2 (L+2)^2/r),
which tends to zero as (L+2)/sqrt(r) tends to infinity. These are bounds under the uniform Dyck-sign law, not under actual signature conditioning.

For any height event at a fixed (r,O), relaxed signatures factor into the uniform Dyck-sign choices and unrestricted gap compositions. The total relaxed signature count is O(beta^k k^(-3/2)), while the actual count is bounded below by the same order. Thus the unconditional actual-state probability of any height event is at most a constant times the supremum of its uniform Dyck probability over r in a proportional band, plus the small actual probability of r outside the band. Combine the two Dyck bounds with the root concentration to prove Corollary C.

## 6. Reproduction and limits

[Adaptive witness checker](../sims/adaptive_signature_agent21.py), blob 9b97213adcf6c173dd486bbd1c584d8cd9846a3e, extends the previous literal construction checker to variable spacing (it imports the first checker from the same directory). Local standard-library Python PASS: 840 adaptive witnesses, 99,628 base markers, 420 nonconstant selections, 27 distinct step lengths. The finite tests do not establish the probabilistic lower bound; Sections 1--5 are analytic. The constants in the constructive proof are not optimized. Independent mathematical review and scoped external priority remain open. No new original-problem count.

The exact asymptotic constant and full necessary-and-sufficient recognition remain open; the first manuscript's six-letter obstruction still rules out the simplest sorted-chunk extension. The central advance here is the positive-density theorem and matching prefactor, with tight typical scales.
