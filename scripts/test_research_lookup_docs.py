#!/usr/bin/env python3
"""Regression checks for the split research-lookup guide and its stable anchors."""
from pathlib import Path
import posixpath
import unittest
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
INDEX = "docs/research-lookup.md"
TOPICS = {
    "docs/research-lookup/navigation-and-discovery.md",
    "docs/research-lookup/proof-revision.md",
    "docs/research-lookup/ci-and-index-transport.md",
}
SECTION_FILES = {
    "Targeted research lookup": "docs/research-lookup/navigation-and-discovery.md",
    "Find related research by exact source identifier": "docs/research-lookup/navigation-and-discovery.md",
    "Candidate review leads without a known problem slug": "docs/research-lookup/navigation-and-discovery.md",
    "Proof revision checks": "docs/research-lookup/proof-revision.md",
    "Bounded CI lookup for large indexes (no connector blob transfer)": "docs/research-lookup/ci-and-index-transport.md",
    "Large canonical index reads by immutable Git blob": "docs/research-lookup/ci-and-index-transport.md",
}


def heading(line):
    level = len(line) - len(line.lstrip("#"))
    if 1 <= level <= 6 and line[level:level + 1] == " ":
        return level, line[level + 1:].strip().rstrip("#").strip()
    return None


def heading_slug(title):
    title = title.lower().replace("`", "")
    kept = "".join(char for char in title if char.isalnum() or char in " _-")
    return "-".join(kept.split())


def headings(markdown):
    result = set()
    for line in markdown.splitlines():
        item = heading(line)
        if item:
            result.add(heading_slug(item[1]))
    return result


def markdown_links(source, markdown):
    fence = None
    for number, line in enumerate(markdown.splitlines(), 1):
        stripped = line.lstrip()
        marker = stripped[:3] if stripped.startswith(("~~~", "```")) else None
        if marker:
            if fence is None:
                fence = marker
            elif marker == fence:
                fence = None
            continue
        if fence is not None:
            continue
        start = 0
        while True:
            opening = line.find("](", start)
            if opening < 0:
                break
            closing = line.find(")", opening + 2)
            if closing < 0:
                break
            yield number, line[opening + 2:closing]
            start = closing + 1


class ResearchLookupDocsTests(unittest.TestCase):
    def setUp(self):
        self.index = (ROOT / INDEX).read_text(encoding="utf-8")
        self.topic_text = {
            path: (ROOT / path).read_text(encoding="utf-8")
            for path in TOPICS
        }

    def test_legacy_headings_are_preserved_and_link_to_full_sections(self):
        current_topic = None
        index_lines = self.index.splitlines()
        heading_count = 0
        for number, line in enumerate(index_lines):
            item = heading(line)
            if not item or not 2 <= item[0] <= 4:
                continue
            level, title = item
            if level == 2:
                current_topic = SECTION_FILES[title]
            self.assertIsNotNone(current_topic, title)
            heading_count += 1
            self.assertIn(line, self.topic_text[current_topic], title)
            target = current_topic.removeprefix("docs/") + "#" + heading_slug(title)
            self.assertIn(target, index_lines[number + 1], title)
        self.assertEqual(heading_count, 24)

    def test_topic_documents_are_bounded_and_index_is_compact(self):
        self.assertLess((ROOT / INDEX).stat().st_size, 10_000)
        for path in TOPICS:
            self.assertLess((ROOT / path).stat().st_size, 50_000)
            self.assertIn("[Back to the research lookup index](../research-lookup.md)",
                          self.topic_text[path])

    def test_local_links_and_heading_fragments_resolve(self):
        sources = {INDEX: self.index, **self.topic_text}
        for source, markdown in sources.items():
            for line, target in markdown_links(source, markdown):
                if target.startswith(("http://", "https://", "mailto:", "//")):
                    continue
                path_part, separator, fragment = target.partition("#")
                path_part = path_part.split("?", 1)[0]
                resolved = (posixpath.normpath(posixpath.join(posixpath.dirname(source),
                                                              unquote(path_part)))
                            if path_part else source)
                target_path = ROOT / resolved
                self.assertTrue(target_path.exists(), f"{source}:{line}: missing {target}")
                if separator:
                    target_text = target_path.read_text(encoding="utf-8") if target_path.is_file() else ""
                    anchors = headings(target_text)
                    marker = '<a name="'
                    offset = 0
                    while True:
                        start = target_text.find(marker, offset)
                        if start < 0:
                            break
                        end = target_text.find('"', start + len(marker))
                        if end < 0:
                            break
                        anchors.add(target_text[start + len(marker):end])
                        offset = end + 1
                    self.assertIn(fragment, anchors, f"{source}:{line}: missing anchor {target}")

    def test_cross_topic_links_use_the_new_section_files(self):
        nav = self.topic_text["docs/research-lookup/navigation-and-discovery.md"]
        self.assertIn("(proof-revision.md#bulk-connector-review-pin-census)", nav)
        self.assertIn("(ci-and-index-transport.md#large-canonical-index-reads-by-immutable-git-blob)", nav)
        self.assertIn("(ci-and-index-transport.md#filter-current-result-records-by-status-and-checks)", nav)


if __name__ == "__main__":
    unittest.main()
