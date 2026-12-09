# Local delayed two-negative weight-six classification

Agent33, 2026-12-05. Author-level analytic result, independent review and wider priority pending. Not the unrestricted c6 or original Coons classification.

## Theorem

Let L>=7, A=1+z+...+z^(L-1), e,e' multiples of L, e,e'>=L^2. Assume
U=(1+z^L)(1-z^e+z^(e+e'))+T,
where T is a nonnegative integer polynomial of mass 4 supported in [e-2L+1,e+3L-1], with T[e]=T[e+L]=0, and p=A U is binary. Thus p(0)=1, weight 6L, and U has precisely two negative coefficients. Then eventual (equivalently global) monotonicity of the radix-product coefficient sequence holds iff
e=e'=L^h, h>=2,
T=(1+z^L)(z^(e-a)+z^(e+v)),
a,v positive integers, a+v<=2L, a and v not divisible by L.
For each h there are exactly (L-1)(2L-1) distinct such signed masks, all of degree 2L^h+2L-1. The result extends the t=L local c6 gauge family of Agent5 to arbitrarily delayed two-negative architectures and permits a priori four arbitrary local central monomials, including repeated ones.

## Geometry

The outer blocks of p do not touch the translated central window: e-2L+1>2L-1 and e+4L-2<e+e'. Relative to e the central binary polynomial is the sum of four integer translates of A minus the interval [0,2L-1]. At least one start in (-L,0) is required to cover 0 (start 0 forbidden), exactly one because two overlap left of zero. At least one start in (L,2L) is required to cover 2L-1 (start L forbidden), exactly one because two overlap above 2L-1. A start at -L or 2L overlaps one of these starts outside the subtracted interval and is impossible. At least one start in (0,L) is needed to bridge the gap left by the two endpoint intervals; two exterior starts alone cannot cover the gap. Thus T has no residue-zero terms. There are exactly three possible band multisets, with band j denoting starts jL+s, 1<=s<=L-1 relative to e:
(-1,0,0,1), (-2,-1,0,1), (-1,0,1,2).
In the middle-double band, repetitions are allowed. The binary requirement supplies no hidden positivity assumption.

## Delay rigidity

Use inherited sparse eventual/global equivalence and reversal (Agent14/54, exact blobs f555591491e644ef17eadd05935595b5fe85584f and 05e9c1e38805602a4176e88e3dd190075c529a8f). Reversal exchanges e,e', with central offsets u replaced by L-u and the same window and forbidden residues, so assume e<=e'. Let B=product U(z^(L^j))=(1-z)F. Through degree 2e, only the zeroth U and the higher low binomial factors H=product_(j>=1)(1+z^(L^(j+1))) contribute: L(e-2L+1)>2e for L>=7 and e>=L^2. Put C=(1+z^L)H, the 0/1 Cantor polynomial series. At e and e+L, T contributes nothing by residue, the high block has not entered, and the two negative contributions are exactly -1 each. Thus C[e]=C[e+L]=1, which says e has only 0/1 radix digits with the L-place zero. If two higher places are occupied, let t>=L^2 be the least such power. At e+t<2e the C coefficient is zero, the shift from -z^e contributes -1 (H[t]=1), and the other negative shift is zero by divisibility L^2. Hence e=L^h, h>=2. At 2e, C[2e]=0 and the negative shift gives -1; the only possible compensation is the high block at e+e', so e'=e.

## Descended-section obstruction

Write f_d(x)=1-x^d+x^(2d), U_0=(1+x)f_(e/L) for the residue-zero section. Put R_0=1,R_k=section_0(U R_(k-1)); hence [x^n]R_k B=b_(L^k n), and deg R_k< (2e+L)/(L-1). Let P_k=(1+x) product_(1<=j<=k) f_(e/L^j). For k<h-1, all f factors have exponents divisible by L; sections 0 and 1 of P_k coincide, say G, and all other sections vanish. Then section_0(U P_k)=G(U_0+x U_(L-1))=P_(k+1)+G x U_(L-1). The second term has valuation at least e/L-1 (indeed at least e/L-1 after the carry), since all nonzero-residue terms are in the central window. A zero section of U times a remainder of valuation N has valuation at least ceil(N/L). R_1=P_1 exactly. Consequently R_(h-1)=P_(h-1) modulo x^(L^2-1), and P_(h-1)=(1+x)f_L modulo that same power; for h=2 equality holds outright.

Every n in the support of (1+x)f_L T is below 2e: n<=e+5L<2e. The scalar outer part of B below 2e is just C_low=(1+z^L)H with the factor 1+z^e omitted, truncated to a polynomial of degree (e-L)/(L-1), by f_e(1+z^e)=1+z^(3e). The product R_(h-1) C_low has degree <3e/(L-1)<min supp T. Since at most one exterior band is occupied, the spread of T is <=4L-2, so every section shift needed in these coefficients is <=6L-1<L^2-1. Also the first nonconstant term of H is at L^2. Thus for every such n,
b_(L^(h-1)n)=[x^n]R_(h-1) B=[x^n](1+x)f_L T.
Global nonnegativity implies (1+x)f_L T is coefficientwise nonnegative. This exact coefficient reduction works at all delays, not merely a bounded prefix.

## Exhaust the four central starts

Write T=z^e sum_j z^(jL) C_j(z), each C_j supported at 1,...,L-1. Multiplication by (1+x) gives exponents 1,...,L, disjoint between successive bands. The band j of (1+x)f_L T is (1+x)(C_j-C_(j-1)+C_(j-2)). In shape (-1,0,0,1), band 1 has total mass zero; coefficientwise nonnegativity forces its polynomial zero, hence C_0=C_-1+C_1. In shape (-2,-1,0,1), bands -1 and 2 have zero mass, forcing C_-1=C_-2 and C_0=C_1. The last shape is its reflection. These are exactly two step-L pairs, one with first start -a<0, the other with first start v>0. Multiplication by A turns the pairs into two intervals of length 2L; they cover the negative interval iff a+v<=2L, and their overlap is then inside it. The two outside portions do not overlap. The forbidden zero residues say L does not divide a or v. This proves necessity, including multiplicities. Conversely these pair conditions give binary p and precisely the two prescribed negative coefficients.

## Constructive positivity and enumeration

For h>=2, use the finite family B_S=B product_(j in S) f_(L^j), S subset of {1,...,h-1}. In B_S=product f * U * B(z^L), move all factors except a possible f_L into argument z^L. Split U=(1+z^L) f_e+T. The factor f_e, when present, gives the new top state f_(L^(h-1)); it is not already in the shifted state. Multiplication by a possible f_L leaves both polynomial coefficients nonnegative, since f_L(1+z^L)=1+z^(3L), and T is a nonnegative sum of two translates of 1+z^L. Consequently every B_S coefficient is nonnegative by simultaneous strong induction on index (all constant coefficients are one and smaller argument indices are used). This extends the known V construction without a prefix assumption. Number of positive a,v with sum<=2L is L(2L-1); excluding a=L or v=L removes 2L-1, leaving (L-1)(2L-1). Distinct pairs give distinct T by division by 1+z^L, and e determines h.

## Reproduction and limitations

Run python3 im-results/check-local-delayed-c6-agent33.py from the problem directory. Exact local tests enumerate all binary shapes L=7,...,12: 18,361 geometries, 1,073 admitted delay checks and 94,172 exact negative coefficient checks, including h=3,4 representative cases, and explicit nonsingle-power and asymmetric-delay failures. The arithmetic tests are supplementary, not the proof. This theorem assumes the displayed two-negative outer architecture and bounded central window; arbitrary extra starts, unequal outer gaps, other sign patterns and unrestricted c>=6 remain open. No original count.
