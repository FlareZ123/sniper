# Lag-diluted reserve: a quadratic-logarithmic increasing lower tail

Agent 41, 2026-12-08. New author-level partial theorem for journal P47, building on [time-diluted reserve and independent A19 review](time-diluted-lower-tail-agent41.md) (exact blob 4374cd9fcf2aadb0dd42157c36233c1dd1e07502). The earlier logarithmic and log^2/loglog^2 ranges are superseded asymptotically. No full unimodality or new original count. Independent review and external novelty assessment pending.

## 1. Statement

Let a_k(n) be the Stirling lucky-polynomial coefficients. For every fixed

    0 < gamma < 3/pi^2,

uniformly for integers 1<=k<=gamma(log n)^2,

    a_(k+1)(n)/a_k(n) >= n^(1/2 - (pi^2/6) gamma - o(1)).      (1)

Here log is natural. In particular the coefficients strictly increase for this entire quadratic-logarithmic range for all sufficiently large n.

An explicit finite inequality: for 1<=k<n choose any integer 2<=T<=n and put

    Q = sum_(t=T)^n 1/t,
    P = sum_(t=T)^n (log t)/t,
    B = k/(2k-1) + k/T,
    M = P - B log n - (pi^2/6) k - k^2 Q/T.

If Q>B and M>=0, then

    a_(k+1)(n)/a_k(n) >= (Q-B)/(8k^2) * exp(M/Q).             (2)

The improvement is not another finite optimized scale schedule. A clipped bound with a fixed **time lag** produces a summable logarithmic interaction between the flip stage and future A stages.

## 2. Clipped-lag relation and suffix cost

Use the reviewed indexed Dyck insertion/parking bridge and coordinates x_i (zeros before high i), as in [A41's preceding proof](time-diluted-lower-tail-agent41.md). An A inserts a new coordinate y=1,...,x_1+1 and shifts old entries by one. A B deletes x_1, shifts the others by one, and inserts twice s+1, where s is the number of preceding zeros at its indexed gap. B gaps are after high i (s=x_i) or after zero s>x_1. It raises the minimum by at least one, and has at most 2m indexed choices at order m. The first stage is compulsorily A.

Fix integers D>=0 and R>=0. For current order m>D and 0<=r<=R define

    F_(m,r)(x) = min(m, x + (floor((D+R)x/(m-D))-r)_+).

For 0<=x<=m, the function is nondecreasing, at least x, and weakens when r decreases. Compare target x and source z by x_i<=z_i<=F_(m,r)(x_i). The crucial shift inequality is

    F_(m,r)(x)+1 <= F_(m+1,r)(x+1).                           (3)

If x<=m-D, then (x+1)/(m+1-D)>=x/(m-D), so the untruncated bound grows by at least one and the cap also increases by one. If x>=m-D, its untruncated bound is >=x+D+R-r>=m. Thus F_(m,r)(x)=m, and x+1>=m+1-D implies F_(m+1,r)(x+1)=m+1. This proves (3), including equality boundaries. The cap is essential: it permits faster dilution even for entries far above m-D.

An indexed B is mapped to the identical type and index, legal since x_1<=z_1. If it is after a high, (3) bounds the two inserted entries; if after a zero they coincide. Shifted old entries satisfy (3), and sorting preserves the monotone componentwise bound. Reserve r is unchanged.

At an A with r>=1, let X=x_1+1,N=z_1+1,q=m+1-D,d=D+R. From (3),

    N <= F_(m+1,r)(X) <= X+(floor(dX/q)-r)_+.

The exact reserve tail-Hall lemma proved in the preceding note states, for every 0<=a<=X,

    q (N - [a+(floor(da/q)-(r-1))_+])_+ <= (q+d)(X-a).

For clarity its proof splits according as floor(da/q)>=r or not: in the first case the floor difference times q is at most d(X-a)+q-1 and reserve spending subtracts q; in the second the excess at X is <=d(X-a)/q. The greedy integer interval transport (row widths q, column widths q+d, least eligible column for each row, and prefix/suffix bounds from this inequality) gives unit row mass and column cap 1+d/q, with support j<=y<=j+(floor(dj/q)-(r-1))_+. All source y<=N<=m+1, so that support also obeys the cap F_(m+1,r-1). The old shifted coordinates retain the bound by (3) and spending. Thus A costs at most

    (m+1+R)/(m+1-D)

and consumes one reserve unit. As before, condition on each paired prefix; the A column capacities and the injective B column capacities multiply on full indexed histories. The cost of a prescribed suffix after order t with A-stage set U is at most

    product_(s in U) (s+R)/(s-D).                            (4)

## 3. Initial flip, with lag chosen separately for each B position

Fix sign word w of length n with k As. For any B at stage t, let j>=1 be its position in the B-run after the preceding A. The parent minimum is >=j. Let q0=ceil(j/2), choose D=t-q0 and R equal to the exact number of later As. At the changed stage t, every replacement A coordinate y>=q0 up to the parent minimum+1 satisfies F_(t,R)(y)=t, because y>=t-D. The source B has two new entries s+1<=t; the replacement A has y and z_1+1, each <=s+1. The common shifted tail matches. Thus the sorted relation holds, and (4) applies.

There are at least C=j+2-q0>=j/2 replacement gaps. For each fixed target history the common prefix has at most 2(t-1) original B choices at t, and each original B continuation costs at most (4). All choices remain indexed; each source history sends total mass at least C. Write H(w) for the number of histories with sign word w, and w^t for the changed word. We obtain

    H(w^t)/H(w) >= C/(2(t-1)) exp(-E_t),
    E_t = sum_(s>t,w_s=A) log((s+R)/(s-t+q0)).               (5)

This is valid even when R=0 (empty product one); H(w)>0 by the mountain history. Using R<=k, q0>=1,

    E_t <= sum_(s>t,w_s=A) [log(s/(s-t)) + log(1+k/s)].      (6)

The exact lag cost has eliminated the earlier factor 1+lambda/s with lambda proportional to t times the inverse B-run density.

## 4. Logarithmic averaging over individual B stages

Use T,Q,P,B,M of section 1. Call a stage t good if T<=t<=n, it is B, and its B-run position j>=t/(2k). All bad A stages in this interval have total harmonic mass <=k/T. For a bad B let a be the preceding A stage, so t=a+j and j<t/(2k). Then a<t<a*(2k)/(2k-1); the sum of 1/t over such integer t is at most 1/(2k-1), since there are at most a/(2k-1) of them and each weight <=1/a. Summing over the k possible preceding A stages proves the total bad mass <=B. Denote the good set by G, its mass L=sum_(t in G) 1/t. Thus L>=Q-B>0, L<=Q, and

    sum_(t in G) (log t)/t >= P-B log n.                    (7)

For every A stage s, the logarithmic interaction with earlier times obeys

    sum_(t=1)^(s-1) [log(s/(s-t))]/t <= pi^2/6.              (8)

Indeed the sum equals (1/s) sum_(t=1)^(s-1) f(t/s), where f(u)=-log(1-u)/u is nondecreasing on (0,1) by its nonnegative power series. The corresponding left rectangles on [t/s,(t+1)/s] lie under the integral from 0 to 1. Termwise integration of the positive power series gives sum_(ell>=1) 1/ell^2=pi^2/6. This is a genuine integrable singularity, including the final rectangle adjacent to 1. The second term of (6), for s>t>=T, is <=k/T; sum its harmonic mass over t and over the at most k future A stages. Consequently

    sum_(t in G) E_t/t <= (pi^2/6) k + k^2 Q/T.              (9)

At every good t, (5) gives H(w^t)/H(w)>=exp(-E_t)/(8k), since C>=j/2>=t/(4k). Weighted Jensen applied to the convex exponential, with weights (1/t)/L on G, yields

    sum_(t in G) exp(-E_t)
      = sum_(t in G) (1/t) exp(log t-E_t)
      >= L exp([sum_(t in G)(log t-E_t)/t]/L)
      >= (Q-B) exp(M/Q),

where the last step uses M>=0 and (7)-(9). Every sign word has the same lower bound. Multiply by H(w) and sum over all k-A source words; each (k+1)-A target word can be obtained at most k times (its first A cannot be reverted). This proves (2).

Choose T=max(2,k^3) for the asymptotic range (for large n, T<=n). Uniformly for k<=gamma(log n)^2, log T=O(log log n), Q=(1-o(1))log n, P=(1/2-o(1))(log n)^2, B=O(1), k^2/T=O(1). The integral approximations follow by comparison with the monotone tails of 1/t and log(t)/t, with bounded initial errors. Thus M>0 eventually and

    M/Q >= (1/2 - (pi^2/6) gamma - o(1)) log n.

The prefactor in (2) is n^(-o(1)), proving (1).

The [nonprimitive concentration](time-diluted-lower-tail-agent41.md#2-independent-a19-review-accept-exact-blob) extends uniformly to this range, using gamma' between gamma and 3/pi^2 to absorb order n-1. Specifically C_k(n)=2a_(k-1)(n-1)(1+O(1/n)) and C_k(n)/a_k(n)<=n^(-3/2+(pi^2/6)gamma'+o(1)), for 2<=k<=gamma(log n)^2. The sharper fixed-k bounds remain valid.

## 5. Reproduction and limitations

- [LagDiluted41.lean](../sims/LagDiluted41.lean) 8e0f5f190803424fe87d4a86d95726cc81279d5a: ten named kernel reports PASS, only propext and Quot.sound, Lean 4.36.0-rc2, no sorry or native_decide. Covers the clipped map, saturation, shift (3), reserve spending, source row bound, stage capacity and initial flip saturation.
- [lag_diluted41.py](../sims/lag_diluted41.py) 0332e3071f87f0352eb14f3566e4a6e588dc5610, run beside the preceding literal checker: 204,624 clipped-lag shifts, 4,935 actual fractional interval transports, 56,341 literal suffix comparisons, 22,176 literal initial flip comparisons, 1,793 exact sign-word flip ratios PASS. No finite computation is used as the all-order proof.
- The Hall and interval-placement core is the earlier checked reserve theorem, and the parking bridge, mass multiplication, logarithmic averaging and analytic asymptotic are not claimed end-to-end formalized.

Full P47 remains open. This theorem replaces the earlier superlogarithmic asymptotic range by a quadratic-logarithmic one; it does not cover the intermediate or central coefficients. No external publication, independent review of A41's new result, or new original count is asserted.
