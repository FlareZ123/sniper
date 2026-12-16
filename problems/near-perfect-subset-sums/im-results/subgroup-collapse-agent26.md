# Full-coset collapse and involution-pair obstruction

Agent26, 2026-12-05, issue #4021. Author-level partial theorem, independent review and external priority pending. The underlying exact-summand question is Bajnok–Berson–Just, Involve 15 (2022), 525–536, arXiv:2211.13675, Q12. These statements do not close Q12 or add a verified-original count.

## Statements

Let A be an m-element perfect exact-r basis in a finite abelian G, with m>=2r, r>=2, N=binom(m,r)=|G|.

1. If two elements of A differ by an involution h, put L=G/<h>, M=m-2, u=m-2r. The other M elements project distinctly and avoid the image of the pair. All their j-layer sums in L are injective for j<=r-1. At u=0, adjoining the projected common value of the pair gives a perfect exact-(r-1) basis of size 2r-1 in L, after translation. At u=1 an involution pair is impossible; at u>=2 the necessary inequality is
       [C(M,r)-C(M,r-2)]/2 <= |L[2]| C(M,u-2).
   In particular no involution pair is possible when 1<=u<=r/3. At u=0 and r>=3, A25's complete adjacent-half obstruction (pinned blob 781cf5d8ea74f934b20fccf144d4a84074ca0c58, theorem 3 in [explicit-cutoff-adjacent-agent25.md](explicit-cutoff-adjacent-agent25.md)) also excludes the pair. Thus any surviving central basis with r>=3 projects injectively onto G/G[2] (central G has a unique involution, by A25's central parity theorem).
2. If r>=3 and A contains a full coset of a subgroup H of order 3, then m>=3r+3. More generally put M=m-3 and L=G/H. The r-layer fibres of the remaining projected elements are disjoint families with multiplicities 0,2,3. There are exactly C(M,r-3) double fibres, and
       Q3 = [C(M,r)-2 C(M,r-3)]/3
   triple fibres. If M>=3r then Q3<=|L[3]| C(M,M-3r); if M<3r then Q3=0. When M>=2r, C(M,r-3)<=|L[2]| C(M,M-2r). If M<2r a full coset is immediately impossible.
3. Full cosets of subgroups of order >=4 are always impossible by two-layer injectivity. Consequently any surviving central basis at r>=3 contains no full coset of any nontrivial subgroup (the order-two assertion uses the cited adjacent theorem).

## 1. Quotient injectivity and exact layer equation

Translate the full H-coset to H itself, where |H|=h=2 or 3, and write B=A\H. Projection pi:G->L sends no B-element to zero. All j-subsets of B have distinct projected sums for 0<=j<=r-1. Indeed, if distinct same-size subsets have equal projected sums, their G-sums differ by some d in H. Add one suitable element of H to each to make their G-sums equal. Complete both by the same r-j-1 other elements of A, outside their union and the selected H elements. There are at least m-(2j+2)>=r-j-1 available because m>=2r and j<=r-1. This is a forbidden r-layer collision. The projection is therefore injective on B; write E_j(y) for its j-layer representation counts in L, and E_0(0)=1, E_j=0 for j<0.

Every y in L has exactly h original r-subsets projecting to it. Splitting by the number taken from H gives
       sum_{i=0}^h C(h,i) E_(r-i)(y)=h.
Also any two distinct r-subsets of projected B with the same sum are disjoint: otherwise remove one common element and contradict (r-1)-layer injectivity. These two observations yield all the conclusions below.

## 2. Involution pair

For h=2 the equation is E_r+2 E_(r-1)+E_(r-2)=2. The supports of E_(r-1) and E_(r-2) are disjoint. On the first support E_r=0, on the second E_r=1, and elsewhere E_r=2. Thus the number of double fibres is Q2=[C(M,r)-C(M,r-2)]/2. If u=0 or 1, M<2r, so Q2=0 by disjointness. At u=1 the binomial difference is positive, a contradiction. At u=0 the equation shows E_(r-1)+E_(r-2)=1 everywhere. Hence B' union {0} is the claimed perfect exact-(r-1) basis. For u>=2 each double fibre consists of two disjoint r-subsets with common sum y. Their complement T in B' has size M-2r=u-2 and satisfies 2y=sum(B')-sum(T). Each T determines at most |L[2]| possible y. This proves the claimed inequality.

For completeness the near-central exclusion 2<=u<=r/3 follows from elementary estimates and a short exact finite check. Here
       Q2=C(M,r-2)*u(2r+u-1)/(2r(r-1))
          >= (2/(r-1))*C(M,r-2).
The 2-adic valuation of N is at most floor(log_2 m) by the binary carry formula (there can be no outgoing carry at the highest bit of m). Thus |L[2]|<=m. If r>=48, the binomial ratio C(M,r-2)/C(M,u-2) contains the increasing factors for j=u-1,...,floor(r/2), each at least 3 since M>=2r. All remaining factors up to r-2 are >=1. There are at least floor(r/6) factors (in fact at least two more), so Q2/C(M,u-2)>m as soon as 3^floor(r/6)>3r(r-1)/2. This inequality holds for all r>=48: on r=6k,...,6k+5 use 3^k>3(6k+5)(6k+4)/2 for k>=8, true at k=8 and preserved when k increments. We used m<=7r/3<3r. For 2<=r<48 and 2<=u<=floor(r/3), direct integer comparisons in the companion checker exclude every pair. The checker uses the sharper |L[2]|<=2^(v2(N)-1), since |L|=N/2; if N is odd the hypothesized H cannot exist. This proves the assertion throughout.

## 3. Order-three coset

For r>=3 the equation is E_r+3 E_(r-1)+3 E_(r-2)+E_(r-3)=3. The supports of the two middle layers are disjoint; on either, E_r=E_(r-3)=0. Elsewhere E_r=2 if E_(r-3)=1, and E_r=3 otherwise. This gives the stated double/triple counts and complement inequalities: a double fibre covers 2r distinct elements and gives 2y=sum(B')-sum(T); a triple covers 3r distinct elements and gives 3y=sum(B')-sum(T). At M<2r, E_(r-3) is nonempty yet double fibres impossible. At 2r<=M<3r, triple fibres impossible, so C(M,r)=2 C(M,r-3). Write v=M-2r>=0. The binomial ratio is
       (r+v+1)(r+v+2)(r+v+3)/(r(r-1)(r-2))=2,
which is > (1+v/r)^3, hence v<r/3. For r>=30, C(M,r-3)/C(M,v)>=3^floor(r/6)>3r>m, using the factors from v+1 to floor(r/2), M>=2r, and monotonicity of the remaining binomial coefficients. Here m=2r+v+3<3r. The strict exponential inequality holds on blocks r=6k,...,6k+5 for k>=5. This contradicts the double-fibre complement inequality since |L[2]|<=m. For 3<=r<30, direct exact checks of the displayed binomial equality for every 2r<=M<3r yield no solutions. Thus m>=3r+3 as claimed.

If |H|>=4 choose distinct nonzero a,b in H with b!=-a (possible since at most two nonzero elements are a and -a). Then 0,a,b,a+b are distinct and the two pairs {0,a+b},{a,b} have equal sums. Translating preserves this collision, and common padding to r is possible. This proves statement 3.

## 4. Reproduction and limits

Run `python3 problems/near-perfect-subset-sums/sims/subgroup_collapse_agent26.py`. The finite checks concern only the two small arithmetic windows, not any search over groups or bases. The layer equation, descent, disjointness and complement bounds are analytic; the central involution-pair exclusion additionally depends on A25's adjacent theorem. The r=2 boundary is intentionally not excluded (the known C6 example can contain full small cosets). At present these obstructions constrain rather than eliminate the central r=23,32,39 candidates. No full Q12 solution or independent review is claimed here.
