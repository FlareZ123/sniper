#!/usr/bin/env python3
"""Finite closure certificate for ternary clean-word substitution rigidity.

Generate a fixed 81-state packet for offsets 0,1,3,9; verify that packet with
independent literal bipartite graph construction. No external dependencies.
The verification mode does not import or call the generation transition rule.
"""
import argparse
import collections
import hashlib
import json
from pathlib import Path

OFFSETS = (0, 1, 3, 9)
WIDTH = 9
START = ((3,), 1, False)


def generation_append_legal(word, symbol):
    n = len(word)
    if symbol == 2:
        return True
    neighbors = [n-s for s in OFFSETS if s <= n
                 and (symbol if s == 0 else word[n-s]) in (2, 3)]
    if len(neighbors) > 1:
        return False
    if not neighbors or neighbors[0] == n:
        return True
    i = neighbors[0]
    return not any(i+s < n and word[i+s] in (1, 3) for s in OFFSETS)


def successor(state, symbol):
    word, phase, bad = state
    return ((word + (symbol,))[-WIDTH:], (phase + 1) % 3,
            bad or (phase == 1 and symbol != 2)
                or (phase == 2 and symbol != 1))


def generate():
    todo = collections.deque([START])
    seen = {START}
    while todo:
        state = todo.popleft()
        for symbol in (1, 2):
            if generation_append_legal(state[0], symbol):
                nxt = successor(state, symbol)
                if nxt not in seen:
                    seen.add(nxt)
                    todo.append(nxt)
    return {
        "version": 1,
        "statement": "Every legal clean word for {0,1,3,9} has gap length 0 mod 3 and interior symbols 2 at 1 mod 3, 1 at 2 mod 3.",
        "offsets": list(OFFSETS),
        "width": WIDTH,
        "state_fields": ["suffix", "next_position_mod_3", "bad_phase_seen"],
        "initial_state": [[3], 1, False],
        "states": [[list(w), phase, bad] for w, phase, bad in sorted(seen)],
    }


def literal_legal(word):
    # Enumerate literal occupied vertices and edges; this does not use the
    # generation append test or an incremental degree calculation.
    left = [i for i, symbol in enumerate(word) if symbol in (1, 3)]
    right = [i for i, symbol in enumerate(word) if symbol in (2, 3)]
    edges = [(i, j) for i in left for j in right if i-j in OFFSETS]
    return (all(sum(a == i for a, _ in edges) <= 1 for i in left)
            and all(sum(b == j for _, b in edges) <= 1 for j in right))


def verify(packet):
    assert packet["version"] == 1
    assert packet["offsets"] == list(OFFSETS) and packet["width"] == WIDTH
    assert packet["initial_state"] == [[3], 1, False]
    states = {(tuple(row[0]), row[1], row[2]) for row in packet["states"]}
    assert len(states) == len(packet["states"]) and START in states
    transitions = 0
    terminal_states = []
    for word, phase, bad in states:
        assert 1 <= len(word) <= WIDTH
        assert all(symbol in (1, 2) for symbol in word[1:])
        assert word[0] in (1, 2, 3)
        assert type(phase) is int and phase in (0, 1, 2)
        assert type(bad) is bool
        assert literal_legal(word)
        for symbol in (1, 2):
            extended = word + (symbol,)
            if not literal_legal(extended):
                continue
            # Reconstruct the state update directly, rather than call the
            # generator's successor function.
            suffix = extended[max(0, len(extended)-9):]
            next_phase = (phase + 1) % 3
            next_bad = bad or (phase == 1 and symbol == 1) or (phase == 2 and symbol == 2)
            assert (suffix, next_phase, next_bad) in states, (word, phase, bad, symbol)
            transitions += 1
        if literal_legal(word + (3,)):
            assert phase == 0 and not bad, (word, phase, bad)
            terminal_states.append([list(word), phase, bad])
    return {
        "verified_states": len(states),
        "verified_binary_transitions": transitions,
        "terminal_states": sorted(terminal_states),
        "terminal_state_count": len(terminal_states),
        "all_legal_terminal_extensions_have_phase_zero_and_no_bad_symbol": True,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--verify", type=Path)
    parser.add_argument("--output", type=Path, default=Path("ternary_substitution113.json"))
    args = parser.parse_args()
    if args.verify:
        raw = args.verify.read_bytes()
        report = verify(json.loads(raw))
        report["packet_sha256"] = hashlib.sha256(raw).hexdigest()
        print(json.dumps(report, indent=2))
        return
    packet = generate()
    raw = (json.dumps(packet, separators=(",", ":")) + "\n").encode()
    args.output.write_bytes(raw)
    report = verify(packet)
    report["packet_sha256"] = hashlib.sha256(raw).hexdigest()
    report["packet_bytes"] = len(raw)
    report_path = args.output.with_name(args.output.stem + "_report.json")
    report_path.write_text(json.dumps(report, indent=2) + "\n")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
