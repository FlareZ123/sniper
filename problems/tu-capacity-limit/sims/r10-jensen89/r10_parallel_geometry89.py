"""Exact parallel frontier traversal of an R10 cap chamber atlas.

Resumes the same checkpoint as Model.traverse. A batch stays in the saved
queue until every result is received; every checkpoint is an atomic replace.
Only independent exact chamber computations are distributed to workers.
"""
import argparse
from collections import Counter, deque
from multiprocessing import get_context
from pathlib import Path
import pickle
import time

from r10_chambers89 import vsum
from r10_grouped_caps89 import GroupedModel
from r10_uniform89 import UniformModel

MODEL = None


def examine(mask):
    m = MODEL
    forms, rays, active = m.chamber(mask)
    interior = m.dots(vsum(rays, m.N))
    assert m.mask_from_dots(interior) == mask
    facets = m.facets(forms, rays, active)
    neighbors = []
    outside = 0
    for face in facets:
        candidate = m.across(rays, face, interior)
        if candidate:
            neighbors.append((m.canon(candidate), candidate))
        else:
            outside += 1
    return m.canon(mask), len(rays), len(facets), outside, neighbors


def save(path, state):
    temporary = path.with_suffix('.next.pickle')
    with temporary.open('wb') as stream:
        pickle.dump(state, stream)
    temporary.replace(path)


def main():
    global MODEL
    parser = argparse.ArgumentParser()
    parser.add_argument('--root', required=True)
    parser.add_argument('--jobs', type=int, default=4)
    parser.add_argument('--seconds', type=int, default=600)
    parser.add_argument('--cells', type=int, default=0)
    args = parser.parse_args()
    assert 1 <= args.jobs <= 16 and args.seconds > 0 and args.cells >= 0
    root = Path(args.root)
    MODEL = pickle.load((root / 'model.pickle').open('rb'))
    path = root / 'geometry.pickle'
    if path.exists():
        q, known, seen, totalr, totalf, outer, maxr, sizes = pickle.load(path.open('rb'))
    else:
        first = MODEL.initial()
        q, known = deque([first]), {MODEL.canon(first)}
        seen = totalr = totalf = outer = maxr = 0
        sizes = Counter()
    assert seen + len(q) == len(known)
    queued = [MODEL.canon(mask) for mask in q]
    assert len(queued) == len(set(queued)) and all(key in known for key in queued)
    before = seen
    start = time.monotonic()
    last_report = 0.0
    last_save = 0.0
    print('PARALLEL START', seen, len(known), 'queue', len(q), 'jobs', args.jobs, flush=True)
    with get_context('fork').Pool(args.jobs) as pool:
        while q:
            amount = min(len(q), 2 * args.jobs)
            if args.cells:
                amount = min(amount, args.cells - (seen - before))
                if amount <= 0:
                    break
            batch = tuple(q[i] for i in range(amount))
            answers = pool.map(examine, batch, chunksize=1)
            # Nothing has been removed from the persistent frontier before here.
            for mask, (key, nr, nf, no, neighbors) in zip(batch, answers):
                assert q.popleft() == mask and key in known
                for next_key, candidate in neighbors:
                    if next_key not in known:
                        known.add(next_key)
                        q.append(candidate)
                seen += 1
                totalr += nr
                totalf += nf
                outer += no
                maxr = max(maxr, nr)
                sizes[nr] += 1
            assert seen + len(q) == len(known)
            state = (q, known, seen, totalr, totalf, outer, maxr, sizes)
            elapsed = time.monotonic() - start
            stopping = elapsed >= args.seconds or (args.cells and seen - before >= args.cells)
            if elapsed - last_save >= 20 or not q or stopping:
                save(path, state)
                last_save = elapsed
            if elapsed - last_report >= 15 or not q:
                print('PARALLEL', seen, 'known', len(known), 'queue', len(q),
                      'rays', totalr, 'facets', totalf, 'seconds', round(elapsed, 2), flush=True)
                last_report = elapsed
            if stopping:
                break
    print('END', 'seen', seen, 'known', len(known), 'queue', len(q),
          'rays', totalr, 'maxr', maxr, 'facets', totalf, 'outer', outer,
          'sizes', dict(sizes), flush=True)


if __name__ == '__main__':
    main()
