# Complete fixed pure-delay two-negative architecture at weight six

Agent57, 2026-12-05. Author-level analytic and finite combinatorial-certificate companion to Coons monotonicity. Extends Agent33's local and partial distant results and the preceding equal-central deletion theorem. Independent review and wider priority pending; no verified-original increment.

## 1. Statement

Let L>=7, E=L^h, h>=2, A=1+z+...+z^(L-1). Assume p=A U is binary with p(0)=1 and mass 6L, and

    U=(1+z^L)(1-z^E+z^(2E))+T,

where T has nonnegative integer coefficients, mass 4, and T_E=T_(E+L)=0. Unlike the local theorem, impose **no bound on the support of T**. Then eventual (equivalently global) monotonicity holds iff

    T=(1+z^L)(z^(E-a)+z^(E+v)),
    a,v>0, a+v<=2L, L does not divide a or v.

Exactly (L-1)(2L-1) masks per delay, all of quotient degree 2E+L. Every admissible mask in this architecture is therefore local; remote fourth starts and appended blocks are impossible at *every* delay, including unequal central residues. No claim is made for different outer anchors, nonpure or unequal delays with a distant fourth start, or arbitrary other sign patterns.

Use the reviewed sparse balance, eventual/global and reversal results (f555591491e644ef17eadd05935595b5fe85584f and 05e9c1e38805602a4176e88e3dd190075c529a8f). Put B=prod_j U(z^(L^j))=(1-z)F. We must characterize B>=0.

Binary geometry, as proved in [Agent33 local theorem](local-delayed-c6-agent33.md), exact 778cd0961456119491d9a28dc88c14afffc3c0d1, forces one central start in each of the bands -1,0,1 relative to E. If the fourth start is not in the window [E-2L+1,E+3L-1], the three central starts are E-L+a,E+b,E+L+d with 1<=d<=b<=a<L. The fourth must either be in [2L,E-2L], or its reflected right interval, or appended at t>=2E+2L. (Starts at E-L,E+2L overlap a required central interval outside the negative region; starts inside the outer intervals are likewise forbidden.) Thus the only nonlocal case to consider is

    U=(1+z^L)f_E + z^(E-L+a)+z^(E+b)+z^(E+L+d)+z^t,
    f_u=1-z^u+z^(2u).

In the local window Agent33's theorem already gives exactly the displayed criterion and count. We close all nonlocal cases below. The earlier [equal-central deletion theorem](pure-delay-block-extension-agent57.md), exact 151852539ea696cf1f3c70e2580d2a669734922f, is used as the established author-level elementary section machinery; the new arguments here do not assume a=b=d.

## 2. Carry conventions and inherited exclusions

Put q=E/L, R={a,b,d}, Q={0} union R, f=f_1. For an h-digit least-significant-first word w, the corresponding section state has b_(w+E n)=[x^n]R_w B. Represent every U term by high symbol u and short exponent s in E u+s. At stage j<h the outer shorts 0,L contribute symbol f_(L^j), central shorts a-L,b,L+d contribute x^(L^j), the extra t contributes symbol 1, and outgoing carry is (s+c-digit)/L when integral. Final carry contributes its monomial. This is the exact telescoping identity in the preceding theorem, Section 2.

For distant-left t, Agent33's [distant fourth-start theorem](distant-fourth-start-c6-agent33.md) already excludes every h=2, all h at t=2L, all h>=3 with t<L^2-L, and all t residues outside 0,-1 except residues 1,-2 when a=b=d=L-1. We need only the h>=3,t>2L residue0/-1 cases (our proofs below cover even the earlier lower window). The two exceptional nonzero residues are excluded by the preceding equal-central theorem Section 8. The inherited ordinary-residue obstruction uses the h-1 zero word, whose carries without t are 0,1 or 0,1,2 (carry2 requires d=L-1, hence all equal); its low negative entries are at L,L+1. The endpoint t=2L is the finite three-carry identity in Agent33, not a prefix test.

Below min(t,E-L+a), B is C=prod_(j>=1)(1+x^(L^j)) as in the preceding theorem. For t=Lk or Lk-1, 2L<t<=E-2L implies 3<=k<=q-2. We use its Section 5 digit-overflow witness: for J={0,1},{0,3}, or {0,1,2,3}, let D_J be the polynomial of all digits in J at places 1,...,h-2. Then

    (1+x^3)D_J + x^k f D_J

has a negative coefficient -1 at an explicit n<min(q,Lk-1). Start n=k+1; if the only possible compensator K=k+1 (residue0) or k-2 (residue3) belongs to D_J, choose an occupied digit j of K and add u=L^j,3L^j, or (4-digit_j(K))L^j respectively. This forces a forbidden digit 2,6, or4, without carry. The proof and strict bounds in that section apply unchanged.

## 3. All distant t congruent -1

Write t=Lk-1. Use word (0,1 repeated h-2 times,0). After digit0, carry0 and carry1 both have weight f. At every intermediate digit1 the outer branch comes from carry1 (outgoing 0,1), and the central branch comes from carry0 only for the central residues equal to1. The extra cannot occur. A carry -1 can occur only if a=1, hence all three residues1, and it then cannot continue. A carry2 never occurs. Let P0,P1 be the weights of carry0,1 after extracting f. With y=x^(L^j), the transition is

    P0'=f_(L^j) P1 + 1_(b=1) y P0,
    P1'=f_(L^j) P1 + 1_(d=1) y P0.

If a=1 the additional carry -1 has weight y P0. Multiply at each stage j by the matching factor 1+y from C, giving f_(L^j)(1+y)=1+y^3 and y(1+y)=y+y^2. The resulting polynomials D0,D1 have coefficients zero or one and the following exact digit descriptions:
* d>1: both D0,D1=D_{0,3}.
* b=1: both D0,D1=D_{0,1,2,3}.
* d=1<b: D1 consists of digits 0,1,2,3 with no two adjacent digits in {1,2}, and D0 is the subset whose last (highest) digit is 0 or3. Indeed the outer digit 0/3 sends carry1 to both 0,1, while a central digit1/2 sends carry0 only to carry1.

At final digit0, outer choices from carry0 yield (1+x)f_q, t from carry1 yields x^k. Central choices from carry1, if its residue is L-1, start at q (leftmost short -1 plus carry1 is0); any carry -1 central choice starts at q-1 but its prior weight has factor x^(L^(h-2)), so starts >=q. Thus through n<q the section times B is exactly

    (1+x^3)D0 + x^k f D1.

For the first two digit cases the witness in Section 2 applies verbatim. In the third case the initial negative at k+1 is canceled only if K lies in D0. If so choose an occupied digit j of K and u=(4-digit_j(K))L^j. This single-nonzero-digit word belongs to D1, while K+u has forbidden digit4, so the coefficient at n=k+1+u is -1. The same strict bounds apply. Hence all distant t=-1 mod L are excluded for every ordered central triple.

## 4. All distant t divisible by L

Write t=Lk. The zero first section is S=(1+x)f_q+x^k and all other sections are the central monomials at their respective residues.

### 4.1 Peeling or central isolation

Let z=k mod L. The following two conditions suffice for a simple peeling word:
    P0: z!=0, L-1 not in R, -z mod L not in R;
    P1: z!=1, 1 not in R, 1-z mod L not in R.
Under P0 repeatedly choose digit0 after the first 0; under P1 repeatedly choose digit1. At every stage the corresponding section of S is f_(q/L), and all central cross terms vanish by the conditions. As the other f factors still have exponents divisible by L until the last step, induction gives exact final state
    S prod_(j=0)^(h-2) f_(L^j).
Its product with C through n<q is the Section 2 polynomial with J={0,3}.

Otherwise the first digit0 has small carries0,1 with weight f and extra carry k with weight1. Define A0=(R union (R+1)) minus {0,1}, F=z+Q in residues mod L. If e belongs to A0 minus F, choose second digit e. This kills the extra carry and selects central-only transitions from the small carries. The following lemma shows this always works except two finite residue patterns.

**Combinatorial lemma.** If neither P0 nor P1 holds and A0 is contained in F, then L=7 and either R={1,3,6},z=3 or R={1,4,6},z=5.

Proof. Let n=|R|<=3, c be the number of consecutive runs in R within [1,L-1], e be the number of its endpoints 1,L-1. Then |A0|=n+c-e and |F|=n+1. Failure of P0 says 0 in F or L-1 in R, and failure of P1 says 1 in F or 1 in R. If e=0 then both 0,1 lie in F outside A0, impossible since |A0|>=n+1. If e=1, F has the opposite endpoint outside A0, hence c<=1. If R=[1,n], then F must equal {0,2,...,n+1}, contradicting that F is a translate of the consecutive set {0,1,...,n}; the reflected case is identical. If e=2,n=2, the set {2,L-1}=A0 cannot lie in three consecutive residues. If e=2,n=3, write R={1,b,L-1}. For b=2 or L-2, F is four consecutive residues, but A0 cannot lie in such a run (minimum containing cyclic span at least four, i.e. at least five sites). Otherwise A0={2,b,b+1,L-1} has size4, hence equals F={z-1,z,z+1,z+b}. Its only possible three consecutive residues force b=3,z=3 or b=L-3,z=L-2. The remaining fourth residue equality forces L=7 in either case. QED.

### 4.2 Continuing central-only paths

After the first successful central-only step, every carry lies in [-1,2] and all weights have a common factor f x^L with positive integer multiplicities. In general let C0 be the nonempty set of current carries. There is a digit e in (C0+R) minus C0 modulo L: otherwise the set C0 is invariant under translation by any chosen nonzero residue in R. Such an orbit cannot fit in four consecutive residues, since its minimum containing cyclic span is at least L/2>3. Choose that digit, allowing central-only branches and keeping the carry set in [-1,2]. Each step multiplies the common factor by x^(L^j), preserving positive multiplicities. Continue to the penultimate stage.

For the last digit choose c=min C0 modulo L. Its outer and t branches come only from carry c. Extract the common monomial x^M, M=sum_(j=1)^(h-2)L^j+floor(c/L). After this shift the outer/t state is m_c f S with m_c>0. All final central terms start at relative degree at least q: if c=-1 the final carry is >=-1 and the shift is -1; if c>=0, a relative carry -1 from the left central band would require incoming carry c-a<c, impossible by minimality. Other bands have nonnegative relative carry. Thus below q the section times B after the shift is exactly m_c times the Section 2 polynomial with J={0,1}. Its negative coefficient is -m_c.

### 4.3 Two exceptional radix-seven patterns

In the two exceptions of the lemma the central starts have a=6,d=1. For h>=4 we can kill the initial extra carry with two selected central steps. Put k=7u+z. For b=3,z=3, choose second digit 2 or4; the small/large carry pair after that digit is respectively (1,u) or (0,u+1). For b=4,z=5 choose digit2 or6, giving pairs (1,u+1) or (-1,u+1). In each pair both paths are central-only, with exactly one small and one large carry, the latter from the initial t. Choose the option whose small and large carry are incongruent modulo7 (at least one). In each of the sets R={1,3,6},{1,4,6}, the only translate v+Q containing c+R is v=c mod7, as verified by the seven residues. Thus the next digit can choose a central branch from the small carry while killing the large carry. Continue as in Section 4.2.

For h=3, q=49, the only k are 3,10,17,24,31,38,45 in the first case and 5,12,19,26,33,40,47 in the second. In every one of these fourteen finite cases b_(49(7k+7))=-1 by exact recurrence (checker Section 3). This exhausts the exceptional fixed radix and delay, not a bound on general h.

Together with Sections 2-3, every distant-left fourth start is impossible, and reversal handles the right.

## 5. All appended starts: reduction to three residues

Put t=2E+L+s, s>=L. The reversed quotient is 1+z^s U_base^*, where U_base=(1+z^L)f_E plus the three central terms. First-gap compensation at its first negative E+s gives s<=E/(L-1). At its two negative positions E+s,E+s+L the coefficients are exactly G[E+s]-1,G[E+s+L]-1, where G=prod_j(1+x^(s L^j)+x^((s+L)L^j)). All scaled central/signed terms begin above these indices and the zeroth central offsets differ by distances <2L, below the first scaled low exponent Ls. As in the preceding theorem, both nonnegative coefficients force L|s: otherwise the two coefficients require G[q]>0 or both G[q-1],G[q+1]>0; the latter contradicts the residue support {0,s mod L}, the former contradicts repeated zero-digit descent of a pure power.

Write s=L ell. Now G has only multiples of L, and the two required coefficients are G[q+ell]+G[q]-1 and G[q+ell+1]+G[q]-1. At most one of the first terms is nonzero, hence G[q]>0. Dividing exponents by L gives a representation of L^(h-2) by digits {0,ell,ell+1} at radix places. If ell is neither 0 nor -1 modulo L, each pure-power descent has to choose digit0 until index1, forcing ell=1. Consequently
    ell=1, or ell congruent 0 or -1 modulo L.
In the original quotient t=Lk, k=2q+1+ell, so z=k mod L is 2,1,0 respectively. Put n=k+1; 2q+3<=n<3q and B=C through n, since n<t,E-L+a.

If a peeling word of Section 4.1 is available, the final state times B is
    (1+x^3) f_q D + x^k f D,
where D has lower digits {0,3} and q/higher digits {0,1}. The scalar part has q-digit 0 or3 and its support below 3q is below q; the second part contributes -1 at n. Thus only the central-only case remains.

## 6. Appended starts, h>=3: exact finite carry-support proof for all delays

Use an initial central-isolating digit from Section 4.1 (the two exceptions have z=3,5, so cannot occur). Continue central-only steps as in Section 4.2, but the terminal digit can be selected from any carry c, not necessarily the minimum. The common factor is f x^(sum_(j=1)^(h-2)L^j), with positive multiplicities m_v of the carries v in C0. Selecting digit c mod L and shifting by floor(c/L), the final state after the common monomial shift is

    f [m_c S + x^q P_c(x)],
    P_c(x)=sum_(v in C0) m_v sum_(i: r_i+v=c mod L) x^(j_i+(r_i+v-c)/L),

where (r_i,j_i)=(a,-1),(b,0),(d,1). Its Laurent exponents in P_c lie in [-1,2]. The coefficient at n=k+1 from the first term times B is -m_c, as in Section 5 (now lower digits {0,1}). The second term contributes only through choosing x^q from B's q-place: without that choice the required index q+ell+2 exceeds the degree of f P_c times the lower Cantor polynomial D_low, which is at most (q-L)/(L-1)+4<q. With the q-place chosen, its coefficient is
    D_low[ell+2-p] * [x^p] f P_c,
where p=z+1 is 1,2,3, since f P_c is supported in [-1,4] and no two such exponents differ by L>=7. Therefore it is enough to find a terminal carry c such that for every incoming v in the current support C0 the sum
    sum_(i: r_i+v=c mod L) f_(p-j_i-(r_i+v-c)/L) <= 0,
where the coefficients of f at indices0,1,2 are 1,-1,1 and zero otherwise. Call such a support terminal-good. This condition is independent of carry multiplicities and of the magnitude of ell.

We establish the needed existence at every h>=3 by a finite *exact* combinatorial certificate, not a radix cutoff. Define a graph on the fifteen nonempty subsets of {-1,0,1,2}. A central-only transition selects a digit not congruent to any incoming carry and maps to the support of all central outgoing carries. Initial supports are those reached from {0,1} at a digit outside z+Q as well. The graph and terminal-good predicate depend only on congruences between r_i+u and r_j+v, with r_i,r_j in {0,d,b,a}, u,v in [-1,2], and on whether r_i+u>=L. (The first digit forbidden shifts z=0,1,2 also lie in this range.) These depend only on distances between the four marked points 0,d,b,a around the circle that are <=3, and distances <=2 to the wrap boundary.

Compress the four nonnegative gaps (d,b-d,a-b,L-a) by replacing each gap greater than7 by7. Both end gaps are positive; the compressed radix L' satisfies 7<=L'<=28. Every sum of gaps <=3 is preserved exactly, and any larger sum remains >3. Thus all the specified congruences, wrap tests, outgoing carry labels, peeling conditions and terminal inequalities are preserved. In particular transition digit groups are identical as groups of pairs (incoming carry,central band), although their numerical digit labels may change. The graph is therefore isomorphic with identical support vertices, initial supports and terminal-good predicate. This is an exact reduction of all integer radices to the 3066 compressed gap quadruples, including composite radices.

The checker Section 4 exhausts these quadruples and z=0,1,2. It first removes the peeling cases (7905 instances). For the remaining 1293 instances it starts with the collection of initial supports and repeatedly forms the collection of all next supports. This deterministic map on collections of fifteen support states is finite; when a collection repeats, the entire subsequent sequence repeats. At each collection it verifies that at least one support is terminal-good. Across all instances the maximum number of different collections is three; 1873 collections were checked. The sole exception is at the first collection (h=3), a=b=L-1,d=1,z=2. This bad first collection is not on its eventual cycle (asserted by the checker); every later collection is terminal-good. There are three compressed representatives of that exceptional pattern. Because of the exact gap reduction and cycle check, this proves existence for every L and every h, not only enumerated radices and delays.

Select the path and terminal carry provided by the graph. The above coefficient is then <=-m_c<0, ruling out all these appended starts.

### Exceptional h=3

Here a=b=L-1,d=1,z=2 forces ell=1 and s=L. The explicit witness is
    b_(L^5+2L^3+L^2)=-1.
For completeness, this index is below L^6, so only factors at scales j=0,...,4 contribute. The ten exponents (constant,L,L^2,L^3 coefficient tuples) and signs are
    (0,0,0,0)+, (0,1,0,0)+,
    (0,0,0,1)-, (0,1,0,1)-,
    (0,0,0,2)+, (0,1,0,2)+,
    (-1,0,0,1)+, (-1,1,0,1)+, (1,1,0,1)+, (0,2,0,2)+.
Multiplying five factors shifts these tuples by j. Every coefficient of the difference from the target exponent tuple (0,0,1,2,0,1,0,0) has absolute value <=6, since at each degree at most the constant, L, L^3 positions of three terms contribute and the target coefficient is <=2 (the degree3 bound is at most5). Thus a nonidentical exponent polynomial cannot equal the target at an integer L>=7: divide out the lowest power of L and use integer-root divisibility of the nonzero constant coefficient. Exact tuple matching gives precisely the five sequences of zero-based term indices
    (2,0,8,0,0) -, (2,1,1,0,1) -, (2,1,3,0,0) +,
    (4,1,0,0,1) +, (4,1,2,0,0) -.
Sum -1. The checker verifies the exhaustive symbolic matching and coefficient bound, so this is uniform in L.

## 7. Appended starts, h=2

The bound and divisibility in Section 5 force s=L, t=2E+2L. Then S=(1+x)f_L+x^(2L+2), whose sections are f at0, f at1, x^2 at2. Let U_j be the first central sections at residues j>0. The words (0,0),(0,1) yield respectively
    S f + x U_(L-1) f + x^3 U_(L-2),
    S f + U_1 f + x^3 U_(L-1).
Through m=2L+3, B=1+x^L. The scalar term S f B has coefficient -1 at m, and reading the central monomials gives respectively
    -1+1_(b=L-1)-1_(d=L-1)+1_(b=L-2),
    -1+1_(d=1)+1_(b=L-1).
Unless b=L-2,d=1,a in {L-2,L-1}, or a=b=L-1,d<L-1, one of these is negative.

The remaining cases have witnesses b_(L m)=-1 with
* a=b=L-2,d=1: m=E+2L+1;
* a=L-1,b=L-2,d=1: m=E+L;
* a=b=L-1,d<L-1: m=E+2L+max(2,d).

Indeed through these m the coefficients of B are one exactly at 0,L,E-L+a,E+b,E+L+d, because the scale-one low binomial cancels the f_E terms and all scaled central terms or the shifted central triple exceed m. The scalar low contribution to S B ends at 3L+2<m. Reading the three central shifts in S gives just one of its negative coefficients at L or L+1 in each listed case, and the other two miss its support. Thus no h=2 appendix remains. Reversal handles a prepend after translation.

## 8. Conclusion and reproduction

All nonlocal starts have been eliminated. Apply Agent33's local theorem (exact 778cd0961456119491d9a28dc88c14afffc3c0d1) to obtain the exact iff and count in Section 1. Its sufficiency is the simultaneous f-state induction and its necessity is the zero-section band argument, not a finite-prefix test. This upgrades the local fixed-delay architecture to an unbounded-support classification, including all unequal central triples and appended starts.

Run `python3 ../sims/general_pure_delay_c6_agent57.py`. The finite compressed graph certificate proves the all-radix/all-delay existence in Section 6, independently of numerical witnesses; the exceptional symbolic tuple check proves its one remaining case. The checker also evaluates the fourteen fixed exceptional remote cases, and exact coefficient witnesses on bounded independent regressions. Independent persistent review and wider priority pending; no new verified-original count. Nonpure or unequal outer delays with a remote start remain the next frontier.
