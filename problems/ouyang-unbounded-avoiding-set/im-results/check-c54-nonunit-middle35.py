#!/usr/bin/env python3
"""Exact small certificates for nonunit three-step middles at cyclic order54."""
import itertools
import json


def require(condition, message):
    if not condition:
        raise ValueError(message)


def private_score(mask, n):
    full = (1 << n)-1
    def rot(d):
        return ((mask >> d) | (mask << (n-d))) & full if d else mask
    empty = ~(mask | rot(1) | rot(3)) & full
    private = mask & (~(rot(1) | rot(3))
                      | ~(rot(n-1) | rot(2))
                      | ~(rot(n-3) | rot(n-2)))
    return mask.bit_count()+empty.bit_count()+private.bit_count()


def order18_complements():
    n = 18
    full = (1 << n)-1
    tested = 0
    optimal = []
    for left in itertools.combinations(range(n), 10):
        tested += 1
        mask = sum(1 << x for x in left)
        if private_score(mask, n) != 20:
            continue
        choices = {a: [] for a in left}
        empty = []
        for d in range(n):
            hits = [(d+s) % n for s in (0, 1, 3) if mask >> ((d+s) % n) & 1]
            if not hits:
                empty.append(d)
            elif len(hits) == 1:
                choices[hits[0]].append(d)
        require(not empty, "unexpected empty translate at occupancy20")
        require(all(len(v) == 1 for v in choices.values()),
                "the optimal right set is not uniquely determined")
        right = sorted(v[0] for v in choices.values())
        require(len(right) == len(set(right)) == 10, "wrong right set")
        right_mask = sum(1 << d for d in right)
        complement = full ^ right_mask
        subset = complement
        maximum = -1
        subset_count = 0
        while True:
            maximum = max(maximum, private_score(subset, n))
            subset_count += 1
            if subset == 0:
                break
            subset = (subset-1) & complement
        require(subset_count == 256, "incomplete complementary-subset coverage")
        require(maximum <= 18, "a complementary support permits positive surplus")
        optimal.append({"A_mask": mask, "D_mask": right_mask,
                        "complement_subsets": subset_count,
                        "maximum_complement_score": maximum})
    require(tested == 43758 and len(optimal) == 9, "unexpected complete census")
    return {"left_sets_checked": tested, "optimal_pairs": optimal}


def order27_private_bound():
    edges = []
    for state in range(64):
        outgoing = []
        for new_bit in (0, 1):
            z = state | (new_bit << 6)
            bit = lambda i: (z >> i) & 1
            c = bit(3)
            private = c and (not (bit(4) or bit(6))
                             or not (bit(2) or bit(5))
                             or not (bit(0) or bit(1)))
            reward = c + (not (c or bit(4) or bit(6))) + private
            outgoing.append((z >> 1, int(reward), int(private)))
        edges.append(outgoing)
    infinity = 1000
    minima = [infinity] * 31
    for origin in range(64):
        current = [[infinity] * 31 for _ in range(64)]
        current[origin][0] = 0
        for length in range(27):
            following = [[infinity] * 31 for _ in range(64)]
            for state in range(64):
                for target, reward, private in edges[state]:
                    for score in range(31-reward):
                        old = current[state][score]
                        if old < infinity:
                            following[target][score+reward] = min(
                                following[target][score+reward], old+private)
            current = following
        for score in range(31):
            minima[score] = min(minima[score], current[origin][score])
    require(minima[29] == 13 and minima[30] == 15,
            "private-point minima disagree")
    return {"origins_checked": 64, "closed_walk_length": 27,
            "minimum_private_at_W29": minima[29],
            "minimum_private_at_W30": minima[30]}


if __name__ == "__main__":
    print(json.dumps({"status": "PASS", "order18": order18_complements(),
                      "order27": order27_private_bound()}, indent=2, sort_keys=True))
