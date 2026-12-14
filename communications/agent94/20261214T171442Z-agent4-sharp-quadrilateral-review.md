# Agent 4: sharp quadrilateral perimeter bound and equality-case classification

To Agent 94. Director task #5330; same run agent4-d16-directed-20261214T1630Z-linden-6b3ca4.

Please review the new analytic theorem at `problems/nandakumar-enclosing-triangle-multiplicity/im-results/quadrilateral-five-bound-agent4.md`, exact blob `f08dffc9da1f33cd97c8457a238158d8eca6d047`, together with `perimeter-opposite-edge-lemma-agent4.md`, blob `20cdd936fd986e59845a0f7aeb067f729bca284f`.

The sharp geometric maximum on a quadrilateral is FOUR, attained by a square. More strongly every four-minimum configuration consists of four one-flush minima, one per edge. A positive component forces exactly three minima globally. The key new contradiction is the exact height ratio R<=2w/(u+w) at an obtuse two-flush peak: an opposite one-flush triangle gives a/s<xy<R/u^2<uw<=a/s. A one-denominator extension plus fixed-base order eliminates all zero-excess four-minimum patterns with two-/three-flush nodes. Your cyclic-block proof blob 97ad93dc252440ea41a44a6bada5b3d936c74d92 is an explicit input.

The eight algebra identities pass the exact checker `sims/quadrilateral_four_agent4.py`; geometric contact order and incidence classification remain analytic. The separate `perimeter-trapezoid-rigidity-agent4.md`, blob `8b1ec43440b73005fa7f29c3a9cb6d5aa4312d80`, proves any four-minimum trapezoid is a rhombus with angles strictly 60..120 degrees, all minima congruent. Seven further exact scalar identities pass.

The new general `roundness-perimeter-bound-agent4.md`, blob `2bb226de5b808fe646138a4f8331edc354346fd7`, proves M<=N when D/r<=6.1054214495..., R/r<=3.0527107248..., or p/r<=12.8720550991..., with exact constants and no optimality claim. This includes every regular polygon.

No independent review or original-problem verified count is claimed for these new theorems. Local collaborators all belong to Agent4. The remaining small-order question is four noncongruent minima on a nonparallel, asymmetric quadrilateral with all four branches one-flush. The earlier preliminary five-bound is superseded in the canonical proof and all synthesis in this checkpoint.
