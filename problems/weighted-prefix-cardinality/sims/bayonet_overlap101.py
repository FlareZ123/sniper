#!/usr/bin/env python3
"""Exact finite certificate for bayonet gaps 9--11; see A101 note."""
from bisect import bisect_left
from functools import lru_cache
from itertools import combinations

@lru_cache(None)
def tilings(m):
    out=[]
    def walk(s,A,B,T):
        if s==m:
            out.append((A,B));return
        if s in T:
            walk(s+1,A,B,T);return
        for side in (0,1) if s!=1 else (0,):
            add={s+x for x in (B if side==0 else A)}
            if T.isdisjoint(add):
                walk(s+1,A+(s,) if side==0 else A,B+(s,) if side==1 else B,T|add)
    walk(1,(0,),(0,),{0})
    return out

def generic(A,B,m,L):
    V=m+L
    T={a+b for a in A for b in B}
    assert len(T)==len(A)*len(B) and all(t in T for t in range(m))
    J=set()
    for U,W in ((A,B),(B,A)):
        for a in U:
            j=bisect_left(W,m-a)
            if j==len(W):continue
            y=W[j]
            for b in W:
                c=a+b
                if c<m+1 or c+y>V:continue
                if any(c-b1 not in T for b1 in W if 0<b1<=c-m):J.add(c)
    return J

def partial_direct(U,W,r,L):
    T={a+b for a in U if a<r for b in W}
    J=set()
    for a in U:
        if a>=r:break
        j=bisect_left(W,r-a)
        if j==len(W):continue
        y=W[j]
        for b in W:
            c=a+b
            if c<=r or c+y>r+L:continue
            if any(c-b1 not in T for b1 in W if 0<b1<=c-r):J.add(c)
    return J

def terminal_shapes(L):
    # Minimal terminal factor, arbitrary earlier ordered factors, first side A.
    def rec(W,A,B,side,rad):
        p0=L//W+1
        def extend(p):
            if side==0:return tuple(a+j*W for j in range(p) for a in A),B
            return A,tuple(b+j*W for j in range(p) for b in B)
        U,V=extend(p0)
        yield rad+(p0,),U,V,side,W
        for p in range(2,p0):
            U,V=extend(p)
            yield from rec(W*p,U,V,1-side,rad+(p,))
    yield from rec(1,(0,),(0,),0,())

def arcs(points):
    return {(abs(i-I),abs(j-J)) for (i,j),(I,J) in combinations(points,2)}

def cross_arcs(P,Q):
    return {(abs(i-I),abs(j-J)) for i,j in P for I,J in Q if (i,j)!=(I,J)}

def cut_ok(edges):
    # Reachability from 0, any nontrivial return to 0 is an ambiguity.
    reach={0}
    todo=list(edges)
    while True:
        nxt=[];changed=False
        for i,j in todo:
            if i not in reach:
                nxt.append((i,j));continue
            if j==0:return False
            if j not in reach:reach.add(j);changed=True
        if not changed:return True
        todo=nxt

def forced(A,B):
    return {(abs(a-b),0) for a,b in combinations(A,2)} | {(0,abs(a-b)) for a,b in combinations(B,2)}

def build_pairs(A,B,m,L,eligible,partial=False):
    """For partial model A=high axis base; B=opposite base, m=r.
    Candidate points and mandatory high cells are translated by the same Q.
    Actual model includes both overlap orientations; partial model only X.
    """
    V=m+L
    Ahi=tuple(a for a in A if a<m) if partial else A
    T={a+b for a in Ahi for b in B}
    low={(a,b) for a in Ahi for b in B if a+b<m}
    base=forced(A,B)|arcs(low)
    assert cut_ok(base), (A,B,m,L)
    pairs={c:[] for c in sorted(eligible)}
    for a in Ahi:
        for b in B:
            c=a+b
            if c not in eligible:continue
            rs=[(a+u,b+v) for u in B for v in A if m<c+u+v<=V]
            xs=[]
            for b1 in B:
                H=c-b1
                if b1<=0 or H<m or H in T:continue
                for a1 in A:
                    t=V-c-a1
                    if t>=0 and H+t>m:xs.append((H,t))
            if not partial:
                for a1 in A:
                    H=c-a1
                    if a1<=0 or H<m or H in T:continue
                    for b1 in B:
                        t=V-c-b1
                        if t>=0 and H+t>m:xs.append((t,H))
            xs=set(xs);rs=set(rs)
            ex={p:cross_arcs([p],low) for p in xs}
            re={p:cross_arcs([p],low) for p in rs}
            ex={p:e for p,e in ex.items() if cut_ok(base|e)}
            re={p:e for p,e in re.items() if cut_ok(base|e)}
            for x,xe in ex.items():
                for z,ze in re.items():
                    if x==z:continue
                    P=(x,z)
                    E=xe|ze|arcs(P)
                    if cut_ok(base|E):pairs[c].append((P,E))
    return base,pairs

def three(base,pairs):
    """Three distinct duplicate charges; return witness or None."""
    active=[(c,ps) for c,ps in pairs.items() if ps]
    for (c1,p1),(c2,p2),(c3,p3) in combinations(active,3):
        for P,E in p1:
            for Q,F in p2:
                if set(P)&set(Q):continue
                e=base|E|F|cross_arcs(P,Q)
                if not cut_ok(e):continue
                for R,G in p3:
                    if set(P+Q)&set(R):continue
                    if cut_ok(e|G|cross_arcs(P+Q,R)):
                        return (c1,c2,c3),(P,Q,R)
    return None

def examine(L,stop=True):
    counts=[0,0,0,0]; failures=[]
    for m in range(L+1,2*L+1):
        for A,B in tilings(m):
            J=generic(A,B,m,L)
            if len(J)<3:continue
            counts[0]+=1
            base,pairs=build_pairs(A,B,m,L,J)
            if sum(bool(p) for p in pairs.values())<3:continue
            counts[1]+=1
            w=three(base,pairs)
            if w:
                failures.append(('small',m,A,B,w))
                if stop:return counts,failures
    for rad,A,B,side,W in terminal_shapes(L):
        for i,(U,V) in enumerate(((A,B),(B,A))):
            end=W if i==side else min(W,max(U)+1)
            for r in range(1,end):
                J=partial_direct(U,V,r,L)
                if len(J)<3:continue
                counts[2]+=1
                base,pairs=build_pairs(U,V,r,L,J,partial=True)
                if sum(bool(p) for p in pairs.values())<3:continue
                counts[3]+=1
                w=three(base,pairs)
                if w:
                    failures.append(('large',rad,i,r,w))
                    if stop:return counts,failures
    return counts,failures

def represented_options(A,B,m,L,J):
    V=m+L
    low={(a,b) for a in A for b in B if a+b<m}
    base=forced(A,B)|arcs(low)
    opts={}
    for a in A:
        for b in B:
            c=a+b
            if not m<=c<=V or c in J:continue
            ps={(a+u,b+v) for u in B for v in A if m<c+u+v<=V}
            opts[c]=[(p,cross_arcs([p],low)) for p in ps]
            opts[c]=[(p,e) for p,e in opts[c] if cut_ok(base|e)]
    return opts

def required_search(base,points,edges,opts):
    if not opts:return points
    selected=None
    for c,ps in opts.items():
        good=[]
        for p,e in ps:
            if p in points:continue
            f=edges|e|cross_arcs(points,[p])
            if cut_ok(base|f):good.append((p,f))
        if not good:return None
        if selected is None or len(good)<len(selected[1]):selected=c,good
    c,good=selected
    new={k:v for k,v in opts.items() if k!=c}
    for p,f in good:
        w=required_search(base,points+(p,),f,new)
        if w is not None:return w
    return None

def all_three_with_required(base,pairs,opts):
    active=[(c,ps) for c,ps in pairs.items() if ps]
    tested=0
    for (c1,p1),(c2,p2),(c3,p3) in combinations(active,3):
        for P,E in p1:
            for Q,F in p2:
                if set(P)&set(Q):continue
                e=base|E|F|cross_arcs(P,Q)
                if not cut_ok(e):continue
                for R,G in p3:
                    if set(P+Q)&set(R):continue
                    h=e|G|cross_arcs(P+Q,R)
                    if not cut_ok(h):continue
                    tested+=1
                    w=required_search(base,P+Q+R,h,opts)
                    if w:return tested,w
    return tested,None

def all_slot_options(A,B,m,L,J):
    V=m+L
    T={a+b for a in A for b in B}
    low={(a,b) for a in A for b in B if a+b<m}
    base=forced(A,B)|arcs(low)
    opts=represented_options(A,B,m,L,J)
    for c in range(m,V+1):
        if c in T:continue
        ps=set()
        for b1 in B:
            H=c-b1
            if H<m or H in T:continue
            for a1 in A:
                t=V-c-a1
                if t>=0 and H+t>m:ps.add((H,t))
        for a1 in A:
            H=c-a1
            if H<m or H in T:continue
            for b1 in B:
                t=V-c-b1
                if t>=0 and H+t>m:ps.add((t,H))
        opts[c]=[(p,cross_arcs([p],low)) for p in ps]
        opts[c]=[(p,e) for p,e in opts[c] if cut_ok(base|e)]
    return opts

def main():
    expected={9:[0,0,0,0],10:[3,1,3,1],11:[3,0,3,0]}
    survivors=[]
    for L,counts in expected.items():
        got,fail=examine(L,stop=False)
        assert got==counts,(L,got,fail)
        if L!=10:assert not fail,(L,fail)
        else:survivors=fail
        print('gap',L,'counts',got,'triple-survivors',len(fail))
    assert len(survivors)==2
    assert [x[:-1] for x in survivors]==[
        ('small',17,(0,1,2,3,8,9,10,11),(0,4,16)),
        ('large',(4,2,2),1,1)]
    for A,B,m,J in [
        ((0,1,2,3,8,9,10,11),(0,4,16),17,{24,25,26}),
        ((0,4,1000),(0,1,2,3,8,9,10,11),1001,{1008,1009,1010})]:
        base,pairs=build_pairs(A,B,m,10,J)
        opts=all_slot_options(A,B,m,10,J)
        assert set(pairs)|set(opts)==set(range(m,m+11))
        assert sorted(len(v) for v in pairs.values())==[2,6,12]
        assert sorted(len(v) for v in opts.values())==[1,2,2,4,6,9,10,10]
        tested,w=all_three_with_required(base,pairs,opts)
        assert (tested,w)==(144,None),(tested,w)
        print('full-cover',m,'compatible triples',tested,'extensions',0)
    print('PASS: all m>L, L=9,10,11; no tail of size L+4')

if __name__=='__main__':main()
