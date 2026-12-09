"""Strict H2 screen, for every pure-b marker b^m (A<=5, B>=1)."""
from rank5_t1_agent26 import *
from rank5_t2_agent26 import env
import sys

XS=[F(2,3)]+[F(i,100) for i in [70,72,74,68,65,63,60,58,56,54,76,78,80,82,84,86,88,90,52,50,48,46,44,42,40,38,36,34,32,30]]
def screen(exe,m):
    p=subprocess.Popen([exe,str(m)],stdout=subprocess.PIPE,text=True);stats=Counter();count=0;bad=[];maxcut=0
    for line in p.stdout:
        w=line.split();k=w.index('0');ids=list(map(int,w[:k]));base=list(map(decode,ids));groups=Counter();count+=1
        for v,r,q,mask in (map(int,u.split(':')) for u in w[k+1:]):groups[(decode(v).count('a'),mask)]+=1
        rows=automaton([w for w in base if w.count('b')==1]);y=certify(rows,F(2,3));gap=1-F(1,3)/y
        j=2;cut=next(s for s in range(20) if 1-F(g(j,s))/(3**s*F(3,2)**j)<gap);maxcut=max(cut,maxcut);todo=[]
        for s in range(1,cut):
            B=g(j,s)-sum(cost(w.count('a'),j,s-w.count('b')) for w in base)-1
            if B<0:bad.append((ids,j,s,B));continue
            ub=sum(n*max([0]+[cost(i,j,s-t) for t in range(2,s+1) if mask>>t&1]) for (i,mask),n in groups.items())
            if ub<=B:stats['core']+=1
            else:todo.append((s,B))
        for x in XS:
            if not todo:break
            y=certify(rows,x);rem=[]
            for s,B in todo:
                classes=[([(i,t) for t in range(2,s+1) if mask>>t&1],n) for (i,mask),n in groups.items()]
                if env(j,s,base,classes,x,y)<B+1:stats['pressure']+=1
                else:rem.append((s,B))
            todo=rem
        bad.extend((ids,j,s,B) for s,B in todo)
    assert p.wait()==0 and count==(1490 if m==1 else 5182);assert maxcut<=5
    print('m',m,'bases',count,'cutoff',maxcut,'stats',dict(stats),'unresolved',len(bad),'negative base',sum(x[3]<0 for x in bad),flush=True)
    for c in bad[:10]:print(' ',list(map(decode,c[0])),c[1:],flush=True)
    return bad
if __name__=='__main__':
    exe='./rank5_low_tails_for_strict';subprocess.run(['g++','-std=c++17','-O2','rank5_low_tails_agent26.cpp','-o',exe],check=True)
    literal='./rank5_strict_h2_literal';subprocess.run(['g++','-std=c++17','-O3','rank5_strict_h2_literal_agent26.cpp','-o',literal],check=True)
    for m in (map(int,sys.argv[1:]) if len(sys.argv)>1 else [0,1,2,3,4]):
        bad=screen(exe,m)
        pro=subprocess.Popen([literal],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
        for ids,j,s,B in bad:
            assert B>=0,(m,ids,j,s,B)
            pro.stdin.write(' '.join(map(str,[j,s,B,len(ids),*ids]))+'\n');pro.stdin.flush()
            ans=pro.stdout.readline().split();assert ans[0]=='PASS',(m,ids,j,s,B,ans)
            print('literal certificate',m,ids,j,s,B,ans,flush=True)
        pro.stdin.close();assert pro.wait()==0
    print('All strict H2 cases PASS',flush=True)
