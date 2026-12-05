"""Independent exact robber certificate checker; no search or fixed-point algorithm.

A certificate gives one nonempty bitmask K[p] for each unordered two-cop
placement p=(a,b), lexicographic combinations-with-replacement. Every listed
robber vertex must be safe, and after every legal cop move q it must have
a legal response in K[q]. Together with a three-clique cover this proves c=3.
"""
from itertools import combinations_with_replacement
from pathlib import Path
import hashlib,json,sys

def require(ok,message):
    if not ok: raise ValueError(message)

def bits(mask):
    while mask:
        bit=mask&-mask
        yield bit.bit_length()-1
        mask-=bit

def verify(path):
    raw=Path(path).read_bytes();d=json.loads(raw);n=d['order'];A=d['adjacency_closed'];P=d['clique_parts'];K=d['losing_robber_masks']
    require(len(A)==n==len(P),'graph size');full=(1<<n)-1
    require(set(P)=={0,1,2},'exactly three nonempty cliques')
    for v in range(n):
        require(isinstance(A[v],int) and A[v]>=0 and A[v]&~full==0,'bad adjacency mask')
        require(A[v]>>v&1,'closed neighborhood lacks self')
        for w in range(n):
            require(bool(A[v]>>w&1)==bool(A[w]>>v&1),'asymmetry')
            if P[v]==P[w]:require(A[v]>>w&1,'clique cover defect')
    visited=1
    while True:
        nxt=visited
        for v in bits(visited):nxt|=A[v]
        if nxt==visited:break
        visited=nxt
    require(visited==full,'disconnected')
    pairs=list(combinations_with_replacement(range(n),2));index={p:i for i,p in enumerate(pairs)}
    require(len(K)==len(pairs),'kernel size')
    reach=[]
    for p,(a,b) in enumerate(pairs):
        require(isinstance(K[p],int) and 0<K[p]<=full,'empty or invalid initial kernel')
        require(K[p]&(A[a]|A[b])==0,'unsafe listed robber state')
        r=0
        for v in bits(K[p]):r|=A[v]
        reach.append(r)
    transitions=0
    for p,(a,b) in enumerate(pairs):
        qs={index[tuple(sorted((x,y)))] for x in bits(A[a]) for y in bits(A[b])}
        for q in qs:
            require(K[p]&~reach[q]==0,'robber response closure fails')
        transitions+=len(qs)
    return {'verdict':'PASS','order':n,'clique_sizes':[P.count(i) for i in range(3)],
            'cop_placements':len(pairs),'certified_losing_cop_turn_states':sum(v.bit_count() for v in K),
            'placement_transitions_checked':transitions,'sha256':hashlib.sha256(raw).hexdigest()}

if __name__=='__main__':print(json.dumps(verify(sys.argv[1]),sort_keys=True))
