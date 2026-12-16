#!/usr/bin/env python3
"""Exact D=5, order-seven one-error MPF classification.

Reuses the D=4 profile encoder; adds the boundary low-zero profiles with a
factor degree 1, which are possible because the target minimum degree is 1.
"""
from pathlib import Path
from itertools import product, combinations, permutations
import runpy, subprocess, sys, json, hashlib, tempfile

BASE = runpy.run_path(str(Path(__file__).with_name('mpf-d4-profile-agent134.py')))
encode = BASE['encode']
base_profiles = BASE['profiles']
N, D = 7, 5


def profiles():
    seen = set(base_profiles(N, D))
    lo, hi = max(1, N-1-D), N-1
    within = lambda x: lo <= x <= hi
    # The inherited generator assumes b,c >= 2. At D=5,n=7, delta=1,
    # the a=1 low-zero profile also permits b=1 or c=1.
    for b, c, t, q in product(range(1, D+2), range(1, D+2), range(1, N), range(1, N)):
        if b != 1 and c != 1:
            continue
        if b+c > hi or t+c-1 > hi or b-1+q > hi:
            continue
        if not all(within(x) for x in (b*c-1, t*(c-1)+1, (b-1)*q+1)):
            continue
        if b*c-1 == hi and (b % 2 or c % 2):
            continue
        if b*c-1 == hi-1 and b % 2 and c % 2:
            continue
        if (b,t) > (c,q):
            continue
        seen.add(('low', 1, 1, b, c, t, q))
    return sorted(seen, key=repr)


def cnf_text(ids, clauses):
    return f'p cnf {len(ids)} {len(clauses)}\n' + ''.join(
        ' '.join(map(str, row)) + ' 0\n' for row in clauses)


def solve(solver, text, lrat_path=None):
    with tempfile.NamedTemporaryFile('w', suffix='.cnf') as f:
        f.write(text); f.flush()
        args = [solver, '-q']
        if lrat_path is not None:
            args += ['--lrat', '--no-binary', f.name, str(lrat_path)]
        else:
            args += [f.name]
        return subprocess.run(args, capture_output=True, text=True, timeout=120)


def graph_matrix(edges):
    A = [[0]*N for _ in range(N)]
    for i,j in edges:
        A[i][j] = A[j][i] = 1
    return A


def canonical(A, factors):
    best = None; best_perm = None
    for p in permutations(range(N)):
        bits = tuple(A[p[i]][p[j]] for i in range(N) for j in range(i+1,N))
        if best is None or bits < best:
            best, best_perm = bits, p
    inv = {old:new for new,old in enumerate(best_perm)}
    def relabel(edges):
        return sorted(tuple(sorted((inv[i],inv[j]))) for i,j in edges)
    code = ''.join(map(str,best))
    Acanon = []
    k = 0
    for i in range(N):
        for j in range(i+1,N):
            if code[k] == '1': Acanon.append((i,j))
            k += 1
    return code, Acanon, relabel(factors[0]), relabel(factors[1])


def model_edges(ids, stdout):
    vals = {int(v) for line in stdout.splitlines() if line.startswith('v ')
            for v in line[2:].split() if int(v) > 0}
    return {col: sorted(key[1:] for key,v in ids.items() if key[0] == col and v in vals)
            for col in ('A','B','C')}, vals


def validate_model(edges):
    A,B,C = (graph_matrix(edges[x]) for x in ('A','B','C'))
    P = [[sum(B[i][k]*C[k][j] for k in range(N)) for j in range(N)] for i in range(N)]
    errors = [(i,j,P[i][j],A[i][j]) for i in range(N) for j in range(N) if P[i][j] != A[i][j]]
    degrees = [sum(row) for row in A]
    if len(errors) != 1 or min(degrees) != 1 or N-1-min(degrees) != D:
        raise RuntimeError(f'invalid SAT model: errors={errors}, degrees={degrees}')
    if set(map(frozenset, edges['B'])) & set(map(frozenset, edges['C'])):
        raise RuntimeError('factor edge overlap')
    if len(edges['A']) % 2 == 0:
        raise RuntimeError('even target edge count: exact factorability not excluded')
    return errors[0], degrees


def enumerate_targets(solver, ids, clauses, stem):
    Avars = [ids[('A',i,j)] for i,j in combinations(range(N),2)]
    blocks = list(clauses); seen = {}; count = 0
    while True:
        cp = solve(solver, cnf_text(ids, blocks))
        if cp.returncode == 20:
            enum_cnf = stem.with_name(stem.name + '-enum').with_suffix('.cnf')
            enum_lrat = stem.with_name(stem.name + '-enum').with_suffix('.lrat')
            final_text = cnf_text(ids, blocks)
            enum_cnf.write_text(final_text)
            cert = solve(solver, final_text, enum_lrat)
            if cert.returncode != 20:
                raise RuntimeError(f'enumeration LRAT solve returned {cert.returncode}: {cert.stderr[-500:]}')
            enum_info = {'enum_cnf_sha256':hashlib.sha256(enum_cnf.read_bytes()).hexdigest(),
                         'enum_lrat_sha256':hashlib.sha256(enum_lrat.read_bytes()).hexdigest(),
                         'enum_lrat_actions':sum(1 for _ in enum_lrat.open())}
            break
        if cp.returncode != 10:
            raise RuntimeError(f'enumeration solver returned {cp.returncode}: {cp.stderr[-500:]}')
        edges, vals = model_edges(ids, cp.stdout)
        error, degrees = validate_model(edges)
        code, Acanon, Bcanon, Ccanon = canonical(graph_matrix(edges['A']), (edges['B'],edges['C']))
        Ac,Bc,Cc = (graph_matrix(x) for x in (Acanon,Bcanon,Ccanon))
        Pc = [[sum(Bc[i][k]*Cc[k][j] for k in range(N)) for j in range(N)] for i in range(N)]
        canon_errors = [(i,j,Pc[i][j],Ac[i][j]) for i in range(N) for j in range(N) if Pc[i][j] != Ac[i][j]]
        if len(canon_errors) != 1: raise RuntimeError('canonical relabeling changed discrepancy')
        if code not in seen:
            seen[code] = {'A':Acanon, 'B':Bcanon, 'C':Ccanon,
                'degree_multiset':sorted(degrees), 'edges':len(edges['A']), 'error':canon_errors[0]}
        count += 1
        blocks.append(tuple(-v if v in vals else v for v in Avars))
    return count, seen, enum_info


def main():
    if len(sys.argv) != 3:
        raise SystemExit('usage: script.py CADICAL OUTDIR')
    solver, out = sys.argv[1], Path(sys.argv[2]); out.mkdir(parents=True,exist_ok=True)
    solver_version = subprocess.check_output([solver,'--version'],text=True).strip()
    if solver_version != '2.1.2': raise SystemExit(f'expected CaDiCaL 2.1.2, got {solver_version}')
    ps = profiles(); rows=[]; classes={}; totals={'UNSAT':0,'SAT':0}
    print('profiles',len(ps),flush=True)
    for idx,p in enumerate(ps):
        ids,clauses = encode(N,D,p)
        stem=out/f'n{N:02d}-D{D}-{idx:04d}'; cnf=stem.with_suffix('.cnf'); lrat=stem.with_suffix('.lrat')
        txt=cnf_text(ids,clauses); cnf.write_text(txt)
        cp=solve(solver,txt,lrat)
        row={'index':idx,'profile':p,'variables':len(ids),'clauses':len(clauses),
             'cnf_sha256':hashlib.sha256(cnf.read_bytes()).hexdigest()}
        if cp.returncode == 20:
            row.update(status='UNSAT',lrat_sha256=hashlib.sha256(lrat.read_bytes()).hexdigest(),
                       lrat_actions=sum(1 for _ in lrat.open()))
            totals['UNSAT'] += 1
        elif cp.returncode == 10:
            lrat.unlink(missing_ok=True)
            count, found, enum_info = enumerate_targets(solver,ids,clauses,stem)
            row.update(status='SAT',target_matrices=count,class_codes=sorted(found),**enum_info)
            for code, data in found.items():
                if code in classes and classes[code]['A'] != data['A']:
                    raise RuntimeError('canonical collision')
                classes.setdefault(code,data)
            totals['SAT'] += 1
        else:
            raise RuntimeError(f'{p}: solver returned {cp.returncode}: {cp.stderr[-500:]}')
        rows.append(row)
        if idx % 20 == 19: print(idx+1,totals, 'classes',len(classes),flush=True)
    canonical_rows=''.join(f"{r['index']}\t{r['profile']}\t{r['variables']}\t{r['clauses']}\t{r['cnf_sha256']}\t{r.get('lrat_sha256',r.get('enum_lrat_sha256',''))}\t{r.get('enum_cnf_sha256','')}\t{r.get('lrat_actions',r.get('enum_lrat_actions',0))}\n" for r in rows)
    manifest={'D':D,'n':N,'min_degree':1,'solver':f'CaDiCaL {solver_version}',
              'profile_count':len(ps),'profile_status_counts':totals,
              'canonical_manifest_sha256':hashlib.sha256(canonical_rows.encode()).hexdigest(),
              'target_matrices_by_sat_profile':sum(r.get('target_matrices',0) for r in rows),
              'lrat_certificate_count':sum(r['status']=='UNSAT' for r in rows)+sum(r['status']=='SAT' for r in rows),
              'lrat_action_count':sum(r.get('lrat_actions',r.get('enum_lrat_actions',0)) for r in rows),
              'isomorphism_class_count':len(classes),'profiles':rows,'classes':classes}
    (out/'results.json').write_text(json.dumps(manifest,indent=2)+'\n')
    print('COMPLETE',totals,'target matrices',manifest['target_matrices_by_sat_profile'],
          'isomorphism classes',len(classes), 'manifest',manifest['canonical_manifest_sha256'],flush=True)
    if (totals != {'UNSAT':166,'SAT':9} or manifest['target_matrices_by_sat_profile'] != 173
            or len(classes) != 15 or manifest['lrat_certificate_count'] != 175
            or manifest['lrat_action_count'] != 149697):
        raise SystemExit('unexpected classification totals')

if __name__ == '__main__': main()
