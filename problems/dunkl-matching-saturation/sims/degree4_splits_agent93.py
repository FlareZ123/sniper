"""Finite exception expansion after the saturated contraction theorem.
Dependency: exhaustive order-eight classification (Critic), cubic-line/cycle-square
contraction-critical classification (A78), and new all-field lift theorem.
All graph labels are 0,...,n-1. No random decisions or modular rank in proof.
"""
import itertools as I
import collections as C
import math
from functools import lru_cache


def enc(n, edges):
    p = tuple(I.combinations(range(n),2)); ix={e:i for i,e in enumerate(p)}
    return sum(1<<ix[tuple(sorted(e))] for e in set(tuple(sorted(e)) for e in edges))

@lru_cache(None)
def pairs(n): return tuple(I.combinations(range(n),2))

@lru_cache(None)
def edges(n,g): return tuple(e for i,e in enumerate(pairs(n)) if g>>i&1)

def conn4(n,g):
    adj=[0]*n
    for a,b in edges(n,g):adj[a]|=1<<b;adj[b]|=1<<a
    if min(x.bit_count() for x in adj)<4:return False
    full=(1<<n)-1
    for cut in I.combinations(range(n),3):
        rem=full^sum(1<<x for x in cut); seen=rem&-rem; front=seen
        while front:
            x=(front&-front).bit_length()-1;front^=1<<x
            new=adj[x]&rem&~seen;seen|=new;front|=new
        if seen!=rem:return False
    return True

def splits(n,g):
    es=edges(n,g)
    for v in range(n):
        fixed=[e for e in es if v not in e]
        nb=[b if a==v else a for a,b in es if v in (a,b)]
        # Degree >=4 of both split ends requires >=3 assigned neighbors each.
        for a in I.product((1,2,3),repeat=len(nb)):
            if sum(x&1!=0 for x in a)<3 or sum(x&2!=0 for x in a)<3:continue
            # symmetry interchange split endpoints; keep lexicographically smaller choice
            swap=tuple(3-x if x!=3 else 3 for x in a)
            if a>swap:continue
            new=fixed+[(v,n)]
            for i,t in zip(nb,a):
                if t&1:new.append((v,i))
                if t&2:new.append((n,i))
            yield enc(n+1,new)

@lru_cache(None)
def columns(n):return {sum(1<<x for x in a):i for i,a in enumerate(I.combinations(range(n),4))}

def matching_rows(n,g):
    # Exact coefficient row for every 4-matching. Enumerate via used vertex mask.
    es=edges(n,g);cols=columns(n)
    def go(start,M,used):
        if len(M)==4:
            row={}
            for x in range(16):
                c=cols[sum(1<<M[i][(x>>i)&1] for i in range(4))]
                row[c]=(-1)**x.bit_count()
            yield row;return
        for i in range(start,len(es)):
            a,b=es[i];m=(1<<a)|(1<<b)
            if m&used:continue
            yield from go(i+1,M+(es[i],),used|m)
    return go(0,(),0)


def unit_rank(n,g):
    """Integer row elimination. Unit pivots give simultaneous lower bound
    in all fields. If all residuals vanish, same rank is exact in all fields.
    An unhandled nonzero row with no unit coefficient is an explicit failure.
    """
    target=math.comb(n,4)-math.comb(n,3)
    basis={}; pending=[]; bound=1; total=0
    def reduce_row(row):
        nonlocal bound
        # New basis rows have no earlier pivot columns, insertion order crucial.
        for p,B in basis.items():
            a=row.get(p,0)
            if a:
                for j,b in B.items():
                    v=row.get(j,0)-a*b
                    if v:row[j]=v;bound=max(bound,abs(v))
                    else:row.pop(j,None)
        return row
    def insert(row):
        row=reduce_row(row)
        if not row:return True
        p=next((k for k,v in row.items() if abs(v)==1),None)
        if p is None: return False
        a=row[p]
        basis[p]={j:v*a for j,v in row.items()}
        return True
    for row in matching_rows(n,g):
        total+=1
        if not insert(row):pending.append(row)
        if len(basis)==target:return target,bound,total,True
    while pending:
        old=len(basis);new=[]
        for row in pending:
            if not insert(row):new.append(row)
        pending=new
        if len(basis)==target:return target,bound,total,True
        if len(basis)==old:break
    if pending:return len(basis),bound,total,False
    return len(basis),bound,total,True


def bases8():
    A=set(I.combinations(range(4),2));B=set(I.combinations(range(4,8),2));V={(i,i+4) for i in range(4)}
    prism=A|B|V
    extra=prism|{(0,5)}
    two=extra|{(1,4)}
    return [enc(8,g) for g in [prism,extra,two,two-{(0,1)},two-{(0,1),(4,5)}]]

def rook9():
    return enc(9,[(i,j) for i,j in pairs(9) if i//3==j//3 or i%3==j%3])

def census(n,base):
    all_splits=set();qualified=set();seen=set();ranks=C.Counter();bad={};bound=0;rows=0
    for g in base:
        assert conn4(n,g)
        for x in splits(n,g):
            all_splits.add(x)
    for x in sorted(all_splits):
        if not conn4(n+1,x):continue
        qualified.add(x)
        sig=x
        seen.add(sig)
        rank,b,m,ok=unit_rank(n+1,sig)
        assert ok,('nonunit residual',n+1,sig,rank)
        ranks[rank]+=1;bound=max(bound,b);rows+=m
        if rank<math.comb(n+1,4)-math.comb(n+1,3):bad[sig]=rank
    print('order',n+1,'labeled split graphs',len(all_splits),'4-connected',len(qualified),'distinct labelled tested',len(seen),'ranks',dict(sorted(ranks.items())),'max integer coefficient',bound,'matching rows processed',rows,flush=True)
    for x,r in sorted(bad.items()):print('EXCEPTION',n+1,x,'rank',r,'edges',edges(n+1,x),flush=True)
    return bad

if __name__=='__main__':
    print('8-base ranks',[(g,unit_rank(8,g)) for g in bases8()])
    bad9=census(8,bases8()); rook=rook9()
    print('rook',rook,'rank',unit_rank(9,rook),flush=True)
    bad9[rook]=38
    bad10=census(9,bad9)
    print('final n9 exception count',len(bad9),'n10 exception count',len(bad10))
