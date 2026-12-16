"""Good-content reflection-fixed cap orbit counts using antiunitary involutions.
Exact twisted conjugacy census, and real rational nullspaces of collision terms.
"""
from collections import defaultdict, Counter, deque
from math import lcm
from sympy import Matrix, factorint
from roots51 import roots,reflect,zeta,gram
from cusp_widths51 import ZERO,ONE,UNITS,mul,cj,add,sub
from arrangement51 import compute
from cap_level_good51 import real_rows
from cap_polynomial51 import canonical
import time

def anti_classes():
    rs={x:i for i,x in enumerate(roots)};T=[[rs[reflect(x,i)] for x in roots] for i in range(4)]
    z=[rs[zeta(x)] for x in roots];zp=[list(range(240))]
    for i in range(1,6):zp.append([z[j] for j in zp[-1]])
    plus=[[rs.get(tuple(a+b for a,b in zip(x,y)),-1) for y in roots] for x in roots]
    e=tuple(rs[tuple(int(j==2*i) for j in range(8))] for i in range(4));J=tuple(zp[i][e[i]] for i in range(4))
    seen={J};Q=deque([J])
    while Q:
        x=Q.popleft()
        for t in T:
            y=tuple(t[i] for i in x)
            if y not in seen:seen.add(y);Q.append(y)
    assert len(seen)==155520
    left=set(seen)
    while left:
        x=min(left);left.remove(x);Q=deque([x]);count=1
        while Q:
            v=Q.popleft()
            for i,t in enumerate(T):
                y=list(v);y[i]=zp[4][v[i]]
                if i:y[i-1]=plus[v[i-1]][v[i]]
                if i<3:y[i+1]=plus[v[i+1]][zp[1][v[i]]]
                assert min(y)>=0
                y=tuple(t[j] for j in y);assert y in seen
                if y in left:left.remove(y);Q.append(y);count+=1
        yield x,count

def real_matrix(rep):
    cs=[]
    for k in rep:
        c=roots[k];cs.append(c)
        cs.append(tuple(y for i in range(0,8,2) for y in mul(UNITS[5],tuple(c[i:i+2]))))
    return Matrix(cs).T

def rank3(rows):
    A=[[int(x)%3 for x in r] for r in rows];rank=0
    for j in range(4):
        i=next((i for i in range(rank,len(A)) if A[i][j]),None)
        if i is None:continue
        A[i],A[rank]=A[rank],A[i];v=A[rank][j];A[rank]=[(x*v)%3 for x in A[rank]]
        for i in range(rank+1,len(A)):
            v=A[i][j];A[i]=[(a-v*b)%3 for a,b in zip(A[i],A[rank])]
        rank+=1
    return rank

def sqclass(x):
    return int(__import__('math').prod(p for p,v in factorint(int(x.p)*int(x.q)).items() if v%2))

def main():
    t=time.monotonic();classes=list(anti_classes());print('anti classes',len(classes),'total',sum(n for _,n in classes),flush=True)
    inv=[(x,n) for x,n in classes if real_matrix(x)**2==Matrix.eye(8)];print('involution classes',[(x,n) for x,n in inv],flush=True)
    Hs=compute(verbose=False);G=Matrix([gram(tuple(int(i==j) for i in range(8))) for j in range(8)]);bad={2,3,5};out=[defaultdict(int),defaultdict(int)];hist=Counter()
    for rep,n in inv:
        A=real_matrix(rep)-Matrix.eye(8);base=A.tolist();mod3=[[roots[rep[j]][2*i]-roots[rep[j]][2*i+1]-int(i==j) for j in range(4)] for i in range(4)]
        # Mod theta zeta=-1, conjugation becomes identity.
        for H,c in Hs.items():
            X=Matrix(base+real_rows(H));V=X.nullspace();h=len(V)
            W=Matrix.hstack(*V) if V else Matrix.zeros(8,0);d=W.T*G*W;det=d.det()/2**h;assert det>0
            # For A modulo p, the rational nullspace may enlarge when pivots vanish.
            # Get explicit rank witness: pivot columns of X, then independent rows.
            _,pc=X.rref();Y=X[:,list(pc)];_,pr=Y.T.rref();minor=Y[list(pr),:].det();assert minor!=0
            D=lcm(*(int(x.q) for v in V for x in v),1)
            ps=set(factorint(abs(int(minor))))|set(factorint(D))|set(factorint(int(det.p)))|set(factorint(int(det.q)))
            bad.update(ps);hist[tuple(sorted(ps))]+=1
            r=rank3(mod3+[[a-b for a,b in zip(Hcol[::2],Hcol[1::2])] for Hcol in H]);key=(h,sqclass(det))
            out[0][key]+=n*c;out[1][key]+=n*c*3**(4-r)
        print('involution',rep,n,'time',time.monotonic()-t,'bad primes',sorted(bad),flush=True)
    print('prime-support hist',sorted(hist.items()),flush=True)
    for k,v in enumerate(out):print('coeff',k,sorted((s,c) for s,c in v.items() if c),flush=True)
    import json
    with open('cap_anti_good51.json','w') as f:json.dump({'bad':sorted(bad),'coeff':[[[list(s),c] for s,c in sorted(v.items()) if c] for v in out]},f,indent=2)
if __name__=='__main__':main()
