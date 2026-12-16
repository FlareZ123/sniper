"""Exhaustive exact regression for the EKS Lemma 3.3 binary-word bijection."""
from itertools import combinations, product
from math import comb


def dyck(n):
    if n == 0:
        return [""]
    out = []
    for left_size in range(n):
        for left in dyck(left_size):
            for right in dyck(n - 1 - left_size):
                out.append("1" + left + "0" + right)
    return out


def block_codes(a):
    codes = ["1" + p + "0" for p in dyck(a - 1)]
    if a == 1:
        codes.append("01")
    return codes


def cyclic_compositions(d, k):
    for cuts in combinations(range(d), k):
        blocks = []
        for i, start in enumerate(cuts):
            end = cuts[(i + 1) % k]
            size = (end - start) % d
            if size == 0:
                size = d
            blocks.append((start, size))
        yield cuts, blocks


def encode(d, blocks, codes):
    pairs = [None] * d
    for (start, size), code in zip(blocks, codes):
        assert len(code) == 2 * size
        for j in range(size):
            pairs[(start + j) % d] = code[2*j:2*j+2]
    assert all(pair is not None for pair in pairs)
    return "".join(pairs)


def is_dyck(word):
    height = 0
    for bit in word:
        height += 1 if bit == "1" else -1
        if height < 0:
            return False
    return height == 0


def decode(word):
    d = len(word) // 2
    heights = [0]
    for bit in word:
        heights.append(heights[-1] + (1 if bit == "1" else -1))
    assert heights[-1] == 0
    minimum = min(heights[:-1])
    even_minima = [j for j in range(0, 2*d, 2) if heights[j] == minimum]
    if even_minima:
        cuts = even_minima
    else:
        cuts = [j for j in range(0, 2*d, 2) if heights[j] == minimum + 1]
    assert cuts
    blocks, codes = [], []
    for i, start in enumerate(cuts):
        end = cuts[(i + 1) % len(cuts)]
        length = (end - start) % (2*d)
        if length == 0:
            length = 2*d
        code = "".join(word[(start+j) % (2*d)] for j in range(length))
        if code == "01":
            blocks.append((start // 2, 1))
            codes.append(code)
        else:
            assert code[0] == "1" and code[-1] == "0", (word, cuts, code)
            assert is_dyck(code[1:-1]), (word, cuts, code)
            blocks.append((start // 2, length // 2))
            codes.append(code)
    return tuple(start // 2 for start in cuts), blocks, codes


def main():
    for d in range(1, 9):
        image = {}
        objects = 0
        for k in range(1, d + 1):
            for cuts, blocks in cyclic_compositions(d, k):
                choices = [block_codes(size) for _, size in blocks]
                for codes in product(*choices):
                    word = encode(d, blocks, codes)
                    objects += 1
                    assert word not in image, (d, word, image.get(word), (cuts, codes))
                    image[word] = (cuts, codes)
                    got_cuts, got_blocks, got_codes = decode(word)
                    assert got_cuts == tuple(cuts), (d, word, cuts, got_cuts)
                    assert got_codes == tuple(codes), (d, word, codes, got_codes)
        expected = comb(2*d, d)
        assert objects == expected, (d, objects, expected)
        assert len(image) == expected
        print(f"d={d}: bijection verified on {expected} balanced binary words")


if __name__ == "__main__":
    main()
