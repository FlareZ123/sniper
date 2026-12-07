from itertools import product


def trace_mins(a):
    n = len(a)
    r = [0] * n
    mins = []

    def rec(i, holes):
        nonlocal mins
        if i == n:
            candidate = tuple(r)
            if any(all(x <= y for x, y in zip(m, candidate)) for m in mins):
                return
            mins = [m for m in mins if not all(x <= y for x, y in zip(candidate, m))]
            mins.append(candidate)
            return

        pref = a[i]
        if pref in holes:
            r[i] = 0
            rec(i + 1, holes - {pref})
            return

        forward = min((z for z in holes if z > pref), default=None)
        backward = max((z for z in holes if z < pref), default=None)
        if forward is not None:
            r[i] = 0
            rec(i + 1, holes - {forward})
        if backward is not None and pref - backward <= i:
            r[i] = pref - backward
            rec(i + 1, holes - {backward})

    rec(0, set(range(1, n + 1)))
    return mins


def detect(minima):
    n = len(minima[0])
    clause_count = None
    thresholds = [0] * n
    supports = []
    marked = set()

    for vector in minima:
        support = {i for i, value in enumerate(vector) if value > 0}
        if clause_count is None:
            clause_count = len(support)
        if len(support) != clause_count:
            return None
        for i in support:
            if thresholds[i] and thresholds[i] != vector[i]:
                return None
            thresholds[i] = vector[i]
        supports.append(support)
        marked |= support

    groups = []
    todo = set(marked)
    while todo:
        x = min(todo)
        group = {
            y for y in todo
            if y == x or all(not (x in support and y in support) for support in supports)
        }
        groups.append(tuple(sorted(group)))
        todo -= group

    if len(groups) != clause_count:
        return None
    choices = 1
    for group in groups:
        choices *= len(group)
    if choices != len(minima):
        return None
    for support in supports:
        if any(sum(i in support for i in group) != 1 for group in groups):
            return None

    clauses = tuple(sorted(
        (tuple((i + 1, thresholds[i]) for i in group) for group in groups),
        key=lambda clause: clause[-1][0]
    ))
    return clauses


def construct(n, clauses):
    clauses = sorted(clauses, key=lambda clause: clause[-1][0])
    marked = {i for clause in clauses for i, _ in clause}
    unmarked = [i for i in range(1, n + 1) if i not in marked]
    old_holes = []
    jobs = []
    earlier_markers = []
    used_width = 0
    preferences = [0] * (n + 1)

    for clause in clauses:
        m = len(clause)
        deficit = len(old_holes)
        if deficit > m - 1:
            return None

        ts = [t for _, t in clause]
        reserves = []
        if m == 1:
            width = max(1, ts[0] + 1 - used_width)
        else:
            suffix_min = [0] * m
            suffix_min[-1] = ts[-1]
            for j in range(m - 2, -1, -1):
                suffix_min[j] = min(ts[j], suffix_min[j + 1])
            current = 0
            for j in range(m - 1):
                current = max(current + 1, ts[j] + 1, suffix_min[j + 1])
                reserves.append(current)
            width = max(reserves[-1] + 1, ts[-1] + 1)

        new_width = used_width + width
        if new_width > n:
            return None
        h = n + 1 - new_width

        for i, t in clause:
            preferences[i] = h + t

        reserved = set(reserves)
        for offset in range(1, width):
            if offset not in reserved:
                deadline = clause[-1][0]
                for j, reserve in enumerate(reserves):
                    if offset < reserve:
                        deadline = clause[j][0]
                        break
                jobs.append([h + offset, deadline])

        leftovers = [h + v for v in reserves[:m - 1 - deficit]] + old_holes
        if len(leftovers) != m - 1:
            raise AssertionError((clauses, clause, reserves, old_holes, leftovers))

        for j, (i, _) in enumerate(clause[:-1]):
            if leftovers[j] <= preferences[i]:
                return None
            for marker_index, marker_pref in earlier_markers:
                if marker_pref < leftovers[j] and marker_index >= i:
                    return None
            for job in jobs:
                if job[0] < leftovers[j]:
                    job[1] = min(job[1], i)

        slots = [0] + reserves[:m - 1 - deficit]
        for threshold in ts:
            eligible = [slot for slot in slots if slot <= threshold]
            if eligible:
                slots.remove(max(eligible))
        old_holes = sorted([h + slot for slot in slots] + old_holes)
        earlier_markers.extend((i, preferences[i]) for i, _ in clause)
        used_width = new_width

    for offset in range(1, n + 1 - used_width):
        jobs.append([offset, n + 1])

    if len(jobs) != len(unmarked):
        raise AssertionError((n, clauses, jobs, unmarked))
    jobs.sort(key=lambda job: (job[1], job[0]))
    for index, (pref, deadline) in zip(unmarked, jobs):
        if index >= deadline:
            return None
        preferences[index] = pref

    return tuple(preferences[1:])


def park(preferences, budgets):
    holes = set(range(1, len(preferences) + 1))
    for index, (pref, budget) in enumerate(zip(preferences, budgets), start=1):
        backward = [z for z in holes if max(1, pref - budget) <= z <= pref]
        if backward:
            holes.remove(max(backward))
            continue
        forward = [z for z in holes if z > pref]
        if not forward:
            return False
        holes.remove(min(forward))
    return True


def target_holds(clauses, budgets):
    return all(any(budgets[i - 1] >= t for i, t in clause) for clause in clauses)


def strategies(n):
    return product(*(range(i) for i in range(1, n + 1)))


def all_targets(n):
    groups = []

    def rec(i):
        if i > n:
            yield tuple(sorted(
                (tuple(group) for group in groups),
                key=lambda clause: clause[-1][0]
            ))
            return

        yield from rec(i + 1)
        for threshold in range(1, i):
            for j in range(len(groups)):
                groups[j].append((i, threshold))
                yield from rec(i + 1)
                groups[j].pop()
            groups.append([(i, threshold)])
            yield from rec(i + 1)
            groups.pop()

    return set(rec(2))


def run(n):
    realized = set()
    word_count = 0
    minimal_vectors_seen = 0

    for preferences in product(range(1, n + 1), repeat=n):
        word_count += 1
        minima = trace_mins(preferences)
        minimal_vectors_seen += len(minima)
        target = detect(minima)
        if target is not None:
            realized.add(target)

    candidates = all_targets(n)
    predicted = set()
    for target in candidates:
        witness = construct(n, target)
        if witness is None:
            continue
        predicted.add(target)
        for budgets in strategies(n):
            got = park(witness, budgets)
            want = target_holds(target, budgets)
            if got != want:
                raise AssertionError((n, target, witness, budgets, got, want))

    if realized != predicted:
        raise AssertionError((
            n,
            len(realized),
            len(predicted),
            list(realized - predicted)[:3],
            list(predicted - realized)[:3]
        ))

    print(
        f"n={n}: words={word_count}, minima={minimal_vectors_seen}, "
        f"targets={len(candidates)}, realized={len(realized)}, "
        "all_witness_vectors=PASS"
    )


if __name__ == "__main__":
    for n in range(1, 7):
        run(n)
