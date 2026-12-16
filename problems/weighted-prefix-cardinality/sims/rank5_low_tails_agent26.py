"""Exact replay of H1,H2 for every marker and H3 for singleton b.
C++17, Python standard library, assertions enabled.
"""
from rank5_t1_agent26 import *
from rank5_t2_agent26 import env


def screen(exe,m):
    src=subprocess.Popen([exe,str(m)],stdout=subprocess.PIPE,text=True)
    jmax=3 if m==1 else 2
    total=Counter();cutsmax=[0]*jmax;count=0
    for line in src.stdout:
        w=line.split();k=w.index('0');base=list(map(decode,map(int,w[:k])));groups=Counter()
        for v,p,q,mask in (map(int,u.split(':')) for u in w[k+1:]):groups[(decode(v).count('a'),mask)]+=1
        rows=automaton([w for w in base if w.count('b')==1]);y=certify(rows,F(2,3));gap=1-F(1,3)/y
        cuts=[next(s for s in range(20) if 1-F(g(j,s))/(3**s*F(3,2)**j)<gap) for j in range(1,jmax+1)]
        cutsmax=[max(a,b) for a,b in zip(cutsmax,cuts)];assert max(cuts)<=6
        todo=[]
        for j,cut in enumerate(cuts,1):
            for s in range(1,cut):
                B=g(j,s)-sum(cost(w.count('a'),j,s-w.count('b')) for w in base);assert B>=0,(base,j,s,B)
                ub=sum(n*max([0]+[cost(i,j,s-t) for t in range(2,s+1) if mask>>t&1]) for (i,mask),n in groups.items())
                if ub<=B:total['core']+=1
                else:todo.append((j,s,B))
        xs=[F(2,3)]+[F(i,100) for i in [70,72,74,68,65,63,60,58,56,54,76,78,80,82,84,86,88,90,52,50,48,46,44,42,40,38,36,34,32,30]]
        for x in xs:
            if not todo:break
            y=certify(rows,x);rem=[]
            for j,s,B in todo:
                classes=[([(i,t) for t in range(2,s+1) if mask>>t&1],n) for (i,mask),n in groups.items()]
                if env(j,s,base,classes,x,y)<B+1:total['pressure']+=1
                else:rem.append((j,s,B))
            todo=rem
        assert not todo,(m,base,todo);count+=1
    assert src.wait()==0;assert count==(1490 if m==1 else 5182)
    assert cutsmax==([3,4,6] if m==1 else [3,5])
    print('m',m,'bases',count,'cutoffs',cutsmax,'finite certificates',dict(total),flush=True)


def main():
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'rank5')
        subprocess.run(['g++','-std=c++17','-O2',str(Path(__file__).with_suffix('.cpp')),'-o',exe],check=True)
        for m in [0,1,2,3,4]:screen(exe,m)

if __name__=='__main__':main()
