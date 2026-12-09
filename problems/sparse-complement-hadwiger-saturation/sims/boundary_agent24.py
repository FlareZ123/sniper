"""Finite diagnostics for sharp threshold and edge sensitivity; proofs are analytic."""
from itertools import combinations
from plane_minor_agent24 import plane, check, pair

def added_flag_witness(I,q,p,l):
    assert q%2==0 and l in I[p]
    m=len(I); other=sorted(I[p]-{l})
    groups={j:[x for x in range(m) if x!=p and j in I[x]] for j in I[p]}
    blocks=[(p,),(m+l,)]+[(m+j,) for j in range(m) if j not in I[p]]
    blocks += [(x,m+j) for x,j in zip(groups[l],other)]
    for j in other: blocks += pair(groups[j])
    J=[set(s) for s in I]; J[p].remove(l)
    check(J,blocks)
    assert len(blocks)==(3*m-q+1)//2

def comps_degree2(n, lo=(1,0)):
    # Components (order, kind): path kind=0, cycle kind=1.
    if n==0:
        yield ()
    for k in range(lo[0],n+1):
        for c in range(2 if k>=3 else 1):
            if (k,c)<lo: continue
            for tail in comps_degree2(n-k,(k,c)):
                yield ((k,c),)+tail

def adjacency(spec):
    N=sum(k for k,c in spec); A=[0]*N; p=0
    for k,c in spec:
        edges=[(p+i,p+i+1) for i in range(k-1)]
        if c: edges.append((p,p+k-1))
        for u,v in edges: A[u]|=1<<v; A[v]|=1<<u
        p+=k
    return A

def independent_sets(A,k):
    n=len(A)
    for xs in combinations(range(n),k):
        S=sum(1<<x for x in xs)
        if all(not A[x]&S for x in xs): yield S

def extremal_model(A,a):
    n=len(A); r=n-a; h=(n+a)//2
    ALL=(1<<n)-1
    def match(R,S,need,pairs):
        if need==0: return True
        if R.bit_count()<2*need: return False
        x=(R&-R).bit_length()-1; Q=R^(1<<x)
        if Q.bit_count()>=2*need and match(Q,S,need,pairs): return True
        for y in range(x+1,n):
            if not (Q>>y)&1 or (A[x]>>y)&1 or A[x]&A[y]&S: continue
            if any(((A[x]&A[y])&P)==P for P in pairs): continue
            P=(1<<x)|(1<<y)
            if match(Q^(1<<y),S,need-1,pairs+[P]): return True
        return False
    # Even r: maximum singletons and pairs. Odd r: also allow one
    # fewer singleton, one unused vertex or one triple, by counting.
    for s in range(max(0,2*h-n),a+1):
        for S in independent_sets(A,s):
            R=ALL^S; need=h-s
            if match(R,S,need,[]): return True
            if R.bit_count()==2*need+1 and need>=1:
                for xs in combinations([i for i in range(n) if R>>i&1],3):
                    if sum(not ((A[x]>>y)&1) for x,y in combinations(xs,2))<2: continue
                    common=A[xs[0]]&A[xs[1]]&A[xs[2]]
                    if common&S: continue
                    P=sum(1<<x for x in xs)
                    if match(R^P,S,need-1,[P]): return True
    return False

def a_spec(spec):
    return sum(k//2 if c else (k+1)//2 for k,c in spec)

def alpha(A):
    n=len(A)
    for a in range(n,-1,-1):
        if next(independent_sets(A,a),None) is not None: return a

def exact_h_small(A,a):
    n=len(A); r=n-a
    # At residual 2 or 4 a failed extremal-model check gives upper-1
    # by the analytic lower witnesses; elsewhere extremality is checked.
    if r in (2,4):
        top=(n+a)//2
        return top if extremal_model(A,a) else top-1
    assert extremal_model(A,a) or r==0
    return (n+a)//2

def is_alpha_critical_spec(spec):
    return all(k==1 or (k==2 and not c) or (c and k%2) for k,c in spec)

def saturation_class(spec):
    r=sum(k for k,c in spec)-a_spec(spec)
    core=[(k,c) for k,c in spec if k!=1]
    if r==0:return True
    if r==1:return core==[(2,0)]
    if r==2:return core in ([(4,0)],[(3,1)])
    if r==3:return core==[(2,0)]*3
    if r==4:return core in ([(2,0),(5,1)],[(2,0),(6,1)])
    if r==5:return is_alpha_critical_spec(spec) and (5,1) not in spec
    return r%2==1 and is_alpha_critical_spec(spec)

def test_saturation():
    count=0; positives=0
    for n in range(1,13):
        for spec in comps_degree2(n):
            if any(k==1 for k,c in spec):continue
            A=adjacency(spec); a=a_spec(spec); h=exact_h_small(A,a)
            sat=True
            for u in range(n):
                for v in range(u+1,n):
                    if (A[u]>>v)&1:
                        B=A.copy(); B[u]^=1<<v; B[v]^=1<<u
                        if exact_h_small(B,alpha(B))<=h: sat=False; break
                if not sat:break
            assert sat==saturation_class(spec),(spec,sat,saturation_class(spec))
            count+=1; positives+=sat
    print('degree-two saturation exhaustive',count,'cores',positives,'positive PASS')

if __name__=='__main__':
    num=0
    for q in (2,4,8,16):
        I=plane(q)
        flags=[(p,l) for p,s in enumerate(I) for l in sorted(s)]
        if q>=8: flags=flags[::max(1,len(flags)//24)]
        for p,l in flags: added_flag_witness(I,q,p,l); num+=1
        print('even plane flag witnesses',q,len(flags),'PASS')
    counts={3:0,4:0,5:0,6:0}
    for n in range(1,13):
        for spec in comps_degree2(n):
            a=a_spec(spec); r=n-a
            if r not in counts: continue
            A=adjacency(spec)
            actual=extremal_model(A,a)
            expected=not (r==4 and any(c and k in (5,6) for k,c in spec))
            assert actual==expected,(spec,r,actual,expected)
            counts[r]+=1
    print('degree-two boundary exhaustive components',counts,'PASS; flag total',num)
    test_saturation()
