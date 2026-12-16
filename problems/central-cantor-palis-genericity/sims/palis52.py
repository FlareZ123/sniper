#!/usr/bin/env python3
"""Independent least-representative periodic Pisot count audit, Agent 52.
All decisive sign, Schur, automaton, Perron and recurrence checks use integers.
No imports from the author checker.
"""
from collections import Counter, deque
from fractions import Fraction
from functools import lru_cache
from math import lcm
import argparse

# f ascending, root bracket, digit period, expected raw/minimized sizes,
# reference prefix length/count, per-letter Perron bracket numerator (D=10^9).
CASES = (
 ("plastic-shift",(-1,2,-3,1),"2.324717957244746","2.324717957244747",(1,2),52,43,184,
  25784239877755280899472206147781586654318644304363506877856218677208,2318215602,2318215605,
  (10,-25,-2,6,36,66,-30)),
 ("quartic-frontier",(-1,-2,-2,-1,1),"2.31651242917313","2.31651242917314",(2,1),375,274,242,
  19471499062240493831828215606204626478118450707894520485755760478141522103370930247271210,2310659729,2310659731,
  (9,-15,-31,24,17,161,593,-171,-2720,302,3486,-2732,44,1380,1096,-1848,1282,1248,-364,72,0)),
 ("third-power",(-1,-2,-1,1),"2.14789903570478","2.14789903570480",(2,1,1),69,57,129,
  6693833515138414200737661313509588599312832,2140207452,2140207454,
  (12,-15,-60,-50,102,-30,0)),
 ("golden",(-1,-1,1),"1.61803398874989","1.61803398874990",(2,0,1,1,1,0),30,30,36,
  32278353,1606433302,1606433305,(19,-31,-3)),
 ("quartic",(1,0,-1,-2,1),"2.34859397699434","2.34859397699436",(1,2),223,190,40,
  670983787229472,2326783828,2326783830,
  (8,-7,-41,18,-141,648,920,-2476,-826,-1320,1170,11983,-4868,-10763,2907,3414,739,-2862,1332,-90)),
 ("cubic-nonunit",(-2,0,-2,1),"2.35930408597177","2.35930408597179",(1,2),6923,4999,32,
  840825206162,2334314566,2334314569,()),
)
MARGINS = (
 ((0,5,-2),(9,1,-2)),
 ((-1,-3,-3,2),(-24,-33,-9,12),(45,290,295,-185)),
 ((-2,-3,2),(-21,-3,6)),
 ((-1,1),),
 ((0,-2,1,0),(-12,-4,4,0),(0,48,36,-24)),
 ((5,-2,0),(17,-52,19)),
)

def eval_poly(f,x):
    return sum(a*x**i for i,a in enumerate(f))

class Ring:
    def __init__(self,f,lo,hi):
        self.f=f; self.d=len(f)-1
        self.lo=Fraction(lo); self.hi=Fraction(hi)
        self.den=lcm(self.lo.denominator,self.hi.denominator)
        self.L=int(self.den*self.lo); self.H=int(self.den*self.hi)
        self.zero=self.const(0)
        self.one=self.const(1)
        self.b=self.reduce([0,1])
        assert self.lo>1 and eval_poly(f,self.lo)<0<eval_poly(f,self.hi)
        assert self.interval(tuple(i*f[i] for i in range(1,len(f))))[0]>0

    def const(self,a): return (a,)+(0,)*(self.d-1)

    def reduce(self,seq):
        t=list(seq)+[0]*max(0,self.d-len(seq))
        for i in range(len(t)-1,self.d-1,-1):
            c=t.pop()
            for j in range(self.d):
                t[i-self.d+j]-=c*self.f[j]
        return tuple(t)

    def add(self,a,b):return tuple(x+y for x,y in zip(a,b))
    def neg(self,a):return tuple(-x for x in a)
    def sub(self,a,b):return tuple(x-y for x,y in zip(a,b))
    def mul(self,a,b):
        t=[0]*(2*self.d-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                t[i+j]+=x*y
        return self.reduce(t)

    @lru_cache(None)
    def step(self,a):
        return self.reduce((0,)+a)

    def power(self,n):
        x=self.one
        for _ in range(n):x=self.step(x)
        return x

    def interval(self,a):
        # Denominator-cleared Horner interval, not coefficientwise powers.
        low=high=0; den=1
        for c in reversed(a):
            low=low*(self.L if low>=0 else self.H)+c*den*self.den
            high=high*(self.H if high>=0 else self.L)+c*den*self.den
            den*=self.den
        return low,high,den

    @lru_cache(None)
    def sign(self,a):
        if a==self.zero:return 0
        low,high,_=self.interval(a)
        assert low>0 or high<0, ("uncertain sign",a,low,high)
        return 1 if low>0 else -1

    def schur(self,u=1,v=1):
        # Descending synthetic division, then ascending Schur transforms.
        g=[self.one]
        for c in self.f[-2:0:-1]:
            g.append(self.add(self.step(g[-1]),self.const(c)))
        g=g[::-1]
        assert self.neg(self.step(g[0]))==self.const(self.f[0])
        for i in range(1,len(g)):
            assert self.sub(g[i-1],self.step(g[i]))==self.const(self.f[i])
        deg=len(g)-1
        g=[tuple(c*u**i*v**(deg-i) for c in row) for i,row in enumerate(g)]
        margins=[]
        while len(g)>1:
            a,b=g[0],g[-1]
            numer=[self.sub(self.mul(b,x),self.mul(a,y)) for x,y in zip(g,reversed(g))]
            assert numer[0]==self.zero
            g=numer[1:]
            assert self.sign(g[-1])>0
            margins.append(g[-1])
        return tuple(margins)

def least_machine(F,caps):
    P=len(caps)
    bPminus=F.sub(F.power(P),F.one)
    tails=[]
    for phase in range(P):
        val=F.zero
        for k in range(P):
            val=F.add(F.step(val),F.const(caps[(phase+k)%P]))
        tails.append(val)
    @lru_cache(None)
    def live(phase,x):
        prod=F.mul(x,bPminus)
        return F.sign(F.add(tails[phase],prod))>=0 and F.sign(F.sub(tails[phase],prod))>=0
    start=(0,())
    states=[start]; index={start:0}; E=[]
    for phase,C in states:
        nxt=(phase+1)%P; row=[]
        for d in range(caps[phase]+1):
            cand={F.const(e-d) for e in range(d)}
            for x in C:
                y=F.step(x)
                for e in range(caps[phase]+1):
                    cand.add(F.add(y,F.const(e-d)))
            if F.zero in cand:
                row.append(-1)
                continue
            v=(nxt,tuple(sorted(x for x in cand if live(nxt,x))))
            if v not in index:
                index[v]=len(states); states.append(v)
            row.append(index[v])
        E.append(tuple(row))
    return states,E

def refine(E,labeled=True):
    # Stable refinement with an explicit rejecting class -1. If labeled=False,
    # refine by successor multiplicity alone, preserving all path counts.
    width=max(map(len,E))
    cls=[0]*len(E)
    while True:
        sigs={}
        new=[]
        for i,row in enumerate(E):
            to=tuple(cls[j] if j>=0 else -1 for j in row)+(-1,)*(width-len(row))
            key=(cls[i],to if labeled else tuple(sorted(Counter(j for j in to if j>=0).items())))
            new.append(sigs.setdefault(key,len(sigs)))
        if len(set(new))==len(set(cls)):
            cls=new
            break
        cls=new
    reps={}
    for i,c in enumerate(cls):reps.setdefault(c,i)
    Q=[tuple(cls[j] for j in E[reps[c]] if j>=0) for c in range(len(reps))]
    assert cls[0]==0
    return cls,Q

def step_counts(E,v):
    return [sum(v[j] for j in row if j>=0) for row in E]

def block_machine(states,E,P):
    # Reachable phase-zero vertices only. Preserve multiplicities of P-step paths.
    old=[i for i,(p,_) in enumerate(states) if p==0]
    idx={i:j for j,i in enumerate(old)}
    B=[]
    for i in old:
        row=[i]
        for _ in range(P):
            row=[j for u in row for j in E[u] if j>=0]
        B.append(tuple(idx[j] for j in row))
    return B

def sequence(E,n,mod=None):
    v=[1]*len(E); out=[1]
    for _ in range(n):
        v=step_counts(E,v)
        if mod:v=[x%mod for x in v]
        out.append(v[0])
    return out

def verify_recurrence(E,c):
    # Direct vector identity suffices; otherwise d scalar residuals suffice
    # by Cayley-Hamilton. E acts on all-ones vector by backward DP.
    d=len(E); L=len(c)
    v=[1]*d; hist=deque([v],maxlen=L+1); first=[1]
    for _ in range(L):
        v=step_counts(E,v);hist.append(v);first.append(v[0])
    pred=[sum(c[j]*hist[-2-j][i] for j in range(L)) for i in range(d)]
    if pred==v:
        return "vector",first[:-1]
    scalar=sequence(E,d+L)
    assert all(scalar[n+L]==sum(c[j]*scalar[n+L-1-j] for j in range(L)) for n in range(d))
    return "Cayley-Hamilton",scalar[:L]

def bracket(E,lo,hi,D=10**9):
    # Independently generate v; accept only the two stated inequalities.
    v=[1]*len(E); S=10**18
    for it in range(10001):
        w=step_counts(E,v)
        if all(lo*b<=D*a<=hi*b for a,b in zip(w,v)):
            return it,v
        w=[a+b for a,b in zip(w,v)]
        M=max(w)
        v=[max(1,(a*S+M//2)//M) for a in w]
    raise AssertionError("positive vector not found")

def bm(s,p):
    C=[1];B=[1];L=0;m=1;b=1
    for n,a in enumerate(s):
        d=(a+sum(C[i]*s[n-i] for i in range(1,L+1)))%p
        if d==0:
            m+=1; continue
        T=C[:]; u=d*pow(b,-1,p)%p
        C += [0]*max(0,len(B)+m-len(C))
        for j,x in enumerate(B): C[j+m]=(C[j+m]-u*x)%p
        if 2*L<=n:
            L=n+1-L;B=T;b=d;m=1
        else:m+=1
    return [(-x)%p for x in C[1:L+1]]


def trim(a):
    while a and not a[-1]: a.pop()
    return a

def poly_rem(a,b,p):
    a=trim([x%p for x in a])
    b=trim([x%p for x in b])
    if not b: raise ZeroDivisionError
    inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        k=len(a)-len(b); u=a[-1]*inv%p
        for j,c in enumerate(b):
            a[k+j]=(a[k+j]-u*c)%p
        trim(a)
    return a

def poly_gcd(a,b,p):
    a=trim([x%p for x in a]); b=trim([x%p for x in b])
    while b:a,b=b,poly_rem(a,b,p)
    if a:
        inv=pow(a[-1],-1,p);a=[x*inv%p for x in a]
    return a

def poly_quot(a,b,p):
    a=trim([x%p for x in a]);b=trim([x%p for x in b])
    q=[0]*(len(a)-len(b)+1);inv=pow(b[-1],-1,p)
    while len(a)>=len(b):
        k=len(a)-len(b);u=a[-1]*inv%p
        q[k]=u
        for j,c in enumerate(b):a[k+j]=(a[k+j]-u*c)%p
        trim(a)
    assert not a
    return trim(q)

def mul_mod(a,b,f,p):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        if x:
            for j,y in enumerate(b):
                c[i+j]+=x*y
    return poly_rem(c,f,p)

def pow_mod(a,n,f,p):
    b=[1]
    while n:
        if n&1:b=mul_mod(b,a,f,p)
        n//=2
        if n:a=mul_mod(a,a,f,p)
    return b

def degree_multiset(f,p):
    # Squarefree distinct-degree factorization, over prime fields.
    f=trim([a%p for a in f]); assert f and f[-1]==1
    assert poly_gcd(f,[i*f[i] for i in range(1,len(f))],p)==[1]
    h=[0,1];d=1;degrees=[]
    while len(f)-1>=2*d:
        h=pow_mod(h,p,f,p)
        a=h+[0]*max(0,2-len(h));a[1]=(a[1]-1)%p
        g=poly_gcd(f,a,p)
        r=len(g)-1
        if r:
            assert r%d==0
            degrees.extend([d]*(r//d))
            f=poly_quot(f,g,p)
            if len(f)<=1:break
            h=poly_rem(h,f,p)
        d+=1
    if len(f)>1:degrees.append(len(f)-1)
    return tuple(degrees)

def irreducible_certificate(c,cert):
    # Remove zero roots (the two recurrences with one transient step).
    f=[-a for a in c[::-1]]+[1]
    while f[0]==0:f=f[1:]
    degree=len(f)-1
    possible=set(range(1,degree))
    for p,want in cert:
        got=degree_multiset(f,p)
        assert got==want,(p,got,want)
        sums={0}
        for d in got:sums|={x+d for x in sums}
        possible.intersection_update(sums)
    assert not possible
    return degree

def primitive(E):
    # Reachability in both orientations from vertex 0, plus its self-loop.
    rev=[[] for row in E]
    for i,row in enumerate(E):
        for j in row:rev[j].append(i)
    for adj in (E,rev):
        seen={0};todo=[0]
        for i in todo:
            for j in adj[i]:
                if j not in seen:seen.add(j);todo.append(j)
        assert len(seen)==len(E)
    assert 0 in E[0]

REC129 = (29, -375, 2847, -13969, 45428, -93460, 86485, 151284, -787538, 1245177, 1714466, -12596839, 21690694, 4435869, -70752255, 113809730, -63289982, -315541356, 1240344324, -693501267, -3755149153, 4066561584, 5895974427, -6616054447, -1533834284, -13613181827, -25733023777, 116404922749, 208141108279, -151790491891, -747823781195, -456072328537, 1399476801508, 883233730993, -5243549555941, -5584519341705, 3022335062615, 11223191149406, 57691340824648, 100123794329884, -47903139756595, -180712287818130, 21256576613064, -196239475705143, -978909843056719, -239580008792549, 1371811590631652, -10665419120807, -1526207443309590, 1275386138653885, 918069673454705, -3657922087532381, 3033013138409002, 14858875961111531, 11549508004984674, 10885576739061153, 18162320957673844, -21683541235664108, -109252304811268523, -168778390248341229, -188298387072103003, -126891657716663266, 180432856273942559, 705604725851621933, 1155482121178862445, 1426328082751783420, 1564298960152228045, 1267347321762351652, 138938438649894254, -1592567094650529101, -3325273688454433484, -4903749565438592845, -6375912342970401543, -7205969575094787768, -6606819026738486808, -4439484044378073066, -970915917757429249, 4490878674919556823, 12376473917196376979, 19039661428958876675, 18721711693206391340, 10552818806198499851, -2130876818934130367, -17541612963896436061, -32990856688288167321, -39578912236208956050, -28006711963812184052, -438755129800858183, 29915692139938255473, 51416618658408683776, 58900561587544315409, 49552882602355419265, 25745578488837219459, -1356412046333894850, -20596717209753761950, -28921447258527084003, -27705662100998543557, -19224031927452960416, -8150528332150725116, -76701833942799602, 2875301904127285684, 2502340374160116672, 1103493880042680752, -330231065730633200, -1329919849134867152, -1496977008810948944, -935158970926961696, -150691404388396992, 494911663658831872, 849874621402333824, 849271842279609984, 594214167817400576, 290377332671622656, 67864699517392384, -47739429845087232, -71523052997502976, -45650577303465984, -16297909280325632, -1472988132442112, 2634265344475136, 2346869359509504, 797211237679104, -207398298451968, -245820195078144, -9926590070784, 56812413911040, 16074166763520, -6214951895040, -2899102924800)

FACTOR_DEGREES = {'plastic-shift': [(7, (1, 2, 4)), (11, (7,))], 'quartic-frontier': [(3, (1, 1, 2, 16)), (5, (2, 3, 7, 8)), (11, (1, 2, 3, 4, 10)), (17, (1, 3, 5, 11)), (19, (2, 9, 9))], 'third-power': [(5, (1, 1, 2, 2)), (7, (1, 5)), (11, (1, 1, 4)), (13, (6,))], 'golden': [(5, (3,))], 'quartic': [(5, (1, 1, 5, 13)), (7, (2, 3, 15)), (11, (1, 6, 13))], 'cubic-nonunit': [(7, (1, 8, 26, 46, 48)), (11, (2, 3, 5, 8, 18, 19, 28, 46)), (13, (1, 4, 20, 104))]}

RADII = ((2,3),(4,5),(7,10),(5,8),(4,5),(93,100))

def run_case(i):
    name,f,lo,hi,caps,size,qsize,n,N,L,U,rec=CASES[i]
    F=Ring(f,lo,hi)
    margins=F.schur()
    assert margins==MARGINS[i]
    F.schur(*RADII[i])
    S,E=least_machine(F,caps)
    _,Q=refine(E)
    assert (len(S),len(Q))==(size,qsize),(name,len(S),len(Q))
    assert sequence(Q,n)[-1]==N and N<F.lo**n
    assert Fraction(U,10**9)<F.lo
    it,v=bracket(Q,L,U)
    assert all(x>0 for x in v)
    B=block_machine(S,E,len(caps))
    _,BQ=refine(B,labeled=False)
    primitive(BQ)
    print(name, "margins",margins,"states",len(S),len(Q),"block",len(B),len(BQ),
          "Perron",L,U,"iteration",it,"primitive PASS","radius",RADII[i],flush=True)
    if not rec:
        rec=REC129
        # Independently reproduce a modular minimal-order lead; exact recurrence
        # and modular factor-degree checks below, not BM, prove the result.
        p=1000000007
        assert bm(sequence(BQ,512,p),p)==[c%p for c in rec]
    method,initial=verify_recurrence(BQ,rec)
    degree=irreducible_certificate(rec,FACTOR_DEGREES[name])
    print("  recurrence",method,"order",len(rec),"irreducible Perron degree",degree,
          "initial",initial[:min(len(initial),7)],flush=True)
    return F,S,E,Q,BQ,v

if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("names",nargs="*")
    args=parser.parse_args()
    for i,row in enumerate(CASES):
        if not args.names or row[0] in args.names: run_case(i)
    print("ALL SELECTED CASES PASS")
