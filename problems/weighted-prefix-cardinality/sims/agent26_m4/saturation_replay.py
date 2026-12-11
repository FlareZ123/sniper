#!/usr/bin/env python3
"""Exact SP, maximal-extension, and Kraft-saturation CNF replay.
Build triples.cpp first; use CaDiCaL textual LRAT and check_rup.cpp.
The two originally closed roots use --no-bridge for their recorded pins.
"""
import argparse, itertools, math, pathlib, subprocess, collections
ROOTS=(4561,4711,4797,4852,4897,4941,4942,4943,4944,4945,4946,4947,4952)

def cancel(u,v):
    if u.startswith(v): return u[len(v):]
    if v.startswith(u): return v[len(u):]
    return None

def ud(C):
    q=collections.deque(); seen=set()
    def push(x):
        if x=='': return False
        if x is not None and x not in seen: seen.add(x); q.append(x)
        return True
    for u,v in itertools.combinations(C,2):
        if not push(cancel(u,v)): return False
    while q:
        u=q.popleft()
        for v in C:
            if not push(cancel(u,v)): return False
    return True

def enc(s):return int('1'+s,2)
def info(w):return w.count('0'),w.count('1')
def g(j,s):
    if s<0:return 0
    if j==0:return 3**s
    return sum(math.comb(v+j-1,j-1)*3**(s-v) for v in range(s+1))
def score(w):
    a,b=info(w);return g(3-a,4-b) if a<3 else 2**(a-3)*g(0,7-a-b)

def bases():
    low=['0'*i+'1'+'0'*(a-i) for a in range(1,6) for i in range(a+1)]
    high=[format(i,'0%db'%n) for n in range(3,10) for i in range(1<<n) if (lambda a,b: 1<=a<=5 and 2<=b<=4 and (a<3 or n<=7))(*info(format(i,'0%db'%n)))]
    assert len(high)==179
    def dfs(start,F,q1):
        if sorted(map(enc,F))<=sorted(enc(w[::-1]) for w in F):yield tuple(sorted(F,key=enc))
        for k in range(start,len(low)):
            w=low[k];a,b=info(w)
            if q1 and a==1:continue
            G=F+[w]
            if ud(G):yield from dfs(k+1,G,q1 or a==1)
    allbases=list(dfs(0,[],False));assert len(allbases)==4976
    for k in ROOTS:
        F=allbases[k];V=tuple(w for w in high if ud(F+(w,)))
        yield k,F,V

class CNF:
    def __init__(self):self.n=0;self.clauses=[]
    def var(self):self.n+=1;return self.n
    def add(self,*lits):
        if any(x is True for x in lits):return
        l=set(x for x in lits if x is not False)
        if any(-x in l for x in l):return
        self.clauses.append(tuple(sorted(l,key=lambda x:(abs(x),x))))
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.clauses)}\n')
            for c in self.clauses:f.write(' '.join(map(str,c))+' 0\n')

def neg(x):return not x if isinstance(x,bool) else -x

def total(f,arrays,cap,both=True):
    if not arrays:return []
    arrays=[list(x[:cap]) for x in arrays]
    while len(arrays)>1:
        arrays.sort(key=len);a=arrays.pop(0);b=arrays.pop(0)
        n=min(cap,len(a)+len(b));c=[f.var() for _ in range(n)]
        A=[True]+a+[False];B=[True]+b+[False]
        # Every sum of lower thresholds forces the capped parent threshold.
        for i in range(len(a)+1):
            for j in range(len(b)+1):
                if i+j:f.add(neg(A[i]),neg(B[j]),c[min(n,i+j)-1])
                if both and i+j<n:f.add(A[i+1],B[j+1],-c[i+j])
        for i in range(n-1):f.add(-c[i+1],c[i])
        arrays.append(c)
    return arrays[0]

def mass(w):
    a,b=info(w);assert a+b<=7;return 2**a*3**(7-a-b)

def and_atom(f,a,b,cache):
    if a is False or b is False or a==neg(b):return False
    if a is True:return b
    if b is True or a==b:return a
    key=tuple(sorted((a,b)))
    if key not in cache:
        z=f.var();f.add(-z,a);f.add(-z,b);cache[key]=z
    return cache[key]

def closure(f,F,V,X,rev,maximal=True,saturate=True):
    W=F+V;D=tuple(w[::-1] if rev else w for w in W);Y={w:True for w in D[:len(F)]}|{d:X[w] for w,d in zip(V,D[len(F):])}
    R={s:f.var() for s in sorted({w[i:] for w in D for i in range(1,len(w))},key=lambda s:(len(s),s))}
    def rs(s):return R.get(s,False)
    for u,v in itertools.combinations(D,2):
        s=cancel(u,v)
        if s is not None:f.add(neg(Y[u]),neg(Y[v]),rs(s))
    for s,z in R.items():
        for w in D:
            t=cancel(s,w)
            if t is not None:f.add(-z,neg(Y[w]),rs(t))
    cache={}
    def violations(w):
        out=[]
        for u in D:
            if u==w:continue
            s=cancel(u,w)
            if s is not None:out.append(and_atom(f,Y[u],neg(rs(s)),cache))
        for s,z in R.items():
            t=cancel(s,w)
            if t is not None:out.append(and_atom(f,z,neg(rs(t)),cache))
        return out
    if maximal:
        for w in D[len(F):]:
            extra=[Y[u] for u in D[len(F):] if u!=w and info(u)==info(w)] if info(w)[0]==1 else []
            f.add(Y[w],*extra,*violations(w))
    if saturate:
        # For a witness sum 8*score >=2088, so all missing words with
        # mass>99 must be nonaddable.  All word lengths <=7 suffice here.
        for n in range(1,8):
            for p in itertools.product('01',repeat=n):
                w=''.join(p)
                if mass(w)<=99 or w in D[:len(F)]:continue
                if not ud(D[:len(F)]+(w,)):continue
                f.add(Y.get(w,False),*violations(w))
    return R,Y

def encode(F,V,cuts,addmass=True,maximal=True,saturate=True,bridge=False):
    f=CNF();X={w:f.var() for w in V}
    Rs=[closure(f,F,V,X,rev,maximal,saturate)[0] for rev in [False,True]]
    if bridge:
        # A forward residual s and backward reversed residual s would concatenate
        # to a literal collision. The actual residual sets are disjoint.
        for s,z in Rs[0].items():
            if s[::-1] in Rs[1]:f.add(-z,-Rs[1][s[::-1]])
        # Long pure-a markers 0^6 and 0^7 have no initial pair seeds. Only
        # pure-a residuals change under these markers.  A symmetric membership
        # pattern on complementary lengths <=5 gives a closed augmented set
        # (longer complements >5 are inert except for reversing the marker step).
        for R in Rs:
            for m in (6,7):
                opts=[];cache={}
                for i in range(1,6):
                    j=m-i
                    if not i<j<=5:continue
                    a,b=R.get('0'*i,False),R.get('0'*j,False)
                    opts.append(and_atom(f,a,neg(b),cache))
                    opts.append(and_atom(f,neg(a),b,cache))
                f.add(*opts)
    for C in cuts:f.add(*[-X[V[i]] for i in C])
    T=collections.defaultdict(list)
    for w in V:T[info(w)].append(X[w])
    U={}
    for t,vs in T.items():
        u=total(f,[[v] for v in vs],len(vs));U[t]=u
        if t[0]==1 and len(u)>1:f.add(-u[1]);U[t]=u[:1]
    target=261-sum(map(score,F))
    arr=[]
    for (a,b),u in U.items():
        s=score('0'*a+'1'*b);arr.append([v for v in u for _ in range(s)])
    z=total(f,arr,target);f.add(z[target-1])
    # total mass at p=2/3: 8*score + loss.  Exact integer deficit bound.
    def loss(a,b):return 2**a*3**(7-a-b)-8*score('0'*a+'1'*b)
    budget=2187-8*261-sum(loss(*info(w)) for w in F);assert budget>=0
    arr=[[v for v in u for _ in range(loss(*t))] for t,u in U.items() if loss(*t)]
    if arr:
        z=total(f,arr,budget+1,both=False)
        if len(z)>budget:f.add(-z[budget])
    if addmass:
        for p,d in [(1,2),(3,5),(7,10),(3,4),(4,5),(1,3)]:
            scale=120
            cost=lambda a,b:scale*p**a*(d-p)**b//d**(a+b)
            den=d**7;fixed=sum(p**a*(d-p)**b*d**(7-a-b) for a,b in map(info,F));B=scale*(den-fixed)//den
            arr=[[v for v in u for _ in range(cost(*t))] for t,u in U.items() if cost(*t)]
            z=total(f,arr,B+1,both=False)
            if len(z)>B:f.add(-z[B])
    return f

def main():
    p=argparse.ArgumentParser();p.add_argument('--out',default='saturation');p.add_argument('--roots',type=int,nargs='*',default=list(ROOTS));p.add_argument('--triples',default='./triples');p.add_argument('--no-bridge',action='store_true');p.add_argument('--mass',action='store_true');a=p.parse_args();out=pathlib.Path(a.out);out.mkdir(exist_ok=True)
    for k,F,V in bases():
        if k not in a.roots:continue
        c=subprocess.run([a.triples],input=' '.join(map(str,[len(F),len(V)]+list(map(enc,F+V)))),text=True,capture_output=True,check=True)
        cuts=[tuple(map(int,l.split())) for l in c.stdout.splitlines()]
        f=encode(F,V,cuts,a.mass,True,True,not a.no_bridge);f.write(out/f'{k}.cnf');print(k,f.n,len(f.clauses),c.stderr.strip(),flush=True)
if __name__=='__main__':main()
