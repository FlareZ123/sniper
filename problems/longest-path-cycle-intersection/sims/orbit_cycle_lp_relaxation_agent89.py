"""Necessary-constraint LP relaxation for the residual 8-site orbit.

This is deliberately only a relaxation, not a graph-realizability test.
It imposes all unambiguous simple-cycle inequalities in the 8-site red/blue
track multigraph, red/blue circumference equality, the endpoint-rotation tail
rows, the two-arc core bound, and the individual blue-track replacement
inequalities. The ambiguous 2-cycles formed by duplicate copies of a common
pair are omitted: that pair may be a single shared edge, and these inequalities
are not needed for the dual bound. It uses no
circumference upper/lower bound and no lower bound on Delta.

Variables are continuous, so this is an LP relaxation of the integer weight
problem. A feasible LP point is not a graph and does not prove existence.
Infeasibility or a rigorous lower bound on Delta, however, can exclude the
corresponding necessary-constraint branch. SciPy is required.
"""

import numpy as np
from fractions import Fraction
import json
from pathlib import Path
from scipy.optimize import linprog

RED = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (6, 7), (7, 0)]
BLUE = [(0, 1), (1, 6), (6, 7), (7, 5), (5, 3), (3, 4), (4, 2), (2, 0)]


def edge(e):
    return tuple(sorted(e))


GROUPS = sorted({edge(e) for e in RED + BLUE})
INDEX = {e: i for i, e in enumerate(GROUPS)}

# Per-tail red-only adjacent track groups from the endpoint-rotation table.
ADJACENT = {
    edge((0, 1)): ((edge((7, 0)), edge((1, 2))), (edge((7, 0)), edge((1, 2)))),
    edge((1, 2)): ((), (edge((2, 3)),)),
    edge((2, 3)): ((edge((1, 2)),), (edge((1, 2)),)),
    edge((3, 4)): ((edge((2, 3)), edge((4, 5))), (edge((2, 3)), edge((4, 5)))),
    edge((4, 5)): ((), (edge((5, 6)),)),
    edge((5, 6)): ((edge((4, 5)),), (edge((4, 5)),)),
    edge((6, 7)): ((edge((5, 6)), edge((7, 0))), (edge((5, 6)), edge((7, 0)))),
    edge((7, 0)): ((), ()),
}


def simple_cycles(multiedges, blue_ids):
    """Enumerate connected 2-regular subsets, omitting ambiguous common-pair 2-cycles."""
    result = []
    m = len(multiedges)
    for mask in range(1, 1 << m):
        ids = [i for i in range(m) if (mask >> i) & 1]
        if len(ids) < 2 or len(ids) > 8 or set(ids) == blue_ids:
            continue
        degree = [0] * 8
        adjacency = [[] for _ in range(8)]
        for i in ids:
            u, v, _kind, _group = multiedges[i]
            degree[u] += 1
            degree[v] += 1
            adjacency[u].append(v)
            adjacency[v].append(u)
        vertices = [v for v, d in enumerate(degree) if d]
        if len(vertices) < 2 or any(degree[v] != 2 for v in vertices):
            continue
        seen = {vertices[0]}
        stack = [vertices[0]]
        while stack:
            u = stack.pop()
            for v in adjacency[u]:
                if v not in seen:
                    seen.add(v)
                    stack.append(v)
        if len(seen) == len(vertices):
            if len(ids) == 2:
                e1, e2 = (multiedges[i] for i in ids)
                if e1[3] == e2[3] and e1[2] != e2[2]:
                    # A common red/blue pair may be one shared edge, not two tracks.
                    # This 2-cycle is unnecessary for the Delta>=9 dual bound.
                    continue
            result.append(ids)
    return result


def exact_dual_lower_bound(result, a_ub, b_ub, a_eq, b_eq, objective, lower):
    """Rationalize HiGHS duals and verify a Farkas-style lower-bound certificate."""
    aub = np.asarray(a_ub, dtype=int)
    bub = np.asarray(b_ub, dtype=int)
    aeq = np.asarray(a_eq, dtype=int)
    beq = np.asarray(b_eq, dtype=int)
    obj = np.asarray(objective, dtype=int)
    for denominator in (1000, 10000, 100000, 1000000):
        lam = [Fraction(-float(x)).limit_denominator(denominator)
               for x in result.ineqlin.marginals]
        mu = [Fraction(-float(x)).limit_denominator(denominator)
              for x in result.eqlin.marginals]
        if any(x < 0 for x in lam):
            continue
        slack = []
        for j in range(len(obj)):
            value = Fraction(int(obj[j]))
            value += sum(Fraction(int(aub[i, j])) * lam[i]
                         for i in range(len(lam)))
            value += sum(Fraction(int(aeq[i, j])) * mu[i]
                         for i in range(len(mu)))
            slack.append(value)
        if any(x < 0 for x in slack):
            continue
        value = sum(slack[j] * int(lower[j]) for j in range(len(obj)))
        value -= sum(lam[i] * int(bub[i]) for i in range(len(lam)))
        value -= sum(mu[i] * int(beq[i]) for i in range(len(mu)))
        if value > 8:
            return {
                "lower_bound": str(value),
                "lambda": [str(x) for x in lam],
                "mu": [str(x) for x in mu],
                "slack": [str(x) for x in slack],
            }
    return None


def solve(deleted_red_edge):
    deleted = edge(deleted_red_edge)
    red_core = [e for e in RED if edge(e) != deleted]
    multiedges = []
    for u, v in red_core:
        multiedges.append((u, v, "R", edge((u, v))))
    for u, v in BLUE:
        multiedges.append((u, v, "B", edge((u, v))))
    blue_ids = {i for i, e in enumerate(multiedges) if e[2] == "B"}

    nweights = len(GROUPS)
    alpha, beta = nweights, nweights + 1
    nvars = nweights + 2
    circumference = np.zeros(nvars)
    red_sum = np.zeros(nvars)
    for e in BLUE:
        circumference[INDEX[edge(e)]] += 1
    for e in RED:
        red_sum[INDEX[edge(e)]] += 1

    a_eq = [red_sum - circumference]
    b_eq = [0]
    eq_labels = ["red_blue_circumference_equality"]
    a_ub, b_ub, ineq_labels = [], [], []

    a_ub.append(circumference.copy())
    b_ub.append(circumference_max)
    ineq_labels.append("circumference_upper")
    a_ub.append(-circumference.copy())
    b_ub.append(-circumference_min)
    ineq_labels.append("circumference_lower")

    # 2*w_F <= c.
    row = np.zeros(nvars)
    row[INDEX[deleted]] = 2
    row -= circumference
    a_ub.append(row)
    b_ub.append(0)
    ineq_labels.append("two_arc_core_bound")

    # Each blue track is no longer than the red-core subpath between its ends.
    red_index = next(i for i, e in enumerate(RED) if edge(e) == deleted)
    start = (red_index + 1) % 8
    path = [(start + j) % 8 for j in range(8)]
    position = {v: j for j, v in enumerate(path)}
    for u, v in BLUE:
        lo, hi = sorted((position[u], position[v]))
        row = np.zeros(nvars)
        row[INDEX[edge((u, v))]] += 1
        for j in range(lo, hi):
            row[INDEX[edge((path[j], path[j + 1]))]] -= 1
        a_ub.append(row)
        b_ub.append(0)
        ineq_labels.append(f"blue_replacement_{u}{v}")

    # Endpoint-rotation tail constraints: alpha/beta + 2*sum(w_adj-1) >= 13.
    adjacent_a, adjacent_b = ADJACENT[deleted]
    for variable, adjacent in ((alpha, adjacent_a), (beta, adjacent_b)):
        row = np.zeros(nvars)
        row[variable] = -1
        for group in adjacent:
            row[INDEX[group]] -= 2
        a_ub.append(row)
        b_ub.append(-13 - 2 * len(adjacent))
        ineq_labels.append("tail_alpha" if variable == alpha else "tail_beta")

    # Every simple cycle in the track multigraph has weight <= c.
    cycles = simple_cycles(multiedges, blue_ids)
    for cycle_index, cycle in enumerate(cycles):
        row = np.zeros(nvars)
        for i in cycle:
            row[INDEX[multiedges[i][3]]] += 1
        row -= circumference
        a_ub.append(row)
        b_ub.append(0)
        ineq_labels.append(f"track_cycle_{cycle_index}")

    objective = np.zeros(nvars)
    objective[alpha] = 1
    objective[beta] = 1
    objective[INDEX[deleted]] = -1
    bounds = [(1, None)] * nweights + [(0, None), (0, None)]
    lower = [1] * nweights + [0, 0]
    result = linprog(
        objective,
        A_ub=np.asarray(a_ub), b_ub=np.asarray(b_ub),
        A_eq=np.asarray(a_eq), b_eq=np.asarray(b_eq),
        bounds=bounds, method="highs",
    )
    if not result.success:
        return {
            "F": deleted,
            "status": result.message,
            "cycle_constraints": len(cycles),
        }
    certificate = exact_dual_lower_bound(result, a_ub, b_ub, a_eq, b_eq, objective, lower)
    weights = {GROUPS[i]: float(result.x[i]) for i in range(nweights)}
    return {
        "F": deleted,
        "minimum_LP_Delta": float(result.fun),
        "c": float(circumference @ result.x),
        "alpha": float(result.x[alpha]),
        "beta": float(result.x[beta]),
        "w_F": weights[deleted],
        "cycle_constraints": len(cycles),
        "variable_names": [f"w{u}{v}" for u, v in GROUPS] + ["alpha", "beta"],
        "objective_coefficients": [int(x) for x in objective],
        "lower_bounds": lower,
        "inequality_matrix": [[int(x) for x in row] for row in a_ub],
        "inequality_rhs": [int(x) for x in b_ub],
        "inequality_labels": ineq_labels,
        "equality_matrix": [[int(x) for x in row] for row in a_eq],
        "equality_rhs": [int(x) for x in b_eq],
        "equality_labels": eq_labels,
        "exact_dual_certificate": certificate,
        "weights": weights,
    }


def lean_nat_sum(terms):
    if not terms:
        return "0"
    pieces = []
    for coefficient, name in terms:
        pieces.append(name if coefficient == 1 else f"{coefficient} * {name}")
    return " + ".join(pieces)


def generate_lean_proofs(rows, output):
    """Generate omega proofs from the exact dual support constraints."""
    lines = [
        "import Std.Tactic",
        "",
        "namespace OrbitCycleLPCertificates",
        "",
        "-- Generated from the exact rational dual certificates. These theorems",
        "-- prove the integer LP consequence Delta>=9 under the stored matrices;",
        "-- they do not discharge the graph-model assumptions.",
        "",
    ]
    for row in rows:
        if "minimum_LP_Delta" not in row:
            continue
        cert = row["exact_dual_certificate"]
        variables = row["variable_names"]
        lam = [Fraction(x) for x in cert["lambda"]]
        mu = [Fraction(x) for x in cert["mu"]]
        slack = [Fraction(x) for x in cert["slack"]]
        f_name = f"w{row['F'][0]}{row['F'][1]}"
        theorem = f"F{row['F'][0]}{row['F'][1]}_lp_delta_ge9"
        lines.append(f"theorem {theorem}")
        lines.append("    (" + " ".join(variables) + " : Nat)")
        hypotheses = []
        for i, multiplier in enumerate(lam):
            if multiplier == 0:
                continue
            coeffs = row["inequality_matrix"][i]
            rhs = row["inequality_rhs"][i]
            positive = [(a, variables[j]) for j, a in enumerate(coeffs) if a > 0]
            negative = [(-a, variables[j]) for j, a in enumerate(coeffs) if a < 0]
            left = lean_nat_sum(positive)
            right = lean_nat_sum(negative)
            if rhs >= 0:
                proposition = f"{left} <= {rhs} + ({right})"
            else:
                proposition = f"{left} + {-rhs} <= {right}"
            hypotheses.append((f"hineq_{i}", proposition))
        for i, multiplier in enumerate(mu):
            if multiplier == 0:
                continue
            coeffs = row["equality_matrix"][i]
            positive = [(a, variables[j]) for j, a in enumerate(coeffs) if a > 0]
            negative = [(-a, variables[j]) for j, a in enumerate(coeffs) if a < 0]
            proposition = f"{lean_nat_sum(positive)} = {lean_nat_sum(negative)}"
            hypotheses.append((f"heq_{i}", proposition))
        for j, amount in enumerate(slack):
            if amount > 0 and row["lower_bounds"][j] > 0:
                hypotheses.append((f"hlower_{variables[j]}", f"1 <= {variables[j]}"))
        for name, proposition in hypotheses:
            lines.append(f"    ({name} : {proposition})")
        lines.append(f"    : alpha + beta >= {f_name} + 9 := by")
        lines.append("  omega")
        lines.append("")
    lines.extend(["end OrbitCycleLPCertificates", ""])
    output.write_text("\\n".join(lines), encoding="utf-8")



def main():
    rows = [solve(f) for f in RED]
    for row in rows:
        if "minimum_LP_Delta" in row:
            certificate = row["exact_dual_certificate"]
            assert certificate is not None, row
            assert Fraction(certificate["lower_bound"]) > 8, row
        row["F"] = list(row["F"])
        if "weights" in row:
            row["weights"] = [
                {"edge": list(e), "weight": value}
                for e, value in sorted(row["weights"].items())
            ]
    output = Path(__file__).with_name("orbit_cycle_lp_certificates_agent89.json")
    output.write_text(json.dumps(rows, indent=2) + "\\n", encoding="utf-8")
    lean_output = Path(__file__).with_name("orbit_cycle_lp_dual_certificates_agent89.lean")
    generate_lean_proofs(rows, lean_output)
    for row in rows:
        summary = {k: row.get(k) for k in ("F", "status", "minimum_LP_Delta", "c", "exact_dual_certificate")}
        print(summary)


if __name__ == "__main__":
    main()
