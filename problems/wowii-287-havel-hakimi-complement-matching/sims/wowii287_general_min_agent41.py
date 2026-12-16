#!/usr/bin/env python3
"""Exact finite certificate for the order-27 minimum in WOWII 287.
See general-minimum-agent41.md for the graph reductions and DP soundness.
Pure Python, no graph library, solver, floating arithmetic or external data.
"""
from itertools import combinations_with_replacement
from collections import Counter

TYPES = 'WPDXAY'
SUP, U, C = set('WDX'), set('AY'), set('XY')
ALLOWED = {frozenset(z) for z in ('WP','PP','PD','PA','DD','DA','XA','AA','AY','YY')}

def allowed(i, j):
    return frozenset((i,j)) in ALLOWED

def profiles(n, k):
    g = n//2+k+1
    D = 2*n-3*g
    if D < 0:
        return
    for l in range(1,n):
        h = n-l
        if h < g:
            continue
        for s in range(1,min(l,h)+1):
            R = l-s
            if 2*R > D:
                continue
            for p in range(min(s,h-s)+1):
                u = h-s-p
                for a in range(u+1):
                    if u and not a:
                        continue
                    y = u-a
                    for x in range(s-p+1):
                        d = s-p-x
                        delta = D-2*R-a-d
                        if delta < 0 or (a<2 and x) or (not u and x):
                            continue
                        need = g-s-p
                        if need > min(u,(u+x+y)//3,a+4*y//7,x+4*u//7):
                            continue
                        cnt = dict(zip(TYPES,(p,p,d,x,a,y)))
                        upper = dict(zip(TYPES,(R+2,p+d+a,p+d+a+R,a+R+1,
                                                p+D-2*R+1,D-2*R-d+2)))
                        upper = {z:min(v,n-g) for z,v in upper.items()}
                        Dmax = max(upper[z] for z in TYPES if cnt[z])
                        if k==2 and (Dmax<=2 or h>2*Dmax):
                            continue
                        # H-W is connected and has at least two vertices.
                        if h-p>=2 and p-R-u>3*(k-1):
                            continue
                        yield (l,s,R,p,u,a,x,d,need,delta,cnt,upper)

def k2_pair_possible(n, row):
    l,s,R,p,u,a,x,d,need,delta,cnt,upper = row
    h = n-l
    # If exactly one high vertex, its degree is at least h-3.
    if any(cnt[z] and upper[z]>=max(3,h-3) for z in TYPES):
        return True
    for t1,t2 in combinations_with_replacement(TYPES,2):
        if not cnt[t1] or not cnt[t2] or (t1==t2 and cnt[t1]<2):
            continue
        if min(upper[t1],upper[t2])<3 or upper[t1]+upper[t2]<h+1:
            continue
        other = cnt.copy()
        other[t1]-=1
        other[t2]-=1
        for e in range(1+allowed(t1,t2)):
            # Exact matching requirements between W and P.
            req = tuple(1-int(e and {t1,t2}=={'W','P'}) if z in 'WP' else 0
                        for z in (t1,t2))
            c1 = int(e and t1 in U and t2 in C)
            c2 = int(e and t2 in U and t1 in C)
            # Assign possible redundant leaves to the chosen support vertices.
            for e1 in range(R+1 if t1 in SUP else 1):
                for e2 in range(R-e1+1 if t2 in SUP else 1):
                    if (t1=='W' and e1==0) or (t2=='W' and e2==0):
                        continue
                    d1 = e+(1+e1 if t1 in SUP else 0)
                    d2 = e+(1+e2 if t2 in SUP else 0)
                    # State = degree totals, incidence counts, union count,
                    # W-P matching counts. Value = minimum forced high count
                    # among the processed non-top nonleaves.
                    states = {(d1,d2,c1,c2,c1+c2,0,0):0}
                    for z in TYPES:
                        options = []
                        for b1 in range(1+allowed(t1,z)):
                            for b2 in range(1+allowed(t2,z)):
                                m1 = int(b1 and {t1,z}=={'W','P'})
                                m2 = int(b2 and {t2,z}=={'W','P'})
                                if m1+m2>1:
                                    continue
                                high = z=='X'
                                if z=='P':
                                    high |= b1*(t1!='W')+b2*(t2!='W')>=2
                                if z=='D':
                                    high |= (b1+b2>=2 or (b1 and t1=='A') or (b2 and t2=='A'))
                                if z=='A':
                                    high |= b1+b2==2 and t1 in U and t2 in U
                                j1 = int(b1 and t1 in U and z in C)
                                j2 = int(b2 and t2 in U and z in C)
                                options.append((b1,b2,j1,j2,int(j1 or j2),m1,m2,int(high)))
                        for _ in range(other[z]):
                            ns = {}
                            for state,cost in states.items():
                                for op in options:
                                    v = tuple(state[i]+op[i] for i in range(7))
                                    if (v[0]>upper[t1] or v[1]>upper[t2] or
                                        v[2]>delta+2 or v[3]>delta+2 or
                                        (t1 in U and t2 in U and v[4]>delta+4) or
                                        v[5]>req[0] or v[6]>req[1]):
                                        continue
                                    val = cost+op[7]
                                    if val < ns.get(v,999):
                                        ns[v]=val
                            states=ns
                            if not states:
                                break
                        if not states:
                            break
                    for (d1,d2,j1,j2,ju,m1,m2),cost in states.items():
                        if min(d1,d2)>=3 and (m1,m2)==req and d1+d2-(cost+2)>=h-1:
                            return True
    return False

def root_census(u, p, need):
    """All labelled simple u-vertex graphs; root A is vertex 0."""
    E = [(v,w) for v in range(u) for w in range(v+1,u)]
    allmask = (1<<u)-1
    small = [S for S in range(1<<u) if S.bit_count()<need]
    result=Counter()
    # Gray enumeration: exactly one edge changes each step; no isomorphism pruning.
    adj = [0]*u
    prev=0
    for i in range(1<<len(E)):
        mask=i^(i>>1)
        if i:
            v,w=E[(mask^prev).bit_length()-1]
            adj[v]^=1<<w
            adj[w]^=1<<v
        prev=mask
        if any(adj[v].bit_count()<2 for v in range(1,u)):
            continue
        if any((z & ~1).bit_count()>3 for z in adj):
            continue
        seen=1
        while True:
            new=seen
            for v in range(u):
                if seen>>v&1:
                    new |= adj[v]
            if new==seen:
                break
            seen=new
        if seen!=allmask:
            continue
        if any(all(adj[v]&S for v in range(1,u)) for S in small):
            continue
        two=sum(1<<v for v in range(1,u) if adj[v].bit_count()==2)
        err=sum(abs((adj[v]&two).bit_count()-1) for v in range(u) if not two>>v&1)
        m=p+two.bit_count()-err
        assert m>=7, (u,p,need,adj,m)
        result[two.bit_count(),m]+=1
    return result

def k3_discharge(row):
    l,s,R,p,u,a,x,d,need,delta,cnt,upper=row
    y=u-a
    if y and u<3:
        return 'Y degree impossible'
    # The remaining small profiles all have R=0,d=0 and either (a,delta)=(2,0)
    # or (1,1). Equality when delta=0 forces every residual constraint to
    # have two vertices and the pair graph to be a union of K2 and K3.
    assert R==d==0, row
    if a==2 and delta==0:
        if x>=2:
            return 'duplicate support constraints'
        if x==0:
            assert p+y-2>=7, row
            return 'degree-two reserve'
        assert x==1
        if y:
            assert u in (5,8,11), row
            if u!=5:
                # Pair graph edges (i-1,i+1) plus (0,u-1).
                adj=[set() for _ in range(u)]
                for i,j in [(i-1,i+1) for i in range(1,u-1)]+[(0,u-1)]:
                    adj[i].add(j);adj[j].add(i)
                seen=set();sizes=[]
                for i in range(u):
                    if i in seen:continue
                    comp={i};stack=[i]
                    while stack:
                        v=stack.pop()
                        for w in adj[v]-comp:
                            comp.add(w);stack.append(w)
                    seen |= comp
                    sizes.append(len(comp))
                assert any(t not in (2,3) for t in sizes), row
                return 'path parity obstruction'
            assert p+y>=7, row
            return 'degree-two reserve'
        assert u==2 and p-2>=5, row
        return 'nonstar base, two reference steps'
    assert (a,delta,x)==(1,1,0) and (u,p,need) in ((4,7,2),(7,6,4)),row
    return 'root census'

def main():
    total=Counter();root_cases=set()
    for n in range(15,27):
        for k in (2,3):
            if 2*n<3*(n//2+k+1):
                continue
            rows=list(profiles(n,k));counts=Counter()
            for row in rows:
                if k==2:
                    assert not k2_pair_possible(n,row), (n,row)
                    counts['top-pair impossibility']+=1
                else:
                    why=k3_discharge(row);counts[why]+=1
                    if why=='root census':
                        root_cases.add((row[4],row[3],row[8]))
            total.update(counts)
            print('n=',n,'k=',k,'profiles=',len(rows),'discharged=',dict(counts),flush=True)
    for u,p,need in sorted(root_cases):
        print('root census',u,p,need,dict(sorted(root_census(u,p,need).items())),flush=True)
    print('PASS: all',sum(total.values()),'remaining integer profiles discharged',dict(total))

if __name__=='__main__':
    main()
