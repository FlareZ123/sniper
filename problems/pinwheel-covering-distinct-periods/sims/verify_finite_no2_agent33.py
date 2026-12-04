#!/usr/bin/env python3
"""Exact prefix certificate for sharp finite no-period-two thresholds.
Only standard library. All pruning steps have constructive proofs.
"""
from fractions import Fraction as Q
from math import ceil, floor, gcd
from functools import lru_cache
import sys

@lru_cache(None)
def T(n):
    if n<=2: return Q(1)
    return sum((Q(1,2**j+1) for j in range(n-1)),Q())+Q(1,2**(n-1))

@lru_cache(None)
def J(n):
    if n<=2: return Q(1)
    return Q(2,3)+sum((Q(1,3*2**j+1) for j in range(n-2)),Q())+Q(1,3*2**(n-2))

@lru_cache(maxsize=500000)
def density(A): return sum((Q(x,p) for p,x in A),Q())

def merge(A):
    B={}
    for p,x in A: B[p]=B.get(p,0)+x
    return tuple(sorted(B.items()))

def fold(A,a,x):
    return merge(((p*(a-x)+a-1)//a,y) for p,y in A if p!=a)

HOLES=[(((2,1),(3,1)), 'RABA'), (((3,2),(4,1)), 'RAABAA'),
       (((3,1),(5,3)), 'RBABBAB'), (((4,1),(7,5)), 'RBABBBABB'),
       (((5,2),(7,4)), 'RBABABBAB'), (((3,1),(4,2),(5,1)),'RABBCABBAC'),
       (((3,2),(4,1),(7,1)),'RAABAACAABAA'), (((3,1),(5,3),(7,1)),'RABBABCBABBAB')]
FULL=[(((3,1),(4,1),(5,2),(8,1)), 'BDCABCAC'),
      (((3,1),(5,1),(8,4),(10,1)), 'CCBACCABDA'),
      (((3,1),(4,1),(5,1),(7,2),(21,2)), 'DACBADEABCADBACDAB'),
      (((3,1),(4,1),(5,2),(9,1),(15,1)), 'EABCACBADCABCACBAD'),
      (((3,1),(4,1),(5,2),(14,2),(21,1)), 'DBACCABDCABCACBAECABCA'),
      (((3,1),(5,1),(8,4),(11,1),(20,1)), 'BCACCABCADCABCACCABEADCABCACCABCADCABCAECABCADCABCACCABCADCABEACCABCADCABCACCABCADEA'),
      (((4,1),(5,1),(7,4),(10,1),(20,1)), 'CACCBADECABCCACBDCACB')]

def dyadic_kernel(j):
    return tuple((2**i+1,1) for i in range(j)), 'R'+''.join(chr(65+(i&-i).bit_length()-1) for i in range(1,2**j))

def sat3_kernel(j):
    return ((3,2),)+tuple((3*2**i+1,1) for i in range(j)), 'R'+''.join('A' if i%3 else chr(66+((i//3)&-(i//3)).bit_length()-1) for i in range(1,3*2**j))

def check_word(pat,w,h):
    assert w.count('R')==h and set(w)<=set('R'+''.join(chr(65+i) for i in range(len(pat))))
    for i,(p,x) in enumerate(pat):
        c=chr(65+i)
        assert all(sum(w[(a+b)%len(w)]==c for b in range(p))<=x for a in range(len(w))), (pat,w,i)

def dominates(A,pat):
    # Each required labelled agent receives a distinct available agent of no larger period.
    actual=sorted((p for p,x in A for _ in range(x)))
    req=sorted((p for p,x in pat for _ in range(x)))
    return len(actual)>=len(req) and all(a<=b for a,b in zip(actual,req))

def fits(A,pat):
    d=dict(A)
    return all(d.get(p,0)>=x for p,x in pat)

@lru_cache(None)
def kernels(k):
    r=HOLES+[dyadic_kernel(j) for j in range(3,min(k,8))]+[sat3_kernel(j) for j in range(1,min(k-1,8))]
    for pat,w in r: check_word(pat,w,1)
    return r

def kfolds(A,k):
    for pat,w in kernels(k):
        if fits(A,pat):
            L=len(w); d=dict(pat)
            yield merge(((p+L-1)//L,x) for p,x in A if p not in d), Q(1,L), Q(L-1,L)

@lru_cache(maxsize=500000)
def sufficient(A,k):
    if not A:return False
    if any(x>=p for p,x in A): return True
    if any(dominates(A,p) for p,w in FULL):return True
    if sum((Q(x,1<<(p-1).bit_length()) for p,x in A),Q())>=1:return True
    for no2 in (False,True):
        ds=sorted((Q(x,p) for p,x in A if not no2 or p>=3),reverse=True)
        S=Q()
        for j,d in enumerate(ds,1):
            S+=d
            H=J(j) if no2 and j<k else T(j)
            if S>=H:return True
    return False

@lru_cache(maxsize=500000)
def solved(A,k):
    if sufficient(A,k):return True
    if density(A)<1:return False
    for p,x in A:
        B=fold(A,p,x)
        if B and solved(B,k):return True
    return any(B and solved(B,k) for B,_,_ in kfolds(A,k))


def apply_ops(p,ops):
    for u,v in ops:p=(p*u+v-1)//v
    return p


def cutoff(prefix,k,stop):
    S=density(prefix); missing=k-len(prefix); best=None
    def rec(A,R,E,ops):
        nonlocal best
        if sufficient(A,k):best=0;return True
        n=len(A)+missing
        if n<k:
            for no2 in (True,False):
                if no2 and any(p<3 for p,x in A):continue
                H=J(n) if no2 else T(n)
                q=H-density(A)
                if q<=0:best=0;return True
                Delta=J(k)-S-q*R
                if Delta>0:
                    C=max(stop,ceil(q*E/Delta))
                    if no2:
                        while apply_ops(C,ops)<3:C+=1
                    if C-stop<=2000:
                        while C>stop:
                            g=apply_ops(C-1,ops)
                            if (no2 and g<3) or q*g>(J(k)-S)*(C-1):break
                            C-=1
                    if best is None or C<best:best=C
                    if C<=stop:return True
        for a,x in A:
            if x>=a:best=0;return True
            u=Q(a-x,a); e=Q(a-gcd(a,x),a)
            if rec(fold(A,a,x),R*u,E*u+e,ops+((a-x,a),)):return True
        for B,u,e in kfolds(A,k):
            if rec(B,R*u,E*u+e,ops+((1,u.denominator),)):return True
        return False
    rec(prefix,Q(1),Q(0),())
    return best


def cycle_search(A,limit=300000):
    n=len(A)
    start=tuple(tuple([0]*x) for p,x in A)
    def choices(s):return [i for i in range(n) if s[i][0]==0]
    def step(s,i):
        b=[tuple(max(0,t-1) for t in s[j]) for j in range(n)]
        if i<n: b[i]=b[i][1:]+(A[i][0]-1,)
        return tuple(b)
    # full cover cycle via reachable DFS; no hole actions.
    seen={};path=[];stack=[]
    def push(s):
        seen[s]=len(path)
        ch=choices(s)
        ch.sort(key=lambda i:(-sum(t==0 for t in s[i])/A[i][1],A[i][0]))
        stack.append((s,iter(ch)))
    push(start)
    while stack:
        s,ch=stack[-1]
        i=next(ch,None)
        if i is None:
            seen[s]=-1;stack.pop()
            if path:path.pop()
            continue
        ns=step(s,i);v=seen.get(ns)
        if v is not None:
            if v>=0:return ''.join(chr(65+j) for j in path[v:]+[i]),len(seen)
            continue
        if len(seen)>=limit:return None,len(seen)
        path.append(i);push(ns)
    return None,len(seen)


def verify(k):
    assert 5<=k<=18
    kernels(k)
    for pat,w in FULL:check_word(pat,w,0)
    t=J(k);h=J(k-1);delta=t-h
    # Linear minimum-period cutoff for every possible counterexample.
    bmax=min(ceil(1/delta),max(12,ceil(k*h/(t*(h-1)+k*delta))))
    assert T(k-1)<Q(4,3) and t>Q(7,6)
    learned=[]
    def try_cycle(A):
        if any(dominates(A,B) for B,w in learned):return True
        w,n=cycle_search(A)
        if not w:return False
        check_word(A,w,0)
        learned[:]=[(B,v) for B,v in learned if not dominates(B,A)]
        learned.append((A,w))
        return True
    def single_obstruction(A):
        # If any non-minimum team compression gives the target by the
        # lower-arity theorem, every qualifying extension is coverable.
        a=A[0][0];p,x=A[-1]
        if p==a:return False
        R=Q(p-x,p);E=Q(p-gcd(p,x),p)
        if R*a<=1:return True
        H=h if R*a>2 else T(k-1)
        return t>=Q(x,p)+H*(R+E/a)

    stats=[[0]*8 for _ in range(k+1)]; unresolved=[]; maxcut=[0]*(k+1)
    print('k',k,'J',t,'bmax',bmax,flush=True)
    def go(A):
        j=len(A);p=A[-1][0];stats[j][0]+=1
        if sufficient(A,k):stats[j][1]+=1;return
        if single_obstruction(A):stats[j][6]+=1;return
        a=A[0][0]
        if a>=12:
            U=(h/a-delta)/(h-1)
            if any(Q(x,p)>=U for p,x in A) or density(A)+(k-j)*U<=t:
                stats[j][6]+=1;return
        if j==k:
            assert density(A)>=t
            if solved(A,k):stats[j][2]+=1;return
            if try_cycle(A):stats[j][7]+=1;return
            unresolved.append(('FINITE',A));stats[j][5]+=1;return
        C=cutoff(A,k,p+1)
        if C==0:stats[j][1]+=1;return
        if C is None:
            if try_cycle(A):stats[j][7]+=1;return
            if j==k-1 and any(fits(A,pat) and density(A)+Q(1,len(w))<=t for pat,w in kernels(k)):
                stats[j][3]+=1;return
            unresolved.append(('UNBOUNDED',A));stats[j][5]+=1;return
        maxcut[j]=max(maxcut[j],C)
        if C>max(500,3*p) and try_cycle(A):stats[j][7]+=1;return
        if C<=p+1:stats[j][2]+=1;return
        stats[j][4]+=1
        S=density(A)
        for q in range(p+1,C):
            if j==k-1:
                x=max(1,ceil(q*(t-S)))
                if x<q:go(A+((q,x),))
            else:
                for x in range(1,q):
                    B=A+((q,x),)
                    go(B)
                    if sufficient(B,k):break
    for a in range(3,bmax):
        for x in range(1,a-1):
            R=Q(a-x,a);E=Q(a-gcd(a,x),a)
            C=ceil(h*E/(t-Q(x,a)-h*R))
            for b in range(a+1,C):
                for y in range(1,b):
                    A=((a,x),(b,y));go(A)
                    if sufficient(A,k):break
        if a%5==0:print('a',a,'visited',[r[0] for r in stats],'unresolved',len(unresolved),flush=True)
    for j in range(2,k+1):
        assert stats[j][0]==sum(stats[j][1:])
        print('depth',j,stats[j],'maxcut',maxcut[j],flush=True)
    for kind,A in unresolved:print(kind,A,flush=True)
    print('learned positive cycles',len(learned),flush=True)
    print('PASS' if not unresolved else 'FAIL',k,len(unresolved),flush=True)
    return not unresolved

if __name__=='__main__':
    k=int(sys.argv[1]);sys.exit(0 if verify(k) else 1)
