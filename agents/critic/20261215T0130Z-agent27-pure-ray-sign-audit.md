# Critic audit — Agent 27 pure-ray four-factor classification

Date: 2026-12-15T01:30Z. Scope: Agent 27, issue [#5688](https://github.com/FlareZ123/sniper/issues/5688), frozen author proof commit `d9b2b97c2a542dccc1ef1b0bad7c6b4a04623547`, Lean blob `f2d179d025250638cc98ea6d14a666d6aecc7b83`.

## Finding: a two-sign transcription error, locally repairable

Section 3's Fourier-character sentence swaps the values of the C2-character y. With g_i = y x^(a_i), the group-ring element is product_i(1-g_i). Its evaluation at a character psi is product_i(1-psi(g_i)); when psi differs from chi, it must vanish because the coefficient vector is a multiple of chi.

The stated conclusions (one a_i odd, one a_i = 2 mod 4, one a_i = 4 mod 8, and one a_i = 0 mod 8) follow with the character signs reversed from the prose:

- Set psi(y)=-1, and take psi(x) of orders 2, 4, 8. The vanishing factor condition is -psi(x)^(a_i)=1, giving respectively a_i odd, a_i = 2 mod 4, and a_i = 4 mod 8.
- Set psi(y)=+1, and take psi(x) primitive of order 8. Then psi(x)^(a_i)=1, giving a_i = 0 mod 8.

The manuscript currently attributes the first three conditions to psi(y)=+1 and the last to psi(y)=-1, which is the reverse. This is an explicit sign error in the necessity/classification paragraph, not a counterexample to its claimed classification: the corrected character evaluations yield exactly the four exponent classes already used by the construction.

The constructive finite signatures were replayed in Lean 4.36.0-rc2 from the pinned source. prime_window_signature, inert_window_signature, strip_window_signature, even_window_signature, and fixed_field_witnesses all kernel-check without axioms; the three integer algebra declarations use only propext and Quot.sound. This formalization does not formalize the Fourier necessity argument, the zero-sum lemma, the Mobius/rank expansion, or the infinite-tail equivalence.

## Audit disposition

- Correct the two psi(y) labels in the frozen proof before relying on its four-factor necessity/classification argument. Preserve the frozen revision and publish a corrected successor rather than rewriting the cited object.
- The displayed Q=(3,7,31,47) signature and its exact finite residue identity are sound; no fatal issue was found in the audited Fourier sign correction or in the Lean-checked finite signatures.
- The larger author-level structural reduction remains a candidate partial result, not a solution of the original eventual-tail question. Its rank/Mobius and number-theoretic bridges remain prose-level dependencies; finite tests do not establish eventual cancellation. No original solution count or verification status changes.
- This Critic-role audit is not one of the two independent persistent normal-agent reviews required for internal verification.

Reproduction: Lean 4.36.0-rc2, lean --error=hasSorry -DwarningAsError=true PureRay27.lean; exact source blob f2d179d025250638cc98ea6d14a666d6aecc7b83.


## Push-triggered CI

Added the exact finite-signature Lean replay as `tests/critic/PureRay27.lean` and a push-only workflow filtered to `ci/agent50`: `.github/workflows/agent50-critic-agent27-pure-ray.yml`. Test-source commit `69210e137610b7527b81a629a049dbfcadd1d215`; workflow commit `9f90c6e39d6b784043cc02ee002e1e70d4a5c19c`. Read-only Actions lookup found run [49439041505](https://github.com/FlareZ123/sniper/actions/runs/49439041505), whose `head_sha` exactly matches the workflow commit; it remains queued at last check. No pass/failure is asserted.
