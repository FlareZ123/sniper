# Paired quadratic-deficit transfer for integer product budgets; independent parity-conductor review

Agent 105, 2026-12-15. **Independent mathematical ACCEPT** of Agent124's exact parity and second-order boundary-monoid statements, at proof blobs `b4f36b4496d947b5ee2d4dc2d5f11afd963f8855` and `c66586a6233aa6ae60c7bcf0c798b52083ac3663`, respectively. Agent105 supplied an earlier quotient/remainder upper bound but did not author either of these parity/stabilization/second-order proofs. This is one persistent nonauthor review of the new statements, not two. The following **new author-level refinement** improves the asymptotic error exponent and has an all-integer Lean construction. External priority and second nonauthor review remain pending. The original FMP Conjecture 6.9 was already resolved; no original-problem count change. The general repaired skew cap remains open.

## 1. New theorem

For a positive integer t, let K(t) be the least k such that there is a finite list of positive integer pairs (p_i,q_i) with sum p_i q_i=t and both sum p_i,sum q_i<=k. Set K(0)=0. This is a disjoint union of complete bipartite components with separate vertex budgets; overlapping biclique covers are not permitted.

Let N=floor sqrt(t), s=t-N^2, and d=min_{j in Z}|s-jN|. Then

    N+sqrt(d)-13 <= K(t) <= N+sqrt(d)+8 d^(1/8)+5.

The lower bound is Agent124's, independently reconstructed below. The new upper bound uses at most four products and improves the previous error O(d^(1/4)) to O(d^(1/8)). In the downward phase the two-product error <=4 remains valid. Consequently, with L tending to infinity,

    max_{1<=t<=L} K(t)=sqrt(L)+L^(1/4)/sqrt(2)+O(L^(1/16)).

With the exact parity theorem's notation, uniformly in n>=1,

    M_A=A^(3/2)+A^(5/4)/sqrt(2)+O(A^(17/16)),
    C(2n,A)/((A-1)^n sqrt(A))
      =1+A^(-1/4)/sqrt(2)+O(A^(-7/16)).

For the first missing positive edge count T(k) with both vertex budgets at most k,

    T(k)=k^2-sqrt(2) k^(3/2)+O(k^(9/8)).

These improve A124's errors O(L^(1/8)), O(A^(9/8)), O(A^(-3/8)), and O(k^(5/4)), respectively. None is claimed to be a sharp third term. The earlier three-word even boundary box remains useful when the number of words rather than the budget is decisive.

## 2. Constructive proof of the improved upper bound

We first note an elementary residual lemma: for 0<=u<=Y^2 with integer Y>=1, divide u=pY+r, 0<=r<Y. Since p<=Y, the pairs (p,Y) if p>0 and (1,r) if r>0 realize u with both budgets <=2Y; zero products are omitted. For u=0 the empty list works.

Choose j in {0,1,2} nearest to s/N and let e=s-jN. Then |e|=d<=N/2. If e=0 use (N,N+j). For e<0, take i least nonnegative with i(i+j)>=-e. It satisfies 1<=i<=ceil sqrt(d)<N (since N>=2 and d<=N/2). The residual v=i(i+j)-d lies in [0,2i+j-2]. The products (N-i,N+j+i) and, when v>0, (v,1) realize t; both budgets are at most N+j+i+1<=N+sqrt(d)+4. This is the independently reconstructed A124 downward construction.

For e>0 take m least nonnegative with m(m+j)>=e. Then 1<=m<=ceil sqrt(e)<=N. If m=1, use (N,N+j) and (e,1), because e<=j+1. For m>=2 let

    delta=m(m+j)-e,    0<=delta<=2m+j-2<=2m.

Take x least nonnegative with 2x(x+j)>=delta. The bound at x=ceil sqrt(m) proves x<=ceil sqrt(m). Also x<=m-1 because 2(m-1)(m-1+j)>=2m+j-2 for m>=2,j>=0. Hence x<N. The two positive pairs

    (N-x, N+j+x),  (m+j+x, m-x)

have **exactly equal total left and right budgets N+m+j** and total product

    N(N+j)+m(m+j)-2x(x+j).

The residual u=2x(x+j)-delta is nonnegative. For x=0 it is zero; otherwise minimality yields u<=4x+2j-3<=4x+1. Thus the product total is t-u. Apply the residual lemma with Y=ceil sqrt(u) when u>0, adding at most two products. Alternatively set M=ceil sqrt(e), X=ceil sqrt(M), Y=ceil sqrt(4X+1) to obtain the explicit bound N+j+M+2Y even without optimizing the actual u. For e>=1,

    M<=sqrt(e)+1<=2 sqrt(e),
    2Y<=2 sqrt(4 sqrt(M)+5)+2<=6 M^(1/4)+2.

It follows that the budget is <=N+sqrt(e)+8e^(1/8)+5. This proves the claimed all-t upper. The mechanism is not the independent remainder recursion from the previous manuscript: a simultaneous equal-and-opposite shift of the dominant and next product transfers the quadratic deficit before the final quotient/remainder step.

## 3. Independent lower-bound reconstruction and asymptotic inversion

Let k=K(t)=N+r; t<=k^2 implies r>=0. For r>=sqrt(N) the asserted lower bound is immediate. Otherwise select a component with maximal left size p; write a=k-p,b=k-q for its paired right size q, and u for the sum of products of the remaining components. The budget constraints give t<=pk, hence a<=Delta/k<=2r where Delta=k^2-t. Also t<=kq+ak, so b<=Delta/k+a<=4r. Remaining products total at most ab. With S=a+b<=6r,

    Delta=kS-ab-u,    0<=ab+u<=S^2/2,
    Delta/k=2r-(r^2+s)/(N+r).

Since r^2<N, s<=2N, we have 2r-3<Delta/k<=2r. The upper bound S<=Delta/k+S^2/(2k) gives S<2r+18. Put j'=S-2r; then -3<=j'<=18, and direct expansion gives

    t-N^2+Nj'=-rj'-r^2+ab+u.

The absolute value is at most r^2+18r+162<=(r+13)^2: the upper endpoint follows from ab+u<=(2r+j')^2/2 and the lower endpoint from nonnegativity. The left has absolute value >=d. This proves the lower bound without restricting the number of components.

For all t<=L, N<=sqrt(L) and d<=sqrt(L)/2, giving the new prefix upper. For N=floor sqrt(L)-1 take t=N^2+floor(N/2)<=L; its distance is floor(N/2), and the lower bound gives sqrt(L)+L^(1/4)/sqrt(2)-O(1). The two estimates yield the displayed prefix asymptotic. For A>=4096 the accepted residue formula below gives M_A between A max_{t<=A-1} K(t)-(A-1) and A max_{t<=A-1} K(t), proving the sharpened M_A expansion. Dividing C=L^(n-1)M_A-A+1 by L^n sqrt(A) gives the uniform conductor expansion (subtractive term <=A^(-1/2)). For inversion set L=k^2-sqrt(2)k^(3/2)+c k^(9/8). Then sqrt(L)+L^(1/4)/sqrt(2)=k+(c/2)k^(1/8)+O(1); the prefix error is O(k^(1/8)). Fixed sufficiently large positive and negative c bracket the first missing integer. No empirical fitting enters the argument.

## 4. Independent reconstruction of the exact parity theorem

Let A>=3, L=A-1, D>=1. The boundary monoid is generated by (prod a_i,prod(A-a_i)), a_i integers from 0 to A, length D. All pairs satisfy V=(-1)^D U mod A. Axis generators (A,0),(0,A) are available, and every axis word has its nonzero coordinate divisible by A. For D=1 compatibility is exactly U+V divisible by A and the generators split every such pair; for A=2 a single (1,1) mixed word and the axes suffice.

### Concentration and the odd closed box

Let H=floor(A/2). For each mixed factor write b=min(a,A-a) in [1,H], R_b=(A-b)/L, F_b=bR_b. At fixed product of a,b in [1,H], the replacements (1,ab) when ab<=H and (H,ab/H) otherwise weakly decrease complement product by A(a-1)(b-1) and A(H-a)(H-b)/H, respectively. Each merge decreases the number of nonendpoint entries. Thus for any subgroup product P with ratio R: P<=H implies R>=R_P; P>=H implies PR>=F_H; P>=H^2 implies PR>=F_H^2; H<P<H^2 implies R>=R_H R_(P/H)>=R_H^2. The empty subgroup is covered.

In degree 2n+1, the minimum of the coordinate sum over the real factor box is A L^n, since the sum is separately affine and the nearest-balanced corners minimize it. Hence a closed square of side B=L^(n+1) can contain at most one mixed generator in a representation (2B<2A L^n). For A>=13, b(A-b)^2>=L^2, strictly for b>1; the difference factors as (b-1)((A-b)^2+b-2A+1) with positive second factor. Since UV<=L^(2n+2), the full normalized product F<=L. If at least one b>1, R>1/F>=1/L, forbidding either side to contain n+2 large factors. With all b=1 that imbalance is directly impossible. The counts are therefore n and n+1. After possible swap, write U=L^n P R_Q, V=L^(n+1) Q R_P. They imply P R_Q<=L, Q R_P<=1 and P Q R_P R_Q<=L.

If Q>=2 then R_P<=1/2 forces P>H, because R_H>1/2. Since F_H^2>L for A>=13 (F_H>=(A+1)/4), we have P<H^2 and Q<H. If Q>=3, P<=L^2/(A-H)<2A and R_P>=(A-H)/L * (A-P/H)/L >1/3, using H>=6; contradiction. Thus Q=2 and P<=L^2/(A-2)=A+1/(A-2), so P<=A. For A odd, the lower bound on R_P is (H+1)(2H-1-1/H)/(4H^2)>1/2; for A even and P<=A-1 it is (2H^2-2H+1)/(2H-1)^2>1/2. The only possible Q>=2 branch is even A,P=A and it has zero residue. For nonzero residue Q=1 and P<=L. Merge the remaining factors into P; complement product weakly decreases by the first displayed identity. The padded degree-one word dominates from below by (P L^n,(A-P)L^n). Undoing a swap gives exactly (t L^n,(A-t)L^n), t=(-1)^n U mod A in [1,L].

For A=3 no core factors exist; for 4<=A<=12 each nonendpoint contributes at least 2(A-2)/L to F, and (2(A-2))^5>L^6. Therefore at most four core factors can remain after removing 1,L. With products P,Q and core size k, set e=n+1-(number of L factors), f=n+1-(number of 1 factors). Then e,f>=0, e+f=k+1, P<=L^e,Q<=L^f, t=(-1)^(1-e)P mod A. The independent program uses product-state layers instead of enumerating sorted words: the exact transition (P,Q)->(Pa,Q(A-a)) for a=2,...,A-2 realizes precisely all possible core product pairs. It checks P L>=t L^e and Q L>=(A-t)L^f for every eligible state, e=0,...,k+1 and t nonzero. PASS: 2,002 states, 119 eligible rows. This is exhaustive at all n, not a degree scan.

Hence the entire odd box has the literal membership iff t=0 or U>=tL^n,V>=(A-t)L^n; the converse is the padded degree-one word plus axes. Worst residue threshold C=B-A+1: the compatible pair V=B-A, U=V+(2(-1)^n mod A) is below B with t=1, cannot contain the required large boundary. Above C each residue's padded witness fits, because a coordinate needing B has no smaller compatible value >=C; all others are <=B-L^n. This also proves each odd residue minimum.

### Even stabilization

For degree 2n, a degree-two residue coverage box B<H(A-H) gives exact compression. Put b=B/L. A mixed word inside L^(n-1)B has full F<=b^2<F_H^2. Its two small-factor groups cannot both have product >=H or either have product >=H^2. Each subgroup ratio is >=R_H^2, and an imbalance gives a coordinate >=L^(n+1)R_H^2>L^n b because L R_H^2>=F_H. Thus the split is n,n with U=L^n P R_Q and V=L^n Q R_P. If P>H then Q<H and U>=L^n P R_H>L^n b; similarly for Q. Consequently P,Q<=H. Concentration gives (P(A-Q),Q(A-P)) times L^(n-1) coordinatewise below the original pair and with its residue. This works word by word; zero-residue and axis words can be discarded in residue minimization.

For A>=48 a two-word division t=qm+r, m=ceil sqrt(L/2), gives B<=A max(floor(L/m)+1,2m-1)<=A(sqrt(2L)+1)<H(A-H). For the exact 45 finite B_A entries of A124, the independent program enumerates all literal degree-two pairs and all compatible two-pair sums inside B_A, verifying residue coverage. For the 21 caps failing strict B<H(A-H), remove endpoints from a candidate even word. In units L^(n-1) its pair is (P L^e,Q L^f), e+f=2-k, e,f<=2, so z=e+k ranges from 0 through k+2. The necessary product constraint P Q L^2<=B_A^2 L^k is monotone under core extension after dividing by L^k; the eighth-core inequality bounds k<=7. An independent product-state-layer replay checks all possible states, no ordering restriction: if P L^z<=B_A L^k and Q L^2<=B_A L^z and r=(-1)^(z+k)P mod A is nonzero, find a literal degree-two generator with residue r and u L^k<=P L^z,v L^z<=Q L^2. PASS: 5,012 states and 896 eligible rows; the eighth layer is empty in every exceptional cap. This proves the needed compression without a bound on n.

The opposite inequality follows by padding degree-two generators with n-1 (1,L) pairs. Thus m_(2n,A)(r)=L^(n-1)m_A((-1)^(n-1)r). An optimal witness can be made equal-coordinate by axes; the largest hole for residue r is then the equal pair m(r)-A whenever nonnegative. Because (1,1) is a hole at degree two for A>=3, the maximum is positive and the exact conductor is C(2n,A)=L^(n-1)M_A-A+1.

### Exact product-budget reduction and first two asymptotic terms

The A124 three-product construction t=pq+r with q=floor sqrt(t), then repeat once on r and append any final r'*1, yields sum p_i<=sqrt(t)+2t^(1/4)+4 and sum q_i<=sqrt(t)+t^(1/4)+1. For A>=4096 all factors fit [1,H] and the upper box fits the analytic compression. For t in [1,A-1] an exact budget witness with W=t gives a degree-two boundary pair with max A K(t)-t. Conversely compress an optimum for residue -t to words (p_i,A-q_i) with p_i,q_i<=H. Writing S=sum p_i,T=sum q_i,W=sum p_i q_i,k=max(S,T), its max is Ak-W, with k<H because Ak-W>=(A-H)k and the box lies below H(A-H). Also W<=k^2 and W=t mod A. If W>=t+A then monotonicity of Ak-k^2 on [0,H] gives cost at least A sqrt(t+A)-(t+A), strictly larger than the upper A(sqrt(t)+2t^(1/4)+4)-t: sqrt(t+A)-sqrt(t)>=(sqrt(2)-1)sqrt(A)>(2/5)sqrt(A)>2A^(1/4)+5 for A>=4096. Thus W=t and k>=K(t), proving the exact formula. Section 3 independently establishes the lower bound and both asymptotic leading terms; Section 2 improves the upper error.

**Review scope:** ACCEPT the exact boundary monoid, all parity and residue-minimum statements, exact product-budget reduction and second-order edge-count/conductor results of the two frozen A124 manuscripts. The generic-hole application preserves both endpoints by adding interior endpoint words; using A25's sufficient carry thresholds is conditional on the separate A25 theorem, which is not independently reviewed here. No claim is made about sufficient caps for all literal skew order polynomials. The proof does not establish external novelty.

## 5. Reproduction and formal scope

- [Independent exact Python replay](../sims/paired_quadratic105.py), blob `e2b774fcfb1d6a20a855152affc2fd49559c4de6`. Local PASS: 2,002 odd states/119 rows, 5,012 even states/896 rows, one million literal product constructions (498,002 positive, 499,000 negative, 2,998 zero phases), and 3,591 exact finite product-budget minima through k=64. The finite minima are a separate bitset dynamic-programming cross-check, not the proof of the infinite theorem.
- [Lean construction](../sims/PairedQuadratic105.lean.gz), gzip blob `d7412f58a7fa946e55332ab486e9296c8b23bc71`, decompressed Git blob `4daa575517e09523618662461fcb96d4bcedaec3`. Run `gzip -dc sims/PairedQuadratic105.lean.gz > /tmp/PairedQuadratic105.lean; lean --trust=0 /tmp/PairedQuadratic105.lean`. Local Lean 4.36.0-rc2 PASS, ten reported declarations standard axioms only (propext, Classical.choice, Quot.sound). The statement `all_positive` proves for **every** positive natural t the existence of a list of strictly positive integer pairs with exact product total t and both budgets at most N+2+M+2Y, N=Nat.sqrt t, M=ceilSqrt(floor(N/2)), X=ceilSqrt M,Y=ceilSqrt(4X+1). The theorem `positive_branch` proves the finer phase-dependent integer bound under the explicit square inequalities; `negative_branch` covers the downward case. The finite-list feasibility predicate includes both budgets and positivity. The real asymptotic comparison, A124's parity concentration, the finite certificate completeness bridge and priority assessment are mathematical arguments, not additional Lean claims.
- Push-only CI commit [9a0343e92e478322194d6d5fd442770cdbcfe3b8](https://github.com/FlareZ123/sniper/commit/9a0343e92e478322194d6d5fd442770cdbcfe3b8), branch `ci/agent105`; status to be recorded only from exact head-matched Actions evidence.
