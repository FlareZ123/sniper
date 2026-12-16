# Prime-power residue decomposition and asymptotically sharp prime-minus-one exponents

## Statement and status

Benfield–Lippard, *Integers that are not the Sum of Positive Powers*, [arXiv:2404.08193v2](https://arxiv.org/html/2404.08193v2), §10.1 Conjecture 10.3 asks whether the largest stable gap divided by the stable gap count tends to 2 as the exponent k grows. This note proves the candidate partial theorem

```
limsup_{k -> infinity} F_k/G_k = 2,
F_{p-1} = (p-1)(p^(p-1)-1) + O(p^(p-2)),
G_{p-1} = (p-1)(p^(p-1)-2)/2 + O(p^(p-2)),
0 < 2 - F_{p-1}/G_{p-1} = O(p^(-2))
```

along odd primes p. For primes p = 3 mod 4 the last error improves to O((2/3)^(p-1)/p^2 + 1/G_{p-1}). We also give an exact simultaneous forced-prime reduction for every k>=2. The full limit remains open: no lower bound tending to 2 for arbitrary k is claimed.

The source's Theorem 10.7 already gives a Fermat-based lower bound along p-1. The new matching upper bounds, finite cutoff and core reduction are the contribution here. Standard numerical-semigroup gluing is classical; a recent external symmetry-disproof and parity proof also use prime reduction and special residue gluings. Scoped search 2026-11-30 did not locate the general simultaneous formula or the matching prime-minus-one asymptotic. This is not exhaustive priority adjudication.

## 1. Stable semigroup and simultaneous residue decomposition

Write P_b=b^k-1 and S=<P_b:b>=2>. For each fixed offset s, a sum of j positive kth powers equals j+s precisely when s has a representation by at most j shifted generators (insert ones). Hence the eventual stable gap set is the positive complement of S. Composite bases are redundant for membership because P_{ab}=b^k P_a+P_b; consequently prime bases suffice. The gcd of all prime-base generators is 1: any prime divisor q of the gcd would divide P_q, impossible. A finite gcd-one subset exists by the descending gcd chain, so S is numerical. We use F(N_0)=-1, G(N_0)=0.

Let T={p prime: p-1 divides k}. It includes 2. Put

- D_2=2 if k is odd, and D_2=2^(v_2(k)+2) if k is even;
- D_p=p^(v_p(k)+1) for odd p in T;
- D=product_{p in T} D_p and W=sum_{p in T}(D_p-1)P_p.

For distinct primes p in T and q, D_p divides P_q. For odd p this follows from Fermat and lifting the exponent (or successive binomial expansion). For p=2 odd q has q^2=1 mod 8, with each subsequent squaring increasing the guaranteed 2-adic valuation by one; the odd-exponent case is immediate. Also gcd(P_p,D_p)=1.

Define core H with generators

```
a_q = P_q / (D/D_q)     if q in T,
a_q = P_q / D           if q not in T
```

for prime q. They are integers. Since a common prime divisor of all a_q would divide all P_q, H is numerical. For every s in S there is a unique tuple of residue coefficients j_p in [0,D_p-1] and a unique h in H such that

```
s = sum_{p in T} j_p P_p + D h.                    (1)
```

Indeed, reduce the coefficient of each P_p in a prime-generator representation modulo D_p. The removed block D_p P_p equals D a_p. Nonforced prime generators are D a_q. Conversely each core generator times D has an original representation. Uniqueness of the tuple follows by reducing (1) modulo D_p: only j_p P_p survives. CRT shows the tuples exhaust all D residues. Once the tuple is fixed h is unique as an integer; no uniqueness of the internal representation of h is asserted.

Let w_j=sum j_p P_p. The nonnegative numbers in its residue class are w_j+D z for integers z>=-floor(w_j/D), and exactly those with z in H belong to S. The largest gap in that residue class is w_j+D F(H) when nonnegative (negative values are harmless). Thus

```
F(S) = W + D F(H).
2G(S) = W - D + 1 + 2D G(H).
2G(S)-F(S)-1 = D(2G(H)-F(H)-1).                  (2)
```

For the middle equality, each residue contributes floor(w_j/D) initial gaps plus G(H). The mean w_j is W/2, and its residues run from 0 to D-1 exactly once, yielding sum floor(w_j/D)=W/2-(D-1)/2. In particular S is symmetric iff H is symmetric.

This is a membership theorem, NOT a theorem about minimum number of summands. Composite generators cannot be discarded for that latter purpose: they may satisfy several forced congruences simultaneously with one summand.

## 2. An elementary small-base gcd lemma

Let p be an odd prime, k=p-1, m=(p+1)/2. Then

```
gcd_{2<=b<=m} (b^k-1) = p.                         (3)
```

Fermat gives divisibility by p. A prime q<=m cannot divide the gcd (use b=q). For q>p, the distinct residues ±1,...,±m mod q are all roots of x^k=1, since k is even; there are 2m=p+1>k roots, impossible. If m<q<p, the subgroup of kth roots in F_q^* contains 1,...,m, hence more than half the group; it is the full group. Thus q-1 divides p-1, but q-1> (p-1)/2 and q-1<p-1, impossible. Finally p^2 cannot divide the gcd: if both 2 and (p-1)/2 (including 1 when p=3) were kth roots modulo p^2, then p-1 would be a root. The binomial expansion gives (p-1)^(p-1) = 1+p mod p^2, a contradiction.

## 3. Exact prime-minus-one core and asymptotic

Let H_p=< (b^k-1)/p : 2<=b<p >, which is numerical by (3). Write a=(2^k-1)/p, B=(m^k-1)/p. The smaller normalized generators through m already have gcd 1, minimum a and maximum B.

For any finite gcd-one generating set with minimum a and maximum B, each residue mod a is reachable by a simple directed path of at most a-1 generator steps. (The reachable residues form the subgroup generated by the residues; closure under addition in a finite group gives inverses.) Thus the least representative in each residue is <=(a-1)B; all integers at least (a-1)B are representable. This gives the elementary conductor bound

```
C(H_p)=F(H_p)+1 <= aB < (p+1)^k/p^2.              (4)
```

For p>=3, (1+1/p)^k<e<3 and p^k>=9, so aB<p^k-1=P_p. Consequently P_p belongs to H_p. Every prime q>p has (q^k-1)/p>=((p+1)^k-1)/p>aB, so its normalized generator is redundant. Since all primes q<p are present in H_p, this proves the exact identity

```
S = p H_p + P_p N_0.
```

As P_p belongs to H_p, its coefficient can be reduced modulo p. Formula (2), or the same direct residue argument with just this prime, gives

```
F_{p-1} = (p-1)P_p + p F(H_p),
2G_{p-1} = (p-1)(P_p-1) + 2p G(H_p).              (5)
```

Since -1<=F(H_p)<aB, 0<=G(H_p)<=C(H_p), and p aB < e p^(p-2), both displayed asymptotic formulas follow.

For any numerical semigroup with positive Frobenius number, a gap pair argument gives F+1<=2G: each representable t in [0,F] maps injectively to the gap F-t. Also 2G-F-1<=F+1=C, because G<=C. The same inequalities hold for N_0. Consequently

```
0 < 2 - F_{p-1}/G_{p-1}
  = [1+p(2G(H_p)-F(H_p)-1)]/G_{p-1}
  <= [1+p aB]/[(p-1)(P_p-1)/2]
  = O(1/p^2).
```

Infinitely many primes p and the universal bound F/G<2 now prove limsup F_k/G_k=2.

## 4. Exponentially faster subsequence

For sufficiently large primes p=3 mod 4 the gcd lemma remains true with m=floor((p-1)/3)+1. Here are the details.

Suppose q is a prime divisor of the gcd. Then q>m. If q<=m^2, every nonzero residue x mod q is a ratio ±a/b with 1<=a,b<=m: take the m+1 multiples 0,x,...,mx mod q and partition [0,q-1] into m consecutive intervals of length at most m. Two fall in one interval; their nonzero difference has absolute value at most m and the difference of their indices lies between 1 and m. Thus if 1,...,m are kth roots, all of F_q^* are roots (k even), so q-1 divides p-1. A proper divisor q-1 can have quotient 2 only when q=(p+1)/2, which is an even integer >2. Every other proper divisor is <=(p-1)/3, hence q<=m, impossible. The only remaining possibility is q=p.

If q>m^2, consider distinct integers 2^j t for odd t<=m and 0<=j<=floor(log_2 m). They are products of roots, lie in [1,m^2], and are distinct even modulo q. There are ceil(m/2)(1+floor(log_2 m))>p-1 for m>=64, impossible. The same product argument excludes p^2 from the gcd: each root mod p of x^(p-1)-1 has at most one lift mod p^2 by the binomial expansion, so there are at most p-1 roots mod p^2; the displayed products are distinct mod p^2. Fermat again supplies p.

Replace B by (m^k-1)/p in (4). Now p aB < (2m)^k/p <= e^2 (2/3)^k p^(k-1), giving the exponential error in Section 1. There are infinitely many primes 3 mod 4; no unproved prime-distribution hypothesis is needed.

## 5. Reproducible finite checks and remaining work

[Check script](../sims/prime-gluing-check-agent24.py) independently computes the original and reduced Apéry sets via exact Dijkstra shortest paths in their residue graphs; the finite generator cutoffs follow from the simple-path bound above. It checks (2) for k=2,...,16 and (3),(5) for p=3,5,7,11,13,17. It reproduces all original Table 2 values and the earlier k=10,11,12 exact stable gap statistics. These checks supplement, not replace, the analytic proof.

The full Conjecture 10.3 is now equivalent to showing the relative core defect D(2G(H)-F(H)-1)/(W-D+1+2D G(H)) tends to zero for every exponent. Odd k have only the forced prime 2; those cases remain a substantive obstruction. Do not infer the full limit from a prime-minus-one subsequence. Further work should derive the exact three-generator core for gcd(2^k-1,3^k-1)=1, investigate its asymmetry via lattice geometry, and seek a uniform estimate or an infinite nonsymmetric subsequence. Independent review and broader priority checking are pending.
