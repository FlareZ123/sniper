"""Exact rank-five singleton-b replay. Python 3, C++17, scipy/numpy.
Floating LP proposals are never accepted without an integer dual bound.
Run `python rank5_singleton_replay_agent26.py strict` for strict H3/H4.
Use `sparse` for the additional paid-carry H5 frontier (must pass to claim it).
"""
from rank5_t1_agent26 import *
from rank5_t2_agent26 import env
import rank5_singleton_dual_agent26 as dual
import multiprocessing as mp
import sys,time

XS=[F(2,3)]+[F(i,100) for i in [70,72,74,68,65,63,60,58,56,54,76,78,80,82,84,86,88,90,52,50,48,46,44,42,40,38,36,34,32,30]]


def screen(exe,sparse):
    p=subprocess.Popen([exe,'bases'],stdout=subprocess.PIPE,text=True);stats=Counter();cases=[];count=0
    for line in p.stdout:
        w=line.split();k=w.index('0');ids=list(map(int,w[:k]));base=list(map(decode,ids));groups=Counter();types=set();count+=1
        cnt=Counter(w.count('a') for w in base)
        if sparse and (cnt[1] or cnt[2]>1 or cnt[3]>1):stats['excluded_base']+=1;continue
        for v,mask in (map(int,u.split(':')) for u in w[k+1:]):
            i=decode(v).count('a')
            if sparse and i==1:mask&=~(1<<2)
            if sparse and i in (2,3):
                for t in range(2,8):
                    if mask>>t&1:types.add((i,t))
            elif mask:groups[(i,mask)]+=1
        for i,t in types:groups[(i,1<<t)]+=1
        rows=automaton(base);y=certify(rows,F(2,3));gap=1-F(1,3)/y;todo=[]
        for j in ([5] if sparse else [3,4]):
            cut=next(s for s in range(20) if 1-F(g(j,s))/(3**s*F(3,2)**j)<gap);assert cut<=8
            for s in range(1,cut):
                B=g(j,s)-sum(cost(w.count('a'),j,s-w.count('b')) for w in base)-int(not sparse);assert B>=0,(base,j,s,B)
                ub=sum(n*max([0]+[cost(i,j,s-t) for t in range(2,s+1) if mask>>t&1]) for (i,mask),n in groups.items())
                if ub<=B:stats['core']+=1
                else:todo.append((j,s,B))
        for x in XS:
            if not todo:break
            y=certify(rows,x);rem=[]
            for j,s,B in todo:
                classes=[([(i,t) for t in range(2,s+1) if mask>>t&1],n) for (i,mask),n in groups.items()]
                if env(j,s,base,classes,x,y)<B+1:stats['pressure']+=1
                else:rem.append((j,s,B))
            todo=rem
        cases.extend((ids,j,s,B) for j,s,B in todo)
    assert p.wait()==0 and count==1490
    print('bases',count,'screen',dict(stats),'literal cases',len(cases),flush=True)
    return cases


def init(exe,sparse):
    global graph
    dual.SPARSE=sparse
    graph=subprocess.Popen([exe],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)


def solve_root(case):
    ok,bound,round,num,_=dual.solve(case,graph,rounds=10)
    if ok:return case,True,{'root':1}
    return case,False,{'root_failed':1,'bound':str(bound)}


def solve_branch(case):
    st=Counter();ok=dual.branch(case,graph,stats=st,maxdepth=40,maxnodes=3000)
    return case,ok,dict(st)


def main():
    sparse=len(sys.argv)>1 and sys.argv[1]=='sparse';workers=int(sys.argv[2]) if len(sys.argv)>2 else 3
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'rank5')
        subprocess.run(['g++','-std=c++17','-O2',str(Path(__file__).with_name('rank5_singleton_graph_agent26.cpp')),'-o',exe],check=True)
        cases=screen(exe,sparse);rem=[];stats=Counter()
        with mp.Pool(workers,initializer=init,initargs=(exe,sparse)) as p:
            for case,ok,st in p.imap_unordered(solve_root,cases,chunksize=2):
                stats['root' if ok else 'root_failed']+=1
                if not ok:rem.append(case)
            print('root certificates',dict(stats),flush=True)
            fail=[]
            for case,ok,st in p.imap_unordered(solve_branch,rem,chunksize=1):
                stats['branch' if ok else 'branch_failed']+=1
                if not ok:fail.append(case);print('UNRESOLVED',list(map(decode,case[0])),case[1:],st,flush=True)
            print('TOTAL',dict(stats),'unresolved',len(fail),flush=True)
            assert not fail,fail

if __name__=='__main__':main()
