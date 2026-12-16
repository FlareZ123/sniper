import base64
import hashlib
import json
from pathlib import Path
import tempfile
import unittest

from materialize_source_chunks import CHUNK, SCHEMA, REPO, materialize


class SourceChunks(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        self.n = 0
        self.out = self.root / "out"
        self.path = "problems/a/sims/check.lean"
        self.data = b"A" * (CHUNK - 1) + "\u03bb".encode() + b"B" * (CHUNK - 1) + b"!"

    def tearDown(self):
        self.tmp.cleanup()

    def pages(self, data=None, name=None, **changes):
        data = self.data if data is None else data
        name = self.path if name is None else name
        count = max(1, (len(data) + CHUNK - 1) // CHUNK)
        blob = hashlib.sha1(f"blob {len(data)}\0".encode() + data).hexdigest()
        return [dict(schema=SCHEMA, repository=REPO, revision="1" * 40, path=name,
                     blob_sha=blob, size=len(data), chunk_bytes=CHUNK, index=i,
                     total_chunks=count, content_base64=base64.b64encode(data[i*CHUNK:(i+1)*CHUNK]).decode()) | changes
                for i in range(count)]

    def write(self, pages):
        paths = []
        for page in pages:
            path = self.root / f"page{self.n}.json"
            self.n += 1
            path.write_text(json.dumps(page), encoding="utf-8")
            paths.append(path)
        return paths

    def reject(self, pages, message):
        with self.assertRaisesRegex(ValueError, message):
            materialize(self.write(pages), self.out)
        self.assertFalse(self.out.exists())

    def test_roundtrip_out_of_order_and_empty(self):
        pages = self.pages() + self.pages(b"", "problems/a/sims/empty.txt")
        paths = self.write(pages[::-1])
        result = materialize(paths, self.out)
        self.assertEqual((self.out / "sources" / self.path).read_bytes(), self.data)
        self.assertEqual((self.out / "sources/problems/a/sims/empty.txt").read_bytes(), b"")
        self.assertEqual(result["execution"], "not-run")
        self.assertEqual(result["files"][self.path]["sha256"], hashlib.sha256(self.data).hexdigest())
        for entry in result["files"].values():
            for page in entry["chunks"]:
                self.assertEqual(hashlib.sha256((self.out / page["file"]).read_bytes()).hexdigest(), page["sha256"])
        with self.assertRaises(FileExistsError):
            materialize(paths, self.out)

    def test_missing_and_duplicate(self):
        p = self.pages()
        self.reject(p[:-1], "missing chunk")
        self.reject(p + p[:1], "duplicate chunk")

    def test_same_size_corruption(self):
        p = self.pages()
        p[1]["content_base64"] = base64.b64encode(b"X" * CHUNK).decode()
        self.reject(p, "full Git blob hash mismatch")

    def test_metadata_mismatch(self):
        p = self.pages()
        p[1]["blob_sha"] = "2" * 40
        self.reject(p, "mixed metadata")
        p = self.pages()
        p[1]["revision"] = "2" * 40
        self.reject(p, "mixed commit")
        self.reject(self.pages(total_chunks=9), "index or count")
        self.reject(self.pages(chunk_bytes=1), "metadata")
        self.reject(self.pages(index=True), "metadata")

    def test_encoding_path_and_binary_rejections(self):
        self.reject(self.pages(b"a", content_base64="YR=="), "noncanonical")
        self.reject(self.pages(b"a", content_base64="!"), "invalid base64")
        self.reject(self.pages(b"a", content_base64=""), "wrong chunk length")
        self.reject(self.pages(name="problems/a/../x"), "invalid problem-local")
        self.reject(self.pages(b"\xff"), "non-UTF-8")
        self.reject(self.pages(b"\0"), "binary data")
        self.reject(self.pages(b"version https://git-lfs.github.com/spec/v1\n"), "Git LFS")

    def test_multiple_file_guards(self):
        self.reject(self.pages() + self.pages(b"a", "problems/b/x.py"), "one problem")
        self.reject(self.pages() + self.pages(b"a", self.path + "/child"), "collision")
        self.reject(self.pages(b"A" * 300000) + self.pages(b"B" * 240000, "problems/a/b.txt"), "combined source bytes")

    def test_duplicate_json_key(self):
        page = self.write(self.pages(b"a"))[0]
        text = page.read_text()
        page.write_text(text.replace('"index": 0', '"index": 0, "index": 0'))
        with self.assertRaisesRegex(ValueError, "duplicate JSON key"):
            materialize([page], self.out)
        self.assertFalse(self.out.exists())


if __name__ == "__main__":
    unittest.main()
