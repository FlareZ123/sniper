"""Exact house graph upper-bound CNF and independent RUP-only LRAT checker."""
import itertools, subprocess, sys, pathlib, hashlib, tempfile

def instance():
    variables = {}; clauses = []
    def v(i, obs, c):
        key = (i, tuple(obs), c)
        if key not in variables:
            variables[key] = len(variables)+1
        return variables[key]
    def add(*ls): clauses.append(tuple(ls))
    for a,b,c,d in itertools.product(range(6), repeat=4):
        if a==b or b==c or c==d or d==a or a==0 or b==0: continue
        add(v(0,(b,d,0),a),v(1,(a,c,0),b),v(2,(b,d),c),v(3,(a,c),d),v(4,(a,b),0))
    views = {}
    for (i,obs,c),t in variables.items():
        if i<4: views.setdefault((i,obs),[]).append(t)
    for ls in views.values():
        add(*ls)
        clauses.extend((-a,-b) for a,b in itertools.combinations(ls,2))
    for a,b in itertools.permutations(range(1,6),2):
        xs = [v(0,(b,d,0),a) for d in range(6) if d!=a]
        ys = [v(1,(a,c,0),b) for c in range(6) if c!=b]
        z = v(4,(a,b),0)
        for t in xs+ys: add(-z,-t)
        clauses.extend(tuple(-t for t in ls) for ls in itertools.combinations(xs+ys,5))
        clauses.extend((z,*ls) for ls in itertools.combinations(xs+ys,7))
    return len(variables), clauses

def dimacs(n, clauses):
    return (f'p cnf {n} {len(clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in clauses)).encode()

def check(n, clauses, lines):
    known = dict(enumerate(clauses,1))
    prev = len(clauses); count = 0; hints_count = 0; empty = False
    for line in lines:
        t = line.split()
        if not t: continue
        if len(t)>=2 and t[1]==b'd': continue  # retain all implied clauses
        s = list(map(int,t)); idx=s[0]
        if not idx>prev: raise ValueError(f'non-increasing index {idx}')
        if s[-1]!=0 or s.count(0)!=2: raise ValueError(f'bad delimiters {idx}')
        p=s.index(0); target=tuple(s[1:p]); hints=s[p+1:-1]
        if any(not 1<=abs(l)<=n for l in target): raise ValueError(f'bad literal {idx}')
        if any(h<=0 or h not in known for h in hints): raise ValueError(f'non-RUP or absent hint {idx}')
        assigned={-l for l in target}; conflict=any(-l in assigned for l in assigned)
        for h in hints:
            if conflict: break
            row=known[h]
            if any(l in assigned for l in row): raise ValueError(f'satisfied hint {idx}, {h}')
            free={l for l in row if -l not in assigned}
            if len(free)==0: conflict=True
            elif len(free)==1: assigned.update(free)
            else: raise ValueError(f'nonunit hint {idx}, {h}')
            hints_count+=1
        if not conflict: raise ValueError(f'no conflict {idx}')
        known[idx]=target; prev=idx; count+=1
        if not target: empty=True; break
    if not empty: raise ValueError('no certified empty clause')
    return count, hints_count, prev

def main():
    n,c=instance(); data=dimacs(n,c)
    print(n,len(c),hashlib.sha256(data).hexdigest(),flush=True)
    if len(sys.argv)>1 and sys.argv[1]=='--check':
        cert=pathlib.Path(sys.argv[2]); print(check(n,c,cert.read_bytes().splitlines()))
    else:
        solver=sys.argv[1] if len(sys.argv)>1 else 'cadical'
        with tempfile.TemporaryDirectory() as td:
            f=pathlib.Path(td)/'house.cnf'; f.write_bytes(data); p=pathlib.Path(td)/'house.lrat'
            run=subprocess.run([solver,'-q','--lrat','--no-binary','--plain',str(f),str(p)],check=False)
            if run.returncode!=20: raise ValueError(f'solver exit {run.returncode}')
            proof=p.read_bytes(); print('proof SHA256:',hashlib.sha256(proof).hexdigest())
            print('checked additions, unit hints, empty ID:',check(n,c,proof.splitlines()))
if __name__=='__main__': main()
