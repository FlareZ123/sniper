#!/usr/bin/env python3
"""Literal and compressed diagnostics for isolated-heavy sparse hardness.
Standard library only. Proof is analytic; these tests are supplementary.
"""
from bisect import bisect_left
from collections import defaultdict
from itertools import product
from random import Random

def legal_tile(word,k,t):
    assert len(word)==2*k+1
    return sum(word[1:k+1])<=t and sum(word[k:2*k])<=t

def alt_word(start,n):
    return [start^(i&1) for i in range(n)]

def guard_word(k,t):
    n=2*k+1
    assert k>2*t+1
    return alt_word(1,2*t+2)+[0]*(n-(4*t+3))+alt_word(0,2*t+1)

def local_checks():
    alternating=prefix=separators=pairs=guards=0
    for t in range(8):
        for k in range(22):
            for start in (0,1):
                w=alt_word(start,2*k+1)
                capable=(k<=2*t or (k==2*t+1 and start==1))
                assert legal_tile(w,k,t)==capable
                alternating+=1
                if k<=2*t+1:continue
                for length in range(1,2*k+2):
                    w=alt_word(start,length)+[0]*(2*k+1-length)
                    if legal_tile(w,k,t):
                        assert length<=2*t+1+start
                    prefix+=1
            if k>2*t+1:
                w=guard_word(k,t)
                assert legal_tile(w,k,t) and not any(a==b==1 for a,b in zip(w,w[1:]))
                guards+=1
    # Embed the full light-ended alternating separator in a light word.
    # Enumerate literal legal tiles touching it; no legal tile may contain
    # it or lie inside it. Any pair straddling a cut has forced phases.
    for T in range(6):
        run=alt_word(0,4*T+3)
        p=60;q=p+len(run)
        w=[0]*p+run+[0]*60
        left=defaultdict(list);right=defaultdict(list)
        for t in range(T+1):
            for k in range(2*t+2,29):
                length=2*k+1
                for l in range(max(0,p-length+1),min(q,len(w)-length+1)):
                    u=l+length
                    if u<=p or l>=q or not legal_tile(w[l:u],k,t):continue
                    assert not (l<=p and q<=u)
                    assert not (p<=l and u<=q)
                    separators+=1
                    if l<=p<u<q:left[u].append((t,k))
                    if p<l<q<=u:right[l].append((t,k))
        for c in left.keys() & right.keys():
            assert c-p in (2*T+1,2*T+2)
            for x,y in product(left[c],right[c]):
                assert x[0]==y[0]==T
                pairs+=1
    print(f"PASS {alternating} alternating-capability, {prefix} literal prefix, "
          f"{guards} guard, {separators} separator-tile and {pairs} separator-pair cases")

def tol(r,a,b):
    return (r%a)//(b-a)

def index(r,a):
    return r//a

def capacity(r,a):
    return 2*index(r,a)+1

def capable_slots(a,b):
    T=(a-1)//(b-a)
    slots=[a*k+s for s in range(a)
           for k in range(2*tol(s,a,b)+2)]
    fixed=[r for r in slots if index(r,a)==2*tol(r,a,b)+1]
    flexible=[r for r in slots if r not in fixed]
    half=len(slots)//2
    assert len(slots)%2==0 and len(fixed)<=half
    odd_positions=fixed+flexible[:half-len(fixed)]
    even_positions=flexible[half-len(fixed):]
    order=[r for pair in zip(odd_positions,even_positions) for r in pair]
    assert sorted(order)==sorted(slots)
    P0=sum(capacity(r,a) for r in order)
    assert P0==sum((2*tol(s,a,b)+2)**2 for s in range(a))
    w=alt_word(1,P0);p=0
    for r in order:
        k=index(r,a);t=tol(r,a,b)
        assert legal_tile(w[p:p+2*k+1],k,t)
        p+=2*k+1
    assert p==P0 and P0%2==0
    return order,P0

def source_parameters(a,b,X,Y,Z):
    # Source numbers are distinct, balanced, positive; scale by 4.
    assert len(X)==len(Y)==len(Z)>0
    assert len(set(X+Y+Z))==3*len(X)
    assert min(X+Y+Z)>0 and sum(X)+sum(Y)==sum(Z)
    X,Y,Z=([4*x for x in A] for A in (X,Y,Z))
    P=max(X+Y+Z);T=(a-1)//(b-a);q=a-(b-a)*T
    D=4*(P+1)
    C=max(D+P+4,4*(2*T+3))
    L=2*C+D+P+2;k0=2*T+2
    V=q*(L*L-k0*k0)
    return X,Y,Z,P,T,q,D,C,L,k0,V

def marks_for_block(n,T,extra=False,C=0):
    assert n>=4*T+5
    # 0-based heavy positions in heavy-start prefix, light-end suffix.
    marks=list(range(0,2*T+2,2))
    marks+=list(range(n-2*T,n,2))
    # suffix length 2T+1 starts at n-(2T+1); its heavy offsets are odd.
    if extra:marks.append(2*C)
    marks=sorted(marks)
    assert all(0<=i<n for i in marks)
    assert all(y-x>=2 for x,y in zip(marks,marks[1:]))
    return marks

def count_heavy(marks,l,u):
    # Half-open departure interval.
    return bisect_left(marks,u)-bisect_left(marks,l)

def check_tile(marks,p,r,a,b):
    k=index(r,a);c=p+k;e=p+2*k
    assert a*k+(b-a)*count_heavy(marks,p+1,c+1)<=r
    assert a*k+(b-a)*count_heavy(marks,c,e)<=r
    return e+1

def yes_construction(a,b,X0,Y0,Z0):
    X,Y,Z,P,T,q,D,C,L,k0,V=source_parameters(a,b,X0,Y0,Z0)
    assert all(x+y==z for x,y,z in zip(X,Y,Z))
    initial,P0=capable_slots(a,b)
    # A contains only maximum-tolerance noncapable slots with k<L.
    A=[a*k+s for k in range(k0,L)
       for s in range(a) if tol(s,a,b)==T]
    assert len(A)==q*(L-k0) and sum(capacity(r,a) for r in A)==V
    by_k=defaultdict(list)
    for r in A:by_k[index(r,a)].append(r)
    item_x=[by_k[C+x].pop() for x in X]
    item_y=[by_k[C+D+y].pop() for y in Y]
    fillers=[r for rs in by_k.values() for r in rs]
    blocks=[(2*(2*C+D+z)+2,[rx,ry],T>0)
            for z,rx,ry in zip(Z,item_x,item_y)]
    blocks += [(capacity(r,a),[r],False) for r in fillers]
    assert sum(n for n,_,_ in blocks)==V
    marks=list(range(0,P0,2));p=P0;core_order=[]
    for n,rs,extra in blocks:
        assert sum(capacity(r,a) for r in rs)==n
        marks += [p+i for i in marks_for_block(n,T,extra,C)]
        core_order+=rs;p+=n
    assert p==P0+V
    pad_start=p
    marks += [p+i for i in range(0,2*T+2,2)]
    assert all(y-x>=2 for x,y in zip(marks,marks[1:]))
    # Literal departure distances, with sparse heavy-position index.
    p=0
    for r in initial+core_order:p=check_tile(marks,p,r,a,b)
    assert p==pad_start
    first_pad=next(a*L+s for s in range(a) if tol(s,a,b)==T)
    p=check_tile(marks,p,first_pad,a,b)
    assert p>marks[-1]
    # Check finite padding at a moderate M by accounting every radius;
    # then the large-promise padding by the exact arithmetic sum.
    M=L+1;B=a*M
    used=set(initial+core_order+[first_pad])
    assert len(used)==len(initial)+len(core_order)+1
    for r in range(B):
        if r not in used:p=check_tile(marks,p,r,a,b)
    assert p==a*M*M
    M=max(L+1,(b*V+a-1)//a)
    B=a*M;n=a*M*M
    assert n-pad_start>=capacity(first_pad,a)
    assert B>=b*V
    # New radius B covers the complete core; prefix/padding unchanged.
    assert a*(V-1)+(b-a)*count_heavy(marks,P0,P0+V-1)<=B
    return len(core_order),len(marks),n

def extract_forest(lengths, bins, roots, leaves):
    # Every nonroot is a labeled actual tile occurring exactly once.
    seen_children=[v for xs in bins.values() for v in xs]
    assert sorted(seen_children)==sorted(set(lengths)-set(roots))
    assert set(bins)==set(lengths)-set(leaves)
    for u,xs in bins.items():
        assert xs
        err=sum(lengths[v] for v in xs)-lengths[u]
        assert abs(err)<=1
        if u not in roots:
            if len(xs)==1:
                assert err==0 and lengths[xs[0]]==lengths[u]
            else:
                assert all(lengths[v]<lengths[u] for v in xs)
    visited=set();out={}
    for root in roots:
        stack=[root];items=[]
        while stack:
            u=stack.pop()
            assert u not in visited
            visited.add(u)
            if u in leaves:items.append(u)
            else:stack.extend(bins[u])
        k=len(items)
        assert k>0 and abs(sum(lengths[v] for v in items)-lengths[root])<=k
        out[root]=items
    assert set(leaves)<=visited
    for u in set(lengths)-visited:
        # Only isolated unary filler cycles remain.
        assert len(bins[u])==1 and bins[u][0] not in visited
    return out

def fuzzy_forest_checks():
    rng=Random(111210);tests=shifted=cycles=0
    for _ in range(300):
        m=rng.randrange(1,6)
        # Disjoint distinct source sets and sums, deliberately balanced.
        X=list(range(1,m+1));Y=[(2*m+2)*(i+1) for i in range(m)]
        Z=[x+y for x,y in zip(X,Y)]
        X,Y,Z,P,T,q,D,C,L,k0,V=source_parameters(1,2,X,Y,Z)
        # Use the actual A multiset with q simulated copies. Every
        # nonencoded occurrence has a filler of its length.
        q=rng.randrange(1,4)
        lengths={};bins={};roots=[];leaves=[];fill_by_len=defaultdict(list)
        for i,z in enumerate(Z):
            u=f"r{i}";roots.append(u);lengths[u]=2*(2*C+D+z)+2
            x=f"x{i}";y=f"y{i}";leaves += [x,y]
            lengths[x]=2*(C+X[i])+1;lengths[y]=2*(C+D+Y[i])+1
            bins[u]=[x,y]
        enc=set(lengths[v] for v in leaves)
        for k in range(k0,L):
            f=2*k+1
            for j in range(q-(f in enc)):
                u=f"f{k}_{j}";lengths[u]=f;bins[u]=[u];fill_by_len[f].append(u)
        # Move the pair into an adjacent-length filler and that filler's
        # single tile into the target. These are genuine +/-1 cuts:
        # order root,filler for +1 and filler,root for -1.
        for u in roots:
            if rng.randrange(3)==0:continue
            sign=rng.choice((-1,1))
            v=fill_by_len[lengths[u]+sign][0]
            assert bins[v]==[v]
            bins[u],bins[v]=[v],bins[u]
            shifted+=1
        # Rotate same-length labels of fillers, allowing unary cycles.
        mapping={}
        for vs in fill_by_len.values():
            if len(vs)>1 and rng.randrange(5)==0:
                mapping.update({u:v for u,v in zip(vs,vs[1:]+vs[:1])})
                cycles+=1
        for u,xs in list(bins.items()):
            bins[u]=[mapping.get(v,v) for v in xs]
        out=extract_forest(lengths,bins,roots,leaves)
        for u,items in out.items():
            assert len(items)==2 and sum(lengths[v] for v in items)==lengths[u]
            assert {v[0] for v in items}=={"x","y"}
        tests+=1
    print(f"PASS {tests} fuzzy expansion forests, {shifted} actual +/-1 swaps, {cycles} label-cycle perturbations")

def adjacent_sweep_checks():
    from bisect import bisect_right
    rng=Random(111211);tests=0;steps=0
    for _ in range(4000):
        n=rng.randrange(2,400)
        w=[rng.randrange(1,20) for _ in range(n)]
        a=min(w);M=max(x+y for x,y in zip(w,w[1:]));d=M-a-1
        t=[0]
        for x in w:t.append(t[-1]+x)
        H=1
        while H*H-d*(H-1)<t[-1]:H+=1
        p=0
        for r in range(H):
            c=bisect_right(t,t[p+1]+r)-2
            j=min(n,bisect_right(t,t[c]+r))
            if j==n:p=j;break
            defect=2*r+1-(t[j]-t[p])
            assert defect<=d and (r!=0 or defect<=0)
            steps+=1;p=j
        assert p==n
        tests+=1
    print(f"PASS {tests} adjacent-sum sweeps, {steps} literal nonfinal steps")

def main():
    local_checks()
    construction=tiles=heavies=0
    for a in range(1,8):
        for b in range(a+1,a+7):
            for X,Y in [([1],[2]),([1,2],[5,9]),([2,4,6],[9,15,20])]:
                Z=[x+y for x,y in zip(X,Y)]
                if len(set(X+Y+Z))!=3*len(X):continue
                tt,hh,n=yes_construction(a,b,X,Y,Z)
                construction+=1;tiles+=tt;heavies+=hh
    print(f"PASS {construction} full compressed YES constructions, {tiles} core tiles, {heavies} isolated heavy marks and large-promise checks")
    fuzzy_forest_checks()
    adjacent_sweep_checks()

if __name__=="__main__":
    main()
