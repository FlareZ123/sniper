#!/usr/bin/env python3
"""D=4 one-error MPF profile CNFs and LRAT certificates."""
from itertools import combinations, product
from pathlib import Path
import subprocess, sys, json, concurrent.futures, hashlib

def profiles(n, D):
    lo=max(1,n-1-D); hi=n-1; within=lambda a:lo<=a<=hi
    for a in range(2):
        for b,c,t,q in product(range(2,D+2),range(2,D+2),range(1,n),range(1,n)):
            if not a and max(b,c)>D: continue
            if b+c>hi or t+c-1>hi or b-1+q>hi: continue
            if not all(map(within,(b*c-1,t*(c-1)+a,(b-1)*q+a))): continue
            for m in range(1,min(t,q,n-2)+1):
                if a and m!=1: continue
                if b*c-1==hi and (b%2 or c%2): continue
                if b*c-1==hi-1 and b%2 and c%2: continue
                if (b,t)>(c,q): continue
                yield ('low',a,m,b,c,t,q)
    for r,s,b,c,k in product(range(1,D+1),range(1,D+1),range(1,n),range(1,n),range(1,n-2)):
        if not within(r*s): continue
        if b+k+s>hi or r+c+k>hi or b+c>hi: continue
        if k+1>min(b+k,c+k,n-3): continue
        if not all(map(within,((b+k)*s-k,r*(c+k)-k,b*c+k))): continue
        if r*s==hi and (r%2 or s%2): continue
        if r*s==hi-1 and r%2 and s%2: continue
        if (r,b)>(s,c): continue
        yield ('excess',r,s,b,c,k)

def encode(n,D,p):
    E=list(combinations(range(n),2)); ids={}; clauses=[]
    def var(key):
        if key not in ids: ids[key]=len(ids)+1
        return ids[key]
    def edge(col,i,j): return var((col,min(i,j),max(i,j)))
    def add(*xs): clauses.append(tuple(xs))
    lo=max(1,n-1-D); hi=n-1
    if p[0]=='low':
        _,a,m,b,c,t,q=p; R=list(range(2,2+m)); S=[]
        types={0:(t,c-1),1:(b-1,q),**{w:(b,c) for w in R}}
        correction={0:a,1:a,**{w:-1 for w in R}}
        exB={(0,w) for w in R}; exC={(1,w) for w in R}
    else:
        _,r,s,b,c,k=p; R=list(range(3,k+4)); S=[2]; a=1
        types={0:(b+k,s),1:(r,c+k),2:(b,c),**{w:(r,s) for w in R}}
        correction={0:-k,1:-k,2:k}; exB={(1,2)}; exC={(0,2)}
    for i,j in E: add(-edge('B',i,j),-edge('C',i,j))
    add(edge('A',0,1) if a else -edge('A',0,1))
    for i in range(n):
        av=[edge('A',i,j) for j in range(n) if i!=j]
        for sub in combinations(av,min(D,n-2)+1): add(*sub)
    for i in range(n):
        for j in range(n):
            if i==j: continue
            A=edge('A',i,j); ws=[]
            for k in range(n):
                if k in (i,j): continue
                w=var(('w',i,j,k)); b0=edge('B',i,k); c0=edge('C',k,j)
                add(-w,b0); add(-w,c0); add(w,-b0,-c0); ws.append(w)
                if (i,j)==(0,1): add(w if k in R else -w)
                if (i,j)==(1,0): add(w if k in S else -w)
            if (i,j) not in ((0,1),(1,0)):
                for w in ws: add(-w,A)
                add(-A,*ws)
                for p0,q0 in combinations(ws,2): add(-p0,-q0)
    choices=[]
    for i in range(n):
        opts=[types[i]] if i in types else [(x,y) for x in range(1,n) for y in range(1,n-x) if lo<=x*y<=hi]
        opts=[(x,y) for x,y in opts if lo<=x*y+correction.get(i,0)<=hi and x+y<=hi and not (i>1 and ((x*y+correction.get(i,0)==hi and (x%2 or y%2)) or (x*y+correction.get(i,0)==hi-1 and x%2 and y%2)))]
        choices.append(opts); tv=[var(('t',i,x,y)) for x,y in opts]
        add(*tv)
        for p0,q0 in combinations(tv,2): add(-p0,-q0)
        for (x,y),tv0 in zip(opts,tv):
            for col,count in [('B',x),('C',y),('A',x*y+correction.get(i,0))]:
                es=[edge(col,i,j) for j in range(n) if i!=j]
                for sub in combinations(es,count+1): add(-tv0,*(-v for v in sub))
                for sub in combinations(es,len(es)-count+1): add(-tv0,*sub)
    for i,j in E:
        for (b1,c1),(b2,c2) in product(choices[i],choices[j]):
            t1=var(('t',i,b1,c1)); t2=var(('t',j,b2,c2))
            if (i,j) not in exB and c1!=c2: add(-t1,-t2,-edge('B',i,j))
            if (i,j) not in exC and b1!=b2: add(-t1,-t2,-edge('C',i,j))
    return ids,clauses

def run(case,solver,out):
    n,D,j,p=case; ids,c=encode(n,D,p)
    stem=out/f'n{n:02d}-D{D}-{j:04d}'; cnf=stem.with_suffix('.cnf'); cert=stem.with_suffix('.lrat')
    cnf.write_text(f'p cnf {len(ids)} {len(c)}\n'+''.join(' '.join(map(str,row))+' 0\n' for row in c))
    if () in c:
        cert.write_text(f'{len(c)+1} 0 {c.index(())+1} 0\n')
        return n,j,p,'UNSAT',len(ids),len(c),hashlib.sha256(cert.read_bytes()).hexdigest()
    try:
        cp=subprocess.run([solver,'-q','--lrat','--no-binary',str(cnf),str(cert)],capture_output=True,text=True,timeout=120)
    except subprocess.TimeoutExpired:
        return n,j,p,'TIMEOUT',len(ids),len(c),''
    if cp.returncode==10:
        vals={int(v) for line in cp.stdout.splitlines() if line.startswith('v ') for v in line[2:].split() if int(v)>0}
        edges={col:[key[1:] for key,v in ids.items() if key[0]==col and v in vals] for col in ['A','B','C']}
        return n,j,p,'SAT',len(ids),len(c),edges
    if cp.returncode!=20:
        return n,j,p,'ERR'+str(cp.returncode),len(ids),len(c),cp.stderr[-500:]
    return n,j,p,'UNSAT',len(ids),len(c),hashlib.sha256(cert.read_bytes()).hexdigest()

def main():
    if len(sys.argv)<4: raise SystemExit("usage: script.py CADICAL OUT D [N ...]")
    solver=sys.argv[1]; out=Path(sys.argv[2]); out.mkdir(exist_ok=True,parents=True)
    D=int(sys.argv[3]); ns=list(map(int,sys.argv[4:])) or list(range(D+3,D*D+1))
    cases=[(n,D,j,p) for n in ns for j,p in enumerate(profiles(n,D))]
    print('cases',len(cases),flush=True)
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
        results=list(pool.map(lambda x:run(x,solver,out),cases))
    rows=[]
    for n in ns:
        rs=[x for x in results if x[0]==n]
        print(n,len(rs),{status:sum(x[3]==status for x in rs) for status in sorted(set(x[3] for x in rs))},flush=True)
    for x in results:
        n,j,p,status,nvars,nclauses,detail=x
        stem=out/f'n{n:02d}-D{D}-{j:04d}'
        row={'n':n,'index':j,'profile':p,'status':status,'variables':nvars,'clauses':nclauses}
        if status=='UNSAT':
            row.update({'cnf_sha256':hashlib.sha256(stem.with_suffix('.cnf').read_bytes()).hexdigest(),
                        'lrat_sha256':detail,'lrat_bytes':stem.with_suffix('.lrat').stat().st_size,
                        'lrat_actions':sum(1 for _ in stem.with_suffix('.lrat').open())})
        else: row['detail']=detail
        rows.append(row)
    canonical=''.join(f"{r['n']}\t{r['index']}\t{r['profile']}\t{r['variables']}\t{r['clauses']}\t{r.get('cnf_sha256','')}\t{r.get('lrat_sha256','')}\t{r.get('lrat_actions',0)}\n" for r in rows)
    manifest={'D':D,'orders':ns,'solver':'CaDiCaL 2.1.2','canonical_sha256':hashlib.sha256(canonical.encode()).hexdigest(),'profiles':rows}
    (out/'results.json').write_text(json.dumps(manifest,indent=2)+'\n')
    if any(x[3]!='UNSAT' for x in results):
        for x in results:
            if x[3]!='UNSAT': print('NON-UNSAT',x,flush=True)
        raise SystemExit(1)
    print('all profiles UNSAT; see results.json',flush=True)

if __name__=='__main__': main()
