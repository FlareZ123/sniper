"""Independent exact replay of the four-target ternary-chain theorem.

No numerical optimizer, potential generator or transition-pruning code is used.
Enumerates every ten-site word, constructs the literal occupied bipartite graph,
and checks the complete local inequality. All calculations are integers.
"""
import argparse
import hashlib
import itertools
import json
from pathlib import Path

def load_potential(path):
    raw=Path(path).read_bytes();d=json.loads(raw)
    assert d['offsets']==[0,1,3,9]
    assert d['width']==9 and d['surplus_coefficient']==9
    assert d['representation_offset']==1
    nodes=d['nodes'];assert d['root']==len(nodes)-1
    for j,row in enumerate(nodes):
        assert len(row)==5 and 0<=row[0]<9
        assert all(-10<=c<j for c in row[1:])
    def p(w):
        at=d['root']
        while at>=0:
            i,*children=nodes[at];at=children[w[i]]
        return -at-1
    return p,hashlib.sha256(raw).hexdigest(),len(nodes)

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--certificate',default=str(Path(__file__).with_name('ternary_chain_potential113.json')));args=ap.parse_args()
    p,sha,nodes=load_potential(args.certificate)
    edges=[(i,j) for i in range(10) for j in range(10) if i-j in (0,1,3,9)]
    valid=0;least=10**9;greatest=-10**9
    for w in itertools.product(range(4),repeat=10):
        dl=[0]*10;dr=[0]*10;ok=True
        for i,j in edges:
            if (w[i]&1) and (w[j]>>1):
                dl[i]+=1;dr[j]+=1
                if dl[i]>1 or dr[j]>1:ok=False;break
        if not ok:continue
        valid+=1
        reward=9*((w[9]&1)+(w[9]>>1)-1)-(w[9]&1)*(w[8]>>1)
        slack=p(w[1:])-p(w[:9])-reward
        assert slack>=0,(w,slack)
        least=min(least,slack);greatest=max(greatest,slack)
    A={0,2,5,6,8,11,14,15,17,18,20,23,24,26}
    D={0,1,3,4,7,9,10,12,13,16,19,21,22,25}
    S=[0,1,3,9];N=27
    E=[(a,b,(a-b)%N) for a in A for b in D if (a-b)%N in S]
    assert all(sum(x==a for x,b,s in E)<=1 for a in A)
    assert all(sum(y==b for a,y,s in E)<=1 for b in D)
    counts=[sum(s==t for a,b,s in E) for t in S]
    assert len(A)==len(D)==14 and counts==[1,9,3,1]
    assert valid==83866
    print(json.dumps({'status':'PASS','all_words':4**10,'legal_words':valid,'decision_nodes':nodes,'certificate_sha256':sha,'min_slack':least,'max_slack':greatest,'sharp_witness':{'N':N,'A':sorted(A),'D':sorted(D),'targets':S,'surplus':1,'representation_counts':counts}},indent=2))

if __name__=='__main__':main()
