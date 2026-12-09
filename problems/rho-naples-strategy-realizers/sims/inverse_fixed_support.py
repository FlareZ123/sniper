#!/usr/bin/env python3
"""Exact inverse rho-Naples counting, polynomial for fixed essential support.

Input: n, increasing tuple of one-based essential coordinates, and a Boolean
truth table in itertools.product order (last coordinate varies fastest).
No third-party dependencies.  Run --test for independent literal checks.
"""
from itertools import product
from collections import defaultdict
from math import comb
import argparse
import random


def leq(x, y):
    return all(a <= b for a,b in zip(x,y))


def boundary(n, marks, table):
    """Return minimal successful and maximal failed marked corners, or None.

    Rejects any non-upset or target with a nonbinary residual split.  For a
    realizable target the split test is necessary, not alone sufficient.
    """
    q = len(marks)
    dims = tuple(marks)
    keys = list(product(*(range(k) for k in dims)))
    if len(table) != len(keys):
        raise ValueError('bad table length')
    tab = dict(zip(keys, map(bool,table)))
    if not tab[keys[-1]]:
        return None
    for x in keys:
        if tab[x]:
            for i,k in enumerate(dims):
                if x[i]+1 < k and not tab[x[:i]+(x[i]+1,)+x[i+1:]]:
                    return None
    positives, negatives = [], []
    def visit(arr, depth, lo, hi):
        if all(v == arr[0] for v in arr):
            if arr[0]:
                positives.append(lo + (0,)*(q-depth))
            else:
                negatives.append(hi + tuple(k-1 for k in dims[depth:]))
            return True
        if depth == q:
            raise AssertionError('nonconstant scalar')
        size = len(arr)//dims[depth]
        slices = [arr[i*size:(i+1)*size] for i in range(dims[depth])]
        groups = []
        for i,row in enumerate(slices):
            if not groups or groups[-1][2] != row:
                groups.append([i,i,row])
            else:
                groups[-1][1] = i
        if len(groups)>2:
            return False
        return all(visit(row,depth+1,lo+(a,),hi+(b,)) for a,b,row in groups)
    if not visit(tuple(tab[x] for x in keys),0,(),()):
        return None
    pos = tuple(sorted(set(x for x in positives if not any(y!=x and leq(y,x) for y in positives))))
    neg = tuple(sorted(set(x for x in negatives if not any(y!=x and leq(x,y) for y in negatives))))
    assert len(pos)+len(neg) <= 2**q
    return pos,neg


def count_realizers(n, marks, table, *, fixed=None, details=False):
    """Count preference words whose literal success set is the supplied target.

    `fixed` optionally fixes arbitrary one-based car preferences (for exact
    unranking and conditioning); absent entries are unconstrained.
    """
    marks=tuple(marks); q=len(marks)
    if not (n>=1 and tuple(sorted(set(marks)))==marks and all(2<=k<=n for k in marks)):
        raise ValueError('marks must be increasing distinct indices in [2,n]')
    fixed={} if fixed is None else dict(fixed)
    if any(not (1<=k<=n and 1<=v<=n) for k,v in fixed.items()):
        raise ValueError('invalid fixed preferences')
    bd=boundary(n,marks,table)
    if bd is None:
        return (0,0) if details else 0
    pos,neg=bd
    blocks=tuple(tuple(range(l+1,r)) for l,r in zip((0,)+marks,marks+(n+1,)))
    lens=tuple(len(b) for b in blocks)
    # Histograms split into already fixed labeled cars and free labeled cars.
    forced=tuple(tuple(sum(fixed.get(k)==p for k in b) for p in range(n+1)) for b in blocks)
    unknown=tuple(sum(k not in fixed for k in b) for b in blocks)
    # Each stage uses a single state tuple: ('Z' pending), ('M' reverse,overflow),
    # ('C' 0=no eligible predecessor yet, 1=skipped one, 2=selected), or no state
    # for the terminal failure ('F').  Tuples of descriptors use static offsets.
    scenarios=[]; state_init=[]; terminal=[]
    for success,r in [(True,x) for x in pos]+[(False,x) for x in neg]:
        fail=None if success else max(i for i,k in enumerate(marks) if r[i]<k-1)
        stages=[]
        for b in range(q+1):
            if fail is not None and b>fail: break
            if lens[b]:
                off=len(state_init)
                if success:
                    stages.append(('Z',b,off,0)); state_init.append((0,)); terminal.append((off,0))
                else:
                    stages.append(('M',b,off,0)); state_init.extend([tuple(range(lens[b]+1)),()]); terminal.extend([(off,0),(off+1,0)])
            if b==q: break
            if b==fail:
                stages.append(('F',b,-1,r[b])); break
            off=len(state_init); stages.append(('C',b,off,r[b])); state_init.append((0,)); terminal.append((off,2))
        scenarios.append(tuple(stages))
    # Both counters of a full block begin at the same guessed overflow R.
    init=[]
    def init_visit(i,cur):
        if i==len(state_init): init.append(tuple(cur)); return
        opts=state_init[i]
        if i+1<len(state_init) and state_init[i+1]==():
            for x in opts: init_visit(i+2,cur+[x,x])
        else:
            for x in opts: init_visit(i+1,cur+[x])
    init_visit(0,[])
    def local_options(stages,old,p,h,a):
        out=[]
        def go(j,free,updates):
            if j==len(stages):
                out.append(tuple(updates)); return
            typ,b,off,r=stages[j]
            if typ=='Z':
                d=old[off]+h[b]; take=free and d>0
                go(j+1,free and not take,updates+[(off,d-int(take))])
            elif typ=='M':
                left,over=old[off:off+2]
                # Backward scan recurrence written in the opposite direction.
                for take in (False,True) if free else (False,):
                    right=left-h[b]+int(take)
                    if not (0<=right<=lens[b]): continue
                    if take != (free and right+h[b]>0): continue
                    remains=free and not take
                    extra=remains and over>0
                    go(j+1,remains and not extra,updates+[(off,right),(off+1,over-int(extra))])
            elif typ=='F':
                if not (free and p>=max(1,a[b]-r)):
                    go(j+1,free,updates)
            else:
                st=old[off]; pref=a[b]; lower=max(1,pref-r)
                if free and lower<=p<=pref:
                    if st==2: return
                    go(j+1,True,updates+[(off,1)])
                    go(j+1,False,updates+[(off,2)])
                elif free and p>pref:
                    if st==1: return
                    if st==0: go(j+1,False,updates+[(off,2)])
                    else: go(j+1,True,updates+[(off,2)])
                else:
                    go(j+1,free,updates+[(off,st)])
        go(0,True,[])
        return out
    total=0; peak=0
    for a in product(*( (fixed[k],) if k in fixed else range(1,n+1) for k in marks)):
        dp={( (0,)*(q+1), s):1 for s in init}
        peak=max(peak,len(dp))
        for p in range(1,n+1):
            nxt=defaultdict(int)
            for (tot,old),weight in dp.items():
                rem=tuple(x-y for x,y in zip(unknown,tot))
                ranges=[(x,) if p==n else range(x+1) for x in rem]
                for g in product(*ranges):
                    h=tuple(g[b]+forced[b][p] for b in range(q+1))
                    w=weight
                    for x,y in zip(rem,g): w*=comb(x,y)
                    newtot=tuple(x+y for x,y in zip(tot,g))
                    options=[]
                    for stages in scenarios:
                        oo=local_options(stages,old,p,h,a)
                        if not oo: break
                        options.append(oo)
                    else:
                        for choices in product(*options):
                            new=list(old)
                            for us in choices:
                                for idx,val in us: new[idx]=val
                            if p==n and any(new[idx]!=val for idx,val in terminal): continue
                            nxt[(newtot,tuple(new))]+=w
            dp=nxt; peak=max(peak,len(dp))
            if not dp: break
        total+=sum(dp.values())
    return (total,peak) if details else total


def unrank(n,marks,table,rank):
    """Lexicographic exact unranking using conditional counts."""
    total=count_realizers(n,marks,table)
    if not 0<=rank<total: raise ValueError('rank outside fiber')
    fixed={}
    for k in range(1,n+1):
        for a in range(1,n+1):
            fixed[k]=a; c=count_realizers(n,marks,table,fixed=fixed)
            if rank<c: break
            rank-=c
        else: raise AssertionError('unranking lost rank')
    return tuple(fixed[k] for k in range(1,n+1))


# Independent literal search; never uses histogram or automaton logic.
def literal(a,r):
    n=len(a); free=set(range(1,n+1))
    for p,b in zip(a,r):
        z=next((x for x in range(p,max(1,p-b)-1,-1) if x in free),None)
        if z is None:
            z=next((x for x in range(p+1,n+1) if x in free),None)
        if z is None: return False
        free.remove(z)
    return True


def reduced(n,truth):
    allr=list(product(*(range(k) for k in range(1,n+1))))
    d=dict(zip(allr,truth))
    marks=[]
    for i in range(n):
        if any(r[i]+1<=i and d[r]!=d[r[:i]+(r[i]+1,)+r[i+1:]] for r in allr):
            marks.append(i+1)
    table=tuple(d[tuple(r[marks.index(k)] if k in marks else 0 for k in range(1,n+1))]
                for r in product(*(range(k) for k in marks)))
    return tuple(marks),table


def check_census(limit):
    tests=0; peak=0
    for n in range(1,limit+1):
        allr=tuple(product(*(range(k) for k in range(1,n+1))))
        fibers=defaultdict(list)
        for a in product(range(1,n+1),repeat=n):
            truth=tuple(literal(a,r) for r in allr)
            fibers[reduced(n,truth)].append(a)
        for (marks,t),words in fibers.items():
            c,p=count_realizers(n,marks,t,details=True)
            assert c==len(words),(n,marks,t,c,len(words),words)
            tests+=1; peak=max(peak,p)
        print('census',n,'words',n**n,'fibers',len(fibers),'peak',peak,flush=True)
    return tests


def check_or(limit):
    for n in range(3,limit+1):
        # r2 >= 1 or r3 >= 1.  Count and unranking only small n.
        t=tuple(i>=1 or j>=1 for i,j in product(range(2),range(3)))
        want=1 if n==3 else (n-2)**(n-4)
        c=count_realizers(n,(2,3),t)
        assert c==want,(n,c,want)
        print('OR fiber',n,c,flush=True)
        if n<=5:
            got=[unrank(n,(2,3),t,r) for r in range(c)]
            assert got==sorted(set(got))
            assert all(a[:3]==(n-1,)*3 for a in got)
    return limit-2


def check_negative(n,number):
    rng=random.Random(1791)
    allr=tuple(product(*(range(k) for k in range(1,n+1))))
    realized=set()
    for a in product(range(1,n+1),repeat=n):
        realized.add(tuple(literal(a,r) for r in allr))
    done=0
    for _ in range(number):
        gens=rng.sample(allr,rng.randrange(1,len(allr)+1))
        truth=tuple(any(leq(x,r) for x in gens) for r in allr)
        marks,t=reduced(n,truth)
        c=count_realizers(n,marks,t)
        assert (c>0)==(truth in realized),(truth,c)
        done+=1
    return done


def check_all_upsets(n):
    allr=tuple(product(*(range(k) for k in range(1,n+1))))
    fibers=defaultdict(int)
    for a in product(range(1,n+1),repeat=n):
        fibers[tuple(literal(a,r) for r in allr)]+=1
    less=[sum(1<<j for j,s in enumerate(allr) if leq(s,r)) for r in allr]
    more=[sum(1<<j for j,s in enumerate(allr) if leq(r,s)) for r in allr]
    universe=(1<<len(allr))-1
    total=0
    def visit(yes,no):
        nonlocal total
        unknown=universe^(yes|no)
        if unknown==0:
            t=tuple(bool(yes>>j&1) for j in range(len(allr)))
            marks,table=reduced(n,t)
            c=count_realizers(n,marks,table)
            assert c==fibers.get(t,0),(t,c,fibers.get(t,0))
            total+=1
            return
        k=(unknown&-unknown).bit_length()-1
        if not (yes&less[k]): visit(yes,no|less[k])
        if not (no&more[k]): visit(yes|more[k],no)
    visit(0,0)
    print('all upsets',n,total,'exact fiber counts including unrealizable',flush=True)
    return total


if __name__=='__main__':
    p=argparse.ArgumentParser(); p.add_argument('--test',action='store_true');p.add_argument('--limit',type=int,default=4);p.add_argument('--or-limit',type=int,default=6);p.add_argument('--negative',type=int,default=100);p.add_argument('--all-upsets',type=int,default=0)
    args=p.parse_args()
    if args.all_upsets: check_all_upsets(args.all_upsets)
    if args.test:
        print('PASS',check_census(args.limit),'exact fiber counts;',check_or(args.or_limit),'OR families;',check_negative(4,args.negative),'random upset decisions',flush=True)
