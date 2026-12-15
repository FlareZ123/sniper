#!/usr/bin/env python3
"""Independent exact clause-set audit for the unrestricted W7, q=8 CNF.

The reference side does not call the C++ generator's word enumerator, variable
indexing, or clause construction. It enumerates every proper rim word for
every unordered absent-hub pair and independently builds the exactly-one
legal-guess constraints for every local view. It also decodes every witness
record and checks that Lean's witness formula and the DIMACS CNF coincide.
SQLite keeps the 2M+ clause comparison bounded in memory.
"""
from __future__ import annotations

import argparse
import itertools
import pathlib
import sqlite3
import subprocess
import sys

N = 7
Q = 8
EXPECTED_WORDS = 28 * (5**7 - 5)


def var(site: int, hub: int, left: int, right: int, guess: int) -> int:
    """DIMACS 1-based id; Lean's atom is exactly this value minus one."""
    return ((((site * Q + hub) * Q + left) * Q + right) * Q + guess) + 1


def key(literals) -> str:
    return ",".join(map(str, sorted(literals)))


def insert_many(db, table: str, rows) -> None:
    db.executemany(
        f"INSERT INTO {table}(clause) VALUES (?)",
        ((key(row),) for row in rows),
    )


def witness_clause(line: str):
    fields = line.split()
    if not fields:
        raise AssertionError("empty witness record")
    kind, *raw = fields
    values = [int(x) for x in raw]
    if kind == "w" and len(values) == 3:
        hub, partner, encoded = values
        if not (0 <= hub < partner < Q and 0 <= encoded < Q**N):
            raise AssertionError(f"invalid world witness: {line}")
        word = [(encoded // (Q**i)) % Q for i in range(N)]
        if any(word[i] == word[(i + 1) % N] for i in range(N)):
            raise AssertionError(f"improper rim word in witness: {line}")
        if hub in word or partner in word:
            raise AssertionError(f"hub occurs on rim in witness: {line}")
        clause = []
        for site in range(N):
            left, right, colour = (
                word[(site - 1) % N], word[(site + 1) % N], word[site]
            )
            clause.extend((
                var(site, hub, left, right, colour),
                var(site, partner, left, right, colour),
            ))
        return clause
    if kind == "d" and len(values) == 4:
        site, hub, left, right = values
        if not (0 <= site < N and 0 <= hub < Q and
                0 <= left < Q and 0 <= right < Q and
                left != hub and right != hub):
            raise AssertionError(f"invalid domain witness: {line}")
        return [
            var(site, hub, left, right, x)
            for x in range(Q) if x != hub and x != left and x != right
        ]
    if kind == "m" and len(values) == 6:
        site, hub, left, right, x, y = values
        if not (0 <= site < N and 0 <= hub < Q and
                0 <= left < Q and 0 <= right < Q and
                left != hub and right != hub and
                0 <= x < y < Q and
                x not in (hub, left, right) and
                y not in (hub, left, right)):
            raise AssertionError(f"invalid mutex witness: {line}")
        return [
            -var(site, hub, left, right, x),
            -var(site, hub, left, right, y),
        ]
    raise AssertionError(f"unrecognized witness record: {line}")


def assert_same(db, left: str, right: str) -> None:
    missing = db.execute(
        f"SELECT l.clause FROM {left} l "
        f"LEFT JOIN {right} r ON r.clause=l.clause "
        f"WHERE r.clause IS NULL LIMIT 1"
    ).fetchone()
    extra = db.execute(
        f"SELECT r.clause FROM {right} r "
        f"LEFT JOIN {left} l ON l.clause=r.clause "
        f"WHERE l.clause IS NULL LIMIT 1"
    ).fetchone()
    if missing or extra:
        raise AssertionError(
            f"{left}/{right} differ: missing={missing}, extra={extra}"
        )


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--source", required=True, type=pathlib.Path)
    parser.add_argument("--work", required=True, type=pathlib.Path)
    args = parser.parse_args()
    args.work.mkdir(parents=True, exist_ok=True)

    binary = args.work / "w7gen"
    cnf = args.work / "cert-1-127.cnf"
    witness = args.work / "cert-1-127.wit"
    stderr = args.work / "generator.stderr"
    subprocess.run(
        ["g++", "-O3", "-std=c++20", "-Wall", "-Wextra",
         str(args.source), "-o", str(binary)],
        check=True,
    )
    with stderr.open("w", encoding="utf-8") as err:
        subprocess.run(
            [str(binary), "1", "7", "127"],
            cwd=args.work,
            stdout=subprocess.DEVNULL,
            stderr=err,
            check=True,
        )

    with cnf.open(encoding="ascii") as f:
        header = f.readline().split()
        if len(header) != 4 or header[:2] != ["p", "cnf"]:
            raise AssertionError(f"bad DIMACS header: {header}")
        nvars, nclauses = map(int, header[2:])
        if nvars != N * Q**4:
            raise AssertionError(f"expected 28672 variables, got {nvars}")
        db = sqlite3.connect(args.work / "w7-audit.sqlite")
        db.execute("PRAGMA journal_mode=OFF")
        db.execute("PRAGMA synchronous=OFF")
        db.execute("PRAGMA temp_store=FILE")
        for table in ("expected", "actual", "witness"):
            db.execute(
                f"CREATE TABLE {table}(clause TEXT PRIMARY KEY) WITHOUT ROWID"
            )

        actual_rows = []
        parsed = 0
        for line_no, line in enumerate(f, 2):
            tokens = [int(x) for x in line.split()]
            if not tokens or tokens[-1] != 0:
                raise AssertionError(f"malformed clause at line {line_no}")
            literals = tokens[:-1]
            if not literals or any(abs(x) > nvars for x in literals):
                raise AssertionError(f"empty/out-of-range clause at line {line_no}")
            if len(set(literals)) != len(literals):
                raise AssertionError(f"duplicate literal at line {line_no}")
            actual_rows.append((key(literals),))
            parsed += 1
            if len(actual_rows) == 20000:
                db.executemany("INSERT INTO actual(clause) VALUES (?)", actual_rows)
                actual_rows.clear()
        if actual_rows:
            db.executemany("INSERT INTO actual(clause) VALUES (?)", actual_rows)
        db.commit()
        if parsed != nclauses:
            raise AssertionError(f"header says {nclauses} clauses, parsed {parsed}")

        # Independently encode exactly one legal output for every local view.
        local_rows = []
        for site in range(N):
            for hub in range(Q):
                for left in range(Q):
                    if left == hub:
                        continue
                    for right in range(Q):
                        if right == hub:
                            continue
                        legal = [x for x in range(Q)
                                 if x != hub and x != left and x != right]
                        local_rows.append([
                            var(site, hub, left, right, x) for x in legal
                        ])
                        local_rows.extend(
                            [-var(site, hub, left, right, x),
                             -var(site, hub, left, right, y)]
                            for x, y in itertools.combinations(legal, 2)
                        )
        insert_many(db, "expected", local_rows)

        # Independently enumerate every proper word on the six non-hub colours.
        world_count = 0
        pair_rows = []
        for hub, partner in itertools.combinations(range(Q), 2):
            colours = [x for x in range(Q) if x != hub and x != partner]

            def visit(prefix):
                nonlocal world_count
                if len(prefix) == N:
                    if prefix[-1] == prefix[0]:
                        return
                    world_count += 1
                    clause = []
                    for site in range(N):
                        left = prefix[(site - 1) % N]
                        right = prefix[(site + 1) % N]
                        colour = prefix[site]
                        clause.extend((
                            var(site, hub, left, right, colour),
                            var(site, partner, left, right, colour),
                        ))
                    pair_rows.append(clause)
                    if len(pair_rows) == 10000:
                        insert_many(db, "expected", pair_rows)
                        pair_rows.clear()
                    return
                for colour in colours:
                    if not prefix or colour != prefix[-1]:
                        visit(prefix + [colour])

            visit([])
        if pair_rows:
            insert_many(db, "expected", pair_rows)
        db.commit()
        if world_count != EXPECTED_WORDS:
            raise AssertionError(
                f"reference enumerated {world_count}, expected {EXPECTED_WORDS}"
            )

        # Reconstruct the Lean Witness.clause formula from every .wit record.
        witness_rows = []
        witness_count = 0
        with witness.open(encoding="ascii") as wf:
            for line_no, line in enumerate(wf, 1):
                line = line.strip()
                if not line:
                    continue
                witness_rows.append(witness_clause(line))
                witness_count += 1
                if len(witness_rows) == 10000:
                    insert_many(db, "witness", witness_rows)
                    witness_rows.clear()
        if witness_rows:
            insert_many(db, "witness", witness_rows)
        db.commit()
        if witness_count != nclauses:
            raise AssertionError(
                f"{witness_count} witness records != {nclauses} CNF clauses"
            )

        counts = {
            table: db.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
            for table in ("expected", "actual", "witness")
        }
        if len(set(counts.values())) != 1:
            raise AssertionError(f"distinct clause counts differ: {counts}")
        assert_same(db, "expected", "actual")
        assert_same(db, "actual", "witness")
        db.close()
        (args.work / "w7-audit.sqlite").unlink()

    print(
        "PASS: exact three-way clause-set equality (independent reference, "
        "C++ DIMACS, and Lean witness records); "
        f"{world_count:,} pair-word obligations; "
        f"{counts['expected']:,} distinct clauses; {nvars:,} variables."
    )
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        raise
