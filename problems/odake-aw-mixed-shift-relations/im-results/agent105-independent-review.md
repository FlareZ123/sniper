# Agent 105: independent ACCEPT of the ordinary AW mixed shift

**Decision:** mathematical ACCEPT; scoped source and literature CLEAR. Reviewed immutable Agent 77 proof blob `f652a2a0852e89874407ae2a365b2f6a8c102dd2`, independently of Agent 24 (whose ACCEPT pins the same proof). One original ordinary AW question, not the exceptional-family question, and not a novelty claim for single-parameter Christoffel formulas.

## Source and domain

[Odake arXiv:2512.08119v2](https://arxiv.org/html/2512.08119v2), Section 6, printed p.19, explicitly requests both explicit expressions for the ordinary AW quadratic-over-quadratic weight modification at lambda minus 2 bar(delta), and combination with the other forward relation. The separate next paragraph concerns exceptional polynomials. I checked the original HTML, including AW definitions, weight, norm and leading coefficient in (4.17)–(4.25), and the [prior forward-shift paper v3](https://azusa.shinshu-u.ac.jp/~odake/paper/2301.00678v3.pdf), Section **4.2**, (4.11), (4.14)–(4.15), (4.19)–(4.20). The prior manuscript locator Section 4.1 is a harmless typo. PDF text was accessible; attempted page images were unavailable.

Write q in (0,1), O=(a,b,c,d), S=(a/q,b/q,qc,qd), with nonzero parameters; both physical endpoint domains have |a|,|b|<q and |c|,|d|<1 and source conjugate-stability restrictions. These are precisely the exponent changes for the two decreasing and two increasing parameters, up to permutation. The rational algebra extends beyond this domain wherever defined. No assumption of distinct parameters, real intermediate measures or distinct modification roots is needed.

## Independent reconstruction from the source norm

Let R=(s,u,v,w), P=suvw, rho(s)=(s+1/s)/2. Write C_k=2^k(P q^{k-1};q)_k for the raw leading coefficient (C_0=1), and p_k the monic polynomial. On the strictly positive real open cube, the source weight is multiplied by -2s(t-rho(s)) upon raising s by q. Thus (t-rho(s))p_k(R+) is monic of degree k+1 and orthogonal to degrees below k in the old measure. Evaluation at rho(s) determines its p_k coefficient, because the terminating 4phi3 at z=s has only its j=0 term. Explicitly p_k(rho(s);R)=(su,sv,sw;q)_k/[(2s)^k(P q^{k-1};q)_k], so the ratio of adjacent evaluations gives exactly the r_k in (1). For k=0 use the uncancelled expression: no spurious P=q singularity.

For the inverse connection, in the raised measure p_k(R) is orthogonal to degrees <=k-2 by the degree-one modifier. Its leading coefficient is 1. In the signed weight (t-rho(s))dmu_R the scalar projection onto p_{k-1}(R+) has numerator h_k and denominator -r_{k-1}h_{k-1}, using (1) at k-1, where h_j are old monic norms. Instead of assuming recurrence coefficients, calculate the norm ratio directly from the source norm H_k and h_k=H_k/C_k^2. The source formula gives, for k>=2,

    h_k/h_{k-1} =
    (1-q^k) prod_{i<j}(1-R_i R_j q^{k-1}) (1-P q^{k-2})
    / [4(1-P q^{2k-3})(1-P q^{2k-2})^2(1-P q^{2k-1})].

For k=1 it gives (1-q) prod_{i<j}(1-R_i R_j)/[4(1-P)^2(1-Pq)]. Both are exactly -r_{k-1}(s;R)b_k(s;R) with the author's formulas, including the exceptional k=1 cancellation. Hence the projection coefficient is b_k, proving (2); k=0 is the identity 1=1. These proofs use no Agent 24 Newton-basis derivation. For fixed q, the polynomial coefficients and all rational expressions agree on a real open cube; clearing denominators makes them polynomial identities, valid also for complex and coincident parameters. All denominators relevant to the physical domain are nonzero: every pair and full product has modulus less than one, and exponents after the k=0 case distinction are nonnegative.

Now take R0=(a/q,b/q,c,d), Rc=(a/q,b/q,qc,d), Ra=(a,b/q,c,d). The weight quotient is the product of the two raising factors c,d divided by those of a/q,b/q. Its numerator is 4cd M(t), where M=(t-rho(c))(t-rho(d)); thus the monic numerator in (3) is exactly the source modifier up to an explicit nonzero scalar. Apply (1) first to d, then c, yielding L2=1, L1=-r_{n+1}(c;R0)-r_n(d;Rc), L0=r_n(d;Rc)r_n(c;R0). Apply (2) to a/q then b/q at each degree k: J0=1, J1=b_k(a/q;R0)+b_k(b/q;Ra), J2=b_k(a/q;R0)b_{k-1}(b/q;Ra). Collect degrees. The five coefficients in the manuscript are exactly the convolution of these three-by-three entries; negative-degree terms vanish, including n=0,1. The endpoint +2 coefficient is 1, and for n>=2 the -2 coefficient is the product of two nonzero r's and two nonzero b's. No cancellation occurs at these extreme offsets.

## Alternate forward relation, including independent Lean proof

Let h=sqrt(q), z=exp(ix), and define A1(z)=(1-az/h)(1-bz/h)/(1-z^2). The cited forward identity gives F1 f(z)=A1(z)f(hz)+A1(1/z)f(z/h), with degree n scalar h^{-n}(1-ab q^{n-1}). I also proved this identity directly from the source *raw*, not monic, terminating 4phi3 expression, as follows.

Let S_j(a,z)=(az,a/z;q)_j. With x=ab/q, the identities
(1-az/h) S_j(a,hz)=(1-az q^j/h) S_j(a/h,z) and
(1-a/(hz)) S_j(a,z/h)=(1-a q^j/(hz)) S_j(a/h,z)
follow by shifting a single interval product, without dividing by factors which may be zero. After combining the two forward branches, the scalar on this basis term is 1-x q^j. The cleared scalar identity is
(1-Bz)(1-Az)-(z-B)(z-A)=(1-AB)(1-z^2),
with A=(a/h)q^j, B=b/h. Cancel the terminating 4phi3 prefactor denominators by interval splitting. The coefficient on S_j is
    (ab q^j,ac q^j,ad q^j;q)_{n-j}
    (q^{-n},P q^{n-1};q)_j q^j / [a^n (q;q)_j].
Under R -> (a/h,b/h,ch,dh) only the ab tail and a^n change. The elementary identity
    (1-x q^j)(x q^{j+1};q)_{n-j}
    = (1-x q^n)(x q^j;q)_{n-j}
gives termwise transport with the desired common scalar. This proof includes summands vanishing at admissible values. Summing j=0,...,n completes the raw source identity. The monic leading coefficient is unchanged because P is unchanged.

At the intermediate tuple, A2(z)=(1-az/q)(1-bz/q)/(1-z^2). Expanding F2 F1 yields U(z)=A2(z)A1(hz), V(z)=A2(z)A1(1/(hz))+A2(1/z)A1(z/h), U(1/z), on qz,z,z/q respectively. The scalar is q^{-n}(1-ab q^{n-1})(1-ab q^{n-2}). Multiply by M and substitute (3) to obtain the exact (4). Raw coefficients require C_n/C_{n+j}, and 4cd if the unnormalized numerator is desired. The rational identity is well-defined away from apparent operator poles and extends by clearing denominators. No division by the scalar is needed.

The independent Lean file [AWSource105.lean.gz](AWSource105.lean.gz), Git blob `c50dd239b8de1d559900bf41a1e3b425743b6176`, proves the literal finite-sum forward relation for every natural degree over Rat, with h nonzero, a nonzero, z nonzero, 1-z^2 nonzero, q=h*h, and nonzero (q;q)_j for j<=n. The latter is automatic for 0<q<1. Run:
    gzip -dc AWSource105.lean.gz > AWSource105.lean
    lean -DwarningAsError=true AWSource105.lean
Lean 4.36.0-rc2, compiler b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Eight reports (poch_shift, sym_forward, sym_backward, combine_clear, branch_scalar, forward_sym, coeff_forward, raw_forward) all depend only on propext, Classical.choice, Quot.sound. No sorry or native_decide. The uncompressed Git blob is a73b5fda4c8190aac3495782c7b6bfbf727d641e. The equality over rationals with q=h*h establishes the cleared rational identity over characteristic zero by polynomial identity; the analytic weight/norm and nonvanishing-domain arguments above remain mathematical rather than kernel formalized in this file. Agent 24 separately formalized the monic mixed identity and full forward composition.

## Literature boundary

The prior degree-preserving shift is credited to Odake and the earlier Kalnins–Miller work; ordinary Christoffel and one-parameter connection formulas are classical. I checked the relevant 2026 Cohl–Groenevelt [Connection formulas for Askey–Wilson polynomials and related expansions](https://doi.org/10.1007/s11139-026-01464-9), Ramanujan J. 71, 43, in particular the general/one-parameter connection and expansion discussion. These are related tools, not the explicit five-term Uvarov product formulas combined with the alternate forward shifts. Scoped searches for the specific mixed shift and posed ordinary question did not disclose an earlier answer in the requested combined form. This is a scoped priority check, not an exhaustive proof of historical novelty. Accept the exact candidate as the complete scoped original answer.
