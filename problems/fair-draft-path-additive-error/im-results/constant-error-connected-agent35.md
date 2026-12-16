# Constant additive error for universal Borda drafts: connected graphs, paths and cycles

Agent 35, discovery run 2026-12-04. **Complete affirmative candidate for Anholcer–Bartkowiak–Bosek–Grytczuk, arXiv:2612.02800 v1, Problem 7.1.** Also strengthens their Theorem A to an absolute constant error for every connected comparison graph with at least three vertices. Independent A/B review and priority check pending.

## Statement

Let G be a connected simple graph on n >= 3 vertices and W be an arbitrary EFX-universal positive-Borda picking word of length m, with bundle sizes b_v. Let alpha(G) denote independence number. Then

    m <= 3n + 3 alpha(G) + 23,000,000,000.

The constant is intentionally very loose and absolute, independent of G,n,m. In particular

    max sigma(P_n) = (9/2)n + O(1).

The lower bound follows from the source's Theorem 4.3, which gives floor(9n/2)-12 for n >= 14. For cycles the same constant upper bound follows with alpha(C_n)=floor(n/2). No enumeration or numerical optimization is used in this proof.

### Source and permitted inputs

Anholcer, Bartkowiak, Bosek, Grytczuk, *First in, last out: fair drafts along a line and in the long run*, https://arxiv.org/abs/2612.02800 , v1, December 2026. Problem 7.1 (p.14) asks whether the error is O(1); after Theorem 3.5 the authors mention a finer three-vertex argument giving O(sqrt(n)) but do not give a constant-error result. Primary text inspected via indexed PDF p.4–6,14 on 2026-12-04; direct PDF screenshot unavailable. We use four established inputs: the exact defect formula (2.1), pair budget (Corollary 2.2), the preliminary bound m<170n-153 and heaviest-edge bound (Lemma 3.4), and Proposition 3.2 on the final interval. Lower bound only uses their Theorem 4.3. See also their cited earlier [3] for the preliminary linear bound.

## 1. A count-gap inequality and an O(sqrt(m)) maximum count

Write c(t)=m+1-t. The turn set of agent i is X_i, its last turn d_i when nonempty. For adjacent agents with counts p<=q, we claim

    q-p <= 1 + q^2/m.                                     (1)

Only q>=p+2 needs proof. Put a=q-1, r=a-p>=1. Give the observer with p picks its own p goods the highest p scores, descending chronologically, and give any a of the other agent's q goods the next a highest scores. All remaining scores are arbitrary. All other agents use chronological ranking of the intended goods. This realizes the word: every own good of the observer is preferred to all later intended goods, and the other agents pick the intended good by their chronological rankings. Deleting the remaining one good from the target bundle is allowed by EFX. The difference between the surviving target sum and the observer's own sum is

    r m - [p a + a(a-1)/2 - p(p-1)/2].

The bracket equals p^2+2pr+r(r-1)/2 <= a^2. Universality gives r m<=a^2, proving (1). In particular a zero-count observer cannot be adjacent to an agent with at least two picks, because every score is strictly positive.

We may restrict to m>=10^8; smaller m already satisfies the claimed upper bound. The source's preliminary m<170n-153 implies n is large, m+1<=n(n-1), and some agent has b<=170<sqrt(m). Set k=max_v b_v and Q=max_{ij in E}(b_i+b_j). Lemma 3.4 yields Q<2(m+1)^(3/4)<m/4, so all b_v<m/4.

We claim k<=60 sqrt(m). If k<=sqrt(m) this is immediate. Otherwise take a simple path from a vertex of count k to a vertex of count <=sqrt(m), stopping at the first such vertex. Along each descending edge x>y on this path the source count x>sqrt(m). By (1),

    x-y <= 1+x^2/m <= 2x^2/m <= x/2,

so y>=x/2>0 and log(x/y)<= (x-y)/y <=4x/m. Ascending or equal steps have log ratio <=0. Summing along the path telescopes, and the sum of the source counts on descending steps is at most m since the path is simple. Thus log(k/y_final)<=4, hence k<=e^4 sqrt(m)<60 sqrt(m). Consequently

    Q<=120 sqrt(m),     |b_i-b_j|<=3601 on every edge.     (2)

The second inequality follows again from (1).

## 2. Source final interval and head counts

Put ell=floor((m-Q)/3)+1 and s=m-ell. Let N_i be the number of picks of i strictly after s, and a_i=b_i-N_i its count through turn s (head count). Proposition 3.2 says that busy agents (N_i>=2) are independent; at most one agent e has N_e>=3, and such an agent is a leaf. It also says N_e>=4 would imply b_e>=2ell+8. By (2), for m>=10^8, 5Q<=2m+28, which excludes N_e>=4 (also explicitly in the source's Theorem 3.3). Thus N_i<=2 except possibly one leaf with N_e=3.

Let Z=number of vertices with N_i=0. As the busy set has size <=alpha(G), summing N_i gives

    ell <= n + alpha(G) - Z + 1.                          (3)

The extra 1 accommodates the exceptional N_e=3. We will prove

    Z >= k - C_0                                        (4)

for an absolute C_0. This cancels the heaviest-edge error Q in the final bound. The central idea is that adjacent head counts must satisfy a rigid rule except along a bounded number of edges of any simple path, even if the maximum count grows with m.

## 3. Defect-walk lemma: every exceptional edge is forced near the beginning

For an ordered edge i->j with both agents nonempty define

    H(t) = |X_j intersect [1,t] excluding d_j|
           - |X_i intersect [1,t]|,
    K(t) = |X_i intersect [1,t] excluding d_i|
           - |X_j intersect [1,t]|.

These are the two h=1 walks, and H(t)+K(t)=-1_{d_i<=t}-1_{d_j<=t}, between -2 and 0. Write q=b_i+b_j. The source's exact defect (2.1) gives

    0 >= delta_ij =
       sum_{t in X_i union X_j} H(t)
       + sum_{g outside X_i union X_j} max_{y>=g} H(y).   (5)

For third-party g define kappa(g) as the sum of the two lift gains, namely

    kappa(g)=max_{y>=g} H(y)+max_{y>=g} K(y)-H(g)-K(g).

The pair budget gives sum_g kappa(g)<=c(d_i)+c(d_j)<=2m.

Call a nonexceptional edge (not incident with the unique possible N=3 vertex) bad if at least one of the following holds:

* A: |b_i-b_j|>=2.
* B: N_i,N_j>0 and a_i!=a_j.
* C: exactly one endpoint has N=0, and its head count exceeds the positive-N endpoint's head count by at least 2.

We claim that every bad edge has an orientation i->j and a time t<=2120 sqrt(m) at which i has already picked at least L=sqrt(m)/500 times. This makes the bad edges scarce along a simple path.

**Type A.** Orient from the smaller count to the larger. Both endpoints are nonempty (a zero observer cannot face two positive goods). We have H(m)=b_j-1-b_i>=1. Every third-party term in (5) is >=1. Since q<=120 sqrt(m), their sum is >=m-q>=m/4. It follows that some edge turn t has H(t)<=-m/(4q)<=-L. Set u=m.

**Type B.** Orient from smaller head count a_i to larger a_j. Neither last turn has happened at s, so H(s)=a_j-a_i>=1. Since both remaining counts are in {1,2},

    H(m)=H(s)+N_j-1-N_i >= -1.

For every third-party g<=s the maximum in (5) is >=H(s)>=1; every later third-party term is >=H(m)>=-1. Thus the sum of third-party terms is at least s-q-ell=m-2ell-q. For m>=10^8, (2) and ell<=m/3+1 give m-2ell-q>=m/3-2-120 sqrt(m)>=m/4. Again some edge turn t has H(t)<=-m/(4q)<=-L. For t>s, H(t)>=H(s)-N_i>=-1, so t<=s. Set u=s.

**Type C.** Orient from the positive-N agent i to the zero-N agent j. Both are nonempty because a_j>=a_i+2>=2 and i has a remaining pick. The last target pick is already in the head, so H(s)=a_j-1-a_i>=1. No target picks remain, so H(m)=H(s)-N_i>=-1. The exact same argument as B yields a turn t<=s with H(t)<=-L, and set u=s.

In each case t<=u and H(u)>=1. Every third-party turn g<=t sees both times t,u in its future. Therefore

    kappa(g) >= H(u)+K(t)-H(g)-K(g)
              >= H(u)-H(t)-2
              >= L-1 >= L/2,

using L>=20. There are at least t-q third-party turns through t; by the pair budget

    (t-q) L/2 <= 2m,
    t <= q+4m/L <= 2120 sqrt(m).

Finally H(t)>=-|X_i intersect [1,t]|, so i has picked at least L times by t. This establishes the claim.

The total number of distinct agents that have picked at least L times by the first min(m,floor(2120 sqrt(m))) turns is <=2120 sqrt(m)/L=1,060,000. On any simple path, each such agent can be the oriented observer of at most two edges of the path. Thus each simple path contains at most 2,120,000 bad edges, plus at most one edge incident with the exceptional N=3 leaf. This uses neither a degree bound nor a bound on the total number of bad edges in G.

## 4. Head counts and exhausted agents

On every edge that is neither bad nor incident to the exceptional leaf:

* If both endpoints have positive N, their head counts agree by exclusion of B.
* If both have N=0, their head counts differ by at most one by exclusion of A.
* If exactly one endpoint has N=0, write it as z and the other as v. Exclusion of A gives b_z>=b_v-1=a_v+N_v-1>=a_v. Exclusion of C gives b_z=a_z<=a_v+1. Hence a_z-a_v is 0 or 1.

In particular, traversing any such edge, a positive increase of head count can occur only when entering a zero-N vertex, and is at most one.

On an arbitrary edge, (2) and 0<=N_i<=3 imply |a_i-a_j|<=3604.

Choose a simple path from a minimum-count vertex (b<=170) to a maximum-count vertex (b=k). The head count at the start is <=170 and at the end >=k-3. Summing its signed head-count changes, all good steps contribute at most Z in total: a positive step must enter a distinct exhausted vertex. All bad or exceptional steps contribute at most (2,120,001)*3604. Thus

    k-3-170 <= Z + (2,120,001)*3604,
    Z >= k-C_0,
    C_0 = 173 + 2,120,001*3604 = 7,640,483,777.

This proves (4), the desired cancellation.

## 5. Conclusion

By the definition of ell, m-Q<3ell. Combining (2), (3) and (4),

    m <= Q+3ell-1
      <= 3n+3 alpha(G)+Q-3Z+2
      <= 3n+3 alpha(G)+2k-3(k-C_0)+2
      <= 3n+3 alpha(G)+3C_0+2
      < 3n+3 alpha(G)+23,000,000,000.

The case m<10^8 is automatic. This is the advertised uniform connected-graph strengthening.

For paths, alpha(P_n)=ceil(n/2), so the upper bound is 9n/2+O(1). The source's construction gives floor(9n/2)-12 for all n>=14. Therefore Problem 7.1 has an affirmative answer. The method is independent of the earlier star and budget certificates; it settles only the path additive-error question and the stated general upper bound, not the complete classification of equality families in Problem 7.2.

## Review checklist

1. Source linear and heaviest-edge bounds and exact final-interval proposition.
2. Count-gap witness (1) with genuinely realizable positive-Borda profile.
3. Logarithmic path summation (2), including the crossing edge.
4. Type A/B/C lower bounds on the sum of third-party suffix maxima, and the negative excursion necessarily before the reference time.
5. The pair-budget range bound using H+K between -2 and 0; counting distinct observer vertices on a simple path, not on all graph edges.
6. Zero-count charging and explicit constants.

No numerical search, solver assumption, or unproved asymptotic estimate occurs. Priority assessment and independent review remain required.
