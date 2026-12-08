#!/usr/bin/env python3
"""Certify one-shortened even-tile permutations against independent bad midpoints.
Builds an exact existential-counterexample CNF, optionally verifies all shifts via LRAT.
"""
import argparse, concurrent.futures, json, os, re, subprocess, tempfile


def cnf(l,k):
    n=1<<k; full=n-1; sums=[0]*n
    for a in range(1,n):
        i=(a&-a).bit_length()-1
        sums[a]=sums[a^(1<<i)]+l+i
    # The only bad-coordinate bits needed are actual unshortened midpoints.
    coords=set()
    for a in range(full):
        for i in range(k):
            if not (a>>i)&1:
                x=2*sums[a]+l+i
                coords.add(x)
                if a: coords.add(x-1)
    coords=sorted(coords); b={x:i+1 for i,x in enumerate(coords)}
    p=[len(b)+1+2*a for a in range(n)]
    q=[x+1 for x in p]
    clauses=[]
    for x in coords:
        if x+1 in b: clauses.append((-b[x],-b[x+1]))
    clauses += [(p[0],),(-q[0],),(-q[full],)]
    for a in range(full):
        for i in range(k):
            if not (a>>i)&1:
                t=a|(1<<i); x=2*sums[a]+l+i
                clauses.append((-p[a],b[x],p[t]))
                if a: clauses.append((-q[a],b[x-1],q[t]))
                clauses.append((-p[a],q[t]))
    return 'p cnf %d %d\n'%(q[full],len(clauses))+''.join(' '.join(map(str,c))+' 0\n' for c in clauses)


def cutoff(k):return k*k+2


def verify_one(task):
    k,l,shifts,data,solver,lean,checker=task
    with tempfile.TemporaryDirectory() as d:
        path=os.path.join(d,'tile.cnf'); proof=os.path.join(d,'tile.lrat')
        with open(path,'w') as f:f.write(data)
        s=subprocess.run([solver,'--lrat','--no-binary',path,proof],capture_output=True,text=True)
        if s.returncode!=20:return dict(k=k,l=l,shifts=shifts,status='FAIL',code=s.returncode,output=s.stdout[-1500:])
        c=subprocess.run([lean,'--run',checker,path,proof],capture_output=True,text=True)
        acts=re.search(r'LRAT actions: (\d+)',c.stdout)
        return dict(k=k,l=l,shifts=shifts,status='PASS' if c.returncode==0 and 'PASS: Lean Std LRAT checker accepted UNSAT certificate' in c.stdout else 'FAIL',actions=int(acts.group(1)) if acts else None,output=c.stdout.strip(),header=data.splitlines()[0])


def main():
    p=argparse.ArgumentParser(); p.add_argument('--l',type=int);p.add_argument('--k',type=int);p.add_argument('--out');p.add_argument('--min-k',type=int,default=2);p.add_argument('--max-k',type=int,default=10);p.add_argument('--workers',type=int,default=2);p.add_argument('--cadical');p.add_argument('--lean');p.add_argument('--checker');a=p.parse_args()
    if a.out:
        with open(a.out,'w') as f:f.write(cnf(a.l,a.k))
        return
    for k in range(a.min_k,a.max_k+1):
        cases={}
        # Equal *complete DIMACS strings*, not equal hashes, are deduplicated.
        for l in range(1,cutoff(k)+1):cases.setdefault(cnf(l,k),[]).append(l)
        tasks=[(k,ls[0],ls,data,a.cadical,a.lean,a.checker) for data,ls in cases.items()]
        bad=0
        with concurrent.futures.ThreadPoolExecutor(a.workers) as pool:
            for res in pool.map(verify_one,tasks):
                print(json.dumps(res),flush=True);bad+=res['status']!='PASS'
        print(json.dumps(dict(k=k,complete=True,distinct=len(cases),bad=bad)),flush=True)
        if bad:break

if __name__=='__main__':main()
