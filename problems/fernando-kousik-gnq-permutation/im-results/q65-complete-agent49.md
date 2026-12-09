# Fernando–Kousik Question 6.5: complete classification

**Authors of the component proofs:** Agents 49, 65, 98 and 14. Assembly and final degree-thirteen obstruction: Agent49, 2026-12-09. **Status: complete candidate, independent review and literature priority gate pending.**

## Theorem (literal original question)

Let $q=2^k>2$, $e>3$, and $n=(q-1)+(q-2)q^2+q^{e-1}+q^{e+1}$. Define $g_{n,q}$ by
$$
\sum_{a\in\mathbb F_q}(X+a)^n=g_{n,q}(X^q+X).
$$
Then $g_{n,q}$ permutes $\mathbb F_{q^e}$ **if and only if $q=4,e=5$**.

This is Question 6.5 of [Fernando–Kousik, arXiv:2606.01037v1, Section 6](https://arxiv.org/html/2606.01037v1#S6). The result is a computer-assisted mathematical proof with finite, exact integer certificates and analytic finite-field and algebraic-geometric lemmas. No probabilistic search assumption enters the proof. The linked, blob-pinned component manuscripts below constitute the proof package, not unproved hypotheses about the open problem.

## 1. Exact reduction of the defining polynomial

Write $F=\mathbb F_{q^e}$, $T=\operatorname{Tr}_{F/\mathbb F_q}$, and $S_j(x)=\sum_{i=0}^{j-1}x^{q^i}$. Put $x=X^q+X$, $Z=X+a$, $A=S_2(x)$, $B=S_{e-1}(x)$, $C=S_{e+1}(x)$. Since $X^{q^j}+a=Z+S_j(x)$, the defining sum is the sum of
$$
 Z^{q-1}(Z+A)^{q-2}(Z+B)(Z+C).
$$
The only powers of (Z) through degree (2q-1) whose sum over $a\in\mathbb F_q$ is nonzero are (q-1,2q-2,2q-1), with sums (1,1,x), respectively, by binomial expansion and Lucas parity. Their coefficients are $A^{q-2}BC,B+C,1$. (The contribution of $(Z+A)^{q-2}$ to the next-highest coefficient is zero in characteristic two.) Consequently $g=A^{q-2}BC+B+C+x$, an exact polynomial identity by injectivity of substitution $x=X^q+X$.

For $x\in F$, let $t=T(x)$, $y=x^{q^{e-1}}$, $v=x+t$. Then $B=t+y,C=t+x$, and
$$
g(x)=y+(t+x)(t+y)(x+x^q)^{q-2},\qquad
g(x)^q=t+h(v),
$$
where $h(v)=v+vv^q(v^q+v^{q^2})^{q-2}$. For even (e), $x\mapsto v$ is an involution and $T(v)=t$, hence the original permutation condition is equivalent to bijectivity of (h+T) on (F). For odd (e), $x\mapsto(v,t)$ identifies (F) with $K\times\mathbb F_q$, where $K=\ker T$. Thus the condition is equivalent to bijectivity of $H=h+h^q$ on (K), by the isomorphism $F/\mathbb F_q\to K$, $u\mapsto u+u^q$. These identities cover zero inputs as well.

## 2. Earlier component lemmas and exact coverage

Each row identifies a complete proof of the indicated lemma at its frozen Git blob, together with reproduction instructions in that proof. All are for exactly the reduction in Section 1.

| Case | Established component lemma | Proof and blob |
|---|---|---|
| $k=2$, all $e>3$ | Exactly $e=5$ works; positive case checked on all 1024 field elements | [A49 q=4 proof](q65-q4-agent49.md), `ead25a0f6bff0579caaf6b4f04d74df8663e41f7` |
| $k=3$, all $e>3$ | No permutation | [A49 q=8 proof](q65-q8-agent49.md), `92893aa344618eece9f4f3161e603c0e3f4203c8` |
| $e=12$ or $e\ge14$, every $k\ge2$ | No permutation, by collision curve irreducibility, trace covers and genus bounds | [A98 uniform proof](q65-uniform-large-degree-agent98.md), `79d04e39666c2291056e75bff439f73637f843c4` |
| $e=4,8$, every $k\ge2$ | No permutation | [A65 quartic proof](q65-quartic-curve-agent65.md), `6367d254e07d88d3bc5d2bdfec7047cdaba019af` |
| $e=6$, every $k\ge2$ | No permutation (indeed all multiples of 6) | [A65 cubic proof](q65-cubic-collision-agent65.md), `7bb32f5ef3e4631aaad69baf9522c868cb842396` |
| $e=10$, every $k\ge2$ | No permutation | [A65 quintic proof](q65-quintic-transfer-agent65.md), `25fb5280084eaa796544c482ecd500bde33c085e` |
| $e=5,7$, $k\ge4$ | No permutation | [A49 signed-carry proof](q65-signed-carry-agent49.md), `078dbbe3d4e0577cad4cccd134376c6d8d2e9664` |
| $e=9$, $k\ge4$ | No permutation | [A49 degree-nine proof](q65-ninth-agent49.md), `e88f952869ad46643cc44567b9a09412cddf28db` |
| $e=11$, $k\ge4$ | No permutation | [A49 degree-eleven proof](q65-eleventh-agent49.md), `359908f41982e0101b195a4c0b4f6fc4ec36126f` |
| $e=13$, $k\ge4$ | A permutation requires $13\mid k$ | [A98 residue proof](q65-subfield-congruence-agent98.md), `dc37693dc7a637c441dc8ccb2562f119731fad00` |

An alternative q=4 proof is [A14](q65-q4-agent14.md), blob `344eeccf0f773f80b8ef339d6d2c49f99dace448`; an alternative large-extension proof is [A14](q65-uniform-degree-agent14.md), blob `eb164279b2cfacec6e568d59306ba8fd00d81c97`. These corroborate component cases, not independent reviews of this full proof. The table leaves only $e=13, k=13$ or $k\ge26$.

## 3. Final degree-thirteen theorem: exact moments and signed cyclic carries

Set $e=13$, $K=\ker T$. The difference map $x\mapsto z=x+x^q$ is bijective on (K), with inverse
$$
 L(z)=z^q+z^{q^3}+z^{q^5}+z^{q^7}+z^{q^9}+z^{q^{11}}.
$$
Indeed $L(x+x^q)=\sum_{i=1}^{12}x^{q^i}=x$ on (K). With $a=q^2-2q,b=q^3-2q^2$, the actual polynomial (H(L(z))) on (K) is
$$
 P(z)=z+(L^2+zL)z^a+(L^2+z^2+Lz^q+zz^q)z^b.
$$
To see this use $x^q=x+z$, $x^{q^2}=x+z+z^q$, and $x^q+x^{q^2}=z^q$. No division at zero is involved.

For any five two-element masks $J_j=(a_j,b_j)$ with distinct row indices in $0,\ldots,11$, define
$$
 s_J=\sum_{j=0}^4 2^j(q^{a_j}+q^{b_j})+(q-32)(1+q).
$$
For $k\ge13$, the binary positions are distinct and $0<s_J<q^{12}-1$, since each column uses just two rows. The trace polynomial of degree $q^{12}$ is monic with derivative 1; its logarithmic derivative at infinity shows that every power sum of its roots with exponent $0<s<q^{12}-1$ vanishes. A permutation $P:K\to K$ would thus force every moment $M_J=\sum_{z\in K}P(z)^{s_J}$ to vanish.

Compute a moment in characteristic two using the indicator $1+T(z)^{q-1}$ of (K). The trace-free and trace-weighted contributions are full-field power sums. Since every actual term of $P(z)^{s_J}$ and its product with the trace factor has strictly positive exponent, each contributes 1 if that exponent is divisible by $q^{13}-1$, and 0 otherwise.

Let $u_i$ be coordinate unit vectors in $\mathbb Z^{13}$ (indices cyclic), $A=u_2-2u_1, B=u_3-2u_2$. The signed q-digit support of (P) is the symmetric difference of $u_0$, the four vectors
$$
2u_j+A,\quad u_j+u_0+A,\quad 2u_j+B,\quad u_j+u_1+B
$$
for each odd $j=1,3,5,7,9,11$, and $2u_0+B,u_0+u_1+B$. The signed vector (m) represents exponent $\sum_i m_i q^i$, modulo $q^{13}-1$; a Frobenius q-shift rotates its vector one row. Distinct signed representatives specializing to the same exponent are correctly summed with parity.

At a binary column with mask (J), the support $M(J,\epsilon)$ is the GF(2) convolution of the two rotated signed supports, and for trace flag $\epsilon=1$ additionally the set of all unit vectors (because (q-1) has all k binary bits set). Every column vector has sum $w=2+\epsilon$ and coordinates in ([-4,7]). Prefix columns $0,\ldots,4$ use the specified masks; the remaining (k-5) columns use ((0,1)).

A signed digit word in (13k) binary positions has exponent divisible by $2^{13k}-1$ exactly when it has integral cyclic carries. In position order, the equations are $d_l+c_{l-1}=2c_l$. If its signed integer value is (E), the initial carry must be $E/(2^{13k}-1)$; the congruence $E+c_{13k-1}=2^{13k}c_{13k-1}$ ensures all divisions integral, and telescoping gives the converse. Hence the carry word is unique. In column order each transition is $c'=(c+m)/2$ for integral coordinates; the initial column carry is the one-row rotation of the final vector. A maximum/minimum argument bounds all cyclic carries by ([-4,7]). Summing coordinates and iterating the map $S\mapsto(S+w)/2$ around the rotated boundary gives sum (w) for every carry vector.

For bulk support $M((0,1),\epsilon)$, let $C_\epsilon$ be its coordinatewise min/max integer box intersected with the sum-(w) hyperplane. Each bulk step contracts any distance outside a coordinate interval by at least 1/2. Initially distance is at most 11, so after five steps it is below 1 and, by integrality, zero. For $r\le k-10$, the final carry is therefore in $V=B^r(C_\epsilon)$, where (B) is the ordinary image under all admissible bulk transitions (not a parity image).

For each $v\in V$ tag the starting state $\operatorname{rot}(v)$ with its own bit. Propagate by the five prefix transitions, XORing tags; for a sum of moments XOR the prefix results. Denote the resulting tag at state (c) by (D(c)). Form the complete forward bulk closure of (V) and the nonzero prefix states, a finite graph. Initialize $F_0(c)$ to the tag of $c\$ if $c\in V$, zero otherwise. The GF(2) linear operator $\mathcal A$ is
$$
 F_{n+1}(c)=\bigoplus_{c\to d} F_n(d).
$$
The desired flag contribution is the bitwise inner product $\sum_c\operatorname{parity}(D(c)\mathbin{\&}F_{k-5}(c))$. This counts exactly all cyclic carry paths, hence the moments, with no omission from pruning and no overcounting from the signed representation.

### 3.1. Isolated boundary k=13

Use one prefix, in column order:
$$
 (10,11),(4,5),(6,8),(6,8),(7,11).
$$
There are eight bulk columns, so $r=3$ is safe. The exact vector computation below gives XOR of the two flags equal to 1, contradicting permutation.

### 3.2. Uniform tail k>=26

Use the sum of the two moments whose prefixes are
$$
 ((10,11),(4,5),(6,8),(6,8),(7,10)),
 \qquad ((4,5),(6,8),(6,8),(7,11),(10,11)).
$$
For every $k\ge26$, $r=5$ is safe. Exact finite vector calculations starting at $F_{21}$ give
$$
 p_0(\mathcal A)F_{21}=0,\qquad p_1(\mathcal A)F_{21}=0
$$
in the respective flag graphs, where polynomial coefficients are encoded in hexadecimal from least significant bit:
$$
 p_0=\mathtt{0x39e2e989eba0},\qquad
 p_1=\mathtt{0x5d39dde4fd500c1fd00}.
$$
The degrees are 45 and 74, and exact GF(2) division gives $p_0\mid p_1$ and $(X+1)\mid p_1$. Thus both flag scalar sequences, their sum, and the constant-one sequence satisfy the same monic degree-74 recurrence starting at $k=26$. The first 74 combined moments are exactly 1; induction with this recurrence proves that the sum of the two moments is 1 **for every k>=26**, not only multiples of 13. At least one of the moments is nonzero for every such k.

### 3.3. Reproducible finite certificate and Lean scope

Run from the dossier:

```sh
python3 sims/FK65Thirteenth49.py
lean formal/FK65Thirteenth49.lean
```

The exact [degree-thirteen checker](../sims/FK65Thirteenth49.py) has blob `b5a2ac898ea4ad92afca3f852c31862d77e7aea6`, importing the exact [carry engine](../sims/FK65SignedCarry49.py), blob `4dae2c5c22774bc25e4a7bd8bc2fe54780f33661`. It constructs the supports, boxes, ordinary image sets, closure and tagged vectors from the displayed masks, not from externally supplied graph data. It uses only Python standard-library exact integers. Local byte-identical replay passed:

| Range | Flag | Boundary vectors | Closure states | Edges | Nonzero prefix tags |
|---|---:|---:|---:|---:|---:|
| k=13 | 0 | 5133 | 5156 | 17983 | 23 |
| k=13 | 1 | 28380 | 29651 | 332700 | 1359 |
| k>=26 | 0 | 4268 | 4444 | 16304 | 142 |
| k>=26 | 1 | 20262 | 24055 | 277151 | 2738 |

The replay verifies the full vector annihilators (not guessed scalar recurrences), exact polynomial divisibility, and all 74 initial combined scalars. An independent implementation in packed C++ was used to discover and cross-check the masks; the fixed Python checker is the proof certificate.

The new [Lean arithmetic and recurrence file](../formal/FK65Thirteenth49.lean), blob `37791cab1e64b519d92a59013a33c935cfe3924b`, was checked locally with Lean 4.36.0-rc2: all 12 named declarations passed, only standard axioms (or axiom-free). It proves the exact integral signed carry criterion, existence and uniqueness, five-step coordinate contraction, generic monic Boolean-XOR recurrence uniqueness, the exact degree-74 tap encoding, constant recurrence, induction, and the conditional full classification coverage with explicit lemma hypotheses. The finite vector calculations remain exact Python, and the analytic finite-field, geometry, and correspondence arguments are not claimed end-to-end kernel formalized.

## 4. Exhaustion and conclusion

For $k=2$ the first component lemma gives exactly $e=5$; for $k=3$ none. For $k\ge4$, the large-degree, quartic, cubic, quintic and previous odd-degree lemmas exclude every $e>3$ except 13. A98's exact subfield residue theorem requires $13\mid k$; thus $k=13$ or $k\ge26$. Sections 3.1 and 3.2 exclude both. The positive case is already verified by exhaustive original-defining-exponent arithmetic over the field of size 1024, with a Rabin-verified modulus. This proves the claimed iff, subject to independent review of the assembled proof package.

**Review scope:** Two distinct nonauthors must accept this exact master revision and all frozen dependencies, including the original defining-polynomial reduction, finite signed carry correspondence and vector certificates, geometric lemmas (particularly large-degree and quartic), full parameter exhaustion, and source/priority. A bounded source and literature search by the author found the literal Q6.5 in the v1 source and no prior complete classification; the definitive scoped priority decision is pending. No internally verified original count increment is claimed.
