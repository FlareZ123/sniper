"""Direct-walk validation and compact factorization of all maximum P3 words."""
from collections import Counter
from pathlib import Path

ARCS = (("1", "2"), ("2", "1"), ("2", "3"), ("3", "2"))
CORES = (
    "1123323212", "1132233212", "1312233212", "3112233212",
    "1321321232", "1323121232", "3121321232", "3123121232",
)
SWAP = str.maketrans("13", "31")


def direct_defect(word, observer, target):
    last_target = word.rfind(target)
    height = 0
    heights = []
    for t, agent in enumerate(word):
        height += int(agent == target and t != last_target)
        height -= int(agent == observer)
        heights.append(height)
    suffix = [max(heights[t:]) for t in range(len(word))]
    return sum(h if a in (observer, target) else j
               for a, h, j in zip(word, heights, suffix))


def grammar():
    result = set()
    for p in CORES:
        for middle in ("13", "31"):
            for orient in (False, True):
                stem = p+middle+"2321"
                if orient:
                    stem = stem.translate(SWAP)
                for tail in ("1331", "3113"):
                    word = stem+tail
                    assert word not in result
                    result.add(word)
    return result


if __name__ == "__main__":
    words = grammar()
    assert len(words) == 64
    centers = Counter()
    for word in words:
        assert Counter(word) == Counter({"1": 7, "2": 6, "3": 7})
        assert tuple(direct_defect(word, *arc) for arc in ARCS) == (0, 0, 0, 0)
        centers[tuple(i+1 for i,a in enumerate(word) if a == "2")] += 1
    assert centers == {
        (3, 6, 8, 10, 13, 15): 40,
        (4, 5, 8, 10, 13, 15): 24,
    }
    canonical = {w for w in words if w.endswith("1331")}
    root = Path(__file__).resolve().parents[1]
    author = {line.split()[0] for line in
              (root/"im-results/p3-maximal20-canonical-agent45.txt").read_text().splitlines()}
    independent = {line.split()[1] for line in
                   (root/"im-results/p3-maximal20-direct-agent45.txt").read_text().splitlines()
                   if line.startswith("WORD ")}
    assert canonical == author == independent
    print("PASS 64 distinct grammar words; all four exact defects zero")
    print("PASS all three canonical sets agree: grammar, author DFS, independent DFS")
    print("center-position multiplicities:")
    for positions, count in sorted(centers.items()):
        print(positions, count)
