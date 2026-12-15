"""Exact finite diagnostic for the phase-slot injection; proof is in im-results."""
from collections import Counter
from itertools import product
from random import Random

def sp(words):
    words=set(words)
    pending=[v[len(u):] for u in words for v in words if u!=v and v.startswith(u)]
    seen=set()
    while pending:
        t=pending.pop()
        if not t: return False
        if t in seen: continue
        seen.add(t)
        for u in words:
            if t.startswith(u): pending.append(t[len(u):])
            if u.startswith(t): pending.append(u[len(t):])
    return True

def pack(m, mon, dim):
    # mon maps r to (i,j); dim consists of (I,t,J), all original.
    assert mon[0]==(0,0)
    assert len({(I%m,t) for I,t,J in dim})==len(dim)
    orig=dict(mon)
    mon=dict(mon)
    for s in range(m):
        if s in orig: continue
        forbidden=[t-orig[I%m][1] for I,t,J in dim if I%m in orig
                   and t>=orig[I%m][1] and (t-orig[I%m][1])%m==s]
        i=max(forbidden)+m if forbidden else s
        gaps=[t for I,t,J in dim if I%m==s]
        mon[s]=(i,max(gaps)+1 if gaps else 0)
    slots={}
    for r in range(m):
        i,j=mon[r]
        assert i%m==r
        early=sorted((D for D in dim if D[0]%m==r and D[1]<j),key=sum)
        for k,D in enumerate(early):
            if sum(D)<i+k: return None
            slots[D]=(r,i+k)
        for D in dim:
            I,t,J=D
            if I%m!=r or t<j: continue
            a=t-j; s=a%m
            assert a<mon[s][0]
            slots[D]=(s,a+r)
    assert len(slots)==len(dim)==len(set(slots.values()))
    source=['a'*m]+['a'*i+'b'+'a'*j for i,j in orig.values()]
    target=['a'*m]+['a'*r+'b'+'a'*(i+j-r) for r,(i,j) in orig.items()]
    for D,(s,d) in slots.items():
        I,t,J=D
        assert s<=d<sum(mon[s]) and d<=sum(D)
        source.append('a'*I+'b'+'a'*t+'b'+'a'*J)
        target.append('a'*s+'b'+'a'*(d-s)+'b'+'a'*(sum(D)-d))
    assert Counter((w.count('a'),w.count('b')) for w in source)==Counter((w.count('a'),w.count('b')) for w in target)
    assert len(target)==len(set(target))
    assert not any(v.startswith(u) for u in target for v in target if u!=v)
    return source,target

def full(m,mon,rng,all_slots=False):
    dim=[]
    for r,(i,j) in mon.items():
        for t in range(j+max(i for i,j in mon.values())+m+1):
            if t>=j and t-j>=mon[(t-j)%m][0]: continue
            if not all_slots and rng.randrange(3)==0: continue
            I=r+m*rng.randrange(3)
            J=max(0,i-I) if t<j else 0
            J+=rng.randrange(3)
            dim.append((I,t,J))
    return dim

def main():
    rng=Random(3105933)
    total=ud=nonprefix=0
    for m in (2,3,4):
        # Exhaust all bounded monomer shift/trailing vectors.
        for params in product(product(range(3),range(3)),repeat=m-1):
            mon={0:(0,0),**{r:(r+m*l,j) for r,(l,j) in enumerate(params,1)}}
            for all_slots in (True,False):
                dim=full(m,mon,rng,all_slots)
                result=pack(m,mon,dim); assert result
                C,P=result; total+=1
                if sp(C):
                    ud+=1
                    if any(v.startswith(u) for u in C for v in C if v!=u): nonprefix+=1
    partial=0
    for _ in range(1200):
        m=rng.randrange(2,12)
        mon={0:(0,0),**{r:(r+m*rng.randrange(5),rng.randrange(5)) for r in range(1,m)}}
        dim=full(m,mon,rng)
        # Delete some rows' monomers and dimers (virtual completion case).
        keep={0}|{r for r in range(1,m) if rng.randrange(2)}
        pm={r:mon[r] for r in keep}; pd=[D for D in dim if D[0]%m in keep]
        result=pack(m,pm,pd); assert result
        partial+=1
    # A genuine nonprefix full-phase family with no dimers; remove a monomer
    # or replace by longer shifts only when Sardinas-Patterson confirms UD.
    genuine=0; genuine_dim=0
    for m in range(2,8):
        for r in range(1,m):
            mon={s:(s+(m if s==r else 0),0) for s in range(m)}
            for t in range(r,r+m,m):
                for row in range(m):
                    for J in range(3):
                        dim=[(row,t,J)]
                        C,P=pack(m,mon,dim)
                        if sp(C):
                            genuine+=1; genuine_dim+=1
    assert genuine_dim>0
    print(f'PASS full local families={total}; UD among these={ud}, nonprefix={nonprefix}; partial families={partial}; genuine dimer families={genuine_dim}')
if __name__=='__main__': main()
