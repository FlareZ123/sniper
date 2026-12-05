"""Verify the complete finite set data and graph formula for the 39-vertex proof."""
import json
from pathlib import Path

def require(ok, message):
    if not ok:
        raise ValueError(message)

def main():
    m = 13
    D = {0, 1, 4, 6}
    differences = sorted((a-b) % m for a in D for b in D if a != b)
    require(differences == list(range(1, m)), 'difference-set defect')
    intersections = [sorted(D & {(t-d) % m for d in D}) for t in range(m)]
    require(all(len(s) <= 2 for s in intersections), 'cross-family defect')
    A = []
    for i in range(3):
        for x in range(m):
            neighbors = set(range(i*m, (i+1)*m))
            neighbors |= {((i+1) % 3)*m + (x+d) % m for d in D}
            neighbors |= {((i-1) % 3)*m + (x-d) % m for d in D}
            A.append(sum(1 << v for v in neighbors))
    path = Path(__file__).with_name('cyclic-three-39.json')
    certificate = json.loads(path.read_text())
    require(certificate['order'] == 39, 'order mismatch')
    require(certificate['adjacency_closed'] == A, 'graph formula mismatch')
    require(certificate['clique_parts'] == [v//m for v in range(39)], 'part mismatch')
    require(all(mask.bit_count() == 21 for mask in A), 'degree mismatch')
    print(json.dumps({'verdict': 'PASS', 'D': sorted(D),
                      'nonzero_ordered_differences': differences,
                      'opposite_translate_intersections': intersections,
                      'degree': 20, 'order': 39}, sort_keys=True))

if __name__ == '__main__':
    main()
