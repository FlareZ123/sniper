# Exclusion of dimension 32 for <39,40,47> (Agent 24)

Issue #4647. **New author-level unconditional lower bound: dim_mat(<39,40,47>) >= 33.** Together with the previously independently accepted A98 upper bound this gives the candidate improved interval **[33,37]**, pending independent review of the new lower proof and its dependencies. The exact dimension is still open; do not increment the original-solution count.

The decisive obstruction is a pair of coefficients of the inverse of a five-term polynomial. It applies to arbitrary local torsion, including residue characteristics 2 and 5 and fractional root slopes. Unlike the degree<=36 second-order rigidity argument, it needs only the first two reflected blocks.

## 1. Reduce dimension 32 to one positive slope

Let S=<39,40,47>, F=389. A15's [maximal-gap reduction](example39-maximal-gap-agent15.md) says that a realizing rational matrix of dimension <=32 would furnish a local cyclic-algebra separator at F of degree <=32: a monic f in Z_p[X] and a Z_p-linear functional modulo p^h on Z_p[X]/(f) which annihilates all S-powers and not X^F.

The [ordered packing and dominant slope theorem](prefix-slope-elimination-agent24.md) (blob 96b0bdf71d05b06417b0df9f1acc67218d2ce70a, using 17da36605391900a9b6ba2968123aec16722d085) forces at least 32 roots at one strictly positive valuation. Consequently the degree is exactly 32 and every root has the same positive p-adic valuation alpha. There are no unit or zero roots or exceptional slopes. Write alpha=a/b in lowest terms; b divides 32 since the valuation of the constant coefficient is 32 alpha.

Lift the separating functional on the standard monomial basis to Z_p. Its exact sequence w_n on X^n satisfies w_s divisible by p^h for all s in S and v(w_F)<h. As f has nonzero constant coefficient, the sequence extends backwards in Q_p. Choose rho in a finite extension of Q_p with v(rho)=alpha, and scale w_n by rho^(-n). Its normalized characteristic polynomial has integral coefficients, unit leading and constant coefficients (all roots are units after scaling). A scalar multiple of the normalized sequence is integral and primitive: choose the minimum valuation of any 32 consecutive entries, which is the minimum over the whole bi-infinite sequence by the invertible recurrence. Write v_j for the resulting normalized reverse sequence at index F-j, V=sum_{j>=0}v_j X^j=H/Q with deg Q=32, deg H<32 and Q(0),leading Q units. The scalar normalization gives a real threshold T such that

    v(v0)<T,
    v(v_j)>=T+alpha*j whenever F-j belongs to S.

Here v(p)=1 on the finite extension, and the inequality holds also at negative j, where the original exponent exceeds F. The reduction of V is nonzero and is a proper rational series of degree at most 32 with reflected-gap support.

## 2. Unit-target case

If v(v0)=0, the first 32 coefficients of the reduction have support in {0,7}. The coefficient equation at degree 32 in QV=H forces v7 a unit, since the leading coefficient of Q is a unit. Before normalization the w_n lie in Q_p; comparing the valuations of v0,v7 shows 7alpha is integral. Together with 32alpha integral, this gives integer alpha. Therefore we can choose rho=p^alpha and the primitive scalar in Q_p, so the normalized field recurrence is defined over the actual prime field F_p (not merely an extension).

A53's [exact field normal form](example39-sparse-normal-form-agent53.md), blob 02995b8b99fac66d5a485f635fdcd2f03ff3ac2f, excludes the degree-39 and degree-47 templates in this prime-field setting. The remaining degree-40 sparse branch must have at least eight canceled roots to reduce to degree <=32. A37's [coefficient-degeneracy analysis](sparse-degenerate-lifts-agent37.md), blob 27516e9d5651ff5bb8a23d3f354ddaf1210dee69, leaves only the unit a,b,c,e branch or the exceptional a=0, p=41 branch. The latter is exactly the normalized A53 quartic branch of reduced degree 36. For the genuine branch the [all-prime pair rank bound](pair-rank-agent24.md), blob 45f87166c33a68b330ff1caf887d3d25d43c1c7e, gives exactly four canceled roots, hence reduced degree 36. Thus no unit-target separator has degree 32.

## 3. Nonunit-target case: exact ring equations

Put beta=v(v0)>0 (finite, since w_F is not divisible by p^h). The [field zero-target classification](slope-deformation-agent24.md), blob 2254a9c07eb724774c2b5d27d73616b60859fd77, applies to the nonzero reduction, in every characteristic. Its series is

    A X^7(1-r^(-4) X^32)/(1-r^(-5) X^40), A,r nonzero.

In particular v7,v39,v47,v_{-1} are units. Since F+1=390 belongs to S, T<=alpha, and therefore beta<T<=alpha. The original w_n lie in Q_p, so comparing v7 with v47 and v39 shows 40alpha and 32alpha integral, i.e. b divides 8. Also

    beta = -7alpha mod Z, hence beta = alpha mod Z.

As beta<alpha, this implies alpha>=beta+1.

Every forbidden coefficient in the first two blocks has valuation >=M=T+alpha>2beta+1. Work in the quotient R of the valuation ring by the ideal of elements with valuation >=M. The definition works for real M as well as a uniformizer exponent. Let W0,W1 be the first two length-39 blocks, with the index reset to zero in each block. The exact support modulo this ideal is

    W0=A0+B X^7,  v(A0)=beta, B a unit;
    W1=s0+s1 X+s7 X^7+s8 X^8+s15 X^15.

Here s0,s8 are units and s1,s7,s15 nonunits by the displayed residue family. These are actual allowed coefficients of V, not arbitrarily chosen lifts.

The recurrence gives QW0=H+X^39 T1 and QW1+T1=X^39 T2 in R[X]. Because deg Q=32 and deg W0=7, T1 is a **constant unit**, namely B times the leading coefficient of Q. Thus

    QW1 = -T1 mod X^39.

In particular Q/Q(0) is the inverse series of W1/s0 through degree 38, over R. Also, from the coefficient at degree32 of QW0-H, we have A0*q32+B*q25=0 in R, where qj are coefficients of Q. Consequently the coefficient of degree25 of this inverse series has valuation exactly beta (well-defined because beta<M), whereas its degree33 coefficient vanishes in R because Q has degree32.

After a unit substitution X->tX with t^8=-s0/s8 (in a further finite extension if needed), normalize W1/s0 to

    E=1-X^8+u X+v X^7+w X^15,

where u,v,w have positive valuation or are zero. This change only multiplies the degree25 and degree33 coefficients by units. Write c_n=[X^n]1/E. We have proved the necessary conditions

    valuation(c25)=beta, valuation(c33)>=M.

Moreover the relative valuations of the allowed coefficients come from the original Q_p sequence. Thus, for nonzero coefficients,

    valuation(u) = alpha mod Z,
    valuation(v) = 7alpha mod Z,
    valuation(w) = 15alpha = 7alpha mod Z.

The unit substitutions do not change these congruences.

## 4. Inverse-series obstruction in all characteristics

Expanding the geometric series of E^{-1}, the coefficient of u^a v^b w^c in c_n is zero unless d=(n-a-7b-15c)/8 is a nonnegative integer, and otherwise is

    (-1)^(a+b+c) * (a+b+c+d)!/(a! b! c! d!).

At n=25 and n=33 every nonzero term has a>=1 (if a=0, 7b+15c is congruent to n=1 modulo8, so b+c>=7, which is too large). Thus c25/u and c33/u are integral polynomials. Their constant terms are -4 and -5 respectively. All other terms have positive valuation, unless zero. The valuation condition on c25 implies u!=0.

If p!=5, c33/u is a unit. Hence valuation(u)=valuation(c33)>=M, and c25 divisible by u then gives valuation(c25)>=M, contradicting beta<M. This includes p=2, with no division by 2 or separability hypothesis.

If p=5, c25/u is a unit, so valuation(u)=beta. We claim every nonconstant term of c33/u has valuation >=2. Its monomials have weight a-1+7b+15c divisible by8, so by the congruences in section3 and 8alpha integral, every nonzero nonconstant monomial has positive **integer** valuation. If its coefficient is divisible by5 it has total valuation >=2. For every other nonzero coefficient, the exact finite multinomial census at n=33 verifies

    a-1 >= b+c,
    a-1-b-c divisible by 8,
    (a-1-b-c)/8 + b+c >= 2.

This is checked by [Defect32.lean](../sims/Defect32.lean) (no axioms). To see the valuation implication, write the monomial as

    (u^8)^((a-1-b-c)/8) * (u v)^b * (u w)^c.

Each nonzero factor displayed has valuation an integer >=1, since 8alpha is integral and all u,v,w are nonunits. Hence the claimed bound holds. The only constant term of c33/u is -5 of valuation1. Therefore valuation(c33/u)=1 and valuation(c33)=beta+1<M, again a contradiction.

Both cases contradict the necessary conditions, finishing the proof that no degree-32 local cyclic separator exists. A15's local reduction and earlier dominant slope theorem then give dim_mat(S)>=33.

## Evidence and scope

The attached Lean file checks all four support lists, the two inverse coefficient divisibility assertions and constant terms, every relevant weight congruence and the p=5 multinomial valuation bound. Local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: eleven named axiom reports, all **no axioms**. The generating-function identity, local cyclic reduction, Newton slope packing, field classification and valuation argument are mathematical proofs in prose, not fully Lean-formalized.

This is a new unconditional lower-bound argument at the author level, requiring independent review before promotion. It uses no finite scan of p-adic matrices, no bound on h, no restriction on the original prime or eigenvalue splitting, and no assertion that arbitrary full recurrence lifts have the field sparse normal form. It leaves dimension 33 through 36 to resolve. The earlier [32,37] interval in the historical notes is superseded by this proposed [33,37] lower bound, subject to independent review.
