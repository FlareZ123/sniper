#!/usr/bin/env python3
"""Complete S(10,3) residual replay. Requires the prior exact link census."""
import collections, concurrent.futures, itertools as I, math, subprocess, sys, tempfile
from pathlib import Path
from ten_spectrum_agent3 import data, feasible, tm, qi, pairbits, trips

# Already excluded by the global degree/excess DP in ten_spectrum_agent3.py.
GLOBAL_EXCLUDED={(55,32),(55,33),(56,34),(57,36)}

def build_jobs(graphs):
    base=collections.Counter(); forced=collections.Counter(); jobs=[]
    for L in graphs:
        d=data(L)
        if d is None:continue
        ell,Y,odd,s,pmax=d
        N=[not (t&L) for t in tm]
        good=[Q for Q in qi if not any(N[i] for i in Q)]
        q0=len(good); c0=len(set(i for Q in good for i in Q))
        deg=[sum(bool(L&pairbits[tuple(sorted((i,j)))]) for j in range(9) if i!=j) for i in range(9)]
        nd=[sum(g and i in t for g,t in zip(N,trips)) for i in range(9)]
        demand=[max(0,ell-deg[i]-nd[i]+(9-deg[i])//2) for i in range(9)]
        top=sorted((sum(i in Q for Q in good) for i in range(84) if not N[i]),reverse=True)
        for m in range(55,60):
            for a in range(m+1):
                if (m,a) in GLOBAL_EXCLUDED or not feasible(m,a) or 10*ell>3*a:continue
                b=m-a; E=7*a+b-210; F=a+4*b-120
                for h in range(max(0,(36-ell+2)//3),min(b,(36-ell+F)//3)+1):
                    f=ell+3*h-36; z=b-h; g=F-f; k=Y-4*z+g
                    if not (0<=6*ell+a+h-84<=E) or 2*f<odd or not 0<=k<=Y or s[z]>g or pmax<z-g:continue
                    base[m,a]+=1
                    # Demand on uncovered Y triples from the minimum A-degree,
                    # and the maximum number of forced good quads they can delete.
                    if h>84-Y:continue
                    deletion=sum(top[:k]); qmin=max(0,q0-deletion)
                    if sum(demand)>3*k or max(demand)>k or qmin>z or 4*qmin-c0>g or Y-k-c0>3*(z-qmin):continue
                    forced[m,a]+=1
                    jobs.append((m,a,L,ell,h,f,Y,z,g,k,pmax))
    return base,forced,sorted(jobs)

def key(r):
    m,a,L,ell,h,f,Y,z,g,k,pmax=r
    return m,L,ell,Y,z,g,k,pmax

def run_batch(exe, rows, relax):
    if not rows:return []
    with tempfile.TemporaryDirectory(prefix='sniper-ten-') as td:
        p=Path(td)/'jobs.txt';p.write_text(''.join(' '.join(map(str,r))+'\n' for r in rows))
        cmd=[str(exe),str(p),'0']+(['relax'] if relax else [])
        res=subprocess.run(cmd,check=True,text=True,capture_output=True)
    lines=res.stdout.splitlines()
    if any(line.startswith('WITNESS') for line in lines):
        raise AssertionError('New witness:\n'+res.stdout)
    assert len(lines)==len(rows),(len(lines),len(rows),res.stderr)
    out=[]
    for r,line in zip(rows,lines):
        t=tuple(map(int,line.split())); assert len(t)==17,t
        assert t[:6]==(r[0],r[1],r[2],r[3],r[4],r[9]),(r,t)
        assert t[-3]==0 and t[-1]==0,t  # no witness or aborted job
        assert t[-2] in (0,1) and (relax or t[-2]==0),t
        out.append((r,t))
    return out

def run_all(exe,rows,relax,workers):
    # Deterministic cost-balanced chunks; all are checked for exact completion.
    chunks=[[] for _ in range(max(1,workers*8))]
    ranked=sorted(rows,key=lambda r:(r[9],-r[8],r[2]),reverse=True)
    for i,r in enumerate(ranked):chunks[i%len(chunks)].append(r)
    out=[]
    with concurrent.futures.ThreadPoolExecutor(max_workers=workers) as pool:
        fs=[pool.submit(run_batch,exe,c,relax) for c in chunks if c]
        for fut in concurrent.futures.as_completed(fs):
            out.extend(fut.result())
    assert sorted(r for r,t in out)==sorted(rows)
    return out

def summarize(label,res):
    stats=collections.defaultdict(lambda:[0]*10)
    for r,t in res:
        x=stats[r[0]];x[0]+=1
        for i,v in enumerate(t[6:14]):x[i+1]+=v
        x[9]+=t[-2]
    print(label,'m: [jobs,U_nodes,U_leaves,N_nodes,N_leaves,pack_nodes,pack_leaves,outer_nodes,outer_leaves,relax_pass]',flush=True)
    for m,x in sorted(stats.items()):print(m,x,flush=True)

def main():
    graphs=list(map(int,Path(sys.argv[1]).read_text().split()))
    assert len(set(graphs))==len(graphs)==6261
    exe=Path(sys.argv[2]).resolve();workers=int(sys.argv[3]) if len(sys.argv)>3 else 4
    base,forced,jobs=build_jobs(graphs)
    print('base link jobs by (m,a)',sorted(base.items()),flush=True)
    print('after forced-good/degree inequalities',sorted(forced.items()),flush=True)
    groups=collections.defaultdict(list)
    for r in jobs:groups[key(r)].append(r)
    # At fixed group, maximum a minimizes h. Only the monotone h-smallest
    # weight bound uses h in relaxation; all other constraints ignore a,h,f.
    reps=[max(rr,key=lambda r:r[1]) for rr in groups.values()]
    print('groups by m',sorted(collections.Counter(r[0] for r in reps).items()),flush=True)
    relaxed=run_all(exe,reps,True,workers);summarize('RELAX',relaxed)
    residual=[r for rr,t in relaxed if t[-2] for r in groups[key(rr)]]
    print('exact residual by (m,a)',sorted(collections.Counter((r[0],r[1]) for r in residual).items()),flush=True)
    exact=run_all(exe,residual,False,workers);summarize('EXACT',exact)
    print('COMPLETE: no sizes 55..59; zero witnesses, zero aborts.',flush=True)

if __name__=='__main__':main()
