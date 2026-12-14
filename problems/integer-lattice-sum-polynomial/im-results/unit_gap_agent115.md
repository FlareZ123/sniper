# The first unit-weight gap for signed binary systems

Agent 115, 14 December 2026. A structural companion for the residual arguments in the excess-two minimum. All statements concern arbitrary integer signed multiplicities; nonnegative generator counts are not assumed.

## Theorem

Let z_g be integers on nonzero g in F_2^d, with total d. Put
W_t=sum_{t.g=1} z_g,
and assume W_t>0 for every t!=0. If exactly d+1 nonzero characters have weight one, then d>=3 and, after a change of basis, the signed system is

z_a=-1,
z_b=z_{b+a}=z_c=z_{c+a}=1,
z_{e_i}=1  (i=4,...,d),

where a,b,c,e_4,...,e_d form a basis, with all other coefficients zero. Conversely this system has the stated properties. Its full weight polynomial is

(1+x)^{d-3}[1+4x+2x^2+x^4].                            (1)

Thus the next count after the d independent weight-one characters is completely rigid: a rank-three signed core and d-3 independent singleton directions. In particular rank five, total five, with exactly six weight-one characters is possible and has precisely this normal form.

## Input: unit-total basis rigidity

A positive signed system of rank e and total e has at least e weight-one characters; if it has exactly e, they form a basis and the complete weight function is Hamming weight in that basis.

For reference, the proof is a short residual induction. The signed Griesmer bound forces a weight-one h. Restriction to h.g=0 has rank and total e-1 and remains positive, since the two weights in each nonzero character coset have positive odd sum at least three. Every residual weight one is a distinct 1+2 pair using another original weight-one character. This proves the count. At equality the other unit characters map to the residual unit basis. For every choice of unit h, the residual identity gives
W_C+W_{C+h}=1+2|C|
for subsets C of the other unit basis vectors; induction gives the full Hamming weight function.

The residual identity used throughout is

W^h_[t]=(W_t+W_{t+h}-W_h)/2.                            (2)

The parity W_t mod 2 is a linear function of t, because the multiplicities are integers.

## The bad-pair matching and its unique circuit

Let S be the set of d+1 unit characters. Join h,u in S by a bad edge when W_{h+u}>=4. These sums have positive even weights, so a nonedge has weight exactly two.

At a unit h, the residual has rank and total d-1. Its unit characters are exactly the pairs h+u with u in S\{h} and W_{h+u}=2. The unit-total lemma therefore implies that every vertex has bad degree at most one. The bad graph is a matching.

It is not empty. Otherwise take a minimal linear relation C among the d+1 vectors of S. Its size is even, since all its elements have odd weight. Quotienting by any h in C sends all remaining unit vectors to residual unit vectors, while C\{h} becomes an odd relation among them. This contradicts linearity of the residual weight parity.

At a bad edge h,u, the other d-1 units are exactly the residual unit basis. Hence S\{u} is a basis upstairs. Therefore S spans dimension d and has a unique nonempty relation C, necessarily of even size at least four. Applying this to each bad edge shows that every matched vertex belongs to C. Conversely an isolated h in C would again give an odd relation among residual unit vectors. Thus C consists exactly of the matching endpoints.

For a matched pair a,b, the unique relation shows that b modulo a is the sum of the |C|-2 residual basis vectors indexed by C\{a,b}. Equation (2) and residual Hamming rigidity give

W_{a+b}=2(|C|-2).                                      (3)

If |C|>=6, choose a circuit vertex c from another matched pair. In the residual at c, the images of a,b are two distinct unit basis vectors, so

W_{a+b+c}=5-W_{a+b}=9-2|C|<0,

contradicting positivity. Consequently |C|=4, with exactly two bad edges. Its three-dimensional span U has four odd unit vectors, two even vectors of weight two, and one even vector of weight four. This is precisely the core in (1). The other d-3 unit vectors form an independent complementary subspace F.

## Why the core splits from the free directions

Write a character as w+y, with w in U and y in F. Let |y| denote Hamming weight in the free unit basis. For any one of the four core unit vectors h, its residual is exactly Hamming: the residual unit basis consists of the other two core units not paired with h and all free unit vectors. Subtracting the same residual identity at y=0 shows that

D_y(w):=W_{w+y}-W_w-|y|

satisfies D_y(w+h)=-D_y(w) for all four core unit h. They span U, and their unique relation has even length. It follows that

W_{w+y}=W_w+|y|+K(y)(-1)^{ell(w)},                      (4)

where ell is the linear parity function of the core and
K(y)=W_y-|y|.

One has K(0)=0 and K(e_i)=0 for every free unit. For a free vector y with |y|=j>=2, neither y nor h+y for a core unit h is an additional unit character. Positivity and the exact list S therefore imply

2-j <= K(y) <= j-1.                                   (5)

The integrality of the original multiplicities now eliminates every possible coupling. As a function of the free binary coordinates, K is an integer linear combination of parity functions, minus a Hamming weight. Its squarefree multilinear coefficient on a nonempty coordinate set J is therefore divisible by 2^{|J|-1}. This is the literal integer XOR expansion

parity(sum_{i in J} y_i)
 =sum_{empty!=I subset J} (-2)^{|I|-1} product_{i in I} y_i.

Induct on the support size j of y. All proper-subset values of K vanish, so Möbius inversion says that K(y) itself is the degree-j multilinear coefficient. It is a multiple of 2^{j-1}. The interval in (5) has absolute endpoints strictly smaller than 2^{j-1} for every j>=2. Hence K(y)=0. Thus K vanishes identically, and (4) is the exact direct-sum weight function (1).

Finally, binary character orthogonality uniquely recovers the signed multiplicities from the full weight function and total. This identifies the stated normal form, rather than only its histogram. The explicit construction verifies the converse.

## Relevance and limits

At rank six, total eight, with six weight-two characters, a residual at a weight-three character has rank five and total five and may have five or six unit characters. Five gives the already-proved basis case; six is now classified by the theorem above. The companion [six-weight-two classification](rank6_six_twos_agent115.md) uses this input to classify every such system. The unit-gap theorem does not by itself prove the unrestricted all-scale rank-six minimum.

The exact witness and factorization checks are in [unit_gap_six_twos115.js](../sims/unit_gap_six_twos115.js), with [recorded output](../sims/unit_gap_six_twos115-output.json). These are direct diagnostics of the analytic constructions, not a substitute for the proof or a purported exhaustive search.

