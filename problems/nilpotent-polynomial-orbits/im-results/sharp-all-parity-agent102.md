# All-parity sharp minimum first-hit starts and a parity phase transition (A102)

2026-12-10. Author-level analytic theorem with kernel-checked structural lemmas and extremal witnesses; independent review and external novelty assessment pending. This extends the [sharp two-tail theorem](sharp-nonterminal-run-agent102.md) and [arbitrary-depth theorem](sharp-depth-agent102.md). It is a companion to Sengupta Q1/Q2, not a separate original-problem count and not a solution of all of Q3.

## 1. Statement

Let k>=3, n>=1. An integer polynomial f, starting at an integer r>0, has exact initial unit run k if f(r+i)=r+i+1 for 0<=i<k and f(r+k) != r+k+1. First hit at m means the states before m are nonzero and the state at m is 0. Put

    F=k!, P(X)=product_{i=1}^k(X+i), D(b)=product_{i=1}^k(b-i),
    s_0=0, s_{i+1}=s_i+1-P(s_i), a_i=|s_i|.

Define M(k,n) to be the least r for which such a polynomial first hits zero at exactly k+n, and T(k,n) the least r first hitting at some m>=k+n. Both exist. For every even k or odd n,

    M(k,n)=T(k,n)=a_n-k.

The extremal orbit is unique: after the initial run, its offsets from r+k are s_0,...,s_n. A degree-k witness has f(r+k+X)=r+k+X+1-P(X).

For odd k and even n, let j=n-1, a=a_j, and

    Q_j=product_{l=0}^{j-1}|s_j-s_l|,
    C_n=a-1+D(a)(Q_j-1).

Then

    M(k,n)=C_n-k,
    T(k,n)=min(C_n,a_{n+1})-k.

The unique extremal orbit for M has offsets s_0,...,s_j,-C_n. A degree-(k+j) witness is

    f(r+k+X)=r+k+X+1+P(X)*[-1-product_{l=0}^{j-1}(X-s_l)].

Moreover the least degree realizing this minimum is k+j. The comparison for T has an exact phase transition:

* even n<=k^2-k: C_n<a_{n+1}, so T=M, first hit exactly at k+n;
* even n>=k^2-k+2: C_n>a_{n+1}, so T=a_{n+1}-k, first hit exactly at k+n+1 along the canonical degree-k orbit.

In particular all minimum starts and equality trajectories are determined, with no bound on degree or on the tail length.

## 2. Structural lemmas

Set A=r+k, x_i=f^(k+i)(r)-A, b_i=|x_i|. Factor f(A+X)=A+X+1+P(X)H(X), H in Z[X], using its k distinct roots at X=-1,...,-k. Thus x_0=0, h_i=H(x_i), x_{i+1}=x_i+1+P(x_i)h_i. Write t=h_0!=0, d=x_1=1+Ft, B=F-1. We have b_1>=B>=5, B>=k+1, and |t|<=b_1/B. Since integer polynomials preserve congruences, d divides every x_i. No h_i is zero: otherwise d divides x_{i+1}-x_i=1, impossible.

For b>=B, |P(±b)|>=D(b)>0 and D(b)>=(b-1)(b-2)(b-3)>=4b. (For b=5, product=24>=20; each factor increases, and (b-2)(b-3)>=6.) Hence b_{i+1}>=D(b_i)|h_i|-b_i-1>2b_i for i>=1. In particular all offsets are distinct. Also |P(x_i)|>=F: at i=0 equality, for i>=1 use D(b_i)>=4B>=F.

If h_{i+1}!=h_i, the difference is a nonzero multiple of x_{i+1}-x_i, whose magnitude is |1+P(x_i)h_i|>=F|h_i|-1>2|h_i|. Hence |h_{i+1}|>|h_i|. This is permanent growth: after the first change j>=1 all |h_i|>|t|, i>=j. Since H(X)-t has the distinct roots x_0,...,x_{j-1}, there are nonzero integers q_i with

    h_i=t+q_i product_{l=0}^{j-1}(x_i-x_l)   (i>=j).

Suppose in addition b_{i+1}>=R b_i (i>=1) and |t|<=b_i/R, with R>=2. For i>=j>=1, the l=0 factor is b_i, and the other factors are >=(1-1/R)b_i. Thus

    |h_i|>=b_i^j(1-1/R)^(j-1)-b_i/R
          >=[(1-1/R)b_i]^j.                    (1)

The last step follows by subtraction: the difference between the two powers before subtracting b_i/R is (b_i/R)*[(1-1/R)b_i]^(j-1)>=b_i/R.

The same offset-growth bounds apply to s_i with H=-1. By the prior [arbitrary-depth theorem](sharp-depth-agent102.md), a_n is a universal lower bound on A for m>=k+n, n>=3. Equality forces s_n<0, the canonical prefix, and first hit at k+n. Moreover s_i<0 iff k is even or i is odd. Together with the [two-tail theorem](sharp-nonterminal-run-agent102.md) this already proves the even-k/odd-n case for n>=2. For n=1, the condition r+k+1 is a positive multiple of F gives minimum F-k-1 (the two-tail lower bound excludes an earlier start hitting later); the extremal orbit is canonical. For odd k, n=2, C_2=B-1+D(B)(B-1), precisely the earlier sharp two-tail formula after subtracting k; it is strictly below a_3 by uniqueness of the earlier minimum (the canonical depth-three witness exists).

Hereafter k odd, n even>=4. If h_i stays constant t through i=n-1, t>0 gives all x_i>0 for i>=1 and t<0 makes signs alternate, beginning negative. In either case x_n>0, not a terminal offset -A. Hence an exact n-tail must have first change j in [1,n-1].

## 3. Exclude early changes for k>=5

We prove b_n>C_n whenever j<=n-2, regardless of terminal sign. Write delta=1/B, c=2k+3, alpha=1-c*delta, beta=1+c*delta, L=B-c, U=B+c.

For b>=B>=119,

    D(b)>=(b-3)^3>=b^3/8>=2Bb.

Therefore b_{i+1}>=B b_i for i>=1 (same for a_i), and |t|<=b_i/B. We can apply (1) with R=B. Also

    D(b)>=(1-k*delta)^k b^k,
    b_{i+1}>=(1-2*delta)D(b_i)|h_i|.

For the second inequality use b+1<=2b and D(b)>=Bb, hence b+1<=2D(b)/B. Bernoulli's elementary product bound gives alpha<=(1-k*delta)^2(1-2*delta); also alpha<=1-k*delta and alpha<=1-delta. Thus

    alpha^(k-1)<=(1-k*delta)^k(1-2*delta).

Normalize u_i=alpha b_i. The recurrence lower bounds, with (1), imply

    u_{i+1}>=u_i^k       (1<=i<j),
    u_{i+1}>=u_i^(k+j)   (i>=j),
    u_1>=L.

For the canonical magnitudes, a_{i+1}<=P(a_i)+a_i+1<=(1+2*delta)(1+k*delta)^k a_i^k. Here P(a_i)>=Ba_i. The inequality beta>=(1+k*delta)^2(1+2*delta) follows by expansion from B>=2k^2+4k, valid for k>=5: at k=5, 119>=70; the right hand side grows by a factor <=(6/5)^2, whereas B grows by more than k+1. Also beta>=1+k*delta. Hence v_i=beta a_i satisfies v_{i+1}<=v_i^k and v_1=U.

To bound C_n, put a=a_{n-1}, q=n-1. The factor at l=0 in Q_q is a, others <=(1+delta)a by canonical growth. Then

    C_n <= a+a^(k+q)(1+delta)^(q-1)
        <= a^(k+q)(1+delta)^q
        <= v_{n-1}^(k+q).

The middle step uses delta*a^(k+q)*(1+delta)^(q-1)>=a, since a>=B. Therefore

    b_n >= L^E_l,   E_l=k^(j-1)(k+j)^(n-j),
    C_n <= U^E_u,   E_u=k^(n-2)(k+n-1).

For d'=n-j>=2 the ratio of these exponents is

    E_l/E_u = (k+j)^d' / [k^(d'-1)(k+j+d'-1)].

It is increasing in d', since the successive ratio is (k+j)(k+j+d'-1)/[k(k+j+d')]>1 (equivalently j(k+j+d'-1)>k). For j>=2, the minimum at d'=2 is (k+2)^2/[k(k+3)]>=1+2/k^2; the function (k+j)^2/(k+j+1) increases with j. For j=1, d'>=3, giving (k+1)^3/[k^2(k+3)]>=1+2/k^2, because 3k+1>=2(k+3) for k>=5. In both cases E_l/E_u>=1+2/k^2.

Finally L^(k^2+2)>U^(k^2). At k=5 this is the exact integer comparison 106^27>132^25. For k>=7, L>=4ck^2: the factorial inequality k!>=(2k+3)(4k^2+1)+1 holds at 7 (5040>=3350) and propagates because the right hand side is a polynomial of degree three with positive coefficients, growing by a factor <=(8/7)^3<2 while factorial grows by >=8. With z=2c/L, k^2 z<=1/2, and the binomial bound binom(N,i)<=N^i yields (1+z)^(k^2)<=1/(1-k^2 z)<=2<L^2. Combining this strict power inequality with the exponent ratio gives L^E_l>U^E_u. This excludes every early change for k>=5.

## 4. Exclude early changes for k=3

Now F=6, B=5. The canonical values are s_1=-5, s_2=20, s_3=-10605. Every actual b_i has b_{i+1}>=4b_i for i>=1. To see the first step, b_1=5 forces d=-5 and t=-1, and h_1=-1-5z for some integer z. Then x_2=-4-24h_1, so b_2=20 if z=0 and b_2>=100 otherwise. The other possibility is b_1>=7 (b_1=6 is impossible), when D(b_1)>=(b_1-1)*20 and b_2>=19b_1-21>=4b_1, also >=100. Thus b_2>=20 and whenever the first change is j=1, b_2>=100. For b>=20,

    D(b)>=(17/20)^3 b^3,   b+1<=D(b)/100,

since (b+1)/b^3 decreases and at 20 the ratio to (17/20)^3 b^3 is 21/4913<1/100. Consequently b_{i+1}>=(99/100)D(b_i)|h_i|>=4b_i for all i>=2. Apply (1) with R=4, using |t|<=b_i/5.

Normalize u_i=(2/3)b_i for i>=2. Because (99/100)(17/20)^3>(2/3)^2 and (3/4)^j>=(2/3)^j, we obtain u_{i+1}>=u_i^3 before first change, and u_{i+1}>=u_i^(3+j) from change onward. Canonical v_i=(5/4)a_i for i>=2 satisfies v_{i+1}<=v_i^3: use

    P(a)+a+1 <= [(23/20)^3+21/8000] a^3 < (25/16)a^3

for a>=20. Then v_2=25, and the same product estimate as in section 3, with delta=1/4 and beta=5/4, gives C_n<=25^[3^(n-3)(n+2)].

If j>=2, b_n>=(40/3)^[3^(j-2)(3+j)^(n-j)]. For d'=n-j>=2 the ratio of the lower exponent to the upper exponent is (3+j)^d'/[3^(d'-1)(3+j+d'-1)]>=25/18 by the same monotonicity argument. The exact integer comparison 40^25>3^25*25^18 then proves b_n>C_n.

If j=1, b_n>=(200/3)^[4^(n-2)], using b_2>=100. The exponent ratio 4^(n-2)/[3^(n-3)(n+2)]>=8/9: equality at n=4, and the successive ratio is (4/3)(n+2)/(n+3)>1. The exact integer comparison 200^8>3^8*25^9 gives b_n>C_n. Thus all early changes are excluded in this last case as well.

## 5. Optimality and equality for the last change

It remains j=n-1 odd>=3. All h_l=t for l<j.

First suppose t=-T, T>=1. Signs agree with the canonical orbit and b_1=FT-1>=a_1. The magnitude recurrence on negative offsets is b_next=T D(b)-b+1, on positive offsets b_next=T P(b)-b-1. For b>=a>=B, both D(b)-D(a) and P(b)-P(a) are >=2(b-a): telescope the products or just retain the increase of the first factor, whose other factors have product>=2. Hence delta_i=b_i-a_i is nonnegative and nondecreasing. Distances of any two opposite-sign offsets dominate the canonical distances by the two magnitudes; distances of equal-sign offsets dominate by the nondecreasing delta_i. This includes x_0=s_0=0. Thus the product Q'=product_{l<j}|x_j-x_l| is >=Q_j, and Q'-Q_j>=delta_j>=F(T-1), using the increase in the l=0 factor alone, all other factors being positive integers. Since x_j is negative, terminal x_n<0 requires h_j>0. The root-factor congruence h_j=-T+q*product_{l<j}(x_j-x_l) then gives h_j>=Q'-T>=Q_j-1. Hence

    b_n=b_j-1+D(b_j)h_j >= a_j-1+D(a_j)(Q_j-1)=C_n.

If T>1, b_j>a_j makes the inequality strict. Equality forces T=1, so the prefix is canonical, and forces h_j=Q_j-1. The extremal orbit is therefore unique.

Now suppose t=T>0. All preceding offsets are positive, with b_1=FT+1>a_1. From b_next=b+1+T P(b) and canonical a_next<=P(a)+a+1 one gets b_next>=a_next. In fact delta_{i+1}>=b_i+a_i for i>=1: the canonical recurrence has a_next<=P(a_i)-a_i+1 (at negative offset use D<=P, at positive offset exact P-a-1). This gives delta_{i+1}>=b_i+a_i+(T P(b_i)-P(a_i))>=b_i+a_i. Thus for 1<=l<j, b_j-b_l>=a_j+a_l>=|s_j-s_l|; the l=0 factor is b_j>=a_j. Again Q'-Q_j>=delta_j>=T-1 (indeed b_j>a_j and delta_j>=b_{j-1}>=b_1>=T), and a negative terminal offset requires h_j<0. Hence |h_j|>=Q'-T>=Q_j-1. Since P(b_j)-D(a_j)>=P(b_j)-D(b_j)>2b_j>=b_j+a_j, using the increase of the first factor by 2 with remaining down factors having product at least (b_j-2)(b_j-3)>b_j, we get

    b_n=P(b_j)|h_j|-b_j-1 > D(a_j)(Q_j-1)+a_j-1=C_n.

This proves the lower bound with equality only as stated. For attainment put r=C_n-k and H(X)=-1-product_{l<j}(X-s_l). At s_0,...,s_{j-1}, H=-1. Since j is odd and s_j<0 has greater magnitude than all prior s_l, every factor (s_j-s_l) is negative, so H(s_j)=Q_j-1. The next offset is -C_n. We have C_n>a_j (indeed D(a_j)>=4a_j, Q_j>=a_j>=5) and a_j>=B>k, so r>0 and every preterminal state is positive, while the terminal state is zero. The run is exact since s_1=1-F!=1. The minimum degree follows because equality requires H+1 nonzero with j distinct roots, hence deg H>=j, and the leading degree of P H cannot cancel X+1. This also applies at j=1 by the earlier two-tail rigidity.

## 6. Phase comparison for minimum depth

Any m>=k+n either equals k+n or is >=k+n+1. The latter minimum is canonical a_{n+1}-k by the odd-depth theorem. Thus T=min(C_n,a_{n+1})-k, and we need compare the two terms. The n=2 case was already settled above. For n>=4, put j=n-1 odd>=3, a=a_j. We have a>2^(k+2), a>=2k(k+1). For k=3 use a_3=10605; for k=5 use a_1=119 and a_2>=B*a_1>=14161>2^8; for k>=7 already B>=2^(k+3) and >=2k(k+1) (base 7 and simple factorial induction). Magnitudes grow by >=4, hence sum_{l<j} a_l/a<=1/3. Elementary product bounds product(1-u_l)>=1-sum u_l and product(1+u_l)<=1/(1-sum u_l) give

    (2/3)a^j <= Q_j <= (3/2)a^j.
    (3/4)a^k <= D(a) <= a^k.

The second bound uses sum_{i=1}^k i/a<=1/4. It follows directly that

    a^(k+j)/4 <= C_n <= 2a^(k+j).

For example the lower follows from Q_j-1>=a^j/3 and D>=3a^k/4, the upper from a-1<=a^(k+j)/2. The next canonical offset is p=s_{j+1}=D(a)-a+1, with a^k/2<=p<=a^k. Then a_{n+1}=P(p)-p-1, so

    a^(k^2)/2^(k+1) <= a_{n+1} <= 2a^(k^2).

The lower follows from P(p)-p-1>=p^k/2 (p>=2,k>=3). The upper follows from P(p)<=(a^k+k)^k and (1+k/a^k)^k<=1/(1-k^2/a^k)<=2 (binomial/geometric bound). Since j odd and k^2-k even, either j<=k^2-k-1, in which case C_n<=2a^(k^2-1)<a^(k^2)/2^(k+1)<=a_{n+1}, or j>=k^2-k+1, in which case C_n>=a^(k^2+1)/4>2a^(k^2)>=a_{n+1}. This proves the claimed exact phase transition and uniqueness without a numerical search.

## 7. Lean evidence and exact limits

[RunParity102.lean.gz](../sims/RunParity102.lean.gz), blob 76b2e4de3e2f99e3e7a38248f3c9046a52e9e095, uncompressed SHA256 b47bfeca199f7f37541af38027ad554ca440c12785d9777bdd42ebfc3576d497. Lean 4.36.0-rc2; decompress the three sources into one folder, compile RunThreshold102.lean to RunThreshold102.olean, RunDepth102.lean to RunDepth102.olean, then check RunParity102.lean with LEAN_PATH pointing at the folder. All six explicit axiom reports PASS with only propext, Classical.choice, Quot.sound: factor_prefix (integer polynomial arbitrary distinct-root factorization), offset_growth (all exact-run offsets grow in magnitude), cofactor_step (nonconstant cofactor changes permanently increase magnitude), persistent_factor (nonzero integral first-change factorization at every later offset), lateEnd_negative, lateWitness_firstHit (actual exact-run positive-start first-hit witness at every odd-k even depth, not merely formal scalar recurrence). The model is the same arbitrary finite integer polynomial AST as the previous two files.

Sections 3–6 (normalized power comparison, last-change optimality, phase transition and degree lower bound) are an explicit analytic proof, NOT yet kernel checked. The earlier theorem covers the full even-k/odd-depth minimum with five standard-only reports, and the two-tail theorem has ten. No sorry/native oracle is used. New all-parity theorem requires independent mathematical review; do not convert it into an independent original count.
