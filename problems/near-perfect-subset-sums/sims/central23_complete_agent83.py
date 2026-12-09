"""End-to-end certificate; arguments are compiled C18 and C45 executables.
Run from any directory; the first-stage Python certificate must be adjacent.
Only integer arithmetic and the Python standard library are used.
"""
from collections import defaultdict
from itertools import product
from math import comb
from pathlib import Path
import subprocess, sys
N, R = comb(46, 23), 23
assert N == 2**4*3**3*5**2*13*29*31*37*41*43

def layers(n):
    d=len(n); f=[[0]*d for _ in range(R+1)];f[0][0]=1
    seen=0
    for x,c in enumerate(n):
        for _ in range(c):
            seen+=1
            for k in range(min(seen,R),0,-1):
                for y in range(d):f[k][y]+=f[k-1][(y-x)%d]
    return f

def incidence(n):
    d=len(n);f=layers(n);assert f[R]==[N//d]*d
    a=[[0]*d for _ in range(d)]
    for x in range(d):
        if not n[x]:continue
        t=[1]+[0]*(d-1)
        for k in range(1,R):t=[f[k][y]-t[(y-x)%d] for y in range(d)]
        for y in range(d):a[y][x]=t[(y-x)%d]
    return a

class Module:
    """Affine equations and row-module evaluations over Z/p^e."""
    def __init__(self,A,b,p,q):
        self.p=p;self.q=q;self.rows=[];self.rest=None;self.ok=True
        d=len(A[0]);a=[[x%q for x in row]+[y%q] for row,y in zip(A,b)]
        i=0
        for c in range(d):
            j=next((j for j in range(i,len(a)) if a[j][c]%p),None)
            if j is None:continue
            a[i],a[j]=a[j],a[i]
            u=pow(a[i][c],-1,q);a[i]=[x*u%q for x in a[i]]
            for j in range(len(a)):
                if j!=i and a[j][c]:
                    z=a[j][c];a[j]=[(x-z*y)%q for x,y in zip(a[j],a[i])]
            self.rows.append(c);i+=1
        self.rows=list(zip(self.rows,a[:i]));tail=a[i:]
        if any(row[-1]%p for row in tail):self.ok=False;return
        assert all(x%p==0 for row in tail for x in row)
        if q>p and tail:
            self.rest=Module([[x//p for x in row[:-1]] for row in tail],
                             [row[-1]//p for row in tail],p,q//p)
            self.ok=self.rest.ok
    def eval(self,v):
        assert self.ok
        p,q=self.p,self.q;v=[x%q for x in v];s=0
        for c,row in self.rows:
            z=v[c];v=[(x-z*y)%q for x,y in zip(v,row)];s=(s+z*row[-1])%q
        if self.rest is None:return s if not any(v) else None
        if any(x%p for x in v):return None
        t=self.rest.eval([x//p for x in v]);return None if t is None else (s+p*t)%q

def rhs(n,A,base,q):
    d=len(n);b=[]
    for y,row in enumerate(A):
        t=(N//(d*q))*(q*(y%base)+base*q*(q-1)//2)
        v=(t-sum(z*n[x]*(x%base) for x,z in enumerate(row)))%(base*q)
        assert v%base==0;b.append(v//base)
    return b

def signed(n,b):
    d=len(n);out=[0]*(2*d)
    for x in range(d):
        y=x+d*(x%2);out[y]=n[x]-b[x];out[(y+d)%(2*d)]=b[x]
    return out

def run(cmd,data=None):
    return subprocess.run(cmd,input=data,text=True,stdout=subprocess.PIPE,check=True).stdout

def records(s):return [tuple(map(int,l.split())) for l in s.splitlines() if l.strip()]

assert len(sys.argv)==3
c18,c45=sys.argv[1:]
old=Path(__file__).with_name('central23_c18_agent83.py')
b9text=run([sys.executable,str(old)],run([c18]))
header,*lines=b9text.splitlines();assert header.startswith('C6 exact PASS')
b9=records('\n'.join(lines));assert len(b9)==60 and len(set(b9))==60
assert records(run([c45,'c5']))==[(9,9,9,9,10)]
b5=records(run([c45,'c10']))
assert set(b5)=={(a,b,(15-a)//2-b,(15-a)//2-b,b)
                 for a in range(1,10,2) for b in range((15-a)//2+1)}
n15text=run([c45,'c15']);n15=records(n15text)
assert n15==[(4,2,2,3,2,3,3,4,2,3,3,4,3,4,4),(4,)+(3,)*14]

# Signed C30: affine first-incidence constraints in the three primary lifts.
left=[];bad=[0,0,0];profiles=records(run([c45,'c30'],n15text));assert len(profiles)==501
for k,*b in profiles:
    n=signed(n15[k],b);A=incidence(n)
    u=[Module(A,rhs(n,A,base,q),p,q) for p,q,base in [(2,8,2),(3,9,3),(5,5,5)]]
    if not all(v.ok for v in u):
        for j,v in enumerate(u):bad[j]+=not v.ok
    else:left.append((k,*b))
assert bad==[373,0,0] and len(left)==128
assert sum(k==0 for k,*b in left)==1
assert all(b[1:]==b[:0:-1] for k,*b in left if k==1)
print('C30: 501 -> 128; ordinary 127, exceptional 1',flush=True)

# C45: both coarse marginals and both first-incidence congruences are
# enforced in the C++ enumeration; only these two exact profiles survive.
profiles45=records(run([c45,'c45'],n15text))
regular=(2,)+(1,)*44
exceptional=list(regular)
for i in [3,6,12,24]:exceptional[i]=0
for i in [21,33,39,42]:exceptional[i]=2
exceptional=tuple(exceptional)
assert profiles45==[(1,*exceptional),(1,*regular)]

# Regular C45: equal large-prime coordinates for opposite singleton fibres.
A=incidence(regular);large=(29,31,37,41,43)
mods=[Module(A,[0]*45,p,p) for p in large]
for x in range(1,23):
    w=[0]*45;w[x]=1;w[45-x]=-1
    assert all(v.eval(w)==0 for v in mods)
assert 2**22 > N//(29*31*37*41*43)==140400
print('Regular C45: all 22 opposite pairs forced equal on large-prime factors; packing exclusion',flush=True)

# Exceptional C45: enumerate all signed tables satisfying the C18/C30
# necessary profiles, then impose its unsigned mod-2 incidence equations.
A=incidence(exceptional);assert N//90%2==0
U=Module(A,[0]*45,2,2);assert U.ok and len(U.rows)==12
rows=[row[:-1] for _,row in U.rows]

def crt(x,y,d):return next(z for z in range(x,d,d//5) if z%5==y)
def sig(b):return tuple(sum(b[i:i+5]) for i in [0,5,10])+tuple(sum(b[i::5]) for i in range(5))
groups=[]
for r in range(3):
    xs=[crt(r+3*i,j,45) for i in range(3) for j in range(5)]
    caps=[exceptional[x] for x in xs]
    masks=[sum(row[x]<<j for j,row in enumerate(rows)) for x in xs]
    d=defaultdict(list)
    for b in product(*(range(x+1) for x in caps)):
        if sum(b)>15:continue
        parity=0
        for x,m in zip(b,masks):
            if x%2:parity^=m
        d[sig(b)].append((b,parity))
    groups.append(d)
assert [(len(d),sum(map(len,d.values()))) for d in groups]==[(8447,15551),(9984,32768),(9984,32768)]
B9={tuple(b[x*u%9] for x in range(9)) for b in b9 for u in [1,2,4,5,7,8]}
B15={tuple(b[x*u%15] for x in range(15)) for k,*b in left if k==1 for u in [1,2,4,7,8,11,13,14]}
assert (len(B9),len(B15))==(174,464)
compat=0;total=0;tested=0;passed=0
for b in B9:
    for c in B15:
        gs=[]
        for r in range(3):
            t=tuple(b[r::3])+tuple(c[crt(r,j,15)] for j in range(5))
            if t not in groups[r]:break
            gs.append(groups[r][t])
        if len(gs)<3:continue
        compat+=1;total+=len(gs[0])*len(gs[1])*len(gs[2])
        for (x,sa),(y,sb),(z,sc) in product(*gs):
            if sa^sb^sc:continue
            full=[0]*45
            for r,g in enumerate((x,y,z)):
                for i in range(3):
                    for j in range(5):full[crt(r+3*i,j,45)]=g[5*i+j]
            assert sum(full)==15
            tested+=1
            if layers(signed(exceptional,full))[R]==[N//90]*90:passed+=1
assert (compat,total,tested,passed)==(6147,491757,33,0)
print('Exceptional C45: 491757 -> 33 -> 0; central (m,r)=(46,23) excluded.')
