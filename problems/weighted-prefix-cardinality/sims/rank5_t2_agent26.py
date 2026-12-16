"""Exact rank-five certificate for b with abb/bba or bab. Stdlib + C++17.
Reuses the t=1 automaton and coefficient routines; run with assertions enabled.
"""
from rank5_t1_agent26 import *


def hull_segments(opts,masses,scores):
    pts=[(0,0)]
    for m,c in sorted((masses[it],scores[it]) for it in opts):
        if m==pts[-1][0]:
            if c<=pts[-1][1]:continue
            pts.pop()
        if c<=pts[-1][1]:continue
        while len(pts)>1:
            a,b=pts[-2:]
            if (b[1]-a[1])*(m-b[0])>(c-b[1])*(b[0]-a[0]):break
            pts.pop()
        pts.append((m,c))
    return [(b[0]-a[0],b[1]-a[1]) for a,b in zip(pts,pts[1:])]


def env(j,s,base,classes,x,y):
    X,U=x.numerator,x.denominator;Y,V=y.numerator,y.denominator
    h=max(s,max(w.count('b') for w in base));den=U**5*V**h
    masses={(i,t):X**i*U**(5-i)*Y**t*V**(h-t) for i in range(6) for t in range(1,h+1)}
    K=den-sum(masses[w.count('a'),w.count('b')] for w in base);assert K>=0
    scores={(i,t):cost(i,j,s-t) for i in range(1,6) for t in range(2,s+1)}
    segments=[]
    for opts,n in classes:
        segments.extend((m,c,n) for m,c in hull_segments(opts,masses,scores))
    segments.sort(key=lambda t:F(t[1],t[0]),reverse=True);ans=0
    for m,c,n in segments:
        if K>=m*n:K-=m*n;ans+=c*n
        else:return F(ans)+F(c*K,m)
    return F(ans)


def types(mask):
    return [(i,t) for i in range(1,6) for t in range(2,8) if mask>>(7*(i-1)+t-1)&1]


def check(ids,base,groups,pro):
    rows=automaton([w for w in base if w.count('b')==1]);y0=certify(rows,F(2,3));gap=1-F(1,3)/y0
    cuts=[next(s for s in range(20) if 1-F(g(j,s))/(3**s*F(3,2)**j)<gap) for j in range(1,6)]
    assert max(cuts)<=8
    todo=[]; counts=Counter()
    for j,cut in enumerate(cuts,1):
        for s in range(1,cut):
            B=g(j,s)-sum(cost(w.count('a'),j,s-w.count('b')) for w in base)
            assert B>=0,(base,j,s,B)
            ub=sum(n*max([0]+[cost(i,j,s-t) for t in range(2,s+1) if mask>>t&1]) for (i,mask),n in groups.items())
            if ub<=B:counts['core']+=1
            else:todo.append((j,s,B))
    xs=[F(2,3)]+[F(i,100) for i in [70,72,74,68,65,63,60,58,56,54,76,78,80,82,84,86,88,90,52,50,48,46,44,42,40,38,36,34,32,30]]
    for x in xs:
        if not todo:break
        y=certify(rows,x);rem=[]
        for j,s,B in todo:
            classes=[([(i,t) for t in range(2,s+1) if mask>>t&1],n) for (i,mask),n in groups.items()]
            if env(j,s,base,classes,x,y)<B+1:counts['pressure']+=1
            else:rem.append((j,s,B))
        todo=rem
    for j,s,B in todo:
        pro.stdin.write(f'{j} {s} {len(ids)} '+' '.join(map(str,ids))+'\n');pro.stdin.flush()
        N,modes=map(int,pro.stdout.readline().split());partitions=[]
        for _ in range(modes):
            row=list(map(int,pro.stdout.readline().split()));assert row[0]==len(row)-1
            partitions.append([types(mask) for mask in row[1:]])
        def bound(p):return sum(max(cost(i,j,s-t) for i,t in opts) for opts in p)
        partitions.sort(key=bound)
        if bound(partitions[0])<=B:counts['color']+=1;continue
        passed=False
        for x in [F(i,100) for i in [68,70,72,74,66,64,62,60,76,78,80,82,84,86,88,90,58,56,54,52,50,48,46,44,42,40,38,36,34,32,30]]:
            y=certify(rows,x)
            if any(env(j,s,base,[(opts,1) for opts in p],x,y)<B+1 for p in partitions):
                counts['color_pressure']+=1;passed=True;break
        assert passed,(base,j,s,B,N)
    return counts


def main():
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'rank5')
        subprocess.run(['g++','-std=c++17','-O2',str(Path(__file__).with_suffix('.cpp')),'-o',exe],check=True)
        for marker,expected in [(11,1244),(13,875)]:
            text=subprocess.check_output([exe,str(marker)],text=True)
            pro=subprocess.Popen([exe],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True,bufsize=1)
            total=Counter();count=0
            for line in text.splitlines():
                w=line.split();k=w.index('0');ids=list(map(int,w[:k]));base=list(map(decode,ids));groups=Counter()
                for v,m in (map(int,u.split(':')) for u in w[k+1:]):groups[(decode(v).count('a'),m)]+=1
                total.update(check(ids,base,groups,pro));count+=1
            pro.stdin.close();assert pro.wait()==0;assert count==expected
            print(decode(marker),'bases',count,'finite certificates',dict(total),flush=True)

if __name__=='__main__':main()
