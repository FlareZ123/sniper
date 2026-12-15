#!/usr/bin/env python3
"""Independent exact clause-set audit for the unrestricted W7, q=8 CNF.

The reference side does not call the C++ generator's word enumerator, variable
indexing, or clause construction. It enumerates every proper rim word for
every unordered absent-hub pair and independently builds the exactly-one
legal-guess constraints for every local view. SQLite keeps the 2M+ clause
comparison bounded in memory.
"""
from __future__ import annotations

import argparse
import itertools
import pathlib
import re
import sqlite3
import subprocess
import sys


N = 7
Q = 8
EXPECTED_WORDS = 28 * (5**7 - 5)


def var(site: int, hub: int, left: int, right: int, guess: int) -> int:
    return ((((site * Q + hub) * Q + left) * Q + right) * Q + guess) + 1


def key(literals) -> str:
    return ",".join(map(str, sorted(literals)))


def insert_many(db, table: str, rows) -> None:
    db.executemany(
        f"INSERT OR IGNORE INTO {table}(clause) VALUES (?)",
        ((key(row),) for row in rows),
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
        db.execute("CREATE TABLE expected(clause TEXT PRIMARY KEY) WITHOUT ROWID")
        db.execute("CREATE TABLE actual(clause TEXT PRIMARY KEY) WITHOUT ROWID")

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
                        local_rows.append([var(site, hub, left, right, x)
                                           for x in legal])
                        local_rows.extend(
                            [-var(site, hub, left, right, x),
                             -var(site, hub, left, right, y)]
                            for x, y in itertools.combinations(legal, 2)
                        )
        insert_many(db, "expected", local_rows)

        # Independently enumerate all cyclically proper words over Q\\{h,k}.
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
                        clause.append(var(site, hub, left, right, colour))
                        clause.append(var(site, partner, left, right, colour))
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

        expected_count = db.execute(
            "SELECT COUNT(*) FROM expected"
        ).fetchone()[0]
        actual_count = db.execute(
            "SELECT COUNT(*) FROM actual"
        ).fetchone()[0]
        if expected_count != actual_count:
            raise AssertionError(
                f"clause count mismatch: reference={expected_count}, C++={actual_count}"
            )
        missing = db.execute(
            "SELECT e.clause FROM expected e "
            "LEFT JOIN actual a ON a.clause=e.clause "
            "WHERE a.clause IS NULL LIMIT 1"
        ).fetchone()
        extra = db.execute(
            "SELECT a.clause FROM actual a "
            "LEFT JOIN expected e ON e.clause=a.clause "
            "WHERE e.clause IS NULL LIMIT 1"
        ).fetchone()
        if missing or extra:
            raise AssertionError(f"clause-set mismatch: missing={missing}, extra={extra}")

        with witness.open(encoding="ascii") as f:
            witness_lines = sum(1 for _ in f)
        if witness_lines != nclauses:
            raise AssertionError(
                f"witness lines {witness_lines} != distinct clauses {nclauses}"
            )
        db.close()

    print(
        "PASS: exact unrestricted W7 CNF clause-set equality; "
        f"{world_count:,} pair-word obligations; "
        f"{expected_count:,} distinct clauses; {nvars:,} variables."
    )
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except Exception as exc:
        print(f"FAIL: {exc}", file=sys.stderr)
        raise
