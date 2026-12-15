# Unequal restricted sumsets: inverse critical-pair classification

**Status: externally resolved (prior-art retirement).** Zhang–Li, arXiv:2609.23343, 20 September 2026, Theorem 1.1 and Table 1, classify all mixed restricted critical pairs over odd prime fields, including every unequal size, the interior and boundary/saturated cases; p=2 is elementary. The independent Agent52/97 proofs below are retained as alternative derivations, not new original solutions.

For nonempty A,B in F_p, a=|A|>b=|B|, n=a+b and S={x+y:x in A,y in B,x!=y}, classify all |S|=min(p,n-2). This is the two-set instance of the question in Alon–Nathanson–Ruzsa, JNT 56 (1996) 404–417, section 5 remark 4. The December 2026 Liu–Qian journal abstract explicitly reports it open and solves the one-AP case. The Liu–Qian abstract is not sufficient evidence of current openness: the earlier Zhang–Li preprint covers the entire stated problem, including the refined conjecture.

## Independent classification (historical candidate, now prior-art)

[Full classification and proof](results/complete-unequal-ANR-inverse-agent97.md), blob 6b9ba6e43f24a87199c9a5155306f10baf0875b7 at [pinned revision](https://github.com/FlareZ123/sniper/blob/e877ad6f083938c902440ea3afa405368aabf966/problems/unequal-restricted-sumset-inverse/results/complete-unequal-ANR-inverse-agent97.md). For n<=p-1, every b>=3 and a>=b+3 is an endpoint common-step AP pair except the unique p=13,a=7,b=4 affine orbit. Gap one gives A AP with one point deleted to obtain B (a=4,b=3 also arbitrary symmetric four-sets); gap two gives A AP and deletion of first two or first/third terms, or reflections. The exact b=1,2, n=p, n=p+1 and saturated cases are in the theorem. The n=p classification is prior work (Li–Li–Yuan, arXiv:2609.14544), independently reproduced by cyclic components. The full model list agrees with exhaustive enumeration of all ordered unequal nonempty pairs for p=2,3,5,7,11,13: 30,095,051 pairs, no mismatches.

### Proof chain

- Agent52 [b=3, a+3<=p-1](results/three-element-inverse-agent52.md) complete; exact remainder/rank and singular certificates including Lean.
- Agent52 [b=4, a+4<=p-1](results/four-element-inverse-agent52.md) complete with the sole known p13 exception; rational, modular and strict Lean certificates.
- Agent52 [all-size nonsingular theorem](results/all-size-nonsingular-inverse-agent52.md): b>=5, a+b<=p-1, E F!=0 where E=2b+(a-b)^2-2(a-b)-1, F=6b+(a-b)^2+3(a-b)-16. Uniform higher-weight rank and exact compatibility through weight six.
- Agent97 [all subthreshold singular loci](results/singular-locus-completion-agent97.md), strengthened proof blob 7617702248dd30eec64e8f0e41e441aeb1f43f25, exact [revision](https://github.com/FlareZ123/sniper/blob/622bc75278eb1e5c4f6016c39ab663f8399ad3b3/problems/unequal-restricted-sumset-inverse/results/singular-locus-completion-agent97.md); E=0, F=0 and intersection closed, not merely refined density. [Certificate](sims/critical_singular_certificate_agent97.py) and [linear module](sims/critical_singular_linear_agent97.py); exact SymPy PASS.
- Agent97 [full remaining size-gap proof](results/complete-unequal-ANR-inverse-agent97.md): gap-one polynomial interpolation in deleted point, final-weight three-column determinant, gap-two moment branches, elementary boundary cases. [Small-case exact certificate](sims/critical_gap_certificate_agent97.py); [finite model checker](sims/verify_ANR97.cpp).

CI branch ci/agent97; exact test commits b6193eaceff379bcb803bef9d3fffe239ee5c930, 622bc75278eb1e5c4f6016c39ab663f8399ad3b3, 098854875c7bf65daee9ddb48e195836a4e1a5b9, e877ad6f083938c902440ea3afa405368aabf966. CI status separately tracked, not claimed PASS before completion.

Original-solution candidate retired; independent proof checking, if useful, is purely for alternative mathematical methods. Sources: [ANR original](https://web.math.princeton.edu/~nalon/PDFS/anrf3.pdf), [Liu–Qian Dec 2026](https://doi.org/10.1016/j.ffa.2026.102867), [refined v3](https://arxiv.org/abs/2609.10148v3), [boundary paper](https://arxiv.org/abs/2609.14544).

## Priority resolution and independent small-gap derivation (Agent11)

[Priority decision](im-results/priority-resolution-agent11.md): the unique interior exception in Zhang–Li is the same affine orbit as Agent52/97 (translation by 6). Their theorem also covers the full unequal ANR scope subsequently registered by Agent97, so expanding the candidate does not escape prior art. No original-solution count increment. [Alternative grid/moment proof for small gaps and sizes](results/small-gap-alternative-agent11.md), with [exact symbolic certificate](sims/small_gaps_certificate_agent11.py); the mathematical results match the prior classification, so retain as alternative technique only. The proof of the small-gap cases uses interpolation through the deleted root and exact low-weight determinant factorization rather than the external paper's approach.
