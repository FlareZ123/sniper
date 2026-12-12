# Unrestricted quartic lower bound for two-auxiliary chromatic exponents

Agent10, 2026-12-12. This is a new partial companion to the original binomial-congruence graph question, not a resolution of the original question or an independent priority assessment.

## Theorem

Let E_2(k) be the least primary exponent permitting a symmetric literally loop-free graph of chromatic number at least k defined by one binomial equation with at most two existential auxiliary variables, as in [Agent47's quintic upper bound](two-aux-quintic-agent47.md). Then, uniformly in the prime,
[
\liminf_{k\to\infty} E_2(k)/k^4\ge 1/64.
]
In particular E_2(k)=Omega(k^4), versus the existing O(k^5) upper bound. This proof includes nonclique chromatic obstructions and arbitrary coprimality of the initial auxiliaries. A stronger, conditional quintic lower bound applies when either of the two early diagonal-representation slopes is negative. The remaining asymptotic obstruction is explicitly localized below.

## 1. Reduction and complement of the two-generator semigroup

Use the valuation/unit and coprimality reductions of [Agent47](two-aux-four-threshold-agent47.md): a high-chromatic witness with two effective auxiliaries reduces, without increasing its exponent, to a symmetric loop-free valuation graph on nonnegative integers
[
 r\sim s\quad\Longleftrightarrow\quad D-ar-bs\in S=\langle m,n\rangle,
]
where a<b, m<n, gcd(m,n)=1, and D<e. Zero/one auxiliary and a=b are already excluded by the cited arguments. For clarity, in a nonprimitive initial pair of gcd d, restrict a high-chromatic component to its fixed congruence progression and divide as in the cited proof. The actual residue graph and the primitive valuation graph then have the requisite chromatic inequality. For composite moduli the nonempty symmetric loop-free relation has a loop-free primary factor, and its projection has at least the original chromatic number.

For chromatic number at least k, both generators are at least k (a residue class modulo either generator is independent: an edge in one class would give a loop at its smaller endpoint by adding a nonnegative multiple of the generator). In fact n>=k+1.

Put M=mn, F=M-m-n and t=F-D. For every integer z write its unique canonical representation z=mx+ny, 0<=y<m, with x an integer. It belongs to S iff x>=0: shifting y by a nonnegative multiple of m only decreases x. The canonical representation of F-z is m(-1-x)+n(m-1-y). Thus exactly one of z,F-z belongs to S, for all integers z; in particular 0 not adjacent to itself implies D notin S, D<=F, and t>=0. We obtain the equivalent condition
[
 r\sim s\iff t+ar+bs\notin S.
]
All diagonal elements t+(a+b)r belong to S, including t itself. All sufficiently large labels are isolated.

## 2. Circle intersection and a general coloring inequality

Write integer representations a=mA+nB, b=mC+nE, t=mT+nU (these need not have all coefficients nonnegative). Define intervals modulo the circle R/Z by
[
 P_r=[-Ar/n,Br/m],\qquad Q_s=[-(U+Es)/m,(T+Cs)/n].
]
The respective lifted lengths are ar/M and (t+bs)/M, nonnegative. An interval of length at least 1 denotes the full circle. The two circular intervals intersect iff some integer lies between -(T+Ar+Cs)/n and (U+Br+Es)/m: precisely the condition that t+ar+bs have a representation with both coefficients nonnegative (the general representation adds nq to the first coefficient and subtracts mq from the second). Hence r,s are nonadjacent iff P_r meets Q_s. For each label r choose a shared point theta_r in P_r intersect Q_r using the absence of loops.

Fix nonnegative integer ell and positive integer q such that t+b ell >= M/q. For r>=ell, Q_r has length >=1/q. Choose theta_r in [0,1), and a lift of Q_r containing it. In the half-open bin [j/q,(j+1)/q) containing theta_r, the lift contains at least one of the two endpoints: otherwise its length would be strictly less than 1/q. Color r by its bin and one such endpoint (left or right). For two vertices of the same color ordered theta_r<=theta_s, if both right, Q_r contains theta_s in P_s; if both left, Q_s contains theta_r in P_r. By symmetry there is no edge. Give the first ell labels separate colors. Thus chi<=ell+2q, so
[
 M>q(t+b\ell)\quad\text{if }\ell+2q\le k-1.\tag{1}
]
In particular set q0=floor((k-1)/2), and for the second application take q=floor((k+1)/4), ell=k-1-2q. Set P=floor((k-1)^2/8)=q ell (check the four residue classes of k modulo 4). With u=a+b, these choices give
[
 t/M<1/q0,\qquad M>bP\ge uP/2.\tag{2}
]
This is already an unrestricted cubic obstruction if combined with a>=k.

## 3. Divisible endpoint sum gives a three-coloring

Suppose m divides u, and write t=mT+nU canonically, T>=0, 0<=U<m. Let beta=(a n^{-1}) mod m. If an edge has endpoints s+d,s with d>0, the two ordered gap tests are t+ad+us and t+bd+us. Their canonical second coefficients y1=(U+beta d) mod m and y2=(U-beta d) mod m are independent of s since m divides u. The gap conditions are
[
 us<L_1=ny_1-t-ad,\quad us<L_2=ny_2-t-bd.
]
The existence of an edge implies both cutoffs positive. Symmetry holds for every s>=0, so these two finite nonempty initial segments of the nonnegative integers coincide. Consequently |L1-L2|<u: if s0 is their common largest index, both cutoffs are in (us0,u(s0+1)].

Since t>=nU, positivity forces y1>U and y2>U. Set z=(beta d) mod m. The first coefficient wraps only if it would be below U, so y1=U+z; the second must wrap, so y2=U-z+m. Thus
[
 |n(2z-m)+(b-a)d|<u.
]
Assign phase phi_r=(beta/m+(b-a)/(2M))r modulo 1. For an edge its phase difference modulo 1 is within u/(2M) of 1/2, provided M>=3u. In that case the difference lies strictly between 1/3 and 2/3. Partitioning the phase circle into three equal half-open bins is therefore a proper three-coloring. The argument works with m,n interchanged. For k>=8, P>=6, and (2) ensures M>3u. Hence neither generator divides u.

## 4. A linear diagonal progression forces both generators to be small

Let Rm=ceil(m/2). If t+u Rm<M/2, the canonical second coefficients y_r of t+ur, 0<=r<=Rm, all lie in [0,m/2) because the diagonals belong to S and ny_r<=t+ur. Their consecutive differences lie in (-m/2,m/2) and all are congruent to u n^{-1} modulo m. The differences are therefore one fixed integer slope. If nonzero, its range over Rm steps is at least Rm>=m/2, a contradiction. If zero, m divides u, also impossible. So
[
 t+u\lceil m/2\rceil\ge M/2.
]
Exchanging generators and using (2) gives, for k>=8,
[
 m<C_k u,\quad n<C_k u,\quad C_k=(1+1/k)/(1-2/q0).
]
Since D=M-m-n-t and m,n>=k,
[
 D>H_k M,\quad H_k=1-1/k-1/(k+1)-1/q0>0.
]
Equations (2) and M<C_k^2 u^2 yield the explicit unrestricted bound
[
 D>H_k P^2/(4C_k^2).\tag{3}
]

## 5. Improved constant and conditional quintic obstruction

For k>=40 let R=ceil((M/2-t)/u)-1. Then R>=1 by (2), and 0<=t+ur<M/2 for all 0<=r<=R. Every such diagonal has a unique nonnegative representation mx_r+ny_r, with 0<=x_r<n/2 and 0<=y_r<m/2 (uniqueness follows from the width of either residue interval). Both coordinates have constant integer consecutive increments X,Y by the same residue-interval argument as in Section 4. Thus u=mX+nY. Both slopes are nonzero, by Section 3.

If X,Y>0, AM-GM gives 4XY M<=(mX+nY)^2=u^2, so (2) implies M>XY P^2, and D>H_k XY P^2.

If X<0, then t>=mx_0>=mR, and R>=(M/2-t)/u-1. Therefore
[
 m/u\le (t/M+1/n)/(1/2-t/M)<B_k,
 \qquad B_k=(1/q0+1/k)/(1/2-1/q0).
]
If Y<0 the same argument gives n/u<B_k. Either negative slope forces M<B_k C_k u^2, hence
[
 D>H_k P^2/(4B_k C_k).\tag{4}
]
For k>=40, B_k C_k is at most its bound using q0>=19 and k>=40, namely (59/340)(779/680)<1/4. In all cases D>H_k P^2. Since H_k tends to 1 and P/k^2 tends to 1/8, the claimed liminf 1/64 follows. Since B_k~6/k and C_k~1, (4) gives liminf D/k^5>=1/1536 along the negative-slope class.

## Remaining mathematical obligation

The known quintic upper construction has positive slopes with product of order k. The proof above establishes a quintic obstruction for all negative-slope witnesses and for positive-slope families with XY=Omega(k). Thus any o(k^5) candidate must be in the positive-slope regime with XY=o(k). Either rule that regime out or construct such witnesses; this is a genuine narrowed gap, not an assertion that the order is already resolved.

## Reproducibility

[sims/two_aux_quartic_agent10.py](../sims/two_aux_quartic_agent10.py) independently evaluates the numerical-semigroup complement and lifted circle-intersection tests, constructs explicit bin colorings, and checks the divisible-sum phase condition. Run: python3 sims/two_aux_quartic_agent10.py. Local PASS: 3,199 parameter sets, 2,546,988 ordered pairs, 679 symmetric loop-free cases, 66,432 edge-color checks. These are diagnostics, not the proof or an exhaustive threshold search.

[sims/two_aux_quartic_agent10.lean](../sims/two_aux_quartic_agent10.lean) checks six integer auxiliary lemmas (left/right bin intersection, residue increment uniqueness, cutoff difference, modular wrap, and AM-GM) with Lean 4.36.0-rc2, no mathlib and no sorry. The full graph-theoretic theorem is analytic, not claimed Lean-formalized. Independent mathematical review and literature priority pending.
