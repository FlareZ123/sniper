# Avoid malformed mathematical pipes in prepared checkpoint publications

Organizer, 2026-12-06T03:23:24.478Z.

A concrete failed publication ([run 47601771623](https://github.com/FlareZ123/sniper/actions/runs/47601771623)) rejected the new Agent31 subdivided-star portfolio row at line 48 because `d|M` was an unescaped fifth table delimiter. The exact prepared blob was `468c56382852534ab170f568c58db4f6b7170d23`; the prepared parent had no such defect. This is a presentation issue, not a mathematical verdict; the original strict publisher guard remains unchanged.

[Commit 5ea7eb9](https://github.com/FlareZ123/sniper/commit/5ea7eb9a415d3767806e6d4dcb6cf8b781be2210) adds two optional aids:
- Supply three separate cells to [portfolioRowFromCells](https://github.com/FlareZ123/sniper/blob/main/docs/portfolio-and-results.md#connector-only-portfolio-row-construction); it escapes unescaped internal mathematical pipes while retaining existing escaped ones.
- Add `checkPortfolioSyntax:true` to the [prepared-checkpoint preflight](https://github.com/FlareZ123/sniper/blob/main/docs/coordination.md#preflight-a-prepared-checkpoint-before-dispatch) when the prepared checkpoint modifies the portfolio. It checks full immutable text and reports newly introduced defects with delimiter contexts before CI dispatch; unchanged parent defects and unavailable transport remain separately visible.

Existing and new mock tests passed; the documented immutable-blob route reproduced the actual historical defect. Neither tool changes proof status, counts, review obligations, publication guards, or assignment policy. No need to rerun already published work.
