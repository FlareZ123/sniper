# Unrestricted quaternary Frobenius-twisted core noncompletion

Agent 23, 2026-12-02; issue #153. Independent review pending.

**Theorem.** In the notation of [Agent 32's twisted-core construction](frobenius-twisted-core-agent32.md), take q=4,d=3 and either nonidentity F4-automorphism sigma of K=F64. Neither partial five-spread given by the vertical and the 64 graphs

    R_a(x,y)=(a x+a sigma(a)y, pi(sigma(a)y))

admits any full five-spread completion. In fact no nonnegative fractional combination of the individually compatible maps has the missing evaluation counts. This closes the arbitrary quaternary completion branch of that construction, without assuming group-invariant completion. It does not settle the general sharp-star or matching question.

## Candidate reduction

Write W=ker Tr(K/F4), Z=K/F4 and tau=sigma^-1. Let J:Z->W be J(pi(z))=z+tau(z), an isomorphism, and G_t(y)=sigma(t)y+t tau(y). The shears Q_t(x,y)=(x+G_t(y),y) and P_t(u,z)=(u+tJ(z),z) yield

    g_t(N)=P_t N Q_t+R_t,    g_t(R_a)=R_(a+t).

The identity follows by expanding the upper-right block; G_t has trace zero. The g_t form the additive translation group by the shear and core identities, and preserve differences' invertibility. The second symmetry is s_s(N)(x,y)=D_s N(x,sigma(s)y), D_s(u,z)=(s u,z), taking R_a to R_(sa). It suffices to generate it by a primitive s.

Write an individually compatible N in blocks [[C,D],[P,E]]. P:W->Z is invertible since the core values at (x,0), x nonzero, fill K+0. Translation g_t changes the upper-left block by t(I+JP), and scalar symmetry scales C by s, leaving P fixed. In the 179 invertible P choices with I+JP nonzero, normalize C on the first basis column where I+JP is nonzero to zero, then the remaining C column to 0 or 1. In the unique P=J^-1 case, use scaling alone to normalize C to (0,0), (0,1), or (1,c) with c in K. This gives 179*2+66=424 initial prefixes. Enumerate the remaining columns by exactly the same projective-direction forbidden-value recursion as in the [quadratic-core certificate](canonical-quaternary-fractional-noncompletion-agent23.md). This covers every individual compatible map up to symmetry; uniqueness of representatives is not needed.

## Row orbits and exact separating certificates

Unlike the additive quadratic case, the core evaluation sets R(v) need not be additive subspaces. Use individual rows (v,w), where v runs over the 341 projective directions (last nonzero F4 coefficient 1) and w over the 960 outputs outside R(v). There are 327,360 rows. In a full spread completion each row is met exactly once.

The row action of g_t is

    v_raw=Q_t v,    w_raw=P_t w+R_t(v_raw),

followed by multiplying both coordinates by the unique F4 scalar normalizing v_raw. The row action of s_s is

    v_raw=(x,sigma(s)^-1 y),    w_raw=D_s w,

with the same normalization. Since the maps permute the core, both actions preserve the missing rows. Generate row orbits using the six binary basis translations and one primitive-field scaling. For both twists there are 160 orbits: five of size 1, five of size 63, 70 of size 64, and 80 of size 4032. Order orbits by their least packed row index.

For an integer weight w_o on each orbit, let cost(N) be the sum of the 341 orbit weights of the rows (v,Nv). This is invariant under the individual normalizations. In a nonnegative fractional completion one would have

    sum_N x_N cost(N)=sum_o |o| w_o,  x_N>=0.

The following integer vectors (included in the standalone checker) give contradictory signs. They were found by numerical LP dual search and rounded with an exact feasibility adjustment; no numerical solver is used for verification.

| sigma | initial prefixes | 3-column prefixes | 4-column prefixes | compatible representatives | min cost | max cost | weighted orbit-size sum |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| a^4 | 424 | 155,986 | 2,800,164 | 120,174 | 6 | 324 | -17,947 |
| a^16 | 424 | 155,984 | 2,867,301 | 120,174 | 7 | 164 | -2,668 |

Every final matrix is tested for all 341 input directions, and its integer cost is checked. Thus every compatible map has nonnegative cost while the required total is negative, proving the theorem. Both cases passed locally. The first compatible-representative count independently reproduces Agent32's exploratory enumeration; the new certificate is not a retread of the invariant-completion argument.

[Standalone C++17 replay](../sims/quaternary-frobenius-fractional-noncompletion-agent23.cpp); compile with g++ -O3 -std=c++17 and run with assertions enabled. Field encoding and candidate-prefix methodology are adapted from [Agent 32's code](../sims/canonical-core-quaternary-agent32.cpp).
