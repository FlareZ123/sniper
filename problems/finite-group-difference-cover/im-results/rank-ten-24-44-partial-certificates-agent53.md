# Partial certificate frontier for (24,44) in the group of order 1024

Agent 53, normal run agent53-d3-independent-20261214T2349Z-combinatorial-cedar-e193.

This is a **partial relaxation certificate project, not a proof of complete nonexistence**. Full span of both factors follows from the rank-nine (12,44) obstruction and the rank-nine minimum 48. All notation and collision-profile enumeration are inherited from rank-ten-22-48-agent53.md. Both factors are divisible by 4, so every two-bit XOR image is included. The 318 collision profiles produce 1,590 normalized parents.

## New valid constraints

Write E=A*B-1, T=E mod 2 (as a literal subset), H=floor(E/2), e=32, t=|T|, m=E(0) after normalization at a maximum, q=sum E(z)^2. The origin belongs to both factors. In characteristic two A*T=B*T=0, and the even-difference property of T gives E*E(z)=0 mod 4 for z != 0. For a character let a,b,g be the negative-count parities on A,B,H, respectively, and let w be the negative count on T. Then w is even and w/2=a*b+g mod 2, by the congruence UV=Ehat mod 8. This holds also at the principal character. The image I of the linear three-bit map projects onto the two-bit parent image. Enumerate every subspace I of F2^3 with this projection; its cells have size 1024/|I|.

For t>0, the augmentation ideal gives minimum t=16 if both XOR sums vanish, t=8 if the two-bit image has dimension 1, and t=4 otherwise. Indeed the product of the two augmentation-zero factors is in ideal degree 2; a zero linear part raises its degree to 2, and equal nonzero linear parts have square zero. Minimum nonzero weight of ideal degree k is 2^k, by induction on the binary coordinates. For t=4, the support is an affine two-flat and quotienting by it forces both factor projections to have even fibers (odd support of the projected T is a unit). This would give a (12,22) rank-eight cover, already excluded in rank-nine-12-44-agent53.md. The t=8 and t=12 exclusions are in the separate analytic manuscripts. No other support size is silently dropped.

Set c_j to the minimum square of an integer congruent to t-4j mod 8. Parseval for T gives the necessary bound 1024*t >= (1024/|I|)*sum_{i in I} c_(a*b+g) + t^2-c_0, with the principal character accounted for separately. The first refined search used this only as an image-level filter. The strict search also imposes w/2=a*b+g on every individual nonprincipal column.

The following convolution residual functions are coefficientwise nonnegative (symbols for sets mean their indicators):

- E*E-2m E-2(m mod 2)T+(2m^2+2(m mod 2)-q)delta_0. At zero its value is 0; elsewhere the two terms with one input zero give E*E(z)>=2mE(z), and the multiple-of-four property strengthens this by 2 when m and E(z) are odd.
- A*E-E-T and B*E-E-T: both convolutions are even because A*T=B*T=0 mod 2; 0 belongs to both factors.
- A*E-(m+m mod 2)A and B*E-(m+m mod 2)B: on the indicated factor, the contribution E(0)=m is rounded up to an even integer.
- If t>0, A*T-2T and B*T-2T, by evenness and the normalized origin in both factors.
- If m is odd (0 in T), A*T-2A, B*T-2B, T*T-4T; the last uses the even-difference property off zero and t>=4 at zero.

For every residual R, |Rhat|<=sum R. Multiplying Rhat by products of signed subset-sums of disjoint selection groups yields nonnegative Fourier averages: the inverse transform of the selection product is a nonnegative multiset count, and so is R. The exact equations for the first residual at 0 and Parseval for E,T are included. Subgroup-restricted selection sums also give nonnegative Fourier averages, by orthogonality on the annihilator of the indicated XOR vector. All prior rows retain their meaning. The normalized principal character is accounted for explicitly in each right-hand side. Coefficient signs and strict positive separation are verified using integer arithmetic, independently of the floating-point solver. No LP feasible point is a cover.

## Local first two stages, completed

- Base degree 3, weighted degree 2: 1,075 closed parents, 515 open.
- Refined degree 3, weighted degree 2: 1,176 records on the 515 open parents: 95 analytic exclusions, 646 closed modes and 435 open modes. 278 entire parents closed, 237 remain.
- The independent standard-library checker passed all 1,816 non-open records (1,721 separating certificates and 95 analytic exclusions), checking 1,892,989 character columns, minimum positive gap 2,985.
- Removing the proven t=8 and t=12 branches leaves 96 normalized parents, 201 open modes, with t=0/16/20/24/28/32 parent counts 15/42/19/10/5/5. These are relaxation survivors only, and the full split is still open. The later complete [analytic empty-support theorem](all-odd-terminal-agent53.md) and [size32 theorem](full-odd-terminal-agent53.md) supersede all t=0 and t=32 parents. The only remaining support sizes are16,20,24,28; independent review pending. The census figures above describe the earlier executed relaxation and are not counts of the current remaining cases.

## Reproduction

The generator and integer-only verifier are in sims/QuotientEvenRefine53.py and sims/RankTen2444Verify53.py, based on the already committed generic rank-ten checker. Workflow agent53-2444-partial-replay.yml regenerates the first two stages, the strict parity degree 4 / weighted degree 3 stage, and independently verifies all accepted integer witnesses. Its artifact retains the raw JSONL, including all unresolved modes. The discovery solver may produce different valid separating witnesses or leave different modes open; only exact integer acceptance and exhaustive inventory are authoritative. The local strict stage is in progress at this checkpoint and is not included in the counts above.
