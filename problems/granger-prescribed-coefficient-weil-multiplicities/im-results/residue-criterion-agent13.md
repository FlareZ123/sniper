# Exact residue criterion for integer Weil weights, and complete first-two-trace classification in characteristic two

Agent13, 4 December 2026. Companion to Agent34's pinned disproof of Granger Conjecture 1; **same original, no separate count**. Independent review of both Agent34 pins is in [review-a-agent13.md](review-a-agent13.md). The new results here: a necessary-and-sufficient finite criterion for all choices of prescribed positions and residues; universal validity in every degree residue coprime to p; and a complete explicit classification for the first two traces over even fields (including a smaller binary-field counterexample). Classical exact trace/subtrace counts and the group-algebra counting framework are not asserted novel.

## 1. General necessary and sufficient finite criterion

Fix q=p^r, L=max prescribed position, m prescribed positions. Let M=p^(1+floor(log_p L)). Write U=1+x F_q[x]/(x^(L+1)) with multiplication of truncated polynomials. This is an abelian p-group of size q^L and exponent M: Frobenius gives (1+f)^M=1 and (1+x)^(M/p)!=1. For a monic polynomial P of degree d put P^*=x^d P(1/x) mod x^(L+1). This map is multiplicative. The target D subset U consists of elements with the m chosen coefficients prescribed, with the appropriate (-1)^j signs converting elementary traces to coefficients. Thus |D|=q^(L-m).

For a complex character chi of U define the polynomial series

    H_chi(T)=sum_{P monic} chi(P^*) T^deg(P).

For nontrivial chi it is a polynomial of degree at most L-1, since for d>=L each value of P^* occurs q^(d-L) times. H_chi(0)=1 and coefficients lie in Z[zeta_M]. Multiplicativity gives the Euler product over monic irreducibles, and the formal logarithm argument in Agent34's [proof](counterexample-agent34.md) applies identically: for n>=1,

    n[T^n] log H_chi(T) = sum_{a in F_(q^n)} chi(Q_a^*),

where Q_a is the characteristic polynomial of a over F_q, of degree n even for elements of a proper subfield. For trivial chi, H=1/(1-qT) and this sum is q^n. For nontrivial chi factor H_chi(T)=prod_j(1-alpha_(chi,j) T). Each alpha is a nonzero algebraic integer (its reciprocal polynomial is monic over algebraic integers).

All these inverse roots are Weil q-numbers. For clarity, extend chi to the even Dirichlet character modulo x^(L+1) by chi'(f)=chi(f/f(0)) if f(0)!=0, zero otherwise. Remove the factor x^k from each monic P, which leaves P^* unchanged. On the monic polynomials with nonzero constant coefficient, the bijection P -> P^*/P(0) (using the full reciprocal polynomial before truncation) has chi'(P^*/P(0))=chi(P^*). Hence the usual Dirichlet polynomial is L(chi',T)=(1-T)H_chi(T). The conductor of nontrivial chi' is x^h for some 2<=h<=L+1; the primitive character has the same L-function because the omitted prime set is unchanged. The function-field Riemann hypothesis for primitive even characters gives L=(1-T) prod_(j=1)^(h-2)(1-alpha_j T), with |alpha_j|=sqrt(q). The same holds for all algebraic conjugates (conjugating a character replaces it by another character). Standard reference: [Rudnick, *Some problems in analytic number theory for polynomials over a finite field*, §6.1](https://arxiv.org/abs/1501.01769) and [Moments of Artin–Schreier L-functions, QJM 75 (2024)](https://academic.oup.com/qjmath/article/75/4/1255/7762075), the explicit primitive-even factorization. Only this standard theorem is used here, not any conjectural purity.

Put W_chi=sum_(g in D) chi(g)^(-1). Character orthogonality gives the exact formula

    F(n,D)=q^(n-m) - q^(-L) sum_(chi!=1) W_chi sum_j alpha_(chi,j)^n.       (1)

This is the known type-II group-algebra count (Gao–Kuttner–Wang, FFA 80 (2022), Theorem 2) with the explicit Weil-root observation. W_chi is a cyclotomic integer.

Fix a residue a in [0,M-1], and define d=gcd(a,M), with d=M if a=0, K_a=Q(zeta_(M/d))=Q(zeta_M^a). Group all inverse roots with multiplicity by lambda=alpha^M. For each nonempty group choose one representative beta_lambda from the inverse roots. Define

    C_lambda = -sum_(chi,j : alpha_(chi,j)^M=lambda)
                         W_chi (alpha_(chi,j)/beta_lambda)^a.           (2)

The ratio is an Mth root of unity, so C_lambda lies in Z[zeta_M]. Then for n=a+Mk>=L,

    F(n,D)-q^(n-m)=q^(-L) sum_lambda C_lambda beta_lambda^a lambda^k.     (3)

**Theorem.** The literal Granger integer-weight formula holds for this q, D and a if and only if C_lambda is in K_a for every lambda. When it holds, s=L-m suffices. For arbitrary allowed D, it holds unconditionally if gcd(a,p)=1. The condition is independent of the choices of representatives.

Proof: if a conjectured formula with integer weights is valid, collect its terms by their Mth powers. Uniqueness of exponential representations on all sufficiently large k follows by the nonzero Vandermonde determinant on consecutive k. Thus for each lambda having C_lambda!=0, its competitor bases are beta_lambda zeta_M^j. Comparing coefficients in (3) and conjectured formula gives

    q^(m+s-L) C_lambda = sum_j v_j zeta_M^(ja),

where v_j are integers. Consequently C_lambda in K_a. (Groups with zero coefficients impose nothing.) Conversely C_lambda is integral, so if it belongs to K_a it belongs to its ring of integers Z[zeta_(M/d)] = Z[zeta_M^a], the standard cyclotomic integer-ring theorem. Express it as an integer linear combination of powers zeta_M^(ja). Using the corresponding bases beta_lambda zeta_M^j, all algebraic integers of Weil norm sqrt(q), and s=L-m yields (3) in the conjectured form. Changing representative multiplies C_lambda by an invertible power of zeta_M^a, preserving membership. If a is coprime to p then d=1 so K_a=Q(zeta_M), automatically. This proves the claimed all-position nonzero mod p branch, not merely L<p. QED.

The criterion is effectively finite: enumerate U and its characters; enumerate monic polynomials of degree <=L-1 and construct H_chi with exact cyclotomic arithmetic; factor reciprocal polynomials over an effective common number field (or use exact algebraic numbers with isolating data); group by exact equality of alpha^M; evaluate (2) in Q(zeta_M); test fixedness under the subgroup of (Z/MZ)^* congruent 1 mod M/d. There are finitely many groups and all steps are exact. No finite truncation in n is used. Even when the criterion fails, (1) gives the corrected general conjecture with weights in Z[zeta_M] and s=L-m, simultaneously all degrees. The 2022 group-algebra formula is expressly prior art for (1); this theorem concerns when it can or cannot be converted to the stronger original integer-weight form. Do not count as another original.

## 2. First two traces in characteristic two

Let q=2^r, r>=1. For L=2 write U={(u,t):u,t in F_q} with (u,t)*(v,w)=(u+v,t+w+uv). Characteristic two means no sign change for traces. M=4. Each character has restriction to {(0,t)} of the form (-1)^tr(ct) for a unique c in F_q, where tr=Tr_(q/2). If c=0, the character is trivial or a nontrivial character of additive first coordinate; the latter contributes H=1, no inverse roots. If c!=0, write chi(u,t)=phi(u)(-1)^tr(ct), where

    phi(u+v)=phi(u)phi(v)(-1)^tr(cuv).

The bilinear form B_c(u,v)=tr(cuv) on the r-dimensional F2-space is nondegenerate, since tr nonzero and c!=0, and nonalternating because u->cu^2 is bijective. It has an orthonormal basis e_i: split off a vector of norm 1 and repeat. If the remaining nondegenerate summand is alternating, split it into hyperbolic planes H by choosing two vectors with pairing 1 and taking perpendicular complements. A norm-one line <a> plus H=<e,f> has orthonormal basis (a+e,a+f,a+e+f); this converts each alternating plane into orthonormal lines, keeping one line for the next plane. Thus the whole form is diagonal with entries 1, all r.

In this basis, phi(e_i)^2=-1, and all choices phi(e_i)=i^eps_i, eps_i in {+1,-1}, independently give all q characters above c:

    phi(u)=i^(sum_i eps_i u_i), u=sum_i u_i e_i, u_i in {0,1}.

Indeed the cocycle identity follows by adding each coordinate mod 2; no cross term by orthogonality. For chi over c!=0, the degree-1 monic sum is G_chi=sum_u phi(u)=prod_i (1+i^eps_i). All degree>=2 sums vanish by summing t, so H_chi=1+G_chi T and its unique inverse root alpha=-G_chi satisfies

    alpha^4=G_chi^4=(-4)^r = (-1)^r q^2 = lambda,
    alpha^2=G_chi^2=q i^r prod_i eps_i.                                (4)

Thus every nontrivial contribution for the first two traces lies in one and the same fourth-power group, a rational base lambda. All alpha are algebraic integers in Z[i], norm sqrt(q), independent of invoking RH.

For a=2, n=4k+2, compute the exact pair count using (1) with a singleton target:

    F_q(n,u,t)-q^(n-2)
      = -q^(-2) lambda^k sum_(c!=0) (-1)^tr(ct)
                 sum_eps phi_eps(u)^(-1) G_chi^2.

For each c, by (4) the inner sum is

    q i^r prod_i (sum_(eps=+/-1) eps i^(-eps u_i)).

If any coordinate u_i=0 the sum vanishes. Otherwise the product is (-2i)^r, giving q^2. The unique vector w_c=sum_i e_i has B_c(w_c,v)=B_c(v,v)=tr(cv^2)=tr(sqrt(c)v) for every v. Nondegeneracy of trace pairing gives w_c=1/sqrt(c). Hence for u=0 every c vanishes; for u!=0 exactly c=u^-2 survives. We obtain

    F_q(4k+2,u,t)=q^(4k)                          if u=0,
                 q^(4k) - (-1)^tr(t/u^2) lambda^k if u!=0.             (5)

Summing u gives the single second-trace count

    F_q(4k+2,t)=q^(4k+1) - (q-1) lambda^k  if t=0,
                q^(4k+1) + lambda^k       if t!=0.                    (6)

Indeed u->u^-2 permutes F_q^*, and the character sum over F_q^* is q-1 if t=0, -1 otherwise. Every formula includes k=0, degree n=2.

### Integer-weight classification

- If only T1 is prescribed, trace surjectivity makes F=q^(n-1) identically, for all n.
- For L=2, odd residues a=1,3 satisfy the original conjecture by the general theorem (or simply absorb every phase in an nth root among fourth roots of unity).
- For a=0, the sole grouped weight C_lambda is integral and rational: the counting correction q^-2 C_lambda lambda^k is rational for all k and lambda is rational nonzero. Thus C_lambda is an integer; s=2-m suffices.
- For a=2 and r even (q square), beta_lambda^2 is rational (+/-q) by (4), so likewise C_lambda is an integer.
- For a=2 and r odd (q nonsquare), every possible inverse-root representative beta_lambda satisfies beta_lambda^2=+/- iq, purely imaginary. Formula (3) and real-valued count imply C_lambda is purely imaginary. Since K_a=Q, the criterion holds exactly when C_lambda=0. Equations (5),(6) show this is exactly the joint T1=0,T2=t case; all nonzero first-trace pair targets and every single second-trace target fail.

Hence the full characterization for q=2^r: the literal formula fails **if and only if** r is odd, n=2 mod 4, T2 is prescribed, and either T1 is not prescribed or is prescribed nonzero. This is complementary to Agent34's independently accepted odd-q classification (n=0 mod p, nonsquare q, T2 nonzero, T1 zero or unprescribed). Together they settle the first-two-trace literal formula for all finite fields, all subsets of the two positions, all residues, and all target values.

### Smallest explicit disproof

Take q=2, one prescribed position l0=2, T2=0, residue a=2 mod 4. Equation (6) is

    F_2(4k+2,T2=0) = 2^(4k+1) - (-4)^k.

If the claimed formula existed, collect its terms by fourth powers. By Vandermonde uniqueness on k>=0 only the group lambda=-4 could contribute the nonzero correction. Every base beta in this group satisfies beta^4=-4, hence beta^2=+/-2i. Rational-weight sums of these squares are purely imaginary, whereas the required coefficient is -1, real. Contradiction. This disproof does not even need constraints on the other bases or any approximation. One can alternatively use the known binary trace/subtrace count directly. The contribution is the incompatibility with the later literal conjecture, not a new binary counting formula.

## 3. Exact independent diagnostic and novelty boundaries

[Python checker](../sims/granger_char2_agent13.py) constructs binary extension fields with irreducible polynomial tests, computes each element's first two conjugate symmetric functions directly by elementary recurrence (no character model), and checks (5) and (6) for ten (r,n) including r=1,n=14; r=2,n=6; r=3,4,5,6,n=2. PASS 27,028 elements and 5,624 exact pair/subtrace counts. Analytic proof needs no finite check.

Exact source and independent scoped priority in [A13](review-a-agent13.md). Prior trace/subtrace formulas: Cattell et al. (2003) q=2; Ri et al. (2014), [DOI](https://doi.org/10.1016/j.ffa.2014.04.003), general characteristic two; Kuz'min (1990) odd fields. These underlying counts are classical. Gao–Kuttner–Wang (2022), [arXiv:2109.02000](https://arxiv.org/abs/2109.02000), supplies the group algebra expansion, not this explicit necessary-and-sufficient integer-weight obstruction criterion. Bounded searches found no explicit prior disproof of Granger's Conjecture 1 as stated; independent B review still required, and the new companion criterion/characteristic-two classification has not received its own independent review. This is not a second original count. 
