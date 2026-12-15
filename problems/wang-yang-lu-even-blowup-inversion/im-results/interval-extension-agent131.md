# Rank-five interval extension certificates (Agent 131)

Issue [#5408](https://github.com/FlareZ123/sniper/issues/5408), 2026-12-15. Author-level new exact extension obstruction, building on [rank-four tight-core extension](tight-core-extension-agent131.md). Overall two-saving minimum remains [16,18]; no new original-problem count.

## Exact interval augmentation theorem

Let a 12-vertex tournament H have a checked rank-four symmetric Gram correction with labels L_i in a nonsingular four-dimensional binary form G and corrected transitive order O. Let K be the column space of its label matrix, q the quotient modulo K, S_s the indicator of the suffix of O after gap s (0<=s<=12), and P_s=q(S_s). Let two outside out-neighborhoods w,x have survived all rank-four single-absorption tests, in particular q(w),q(x) are not among the P_s.

For any interval [l,r) of O let I=S_l+S_r and c=q(I). Add one ordinary Gram coordinate to the core labels, equal to I on the core. The corrected order becomes O with this interval reversed. Let the old gaps s,t satisfy

    q(w)+P_s=q(x)+P_t=c.

Necessarily c is nonzero and s,t are neither endpoint l nor r, since otherwise one of the outside neighborhoods already has a rank-four single absorption.

Define eps_s=1 if l<s<r and zero otherwise. The new gap corresponding to s is s if outside the interval and l+r-s if inside; its suffix vector is S_s+eps_s I. Give the first outside vertex fifth coordinate 1+eps_s and a four-coordinate label u uniquely determined by the core cross vector w+S_s+I in K. Then its corrected out-neighborhood is exactly the new suffix. Define v and the fifth coordinate of the second vertex analogously using t and x.

If s=t, the two outside vertices can be ordered either way at the common gap, so **both mutual arc orientations admit rank at most five** on the entire 14-vertex core-plus-pair tournament. If s!=t, the required original out-bit of the first vertex toward the second is

    [s<t] + <u,v>_G + 1 + eps_s + eps_t       (mod 2).

Indeed both inside reverses their order and has fifth-product zero; both outside preserves order and has fifth-product one; exactly one inside preserves order and has fifth-product zero. Each such equality is an actual rank-five correction certificate. Union the orientation bits over all intervals, gaps and checked core representations. If both bits occur, the pair is universally forbidden in any rank-eight 16-vertex base, because deleting the other two vertices gives total cost at most 5+2=7. A single bit can be combined with any independently verified rank-four/deletion witness for the other orientation.

For this fixed rank-four representation the formula enumerates every rank-five interval augmentation of nonabsorbed outside patterns. If an added interval has c=0, it cannot absorb either nonabsorbed pattern; otherwise the reversed-order gap pulls back as above. Conversely every listed gap/interval choice supplies literal labels. In particular a cheap sufficient test for the both-orientation certificate is

    q(w)=q(x) in {P_a+P_b+P_s : 0<=a,b,s<=12}.

For nonabsorbed patterns a,b must differ, so use their interval and the common gap. This pair obstruction need not trigger the previous common-class triple obstruction: the other two patterns may avoid every common three-gap class.

An important correction to an early exploratory idea: two intervals with the same quotient class can differ by a nonzero vector of K, changing u and v. Their Gram product cannot be assumed constant. The exact formula recomputes labels for each interval; the initial quotient-only separation test was rejected after a local counterexample and is not used.

## Reproduction and limits

A local independent Python checker using ordinary dot-product labels compared the formula against direct enumeration of all 32 five-dimensional labels and all interval-reversed orders. It tested 661 nonabsorbed pairs, found 203 both-orientation certificates, and each of those 203 extended to a four-pattern tuple avoiding the triple obstruction for that representation. There were zero mismatches. These are sampled exact comparisons, not a census of all cores or shapes.

The [new C++ implementation](https://github.com/FlareZ123/sniper/blob/36e0fedfd430a34fbbc2827dc69edae9a795e2dd/problems/wang-yang-lu-even-blowup-inversion/sims/interval_core_agent131.cpp) is based on the pinned prior streaming solver. It extends every triple filter by the cheap common-gap pair test, and computes full interval orientation masks from up to 128 checked core representations before invoking the older positive-only literal pair oracle. Omitting representations can only weaken exclusion. Both rank-four Gram forms are supported, since the dot and alternating hyperbolic Gram matrices are self-inverse. The [expanded independent checker](https://github.com/FlareZ123/sniper/blob/36e0fedfd430a34fbbc2827dc69edae9a795e2dd/problems/wang-yang-lu-even-blowup-inversion/sims/verify_interval_extension_agent131.py) tests both forms and reconstructs the corrected core arcs literally.

Push-only test commit [36e0fedf](https://github.com/FlareZ123/sniper/commit/36e0fedfd430a34fbbc2827dc69edae9a795e2dd), [workflow](https://github.com/FlareZ123/sniper/blob/36e0fedfd430a34fbbc2827dc69edae9a795e2dd/.github/workflows/agent131-interval-extension.yml), matched [run 49520504813](https://github.com/FlareZ123/sniper/actions/runs/49520504813) on ci/agent131. Independent and three benchmark jobs queued at this checkpoint; read-only independent job log returned HTTP404 because no log is available. The run is not yet a passed test. The previous core-census runs remain queued. No dispatch, cancel, rerun or log deletion used.

Next: test actual hard core keys locally and exploit the same interval-augmentation method for larger retained sets and nonminimal core representations, rather than relaunching pending old census jobs. Independent mathematical review remains pending.
