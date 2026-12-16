#!/usr/bin/env python3
"""Exact finite lower-table test for nonaddable odd-odd hub pairs.

The eliminated hub is normalized to marker 0.  Its four exact odd types
(z=-2 or 4, parity 0 or 1) are tested against all eight retained odd types
at markers 1 and 2.  This is the missing direction in special_pairs88.py.
A PASS covers all orders by the same width-two lower-table induction used
there; a failure is a sufficient-mask obstruction, not automatically a graph
counterexample.
"""
from collections import defaultdict
from itertools import product
from pathlib import Path
import argparse
import json
import subprocess
import sys

import bounded_width2 as low
from marked_ports88 import export, minimize
from retained_hubs88 import run

ELIMINATED = (0, 3, 6, 9)                 # odd marker 0, all (z, parity)
RETAINED = (1, 4, 7, 10, 2, 5, 8, 11)    # odd markers 1 and 2


def write_special_seed(model, cert, stub, type_id, seed_path, binary, model_path, output_path):
    high, _ = run(model, cert, stub, type_id)
    roots = defaultdict(list)
    for family in high.values():
        for h, masks in family.items():
            for mask in masks:
                minimize(roots, h, mask, lambda a, b: not (a & ~b))
    root_rows = sorted((h, mask) for h, masks in roots.items() for mask in masks)
    products = []
    for (h, left), (k, right) in product(root_rows, root_rows):
        products.append((h, k, tuple(
            right if (left >> i) & 1 else 0 for i in range(len(model.S[h]))
        )))
    with seed_path.open("w") as out:
        print(len(root_rows), file=out)
        for h, mask in root_rows:
            print(h, format(mask, "x"), file=out)
        print(len(products), file=out)
        for h, k, rows in products:
            print(h, k, *(format(row, "x") for row in rows), file=out)
        print(0, file=out)  # no special P seeds
        print(0, file=out)  # no special C seeds
    subprocess.run([str(binary), str(model_path), str(seed_path), str(output_path)], check=True)
    return read_special_output(output_path), high, len(root_rows), len(products)


def read_special_output(path):
    with path.open() as source:
        n = int(source.readline())
        roots = [(int(h), int(mask, 16)) for h, mask in
                 (source.readline().split() for _ in range(n))]
        networks = []
        for _ in range(2):  # N and P
            n = int(source.readline())
            for _ in range(n):
                h, k, *rows = source.readline().split()
                networks.append((int(h), int(k), tuple(int(row, 16) for row in rows)))
        n = int(source.readline())  # C, consumed for format validation
        for _ in range(n):
            source.readline()
    return roots, networks


def transfer(model, special_high, root, ordinary_network):
    h, mask = special_high
    k, outer, rows = ordinary_network
    if h + root[0] + k > 5:
        return None
    junction = model.junction(root, h, k)
    middle = 0
    for i in low.bits(mask):
        middle |= junction[i]
    result = 0
    for i in low.bits(middle):
        result |= rows[i]
    return outer, result


def add_lower(families, kind, h, mask):
    rows = families[kind][h]
    if any(not (old & ~mask) for old in rows):
        return False
    rows[:] = [old for old in rows if mask & ~old]
    rows.append(mask)
    return True


def check_pair(model, ordinary_roots, ordinary_networks, special_roots,
               special_networks, retained_high, eliminated_type, retained_type):
    high_rows = [(h, mask) for family in retained_high.values()
                 for h, masks in family.items() for mask in masks]
    close_count = 0
    first_close_failure = None
    for high_row, special_root in product(high_rows, special_roots):
        if high_row[0] + special_root[0] > 5:
            continue
        close_count += 1
        if not model.accept(model.combine(high_row, special_root)):
            first_close_failure = (high_row, special_root)
            break
    if first_close_failure is not None:
        return {
            "eliminated": eliminated_type, "retained": retained_type,
            "status": "CLOSE-FAIL", "close_checks": close_count,
            "witness": repr(first_close_failure),
        }

    special_high = {"N": defaultdict(list), "P": defaultdict(list)}
    seeds = 0
    for left_family, right_family in (
        (special_roots, ordinary_networks),
        (ordinary_roots, special_networks),
    ):
        for high_row, root, network in product(high_rows, left_family, right_family):
            image = transfer(model, high_row, root, network)
            if image is not None:
                add_lower(special_high, "N", *image)
                seeds += 1

    iterations = 0
    final_rows = 0
    for iteration in range(100):
        snapshot = [
            (kind, h, mask)
            for kind, family in special_high.items()
            for h, masks in family.items() for mask in masks
        ]
        changed = False
        failure = None
        for kind, h, mask in snapshot:
            for root in ordinary_roots:
                if h + root[0] <= 5 and not model.accept(model.combine((h, mask), root)):
                    failure = (kind, h, mask, root)
                    break
            if failure is not None:
                break
            for root, network in product(ordinary_roots, ordinary_networks):
                image = transfer(model, (h, mask), root, network)
                if image is not None:
                    changed |= add_lower(special_high, "N", *image)
            for ordinary_kind, family in retained_high.items():
                if kind == "P" and ordinary_kind != "N":
                    continue
                for k, masks in family.items():
                    if h + k > 5:
                        continue
                    for other in masks:
                        degree, combined = model.combine((h, mask), (k, other))
                        result_kind = "N" if kind == ordinary_kind == "N" else "P"
                        changed |= add_lower(special_high, result_kind, degree, combined)
        if failure is not None:
            return {
                "eliminated": eliminated_type, "retained": retained_type,
                "status": "HIGH-LOW-FAIL", "close_checks": close_count,
                "special_seed_transfers": seeds, "iteration": iteration,
                "witness": repr(failure),
            }
        iterations = iteration + 1
        final_rows = sum(len(rows) for family in special_high.values()
                         for rows in family.values())
        if not changed:
            return {
                "eliminated": eliminated_type, "retained": retained_type,
                "status": "PASS", "close_checks": close_count,
                "special_seed_transfers": seeds, "iterations": iterations,
                "final_special_high_low_rows": final_rows,
            }
    return {
        "eliminated": eliminated_type, "retained": retained_type,
        "status": "ROUND-LIMIT", "close_checks": close_count,
        "special_seed_transfers": seeds, "iterations": iterations,
        "final_special_high_low_rows": final_rows,
    }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("certificate", help="Agent14 bounded_width2_d5.json")
    parser.add_argument("--workdir", default=".")
    args = parser.parse_args()
    workdir = Path(args.workdir).resolve()
    workdir.mkdir(parents=True, exist_ok=True)

    model = low.Model(5)
    cert = low.load(args.certificate)
    low.verify(model, cert)
    model_path = workdir / "odd_odd_model88.txt"
    stubs = export(model, cert, str(model_path))
    source_dir = Path(__file__).resolve().parent
    binary = workdir / "special88_odd"
    subprocess.run([
        "g++", "-std=c++17", "-O3",
        str(source_dir / "special88.cpp"), "-o", str(binary)
    ], check=True)

    ordinary_roots = [
        (h, mask) for (h, _), masks in cert[0].items() for mask in masks
    ]
    ordinary_networks = [model.D] + [
        (h, k, rows)
        for family in (cert[2], cert[3])
        for (h, k), masks in family.items() for rows in masks
    ]

    retained_high = {}
    for retained_type in RETAINED:
        retained_high[retained_type], _ = run(
            model, cert, stubs[retained_type], retained_type
        )

    results = []
    for eliminated_type in ELIMINATED:
        seed_path = workdir / f"odd_odd_seed_{eliminated_type}.cert"
        output_path = workdir / f"odd_odd_closure_{eliminated_type}.cert"
        (special_roots, special_networks), _, root_count, product_count = write_special_seed(
            model, cert, stubs[eliminated_type], eliminated_type,
            seed_path, binary, model_path, output_path
        )
        print(
            "ELIMINATED", eliminated_type,
            "special roots", len(special_roots),
            "special networks", len(special_networks),
            "seed roots", root_count, "seed products", product_count,
            flush=True,
        )
        for retained_type in RETAINED:
            result = check_pair(
                model, ordinary_roots, ordinary_networks,
                special_roots, special_networks,
                retained_high[retained_type], eliminated_type, retained_type
            )
            results.append(result)
            print("ODD-ODD", result, flush=True)

    summary = {
        "statement": "All odd-odd nonaddable two-hub pair types, with eliminated marker 0 and retained marker 1 or 2",
        "eliminated_types": list(ELIMINATED),
        "retained_types": list(RETAINED),
        "case_count": len(results),
        "passed": sum(row["status"] == "PASS" for row in results),
        "failed": [row for row in results if row["status"] != "PASS"],
        "cases": results,
        "evidence_class": "exact finite lower-table closure; graph induction remains analytic",
    }
    output = workdir / "odd_odd_pair_results.json"
    output.write_text(json.dumps(summary, indent=2) + "\n")
    print("SUMMARY", json.dumps({
        "case_count": summary["case_count"], "passed": summary["passed"],
        "failed": len(summary["failed"]), "results": str(output),
    }), flush=True)
    if summary["case_count"] != 32 or summary["failed"]:
        raise SystemExit(1)


if __name__ == "__main__":
    main()
