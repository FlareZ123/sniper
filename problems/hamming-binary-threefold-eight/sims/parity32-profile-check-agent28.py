"""Exact supplementary diagnostics for the folded 32+43 restrictions.

No graph-configuration enumeration or floating optimization is used.
The manuscript gives the proofs; this checks its normalization and finite table.
"""
import json
from pathlib import Path


NAMES = ['P', 'N', 'F1', 'F2', 'F11', 'F3', 'F21']
MASS = [1, 1, 1, 2, 2, 3, 3]
ETA_SQUARE = [1, 1, 1, 4, 0, 9, 1]


def allocations(index=0, remaining=8, prefix=()):
    if index == len(MASS):
        if remaining == 0:
            yield prefix
        return
    for count in range(remaining // MASS[index] + 1):
        yield from allocations(index+1, remaining-count*MASS[index], prefix+(count,))


def main():
    # C = I + A(Q6) - complement, assembled directly as an integer matrix.
    matrix = [[0 for _ in range(64)] for _ in range(64)]
    for u in range(64):
        matrix[u][u] += 1
        for bit in range(6):
            matrix[u][u ^ (1 << bit)] += 1
        matrix[u][u ^ 63] -= 1
    high_masks = [0] + [1 << bit for bit in range(6)] + [63]
    characters = {mask: [(-1) ** ((mask & u).bit_count()) for u in range(64)]
                  for mask in range(64)}
    eigenvalues = {}
    for mask, char in characters.items():
        eigenvalue = 7 - 2*mask.bit_count() - (-1)**mask.bit_count()
        assert all(sum(matrix[u][v]*char[v] for v in range(64)) == eigenvalue*char[u]
                   for u in range(64))
        eigenvalues[eigenvalue] = eigenvalues.get(eigenvalue, 0) + 1
    for u in range(64):
        for v in range(64):
            lhs = 2*sum(matrix[u][w]*matrix[w][v] for w in range(64))
            rhs = 8*(u == v) + sum(characters[mask][u]*characters[mask][v]
                                  for mask in high_masks)
            assert lhs == rhs

    profiles = {15: [], 16: []}
    allocation_count = 0
    for counts in allocations():
        allocation_count += 1
        theta = counts[0] - counts[1]
        norm = 32 + 2*theta + sum(n*s for n, s in zip(counts, ETA_SQUARE))
        for pairs in profiles:
            singles = 43 - 2*pairs
            if 32 + theta > 3*singles:
                continue
            if norm not in ({56} if pairs == 15 else {48, 52}):
                continue
            row = dict(zip(NAMES, counts))
            row.update({'norm': norm, 'theta': theta})
            profiles[pairs].append(row)
    assert len(profiles[15]) == 2
    assert len(profiles[16]) == 13
    assert all(row['F21'] == 0 for group in profiles.values() for row in group)
    no_empty = [row for row in profiles[16] if row['F3'] == 0]
    assert len(no_empty) == 2
    assert all(row['norm'] == 48 for row in no_empty)
    assert sum(row['theta'] == 1 for row in profiles[16]) == 6
    report = {
        'status': 'PASS', 'folded_dimension': 64, 'eigenvalue_multiplicities': eigenvalues,
        'exact_matrix_identity': '2*C^2 = 8*I + sum_high chi*chi^T',
        'matrix_entries_checked': 4096, 'all_mass_eight_type_allocations': allocation_count,
        'p15_profile_count': 2, 'p16_profile_count': 13,
        'p16_no_empty_ball_profiles': no_empty,
        'profiles': profiles,
        'scope': 'Integer identities and necessary deficit types only; no size75 realization or exclusion.'
    }
    destination = Path(__file__).resolve().parents[1] / 'im-results' / 'parity32-profile-check-agent28.json'
    destination.write_text(json.dumps(report, indent=2, sort_keys=True) + '\n')
    print(json.dumps({key: value for key, value in report.items() if key != 'profiles'},
                     indent=2, sort_keys=True))


if __name__ == '__main__':
    main()
