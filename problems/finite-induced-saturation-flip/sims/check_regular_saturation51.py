#!/usr/bin/env python3
"""Exact arithmetic regression for the regular-target host-order lemma."""


def main() -> None:
    checked = 0
    for h in range(5, 401):
        for k in range(2, h - 2):
            assert (k + 1) + (h - k) == h + 1
            edge_orders = {2 * k + 4 - 2 * eps for eps in (0, 1)}
            nonedge_orders = {2 * k - 2 - 2 * eta for eta in (0, 1)}
            assert edge_orders.isdisjoint(nonedge_orders), (h, k, edge_orders, nonedge_orders)
            for eps in (0, 1):
                for eta in (0, 1):
                    edge_rhs = h - 2 + 2 * eps
                    nonedge_rhs = h + 2 + 2 * eta
                    assert edge_rhs <= h < h + 2 <= nonedge_rhs
                    checked += 1
    print(f"PASS: {checked:,} exact (h,k,epsilon,eta) cases; edge/nonedge order sets disjoint")


if __name__ == "__main__":
    main()
