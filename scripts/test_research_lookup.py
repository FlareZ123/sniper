import unittest
from unittest.mock import patch
from research_lookup import INDEXES, audit, catalog_anchor_issues, evidence, index_paths, linked_detail_paths, local_targets, lookup, research_documents


class ResearchLookupTests(unittest.TestCase):
    def test_companion_selection_at_old_and_new_revisions(self):
        with patch("research_lookup.git", return_value=""):
            self.assertEqual(index_paths("old"), INDEXES[:5])
        with patch("research_lookup.git", return_value="results/extended-synthesis.md\n"):
            self.assertEqual(index_paths("split"), INDEXES[:-1])
        with patch("research_lookup.git", return_value="results/extended-synthesis.md\nresults/current-findings-detail.md\n"):
            self.assertEqual(index_paths("new"), INDEXES)

    def test_companion_links_and_anchors(self):
        docs = {
            "results/README.md": "[details](extended-synthesis.md#entry-historical-001)",
            "results/extended-synthesis.md": '<a name="entry-historical-001"></a> [proof](../problems/a/proof.md)',
        }
        self.assertEqual(catalog_anchor_issues(docs), [])
        self.assertEqual(lookup("a", "results/extended-synthesis.md", docs["results/extended-synthesis.md"]), [1])
        self.assertEqual(audit(docs, {"results/extended-synthesis.md", "problems/a/proof.md"}), [])

    def test_linked_detail_paths_and_one_hop_loading(self):
        shard = "results/catalog-details-20261206-a.md"
        unrelated = "results/catalog-details-20261206-b.md"
        missing = "results/catalog-details-20261206-missing.md"
        docs = {
            "results/README.md": f"[detail]({shard.split('/')[-1]}#entry-a) [again](./{shard.split('/')[-1]})",
            "results/partial-results.md": f"[missing]({missing.split('/')[-1]})\n```md\n[fenced]({unrelated.split('/')[-1]})\n```",
            shard: f"[nested]({unrelated.split('/')[-1]})",
        }
        self.assertEqual(linked_detail_paths(docs, {shard, unrelated}), (shard,))
        canonical = {p: docs.get(p, "") for p in INDEXES[:5]}
        content = canonical | {shard: docs[shard], unrelated: "not reachable"}
        revision = "a" * 40
        with patch("research_lookup.index_paths", return_value=INDEXES[:5]), patch(
            "research_lookup.read_pinned_blobs",
            side_effect=lambda rev, paths: {p: content[p].encode("utf-8") for p in paths},
        ) as read:
            self.assertEqual(research_documents(revision, set(content)), canonical)
            loaded = research_documents(revision, set(content), include_details=True)
            self.assertEqual(loaded, canonical | {shard: docs[shard]})
            self.assertEqual([call.args for call in read.call_args_list],
                             [(revision, INDEXES[:5]), (revision, INDEXES[:5]), (revision, (shard,))])
            self.assertIn(("results/partial-results.md", 1, missing), audit(loaded, set(content)))

    def test_expanded_anchor_scope_and_backlinks(self):
        shard = "results/catalog-details-20261206-a.md"
        docs = {
            "results/README.md": '<a name="entry-root"></a> [ok](catalog-details-20261206-a.md#entry-a) [bad](catalog-details-20261206-a.md#entry-absent)',
            shard: '<a name="entry-a"></a>\n[back](README.md#entry-root)\n[broken](README.md#entry-missing)\n<a id="entry-wrong"></a>\n<a name="entry-a"></a>',
        }
        self.assertEqual(catalog_anchor_issues(docs), [])
        self.assertEqual(catalog_anchor_issues(docs, include_details=True), [
            ("results/README.md", 1, f"missing catalog anchor {shard}#entry-absent"),
            (shard, 3, "missing catalog anchor results/README.md#entry-missing"),
            (shard, 4, "noncanonical anchor #entry-wrong (use name, not id)"),
            (shard, 5, "duplicate anchor #entry-a (first at line 1)"),
        ])

    def test_exact_slug_and_deduplication(self):
        doc = "\n".join([
            "[a](../problems/a/README.md) [proof](../problems/a/im-results/proof.md#proof)",
            "[ab](../problems/ab/README.md)",
            "[dir](../problems/a/)",
            "[a](https://example.com/problems/a/README.md)",
        ])
        self.assertEqual(lookup("a", "results/README.md", doc), [1, 3])

    def test_portfolio_relative_links(self):
        self.assertEqual(lookup("a", "problems/README.md", "| [a](a/README.md) |"), [1])

    def test_skip_external_anchor_and_fences(self):
        doc = "[here](#section) [remote](https://example.com)\n```md\n[x](missing.md)\n```\n[x](a%20b.md#h)"
        self.assertEqual(list(local_targets("results/README.md", doc)), [(5, "results/a b.md")])

    def test_audit_paths_and_directory_links(self):
        doc = {"results/README.md": "[directory](../problems/a/) [proof](../problems/a/proof.md)\n[bad](../problems/a/bad.md)"}
        self.assertEqual(audit(doc, {"problems/a/proof.md"}), [("results/README.md", 2, "problems/a/bad.md")])

    def test_escape_from_root_is_not_valid(self):
        self.assertEqual(audit({"results/README.md": "[bad](../../outside.md)"}, set()), [("results/README.md", 1, "../outside.md")])

    def test_inventory(self):
        docs = {
            "problems/README.md": "[a](a/README.md) [p](a/im-results/proof.md#one) [p](a/im-results/proof.md#two) [ab](ab/README.md)",
            "results/candidate-solutions.md": "[p](../problems/a/im-results/proof.md)",
            "problems/a/README.md": "[proof](im-results/proof.md) [dir](im-results/)\n[missing](review.md) [source](https://example.com)\n```\n[fake](bad.md)\n```\n[other](../ab/README.md)",
        }
        paths = {"problems/a/README.md", "problems/a/im-results/proof.md", "problems/ab/README.md"}
        self.assertEqual(evidence("a", docs, paths), [
            ("problems/a/README.md", "file", [("problems/README.md", 1)]),
            ("problems/a/im-results", "directory", [("problems/a/README.md", 1)]),
            ("problems/a/im-results/proof.md", "file", [("problems/README.md", 1), ("problems/a/README.md", 1), ("results/candidate-solutions.md", 1)]),
            ("problems/a/review.md", "missing", [("problems/a/README.md", 2)]),
        ])

    def test_explicit_catalog_anchor_resolves(self):
        docs = {
            "results/README.md": "[entry](candidate-solutions.md#entry-a)",
            "results/candidate-solutions.md": '- **Entry** <a name="entry-a"></a> details',
            "results/partial-results.md": '<a name="entry-a"></a> independent scope',
        }
        self.assertEqual(catalog_anchor_issues(docs), [])

    def test_missing_and_duplicate_catalog_anchors(self):
        docs = {
            "results/README.md": "[ok](candidate-solutions.md#entry-a) [missing](partial-results.md#entry-a)",
            "results/candidate-solutions.md": '<a name="entry-a"></a>\n<a name="entry-a"></a>',
            "results/partial-results.md": "other text",
        }
        self.assertEqual(catalog_anchor_issues(docs), [
            ("results/README.md", 1, "missing catalog anchor results/partial-results.md#entry-a"),
            ("results/candidate-solutions.md", 2, "duplicate anchor #entry-a (first at line 1)"),
        ])

    def test_catalog_anchor_scope_and_fences(self):
        docs = {
            "results/README.md": "[ordinary](candidate-solutions.md#ordinary) "
                "[noncatalog](../problems/a/README.md#entry-a) "
                "[external](https://example.com/candidate-solutions.md#entry-a)\n"
                "```md\n[fake](candidate-solutions.md#entry-fake)\n```\n"
                "[missing](candidate-solutions.md#entry-fenced)",
            "results/candidate-solutions.md": '~~~md\n<a name="entry-fenced"></a>\n~~~',
        }
        self.assertEqual(catalog_anchor_issues(docs), [
            ("results/README.md", 5, "missing catalog anchor results/candidate-solutions.md#entry-fenced"),
        ])

    def test_noncanonical_unreferenced_anchor_and_fences(self):
        docs = {
            "results/partial-results.md": '<a id="entry-Legacy_2.1"></a>\n~~~md\n<a id="entry-example"></a>\n~~~',
        }
        self.assertEqual(catalog_anchor_issues(docs), [
            ("results/partial-results.md", 1, "noncanonical anchor #entry-Legacy_2.1 (use name, not id)"),
        ])

    def test_same_catalog_links_and_connector_anchor_alphabet(self):
        docs = {
            "results/partial-results.md": '[ok](#entry-A_b.2) [missing](#entry-A_b.3)\n<a name="entry-A_b.2"></a>',
            "results/README.md": '[ordinary](#entry-not-a-catalog) [ok](partial-results.md#entry-A_b.2)',
        }
        self.assertEqual(catalog_anchor_issues(docs), [
            ("results/partial-results.md", 1, "missing catalog anchor results/partial-results.md#entry-A_b.3"),
        ])

    def test_empty_inventory(self):
        self.assertEqual(evidence("a", {"results/README.md": "[ab](../problems/ab/x)"}, set()), [])


if __name__ == "__main__":
    unittest.main()
