#!/usr/bin/env python3
"""All-radix finite support-graph proof + exact recurrence regressions."""
from itertools import product
from collections import defaultdict
from functools import lru_cache

def Ugen(L,h,a,b,d,t):
    E=L**h
    return {0:1,L:1,E:-1,E+L:-1,2*E:1,2*E+L:1,
            E-L+a:1,E+b:1,E+L+d:1,t:1}

def coeff(U,L,n):
    @lru_cache(None)
    def b(n):
        if n==0: return 1
        if n<0: return 0
        return sum(a*b((n-j)//L) for j,a in U.items()
                   if j<=n and (n-j)%L==0)
    return b(n)

def word(ds,L):
    return sum(d*L**j for j,d in enumerate(ds))

def peel(L,R,z):
    if z!=0 and L-1 not in R and (-z)%L not in R: return 0
    if z!=1 and 1 not in R and (1-z)%L not in R: return 1
    return None

def central(L,a,b,d,C,e):
    D=defaultdict(int)
    for c,m in C.items():
        for s in (a-L,b,L+d):
            if (s+c-e)%L==0: D[(s+c-e)//L]+=m
    return dict(D)

def next_supports(L,a,b,d,C):
    # All central-only digit groups, independent of weights.
    out={}
    for e in range(L):
        if e in {c%L for c in C}: continue
        D=central(L,a,b,d,{c:1 for c in C},e)
        if D:
            assert all(-1<=c<=2 for c in D)
            out[e]=frozenset(D)
    return out

def terminal_good(L,a,b,d,C,p):
    for c in sorted(C):
        good=True
        for v in C:
            score=0
            for s in (a-L,b,L+d):
                if (s+v-c)%L: continue
                j=(s+v-c)//L
                delta=p-j
                if delta in (0,1,2): score+=(1,-1,1)[delta]
            if score>0: good=False;break
        if good: return c
    return None

def graph_check():
    # Exact compression lemma: all original gaps can be capped at 7.
    count=direct=graphs=collections=exceptions=longest=0
    for g0,g1,g2,g3 in product(range(1,8),range(8),range(8),range(1,8)):
        L=g0+g1+g2+g3
        if L<7: continue
        d=g0;b=d+g1;a=b+g2
        R={a,b,d};Q={0,*R}
        count+=1
        for z in range(3):
            if peel(L,R,z) is not None: direct+=1;continue
            graphs+=1
            F={(z+x)%L for x in Q}
            cur=frozenset(C for e,C in next_supports(L,a,b,d,{0,1}).items() if e not in F)
            assert cur
            seen=set();h=3;bad=None
            while cur not in seen:
                seen.add(cur);collections+=1
                if not any(terminal_good(L,a,b,d,C,z+1) is not None for C in cur):
                    assert h==3 and a==b==L-1 and d==1 and z==2
                    bad=cur;exceptions+=1
                cur=frozenset(D for C in cur for D in next_supports(L,a,b,d,C).values())
                h+=1
            assert cur!=bad # exceptional first collection is not on cycle
            longest=max(longest,len(seen))
    assert (count,direct,graphs,collections,exceptions,longest)==(3066,7905,1293,1873,3,3)
    print("PASS exact compressed support graph:",count,direct,graphs,collections,exceptions,longest)

def symbolic_exception():
    terms=[((0,0,0,0),1),((0,1,0,0),1),
           ((0,0,0,1),-1),((0,1,0,1),-1),
           ((0,0,0,2),1),((0,1,0,2),1),
           ((-1,0,0,1),1),((-1,1,0,1),1),((1,1,0,1),1),((0,2,0,2),1)]
    target=(0,0,1,2,0,1,0,0)
    matches=[]
    for ix in product(range(10),repeat=5):
        out=[0]*8;sgn=1
        for j,i in enumerate(ix):
            exp,w=terms[i];sgn*=w
            for k,v in enumerate(exp):out[j+k]+=v
        diff=[x-y for x,y in zip(out,target)]
        assert all(abs(v)<=6 for v in diff)
        if not any(diff):matches.append((ix,sgn))
    assert matches==[((2,0,8,0,0),-1),((2,1,1,0,1),-1),((2,1,3,0,0),1),
                     ((4,1,0,0,1),1),((4,1,2,0,0),-1)]
    assert sum(s for _,s in matches)==-1
    print("PASS uniform exceptional symbolic exponent match")

def fixed_remote_exceptions():
    count=0
    for b,z in ((3,3),(4,5)):
        for k in range(3,48):
            if k%7!=z:continue
            assert coeff(Ugen(7,3,6,b,1,7*k),7,49*(7*k+7))==-1
            count+=1
    assert count==14
    print("PASS 14 fixed exceptional remote cases")

def small_digit(L,h,k,J,member=None):
    if member is None:
        def member(K):
            z=K
            while z:
                z,d=divmod(z,L)
                if d not in J:return False
            return True
    K=k+1 if (k+1)%L==0 else k-2 if (k-2)%L==0 else None
    n=k+1
    if K is not None and member(K):
        assert K>0
        z=K;j=0
        while z:
            z,d=divmod(z,L)
            if d:
                n+=((4-d) if J==(0,1,2,3) else max(J))*L**j
                break
            j+=1
    assert n<min(L**(h-1),L*k-1)
    return n

def zero_word(L,h,a,b,d,k):
    R={a,b,d};Q={0,*R};z=k%L
    p=peel(L,R,z)
    if p is not None:return [0]+[p]*(h-1),0,(0,3),1
    C={0:1,1:1}
    A=(R|{(r+1)%L for r in R})-{0,1}
    F={(k+x)%L for x in Q}
    ds=[0]
    if A-F:
        e=min(A-F);ds.append(e);C=central(L,a,b,d,C,e)
    else:
        assert L==7 and a==6 and d==1 and (b,z) in [(3,3),(4,5)]
        if h==3:return None
        u=k//7
        opts=[(2,1,u),(4,0,u+1)] if b==3 else [(2,1,u+1),(6,-1,u+1)]
        e,c,v=next(x for x in opts if (x[1]-x[2])%7)
        ds.append(e);C=central(L,a,b,d,C,e)
        assert C=={c:1}
        e=min({(c+r)%L for r in R}-{(v+x)%L for x in Q})
        ds.append(e);C=central(L,a,b,d,C,e)
    while len(ds)<h-1:
        e=min({(c+r)%L for c in C for r in R}-{c%L for c in C})
        ds.append(e);C=central(L,a,b,d,C,e)
        assert all(-1<=c<=2 for c in C)
    c=min(C);ds.append(c%L)
    M=sum(L**j for j in range(1,h-1))+c//L
    return ds,M,(0,1),C[c]

def remote_witness(L,h,a,b,d,t):
    E=L**h
    if t%L==0:
        k=t//L
        R=zero_word(L,h,a,b,d,k)
        if R is None:return (E//L)*(t+L),-1
        ds,M,J,m=R
        return word(ds,L)+E*(M+small_digit(L,h,k,J)),-m
    assert t%L==L-1
    k=(t+1)//L
    if d>1:J=(0,3);member=None
    elif b==1:J=(0,1,2,3);member=None
    else:
        J=(0,1,2,3)
        def member(K):
            digits=[(K//L**j)%L for j in range(1,h-1)]
            if K%L or K>=L**(h-1) or any(x>3 for x in digits):return False
            if digits[-1] in (1,2):return False
            return not any(x in (1,2) and y in (1,2) for x,y in zip(digits,digits[1:]))
    n=small_digit(L,h,k,J,member)
    return word([0]+[1]*(h-2)+[0],L)+E*n,-1

def append_witness(L,h,a,b,d,s):
    E=L**h;q=E//L;t=2*E+L+s;U=Ugen(L,h,a,b,d,t)
    Ur={max(U)-i:v for i,v in U.items()}
    for n in (E+s,E+s+L):
        if coeff(Ur,L,n)<0:return Ur,n
    assert s%L==0 and s<=E//(L-1)
    if h==2:
        assert s==L
        n=E*(2*L+3)
        if coeff(U,L,n)<0:return U,n
        if coeff(U,L,n+L)<0:return U,n+L
        if a==b==L-2 and d==1:m=E+2*L+1
        elif a==L-1 and b==L-2 and d==1:m=E+L
        else:
            assert a==b==L-1 and d<L-1
            m=E+2*L+max(2,d)
        return U,L*m
    ell=s//L;k=t//L;z=k%L;R={a,b,d};Q={0,*R}
    assert ell==1 or ell%L in (0,L-1)
    p=peel(L,R,z)
    if p is not None:return U,word([0]+[p]*(h-1),L)+E*(k+1)
    F={(z+x)%L for x in Q}
    options={C:(e,) for e,C in next_supports(L,a,b,d,{0,1}).items() if e not in F}
    for _ in range(h-3):
        options={D:ds+(e,) for C,ds in options.items()
                 for e,D in next_supports(L,a,b,d,C).items()}
    for C,ds in options.items():
        c=terminal_good(L,a,b,d,C,z+1)
        if c is not None:
            M=sum(L**j for j in range(1,h-1))+c//L
            return U,word([0]+list(ds)+[c%L],L)+E*(M+k+1)
    assert h==3 and a==b==L-1 and d==1 and z==2 and ell==1
    return U,L**5+2*L**3+L**2

def regressions():
    nd=na=0
    for L,h in [(7,3),(8,3),(9,3),(10,3),(7,4)]:
        E=L**h
        for a in range(1,L):
            for b in range(1,a+1):
                for d in range(1,b+1):
                    for t in range(2*L+1,E-2*L+1):
                        if t%L not in (0,L-1):continue
                        n,v=remote_witness(L,h,a,b,d,t)
                        assert coeff(Ugen(L,h,a,b,d,t),L,n)==v,(L,h,a,b,d,t,n,v)
                        nd+=1
    for L,h in [(7,2),(8,2),(9,2),(10,2),(7,3),(8,3),(9,3),(7,4),(8,4)]:
        E=L**h
        for a in range(1,L):
            for b in range(1,a+1):
                for d in range(1,b+1):
                    for s in list(range(L,E//(L-1)+1,L))+[L+1,E//(L-1)+1]:
                        U,n=append_witness(L,h,a,b,d,s)
                        assert coeff(U,L,n)<0,(L,h,a,b,d,s,n)
                        na+=1
    print("PASS independent regression",nd,"remote;",na,"append witnesses")

if __name__=="__main__":
    graph_check();symbolic_exception();fixed_remote_exceptions();regressions()
