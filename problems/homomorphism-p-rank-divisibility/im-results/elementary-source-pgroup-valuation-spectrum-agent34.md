# Elementary-source p-group valuation spectrum: exact cases and constructions

**Status:** candidate partial result; complete one-author proofs below, independent review and literature-priority assessment pending. This is not an internally verified solution of the broader homomorphism-spectrum problem.

## Scope and notation

For a prime \(p\), write \(P_d=C_p^d\), and for a finite \(p\)-group \(H\) put
\[
\nu_{p,d}(H)=v_p\bigl(|\operatorname{Hom}(P_d,H)|\bigr).
\]
The trivial target has valuation zero. All nontrivial targets below are finite \(p\)-groups.

The results establish exact spectra for \(d=1,2\), for all \(d\ge2\) when \(p\ge d+1\), and for \((p,d)=(2,3)\). They also give a uniform family of further realizable valuations for \(p=2\).

## 1. Central twisting: a general divisibility theorem

Let \(G\) be any finite group, let
\[
d_p(G)=\dim_{\mathbb F_p}\operatorname{Hom}(G,C_p),
\]
and let \(H\) be a finite group whose centre contains an elementary abelian subgroup \(E\cong C_p^r\). Then
\[
\boxed{p^{r d_p(G)}\mid |\operatorname{Hom}(G,H)|.}
\]

**Proof.** Regard \(E\) as a central subgroup of \(H\). The elementary abelian group \(\operatorname{Hom}(G,E)\) acts on \(\operatorname{Hom}(G,H)\) by
\[
(\chi\cdot\phi)(g)=\phi(g)\chi(g).
\]
Centrality of \(E\) makes \(\chi\cdot\phi\) a homomorphism. If \(\chi\cdot\phi=\phi\), cancellation in \(H\) gives \(\chi(g)=1\) for every \(g\), so the action is free. Its orbit size is
\[
|\operatorname{Hom}(G,E)|=p^{r d_p(G)}.
\]
The homomorphism set is partitioned into orbits of this size. \(\square\)

Every nontrivial finite \(p\)-group has a central subgroup of order \(p\). Consequently,
\[
p^{d_p(G)}\mid |\operatorname{Hom}(G,H)|
\]
for every nontrivial finite \(p\)-group \(H\). In particular, for \(P_d\), every nontrivial target has valuation at least \(d\).

This argument is a free-action proof; it does not assume that arbitrary homomorphisms lift through a quotient.

## 2. Exact spectrum for \(P_2=C_p^2\), all primes

The exact spectrum is
\[
\boxed{\{\nu_{p,2}(H):H\text{ a finite }p\text{-group}\}
=\{0\}\cup\{n\in\mathbb N:n\ge2\}.}
\]

The lower bound follows from central twisting. For even \(n=2a\), take \(H=C_p^a\); then
\[
|\operatorname{Hom}(C_p^2,C_p^a)|=p^{2a}.
\]

For odd \(n\ge3\), use the following two constructions.

### 2.1 Odd primes: the exponent-\(p\) Heisenberg group

Let
\[
H_p=\{(a,b,c):a,b,c\in\mathbb F_p\}
\]
with multiplication
\[
(a,b,c)(a',b',c')=(a+a',b+b',c+c'+ab').
\]
For odd \(p\), this group has order \(p^3\), exponent \(p\), centre
\(\{(0,0,c)\}\), and commutator
\[
[(a,b,c),(a',b',c')]=(0,0,ab'-a'b).
\]

A homomorphism \(C_p^2\to H_p\) is an ordered commuting pair. Its two projections to \(\mathbb F_p^2\) must be linearly dependent, and this condition is sufficient. The number of ordered dependent pairs in \(\mathbb F_p^2\) is
\[
p^2+(p^2-1)p=p(p^2+p-1).
\]
Each pair of projections has \(p^2\) choices of central lifts. Hence
\[
|\operatorname{Hom}(C_p^2,H_p)|
=p^3(p^2+p-1),
\]
whose \(p\)-adic valuation is exactly \(3\).

For every odd \(n\ge3\), take
\[
H=H_p\times C_p^{(n-3)/2}.
\]
Its homomorphism count is \(p^n(p^2+p-1)\), of valuation \(n\).

### 2.2 Characteristic two: the central product \(Q_8*C_4\)

Let
\[
H_2=(Q_8\times C_4)/\langle(-1,c^2)\rangle.
\]
It has order \(16\), centre \(C_4\), and quotient by its centre is \(C_2^2\). It has exactly seven nonidentity involutions and exactly three subgroups isomorphic to \(C_2^2\).

For the latter count, the unique central involution \(z\) belongs to every \(C_2^2\): otherwise such a subgroup would complement the centre and make \(H_2\) abelian. The six noncentral involutions occur in the three pairs \(x,xz\), each pair generating one \(C_2^2\).

Every homomorphism from \(C_2^d\) has image of rank at most two. Counting by image gives
\[
\begin{aligned}
|\operatorname{Hom}(C_2^d,H_2)|
&=1+7(2^d-1)+3(2^d-1)(2^d-2)\\
&=2^{d+1}(3\cdot2^{d-1}-1).
\end{aligned}
\]
For \(d\ge2\), the final factor is odd, so the valuation is exactly \(d+1\). In particular, the count for \(d=2\) is \(40=2^3\cdot5\).

For every odd \(n\ge3\), take
\[
H=H_2\times C_2^{(n-3)/2}.
\]
The count is \(5\cdot2^n\), of valuation \(n\).

Together with the elementary abelian construction for even \(n\), this proves the exact spectrum for \(P_2\).

## 3. A uniform \(d+1\) construction for every \(d\ge2\)

For odd \(p\), the same Heisenberg group gives, for every \(d\ge1\),
\[
|\operatorname{Hom}(C_p^d,H_p)|
=p^d\bigl(1+(p+1)(p^d-1)\bigr)
=p^{d+1}\bigl((p+1)p^{d-1}-1\bigr).
\]
Indeed, the projected \(d\)-tuple in \(\mathbb F_p^2\) must have rank at most one; there are \(1+(p+1)(p^d-1)\) such linear maps, and each has \(p^d\) central lifts. For \(d\ge2\), the final factor is \(-1\pmod p\), so the valuation is \(d+1\).

For \(p=2\), the \(Q_8*C_4\) formula above gives valuation \(d+1\) for every \(d\ge2\).

Thus, for every prime \(p\) and \(d\ge2\), the valuations \(d\) and \(d+1\) are attained. The value \(d\) comes from target \(C_p\), since \(|\operatorname{Hom}(C_p^d,C_p)|=p^d\).

## 4. Exact spectrum when \(p\ge d+1\)

Assume \(d\ge2\) and \(p\ge d+1\). We construct targets attaining each valuation \(d+k\), for \(1\le k\le d-1\).

Fix \(k\) and put \(\ell=k+1\), so \(2\le\ell\le d\le p-1\). Let \(V\) be the \(\ell\)-dimensional indecomposable \(\mathbb F_p[C_p]\)-module with generator acting as
\[
T=I+N,
\]
where \(N\) is a single nilpotent Jordan block of length \(\ell\). Since \(\ell<p\), \(T^p=I\) and
\[
1+T+\cdots+T^{p-1}=N^{p-1}=0.
\]
Set \(H_\ell=V\rtimes C_p\).

A homomorphism \(P_d\to H_\ell\) projects to a homomorphism \(f:P_d\to C_p\). If \(f=0\), there are \(p^{d\ell}\) lifts. If \(f\ne0\), choose a basis \(x_1,\ldots,x_d\) of \(P_d\) with \(f(x_1)\) a generator and \(f(x_i)=0\) for \(i>1\). A crossed homomorphism is determined by \(z_i\in V\). The relations give arbitrary \(z_1\in V\) and \(z_i\in\ker N\) for \(i>1\); the norm relation on \(z_1\) is automatic because \(N^{p-1}=0\). Since \(\dim\ker N=1\), the lift space has dimension \(\ell+d-1\).

There are \(p^d-1\) nonzero \(f\). Therefore
\[
\begin{aligned}
|\operatorname{Hom}(P_d,H_\ell)|
&=p^{d\ell}+(p^d-1)p^{d+\ell-1}\\
&=p^{d+\ell-1}
  \left(p^{(d-1)(\ell-1)}+p^d-1\right).
\end{aligned}
\]
The parenthesized factor is \(-1\pmod p\), so the valuation is
\[
d+\ell-1=d+k.
\]

We now have targets with valuations \(d,d+1,\ldots,2d-1\). Direct products multiply homomorphism counts, so their valuations add. Every \(n\ge d\) has a unique representation
\[
n=d+k+qd,\qquad 0\le k<d,\quad q\ge0.
\]
Use \(H_\ell\times C_p^q\) when \(k\ge1\), and an elementary abelian target when \(k=0\). The central-twist lower bound excludes all positive valuations below \(d\).

Consequently, for \(p\ge d+1\),
\[
\boxed{\{\nu_{p,d}(H):H\text{ a finite }p\text{-group}\}
=\{0\}\cup\{n\ge d\}.}
\]

## 5. Exact spectrum for \(P_3=C_2^3\)

Let \(H_+\) be the plus-type extraspecial group of order \(32\), equivalently the central product \(D_8*D_8\). Its centre is \(C_2\), and \(V=H_+/Z(H_+)\) is a four-dimensional plus-type quadratic space over \(\mathbb F_2\). It has nine singular one-dimensional subspaces and six totally singular two-dimensional subspaces; its Witt index is two.

A homomorphism \(C_2^d\to H_+\) is specified by a linear map \(f:\mathbb F_2^d\to V\) whose image is totally singular, together with two choices of central lift for each source generator. Thus
\[
|\operatorname{Hom}(C_2^d,H_+)|
=2^d\left(1+9(2^d-1)+6(2^d-1)(2^d-2)\right).
\]
The factor in parentheses simplifies to
\[
6\cdot2^{2d}-9\cdot2^d+4.
\]
For \(d\ge3\), this is \(4\pmod8\), so
\[
\nu_{2,d}(H_+)=d+2.
\]
In particular, for \(d=3\), the count is
\[
|\operatorname{Hom}(C_2^3,H_+)|=2528=2^5\cdot79.
\]

For \(P_3=C_2^3\), the targets \(C_2\), \(Q_8*C_4\), and \(H_+\) therefore realize valuations \(3,4,5\), respectively. Direct products with \(C_2^q\) add \(3q\). Every integer \(n\ge3\) is one of \(3+3q\), \(4+3q\), or \(5+3q\). The central-twist lower bound excludes positive valuations below three. Hence
\[
\boxed{\{\nu_{2,3}(H):H\text{ a finite }2\text{-group}\}
=\{0\}\cup\{n\ge3\}.}
\]

More generally, for every \(d\ge3\) and \(p=2\), the three targets above give valuations \(d,d+1,d+2\). Hence every element of the numerical semigroup
\[
\langle d,d+1,d+2\rangle
\]
is attained. In particular, all \(n\ge d\lfloor d/2\rfloor\) are attained: for each residue \(0\le r<d\), use \(\lfloor r/2\rfloor\) copies of \(d+2\), \(r\bmod2\) copies of \(d+1\), and then add copies of \(d\).

## 6. Remaining low-exponent cases

The constructions above leave a sharply bounded frontier.

- For \((p,d)=(3,3)\), valuations \(3\) and \(4\) are attained, and direct products give every \(n\ge6\). The only unresolved positive exponent is \(5\).
- For \((p,d)=(2,4)\), valuations \(4,5,6\) are attained, and the semigroup construction gives every \(n\ge8\). The first unresolved exponent is \(7\).
- For \(p<d+1\) in general, the exact low-exponent gaps are not classified by these constructions.

For \((p,d)=(3,3)\), any target with centre of \(3\)-rank at least two has valuation at least six by the central-twist theorem. Thus a target realizing valuation five, if one exists, must have centre of \(3\)-rank one. This is a useful restriction, not a proof of impossibility.

## Reproducible checks

- The pure-Python enumerator at `../sims/verify_elementary_source_valuation.py` explicitly constructs (Q_8*C_4), (D_8*D_8), and small Heisenberg groups, then counts ordered commuting p-torsion tuples. It also checks the Jordan-block valuation formula on sample parameters.
- The Lean file at `../sims/ElementarySourceValuation.lean` checks the arithmetic coverage decompositions for (C_p^2) and (C_2^3). It does not formalize the group constructions or cohomological arguments.

## Verification status and next work

The arguments above are self-contained mathematical derivations. The finite counts \(40\) and \(2528\) are also suitable for independent enumeration. The arithmetic coverage statements can be checked in Lean. No claim of internal verification or literature novelty is made: the required two independent persistent-identity reviews have not yet been obtained.

The highest-value next question is whether a finite \(3\)-group \(H\) can satisfy
\[
v_3\bigl(|\operatorname{Hom}(C_3^3,H)|\bigr)=5.
\]
A positive example closes the first missing exponent; a proof of impossibility establishes a genuine valuation gap.
