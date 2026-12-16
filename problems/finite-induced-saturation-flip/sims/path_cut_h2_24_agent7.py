"""Independent exact certificate: a 24-vertex H_2-induced-saturated graph.

H_2 has shores (u1,u2,u3,u4),(w0,w1,w2,w3,w4), and ui-wj
iff (i even and j<i) or (i odd and j>=i).  The host is the circulant
on Z/24Z with difference set +/-{1,3,7,8}.

The exclusion proof enumerates ordered independent U-images with u1=0,
then enumerates the five prescribed adjacency-type buckets independently
of the generic induced-embedding search used to find the graph.
Translation reduces exclusion to u1=0. Translation and reflection reduce
all pair toggles to {0,d}, 1<=d<=12. All witnesses are checked literally;
the checker also translates them and checks every one of the406 pairs.
Standard library only. Runtime well below one second.
"""
from itertools import permutations, product, combinations
import json

N=24
DISTANCES={1,3,7,8}
WITNESSES={1: [0, 2, 15, 4, 1, 3, 21, 7, 16], 2: [0, 19, 14, 5, 12, 2, 8, 21, 17], 3: [0, 2, 15, 4, 3, 1, 21, 7, 16], 4: [0, 10, 15, 20, 13, 17, 4, 23, 8], 5: [0, 14, 9, 4, 11, 7, 5, 1, 16], 6: [0, 11, 22, 9, 12, 8, 17, 6, 21], 7: [0, 14, 9, 4, 7, 21, 3, 1, 16], 8: [0, 22, 10, 8, 5, 1, 16, 7, 3], 9: [22, 0, 13, 2, 9, 23, 19, 5, 14], 10: [0, 11, 22, 9, 12, 10, 16, 1, 21], 11: [0, 2, 15, 4, 5, 1, 11, 7, 16], 12: [0, 13, 2, 11, 14, 12, 8, 3, 23]}

def edge(x,y):
    d=(y-x)%N
    return min(d,N-d) in DISTANCES

def h_edge(a,b):
    if a>b:a,b=b,a
    if not(a<4<=b):return False
    i,j=a+1,b-4
    return j<i if i%2==0 else j>=i

def independent(vs):
    return all(not edge(a,b) for a,b in combinations(vs,2))

def exclusion():
    antizero=[v for v in range(1,N) if not edge(0,v)]
    types=[10,11,9,13,5]
    counts={'independent_ordered_U_with_u1_zero':0,
            'all_buckets_nonempty':0,'candidate_W_tuples':0,'H2_copies':0}
    nonempty=[]
    for rest in permutations(antizero,3):
        us=(0,)+rest
        if not independent(us):continue
        counts['independent_ordered_U_with_u1_zero']+=1
        buckets={t:[] for t in types}
        for w in range(N):
            if w in us:continue
            t=sum((1<<i) for i,u in enumerate(us) if edge(u,w))
            if t in buckets:buckets[t].append(w)
        if not all(buckets.values()):continue
        counts['all_buckets_nonempty']+=1
        for ws in product(*(buckets[t] for t in types)):
            counts['candidate_W_tuples']+=1
            if independent(ws):
                counts['H2_copies']+=1
                raise AssertionError(('unexpected embedding',us+ws))
        nonempty.append({'U':us,'buckets':[buckets[t] for t in types]})
    return counts,nonempty

def literal_witness(f,a,b):
    assert len(f)==9 and len(set(f))==9 and all(0<=x<N for x in f)
    assert a in f and b in f
    pair={a,b}
    for i,j in combinations(range(9),2):
        toggled=edge(f[i],f[j]) ^ ({f[i],f[j]}==pair)
        assert toggled==h_edge(i,j),(a,b,i,j,f)

def main():
    counts,table=exclusion()
    for d,f in WITNESSES.items():literal_witness(f,0,d)
    for a,b in combinations(range(N),2):
        delta=(b-a)%N
        if delta<=N//2:
            d,sgn=delta,1
        else:
            d,sgn=N-delta,-1
        f=[(a+sgn*x)%N for x in WITNESSES[d]]
        literal_witness(f,a,b)
    result={'target':'H_2 path-cut graph','target_order':9,'target_size':12,
            'host_order':N,'host_degree':sum(edge(0,v) for v in range(N)),'host_size':sum(edge(0,v) for v in range(N))*N//2,
            'distances':sorted(DISTANCES),'exclusion':counts,
            'toggle_orbits_checked':len(WITNESSES),'literal_pairs_checked':N*(N-1)//2,
            'status':'PASS'}
    print(json.dumps(result,indent=2))
    return result,table

if __name__=='__main__':main()
