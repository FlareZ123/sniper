#!/usr/bin/env python3
"""Parity feasibility for a fixed inactive set in the grounded-L interface CSP.

This does not choose the inactive set and is not a 3-coloring algorithm.
It checks whether a proposed set of boundary vertices colored A is
independent and whether the remaining signed XOR constraints are consistent.
When statuses and active B/C bits come from a fixed proper coloring of
G-N[v], success is equivalent to extending that coloring to N[v].
"""

from __future__ import annotations

from dataclasses import dataclass


@dataclass
class ParityDSU:
    """Disjoint-set union with xor-to-parent potentials."""

    parent: list[int]
    size: list[int]
    xor_to_parent: list[int]

    @classmethod
    def create(cls, count: int) -> "ParityDSU":
        return cls(list(range(count)), [1] * count, [0] * count)

    def find(self, item: int) -> tuple[int, int]:
        parent = self.parent[item]
        if parent == item:
            return item, 0
        root, parity = self.find(parent)
        self.xor_to_parent[item] ^= parity
        self.parent[item] = root
        return root, self.xor_to_parent[item]

    def constrain(self, left: int, right: int, parity: int) -> bool:
        """Impose value[left] XOR value[right] == parity."""
        root_l, xor_l = self.find(left)
        root_r, xor_r = self.find(right)
        if root_l == root_r:
            return (xor_l ^ xor_r) == parity
        link_parity = xor_l ^ xor_r ^ parity
        if self.size[root_l] < self.size[root_r]:
            self.parent[root_l] = root_r
            self.xor_to_parent[root_l] = link_parity
            self.size[root_r] += self.size[root_l]
        else:
            self.parent[root_r] = root_l
            self.xor_to_parent[root_r] = link_parity
            self.size[root_l] += self.size[root_r]
        return True

    def assignment(self) -> list[int]:
        """Return one satisfying bit assignment for every DSU variable."""
        values = []
        root_values: dict[int, int] = {}
        for item in range(len(self.parent)):
            root, parity = self.find(item)
            root_values.setdefault(root, 0)
            values.append(parity ^ root_values[root])
        return values


def check_fixed_inactive_set(
    component_count: int,
    boundary_count: int,
    inactive: set[int],
    forced_inactive: set[int],
    forced_active: set[int],
    incidence: dict[int, list[tuple[int, int]]],
    boundary_edges: list[tuple[int, int]],
    active_bit_pins: dict[int, int] | None = None,
) -> tuple[bool, list[int] | None]:
    """Check a proposed inactive set and return component/active bits.

    Boundary vertices are indexed 0..boundary_count-1. Component vertices
    occupy 0..component_count-1 in the DSU; boundary bit w is at
    component_count+w. An incidence pair (i, side) uses side 0 for P and
    side 1 for Q. Side 2 means the outside vertex sees both sides and is
    therefore forced inactive.
    """
    active_bit_pins = active_bit_pins or {}
    all_boundary = set(range(boundary_count))
    if not inactive <= all_boundary:
        return False, None
    if not forced_inactive <= inactive:
        return False, None
    if inactive & forced_active:
        return False, None

    for left, right in boundary_edges:
        if left in inactive and right in inactive:
            return False, None

    dsu = ParityDSU.create(component_count + boundary_count + 1)
    zero = component_count + boundary_count

    for w in all_boundary - inactive:
        bit_vertex = component_count + w
        for component, side in incidence.get(w, []):
            if side == 2:
                return False, None
            if side not in (0, 1) or not (0 <= component < component_count):
                raise ValueError("invalid component incidence")
            # b_w XOR o_i = 1-side
            if not dsu.constrain(bit_vertex, component, 1 - side):
                return False, None
        if w in active_bit_pins:
            pin = active_bit_pins[w]
            if pin not in (0, 1):
                raise ValueError("active bit pins must be 0 or 1")
            if not dsu.constrain(bit_vertex, zero, pin):
                return False, None

    for left, right in boundary_edges:
        if left not in inactive and right not in inactive:
            # Adjacent active vertices must have opposite B/C bits.
            if not dsu.constrain(
                component_count + left, component_count + right, 1
            ):
                return False, None

    return True, dsu.assignment()


def check_fixed_coloring_extension(
    component_count: int,
    boundary_colors: list[int],
    incidence: dict[int, list[tuple[int, int]]],
) -> tuple[bool, list[int | None]]:
    """Test extension of a fixed residual coloring.

    Colors are 0=A=c(v), 1=B, 2=C. Incidence sides are 0=P, 1=Q,
    or 2=both sides. For an active vertex of B/C-bit b, each touched
    component requires orientation o_i = b XOR (1-side).
    """
    orientations: list[int | None] = [None] * component_count
    for w, color in enumerate(boundary_colors):
        if color not in (0, 1, 2):
            raise ValueError("colors must be 0 (A), 1 (B), or 2 (C)")
        if color == 0:
            continue
        bit = color - 1
        for component, side in incidence.get(w, []):
            if side == 2:
                return False, orientations
            if side not in (0, 1) or not (0 <= component < component_count):
                raise ValueError("invalid component incidence")
            required = bit ^ (1 - side)
            if orientations[component] is None:
                orientations[component] = required
            elif orientations[component] != required:
                return False, orientations
    return True, orientations


def _self_test() -> None:
    # One active vertex touching two components with equal side labels:
    # their orientations must agree.
    ok, values = check_fixed_inactive_set(
        component_count=2,
        boundary_count=1,
        inactive=set(),
        forced_inactive=set(),
        forced_active=set(),
        incidence={0: [(0, 0), (1, 0)]},
        boundary_edges=[],
    )
    assert ok and values is not None
    assert values[0] == values[1]

    # A parity-odd cycle is inconsistent.
    dsu = ParityDSU.create(3)
    assert dsu.constrain(0, 1, 0)
    assert dsu.constrain(1, 2, 0)
    assert not dsu.constrain(2, 0, 1)

    # The boundary edge between two active vertices imposes opposite bits.
    ok, values = check_fixed_inactive_set(
        component_count=0,
        boundary_count=2,
        inactive=set(),
        forced_inactive=set(),
        forced_active=set(),
        incidence={},
        boundary_edges=[(0, 1)],
    )
    assert ok and values is not None
    assert values[0] != values[1]

    # Fixed residual-coloring extension: same-side active vertices must\n    # demand the same component orientation.\n    ok, orientations = check_fixed_coloring_extension(\n        component_count=1, boundary_colors=[1, 1],\n        incidence={0: [(0, 0)], 1: [(0, 0)]},\n    )\n    assert ok and orientations == [1]\n    ok, _ = check_fixed_coloring_extension(\n        component_count=1, boundary_colors=[1, 2],\n        incidence={0: [(0, 0)], 1: [(0, 0)]},\n    )\n    assert not ok\n    ok, _ = check_fixed_coloring_extension(\n        component_count=1, boundary_colors=[1], incidence={0: [(0, 2)]}\n    )\n    assert not ok\n\n    # Adjacent inactive vertices are forbidden.
    ok, _ = check_fixed_inactive_set(
        component_count=0,
        boundary_count=2,
        inactive={0, 1},
        forced_inactive=set(),
        forced_active=set(),
        incidence={},
        boundary_edges=[(0, 1)],
    )
    assert not ok


if __name__ == "__main__":
    _self_test()
    print("PASS: fixed-inactive-set parity checks")
