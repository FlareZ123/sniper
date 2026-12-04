#!/usr/bin/env python3
"""Two-private case, four exact private-support colours on six free vertices."""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
from pathlib import Path
import importlib.util,sys,time,json
spec=importlib.util.spec_from_file_location('base',str(Path(__file__).with_name('golden-conditional-union-agent19.py')));B=importlib.util.module_from_spec(spec);spec.loader.exec_module(B)
C=B.C
@lru_cache(None)
def parts(a,m,b):
    if a==0 or m==0:return ((),)
    out=[()]
    for i in range(1,min(a,b)+1):out.extend((i,)+p for p in parts(a-i,m-1,i))
    return tuple(out)
@lru_cache(None)
def weight(x,y):
    return sum(a*b for a,b in zip(x,y))

def cases(n):
    return [(A,B1,B2,n-2-A-B1-B2) for A in range(n-1) for B1 in range(n-1-A) for B2 in range(B1,n-1-A-B1) if A+B2<=n-3]

def build(n,T,mode=0):
    A,B1,B2,E=T;assert sum(T)==n-2 and B1<=B2 and A+B2<=n-3
    M=B.Model();W=list(product(*(range(t+1) for t in T)))
    V={j:([T] if j==6 else [w for w in W if (j>=2 or w[0]==0) and sum(w)<=n-9+j]) for j in range(7)}
    for j in V:M.group(('p',j),V[j])
    P=lambda j,w:M.idx[(('p',j),w)]
    # root equation and cross edge cap
    for t in range(4):
        d={}
        for j in V:
            for w in V[j]:
                a,b,c,e=w
                d[P(j,w)]=C(6,j)*(B.poly(a,8-j)[t]+B.poly(1+a+b,7-j)[t]+B.poly(1+a+c,7-j)[t]+B.poly(2+sum(w),6-j)[t])
        M.eq(d,tag='root')
    M.row({P(5,w):-6*(2+sum(w)) for w in V[5]},113-8*n+2*A+2+B1+B2,tag='cross cap')
    # mixed union transforms; support in free vertices may be empty except for free-only atoms
    for q in W:
        if sum(q)==0:continue
        cs={w:C(w[0],q[0])*C(w[1],q[1])*C(w[2],q[2])*C(w[3],q[3]) for w in W}
        for u in range(1,7):
            d={P(j,w):-(-1)**(u-j)*C(u,j)*cs[w] for j in range(u+1) for w in V[j] if cs[w]}
            M.row(d,tag='mixed union')
    # orthants and scalar projection stochasticity
    for j in range(6):
        for q in W:
            if sum(q)==0:continue
            d={P(j,w):1 for w in V[j] if all(a>=b for a,b in zip(w,q))};d.update({P(j+1,w):-1 for w in V[j+1] if all(a>=b for a,b in zip(w,q))});M.row(d,tag='orthant dominance')
        for q in product((0,1),repeat=4):
            if sum(q)<=1:continue
            for t in range(1,weight(q,T)+1):
                d={P(j,w):1 for w in V[j] if weight(q,w)>=t};d.update({P(j+1,w):-1 for w in V[j+1] if weight(q,w)>=t});M.row(d,tag='sum dominance')
    # exact free-pair occupancy
    m=C(6,2);maxv=max(w[0] for w in V[2]);keys=parts(A,m,maxv);M.group(('occ',2),keys);H={part:Counter(part) for part in keys}
    for part in keys:H[part][0]=m-len(part)
    for c in range(maxv+1):
        d={M.idx[(('occ',2),part)]:H[part][c] for part in keys if H[part][c]};d.update({P(2,w):-m for w in V[2] if w[0]==c});M.eq(d,tag='occupancy')
    # full union overlap, each important projected color sum
    for j in range(1,6):
        for k in range(j,6):
            if j+k<6:continue
            l=j+k-6
            for q in ((1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1),(1,1,0,0),(1,0,1,0),(1,1,1,1)):
                R=weight(q,T)
                for i in range(1,R+1):
                    for h in range(max(1,R+1-i),R+1):
                        d=defaultdict(int)
                        for w in V[j]:
                            if weight(q,w)>=i:d[P(j,w)]+=1
                        for w in V[k]:
                            if weight(q,w)>=h:d[P(k,w)]+=1
                        for w in V[l]:
                            if weight(q,w)>=i+h-R:d[P(l,w)]-=1
                        M.row(d,1,tag='full union overlap')
    return M,V

def run(n,T,mode=0,limit=90):
    t=time.time();M,V=build(n,T,mode);r=M.solve(time_limit=limit)
    print(n,*T,mode,len(M.names),len(M.rows),r[:2],round(time.time()-t,2),flush=True)
    if r[0]=='EXCLUDED':
        scale,gap,y=r[3];return ('EXCLUDED',{'n':n,'T':T,'mode':mode,'scale':scale,'gap':gap,'y':y})
    return (r[0],None)
if __name__=='__main__':
    n=int(sys.argv[1]);shard=int(sys.argv[2]) if len(sys.argv)>2 else 0;shards=int(sys.argv[3]) if len(sys.argv)>3 else 1
    for i,T in enumerate(cases(n)):
        if i%shards!=shard:continue
        status,c=run(n,T)
        if c:json.dump(c,open('p2cert_'+str(n)+'_'+'_'.join(map(str,T))+'.json','w'))
