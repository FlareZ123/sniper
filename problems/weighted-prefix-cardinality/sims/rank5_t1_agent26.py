"""Exact rank-five, singleton b and ab (or ba), certificate. Python 3 stdlib.
Compile companion C++17 with -O2 and assertions ENABLED. No numerical LP.
"""
from fractions import Fraction as F
from math import comb
from functools import lru_cache
from collections import Counter
from pathlib import Path
import subprocess, tempfile

@lru_cache(None)
def g(r,k):
    if k<0: return 0
    if r==0: return 3**k
    return sum(comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))
def cost(i,j,k):
    return g(j-i,k) if i<j else 2**(i-j)*g(0,k-i+j)
def decode(v): return bin(v)[3:].translate(str.maketrans('01','ab'))

def automaton(base,d=5):
    pref={''}
    for w in base: pref.update(w[:i] for i in range(1,len(w)+1))
    trie={w:tuple(w+c if w+c in pref else None for c in 'ab') for w in pref}
    base=set(base)
    init=(frozenset({(0,0)}),frozenset({''}))
    def step(s,c):
        hi,lo=s; nxt=set(); accept=False
        for a,b in hi:
            if c=='a':
                if a==d: continue
                aa,bb=a+1,b
            else: aa,bb=a,min(2,b+1)
            nxt.add((aa,bb)); accept|=bb==2
        ln={trie[w][c=='b'] for w in lo}; ln.discard(None)
        if accept or ln&base: nxt.add((0,0)); ln.add('')
        # Dominance preserves all future transitions/acceptance of the high NFA.
        least=d+1; keep=set()
        for a,b in sorted(nxt,key=lambda p:(-p[1],p[0])):
            if a<least: keep.add((a,b)); least=a
        ln={w for w in ln if any(trie[w])}
        if not keep and not ln: return None
        return frozenset(keep),frozenset(ln)
    states=[init]; index={init:0}; rows=[]
    for s in states:
        row=[]
        for i in range(2*d+1):
            t=step(s,'b')
            if t is not None:
                if t not in index: index[t]=len(states); states.append(t)
                row.append((i,index[t]))
            s=step(s,'a')
            if s is None: break
        else: assert s is None or step(s,'b') is None
        rows.append(row)
    return rows

def certify(rows,x,scale=10**5):
    a,b=x.numerator,x.denominator
    maxg=max(g for row in rows for g,_ in row)
    p=[a**g*b**(maxg-g) for g in range(maxg+1)]; den=b**maxg
    q=[10**7]*len(rows)
    for _ in range(20):
        u=[sum(p[g]*q[j] for g,j in row) for row in rows]; z=max(u)
        q=[max(1,v*10**7//z) for v in u]
    v=[sum(p[g]*q[j] for g,j in row) for row in rows]
    y=F(min(qi*den*scale//vi for qi,vi in zip(q,v)),scale)
    assert 0<y<1 and all(y.numerator*vi<=y.denominator*qi*den for qi,vi in zip(q,v))
    return y

def envelope(j,s,base,groups,x,y):
    X,U=x.numerator,x.denominator; Y,V=y.numerator,y.denominator
    den=U**5*V**s
    mass={(i,t):X**i*U**(5-i)*Y**t*V**(s-t) for i in range(6) for t in range(1,s+1)}
    K=den-sum(mass[w.count('a'),1] for w in base)
    assert K>=0
    segments=[]
    for (i,mask),n in groups.items():
        points=[(0,0)]
        for t in range(s,1,-1):
            if mask>>t&1:
                c=cost(i,j,s-t); m=mass[i,t]
                if c>points[-1][1]:
                    assert m>points[-1][0]
                    while len(points)>1:
                        a,b=points[-2:]
                        if (b[1]-a[1])*(m-b[0])>(c-b[1])*(b[0]-a[0]): break
                        points.pop()
                    points.append((m,c))
        for a,b in zip(points,points[1:]): segments.append((b[0]-a[0],b[1]-a[1],n))
    segments.sort(key=lambda t:F(t[1],t[0]),reverse=True)
    ans=0
    for m,c,n in segments:
        if K>=m*n: K-=m*n; ans+=c*n
        else: return F(ans)+F(c*K,m)
    return F(ans)

def check(base,groups):
    rows=automaton(base); y0=certify(rows,F(2,3)); gap=1-F(1,3)/y0
    assert gap>0
    cuts=[next(s for s in range(20) if 1-F(g(j,s))/(3**s*F(3,2)**j)<gap) for j in range(1,6)]
    assert max(cuts)<=8
    todo=[]; counts=Counter()
    for j,cut in enumerate(cuts,1):
        for s in range(1,cut):
            B=g(j,s)-sum(cost(w.count('a'),j,s-1) for w in base)
            assert B>=0
            ub=sum(n*max([0]+[cost(i,j,s-t) for t in range(2,s+1) if mask>>t&1]) for (i,mask),n in groups.items())
            if ub<=B: counts['core']+=1
            else: todo.append((j,s,B))
    xs=[F(2,3)]+[F(i,100) for i in [70,72,74,68,65,63,60,58,56,54,76,78,80,82,84,86,88,90,52,50,48,46,44,42,40,38,36,34,32,30]]
    for x in xs:
        if not todo: break
        y=certify(rows,x); rem=[]
        for j,s,B in todo:
            if envelope(j,s,base,groups,x,y)<B+1: counts['pressure']+=1
            else: rem.append((j,s,B))
        todo=rem
    return cuts,todo,counts

def main():
    with tempfile.TemporaryDirectory() as td:
        exe=str(Path(td)/'rank5')
        subprocess.run(['g++','-std=c++17','-O2',str(Path(__file__).with_suffix('.cpp')),'-o',exe],check=True)
        text=subprocess.check_output([exe],text=True)
        total=Counter(); sizes=Counter(); maxima=[0]*5
        for line in text.splitlines():
            w=line.split(); k=w.index('0'); ids=list(map(int,w[:k])); base=list(map(decode,ids)); groups=Counter()
            for v,m in (map(int,u.split(':')) for u in w[k+1:]): groups[(decode(v).count('a'),m)]+=1
            cuts,todo,counts=check(base,groups); total.update(counts); sizes[len(base)]+=1
            maxima=[max(a,b) for a,b in zip(maxima,cuts)]
            for j,s,B in todo:
                ub,N,ncolors=map(int,subprocess.check_output([exe,str(j),str(s),*map(str,ids)],text=True).split())
                print('color',base,j,s,'bound',ub,'budget',B,'vertices',N,'classes',ncolors)
                assert ub<=B
                total['color']+=1
        assert sum(sizes.values())==379
        print('bases',sorted(sizes.items()),'cutoffs',maxima,'finite certificates',dict(total))

if __name__=='__main__': main()
