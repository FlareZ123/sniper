#!/usr/bin/env python3
"""One SAT query per map, with a replayable DPLL certificate.
Only standard Python. Use topology.py to enumerate; tropical.py encodes base CNF.
The target variables witness a nonparallel H pair of positive ternary sum.
"""
from collections import Counter
from itertools import combinations
import hashlib,json,time
from topology import cases
from tropical import cnf

def formula(case):
    n=len(case['keys']); C=cnf(case);targets=[];k=2*n
    H=case['tiles'][0]
    for i,d in H:
        for j,e in H:
            if d%3==e%3:continue
            v=1<<k;k+=1;targets.append(v)
            C += [(1<<(n+i),v),(1<<j,v)]
    C.append((sum(targets),0))
    return sorted(set(C)),k

def search(C,T=0,F=0):
    """Return ('c',clause), ('u', clause,var,bool, child), or
    ('s',var, true_child,false_child). None is a satisfying branch."""
    units=[]
    while True:
        change=False;short=None;score=10**9
        for i,(p,q) in enumerate(C):
            if p&T or q&F:continue
            pp=p&~F;qq=q&~T;avail=pp|qq
            if not avail:
                tree=('c',i);break
            size=avail.bit_count()
            if size==1:
                v=avail.bit_length()-1;sgn=bool(pp);units.append((i,v,sgn))
                if sgn:T|=avail
                else:F|=avail
                change=True
            elif size<score:score=size;short=avail
        else:
            if change:continue
            if short is None:return None
            bit=short&-short;v=bit.bit_length()-1
            l=search(C,T|bit,F)
            if l is None:return None
            r=search(C,T,F|bit)
            if r is None:return None
            tree=('s',v,l,r)
        break
    for i,v,sgn in reversed(units):tree=('u',i,v,sgn,tree)
    return tree

def replay(C,n,proof):
    """Independently replay with a partial dictionary (not the solver masks)."""
    clauses=[]
    for p,q in C:
        clauses.append([(v,True) for v in range(n) if p>>v&1]+[(v,False) for v in range(n) if q>>v&1])
    stats=Counter()
    def go(t,a):
        tag=t[0];stats[tag]+=1
        if tag=='c':
            assert all(v in a and a[v]!=s for v,s in clauses[t[1]])
        elif tag=='u':
            i,v,s,ch=t[1:];assert v not in a;assert (v,s) in clauses[i]
            assert all((w,z)==(v,s) or (w in a and a[w]!=z) for w,z in clauses[i])
            a[v]=s;go(ch,a);del a[v]
        else:
            assert tag=='s';v,l,r=t[1:];assert 0<=v<n and v not in a
            a[v]=True;go(l,a);a[v]=False;go(r,a);del a[v]
    go(proof,{})
    return stats

def run():
    start=time.monotonic();total=Counter();digest=hashlib.sha256();out=[]
    for q in (1,2,3):
        count=0;stats=Counter();nmax=0
        for case in cases(q,True):
            C,n=formula(case);p=search(C)
            if p is None:raise AssertionError(('SAT',q,case))
            stats.update(replay(C,n,p));count+=1;nmax=max(nmax,n)
            packed=json.dumps([case['tiles'],C,n,p],separators=(',',':')).encode()
            digest.update(len(packed).to_bytes(8,'big'));digest.update(packed)
            out.append((C,n,p))
        total.update(stats);print('q',q,'maps',count,'max Boolean variables',nmax,'certificate nodes',dict(stats),flush=True)
    print('TOTAL',len(out),dict(total),'sha256',digest.hexdigest(),'sec',round(time.monotonic()-start,3),flush=True)
    return out

if __name__=='__main__':run()
