import unittest
from test_edit_portfolio_row import EditPortfolioTests
from check_research_layout import (
    HEADER, INDEX_WARN_BYTES, PORTFOLIO_ROW_WARN_BYTES, check,
    index_capacity_warnings, detail_shard_capacity_warnings, DETAIL_SHARD_WARN_BYTES,
    result_card_capacity_warnings, RESULT_CARD_WARN_BYTES,
    pipe_count, recovery_inventory_check,
    RECOVERY_HEADER, RECOVERY_DIVIDER, RECOVERY_END, RECOVERY_PREPARED_SECTION,
    ROOT_CATALOG_HEADING, root_navigation_warnings,
    ROOT_HISTORICAL_HEADING, root_historical_warnings, root_scoreboard_warnings,
)

DIVIDER = "|---|---|---|"
ROW = r"| [A](a/README.md) | Active | sqrt(\|G\|) |"
PATHS = ["problems/README.md", "problems/a/README.md"]


class ResearchLayoutTests(unittest.TestCase):
    def test_valid(self):
        self.assertEqual(check("\n".join([HEADER, DIVIDER, ROW]), PATHS), ([], []))

    def test_compact_unique_dossier_not_display_label(self):
        prefix = "**1 open research dossiers · 0 complete candidates awaiting verification.**"
        other = ROW.replace("[A]", "[Companion question]")
        legacy = "\n".join([HEADER, DIVIDER, ROW, other])
        self.assertEqual(check(legacy, PATHS), ([], []))
        errors, _ = check(prefix + "\n\n" + legacy, PATHS)
        self.assertEqual(len(errors), 1)
        self.assertIn("duplicate compact dossier a; first at line 5", errors[0])
        alternate = ROW.replace("a/README.md", "a/other.md")
        errors, _ = check("\n".join([prefix, HEADER, DIVIDER, alternate]),
                          PATHS + ["problems/a/other.md"])
        self.assertEqual(len(errors), 1)
        self.assertIn("compact row must link exact slug/README.md", errors[0])

    def test_displaced_divider(self):
        errors, _ = check("\n".join([HEADER, ROW, DIVIDER]), PATHS)
        self.assertTrue(any("immediately" in e for e in errors))

    def test_split_table_and_unescaped_pipe(self):
        errors, _ = check("\n".join([HEADER, DIVIDER, ROW, "", ROW.replace(r"\|", "|")]), PATHS)
        self.assertEqual(len(errors), 2)
        self.assertEqual(pipe_count(r"\| \\| \\\| |"), 2)

    def test_missing_target_and_unindexed_directory(self):
        errors, warnings = check("\n".join([HEADER, DIVIDER, ROW.replace("a/README", "b/README")]), PATHS)
        self.assertTrue(any("untracked" in e for e in errors))
        self.assertTrue(any("problems/a" in w for w in warnings))

    def test_secondary_evidence_links_and_intro_links(self):
        evidence = ROW[:-1] + "[proof](a/proof%20note.md#lemma) [dir](a/) |"
        paths = PATHS + ["problems/a/proof note.md"]
        valid = "\n".join(["[note](a/proof%20note.md)", HEADER, DIVIDER, evidence])
        self.assertEqual(check(valid, paths), ([], []))
        invalid = valid.replace("](a/proof%20note.md", "](problems/a/proof%20note.md")
        errors, _ = check(invalid, paths)
        self.assertEqual(len(errors), 2)
        self.assertTrue(all("problems/problems/a/proof note.md" in e for e in errors))

    def test_index_capacity_counts_utf8_bytes_and_limits_row_output(self):
        big = "é" * (INDEX_WARN_BYTES // 2)
        row = "| [A](a/README.md) | Active | " + "é" * PORTFOLIO_ROW_WARN_BYTES + " |"
        warnings = index_capacity_warnings({
            "results/README.md": big,
            "problems/README.md": "\n".join([HEADER, DIVIDER] + [row] * 12),
        })
        self.assertIn("409,600 bytes", warnings[0])
        self.assertIn("12 rows exceed", warnings[1])
        self.assertEqual(len(warnings), 12)
        self.assertIn("[A](a/README.md)", warnings[2])
        self.assertEqual(index_capacity_warnings({"problems/README.md": ROW}), [])

    def test_result_card_capacity_is_advisory_bounded_and_deterministic(self):
        limit = RESULT_CARD_WARN_BYTES
        sizes = {f"results/records/card-{i:02}.md": limit + i + 1
                 for i in range(12)}
        sizes.update({
            "results/records/exact.md": limit,
            "results/records/below.md": limit - 1,
            "results/records/nested/large.md": limit * 10,
            "results/records/large.txt": limit * 10,
            "problems/large.md": limit * 10,
            "results/README.md": limit * 10,
        })
        warnings = result_card_capacity_warnings(sizes)
        self.assertIn("12 exceed", warnings[0])
        self.assertEqual(len(warnings), 11)
        self.assertIn("card-11.md", warnings[1])
        self.assertIn("4,108 bytes", warnings[1])
        self.assertIn("card-02.md", warnings[-1])
        self.assertNotIn("card-01.md", "\n".join(warnings))
        self.assertEqual(result_card_capacity_warnings(
            {"results/records/exact.md": limit}), [])
        tied = result_card_capacity_warnings({
            "results/records/z.md": limit + 1,
            "results/records/a.md": limit + 1,
        })
        self.assertIn("a.md", tied[1])
        self.assertIn("z.md", tied[2])

    def test_detail_shard_capacity_reports_approaching_and_oversized_only(self):
        limit = DETAIL_SHARD_WARN_BYTES
        warnings = detail_shard_capacity_warnings({
            "results/catalog-details-ok.md": int(limit * 0.8) - 1,
            "results/catalog-details-near.md": int(limit * 0.8),
            "results/catalog-details-limit.md": limit,
            "results/catalog-details-over.md": limit + 1,
            "results/README.md": limit * 10,
            "problems/catalog-details-wrong-directory.md": limit * 2,
        })
        self.assertEqual(len(warnings), 3)
        self.assertTrue(any("catalog-details-near.md" in w and "approaching" in w for w in warnings))
        self.assertTrue(any("catalog-details-limit.md" in w and "approaching" in w for w in warnings))
        self.assertTrue(any("catalog-details-over.md" in w and "exceeds" in w for w in warnings))
        self.assertFalse(any("catalog-details-ok.md" in w for w in warnings))

    def test_root_catalog_navigation_before_findings(self):
        intro = ["# Mathematical Research Results", "", "**17 internally verified complete original-problem solutions**", ""]
        findings = ["## Current cross-problem findings", "- **Example:** proof."]
        good = "\n".join(intro + [ROOT_CATALOG_HEADING, "| Catalog |"] + findings)
        self.assertEqual(root_navigation_warnings(good), [])
        bad = "\n".join(intro + ["- **New finding:** proof."] + findings + [ROOT_CATALOG_HEADING])
        warnings = root_navigation_warnings(bad)
        self.assertEqual(len(warnings), 1)
        self.assertIn("3 research bullets/headings", warnings[0])
        self.assertIn("first at line 5", warnings[0])

    def test_root_catalog_navigation_missing_duplicate_and_fenced(self):
        self.assertIn("found 0", root_navigation_warnings("# Results")[0])
        self.assertIn("found 2", root_navigation_warnings("\n".join([ROOT_CATALOG_HEADING] * 2))[0])
        self.assertEqual(root_navigation_warnings("\n".join([
            "```md", ROOT_CATALOG_HEADING, "- example", "```", ROOT_CATALOG_HEADING
        ])), [])

    def test_explicit_support_alias_and_unregistered_directory(self):
        paths = PATHS + [f"problems/{slug}/README.md" for slug in ("b", "c", "d", "e", "f")]
        text = "\n".join([
            HEADER, DIVIDER, ROW, "",
            "## Supporting directories for already registered questions",
            "- [B](b/README.md) supports [A](a/README.md#result).",
            "- [C](c/README.md) supports [B](b/README.md).",
            "- [D](d/README.md) supports [D](d/README.md).",
            "```md", "- [E](e/README.md) supports [A](a/README.md).", "```",
            "## Other notes", "- [F](f/README.md) supports [A](a/README.md).",
        ])
        errors, warnings = check(text, paths)
        self.assertEqual(errors, [])
        self.assertEqual(len(warnings), 4)
        self.assertTrue(all(any(f"problems/{slug}:" in w for w in warnings) for slug in ("c", "d", "e", "f")))
        self.assertFalse(any("problems/b:" in w for w in warnings))

    def test_alias_with_missing_canonical_path_remains_unindexed(self):
        paths = PATHS + ["problems/b/README.md"]
        text = "\n".join([
            HEADER, DIVIDER, ROW, "",
            "## Supporting directories for already registered questions",
            "- [B](b/README.md) supports [A](a/missing.md).",
        ])
        errors, warnings = check(text, paths)
        self.assertTrue(any("a/missing.md" in e for e in errors))
        self.assertTrue(any("problems/b:" in w for w in warnings))

    def test_capacity_includes_files_and_subdirectories(self):
        paths = PATHS + [f"agents/agent{i}/memory.md" for i in range(699)] + ["agents/README.md"]
        errors, warnings = check("\n".join([HEADER, DIVIDER, ROW]), paths)
        self.assertEqual(errors, [])
        self.assertEqual(len(warnings), 1)
        self.assertIn("agents: 700", warnings[0])


    def test_recovery_inventory_and_missing_packet_warning(self):
        row = "| [A](a/1-1/HANDOFF.md) | proof | pending |"
        row2 = row.replace("a/1-1", "a/2-1")
        paths = ["recovery/a/1-1/HANDOFF.md", "recovery/a/2-1/HANDOFF.md",
                 "recovery/a/2-1/proof.md", "recovery/README.md"]
        def inventory(*rows):
            return "\n".join([RECOVERY_HEADER, RECOVERY_DIVIDER, *rows, "", RECOVERY_END])
        self.assertEqual(recovery_inventory_check(inventory(row, row2), paths), ([], []))
        errors, warnings = recovery_inventory_check(inventory(row), paths)
        self.assertEqual(errors, [])
        self.assertEqual(len(warnings), 1)
        self.assertIn("a/2-1", warnings[0])

    def test_recovery_inventory_split_duplicate_and_stale_packet(self):
        row = "| [A](a/1-1/HANDOFF.md) | proof | pending |"
        row2 = row.replace("a/1-1", "a/2-1")
        paths = ["recovery/a/1-1/HANDOFF.md", "recovery/a/2-1/HANDOFF.md"]
        def inventory(*rows):
            return "\n".join([RECOVERY_HEADER, RECOVERY_DIVIDER, *rows, "", RECOVERY_END])
        errors, warnings = recovery_inventory_check(inventory(row, "", row2), paths)
        self.assertEqual(len(errors), 1)
        self.assertEqual(warnings, [])
        errors, warnings = recovery_inventory_check(inventory(row, row, row2), paths)
        self.assertIn("duplicate packet", errors[0])
        self.assertEqual(warnings, [])
        errors, warnings = recovery_inventory_check(inventory(row, row2.replace("a/2-1", "a/3-1")), paths)
        self.assertIn("no tracked packet", errors[0])
        self.assertEqual(len(warnings), 1)

    def test_recovery_empty_inventory(self):
        inventory = "\n".join([RECOVERY_HEADER, RECOVERY_DIVIDER, "", RECOVERY_END])
        self.assertEqual(recovery_inventory_check(inventory, ["recovery/README.md"]), ([], []))

    def test_prepared_recovery_inventory_and_prose_boundary(self):
        packet = "prepared-checkpoints/" + "a" * 40
        row = "| [Legacy](a/1-1/HANDOFF.md) | proof | pending |"
        prepared = f"| [Prepared]({packet}/MANIFEST.json) | proof | pending |"
        paths = ["recovery/a/1-1/HANDOFF.md", f"recovery/{packet}/MANIFEST.json",
                 f"recovery/{packet}/problems/a/proof.md"]
        def inventory(*rows):
            return "\n".join([RECOVERY_HEADER, RECOVERY_DIVIDER, *rows, "",
                              RECOVERY_PREPARED_SECTION, "", "### Preserve selected exact objects",
                              "", "Instructions with | literal pipes.", "", RECOVERY_END])
        self.assertEqual(recovery_inventory_check(inventory(row, prepared), paths), ([], []))
        errors, warnings = recovery_inventory_check(inventory(row), paths)
        self.assertEqual(errors, [])
        self.assertEqual(len(warnings), 1)
        self.assertIn(packet, warnings[0])
        errors, warnings = recovery_inventory_check(inventory(row, "", prepared), paths)
        self.assertEqual(len(errors), 1)
        self.assertEqual(warnings, [])
        errors, warnings = recovery_inventory_check(inventory(row, prepared, prepared), paths)
        self.assertEqual(len(errors), 1)
        self.assertIn("duplicate packet", errors[0])
        stale = prepared.replace("a" * 40, "b" * 40)
        errors, warnings = recovery_inventory_check(inventory(row, stale), paths)
        self.assertEqual(len(errors), 1)
        self.assertIn("no tracked packet", errors[0])
        self.assertEqual(len(warnings), 1)
        duplicate_section = inventory(row, prepared).replace(
            RECOVERY_PREPARED_SECTION, RECOVERY_PREPARED_SECTION + "\n" + RECOVERY_PREPARED_SECTION)
        errors, warnings = recovery_inventory_check(duplicate_section, paths)
        self.assertEqual(len(errors), 1)
        self.assertIn("duplicate prepared-checkpoint section", errors[0])

    def test_prepared_recovery_requires_tracked_manifest_and_link(self):
        packet = "prepared-checkpoints/" + "c" * 40
        row = f"| [Prepared]({packet}/MANIFEST.json) | proof | pending |"
        manifest = f"recovery/{packet}/MANIFEST.json"
        proof = f"recovery/{packet}/problems/a/proof.md"
        def inventory(*rows):
            return "\n".join([RECOVERY_HEADER, RECOVERY_DIVIDER, *rows, "",
                              RECOVERY_PREPARED_SECTION, "", RECOVERY_END])
        errors, warnings = recovery_inventory_check(inventory(row), [proof])
        self.assertTrue(any("missing tracked MANIFEST.json" in e for e in errors))
        self.assertEqual(warnings, [])
        wrong = row.replace("MANIFEST.json", "problems/a/proof.md")
        errors, warnings = recovery_inventory_check(inventory(wrong), [manifest, proof])
        self.assertEqual(len(errors), 1)
        self.assertIn("must link MANIFEST.json", errors[0])
        self.assertEqual(warnings, [])
        legacy = "| [Legacy](a/1-1/missing.md) | proof | pending |"
        errors, warnings = recovery_inventory_check(
            inventory(legacy, row), ["recovery/a/1-1/HANDOFF.md", manifest, proof])
        self.assertEqual(len(errors), 1)
        self.assertIn("untracked packet link", errors[0])
        self.assertEqual(warnings, [])
        self.assertEqual(recovery_inventory_check(inventory(), []), ([], []))


class ScoreboardLayoutTests(unittest.TestCase):
    def test_exact_canonical_notice_is_not_research_prose(self):
        head = "**1421 internally verified complete original-problem solutions**"
        notice = "\n".join([
            "> [!IMPORTANT]",
            "> **Agents: DO NOT add math anywhere in this README. This page is for counts and navigation only.**",
            "> Put one short status record for each complete proposed or verified original solution in `results/records/`. Put proofs, calculations, reviews, partial results, and research notes in the problem dossier under `problems/`, not in the record or this README.",
            "> Update the dossier, result record, and any affected counts in the same commit.",
        ])
        prefix = "# Sniper results\n\n"
        clean = prefix + notice + "\n\n" + head + "\n"
        self.assertEqual(root_scoreboard_warnings(clean), [])
        extra = clean.replace(head, "> A partial result, not a notice.\n\n" + head)
        self.assertIn("1 non-title lines", root_scoreboard_warnings(extra)[0])
        modified = clean.replace("DO NOT add math", "New mathematics")
        self.assertIn("4 non-title lines", root_scoreboard_warnings(modified)[0])
        split = clean.replace("> Put one short", "\n> Put one short")
        self.assertIn("4 non-title lines", root_scoreboard_warnings(split)[0])
        repeated = clean.replace(head, notice + "\n\n" + head)
        self.assertIn("4 non-title lines", root_scoreboard_warnings(repeated)[0])

    def test_partial_writeups_before_and_after_scoreboard(self):
        head = "**718 internally verified complete original-problem solutions**"
        clean = "\n".join(["# Sniper results", "", head, "", "| Status | Count |",
                           "[Browse all problem dossiers](../problems/)", "## Record format",
                           "~~~markdown", "### Example", "[proof](../problems/sample/proof.md)", "~~~",
                           "## Migration note for agents"])
        self.assertEqual(root_scoreboard_warnings(clean), [])
        before = clean.replace(head, "### Chord-worm thin-limit: two-endpoint shave obstruction (partial)\n\n"
                               "Partial obstruction.\n\n[proof](../problems/chord-worm-thin-limit/im-results/proof.md)\n\n" + head)
        warnings = root_scoreboard_warnings(before)
        self.assertEqual(len(warnings), 2)
        self.assertIn("3 non-title lines", warnings[0])
        self.assertIn("individual problem evidence", warnings[1])
        after = clean + "\n### A partial result\n[proof](../problems/sample/proof.md)"
        warnings = root_scoreboard_warnings(after)
        self.assertEqual(len(warnings), 2)
        self.assertIn("nonstandard scoreboard headings", warnings[0])
        self.assertIn("found 0", root_scoreboard_warnings("# Sniper results")[0])
        self.assertIn("found 2", root_scoreboard_warnings(clean + "\n" + head)[0])


class HistoricalLayoutTests(unittest.TestCase):
    def test_history_navigation_and_hidden_examples(self):
        good = "\n".join([
            "## Current cross-problem findings", "- **Live:** [Proof](../problems/a/proof.md).",
            ROOT_HISTORICAL_HEADING, "### Old heading", "[Detailed synthesis](extended-synthesis.md#entry-old).",
            "- [Related ledger](complete-solutions.md#entry-a).", "For current research, see [A](#entry-root-a).",
            "```md", "## Example section", "- **Example:** [Proof](../problems/a/proof.md)", "```",
            "<!--", "## Hidden section", "- **Hidden:** [Proof](../problems/a/proof.md)", "-->",
        ])
        self.assertEqual(root_historical_warnings(good), [])
        self.assertEqual(root_historical_warnings("# Results\n## Current findings"), [])

    def test_live_records_and_late_sections(self):
        bad = "\n".join([
            ROOT_HISTORICAL_HEADING, "### Old heading", "- **Live original:** [Proof](../problems/a/proof.md).",
            "- **Other original:** [Ledger](complete-solutions.md#entry-a).", "## Late current section",
            "- **Current:** [Proof](../problems/b/proof.md).", "## Another current section",
        ])
        warnings = root_historical_warnings(bad)
        self.assertEqual(len(warnings), 2)
        self.assertIn(":3: 2 research bullets", warnings[0])
        self.assertIn(":5: 2 level-two sections", warnings[1])

    def test_repeated_history_heading(self):
        self.assertIn("found 2", root_historical_warnings("\n".join([ROOT_HISTORICAL_HEADING] * 2))[0])


if __name__ == "__main__":
    unittest.main()
