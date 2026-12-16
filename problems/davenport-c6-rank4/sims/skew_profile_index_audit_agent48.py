#!/usr/bin/env python3
"""Audit the Q0 omission in the balanced-skew 86-profile coefficient key."""
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent
DATA = HERE / "skew_three_values135.json"
E = (4, 5, 8, 10)
U = tuple(g for g in range(4, 16) if g not in E)


def hit(v, g):
    return ((v & g).bit_count() & 1) == 1


def toggle(q, g):
    if g in q:
        q.remove(g)
    else:
        q.add(g)


def profiles_from_data():
    data = json.loads(DATA.read_text())
    certs = (
        list(data["same"].values())
        + list(data["cross"].values())
        + [data["same_opposite"], data["cross_opposite"]]
        + list(data["parametric"])
    )
    profiles = set()
    for cert in certs:
        q0 = tuple(cert.get("Q", (6, 7)))
        for v, d, _ in cert["rows"]:
            profiles.add((int(v), tuple(map(int, d)), q0))
    return sorted(profiles)


def audit():
    profiles = profiles_from_data()
    legacy_columns = set()
    selection_columns = set()
    collision = {}
    for v, d, q0 in profiles:
        q = set(q0)
        for g in U:
            if hit(v, g):
                toggle(q, g)
        for w in range(16):
            gap = sum(1 - 2 * int(g in q) for g in U if hit(w, g))
            gap += sum(1 - 2 * d[i] for i, g in enumerate(E) if hit(w, g))
            assert gap >= 0
            if gap:
                continue
            e = tuple(1 - d[i] if hit(w, E[i]) else d[i] for i in range(4))
            s = sum(e)
            if s < -1:
                continue
            assert s <= 1
            state = v ^ w
            q_after = set(q0)
            for g in U:
                if hit(state, g):
                    toggle(q_after, g)
            q_after = tuple(sorted(q_after))
            for a in range(s + 2):
                for b in range(s + 2 - a):
                    for c in range(s + 2 - a - b):
                        old_key = (state, s, a, b, c)
                        new_key = (q_after, s, a, b, c)
                        legacy_columns.add(old_key)
                        selection_columns.add(new_key)
                        collision.setdefault(old_key, set()).add(q_after)

    witness_key = (9, 0, 0, 0, 0)
    witness_selections = collision[witness_key]
    assert len(profiles) == 86, len(profiles)
    assert len(legacy_columns) == 60, len(legacy_columns)
    assert len(selection_columns) == 85, len(selection_columns)
    assert witness_selections == {(6, 12, 14), (6, 7, 14)}, witness_selections
    print("PASS: 86 source profiles; 60 legacy columns; 85 selection-aware columns.")
    print("PASS: legacy key (9,0,0,0,0) aliases selections (6,12,14) and (6,7,14).")


if __name__ == "__main__":
    audit()
