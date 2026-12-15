#!/usr/bin/env python3
"""D=6 one-error MPF frontier: checked transport exclusions and literal boundaries.

Run beside decoded Agent111 compact.py and hist.py. A successful UNSAT verdict
means either an explicit empty clause checked against the CNF, or an LRAT
proof accepted by the pinned Lean executable verified checker. SAT histogram
models are never used as graph witnesses.
"""
import argparse, collections, concurrent.futures, hashlib, itertools, json
from pathlib import Path
import subprocess
import compact, hist

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def validate_empty(stem):
    cnf, lrat = stem.with_suffix('.cnf'), stem.with_suffix('.lrat')
    lines = cnf.read_text().splitlines()
    clauses = [l.split() for l in lines if l.strip() and not l.startswith(('p','c'))]
    words = lrat.read_text().split()
    if len(words) != 4 or words[1] != '0' or words[3] != '0':
        return False
    try:
        index = int(words[2])
        return (int(words[0]) > len(clauses) and 1 <= index <= len(clauses)
                and clauses[index-1] == ['0'])
    except ValueError:
        return False

def record(stem, row, phase):
    c, l = stem.with_suffix('.cnf'), stem.with_suffix('.lrat')
    row['phase'] = phase
    row['cnf_sha256'] = sha(c)
    row['lrat_sha256'] = sha(l)
    with l.open() as f:
        row['lrat_lines'] = sum(1 for _ in f)
    row['stem'] = str(stem)
    return row

def replay(rows, lean, checker, batch=12):
    pending = []
    for r in rows:
        if r['status'] != 'UNSAT':
            continue
        if validate_empty(Path(r['stem'])):
            r['certificate'] = 'explicit-empty-clause'
        else:
            pending.append(r)
    for k in range(0,len(pending),batch):
        rs = pending[k:k+batch]
        cmd = [lean,'--trust=0','-DwarningAsError=true','--run',str(checker)]
        cp = subprocess.run(cmd+[r['stem'] for r in rs],capture_output=True,
                            text=True,timeout=600)
        if cp.returncode or not cp.stdout.strip().startswith('PASS %d certificates,' % len(rs)):
            raise RuntimeError(('replay failure', [r['stem'] for r in rs],
                                cp.stdout[-1000:],cp.stderr[-1000:]))
        for r in rs:
            r['certificate'] = 'Lean-executable-verified-LRAT-checker'
        print('REPLAY',cp.stdout.strip(),flush=True)
    for r in rows:
        if r['status']=='UNSAT':
            assert 'certificate' in r
    return rows

def profile_case(case, args):
    n,D,j,p = case
    out = args.out
    h = hist.run(case,args.solver,out,args.timeout,True)
    hstem = out / ('hist-n%02d-D%d-%04d' % (n,D,j))
    if h['status']=='UNSAT':
        return record(hstem,h,'histogram')
    # A timeout in the relaxation is not an exclusion. The exact encoding
    # independently covers every graph in the profile.
    r = compact.run(case,args.solver,out,args.exact_timeout,True)
    r['histogram_status'] = h['status']
    stem = out / ('n%02d-D%d-%04d' % (n,D,j))
    if r['status']=='UNSAT':
        return record(stem,r,'exact')
    r['phase'] = 'exact'
    if r['status']=='SAT':
        # compact.verify checks literal integer ordered discrepancy and degree
        # lower bound; additionally distinguish exact D from smaller deficits.
        deg = [0]*n
        for i,k in r['witness']['A']:
            deg[i]+=1;deg[k]+=1
        r['actual_deficit']=n-1-min(deg)
    return r

def profile_main(args):
    D=args.deficit
    cases=[(n,D,j,p) for n in range(D+3,D*D+1)
           for j,p in enumerate(compact.profiles(n,D))]
    selected=[c for i,c in enumerate(cases) if i%args.shards==args.shard]
    print('PROFILE COVERAGE',len(cases),len(selected),
          dict(collections.Counter(c[0] for c in selected)),flush=True)
    rows=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:
        futures=[pool.submit(profile_case,c,args) for c in selected]
        with (args.out/'raw.jsonl').open('w') as f:
            for i,ft in enumerate(concurrent.futures.as_completed(futures),1):
                r=ft.result();rows.append(r);f.write(json.dumps(r)+'\n');f.flush()
                if r['status']!='UNSAT' or i%50==0:
                    print('PROFILE',i,len(selected),r['n'],r['index'],r['status'],r.get('witness',''),flush=True)
    rows.sort(key=lambda r:(r['n'],r['index']))
    replay(rows,args.lean,args.checker)
    summary=collections.Counter((r['phase'],r['status']) for r in rows)
    manifest={'deficit':D,'shard':args.shard,'shards':args.shards,
              'total_profiles':len(cases),'selected_profiles':len(selected),
              'coverage':[[n,j] for n,_,j,_ in selected],
              'rows':rows,'summary':[[p,s,k] for (p,s),k in sorted(summary.items())]}
    (args.out/'manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
    print('PROFILE RESULT',json.dumps({str(k):v for k,v in summary.items()}),flush=True)
    if any(r['status'] not in ('UNSAT','SAT') for r in rows):
        raise SystemExit('unresolved exact profiles')

class Literal:
    """All graph equations with no degree-transport assumptions."""
    def __init__(self,n,delta):
        self.n=n;self.delta=delta
        self.E=list(itertools.combinations(range(n),2))
        self.I={e:k for k,e in enumerate(self.E)}
        self.M=len(self.E)
        self.P=[tuple(self.I[tuple(sorted((p[i],p[j])))] for i,j in self.E)
                for p in itertools.permutations(range(n))]
        # Store first-two old labels for each permutation.  Numeric mask
        # canonicalization fixes them, matching the anchored symmetry clauses.
        self.ANCHORS=[p[:2] for p in itertools.permutations(range(n))]
    def edge_list(self,mask):
        return [e for k,e in enumerate(self.E) if mask>>k&1]
    def relabel(self,mask,pm):
        return sum(((mask>>j)&1)<<i for i,j in enumerate(pm))
    def orbit(self,mask):
        full=set();mins={}
        for ab,pm in zip(self.ANCHORS,self.P):
            z=self.relabel(mask,pm);full.add(z)
            if ab not in mins or z<mins[ab]:
                mins[ab]=z
        return min(full),len(full),set(mins.values())
    def leq_permuted(self,F,g,pm):
        # Numeric order of edge masks: compare high bits first.
        pref=1
        for i in reversed(range(self.M)):
            x=g['A'][self.E[i]];y=g['A'][self.E[pm[i]]]
            if x==y:continue
            F.add(-pref,-x,y)
            eq=F.var()
            F.add(-eq,-x,y);F.add(-eq,x,-y)
            F.add(eq,x,y);F.add(eq,-x,-y)
            pref=F.and2(pref,eq)
    def formula(self,exact=None):
        F=compact.CNF()
        g={c:{e:F.var() for e in self.E} for c in 'ABC'}
        def e(c,i,j):
            return g[c][tuple(sorted((i,j)))] if i!=j else -1
        for i,j in self.E:F.add(-e('B',i,j),-e('C',i,j))
        counts={}
        for i in range(self.n):
            for j in range(self.n):
                if i==j:continue
                z=F.count([F.and2(e('B',i,w),e('C',w,j))
                           for w in range(self.n) if w not in (i,j)])
                counts[i,j]=z
                if exact is None and (i,j) in ((0,1),(1,0)):continue
                a=e('A',i,j)
                F.add(-a,z[1]);F.add(a,-z[1]);F.add(-z[2])
        if exact is None:
            a=e('A',0,1);p=counts[0,1];q=counts[1,0]
            F.add(-q[2]);F.add(p[1]);F.add(-q[1],p[2])
            F.add(-q[1],a);F.add(-a,q[1],-p[2])
            larger=[]
            for i in range(self.n):
                z=F.count([e('A',i,j) for j in range(self.n) if j!=i])
                F.add(z[self.delta]);larger.append(z[self.delta+1])
            F.add(*(-v for v in larger))
            # Every genuine witness can be relabelled to make its A mask
            # minimum over all permutations fixing the ordered error endpoints.
            for ab,pm in zip(self.ANCHORS,self.P):
                if ab==(0,1):self.leq_permuted(F,g,pm)
        else:
            for k,ij in enumerate(self.E):
                F.add(g['A'][ij] if exact>>k&1 else -g['A'][ij])
        return F,g
    def solve(self,F,g,solver,stem,proof,timeout):
        cnf=stem.with_suffix('.cnf');lrat=stem.with_suffix('.lrat')
        F.write(cnf)
        cmd=[solver,'-q','--lrat','--no-binary',str(cnf),str(lrat)] if proof else [solver,'-q',str(cnf)]
        cp=subprocess.run(cmd,capture_output=True,text=True,timeout=timeout)
        if cp.returncode==20:return None
        if cp.returncode!=10:
            raise RuntimeError((cp.returncode,cp.stdout[-500:],cp.stderr[-500:]))
        vals={int(t) for l in cp.stdout.splitlines() if l.startswith('v ')
              for t in l[2:].split() if int(t)>0}
        return {c:sum(1<<k for k,e in enumerate(self.E) if g[c][e] in vals) for c in g}
    def check(self,w,exact):
        nbs={c:[set() for _ in range(self.n)] for c in 'ABC'}
        for c in nbs:
            for i,j in self.edge_list(w[c]):
                nbs[c][i].add(j);nbs[c][j].add(i)
        err=[(i,j,len(nbs['B'][i]&nbs['C'][j]),int(j in nbs['A'][i]))
             for i in range(self.n) for j in range(self.n)
             if len(nbs['B'][i]&nbs['C'][j])!=int(j in nbs['A'][i])]
        assert len(err)==(0 if exact else 1),err
        assert min(map(len,nbs['A']))==self.delta
        assert not w['B']&w['C']
        return err
    def boundary(self,args):
        F,g=self.formula();rows=[];certs=[];blocked=set();seen=set()
        stem=args.out/'one-error-final'
        while True:
            w=self.solve(F,g,args.solver,stem,False,args.exact_timeout)
            if w is None:
                assert self.solve(F,g,args.solver,stem,True,args.exact_timeout) is None
                certs.append(record(stem,{'status':'UNSAT'},'boundary-enumeration'))
                break
            err=self.check(w,False)
            m,size,orb=self.orbit(w['A'])
            assert m not in seen and not (blocked&orb) and w['A'] in orb
            seen.add(m);blocked|=orb
            for z in sorted(orb):
                F.add(*(-g['A'][e] if z>>k&1 else g['A'][e]
                        for k,e in enumerate(self.E)))
            row={'canonical':m,'orbit_size':size,'anchored_masks':len(orb),
                 'edges':self.edge_list(m),'witness':{c:self.edge_list(v) for c,v in w.items()},
                 'error':err,'edge_count':m.bit_count()}
            if m.bit_count()%2:
                row['distance_one']=True;row['nonfactorability']='alternating-square-parity'
            else:
                H,h=self.formula(m)
                s=args.out/('exact-%x'%m)
                ex=self.solve(H,h,args.solver,s,True,args.exact_timeout)
                if ex is None:
                    certs.append(record(s,{'status':'UNSAT'},'exact-nonfactorability'))
                    row['distance_one']=True;row['nonfactorability']='exact-SAT-LRAT'
                else:
                    self.check(ex,True);assert ex['A']==m
                    row['distance_one']=False
                    row['exact_witness']={c:self.edge_list(v) for c,v in ex.items()}
            rows.append(row)
            (args.out/'classes.partial.json').write_text(json.dumps(rows,indent=2)+'\n')
            if len(rows)%10==0 or len(rows)<5:
                print('BOUNDARY',self.n,len(rows),sum(r['distance_one'] for r in rows),
                      'last',m,'anchor blocks',len(blocked),flush=True)
        replay(certs,args.lean,args.checker)
        rows.sort(key=lambda r:r['canonical'])
        result={'n':self.n,'delta':self.delta,'deficit':self.n-1-self.delta,
                'classes':rows,'certificates':certs,'orbit_blocks':len(blocked),
                'labelled_candidates':sum(r['orbit_size'] for r in rows),
                'distance_one_classes':sum(r['distance_one'] for r in rows),
                'distance_one_labelled':sum(r['orbit_size'] for r in rows if r['distance_one'])}
        (args.out/'manifest.json').write_text(json.dumps(result,indent=2)+'\n')
        print('BOUNDARY RESULT',self.n,self.delta,len(rows),result['distance_one_classes'],
              result['labelled_candidates'],result['distance_one_labelled'],flush=True)

def main():
    p=argparse.ArgumentParser()
    p.add_argument('mode',choices=['profiles','boundary'])
    p.add_argument('--solver',required=True);p.add_argument('--lean',required=True)
    p.add_argument('--checker',type=Path,required=True)
    p.add_argument('--out',type=Path,required=True)
    p.add_argument('--deficit',type=int,default=6)
    p.add_argument('--order',type=int);p.add_argument('--shards',type=int,default=1)
    p.add_argument('--shard',type=int,default=0);p.add_argument('--jobs',type=int,default=2)
    p.add_argument('--timeout',type=int,default=30)
    p.add_argument('--exact-timeout',type=int,default=180)
    a=p.parse_args();a.out=a.out.resolve();a.checker=a.checker.resolve()
    a.out.mkdir(parents=True,exist_ok=True)
    assert subprocess.check_output([a.solver,'--version'],text=True).strip()=='2.1.2'
    assert '4.36.0-rc2' in subprocess.check_output([a.lean,'--version'],text=True)
    if a.mode=='profiles':
        assert 0<=a.shard<a.shards;profile_main(a)
    else:
        assert a.order is not None and 0<=a.order-1-a.deficit<a.order
        Literal(a.order,a.order-1-a.deficit).boundary(a)
if __name__=='__main__':main()
