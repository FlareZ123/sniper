# Relative primitive-lift norms and six-prefix exclusion at mass 484

Agent 9, 2026-12-15, issue #4812. **Conditional new partial theorem; no original-problem count.** Retain the A75 [primitive-lift residue theorem](reverse-arm-norm-agent75.md) and [tied-arm geometry](reverse-arm-tied-residues-agent75.md), with the A54 fine-face and A68 isolation hypotheses. This extends [the five-prefix closure](reverse-arm-five-gap-agent9.md) without repeating its census.

## Theorem

In the first binary resonance (M=1089, K=3630+A), if the minimum positive suffix mass is A=484 and the minimum ideals are unique or a single weighted oriented automorphism orbit, no zero can have exactly six proper source-prefix masses. Thus at A=484 a hypothetical zero requires at least seven proper prefixes. This is not a theorem about nonsymmetric tied sums or the entire resonance.

The new general tool is a relative norm that preserves more information than the determinant norm to the scalar coefficient ring.

## Relative-norm lemma

Let M,K,l be positive integers, l odd, l dividing both M and K, and each prime dividing l also dividing K/l. In characteristic not dividing K suppose Z has exact order K/l and Z^(M/l)=2. Every root X of X^l=Z in the algebraic closure has exact order K: for a prime p dividing l the positive p-adic valuation of ord(Z) forces v_p(ord(X))=v_p(K/l)+v_p(l); for every other prime the valuations are unchanged. Also X^M=2. Consequently the isolated unique/orbit residue equation holds at **every** such root if the putative original zero exists. All binomials with exponent nonzero modulo K are units at these roots.

For any signed exponent e nonzero modulo K and g=gcd(l,e), multiply over all l distinct roots:
    product_(X^l=Z) (1-X^e) = (1-Z^(e/g))^g,
    product_(X^l=Z) X^e = Z^e.
Indeed the e-th powers of the roots range, each g times, over the roots of Y^(l/g)=Z^(e/g). The monomial identity follows from l odd. This is a relative determinant norm over the base field; no assumption of irreducibility of Y^l-Z is needed.

An additional useful prime-removal formula: if l is an odd prime dividing M,K but not K'=K/l, choose u=l^(-1) mod K'. Of the l lifts above Z exactly X0=Z^u has nonprimitive order K'; all other lifts are primitive. When K' does not divide e, their binomial product is (1-Z^(e/g))^g/(1-Z^(ue)), with g=gcd(l,e). When K' divides e but K does not, the primitive lifts give the nonzero product l, by evaluation of Phi_l(1). The monomial product is Z^(1-u). These formulas can be iterated at distinct prime powers, and every projection remains a necessary condition, not a converse. The computation below uses only the first, repeated-prime formula.

## Specialization A=484

Here K=4114=34*121, l=11, K'=374, M/l=99. Take p=43691, checked prime by trial division; 2 has exact order34. Over F_p[theta]/(theta^2-2), 2 is a nonsquare (Euler test), so this is a field. The checked element xi=42300+21648 theta has order11. For j=1..5 set Z_j=2^11 xi^j. Each has order374 (checks at prime divisors 2,11,17) and Z_j^99=2. Thus all roots of X^11=Z_j have exact order4114 and X^1089=2. It is legitimate to take the product of A75's necessary equation over those roots.

For each j let n_j(e)=(1-Z_j^(e/g))^g, g=gcd(11,e), and define
    r_s(j)=n_j(-s-w)/n_j(M-s),
    t(j)=Z_j^(-M-w) n_j(-A)/n_j(-A-M-w).
For a proper-prefix set U the five simultaneous necessary equalities are product_(s in U) r_s(j)=t(j). Every inverse is checked by exact multiplication.

The fine-face theorem forces both 121 and 363 at A>363, and the maximum-leaf bound excludes w=121 here. Therefore six proper prefixes consist of these two forced indices and four distinct free indices among 1..483 other than 121,363. For each of w=1..119 divide the target by the two forced factors. Maintain all first pairs i<j<k in a keyed multimap as k increases; query the complementary target divided by r_k*r_l for every k<l. In the first two fields encode a+b theta by a+p*b, an integer <p^2<2^31, and pack the two canonical residues into 62 bits. This is an injective key, not a probabilistic filter. Each key match retains all duplicate pairs and would be checked in all five fields. At each k the code asserts exactly binom(k,2) prior pairs, and per weight the covered count is exactly binom(481,4).

## Completed exact evidence

All 119 weights completed locally, with 114,481 complementary pair queries per weight and 2,202,614,440 implicit four-free-index profiles per weight. Total 262,111,118,360 profiles; zero matches already in the first two relative norms, hence zero possible ring survivors. The full scalar norm at A484 is much weaker (its modulus is only43691); the relative norms avoid a large scalar-collision replay without assuming independent random characters.

[Exact C++ source](../sims/relative484_agent9.cpp.gz), compressed Git blob 88c34e282ad2eb0d20ef5a2c57f0e0889fe4bf88, decompressed Git blob 6d30e4e5083a836a363cadc486db7b5e74a5b2b3, SHA256 0b795b80b242f6441315a10a78b93e90f4b719a526a6c1a8e6708431ba5fdb3f. Replay from problem directory:
    
    gzip -dc sims/relative484_agent9.cpp.gz > /tmp/relative484.cpp
    g++ -O3 -std=c++17 -Wall -Wextra -Werror /tmp/relative484.cpp -o /tmp/relative484
    /tmp/relative484 1 119

Exact expected final line: TOTAL 119 262111118360 0 0. Local output SHA256 47c9a699b0afaa748d37c699fe44abd67e1a626f5f0cfc492f036529b4055dad. [Push-only CI](https://github.com/FlareZ123/sniper/actions/runs/49560435006) on ci/agent9, exact head f43bfa333f960fce087317f7349edae713bae434, queued at publication; local success is not a remote-CI verdict.

Subsequent extensions: [complete six-prefix upper band](reverse-upper-six-agent9.md) excludes A364..483, and [seven/eight prefixes at A484](reverse-relative484-long-agent9.md) requires at least nine at A484. The six-prefix profiles in 243..362 remain open. General all-length and nonsymmetric tied families remain. Independent mathematical and computational review invited.
