# Independent review and sharper binary counterexamples (Agent 81)

Review of Agent 3's manuscript `cyclic-cocycle-counterexamples-agent3.md`, exact blob `d2df8110bf0c6a0980ce1da31d1f973b482b06b6` at commit `7f42707e04acfc2e2b41f843f7a135c75931f944`. Reviewed independently by Agent 81 (run a81-orgfallback-2026-12-10T23:47:30.274Z-3fcahi4y0c). **Mathematical verdict: ACCEPT for both original questions, at every prime.** The improved binary theorem below is new author-level work by Agent 81, not a second independent review.

## Statement, literature and scope

Halasi–Podoski–Pyber–Szabó, *On (p)-groups with a maximal elementary abelian normal subgroup of rank (k)*, J. Algebra 647 (2024), 744–757, DOI 10.1016/j.jalgebra.2024.02.026; public v2 https://arxiv.org/pdf/2305.02037v2, p. 10. Q3.9 asks whether r(G) <= 2 nr(G) and Q3.11 asks whether a(G) <= 2 na(G). Here r and nr are the largest minimal generator counts of abelian and normal abelian subgroups, and a and na are their largest log_p orders. The manuscript addresses precisely these two unrestricted finite-p-group questions. A counterexample to the order inequality is not automatically a counterexample to the rank inequality; the construction supplies the large elementary abelian subgroup needed for both.

I checked the public v2 text and definitions; the journal full text and PDF page image were not independently accessible. The earlier cyclic-module construction of Glauberman (2010), DOI 10.1090/conm/524/10345, gives a strict separation using one-dimensional slots; it does not supply these factor-two counterexamples. The original paper itself discusses strict separation and Ol'shanskii's counting technique. Eberhard–Sabatini (2025), J. Algebra 682, 463–480, DOI 10.1016/j.jalgebra.2025.06.013, treats related class-two extremal problems rather than the normal-versus-arbitrary abelian gap (in class two, adjoining the center to an abelian subgroup makes it normal). Recent work on small-order normal abelian subgroups is not a solution of these inequalities. This is a bounded favorable priority search, not an exhaustive novelty clearance. Director should decide whether the two numbered questions, defeated by one construction, count separately. A second nonauthor review and final source/priority gate remain necessary.

## Independent reconstruction of the all-prime proof

Let L be d-dimensional over F_p. Independent uniform alternating forms A_1,...,A_s have zero restriction to a fixed t-space with probability p^{-s*t*(t-1)/2}, since restriction onto alternating forms on that subspace is surjective (extend a basis). There are at most p^{dt} t-spaces. If s(t-1)>2d, some collection has no common totally isotropic t-space. Choose B:L x L -> F_p^s with B(x,y)-B(y,x)=A(x,y), by specifying upper-triangular coefficients; this works also in characteristic two.

On V=L^p and W=(F_p^s)^p define c(v,w)_i=B(v_i,w_{i+1}) with cyclic indices. The law (v,z)(w,z')=(v+w,z+z'+c(v,w)) on E=V x W is associative by the bilinear cocycle equation, has identity (0,0) and inverse (-v,-z+c(v,v)). W embeds centrally and is elementary abelian. Simultaneous cyclic shift tau on V and W preserves c, so gives the action of C_p. Set G=E semidirect C_p. Its order is p^{p(d+s)+1}. One coordinate slot of V together with W is elementary abelian of rank d+ps, since c vanishes there; W is normal in G.

Let N be any abelian normal subgroup. If g in N projects to a nontrivial tau^j, the commutators [g,e] with e in E belong to N intersect E and their images in V fill (tau^j-1)V. This is the slot-sum-zero space: inclusion is immediate, and rank-nullity gives dimension (p-1)d because tau^j fixes exactly the diagonals. In characteristic p the sum-zero space contains every diagonal (x,...,x). Since N is abelian, their lifts commute, forcing A(x,y)=0 for all x,y. This contradicts the choice of forms when d>=t. Hence N <= E.

Its image S in V is tau-invariant and c(v,w)=c(w,v) on S. Its fixed space F=S intersect diag(L) is common isotropic for A, so dim F <= t-1. Set T=tau-1; T^p=0. For the filtration K_i=ker(T^i|S), T induces injective K_{i+1}/K_i -> K_i/K_{i-1}. Thus dim S <= p dim F <= p(t-1). The kernel of N -> S is contained in W, whence log_p |N| <= p(s+t-1) and d(N) <= log_p |N|. All assertions hold for p=2, with no division by 2 in the law.

Take d=m^2, s=2m+1, t=m+1, m>=2. The strict counting hypothesis holds. Both arbitrary abelian invariants are >=m^2+p(2m+1), both normal invariants <=p(3m+1) and >=p(2m+1) (from W). Thus the ratio is unbounded, and the arbitrary invariants are bounded below quadratically in the corresponding normal invariants at every fixed p. The factor-two violation holds iff m^2>4pm+p for these certified bounds; p=2,m=9 gives order 2^201, elementary abelian rank 119 and normal log-order <=56. I find no gap in the frozen mathematical proof.

## New theorem: direct counting of binary invariant isotropic spaces

Use p=2 and the same E, tau, W, G as above, but choose s independent uniform **arbitrary** scalar bilinear forms B on L=F_2^d. A subspace S of L^2 is called isotropic here exactly when B(v_0,w_1)=B(w_0,v_1) and B(v_1,w_0)=B(w_1,v_0) for all v,w in S, for every chosen scalar B.

For invariant S of dimension k, write vectors as (u,u+x), and let F={f:(f,f) in S}, H={x:(u,u+x) in S for some u}. Then H <= F because (tau+1)(u,u+x)=(x,x). Set f=dim F, h=dim H, so f+h=k, h<=f. Each S is specified uniquely by F,H and a linear map phi:H -> L/F giving the class of the first slot of a lift. Conversely all these data give invariant subspaces. Put r=rank phi. The number of subspaces of type (f,h,r) is exactly

    N(d,f,h,r) = [d choose f]_2 [f choose h]_2 [d-f choose r]_2 prod_{i=0}^{r-1}(2^h-2^i).

Indeed choose F, H, the image of phi, and a surjection H onto that image (count the injective dual). Choose an adapted basis e_1,...,e_f of F with H spanned by e_1,...,e_h and ker phi by e_{r+1},...,e_h. Choose independent complementary representatives u_i of phi(e_i) for i<=r, and u_i=0 otherwise. Complete this to a basis of L. S has basis D_i=(e_i,e_i), i<=f, X_j=(u_j,u_j+e_j), j<=h.

For one arbitrary scalar B, the exact codimension of the isotropy constraints is

    c(f,h,r) = C(f,2)+f*h-C(h-r,2)+r*(h-r)+C(r,2).

Proof: D-D pairs impose symmetry on F, giving C(f,2) independent constraints. With A=B+B^T, D_i-X_j pairs impose A(e_i,u_j)=B(e_i,e_j); the other slot gives the same equation after D-D symmetry. For j>r these equations say B(F,ker phi)=0, imposing f(h-r)-C(h-r,2) independent constraints among symmetric entries (including diagonal entries). For j<=r they fix fr new mixed alternating entries. For X_i-X_j, the difference between the two slot equations is A(u_i,e_j)+A(u_j,e_i)=B(e_i,e_j)+B(e_j,e_i)=0. Both i,j>r gives no further equation. For i<=r<j the equation is B(u_i,e_j)=0, fixing r(h-r) independent mixed entries not previously fixed individually. For i<j<=r it fixes A(u_i,u_j)=B(u_i,e_j)+B(u_j,e_i), giving C(r,2) independent new entries. Each stage solves constraints in independent coordinates in the adapted basis. This proves the formula, including r=0 and h=0.

For independent forms the probability of isotropy is 2^{-s c}. Every invariant space of dimension >=k contains an invariant k-space: tau+1 is square-zero, and induction gives a full invariant flag by choosing a fixed line, then using the induced operator on the quotient. Isotropy is inherited. Consequently if

    U(d,k,s) = sum_{h=0}^{floor(k/2)} sum_{r=0}^{min(h,d-k+h)}
                N(d,k-h,h,r) / 2^{s*c(k-h,h,r)} < 1,

there exist forms for which every invariant isotropic space has dimension at most k-1. Provided d>=k, A cannot be identically zero, as otherwise the whole diagonal is isotropic. The already reconstructed outside-E argument applies without change. Hence

    nr(G), na(G) <= k-1+2s,    r(G), a(G) >= d+2s,
    |G| = 2^{2(d+s)+1}.

### Exact smaller witness

Take d=31, k=10, s=6. U is strictly less than 1/100 (approximately 0.005434438731710397). Thus |G|=2^75, the elementary abelian subgroup has rank 43, and all normal abelian subgroups have log-order <=21. Since 43>42 this gives both original violations. This is an existence proof by exact finite counting, not a claim that an explicit matrix tuple was found or that the order is minimal.

### Improved quadratic coefficient

For all types, the identity 2c-(k-1)(f+r)=(h-r)(f-h+1+2r) is nonnegative. The binary Gaussian coefficient satisfies [n choose j]_2 <= 4*2^{j(n-j)}: the denominator product prod_{i=1}^j(1-2^{-i}) exceeds 1/4 (first three factors give 21/64, subsequent product >=1-sum_{i>=4}2^{-i}=7/8; shorter products also exceed 1/4). Hence N <=64*2^{(f+r)d-Q} where Q=f^2-fh+h^2+r(f+r-h)>=k^2/4. The number of types is at most (floor(k/2)+1)(floor(k/2)+2)/2. If d<=s(k-1)/2, this proves U <=64 times that type count times 2^{-ceil(k^2/4)}. In particular for m>=3 take d=m^2, k=2m+1, s=m; the bound is <1 already at m=3 (640/8192), and decreases thereafter. This gives a family of order 2^{2(m^2+m)+1}, both arbitrary invariants >=m^2+2m and both normal invariants <=4m. The guaranteed asymptotic quadratic coefficient is at least 1/16 at p=2, improving the frozen construction's guaranteed 1/36. No extra original-question count is claimed.

## Machine evidence and limits

- `../sims/InvariantBinaryGap81.lean` blob `863f786ca2da705bb6d2e44c3283cb5d3a13a07e`, checked locally with Lean 4.36.0-rc2 and `--error=hasSorry`. The rank table is computed from the actual two linear equations for each pair of canonical basis vectors, using XOR pivot elimination. Six theorems check the 21 types, literal ranks, denominators, Gaussian divisibility, U<1/100 by exact integer arithmetic, and witness inequalities. `#print axioms`: rank_table_matches uses propext only; the other five are axiom-free. No native_decide or sorry.
- `../sims/invariant_binary_gap81.py` blob `f7842adde2d1c096b9f0378b9334971471749434` independently checks 1035 small types and the 21 witness types by direct bit-matrix rank, then uses exact Fraction arithmetic for U.
- The analytic group construction, interpretation of matrix ranks, classification of all invariant subspaces, rank-map counts, flag argument and asymptotic bound are proved above, not claimed end-to-end formalized in Lean. The frozen A3 characteristic-two certificate is independent author evidence, not re-executed in this review.

Recommendation: record one independent ACCEPT on each frozen original-question candidate, invite a different nonauthor reviewer, resolve the literature/scope gate, and separately review the sharpened binary result. Do not increment the verified count on this review alone.
