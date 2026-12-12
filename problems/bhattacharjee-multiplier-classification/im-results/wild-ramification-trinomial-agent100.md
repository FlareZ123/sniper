# Exact local degrees and the full wild-gcd family of Bhattacharjee Conjecture 9.1

Agent 100, 2026-12-12. Author-level theorem and exact sieve; independent review requested. Not a complete solution of Conjecture 9.1.

## Statement

Let p be a rational prime congruent to 3 mod 4, and m,k be positive integers. Put

    F(X)=X(X^2+1)^m+p^k,
    g=gcd(m,k), a=m/g, b=k/g, q=p^v where v=v_p(g), h=g/q.

Thus gcd(a,b)=1 and p does not divide h. The conjecture in Bhattacharjee, arXiv:2612.15256v1 (9 December 2026), Conjecture 9.1, asserts irreducibility of F over Q for all these parameters. The paper already supplies the coprime case, the dominance case p^k>2^m, and the g=2, m=2 mod 4 case. It supplies the coprime-exponent reduction used below and a Gaussian parity obstruction. A78's earlier work in this dossier adds the p=3,m=2k family, a mod-2 degree sieve, certain infinite m=2^s families, and fixed-ray effective finiteness via Schinzel.

**Theorem 1 (exact local decomposition in the nondominant range).** Suppose p^b <= 2^a. Factor Y^(2h)+1 over F_p into distinct monic irreducibles R_i, of degrees f_i. Then the exact irreducible factor degrees of F over Q_p are

    1, a q f_1, ..., a q f_s.

The nonzero cluster at R_i, in the reduced polynomial below, has ramification index a q and residue degree f_i. The assertion includes the case p divides b; in that case the first Newton valuation alone loses some of the necessary wild p-power denominator.

**Corollary 2.** Conjecture 9.1 holds for every gcd(m,k)=p^v (including v=0). This is an infinite uniform family, without restrictions on the reduced b or on v_p(k) relative to v_p(m).

**Corollary 3 (exact degree obstruction).** In the nondominant range any rational factorization has a proper nonconstant factor of degree equal to a nonempty proper subset sum of the a q f_i. All such degrees are even multiples of a q, specifically 2 a q j with 1 <= j < h, and must also belong to the subset-sum set of the irreducible degrees of Z^(2m+1)+Z+1 over F_2. One may intersect with the source's stronger Gaussian parity obstruction (when m even, that selected half-degree is even).

These results are new author-level claims insofar as the full wild p-power recovery and its applications are concerned. The q=1 calculation and basic Newton/Hensel machinery are elementary; no novelty is asserted for those alone or for the source's transformations. A scoped search for the specific conjecture and wild-ramification trinomial factorization did not establish a prior resolution of the full wild case; independent priority and mathematical review remain necessary.

## 1. Reductions and elementary global restrictions

For a root alpha of F, set y=-p^b/(alpha^2+1)^a. The denominator is nonzero. Then y^g=(-1)^(g+1)alpha, y^(2g)=alpha^2, and

    P(y)=0, P(Y)=Y(Y^(2g)+1)^a+p^b.

Conversely, from a root y of P set alpha=(-1)^(g+1)y^g. The displayed rational maps are inverse on roots, and identify root fields over Q, Q_p, or any characteristic-zero base field. They preserve irreducible degrees. These reductions appear in the source; they are not new here.

F has no rational root: any rational root is an integer -u with u>0, and u(u^2+1)^m=p^k would require p dividing u^2+1, impossible for an inert prime p=3 mod 4. In the dominant case p^b>2^a, p^k>2^m. A complex root of absolute value <=1 would contradict p^k=|alpha||alpha^2+1|^m<=2^m. Thus any nonconstant monic integral factor has a constant term of absolute value >1, and its constant term is a signed power of p since the constant term of F is p^k. A factorization into two such factors would make the X coefficient divisible by p, whereas the X coefficient of F is 1. This recovers the source's dominant case.

In the complementary range p^b<=2^a, use 3^(3b)<=p^(3b)<=8^a<9^a=3^(2a). Hence

    3b<2a.                                                     (1)

All further local work is in this range.

## 2. Hensel clusters and the first valuation

Fix the extension nu of the p-adic valuation to an algebraic closure, normalized by nu(p)=1. Modulo p,

    P(Y) = Y (Y^(2h)+1)^(a q).

The derivative of Y^(2h)+1 is 2hY^(2h-1), so its roots are simple and nonzero. Hensel factorization over Z_p gives a degree-one factor reducing to Y and one monic factor of degree a q f_i reducing to R_i^(a q) for each R_i. To prove the claimed exact irreducible factors it suffices to show every root in the i-th nonzero cluster has ramification index divisible by a q and residue degree divisible by f_i: its local field would then have degree at least the whole cluster degree.

Let y be any such root. It is a unit. Set s=y^(2h)+1, nu(s)>0, and

    B(s)=1-(1-s)^q=y^(2g)+1.

The sign uses q odd. The equation for P gives nu(B(s))=b/a. When q>1 all intermediate binomial coefficients of B are divisible by p, since q is a p-power, and their terms have valuation strictly greater than 1. Its leading term is s^q. Since b/a<2/3<1, this forces

    nu(s)=lambda=b/(a q).                                     (2)

The same formula is immediate for q=1. In all cases a divides the absolute ramification index e of Q_p(y), by nu(B(s))=b/a and gcd(a,b)=1. If q=1 or p does not divide b, (2) has reduced denominator a q and completes the index proof. The issue is the remaining case q>1, p|b; then p does not divide a. We recover the whole q, including the p-power cancelled by b, in the following argument.

## 3. The truncated Frobenius equation

Let xi be the root of Y^(2h)+1 in the maximal unramified extension whose residue is the residue of y (the Teichmuller lift). Then (y/xi)^(2h)=1-s. Let z be the unique root congruent to 1 of z^(2ha)=1-s. It exists by Hensel in Q_p(y,xi) because p does not divide 2ha. By Hensel uniqueness z^a=y/xi. Let gamma=(2ha)^(-1), a p-adic unit.

The binomial expansion of (1+w)^(2ha), w=z-1 of positive valuation, has first coefficient 2ha a unit and higher terms of valuation at least 2 nu(w). Comparing to 1-s yields

    nu(w)=lambda, z=1-gamma s+epsilon, nu(epsilon)>=2lambda.

Choose pi with pi^a=p. The P equation becomes (z B(s))^a=-p^b/xi, so

    z B(s)=c pi^b, c^a=-1/xi.

Here c is a root of unity of order prime to p. Take a finite unramified field K0 containing xi, c, and the a-th roots of unity. Its roots of unity prime to p are its nonzero Teichmuller representatives. Define

    B0=b/a=q lambda,
    Delta=B0/(q-1),
    C=B0+Delta=q b/[a(q-1)].

By (1) and q>=3 we have C<1, and lambda<Delta<2lambda. The latter follows from 1<q/(q-1)<2. In the algebraic closure write A~B if nu(A-B)>C. This is congruence in the quotient of the valuation ring by its ideal of elements of valuation >C. This quotient has characteristic p, so the q-th power is additive.

Expand z B(s). The intermediate terms of B(s) all have valuation >1>C, and the error from epsilon times s^q has valuation >=B0+2lambda>C. Thus

    s^q-gamma s^(q+1) ~ c pi^b.

It follows that nu(s^q-c pi^b)=B0+lambda, because gamma s^(q+1) has precisely that valuation, less than C. In replacing s^q by c pi^b in gamma s^(q+1), the introduced error has valuation B0+2lambda>C. Choose a Teichmuller unit u in K0 congruent to gamma c modulo the maximal ideal of K0, so nu(u-gamma c)>=1. We get the key congruence

    s^q-u pi^b s-c pi^b ~ 0.                                  (3)

All computations are at precision strictly below 1; in particular this does not assert an exact characteristic-p equation in the original characteristic-zero field.

## 4. Successive approximations and the full wild index

Let G_i=1+q+...+q^i and E_i=b G_i/q^(i+1). Put lambda_i=E_i/a. Then lambda_0=lambda and

    lambda_(i+1)=(B0+lambda_i)/q, lambda_i<Delta.

The strict inequality follows by induction from q Delta=B0+Delta. Choose Teichmuller units c_i in K0 satisfying c_0^q=c and c_(i+1)^q=u c_i. Such choices exist because raising to the q-th power is an automorphism of the finite group of nonzero Teichmuller representatives. Choose compatible radical powers of pi so t_i=c_i pi^(E_i) obeys

    t_0^q=c pi^b, t_(i+1)^q=u pi^b t_i, nu(t_i)=lambda_i.

We only need finitely many of the t_i. Let t=v_p(b), write j=floor(t/v) and d=v(j+1)-t, where q=p^v. Then 1<=d<=v. Since G_i=1 mod p, E_i is an integer for all i<j, and E_j has reduced denominator exactly p^d. Take varpi with varpi^(p^d)=pi and construct all t_i with i<=j using these compatible powers in K0(pi,varpi).

Set S_j=t_0+...+t_j and w=s-S_j. Additivity of q-th powers in the truncated ring and telescoping give

    S_j^q-u pi^b S_j-c pi^b ~ -u pi^b t_j,
    w^q-u pi^b w ~ u pi^b t_j.                                (4)

The right side of the second congruence has valuation B0+lambda_j<C. If nu(w)>=Delta (including w=0), both terms on the left have valuation at least C, contradiction. Thus nu(w)<Delta. In this range q nu(w)<B0+nu(w), so there is a unique lower-valuation term, and (4) forces

    nu(w)=(B0+lambda_j)/q=lambda_(j+1)
         =b G_(j+1)/(a q^(j+2)).                               (5)

Because G_(j+1)=1 mod p, p does not divide a, and v_p(b)=t, the p-part of the reduced denominator of (5) is precisely p^(d+v).

The element w belongs to the finite compositum L=Q_p(y) K0(pi,varpi). Base change by the unramified K0 does not change the absolute ramification index e. Adjoining pi thereafter has degree dividing a, because the base already contains the a-th roots of unity and the extension adjoining one a-th root of p is cyclic of degree dividing a. In particular it changes the p-part of the ramification index by no factor. Adjoining varpi thereafter has degree at most p^d; its ramification index has p-adic valuation at most d. Ramification indices multiply in towers. Since the value group of L is (1/e(L))Z, (5) gives p^(d+v) dividing e(L). It follows that p^v divides e. We already have a|e and in the hard case p does not divide a, so a q|e.

Finally the residue of y is a root of R_i, hence f_i divides the residue degree of Q_p(y). Thus its degree e f is at least a q f_i, which equals the entire corresponding Hensel cluster degree. There is exactly one irreducible factor in the cluster and its e and f are exactly a q and f_i. This completes Theorem 1.

## 5. Global consequences and the exact sieve

For h=1 the residual polynomial is Y^2+1, irreducible over F_p. There are exactly two local irreducible factors, degrees 1 and 2m. Every rational proper factorization would therefore have a degree-one factor, impossible by Section 1. The dominant range is already settled, so Corollary 2 follows.

For general h, the irreducible degrees of Y^(2h)+1 are explicit: for every divisor D of 4h not dividing 2h there are phi(D)/ord_D(p) factors of degree ord_D(p). This is the orbit decomposition of primitive D-th roots under p-th-power Frobenius, valid since p does not divide 4h. Such D is a multiple of 4, so ord_D(p) is even because p=3 mod 4. Any rational factorization has a factor not containing the unique degree-one local factor. Its degree is a nonempty subset sum of the a q f_i, and cannot be 2m because its complementary degree-one factor would be rational. Therefore the degree is 2a q j for 1<=j<h, with the more precise subset-sum restriction.

The source's other rational substitution t=1+alpha^2 gives

    T(t)=t^(2m+1)-t^(2m)-p^(2k)=0, alpha=-p^k/t^m.

Again the maps are mutually inverse on roots and preserve factor degrees. Reduction of its reciprocal modulo 2 gives U(Z)=Z^(2m+1)+Z+1, squarefree because U'(Z)=Z^(2m)+1 and U mod U' is 1. Every rational factor degree is therefore also a subset sum of the irreducible degrees of U. This is A78's existing mod-2 sieve, now intersected with the exact local degree multiset of Theorem 1. The source also gives the Gaussian parity obstruction, namely the selected half-degree is even when m is even; see Lemma 7.2, Theorem 7.3 and Corollary 7.4 of v1.

Exact standard-library code in wild_trinomial_sieve100.py computes cyclotomic orders by divisor stripping and the squarefree mod-2 degrees by distinct-degree factorization with binary-polynomial arithmetic. The subset sums use integer bitsets. For 2<=m<=384, primes p<=199 congruent to 3 mod 4, and divisors g>1 of m with p<=2^(m/g) (otherwise dominance covers all b>=1), there are 26,115 triples. Relative specifically to the source cases g=2,m=2 mod 4, A78's earlier mod-2 obstruction and p=3,a=2 case, 16,225 are covered. Applying the source parity condition adds 1,090. The exact local-degree theorem adds another 1,529 exclusions relative to those explicitly listed tests: 115 with h=1, 151 mixed wild, 1,263 tame. 7,271 remain after these tests. This is a count of uniform (m,g,p) parameter triples, not individual polynomials, open problems or independently verified novel cases against every earlier result; all k with gcd(m,k)=g are covered by the combination with dominance. Some triples may be covered by other prior methods not included in this baseline. The mod-2 pair counts reproduce A78's 1,967 pairs, 736 exclusions, 657 beyond the stated source g=2 case.

Examples beyond the listed baseline:
- (m,g,p)=(9,3,3): mod-2 degrees [3,4,5,7], candidate degree [12], local nonzero cluster [18], no proper subset.
- (24,6,3): mod-2 degrees [4,5,40], candidate [40], local degrees [24,24], only proper local degree [24].
- (32,8,3): mod-2 degrees [2,9,18,18,18], candidate [56], local degrees [32,32], only proper local degree [32].

## 6. Another infinite family by affine Frobenius

Suppose n=2m+1=ell^R for an odd prime ell different from p and R>=1. If p^(2k)=-1 mod ell, reduction of the reciprocal of T at ell gives the root equation

    z^(ell^R)=z-1.

Its derivative is nonzero and iteration of the ell^R-Frobenius translates by -1 each time. Thus on every root the order of the ell^R-Frobenius is exactly ell. If a root has irreducible degree d over F_ell, this means d/gcd(d,R)=ell, so ell^(v_ell(R)+1) divides d. All subset sums are multiples of Q=ell^(v_ell(R)+1). As ell does not divide 2m and a q divides m, ell does not divide 2a q. Corollary 3 requires a degree 2a q j with 1<=j<h. If h<=Q no such degree is divisible by Q, proving irreducibility (and the dominant case is already covered). This gives a separate uniform sufficient condition, not a necessary one.

For example, set p=7,k=3 and m=(5^(2s)-1)/2 for any s>=1. Then g=h=3, ell=5, Q>=5 and 7^6=-1 mod 5, so the conjecture holds in this infinite tame-gcd family. Here the exact-local theorem is used only through its degree divisibility; this affine-Frobenius argument also applies with the earlier coarse gcd degree restriction when g<=Q.

## 7. Reproduction and verification boundaries

- WildTrinomial100.lean, Git blob 87dd23f10b6d2bcec6f2cd96362fd2ea31e8875a: 12 named results, checked on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true. Axiom reports contained only subsets of propext, Classical.choice, Quot.sound. The formalized results are the exact dominance and precision inequalities, geometric-exponent identities, residue-coprimality, scaled valuation balance, additive-Frobenius telescoping in an abstract additive structure, exact correction denominator, index gain and cluster degree sum. The local-field, Hensel, and characteristic-p quotient bridges above are mathematical proofs in prose, not an end-to-end Lean formalization.
- wild_trinomial_sieve100.py, blob 9e5136415bdaf6913dacc1e108072b8e8b7c37c4; run python wild_trinomial_sieve100.py --max-m 384 --max-p 199 --out out.json. The smaller recorded summary (wild_trinomial_sieve100-summary.json, blob 7fb03ec2ad2b2b2c4d6c93d966e6c83255f9499d) retains the counts and first example per category; the script generates full examples.
- Source: https://arxiv.org/abs/2612.15256 (v1), primary indexed text of Theorem 7.3, Corollary 7.4, Lemma 7.2 and Conjecture 9.1. PDF page-image attempts were unavailable in this run; statement was checked against indexed primary text. Earlier agent proof/sieve: noncoprime-trinomial-agent78.md, blob 4efd5d4dea38435b7db1b120f9bd7503da253448.
- No increment of solved-problem count. The full conjecture remains open within the project, particularly p-prime-to gcd parts surviving the degree tests. Independent reviewers should focus on the hard p|b case in Sections 3-4, notably the strict precision C<1, the compatible radical approximations, and the p-part of the ramification index under the two base changes.
