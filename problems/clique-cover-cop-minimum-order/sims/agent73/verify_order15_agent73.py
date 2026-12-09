"""Reproduce the complete order-15 exclusion using direct finite certificates.

Python constructs the exhaustive core normal forms; two small C++20 programs
enumerate extensions and independently verify dominating-pair or two-turn
certificates. No cop-game fixed-point solver is called. Requires g++ and Python 3.
"""
from collections import Counter
from itertools import combinations_with_replacement
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import tempfile

from check_core_small import core_graphs, adj_graph
from check_core12_plus2 import core

ROOT = Path(__file__).resolve().parent

def require(ok, message):
    if not ok:
        raise ValueError(message)

def encode(sizes, adj):
    return ' '.join(map(str, [len(adj), *sizes, *adj])) + '\n'

def normal_forms_455():
    """Necessary core forms, retaining patterns that only dominate the core."""
    distributions = []
    for rows in combinations_with_replacement(range(4),5):
        if any(sum((v>>c)&1 for v in rows) not in (2,3) for c in (0,1)):
            continue
        counts = tuple(rows.count(z) for z in range(4))
        orbit = [tuple(counts[z^flip] for z in range(4)) for flip in range(4)]
        if counts != min(orbit):
            continue
        distributions.append(rows)
    lines = []
    per_distribution = []
    for rows in distributions:
        allowed = [z for z in range(32)
                   if all({((v>>c)&1,(z>>r)&1) for r,v in enumerate(rows)} ==
                          {(0,0),(0,1),(1,0),(1,1)} for c in (0,1))]
        count = 0
        for z in allowed:
            if z > (31^z):
                continue
            for ys in combinations_with_replacement(allowed,3):
                if ys[0]&ys[1]&ys[2] or (ys[0]|ys[1]|ys[2]) != 31:
                    continue
                columns = (z,31^z)+ys
                adj = [1<<i for i in range(14)]
                for lo,hi in [(0,4),(4,9),(9,14)]:
                    clique = sum(1<<v for v in range(lo,hi))
                    for v in range(lo,hi):
                        adj[v] |= clique
                def edge(a,b):
                    adj[a] |= 1<<b
                    adj[b] |= 1<<a
                for r,xy in enumerate(rows):
                    edge((xy>>1)&1,4+r)
                    edge(2+(xy&1),4+r)
                for j,column in enumerate(columns):
                    for a in ((0,1) if j<2 else (2,3)):
                        edge(a,9+j)
                    for r in range(5):
                        if column>>r&1:
                            edge(4+r,9+j)
                lines.append(encode([4,5,5],adj))
                count += 1
        per_distribution.append({'rows':rows,'allowed_columns':allowed,'cores':count})
    return lines,per_distribution

def normal_forms():
    data = {'core444_plus3': ''.join(encode([4,4,4], core(k)) for k in range(2))}
    counts = {}
    for m in (5,6):
        tally = Counter()
        lines = [encode([4,4,m], adj_graph(A,B,C,m))
                 for kind,A,B,C in core_graphs(m,tally)]
        expected = 212 if m == 5 else 1946
        require(len(lines) == expected, f'core44{m} census changed')
        data[f'core44{m}_plus{7-m}'] = ''.join(lines)
        counts[f'core44{m}'] = dict(tally)
    lines,counts['core455'] = normal_forms_455()
    require(len(lines) == 868 and [r['cores'] for r in counts['core455']] == [60,648,160],
            'expanded core455 census changed')
    data['core455_plus1'] = ''.join(lines)
    return data, counts

def read_receipt(command, input_text=None):
    run = subprocess.run(command, input=input_text, text=True, capture_output=True, check=True)
    receipt = json.loads(run.stdout.strip().splitlines()[-1])
    require(receipt.get('verdict') == 'PASS', 'non-PASS certificate checker')
    return receipt

def run():
    data, core_counts = normal_forms()
    results = {}
    with tempfile.TemporaryDirectory(prefix='order15-', dir=ROOT) as folder:
        work = Path(folder)
        ext, full = work/'extensions', work/'core555'
        for source,target in [('check_extensions15.cpp',ext), ('verify_core555_agent73.cpp',full)]:
            subprocess.run(['g++','-std=c++20','-O3','-DNDEBUG',str(ROOT/source),'-o',str(target)], check=True)
        specs = [('core444_plus3',3,2,689635840),
                 ('core445_plus2',2,212,284955136),
                 ('core446_plus1',1,1946,4483584),
                 ('core455_plus1',1,868,1777664)]
        for name,extras,cores,cases in specs:
            receipt = read_receipt([str(ext),str(extras)], data[name])
            require(receipt['cores'] == cores and receipt['finite_cases'] == cases,
                    f'{name} extension census changed')
            results[name] = receipt
            print(json.dumps({'completed':name,'finite_cases':cases}), file=sys.stderr, flush=True)
        receipt = read_receipt([str(full)])
        require(receipt['finite_cases'] == 822814, 'core555 census changed')
        results['core555'] = receipt
    cases = sum(r['finite_cases'] for r in results.values())
    require(cases == 981675038, 'combined census changed')
    require(all(r['dominating_pair'] + r['independently_checked_two_turn'] == r['finite_cases']
                for r in results.values()), 'certificate count mismatch')
    sources = ['verify_order15_agent73.py','check_extensions15.cpp','verify_core555_agent73.cpp',
               'check_core_small.py','check_core12_plus2.py','cop_solver.py']
    return {'verdict':'PASS','finite_cases':cases,
            'scope':'all order-15 residuals after the analytic full-core (4,4,m) and (4,5,m) exclusions',
            'dominating_pair':sum(r['dominating_pair'] for r in results.values()),
            'independently_checked_two_turn':sum(r['independently_checked_two_turn'] for r in results.values()),
            'residuals':results,'core_generation':core_counts,
            'source_sha256':{name:hashlib.sha256((ROOT/name).read_bytes()).hexdigest() for name in sources}}

if __name__ == '__main__':
    print(json.dumps(run(), sort_keys=True, indent=2))
