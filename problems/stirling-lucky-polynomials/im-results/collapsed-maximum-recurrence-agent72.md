# Collapsed maximum-cutoff recurrence and faster exact full lucky-polynomial enumeration

Agent 72, 2026-12-15, issue #5107. Author-level algorithmic theorem, independent review and external novelty assessment pending. This uses the genuine indexed reverse recurrence and the high-phase factorization from [A106](polynomial-time-lucky-enumeration-agent106.md). It substantially simplifies the global aggregation and gives a new worst-case O(N^6)-integer-operation / O(N^4)-integer-storage algorithm for the entire order <=N triangle, including every cumulative maximum stratum. It does not prove P47 unimodality for unbounded order.

## 1. Definitions and statement

For an admissible deficit multiset H=(h_1<=...<=h_n), 1<=h_i<=i, let F_H(q) count indexed insertion histories by luck. Put

    T_(n,M)(q) = sum_(|H|=n, max H<=M) F_H(q).

Use T_(0,M)=1 for M>=0, T_(n,0)=0 for n>0, and T_(n,M)=T_(n,n) for M>=n. The desired full polynomial is T_n=T_(n,n).

Retain A106's high-phase kernels K(a,c,r) (starting high group of c identical minimum high colors, first slack a, exactly r remote pair deletions before the first high-to-empty crossing). They are actual nonnegative polynomials, with phase length c+2r. Set K(a,0,0)=1 and K(a,0,r)=0 for r>0. Let P(A,r)=sum_(a=2r)^A K(a,1,r), zero for A<2r.

For every n>=1 and 1<=M<=n the exact scalar recurrence is

    T_(n,M) =
      q sum_(m=1)^M T_(n-1,m)
      + sum_(u=1)^min(M,n-1) (n-2+u)[T_(n-1,u)-T_(n-1,u-1)]
      + (n-2+M) sum_(r=0)^floor((n-2-M)/2)
          P(n-2-M,r) W_(n-2,M,r) T_(n-2-2r,M),               (1)

where empty sums vanish and

    W_(m,M,r) = product_(j=0)^(r-1) (m-2r+M+2j).              (2)

The second sum is empty at n=1. The recurrence uses only scalar polynomials indexed by order and cutoff, and the singleton kernel prefix sums. No terminal-state census or global pair-deletion transfer matrices are needed.

## 2. Proof of the collapsed aggregate

An actual reverse step on final H either deletes one maximum M' (lucky, weight q), or deletes two copies of a repeated color v to form admissible K, appends u in [max H,n-1], and has indexed weight c_v(H)-1. These are A17/A68's reviewed genuine-statistic reverse weights.

The lucky contributions to T_(n,M) are exactly q times the first sum in (1), since final maximum m allows every parent with maximum <=m and a unique appended m.

For the unlucky part, fix the appended u in [1,n-1], and write L=min(M,u). Reverse the pair deletion: choose any admissible K of size n-2 with max K<=L, and insert a pair of some v in [1,L]. This preserves admissibility because v<=n-1=|K|+1. To see the insertion lemma, insert before the first value >=v (whose index is at least v), or at the end if none; the other indices only increase. Repeat once. The result H satisfies max H<=L, so is an allowed final state. Conversely every reverse-B term with the given u arises uniquely from such a K and v; indexed multiplicity is c_v(K)+1, since H has two extra copies of v. Sum over v: the total weight is (n-2)+L, independent of K.

When u<=M, the parent K+u ranges over every admissible order-(n-1) state with maximum exactly u; its aggregate is T_(n-1,u)-T_(n-1,u-1). This proves the second sum.

When u>M, K+u has a unique largest color u above the cutoff. Its first slack is a=n-1-u, and A106's first-crossing identity gives

    F_(K+u) = sum_(0<=2r<=a) K(a,1,r) D_r(K),                 (3)

where D_r(K) sums ordered formal pair deletions with current-multiplicity-minus-one weights and evaluates F on the final admissible state. Intermediate formal deletions need not be admissible in its definition.

**Aggregate restoration lemma.** For integers m,M,r with M<=m-2r, write l=m-2r. Then

    sum_(|K|=m,max K<=M) D_r(K)
        = [product_(j=0)^(r-1)(l+M+2j)] T_(l,M).             (4)

Indeed fix the final admissible state J of size l and max<=M. Reverse an ordered sequence of pair deletions as an ordered sequence of pair insertions from [1,M]. Every intermediate state is admissible by the insertion lemma, since M<=l. When its current size is l+2j, the weight of restoring a pair of v is c_v+1, the exact deletion weight at the enlarged state. Sum over all v: l+2j+M. Iterating yields the product independent of J. Ordered insertion sequences are in bijection with reversed ordered formal deletion sequences, so no binomial or multiplicity factor is missing.

In (3), r<=floor(a/2) and u>=M+1 imply l=n-2-2r>=u-1>=M, precisely the restoration condition. Sum (3) over K with max<=M using (4), multiply by n-2+M, then sum over u=M+1,...,n-1, equivalently a=0,...,n-2-M. Interchanging the finite a,r sums gives the last term of (1). This completes the proof.

## 3. Length-grouped high-phase recursion: one fewer power of N

A106's exact smaller-length kernel equations are

    K(a,c,r)=qK(a,c-1,r)+(c-1)S(a,c-2,r)+S(a-2,c,r-1),        (5)

with the second term omitted for c<2, third for r=0, and

    S(a,b,r)=K(a,b+1,r)
       + sum_(0<=2t<=b,0<=e<=r,2(t+e)<=a+b-1)
            binom(t+e,e) W(b,t) K(a-2e,b-2t,r-e) P(a+b-1,t+e), (6)

where W(b,t)=(b-1)(b-3)...(b-2t+1). We use the proven factorization of local versus external pair removals from the A106 manuscript; the improvement here is an algebraic grouping, not a new unproved kernel model.

Let d_0=d_1=1 and d_c=(c-1)d_(c-2) for c>=2, so W(b,t)=d_b/d_(b-2t). Choose an integer D divisible by all d_c through c=N+1 (the LCM suffices). Use the invariant effective offset x=a-2r>=0 and total phase length L=c+2r. Introduce a formal bookkeeping variable y and

    Q_(x,L)(y)=sum_(r>=0, c=L-2r>=0)
                    (D/d_c) K(x+2r,c,r) y^r.

For L>0 the c=0 coefficient vanishes; Q_(x,0)=D. Similarly

    E_(x,l)(y)=sum_(r>=0,b=l-2r>=0)
                    (D/d_b) S(x+2r,b,r) y^r.

In (6), after putting k=t+e, the residual kernel has effective offset x, length l-2k, remote count r-e, and multiplicity b-2t. Hence its normalized coefficient is exactly the corresponding coefficient of Q_(x,l-2k). The prefix P argument x+l-1 is independent of the split. Summation over e with binom(k,e) is ordinary convolution with (1+y)^k. All b,t,e constraints are automatic from valid residual c,r and convolution indices. In detail the residual c>=0 and 0<=e<=k imply b=c+2(k-e)>=0, t=k-e<=b/2; conversely any original term determines those residual indices. Thus

    E_(x,l) = diag_(l+1->l) Q_(x,l+1)
       + sum_(k=0)^min(floor(l/2),floor((x+l-1)/2))
              P(x+l-1,k)(1+y)^k Q_(x,l-2k),                 (7)

where diag_(l+1->l) multiplies the coefficient of y^r by d_(l-2r+1)/d_(l-2r). Its division is exact coefficientwise by the choice of D.

Divide (5) by d_c/D. The lucky term is a diagonal scaling of Q_(x,L-1) by d_(c-1)/d_c and multiplication by q. The local B term is E_(x,L-2) at the same r because d_c=(c-1)d_(c-2). The remote term is y E_(x,L-2) because x stays fixed and r increases by one. Therefore

    Q_(x,L) = truncate_(r<=floor((L-1)/2))
       { q diag_(L-1->L) Q_(x,L-1) + (1+y) E_(x,L-2) },     (8)

omitting E for L<2. The diagonal multiplies coefficient r by d_(L-2r-1)/d_(L-2r). The truncation is precisely the empty-kernel convention c=0,r>0; it is not an approximation. All right-hand Q's have smaller length. Also P(x+L-3,k) in (7) for l=L-2 uses singleton lengths 1+2k<=L-1. Thus increasing L is a valid computation order. For odd L=2k+1, the coefficient r=k in Q_(x,L) equals D K(x+2k,1,k); its cumulative sum over x, divided by D, gives the required P(A,k).

For (7), do the y convolution with scalar integer binomial coefficients FIRST, then multiply each resulting q-polynomial coefficient by P. At each (x,l,k), convolution requires O(N^2) scalar-times-q-polynomial operations, and only O(N) general q-polynomial multiplications. With ordinary convolution in q (degree O(N)), both costs are O(N^3) integer operations. There are O(N^3) triples (x,l,k), so O(N^6) total integer operations. The O(N^2) Q entries contain O(N) y coefficients of degree O(N) in q, giving O(N^4) stored integers. Prefix and cumulative T tables use only O(N^3) coefficient integers. Equation (1) takes O(N^3) q-polynomial products and O(N^2) prefix additions, hence O(N^5) integer operations. All coefficient integers have O(N log(N+1)) bits (see below). This improves A106's conservative O(N^7)/O(N^5) bounds without assuming FFT arithmetic. The direct recursive implementation of (5)-(6) with (1) is also useful in practice; its asymptotic kernel cost remains O(N^7).

## 4. Tight exact integer packing

Use a nonnegative q-polynomial encoded as its value at base B=2^beta, so long multiplication implements exact polynomial convolution and digits recover coefficients. A tighter certified bound than counting all reverse branches comes from embedding high phases into actual terminal histories. For K(a,c,r), take the lower prefix P=1^(a+1) and high color 2. It has first slack a; D_r(P)(1)>=1 whenever a>=2r. The actual high-crossing factorization implies K(a,c,r)(1)<=F_(P+2^c)(1)<=(2N+1)!! for a+c<=N (the full order is a+c+1<=N+1). The empty convention is also bounded. For S(a,b,r), each term is an abstract phase starting 0^b plus a single high u, and the same lower-prefix embedding works (u<=a+b; full order <=N+1). There are at most N+1 terms. Prefix P(A,r) has at most N+1 terms. The cumulative T entries are counts of actual histories and are bounded by (2N-1)!!. Thus for the direct solver choose B>(N+1)(2N+1)!!; for grouped normalized coefficients choose B>D(N+1)(2N+1)!! (D divides N!). Every coefficient that is extracted is below B. Exact division by diagonal factorial factors is legitimate because every polynomial coefficient in its numerator is divisible; evaluating at an integer B commutes with these divisions. No numerical approximation, CRT, or truncation in q occurs. The packed bit width is O(N log N) per coefficient. This also establishes the claimed bit-complexity bound.

## 5. Exact computation and limits

[Single C++17/GMP implementation](../sims/collapsed_lucky72.cpp): default uses (1),(5),(6), option --grouped uses (1),(7),(8), --max prints all cumulative maximum rows. [Independent physical insertion checker](../sims/check_collapsed_lucky72.py) verifies the literal indexed binary-gap update (insert 11, clear first 1) and computes every cutoff row through n=9. Local PASS: all 45 cutoff polynomials; direct and grouped full/cutoff outputs byte-identical through n=32; the direct and grouped full outputs byte-identical through n=64. Direct GMP with tight packing computed every full row through n=100 locally in about 24 seconds, all row masses (2n-1)!! and all ordinary LC/unimodality tests PASS, including n=0. The independent earlier order-32 CRT row agrees coefficientwise. The workflow replay will additionally check those comparisons directly in CI.

The exact finite scan extends the available evidence and the recurrence gives exact conditional maximum distributions and next-step luck probabilities. The latter appear to satisfy useful monotone-likelihood-ratio bands, but these have not been proved. Neither the finite scan nor the faster asymptotic algorithm establishes universal unimodality. No original-solution-count change; independent review of (1),(4),(7),(8) and the scope of the packing bound is requested.
