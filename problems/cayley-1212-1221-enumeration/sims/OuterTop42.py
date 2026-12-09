"""Exact sharp outer-boundary extension formula, independent status/DFA check."""
from collections import defaultdict
from itertools import permutations, product
from math import comb, factorial, prod
from GeneralOuter42 import skeleton, literal, degree


def count_extensions(order, gaps, p, r, q, high=0, slack=None):
    """Six low variables, one optional disjoint-pair capacity; high prefixes/suffixes integrated."""
    target=(p,)*3+(r,)*3; zero=(0,)*7; d={zero:1}
    active=set(); opened=set(); closed=set()
    for i,g in enumerate(gaps):
        allowed=[]; charge=[]
        for y in range(3):
            v=y if y not in opened else y+3 if y in closed else -1
            if v<0:continue
            small=[x for x in active if x<y]
            if any((x,y)!=slack for x in small):continue
            allowed.append(v);charge.append(bool(small))
        if i==0:g+=high*p
        if i==len(gaps)-1:g+=high*r
        poly=[]
        for ex in product(*(range(target[j]+1) for j in allowed)):
            cap=sum(t for t,c in zip(ex,charge) if c)
            if cap>q:continue
            v=[0]*7;v[-1]=cap
            for j,t in zip(allowed,ex):v[j]=t
            n=sum(ex); coeff=prod(range(g,g+n))//prod(factorial(t) for t in ex)
            poly.append((v,coeff))
        nd=defaultdict(int)
        for u,c in d.items():
            for v,w in poly:
                z=tuple(x+y for x,y in zip(u,v))
                if z[-1]<=q and all(z[j]<=target[j] for j in range(6)):nd[z]+=c*w
        d=nd
        if i<len(order):
            y,start=order[i]
            if start:active.add(y);opened.add(y)
            else:active.remove(y);closed.add(y)
    return sum(c for v,c in d.items() if v[:6]==target)


def top(k,a,b,h):
    s=a+b;p=a-1;r=b-1;q=h-1
    if h==1:return factorial(s*(k-1))//(factorial(s)**(k-1)*factorial(k-1))
    if k<=2:return 1
    if k==3:return comb(2*a-2,a-1)*comb(2*b+h-2,b-1)+comb(2*b-2,b-1)*comb(2*a+h-2,a-1)
    t=k-4; g=q*(k-3)+1; out=0
    for A,B,D in permutations(range(3)):
        order=[(A,1),(B,1),(A,0),(D,1),(B,0),(D,0)]
        out+=count_extensions(order,[1,g,q,g,q,g,1],p,r,q,t,tuple(sorted((A,D))))
    out*=factorial(q*(k-3))//factorial(q)**(k-3)
    out*=factorial(t*p)//factorial(p)**t
    out*=factorial(t*r)//factorial(r)**t
    if k==4:
        E=2
        for A,D in [(0,1),(1,0)]:
            order=[(A,1),(E,1),(D,1),(A,0),(D,0),(E,0)]
            for u in range(q+1):
                gaps=[1,q+1,q,q,q+u+1,q-u+1,1]
                out+=comb(q+u,u)*(count_extensions(order,gaps,p,r,q)+count_extensions(order,gaps,r,p,q))
    return out


def main():
    ncheck=0
    for k in range(1,5):
        for a,b,h in product(range(1,5),range(1,5),range(1,5)):
            if k==4 and (a+b>4 or h>3):continue
            B,P=skeleton(k,a,b,h); z=top(k,a,b,h)
            assert P[1]==z,(k,a,b,h,P,z)
            if h!=2:assert B[-1]==z,(k,a,b,h,B[-1],z)
            ncheck+=1
    # independent greedy-DFA primitive count, including k=5 for small cases
    nlit=0
    for a,b,h in [(1,1,1),(1,2,1),(2,2,1),(1,1,2),(1,2,2),(1,1,3)]:
        k=5;d=degree(k,a,b,h)
        lit,P=literal(k,a,b,h,d)
        z=top(k,a,b,h);assert P[1]==z,(k,a,b,h,P,z)
        if h!=2:
            delta=sum((-1)**(d-i)*comb(d,i)*v for i,v in enumerate(lit))
            assert delta==z,(k,a,b,h,delta,z)
        nlit+=1
    print('PASS',ncheck,'exact top count comparisons;',nlit,'independent k=5 literal DFA counts')

if __name__=='__main__':main()
