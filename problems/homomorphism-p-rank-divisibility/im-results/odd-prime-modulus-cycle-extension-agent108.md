# Candidate odd-prime extension: cycle witnesses for arbitrary moduli

**Status:** Unreviewed extension for target moduli \(m_0\) having an odd prime divisor. Together with the independent all-even construction in the adjacent note (which covers powers of two), it appears to cover every \(m_0>1\). Two independent reviews are required before promotion.

## Setup

Fix an odd prime \(\ell\mid m_0\), and set
\[
M=\operatorname{lcm}(m_0,4,\ell^2)=\ell^k s,\qquad k\ge2,\quad (\ell,s)=1,\quad 4\mid s.
\]
Choose a prime \(p\equiv1\pmod M\). Let \(D=\ell^{k+1}s\), and choose \(a\in(\mathbb Z/D\mathbb Z)^\times\) by
\[
a\equiv1\pmod s,\qquad a\equiv1+\ell^k\pmod{\ell^{k+1}}.
\]
Then \(a\equiv1\pmod M\), \(a\equiv1\pmod{\ell^2}\), and \(v_\ell(a-1)=k\). Write \(\rho_a\) for the corresponding cyclotomic automorphism of \(\mathbb Q(\zeta_D)\).

## The \(r\)-stage: \(p\) is an \(\ell\)-th but not an \(\ell^2\)-th power

Put
\[
E_p=\mathbb Q(\zeta_{\ell^2},\alpha),\qquad \alpha^{\ell^2}=p.
\]
Its Galois group is \(C_{\ell^2}\rtimes(\mathbb Z/\ell^2\mathbb Z)^\times\). If \(t(\alpha)=\zeta_{\ell^2}\alpha\), the unit \(2\) acts by \(u_2tu_2^{-1}=t^2\), so \([u_2,t]=t\). Hence the commutator subgroup is the full Kummer kernel and
\[
E_p^{ab}=\mathbb Q(\zeta_{\ell^2}).
\]
Let \(C_0=\mathbb Q(\zeta_p,\zeta_D)\). It is abelian and contains \(\mathbb Q(\zeta_{\ell^2})\), so
\[
E_p\cap C_0=\mathbb Q(\zeta_{\ell^2}).
\]
The element \(t^\ell\) fixes \(\zeta_{\ell^2}\) and \(\alpha^\ell\), but fixes no root of \(X^{\ell^2}-p\). Its conjugates are \(t^{c\ell}\) for units \(c\), which have the same fixed-root property. Prescribe \(t^\ell\) on \(E_p\), identity on \(\mathbb Q(\zeta_p)\), and \(\rho_a\) on \(\mathbb Q(\zeta_D)\). These agree on the intersection because \(\rho_a\) is identity modulo \(\ell^2\) (as \(k\ge2\)). Chebotarev gives infinitely many primes \(r\) with
\[
r\equiv1\pmod p,\qquad r\equiv a\pmod D,
\]
and Frobenius conjugate to \(t^\ell\) in \(E_p\). Conjugates \(t^{c\ell}\), \(c\) a unit, still fix \(\alpha^\ell\) and no \(\ell^2\)-th root. Thus \(p\) is an \(\ell\)-th but not an \(\ell^2\)-th power modulo \(r\), while \(r\equiv1\pmod M\) and \(v_\ell(r-1)=k\).

## The \(q\)-stage: full Kummer intersection

Define
\[
A_p=\mathbb Q(\zeta_M,\gamma),\quad \gamma^M=p,
\qquad
B_r=\mathbb Q(\zeta_{\ell^2},\beta),\quad \beta^{\ell^2}=r.
\]
The extension \(A_p/\mathbb Q(\zeta_M)\) is cyclic Kummer of degree \(M\), and \(A_p\) is unramified at \(r\), since \(r\nmid Mp\). The extension \(B_r/\mathbb Q(\zeta_{\ell^2})\) is totally ramified at \(r\), since \(r\equiv1\pmod{\ell^2}\) and \(X^{\ell^2}-r\) is Eisenstein at every prime above \(r\). Therefore
\[
A_p\cap B_r=\mathbb Q(\zeta_{\ell^2}).
\]

Let \(t_A\) and \(t_B\) generate the two Kummer kernels. Since \(4\mid M\), all units modulo \(M\) are odd and
\[
\operatorname{Gal}(A_p/\mathbb Q)'=\langle t_A^2\rangle,\qquad
A_p^{ab}=\mathbb Q(\zeta_M,\sqrt p).
\]
Since \(\ell\) is odd, \(2\) is a unit modulo \(\ell^2\) and
\[
\operatorname{Gal}(B_r/\mathbb Q)'=\langle t_B\rangle,\qquad
B_r^{ab}=\mathbb Q(\zeta_{\ell^2}).
\]

The Galois group of \(K=A_pB_r\) is the fiber product over \(\operatorname{Gal}(\mathbb Q(\zeta_{\ell^2})/\mathbb Q)\). Its commutator subgroup is exactly
\[
K'=\langle(t_A^2,1),(1,t_B)\rangle.
\]
Indeed, paired complex conjugation gives \((t_A^{-2},1)\) as a commutator with \((t_A,1)\). Also choose \(b\in(\mathbb Z/M\mathbb Z)^\times\) with \(b\equiv2\pmod{\ell^2}\) and \(b\equiv1\pmod s\); CRT gives such a unit. Since \(u_2t_Bu_2^{-1}=t_B^2\), the commutator of the paired automorphism \((u_b,u_2)\) with the kernel element \((1,t_B)\) is \((1,t_B)\). Conversely, quotienting by the displayed subgroup embeds into the product of the two abelian component quotients, so the quotient is abelian. Consequently
\[
K^{ab}=\mathbb Q(\zeta_M,\sqrt p).
\]

Now let
\[
C=\mathbb Q(\zeta_p,\zeta_r,\zeta_D).
\]
It is abelian and contains \(K^{ab}\), since \(M\mid D\) and \(p\equiv1\pmod4\) puts \(\sqrt p\) in \(\mathbb Q(\zeta_p)\). Therefore
\[
K\cap C=K^{ab}.
\]

Prescribe the following compatible restrictions:
- identity on \(A_p\);
- \(t_B^\ell\) on \(B_r\);
- an element of exact order \(\ell\) on \(\mathbb Q(\zeta_p)\);
- an element of exact order \(p\) on \(\mathbb Q(\zeta_r)\);
- \(\rho_a\) on \(\mathbb Q(\zeta_D)\).

The restrictions agree on \(K^{ab}=\mathbb Q(\zeta_M,\sqrt p)\): \(\rho_a\) fixes \(\zeta_M\), and the order-\(\ell\) automorphism fixes \(\sqrt p\) because \(\ell\) is odd. The tuple therefore lifts to \(\operatorname{Gal}(KC/\mathbb Q)\). Chebotarev gives primes \(q\) in its conjugacy class. Conjugates of \(t_B^\ell\) are \(t_B^{c\ell}\) for units \(c\), so they still fix \(\beta^\ell\) and no root of \(X^{\ell^2}-r\). The restriction of \(\rho_a\) to \(\zeta_{\ell^2}\) is identity, so the tuple is compatible with the full intersection. Thus \(r\) is an \(\ell\)-th but not \(\ell^2\)-th power modulo \(q\), and
\[
q\equiv a\pmod D,\quad \operatorname{ord}_p(q)=\ell,\quad
\operatorname{ord}_r(q)=p.
\]
Also \(q\equiv1\pmod M\), \(v_\ell(q-1)=k\), and \(p\) is an \(M\)-th power modulo \(q\).

## Order valuations and tree-weight gcd

Because \(q-1=M u\) with \(v_\ell(u)=0\), the order \(\operatorname{ord}_q(p)\) is coprime to \(\ell\). Since \(r\) and \(q\) have exact \(\ell\)-adic valuation \(k\) in their predecessor-minus-one, and \(p\) (respectively \(r\)) is an \(\ell\)-th but not \(\ell^2\)-th power modulo \(r\) (respectively \(q\)),
\[
v_\ell(\operatorname{ord}_r(p))
=v_\ell(\operatorname{ord}_q(r))=k-1.
\]
The other orders are
\[
\operatorname{ord}_p(q)=\ell,\qquad
\operatorname{ord}_p(r)=1,\qquad
\operatorname{ord}_r(q)=p,
\]
where \(p\ne\ell\).

For the same six alternating-tree weights as in the all-even note, every weight is divisible by \(\ell\), while
\[
w_4=\operatorname{ord}_p(q)\operatorname{ord}_p(r)=\ell.
\]
Therefore
\[
\gcd(m_0,w_1,\ldots,w_6)=\ell.
\]

Use the same explicitly defined length-three group \(H=W\rtimes(V\rtimes C_p)\) and subgroup-count derivation in [the all-even construction note](exact-valuation-chebotarev-cycle-agent108.md), with \(f=\operatorname{ord}_r(q)=p\). The generic coefficient congruence is kernel-checked in `chebotarev-cycle-all-k-arithmetic-agent108.lean`. Since \(p,q,r\equiv1\pmod M\), the same exact subgroup-count formula gives
\[
\lambda_{pqr}(H)
=rq^{(p-1)p}\bigl(2L_{p^2}(q)-L_p(q)\bigr)
\equiv1\pmod M,
\]
hence a unit modulo \(m_0\). If all steps above withstand independent review, this would extend the construction from all even moduli to every \(m_0>1\).

## Ascending-order variant if the source assumes \(p<q<r\)

The construction above naturally chooses \(r\) before \(q\), so its labels can satisfy \(p<r<q\). If the original statement insists on \(p<q<r\), interchange the two non-\(p\) roles and use the following order of construction.

1. Choose \(q\) first. Use \(E_p=\mathbb Q(\zeta_{\ell^2},p^{1/\ell^2})\) and \(C_0=\mathbb Q(\zeta_p,\zeta_D)\), prescribing \(t_p^\ell\) on \(E_p\), identity on \(\mathbb Q(\zeta_p)\), and \(\rho_a\) on \(\mathbb Q(\zeta_D)\). The intersection is \(\mathbb Q(\zeta_{\ell^2})\), so Chebotarev gives \(q\equiv1\pmod p\), \(q\equiv a\pmod D\), with \(p\) an \(\ell\)-th but not an \(\ell^2\)-th power modulo \(q\). Choose \(q>p\).

2. For the larger prime \(r\), use
\[
A_p=\mathbb Q(\zeta_M,p^{1/M}),\qquad
B_q=\mathbb Q(\zeta_{\ell^2},q^{1/\ell^2}).
\]
Their intersection is \(\mathbb Q(\zeta_{\ell^2})\): \(B_q\) is totally ramified at \(q\), while \(A_p\) is unramified there. The same paired-unit calculation gives
\[
(A_pB_q)^{ab}=\mathbb Q(\zeta_M,\sqrt p).
\]
In \(C_1=\mathbb Q(\zeta_p,\zeta_q,\zeta_D)\), prescribe an element of order \(\ell\) on \(\mathbb Q(\zeta_p)\), one of order \(p\) on \(\mathbb Q(\zeta_q)\), and \(\rho_a\) on \(\mathbb Q(\zeta_D)\). Pair these with identity on \(A_p\) and \(t_q^\ell\) on \(B_q\). They agree on the abelian intersection because the order-\(\ell\) automorphism fixes \(\sqrt p\), and \(\rho_a\) fixes \(\zeta_M\). Chebotarev gives \(r>q\) such that
\[
\operatorname{ord}_p(r)=\ell,\quad
\operatorname{ord}_q(r)=p,\quad
p\text{ is an }M\text{-th power mod }r,\quad
q\text{ is an }\ell\text{-th but not }\ell^2\text{-th power mod }r,
\]
with \(r\equiv1\pmod M\) and \(v_\ell(r-1)=k\).

The resulting six-order pattern is
\[
\operatorname{ord}_p(q)=1,\quad \operatorname{ord}_p(r)=\ell,\quad
\operatorname{ord}_q(r)=p,
\]
\[
\ell\nmid\operatorname{ord}_r(p),\quad
v_\ell(\operatorname{ord}_q(p))=v_\ell(\operatorname{ord}_r(q))=k-1.
\]
Thus all six tree weights are divisible by \(\ell\), while \(w_4=\operatorname{ord}_p(q)\operatorname{ord}_p(r)=\ell\).

For the length-three group, use the same construction with **field-characteristic prime \(r\)** and **scalar prime \(q\)**, so \(f=\operatorname{ord}_q(r)=p\). Here \(V=\mathbb F_q^+\) is the unique \(q\)-subgroup, while \(W=\mathbb F_{r^p}^p\) is the elementary abelian \(r\)-group. The \(P\)-fixed space in \(W\) has dimension \(p\), whereas \(P\) fixes no nonzero vector of \(V\). Thus
\[
c_q=1,\quad c_r=L_{p^2}(r),\quad c_{pq}=0,\quad
c_{pr}=n_pL_p(r),\quad c_{qr}=c_{pqr}=0,
\]
with \(n_p=q\,r^{(p-1)p}\). The squarefree logarithm formula gives
\[
\lambda_{pqr}=n_p\bigl(2L_{p^2}(r)-L_p(r)\bigr)
=q\,r^{(p-1)p}\bigl(2L_{p^2}(r)-L_p(r)\bigr)\equiv1\pmod M.
\]
This is just a role swap in the group construction; the squarefree coefficient and the six tree weights are indexed by the unordered prime set. This ordered variant avoids any dependence on whether the source notation requires the primes to be increasing.

## Critical review points

1. Verify the two Kummer intersections and the fiber-product commutator calculation for \(K=A_pB_r\), especially the paired unit \(b\equiv2\pmod{\ell^2}\), \(b\equiv1\pmod s\).
2. Verify that the noncentral Frobenius conjugacy classes preserve “\(\ell\)-th but not \(\ell^2\)-th power” exactly as stated.
3. Check all cyclotomic restrictions, especially \(\rho_a\) being identity on \(\zeta_M\) and \(\zeta_{\ell^2}\), and the order-\(\ell\) element on \(\mathbb Q(\zeta_p)\) fixing \(\sqrt p\).
4. Independently reconstruct the group counts and confirm that the metabelian tree-weight theorem applies to this exact group.
5. Compare against original literature before claiming novelty.


## Small computational check

A separate search found an explicit \(\ell=3\), target-modulus-3 instance; see [the finite computational witness](ell3-explicit-cycle-agent108.md). It is recorded only as reproducible computational evidence, not as a proof of the general Chebotarev statement or a kernel-checked primality certificate.


The \(\ell=3\), target-modulus-3 search is reproducible with `sims/find-ell3-cycle.py`.


A finite check at \(M=36,\ell=3\) enumerates the fiber product (order \(3888\)) and confirms its commutator subgroup has order \(162\), exactly \(\langle(t_A^2,1),(1,t_B)\rangle\); reproduction script: `sims/verify-odd-fiber-product.py`. This is a sanity check of one finite instance, not a proof of the general calculation.
