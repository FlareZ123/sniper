#!/usr/bin/env python3
"""Finite checks for socket-class, parity-coloring and simple-cell repair lemmas.

Uses the standard library and the adjacent Agent 13 state generator. All
assertions are integer or exact Fraction tests; no asymptotic estimates are
inferred from the census. Run from this directory.
"""
from collections import Counter, defaultdict
from fractions import Fraction
from itertools import permutations, product, combinations
from math import comb, factorial, prod
import random
from exponential_split_repair_agent13 import State, pair, random_state


def cycles(p):
    seen=set(); result=[]
    for i in range(len(p)):
        if i in seen: continue
        c=[]; j=i
        while j not in seen:
            seen.add(j); c.append(j); j=p[j]
        assert j==i
        result.append(c)
    return result


def type_profile(m,n,u):
    ns=(m-u,u,u,n-u)
    if (m-u)%2==0:
        rs=((m-u)//2,u//2,u-u//2,(n-u)//2)
    elif u:
        rs=((m-u-1)//2,(u+1)//2,(u+2)//2,(n-u-1)//2)
    else: return None
    assert all(0<=r<=a for r,a in zip(rs,ns))
    assert 2*rs[0]+rs[1]+rs[2]==m and 2*rs[3]+rs[1]+rs[2]==n
    count=prod(comb(a,r) for a,r in zip(ns,rs))
    assert 2*count*prod(a+1 for a in ns)>=2**(m+n)
    assert abs(2*(rs[0]+rs[1])-m)<=2
    assert abs(2*(rs[3]+rs[2])-n)<=2
    return rs,count


def two_side_checks():
    profiles=perms=0
    for m in range(6):
        for n in range(6):
            if (m+n)%2 or m+n>8: continue
            for u in range(min(m,n)+1):
                prof=type_profile(m,n,u)
                # Ordered labels: AA, AB (out A), BA, BB (out B).
                s=[0]*m+[1]*n
                t=[0]*(m-u)+[1]*u+[0]*u+[1]*(n-u)
                targets=[[i for i,x in enumerate(t) if x==v] for v in (0,1)]
                P=factorial(m)*factorial(n)
                even=col_pairs=moment=0
                for pa,pb in product(permutations(targets[0]),permutations(targets[1])):
                    cs=cycles(pa+pb); k=len(cs); moment+=4**k;perms+=1
                    if all(len(c)%2==0 for c in cs):
                        even+=1;col_pairs+=2**k
                assert moment<=P*comb(m+3,3)*comb(n+3,3)
                explicit_col_pairs=0
                for c in product((0,1),repeat=m+n):
                    if all(sum(c[i] for i,x in enumerate(s) if x==v)==sum(1-c[i] for i,x in enumerate(t) if x==v) for v in (0,1)):
                        ra=sum(c[:m]); rb=sum(c[m:]);
                        explicit_col_pairs+=factorial(ra)*factorial(m-ra)*factorial(rb)*factorial(n-rb)
                assert explicit_col_pairs==col_pairs
                if prof is None: assert even==0
                else:
                    rs,num=prof; ra=rs[0]+rs[1]; rb=rs[2]+rs[3]
                    selected=num*factorial(ra)*factorial(m-ra)*factorial(rb)*factorial(n-rb)
                    assert 2*(m+n+1)**4*selected>=P
                    assert even*moment>=selected**2 and even>0
                profiles+=1
    return profiles,perms


def signed_checks():
    profiles=perms=0
    for m in range(9):
        for k in range(0,m+1,2):
            eps=[1]*k+[0]*(m-k);P=factorial(m)
            even=col_pairs=moment=0
            for p in permutations(range(m)):
                cs=cycles(p);c=len(cs);moment+=4**c;perms+=1
                if all(sum(eps[i] for i in x)%2==0 for x in cs):
                    even+=1;col_pairs+=2**c
            # Deleting epsilon=0 labels leaves a uniform permutation on k labels.
            assert even*2**k==P*comb(k,k//2)
            assert moment<=P*comb(m+3,3)
            explicit=0
            for c in product((0,1),repeat=m):
                if sum(c[:k])==k//2:
                    r=sum(c);explicit+=factorial(r)*factorial(m-r)
            assert explicit==col_pairs
            r=k//2+(m-k)//2
            selected=comb(k,k//2)*comb(m-k,(m-k)//2)*factorial(r)*factorial(m-r)
            assert selected*(m+1)**2>=P and even*moment>=selected**2
            profiles+=1
    return profiles,perms


def socket_extract(st):
    marks=sorted(e for e in st.s if st.mark(e)); ind={e:i for i,e in enumerate(marks)}
    paths=[]; pi=[]; used=set()
    for e in marks:
        f=st.s[e];path=[]
        while f not in ind:
            assert not st.mark(f) and f not in used
            used.add(f);path.append(f);f=st.s[f]
        paths.append(path);pi.append(ind[f])
    rest={e:st.s[e] for e in st.s if e not in ind and e not in used}
    assert all(e in rest for e in rest.values())
    doubles={e for e in st.defects() if e not in st.single_pairs()}
    crossrec={e for e in st.r if not st.mark(e)}
    return marks,paths,pi,rest,doubles,crossrec


def socket_reconstruct(st,data,sigma):
    marks,paths,pi,rest,doubles,crossrec=data
    pairs=[(marks[i][0],marks[j][1]) for i,j in enumerate(sigma)]
    if any(a==b or pair(a,b) in doubles for a,b in pairs):return None
    if len(set(map(lambda e:pair(*e),pairs)))<len(pairs):return None
    assert all(st.A[a]==st.A[b] for a,b in pairs)
    d=dict(rest)
    for i,j in enumerate(sigma):
        path=[pairs[i]]+paths[j]+[pairs[pi[j]]]
        d.update(zip(path,path[1:]))
    r=set(crossrec); marked={pair(*e) for e in pairs}
    for a,b in combinations(range(len(st.A)),2):
        if not st.mark((a,b)) or (a,b) in marked:continue
        if int((a,b) in doubles)!=st.A[a]:r.add((a,b))
    out=State(d,r,st.A);out.validate()
    assert out.signature()==st.signature()
    rho=[pi[j] for j in sigma]
    assert out.odd()==sum(len(c)%2 for c in cycles(rho))
    return out,rho


def socket_checks(rng,trials):
    states=matchings=compressions=0
    for z in range(trials):
        st=random_state(rng,z)
        if st is None:continue
        data=socket_extract(st);marks,paths,pi,*_=data;m=len(marks)
        out,rho=socket_reconstruct(st,data,list(range(m)))
        assert out.s==st.s and out.r==st.r
        states+=1
        sides=[[i for i,e in enumerate(marks) if st.A[e[0]]==s] for s in (0,1)]
        for _ in range(8):
            sig=list(range(m))
            for I in sides:
                J=I.copy();rng.shuffle(J)
                for i,j in zip(I,J):sig[i]=j
            r=socket_reconstruct(st,data,sig)
            if r is None:continue
            out,rho=r;matchings+=1
            for big in sides:
                big=set(big); small=set(range(m))-big
                # Frozen small-only cycle parity and compression of small paths.
                old=cycles(rho)
                frozen=[c for c in old if not set(c)&big]
                if any(len(c)%2 for c in frozen):continue
                if not big:continue
                I=sorted(big);idx={j:i for i,j in enumerate(I)}
                p=[];eps=[None]*len(I)
                for i in I:
                    j=rho[i];h=0
                    while j in small:j=rho[j];h+=1
                    p.append(idx[j]);eps[idx[j]]=(1+h)%2
                assert None not in eps and sum(eps)%2==0
                assert sum(sum(eps[i] for i in c)%2 for c in cycles(p))==out.odd()
                compressions+=1
    return states,matchings,compressions


def classify(tv,hv,sig,doubles):
    edges=[pair(tv[i],hv[j]) for i,j in enumerate(sig)]
    mult=Counter(edges)
    bad={i for i,(a,b) in enumerate(edges) if a==b or (a,b) in doubles or mult[a,b]>1}
    adj=defaultdict(set)
    for a,b in edges+list(doubles):adj[a].add(b);adj[b].add(a)
    for v in set(tv)|set(hv):adj[v].add(v)
    return bad,adj


def legality_checks(rng,trials):
    repairs=states=0;bad_types=Counter()
    for t in range(trials):
        q=rng.randrange(2,7);delta=q+1;m=rng.randrange(100,300);n=max(2*m//q+10,m//2)
        pool=[i for i in range(n) for _ in range(q)];rng.shuffle(pool)
        tv=pool[:m];hv=pool[m:2*m];remaining=Counter(pool[2*m:]);doubles=set()
        for _ in range(m):
            a,b=rng.sample(range(n),2)
            if remaining[a]>=2 and remaining[b]>=2 and pair(a,b) not in doubles:
                doubles.add(pair(a,b));remaining[a]-=2;remaining[b]-=2
        tail=list(range(m));head=list(range(m));rng.shuffle(tail);rng.shuffle(head)
        cells=[tail[:m//2],tail[m//2:]]; sig=[None]*m; cidx={}
        for c,C in enumerate(cells):
            J=head[:m//2] if c==0 else head[m//2:]
            for i,j in zip(C,J):sig[i]=j;cidx[i]=c
        bad,adj=classify(tv,hv,sig,doubles);states+=1
        while bad:
            i=min(bad);a,b=tv[i],hv[sig[i]];C=cells[cidx[i]];l=len(C)
            eligible=[j for j in C if j not in bad and hv[sig[j]] not in adj[a] and tv[j] not in adj[b]]
            assert len(eligible)>=l-len(bad)-2*delta**2
            if not eligible:break # small test cells, not the theorem's size regime
            j=rng.choice(eligible);c,d=tv[j],hv[sig[j]]
            if a==b:bad_types['loop']+=1
            elif pair(a,b) in doubles:bad_types['double']+=1
            else:bad_types['repeated']+=1
            sig[i],sig[j]=sig[j],sig[i]
            b2,A2=classify(tv,hv,sig,doubles)
            assert b2<bad and i not in b2 and j not in b2
            assert b in A2[a] # output-only inverse neighbor certificate
            assert sum(hv[sig[k]] in A2[a] for k in C)<=delta**2
            bad,adj=b2,A2;repairs+=1
        assert not bad # all tested random cases should have enough actual room
    return states,repairs,dict(bad_types)


def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--trials',type=int,default=800);p.add_argument('--seed',type=int,default=1320261204);args=p.parse_args()
    rng=random.Random(args.seed)
    print('two-side profiles, permutations:',two_side_checks(),flush=True)
    print('signed profiles, permutations:',signed_checks(),flush=True)
    print('socket states, legal rematchings, frozen compressions:',socket_checks(rng,args.trials),flush=True)
    print('simple-cell states, repairs, selected bad types:',legality_checks(rng,args.trials),flush=True)
    print('PASS',args.seed)

if __name__=='__main__':main()
