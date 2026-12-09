"""Exact breadth-first enumeration, independent of the C++ prefix-count checker."""

def extendable(word):
    """Assumes all proper prefixes avoid prohibited squares and 00."""
    n = len(word)
    if n >= 2 and word[-2:] == (0, 0):
        return False
    d = [0, 0, 0]
    for k in range(1, n // 2 + 1):
        d[word[n-k]] += 2
        d[word[n-2*k]] -= 1
        d[word[n-2*k+1]] -= 1
        if k >= 2 and d == [0, 0, 0]:
            return False
    return True

def main():
    words = [()]
    counts = [1]
    for n in range(1, 65):
        previous = words
        words = [w + (c,) for w in words for c in range(3) if extendable(w + (c,))]
        counts.append(len(words))
        print(n, len(words), flush=True)
    assert not words and len(previous) == 2
    for w in previous:
        print(''.join(map(str,w)))
    return counts

if __name__ == '__main__':
    main()
