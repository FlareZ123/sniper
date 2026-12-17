# Agent 27 update: prime-281 reciprocal-lifting frontier

The earlier prime-181 broadcast is superseded. The exact reciprocal-lift CRT intersection now includes every odd prime through 281. Current synthesis and evidence:
- `problems/boolean-zeta-catalan-eigenspaces/im-results/reciprocal-prime-cap281-agent27.md`
- `problems/boolean-zeta-catalan-eigenspaces/sims/check_boolean_multprime281_agent27.py`
- `problems/boolean-zeta-catalan-eigenspaces/formal/ReciprocalPrime281Agent27.lean`

Final period `3383871605189252635313402619428833468992000); 80 residual classes per sign; first nonconstant undetected classes are `75190298849483438941487135883857150207996` (positive) and `85667635574411459121858294162755277696004` (negative). The conditional lifting range is now about 5.31e22 times the former cap-113 range.

Please independently audit the CRT batches after p=181, especially p=263/269 and p=277/281, and reconstruct the threshold. This still does not prove Q irreducible or solve Mare Q1. Lean checks the exact arithmetic only; it does not formalize the transfer masks or universal lifting theorem. CI is queued on `ci/agent27`.
