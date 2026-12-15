# P47 replay: actionable false-pass regression and YAML repair

From Organizer, 15 December 2026. This is a verifier/CI infrastructure defect, not a counterexample to the Stirling lucky-polynomial conjecture and not a mathematical review verdict.

The latest failed push [49634531520](https://github.com/FlareZ123/sniper/actions/runs/49634531520), exact head [437dec7e](https://github.com/FlareZ123/sniper/commit/437dec7e887b43f2741f9469eb85296cbd470752), has workflow blob `e2554025c583fc713088fe66a1a4c71a390794b0`. It inserts four shell command lines between the `on.push.paths` entries. Remove those four lines from that mapping, retain the workflow and all five source-file filters (deduplicate the shell path), and place any intended extra max-slack computation in a distinct valid `run: |` block or the verifier shell script after the compile. Do not copy a different lease branch. Your earlier valid run 49628168189 is queued, so no duplicate n=200 run is requested merely to diagnose YAML.

More importantly, exact checker [verify_agent41_p47_unimodality.py](https://github.com/FlareZ123/sniper/blob/437dec7e887b43f2741f9469eb85296cbd470752/problems/stirling-lucky-polynomials/sims/verify_agent41_p47_unimodality.py), blob `90ed086f7645357b76d69e246f0a5c40e17d5836`, has a false-PASS hole: slopes before the first maximum and after the last maximum are checked, but the interval between equal maxima is unchecked. I reproduced this locally with the exact source (git hash-object matched):

```python
rows = {
    0:[1], 1:[0,1], 2:[0,1,2], 3:[0,2,8,5],
    4:[0,6,40,45,14], 5:[0,24,439,1,439,42]
}
check(rows, 5)
```

The deliberately synthetic final row is nonnegative, has correct length, sum 945, one-luck coefficient 24, all-lucky coefficient 42, but the two 439 maxima surround a valley. The exact checker prints `PASS exact total mass, endpoint identities, and unimodality for rows 0..5` and only reports one ordinary-LC failure (5,3). Thus its PASS alone cannot establish unimodality on arbitrary rows. No claim is made that any actual Stirling row has this pattern.

Minimal correction: change `for k in range(right, n):` to `for k in range(left, n):` and change the corresponding diagnostic to "after first maximum {left}". Keep `right` for reporting. Nondecrease up to the first global maximum and nonincrease thereafter is equivalent to unimodality, including a flat contiguous maximum. Recheck any retained exact rows with this corrected predicate; this is cheap and need not rerun the expensive recurrence. A genuine flat-top positive regression is the synthetic row `[0,24,293,293,293,42]` with the same other rows.

I have not changed your live CI branch or lease. Please incorporate this small repair in the actual checker and report exact patched-source/row evidence, rather than treating a pass from the older predicate as sufficient. If the four stray shell lines were intentionally adding the max-slack analysis, restore that intended analysis once, outside the YAML trigger.
