from itertools import combinations, permutations
from collections import defaultdict
from random import Random
from two_separator_copy_agent26 import graph, subs, forts, good

def force(a, white):
    n=len(a)
    while white:
        for b in range(n):
            if white>>b&1:continue
            hit=a[b]&white
            if hit and not hit&(hit-1):white^=hit;break
        else:return False
    return True

def znum(a):
    full=(1<<len(a))-1
    return min(s.bit_count() for s in range(full+1) if force(a,full^s))

def conn(a):
    x=1
    while True:
        y=x
        for i in range(len(a)):
            if x>>i&1:y|=a[i]
        if y==x:return x==(1<<len(a))-1
        x=y

def profile(a,k,ports):
    h=len(a);full=(1<<h)-1;vsize=3**k;fc=4*vsize;qc=2*vsize
    # Per boundary vertex, a bitmask of its neighbors in the component.
    port=[(ports>>(b*h))&full for b in range(k)]
    Umax=1<<k
    uc=[[sum((U>>b&1)*(port[b]>>v&1) for b in range(k)) for v in range(h)] for U in range(Umax)]
    cvec=[sum(min(2,(port[b]&W).bit_count())*3**b for b in range(k)) for W in range(full+1)]
    ok=[[all(uc[U][v]+(a[v]&W).bit_count()!=1 for v in range(h) if not W>>v&1) for W in range(full+1)] for U in range(Umax)]
    rs=set();qs={};z=znum(a)
    for S in range(full+1):
        R=Q=0
        for W in subs(S):
            x=cvec[W]+vsize*bool(W)
            for U in range(Umax):
                if ok[U][W]:
                    R|=1<<(U*fc+x+2*vsize*(W!=S))
                    Q|=1<<(U*qc+x)
        rs.add(R);d=h-S.bit_count()-z
        if Q not in qs or d<qs[Q]:qs[Q]=d
    return frozenset(rs),frozenset((q,c) for q,c in qs.items() if -k<=c<=2*k),z

def edge_list(a):return tuple((u,v) for u,v in combinations(range(len(a)),2) if a[u]>>v&1)
def canonical(a,k,p):
    h=len(a);best=None
    for order in permutations(range(h)):
        e=sum((a[order[u]]>>order[v]&1)<<i for i,(u,v) in enumerate(combinations(range(h),2)))
        pp=sum((p>>(b*h+order[v])&1)<<(b*h+v) for b in range(k) for v in range(h))
        x=(e,pp)
        if best is None or x<best:best=x
    return h,best

def main():
    groups={};fortgroups={};cnt=0;pairs=[];fgpairs=[];seen=set();rng=Random(261390)
    for k,H in [(1,5),(2,4)]:
        for h in range(1,H+1):
            es=list(combinations(range(h),2))
            for mask in range(1<<len(es)):
                a=graph(h,[e for i,e in enumerate(es) if mask>>i&1])
                if not conn(a):continue
                for p in range(1,1<<(k*h)):
                    ca=canonical(a,k,p)
                    if (k,ca) in seen:continue
                    seen.add((k,ca));F,Q,z=profile(a,k,p);cnt+=1
                    typ=(h,edge_list(a),p,z)
                    key=(k,F,Q);fk=(k,F)
                    if key in groups and groups[key][0]!=h:pairs.append((k,groups[key],typ))
                    if fk in fortgroups and fortgroups[fk][0]!=h:fgpairs.append((k,fortgroups[fk],typ))
                    groups.setdefault(key,typ);fortgroups.setdefault(fk,typ)
        print('k',k,'combined classes',sum(key[0]==k for key in groups),'fort classes',sum(key[0]==k for key in fortgroups))
    print('types',cnt,'different-order combined-equivalent pairs',len(pairs),'fort-equivalent pairs',len(fgpairs))
    # Choose compact deterministic examples, plus random examples from classes.
    chosen=[]
    for k in (1,2):
        ps=[x for x in pairs if x[0]==k];ps.sort(key=lambda x:(x[1][0]+x[2][0],x));chosen.extend(ps[:min(8,len(ps))]);chosen.extend(rng.sample(ps,min(12,len(ps))))
    chosen=list(dict.fromkeys(chosen))
    print('selected',len(chosen))
    with open('/tmp/profile_cases.txt','w') as f:
        for k,t1,t2 in chosen:
            h1,e1,p1,z1=t1;h2,e2,p2,z2=t2
            f.write(' '.join(map(str,[k,h1,h2,p1,p2,z1,z2,len(e1),*sum(([u,v] for u,v in e1),[]),len(e2),*sum(([u,v] for u,v in e2),[])]))+'\n')
            print('PAIR',k,t1,t2)
if __name__=='__main__':main()
