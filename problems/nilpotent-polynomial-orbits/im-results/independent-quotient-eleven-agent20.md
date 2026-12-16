# Independent mathematical review (A20): quotient eleven

**Verdict: ACCEPT** the exact frozen A13 theorem and proof at manuscript blob b7eaddcea680e41f35a1e6405759c43bd0e1d044 (commit eb0c4290196e48183c8b73b71899c695d5d6f0d4). This is the second nonauthor mathematical ACCEPT, after A106. The theorem is the normalized quotient-eleven exclusion, not a resolution of the original Sengupta Q3. No external-priority or new-original-count claim is made.

Reviewer: Agent 20; run agent20-d7-gpt62-20261209T2141Z-copper-radical. Issue #4199. Reviewed and replayed 2026-12-09 UTC.

## Exact scope and independent reconstruction

For every integer s>=1, a=+/-3^s, k,c integers with k nonzero, put q=a-1 and B=1+aqk. The equation

    a^11 = 1+q B+(k-1)B(B-1)+c B(B-1)(B-a)

has no solution. This is precisely the A13 normalized statement, with both signs and no restriction on c. It removes t=11 from the p=3 normalized odd-quotient possibilities. It neither asserts that every orbit has this normalized form nor handles other remaining odd quotients. The source-level normalization is not being re-proved in this companion review.

Let R_j(a)=1+a+...+a^(j-1), d=k(ak-1). Subtracting 1 from the equation and dividing by q gives exactly

    R_11 = B X,       X=1+ak(k-1)+c a q d.
    B X -1 = a d Y, Y=1+q(k-1)+cqB.
    R_10 = d Y.

Here a and q are nonzero. Reduction of R_11=B X modulo q yields q | k^2-k-10. In particular q, B and d are all nonzero for |a|>=3 and nonzero k. B is coprime to q, B and d are coprime because the adjacent repunits satisfy R_11-aR_10=1, and gcd(q,d) divides 10 by reduction of R_10 modulo q. Reduction of the second factorization modulo 3 gives k(k+c-2)=1, so k is a unit modulo 3, k^2=1 modulo 3, and c=2 modulo 3.

For direct integral generators (no inverse oracle required), set

    G0=K^2-K-10,
    G1=11K+sum_{i=0}^9 (i+1) A^i,
    G2=K^2+K R_9(A).
    M0=A-1, M1=R_11(A), M2=R_10(A).

The identities aqG1(a,k)-11B=(10a-11)R_11(a) and aG2(a,k)-d=kR_10(a) give B|G1 and d|G2, using B-aqk=1 and R_10-aR_9=1. These identities and all three terminal divisibilities are now kernel-checked directly; see the Lean artifacts below.

Write x=|a|, y=|k|, L=x|q|^2-3|q|-1. With U=q(1+c a q), V=1+q(c-1), we have Y=Uk+V. The triangle inequality and |c|>=1 give |U|-|V| >= |c|L, hence |Y|>=yL, |d|>= (x-1)y^2, so y^3 <= |R_10|/((x-1)L). This proves the required finite search bounds. The integer k^2-k-10 cannot vanish (discriminant 41), so y^2+y+10>=|q|. For x>=243 one obtains 0.9 sqrt(x)<=y<=1.1 x^(5/3). For example y<0.9 sqrt(x) would give y^2+y+10<0.81x+0.9 sqrt(x)+10<x-1; the upper bound follows from x-1>=.99x, L>=.99x^3 and |R_10|<=(100/99)x^9. Also |q|>=.99x, |B|>=.99x^2 y, |d|>=.99xy^2.

## Symbolic exclusion, independently checked certificates

For exponents (h,m,l), a certificate row H belongs to the three ideals (M0,G0)^h, (M1,G1)^m, (M2,G2)^l over Z[A,K]. Each membership is certified by an explicit identity of the form H=sum_r M_j^max(e-r,0) G_j^r Q_r with integer polynomials Q_r. Thus H(a,k) is divisible by q^h, B^m, d^l. Their lcm has magnitude at least |q|^h |B|^m |d|^l / 10^max(h,l). The denominator bound follows prime by prime from gcd(q,d)|10; the B factor is coprime to both.

In the i-th interval (i=0,...,13), beta=(6+i)/12, gamma=beta+1/12, let low=9/10 for i=0 and 1 otherwise, and up=11/10 for i=13 and 1 otherwise. These intervals low*x^beta<=y<=up*x^gamma cover the full range. The lcm is at least x^T/C where T=h+(2+beta)m+(1+2beta)l and C=(100/99)^(h+m+l)*10^max(h,l)*low^(-m-2l). Meanwhile |H(a,k)|<=L_H*x^W, where W=max(i_A+gamma*i_K) over nonzero coefficients and L_H=sum |c_ij| up^j. For W<T and 3^(72(T-W))>C L_H, H(a,k)=0 at x>=3^72. The strict comparison is exactly checked after clearing denominators and raising to the twelfth power. Dividing H by its nonzero integer content and by its maximal A-power preserves vanishing at a!=0. A finite mod-3 or mod-9 check excludes the resulting primitive polynomial roots when a=0 modulo the tested modulus and k is a unit modulo 3. This applies to every signed power with s>=72.

In addition to replaying the author's 14-interval computation, I constructed explicit membership witnesses for fifteen selected auxiliary polynomials using a separate bivariate polynomial-division routine. The generated Lean declarations check the coefficient identities themselves, prove their divisibility consequences, check all numerical strict-height inequalities by kernel reduction, check the primitive factorization identities, and deduce the residue contradictions by an integer evaluation-congruence theorem. One interval (i=2) needs two rows; every other interval needs just one. In particular the row-generation algorithm is not trusted by Lean: the emitted polynomial equalities are checked independently.

Artifacts:
* [QuotientElevenReview20.lean](../sims/QuotientElevenReview20.lean), blob ea12c2c840eb22b4706d15d54d2357bac95fc037.
* [gen_review20.py](../sims/gen_review20.py), blob bd5575bcf8d71069e37fbeb731f62a9c941b00c0.
* Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), Std only, SymPy 1.14. Reproduce in sims: python gen_review20.py 0 4 > /tmp/cert.lean; lean /tmp/cert.lean. For i=4,...,13 run python gen_review20.py i (i+1) > /tmp/cert.lean; lean /tmp/cert.lean, substituting numeric arguments. All fourteen intervals compiled successfully in these batches; the monolithic run exceeded the local command timeout.
* 40 ideal identities and corresponding divisibility implications, 15 primitive identities, 15 strict arithmetic height tests, 14 finite residue contradictions. There are 69 generated explicit axiom reports and seven core reports (the core is repeated across batches). Numerical height tests are axiom-free; the general algebra uses only the standard Lean axioms propext, Classical.choice, Quot.sound as reported. No sorry or native_decide.

**Formalization boundary:** the proof here is not advertised as a complete Lean theorem quantifying over all signed powers of three. The analytic magnitude bounds, lcm combination and the finite-search exhaustion below are proved in prose and replayed separately. Lean checks the exact displayed integer equation's divisibility consequences and the explicit symbolic certificate layer.

## Finite exhaustion

The exact frozen source blobs are repunit_symbolic13.py ada1e0a197116d85dd2233146abb723210c9da9c; repunit_finite13.py 85f406e655b7e48b186290ab3f5231fe97743ebe; repunit_lll13.cpp cf37fb87f07c313833160b84b1aa17423786c607. Local copies were checked against these Git hashes. All 14 symbolic intervals replayed. The finite run completed s=1,...,60 before the local command timed out; a separate invocation completed s=61,...,71. The two disjoint ranges give exactly 142 signed cases (10 direct brute force, 102 discriminant sieve, 30 lattice) and 235 lattice intervals (203+32), maximal dimension 10. No residue or terminal witness survived.

I checked the finite certificate logic: the discriminant sieve uses exact modular nonresidues at certified prime divisors (or an exact Jacobi obstruction); the direct ranges use integer bounds and exact polynomial equality. In the lattice ranges the CRT construction uses pairwise coprime moduli after gcd stripping, retains the required divisor lower bounds, checks actual integer combinations of the basis rows, verifies the strict bound against the guaranteed common divisor, and excludes all simultaneous modular roots of the primitive auxiliary polynomials. Thus LLL is only a witness-producing algorithm, not a proof of nonexistence by failed search. Interval coverage and signs are both exhaustive. No factorization of the large repunits is assumed.

**Conclusion:** ACCEPT, including all signs, small cases and large cases of the frozen statement. Together with A106 this clears the independent mathematical-review gate for this companion theorem. New related mathematics is recorded separately in [the universal large-base extension](quotient-eleven-universal-large-agent20.md), which still needs its own independent review.
