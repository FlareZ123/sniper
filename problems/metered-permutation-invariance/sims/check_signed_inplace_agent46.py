#!/usr/bin/env python3
import itertools, subprocess, random, os, sys

def verify(exe, cap, cases=120):
    rng=random.Random(4602);checked=0
    for _ in range(cases):
        n=rng.randrange(3,8);t=rng.randrange(2,min(n,5));sign=rng.choice([-1,1]);a=rng.randrange(1,20);b=rng.randrange(1,8);H=rng.randrange(1,9)
        qq=list(itertools.permutations(range(n),t));ix={q:i for i,q in enumerate(qq)};ws=[];rows=[];f=[]
        L,R=sorted([sign*a,sign*(a-b*t)]);den=R-L;mn=L*cap//den;mx=R*cap//den
        for q in qq:
            occ=set(q);run=n-1-max(set(range(n))-occ);f.append(sign*(a-b*run)*cap//den)
            row=[]
            for x in range(n):
                y=next((z for z in range(x,n) if z not in occ),None)
                if y is not None:row.append(ix[q[1:]+(y,)])
            rows.append(row)
            old=set();w=1
            for y in q:
                x=max((z for z in range(y) if z not in old),default=-1);w*=y-x;old.add(y)
            ws.append(w)
        want=[]
        for h in range(1,H+1):
            L=(n if mn<0 else n-t)*mn;R=(n if mx>0 else n-t)*mx;den=max(1,R-L);off=L*cap//den
            f=[sum(f[j] for j in row)*cap//den for row in rows];mn,mx=min(f),max(f);dot=sum(x*y for x,y in zip(ws,f));want.append((h,mn,mx,cap,den,off,dot));checked+=len(qq)
            if mn>0:break
        p=subprocess.run([exe,str(n),str(t),str(H),str(sign),str(a),str(b),'0'],capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'1'},check=True)
        got=[tuple(map(int,line.split())) for line in p.stdout.splitlines() if not line.startswith('#')]
        assert got==want,(n,t,sign,a,b,got,want,p.stderr)
    print(f'PASS {cases} independent literal exact signed comparisons; {checked} full state-iterations')
if __name__=='__main__':verify(sys.argv[1],int(sys.argv[2]))
