"""Exact directed-matching cycle cancellation for P3658.
Uses a signed exterior algebra, not component labels or path deletion.
"""
from itertools import permutations
from math import isqrt, factorial


def neighbors(n):
    return {i:{j for j in range(1,n+1) if i!=j and isqrt(i+j)**2==i+j}
            for i in range(1,n+1)}


def greedy_order(E):
    todo=set(E); done=set(); out=[]
    while todo:
        def key(v):
            fut=todo-{v}; past=done|{v}
            frontier=sum(bool(E[u]&fut) for u in past)
            return frontier,-len(E[v]&done),len(E[v]&fut),v
        v=min(todo,key=key)
        out.append(v); todo.remove(v); done.add(v)
    return out


def accumulate(dest,key,coeff,shift=0,sign=1):
    arr=dest.get(key)
    if arr is None:
        dest[key]=[0]*shift+[sign*z for z in coeff]
    else:
        need=len(coeff)+shift-len(arr)
        if need>0: arr.extend([0]*need)
        if sign==1:
            for k,z in enumerate(coeff): arr[k+shift]+=z
        else:
            for k,z in enumerate(coeff): arr[k+shift]-=z


def count(n,order=None,verbose=False):
    E=neighbors(n)
    order=greedy_order(E) if order is None else list(order)
    assert sorted(order)==list(range(1,n+1))
    pos={v:i for i,v in enumerate(order)}
    vertex={v:3<<(2*pos[v]) for v in order}
    dp={(0,0):[1]}; past=[]; future=set(order)
    peak=1
    for v in order:
        future.remove(v)
        for u in past:
            if u not in E[v]: continue
            for i,j in [(u,v),(v,u)]:
                a=2*pos[i]; b=2*pos[j]+1
                arc=(1<<a)|(1<<b)
                endpoints=vertex[i]|vertex[j]
                new={}
                for (red,blue),coeff in dp.items():
                    accumulate(new,(red,blue),coeff)
                    if not (red&arc or blue&endpoints):
                        accumulate(new,(red|arc,blue),coeff,1)
                    if not (blue&arc or red&endpoints):
                        parity=((blue>>(a+1)).bit_count()+(blue>>(b+1)).bit_count()+(a>b))&1
                        accumulate(new,(red,blue|arc),coeff,1,1 if parity else -1)
                dp=new
                peak=max(peak,len(dp))
        past.append(v)
        gone=[u for u in past if not E[u]&future]
        if gone:
            mask=sum(vertex[u] for u in gone)
            new={}
            for (red,blue),coeff in dp.items():
                if any(blue&vertex[u] not in (0,vertex[u]) for u in gone): continue
                accumulate(new,(red&~mask,blue&~mask),coeff)
            dp=new
            past=[u for u in past if u not in gone]
        if verbose: print('step',v,'active',len(past),'states',len(dp),'peak',peak,flush=True)
    assert list(dp)==[(0,0)]
    c=dp[(0,0)]
    while len(c)>1 and c[-1]==0:c.pop()
    assert len(c)<=n and all(z>=0 for z in c)
    return sum((-1)**k*factorial(n-k)*z for k,z in enumerate(c)),c,peak,order


def brute(n):
    E=neighbors(n)
    return sum(all(b not in E[a] for a,b in zip(p,p[1:])) for p in permutations(range(1,n+1)))

if __name__=='__main__':
    for n in range(1,10):
        got,_,_,_=count(n)
        assert got==brute(n),(n,got,brute(n))
    print('brute permutations n=1..9 PASS',flush=True)
    a,c,peak,order=count(30,verbose=True)
    print('order',order,'peak',peak,flush=True)
    print('coefficients',c,flush=True)
    print('answer',a,flush=True)
    assert a==13688794959458225170907021896680
    b,cb,pb,_=count(30,order[::-1],verbose=True)
    assert b==a and cb==c
    print('reverse order PASS; peak',pb,flush=True)
