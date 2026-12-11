#!/usr/bin/env python3
"""Exact local certificates for rank-three paving with disjoint four-point lines.
No external packages. --lean writes the proof DAGs for FourLine19.lean.
The proofs use only positive/negative triple independence, unique lines,
line size <=4, and disjointness of distinct four-point lines.
"""
from itertools import combinations, permutations, product
from functools import lru_cache
import argparse, time, json


def mask(*a):
    return sum(1 << x for x in a)


def points(m):
    return tuple(i for i in range(m.bit_length()) if m >> i & 1)


def bits(m):
    while m:
        b = m & -m
        yield b
        m -= b


def rows(n):
    return tuple(7 << (3*i) for i in range(n))


def closure(lines, t, known, disjoint=True):
    # Add a dependent triple, then merge lines intersecting in >=2 points.
    # Each merged set must be rank <=2. Return None only on contradiction.
    out = list(lines)
    while True:
        hit = next((l for l in out if (l & t).bit_count() >= 2), None)
        if hit is None:
            break
        out.remove(hit)
        t |= hit
    out.append(t)
    if any(l.bit_count() > 4 or any(l & b == b for b in known) for l in out):
        return None
    if disjoint and any(a.bit_count() == b.bit_count() == 4 and a & b
                        for a,b in combinations(out,2)):
        return None
    return tuple(sorted(out))


def force(lines, deps, known, disjoint=True):
    for t in deps:
        lines = closure(lines,t,known,disjoint)
        if lines is None:
            return None
    return lines


def implied(lines, deps):
    return all(any(t & l == t for l in lines) for t in deps)


def relabel(m,p):
    return mask(*(p[i] for i in points(m)))


# Canonical terminal-hard templates. The target row is row 0, source 012.
GROUP = tuple(mask(*x) for x in [(0,3,4),(1,3,5),(2,4,5),(2,3,6),(1,4,6),(1,2,7,8)])
SEPARATE = tuple(mask(*x) for x in [(0,4,5),(0,3,6),(0,1,7,8),(2,3,9),(1,6,9)])
C = tuple(mask(*x) for x in [(0,4,5),(0,7,8),(0,10,11)])


def orbit(L, R, T):
    n = len(R)
    out = set()
    for rp in permutations(range(1,n)):
        rp = (0,) + rp
        if any((R[i]&T).bit_count() != (R[rp[i]]&T).bit_count() for i in range(n)):
            continue
        choices = [[q for q in permutations(range(3*rp[i],3*rp[i]+3))
                    if all(bool(T & (1<<a)) == bool(T & (1<<b))
                           for a,b in zip(range(3*i,3*i+3),q))]
                   for i in range(n)]
        for pp in product(*choices):
            p = sum(pp,())
            out.add(tuple(sorted(relabel(l,p) for l in L)))
    return tuple(sorted(out))


def case(name,R,T,L=(),hard=(),budget=6,disjoint=True):
    """Construct an acyclic proof DAG, with children before parents.

    At each node either a hard template is already forced, or we find a
    candidate path. If its intermediate rows are all bases, it is the desired
    correction. Otherwise at least one of them is dependent: branch on each
    possible such triple. Contradictory branches are closed by line closure.
    This is exhaustive, regardless of the path-finding heuristic.
    """
    known=tuple(sorted(set(R)|set(t for _,t in T)))
    target=dict(T); n=len(R); pairs=list(combinations(range(n),2))
    memo={}; nodes=[]; states=0; leaves=0; hardleaves=0
    candidates={}
    if len(T)==2:
        seen=set()
        def mono(s,moves,required):
            if all(s[i]==t for i,t in T):
                candidates.setdefault(required,moves);return
            key=(s,required)
            if key in seen:return
            seen.add(key)
            for i,t in T:
                for b in bits(t&~s[i]):
                    j=next(j for j,r in enumerate(s) if r&b)
                    for a in bits(s[i]&~t):
                        ss=list(s);ss[i]^=a^b;ss[j]^=a^b;ss=tuple(ss)
                        if any(any(ss[x]&l==ss[x] for l in L) for x in (i,j)):continue
                        move=(i,j,a,b) if i<j else (j,i,b,a)
                        mono(ss,moves+(move,),required|({ss[i],ss[j]}-set(known)))
        mono(R,(),frozenset())
        # One witness per inclusion-minimal set of unknown basis requirements.
        minimal=[]
        for p in sorted(candidates,key=lambda p:(len(p),sorted(p))):
            if not any(q<=p for q in minimal):minimal.append(p)
        candidates={p:candidates[p] for p in minimal}
    def lb(s):
        if len(T)==1:
            i,t=T[0];return (t&~s[i]).bit_count()
        (i,t),(j,u)=T
        return (t&~s[i]).bit_count()+(u&~s[j]).bit_count()-min((s[i]&u).bit_count(),(s[j]&t).bit_count())
    def prove(lines):
        nonlocal states,leaves,hardleaves
        if lines in memo:return memo[lines]
        for h,H in enumerate(hard):
            if implied(lines,H):
                index=len(nodes);nodes.append((lines,h+1,(),()));memo[lines]=index;hardleaves+=1;return index
        @lru_cache(None)
        def status(t):
            if any(t&l==t for l in lines):return -1
            if t in known or closure(lines,t,known,disjoint) is None:return 0
            return 1
        visited={}
        def route(s,d):
            nonlocal states
            b=lb(s)
            if b>d:return None
            if not b:return ((),set())
            if visited.get(s,-1)>=d:return None
            visited[s]=d;states+=1
            options=[]
            for i,j in pairs:
                for a in bits(s[i]):
                    for c in bits(s[j]):
                        p=s[i]^a^c;q=s[j]^a^c
                        ss=list(s);ss[i]=p;ss[j]=q;ss=tuple(ss);bb=lb(ss)
                        if bb>d-1:continue
                        sp,sq=status(p),status(q)
                        if min(sp,sq)<0:continue
                        options.append((bb,sp+sq,ss,(i,j,a,c),p,q))
            for _,_,ss,m,p,q in sorted(options):
                result=route(ss,d-1)
                if result is not None:
                    moves,uncertain=result
                    return ((m,)+moves,uncertain|{t for t in (p,q) if status(t)==1})
            return None
        result=None
        if candidates:
            best=None
            for req,moves in candidates.items():
                sts=[(t,status(t)) for t in req]
                if any(v<0 for t,v in sts):continue
                u={t for t,v in sts if v==1}
                if best is None or len(u)<best:
                    best=len(u);result=(moves,u)
                    if best==0:break
        if result is None:result=route(R,budget)
        if result is None:
            raise AssertionError((name,'UNPROVED',tuple(points(l) for l in lines)))
        moves,uncertain=result; children=[]
        for t in sorted(uncertain):
            ll=closure(lines,t,known,disjoint)
            assert ll is not None and ll!=lines
            children.append((t,prove(ll)))
        if not children:leaves+=1
        index=len(nodes);nodes.append((lines,0,moves,tuple(children)));memo[lines]=index;return index
    root=prove(tuple(sorted(L)))
    assert root==len(nodes)-1
    # independent checking of the generated finite derivation (not the solver).
    for z,(lines,tag,moves,kids) in enumerate(nodes):
        if tag:
            assert not moves and not kids and implied(lines,hard[tag-1])
            continue
        assert len(moves)<=budget
        s=list(R);unknown=set()
        for i,j,a,b in moves:
            assert 0<=i<j<n and a.bit_count()==b.bit_count()==1
            assert s[i]&a and s[j]&b and not s[i]&b and not s[j]&a
            s[i]^=a^b;s[j]^=a^b
            for t in (s[i],s[j]):
                assert t.bit_count()==3 and not any(t&l==t for l in lines)
                if t not in known and closure(lines,t,known,disjoint) is not None:unknown.add(t)
        assert all(s[i]==t for i,t in T)
        assert set(t for t,_ in kids)==unknown
        for t,k in kids:
            assert 0<=k<z and nodes[k][0]==closure(lines,t,known,disjoint)
    print(name,'nodes',len(nodes),'route states',states,'path leaves',leaves,'hard leaves',hardleaves,flush=True)
    return (name,R,T,tuple(sorted(L)),hard,budget,known,tuple(nodes))


def cc_cases(disjoint=True):
    # Row0 common blocker 0 targets row1; row1 common blocker 3.
    # flag=0: no token of row1 goes to row0. flag=1: token 4. flag=2: token 3.
    # overlap = number of common other donor rows of 0 and 1.
    for flag in range(3):
        for overlap in range(3):
            m=3 if flag==0 else 2
            R=rows(2+m+2-overlap)
            D0=list(range(2,2+m));D1=list(range(2,2+overlap))+list(range(2+m,2+m+2-overlap))
            U=([3 if flag==2 else 4] if flag else [])+[3*i for i in D0]
            V=[0]+[3*i+int(i in D0) for i in D1]
            T=((0,mask(*U)),(1,mask(*V)))
            known=set(R)|{t for _,t in T}
            deps=[(R[b//3]^(1<<b))|(1<<a) for a,B in ((0,U),(3,V)) for b in B]
            L=force((),deps,known,disjoint)
            if L is not None:yield 'CC%d%d'%(flag,overlap),R,T,L


def ct_cases(disjoint=True):
    # Row0 terminal-hard, common-blocked row h contributes its bad token b
    # to row0's target. Enumerate all remaining target-donor intersections.
    # No symmetry reduction is needed for internal labels.
    for kind,T,n0,pattern in (('G',mask(3,4,6),3,GROUP),('S',mask(3,6,9),4,SEPARATE)):
        for b in points(T):
            h=b//3
            R0=rows(n0)
            for c in range(4):
                available=[a for a in range(3*n0) if not ((T|R0[h])>>a&1)]
                for a in combinations(available,c):
                    if len({x//3 for x in a})!=c:continue
                    R=rows(n0+3-c)
                    U=mask(*a,*(3*(n0+i) for i in range(3-c)))
                    known=set(R)|{T,U}
                    L=force((),pattern,known,disjoint)
                    if L is None:continue
                    deps=[(R[x//3]^(1<<x))|(1<<b) for x in points(U)]
                    L=force(L,deps,known,disjoint)
                    if L is not None:
                        yield 'CT%s_%d_%s'%(kind,b,'_'.join(map(str,points(U)))),R,((0,T),(h,U)),L


def opposite_check():
    # If terminal templates occur in both orientations, each pair of one
    # endpoint triple is on a line with a distinct point of the other.
    # It suffices to check a normalized forward matching and all reverse ones.
    A=mask(0,1,2);B=mask(3,4,5);known={A,B}
    forward=[(B^(1<<(3+i)))|(1<<i) for i in range(3)]
    L=force((),forward,known,False);assert L is not None
    for p in permutations(range(3,6)):
        reverse=[(A^(1<<i))|(1<<p[i]) for i in range(3)]
        assert force(L,reverse,known,False) is None
    print('Opposite terminal patterns: all six incompatible',flush=True)


def run(disjoint=True):
    D=[]
    for d in range(1,4):
        R=rows(2);T=mask(*range(3-d),*range(3,3+d));U=(R[0]|R[1])^T
        D.append(case("base2_"+str(d),R,((0,T),(1,U)),budget=3,disjoint=False))
    # k>=3. When not all requested tokens come from distinct donors, unused
    # buffer rows in these cases can be any other row of the source partition.
    for name,n,T,hard in [('one',3,mask(0,1,3),()),('twoGroup',3,mask(0,3,4),()),
                          ('twoSeparate',3,mask(0,3,6),()),('threeGroup',2,mask(3,4,5),()),
                          ('terminalGroup',3,mask(3,4,6),orbit(GROUP,rows(3),mask(3,4,6))),
                          ('terminalSeparate',4,mask(3,6,9),orbit(C,rows(4),mask(3,6,9))+orbit(SEPARATE,rows(4),mask(3,6,9)))]:
        print('template count',name,len(hard),flush=True)
        # Classification even without disjointness of the four-point lines.
        D.append(case(name,rows(n),((0,T),),hard=hard,budget=3,disjoint=False))
    opposite_check()
    for name,R,T,L in cc_cases(disjoint):D.append(case(name,R,T,L,disjoint=disjoint))
    for name,R,T,L in ct_cases(disjoint):D.append(case(name,R,T,L,disjoint=disjoint))
    print('PROVED',len(D),'local cases; total',sum(len(d[-1]) for d in D),'DAG nodes',flush=True)
    return D


def emit_lean(D,path):
    # A generated dataset: the Lean checker is independent of route search.
    def ls(xs,f=str):return '['+','.join(f(x) for x in xs)+']'
    def node(z):
        L,tag,m,k=z
        return '⟨'+','.join([ls(L),str(tag),ls(m,lambda x:'⟨'+','.join(map(str,x))+'⟩'),ls(k,lambda x:'('+','.join(map(str,x))+')')])+'⟩'
    with open(path,'w') as f:
        f.write('import FourLine19\nopen FourLine19\nset_option maxRecDepth 20000\nset_option maxHeartbeats 0\n')
        for name,R,T,L,H,b,K,N in D:
            disjoint='false' if b==3 else 'true'
            args=','.join([ls(R),ls(T,lambda x:'('+','.join(map(str,x))+')'),ls(K),ls(H,ls),str(b),disjoint])
            f.write('def p_'+name+' : Problem := ⟨'+args+'⟩\n')
            f.write('def n_'+name+' : List Node := '+ls(N,node)+'\n')
            f.write('theorem checked_'+name+' : checkCase p_'+name+' '+ls(L)+' n_'+name+' = true := by decide\n')
            f.write('#print axioms checked_'+name+'\n')
            f.write('theorem proved_'+name+' (g : Geometry p_'+name+'.disjoint) (hk : Known g p_'+name+'.known) (hl : Forced g '+ls(L)+') : Goal g p_'+name+' := case_sound g p_'+name+' '+ls(L)+' n_'+name+' checked_'+name+' hk hl\n')
            f.write('#print axioms proved_'+name+'\n')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--lean');args=p.parse_args();start=time.time();D=run()
    if args.lean:emit_lean(D,args.lean)
    print('elapsed %.3f s'%(time.time()-start))
