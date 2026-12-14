#!/usr/bin/env python3
"""One-error D=3 exclusion by disjoint-color CNF and exhaustive degree profiles.
The profile restrictions use the analytic red/blue degree-transport identities.
No bound on exceptional multiplicity except the literal witness count.
"""
from itertools import combinations, product
from pathlib import Path
import subprocess, sys, json, concurrent.futures, hashlib, time

def profiles(n,D):
    lo=max(1,n-1-D); hi=n-1
    within=lambda a:lo<=a<=hi
    # For n>=7,D=3, lo>=3. Thus c_u,b_v>0 in low-zero.
    for a in range(2):
        for b,c,t,q in product(range(2,D+2),range(2,D+2),range(1,n),range(1,n)):
            if not a and max(b,c)>D:continue
            if b+c>hi or t+c-1>hi or b-1+q>hi:continue
            if not all(map(within,(b*c-1,t*(c-1)+a,(b-1)*q+a))):continue
            for m in range(1,min(t,q,n-2)+1):
                if a and m!=1:continue
                if b*c-1==hi and (b%2 or c%2):continue
                if b*c-1==hi-1 and b%2 and c%2:continue
                if (b,t)>(c,q):continue
                yield ('low',a,m,b,c,t,q)
    for r,s,b,c,k in product(range(1,D+1),range(1,D+1),range(1,n),range(1,n),range(1,n-2)):
        if not within(r*s):continue
        if b+k+s>hi or r+c+k>hi or b+c>hi:continue
        if k+1>min(b+k,c+k,n-3):continue
        if not all(map(within,((b+k)*s-k,r*(c+k)-k,b*c+k))):continue
        if r*s==hi and (r%2 or s%2):continue
        if r*s==hi-1 and r%2 and s%2:continue
        if (r,b)>(s,c):continue
        yield ('excess',r,s,b,c,k)

def encode(n,D,profile):
    E=list(combinations(range(n),2)); ids={}; clauses=[]
    def var(key):
        if key not in ids: ids[key]=len(ids)+1
        return ids[key]
    def edge(c,i,j): return var((c,min(i,j),max(i,j)))
    def add(*xs): clauses.append(tuple(xs))
    lo=max(1,n-1-D); hi=n-1
    if profile[0]=='low':
        _,a,m,b,c,t,q=profile
        R=list(range(2,2+m)); S=[]
        types={0:(t,c-1),1:(b-1,q),**{w:(b,c) for w in R}}
        correction={0:a,1:a,**{w:-1 for w in R}}
        # Red exceptional edges 0-R, blue 1-R.
        exB={(0,w) for w in R}; exC={(1,w) for w in R}
    else:
        _,r,s,b,c,k=profile
        R=list(range(3,k+4)); S=[2]; a=1
        types={0:(b+k,s),1:(r,c+k),2:(b,c),**{w:(r,s) for w in R}}
        correction={0:-k,1:-k,2:k}
        exB={(1,2)}; exC={(0,2)}
    for i,j in E: add(-edge('B',i,j),-edge('C',i,j))
    add(edge('A',0,1) if a else -edge('A',0,1))
    for i in range(n):
        av=[edge('A',i,j) for j in range(n) if i!=j]
        for subset in combinations(av,min(D,n-2)+1): add(*subset)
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
                for p,q0 in combinations(ws,2): add(-p,-q0)
    # One-hot literal degree type, guarded cardinality and transport.
    choices=[]
    for i in range(n):
        opts=[types[i]] if i in types else [(b0,c0) for b0 in range(1,n) for c0 in range(1,n-b0) if lo<=b0*c0<=hi]
        opts=[(b0,c0) for b0,c0 in opts if lo<=b0*c0+correction.get(i,0)<=hi and b0+c0<=hi and not (i>1 and ((b0*c0+correction.get(i,0)==hi and (b0%2 or c0%2)) or (b0*c0+correction.get(i,0)==hi-1 and b0%2 and c0%2)))]
        choices.append(opts)
        tv=[var(('t',i,b0,c0)) for b0,c0 in opts]
        add(*tv)
        for p,q0 in combinations(tv,2): add(-p,-q0)
        for (b0,c0),tv0 in zip(opts,tv):
            for col,count in [('B',b0),('C',c0),('A',b0*c0+correction.get(i,0))]:
                es=[edge(col,i,j) for j in range(n) if i!=j]
                for subset in combinations(es,count+1): add(-tv0,*(-x for x in subset))
                for subset in combinations(es,len(es)-count+1): add(-tv0,*subset)
    for i,j in E:
        for (b1,c1),(b2,c2) in product(choices[i],choices[j]):
            t1=var(('t',i,b1,c1));t2=var(('t',j,b2,c2))
            if (i,j) not in exB and c1!=c2: add(-t1,-t2,-edge('B',i,j))
            if (i,j) not in exC and b1!=b2: add(-t1,-t2,-edge('C',i,j))
    return ids,clauses

def run(case,solver,out):
    n,D,j,p=case; ids,c=encode(n,D,p); stem=out/f'n{n:02d}-{j:03d}'; cnf=stem.with_suffix('.cnf'); cert=stem.with_suffix('.lrat');
    cnf.write_text(f'p cnf {len(ids)} {len(c)}\n'+''.join(' '.join(map(str,row))+' 0\n' for row in c))
    if () in c:
        cert.write_text(f'{len(c)+1} 0 {c.index(())+1} 0\n')
        return n,j,p,'UNSAT',len(ids),len(c),hashlib.sha256(cert.read_bytes()).hexdigest()
    try:
        cp=subprocess.run([solver,'-q','--lrat','--no-binary',str(cnf),str(cert)],capture_output=True,text=True,timeout=8)
    except subprocess.TimeoutExpired: return n,j,p,'TIMEOUT',0,0,''
    if cp.returncode==10:
        vals={int(v) for line in cp.stdout.splitlines() if line.startswith('v ') for v in line[2:].split() if int(v)>0}
        edges={col:[key[1:] for key,v in ids.items() if key[0]==col and v in vals] for col in ['A','B','C']}
        return n,j,p,'SAT',len(ids),len(c),edges
    if cp.returncode!=20: return n,j,p,'ERR'+str(cp.returncode),len(ids),len(c),cp.stderr[-500:]
    return n,j,p,'UNSAT',len(ids),len(c),hashlib.sha256(cert.read_bytes()).hexdigest()

def main():
    solver=sys.argv[1]; out=Path(sys.argv[2]); out.mkdir(exist_ok=True,parents=True)
    ns=list(map(int,sys.argv[3:])) or list(range(7,14)); cases=[(n,3,j,p) for n in ns for j,p in enumerate(profiles(n,3))]
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:
        results=list(pool.map(lambda x:run(x,solver,out),cases))
    for n in ns:
        rs=[x for x in results if x[0]==n];print(n,len(rs),{s:sum(x[3]==s for x in rs) for s in set(x[3] for x in rs)})
    for x in results:
        if x[3]!='UNSAT': print(x)
    (out/'results.json').write_text(json.dumps(results,indent=2)+'\n')
if __name__=='__main__':main()
