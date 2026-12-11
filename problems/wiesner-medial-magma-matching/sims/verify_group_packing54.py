#!/usr/bin/env python3
"""Independent exact replay for grouped six-image histogram packing certificates.
No numerical optimization or third-party modules. Feed canonical profiles from
partial_profile54.cpp --profiles on stdin (one h and five row strings per line).
"""
import argparse, base64, collections, functools, itertools as it, json, pathlib, sys, zlib
from verify_partial_packing54 import compositions, encode, perm, group, orbit, overlap, complement_codes, verify
Z = [tuple(i for i in range(6) if j & (1<<i)) for j in range(1,63)]
ZERO=(0,)*6

def demand(h,c,j):
    if j<372:
        i,k=divmod(j,6);k+=1;U=Z[i]
        return sum(sorted([sum(h[z] for z in U)]+[c[z] for z in U],reverse=True)[:k])
    assert 372<=j<434
    U=Z[j-372]
    return max(0,13-sum(13-c[z] for z in U))

def feature(H,j):
    if j<372:
        i,k=divmod(j,6);return min(k+1,sum(H[z] for z in Z[i]))
    assert 372<=j<434
    return int(all(H[z]>0 for z in Z[j-372]))

def paircost(q):return q*(q-1)//2
def capacity(h,c,w):
    cap=13
    for k in range(2,14):
        B=paircost(k)
        L=[paircost(max(0,h[z]-13+k))+paircost(max(0,c[z]-13+k)) for z in range(6)]
        if sum(max(w[z]*B,L[z]) for z in range(6))>9*B:cap=min(cap,k-1)
    return cap

def score_anchors(records,G,capfun):
    scores=collections.defaultdict(int);seen=set();cost=0
    for w,weight in records:
        w=tuple(w);s=sum(w)
        assert len(w)==6 and all(0<=x<=10 for x in w) and 1<=s<=10 and weight>0
        O=orbit(w,G);assert w==min(O) and not seen.intersection(O);seen.update(O)
        for a in O:
            cap=capfun(a);assert 1<=cap<=13;cost+=weight*cap
            e=encode(a)
            for t in complement_codes(19-s):scores[e+t]+=weight
    return scores,cost

def group_replay(d):
    h,c=tuple(d['h']),tuple(d['c']);L=d['scale'];kind=d['kind']
    assert sorted(h) in ([0,1,3,3,3,3],[0,2,2,3,3,3]) and list(h[1:])==sorted(h[1:])
    assert len(c)==6 and all(x==0 or 4<=x<=13 for x in c) and L>0
    if kind=='plain':
        n,cost,margin,_=verify(h,ZERO,c,13,L,[(tuple(w),a) for w,a in d['weights']]);assert cost==d['cost'];return n,margin
    assert kind in ('moment','capacity')
    G=group(h,ZERO,c)
    if kind=='moment':
        assert all(sum(w)==10 for w,a in d['weights']);capfun=lambda w:1
    else:capfun=lambda w:capacity(h,c,w)
    scores,cost=score_anchors(d['weights'],G,capfun)
    assert cost==d['cost'] and cost<13*L
    beta=d.get('beta',[]);assert len({j for j,a in beta})==len(beta) and all(0<=j<434 and a>0 for j,a in beta)
    ds=[(j,a,demand(h,c,j)) for j,a in beta]
    b=(h[0]+6,)+h[1:];sur=[]
    for z in range(6):
        if c[z]:
            v=[6,0,0,0,0,0];v[z]+=c[z];sur.append(v)
    n=0
    for H in compositions(19,6):
        if not 1<=overlap(H,b)<=9 or any(overlap(H,v)>9 for v in sur) or not any(H[z] and h[z] for z in range(6)):continue
        sc=scores[encode(H)]
        for j,a,dd in ds:
            sc+=a*(len(G)*dd-13*sum(feature(perm(H,g),j) for g in G))
        assert sc>=L,(h,c,H,sc,L);n+=1
    assert n==d['rows']
    return n,13*L-cost

def bits(pred):
    a=bytearray((42504+7)//8)
    for i,v in enumerate(pred):
        if v:a[i//8]|=1<<(i%8)
    return int.from_bytes(a,'little')

class Domain:
    def __init__(self):
        self.H=compositions(19,6);assert len(self.H)==42504
        self.ones=(1<<len(self.H))-1
        self.B={};self.S={};self.U={};self.C={}
    def bm(self,g):
        if g not in self.B:
            G=(g[0]+6,)+g[1:];self.B[g]=bits(1<=overlap(H,G)<=9 for H in self.H)
        return self.B[g]
    def hm(self,U,k):
        key=U,k
        if key not in self.U:
            z=[i for i in range(6) if U&(1<<i)];self.U[key]=bits(sum(H[i] for i in z)>=k for H in self.H)
        return self.U[key]
    def cm(self,z,k):
        if (z,k) not in self.C:self.C[z,k]=bits(H[z]<=k for H in self.H)
        return self.C[z,k]
    def sm(self,s):
        if s not in self.S:
            mask=self.ones;unions={0}
            for a in s:unions|={a|b for b in unions}
            for u in unions-{0,63}:
                k=sum(a&u==a for a in s)
                if k:mask&=self.hm(u,k)
            for z in range(6):mask&=self.cm(z,13+sum(bool(a&(1<<z)) for a in s))
            self.S[s]=mask
        return self.S[s]
    def domain(self,h,p):
        m=self.ones;ss=[]
        for g in [h,*p]:m&=self.bm(g);ss.append(sum(1<<z for z in range(6) if g[z]))
        return m&self.sm(tuple(sorted(ss)))

def union_replay(d):
    L=d['scale'];assert L>0 and all(sum(w)==10 for w,a in d['weights'])
    scores,cost=score_anchors(d['weights'],[tuple(range(6))],lambda w:1)
    assert cost==d['cost'] and cost<13*L
    return bits(scores[encode(H)]>=L for H in compositions(19,6)),13*L-cost

def parse_records(path):
    raw=zlib.decompress(base64.b64decode(path.read_text().strip(),validate=True)).decode('ascii')
    for line in raw.splitlines():
        # kind h c-or-dash L cost rows weights beta
        kind,h,c,L,cost,rows,w,beta=line.split()
        d={'kind':kind,'h':tuple(map(int,h)),'scale':int(L),'cost':int(cost),'rows':int(rows),
           'weights':[(tuple(int(x,16) for x in a),int(b)) for a,b in (x.split(':') for x in w.split(','))] if w!='-' else [],
           'beta':[(int(a),int(b)) for a,b in (x.split(':') for x in beta.split(','))] if beta!='-' else []}
        if c!='-':d['c']=tuple(int(x,16) for x in c)
        yield d

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('cert',type=pathlib.Path);ap.add_argument('--all',action='store_true');args=ap.parse_args()
    G=collections.defaultdict(list);U=collections.defaultdict(list);n=0;rows=0;margins=[]
    for d in parse_records(args.cert):
        h=tuple(d['h']);kind=d['kind'];n+=1
        if kind=='union':
            g,margin=union_replay(d);U[h].append(g)
        else:
            nr,margin=group_replay(d);G[h].append(tuple(d['c']));rows+=nr
        margins.append(margin)
        print('CERT',kind,''.join(map(str,h)),d.get('c'),margin,flush=True)
    print('CERT REPLAY PASS',n,'group histograms',rows,'minimum margin',min(margins),flush=True)
    domain=Domain();cnt=collections.defaultdict(lambda:[0,0,0,0,0]);cache={}
    for line in sys.stdin:
        words=line.split();assert len(words)==6
        h=tuple(map(int,words[0]));p=[tuple(map(lambda s:int(s,16),w)) for w in words[1:]]
        if not args.all and h not in G and h not in U:continue
        assert sum(h)==13 and all(sum(g)==13 and overlap(g,h)<=3 for g in p)
        a=cnt[h];a[0]+=1
        f=tuple(max(g[z] for g in p) for z in range(6));f=tuple(x if x>=4 else 0 for x in f)
        if f.count(13)>=2:a[1]+=1;continue
        key=(h,tuple(min(x,10) for x in f))
        if key not in cache:
            cache[key]=any(all(x<=y for x,y in zip(perm(c,g),f)) for c in G[h] for g in group(h,ZERO,ZERO))
        if cache[key]:a[2]+=1;continue
        if U[h]:
            m=domain.domain(h,p)
            if any(m&g==m for g in U[h]):a[3]+=1;continue
        a[4]+=1
    for h,v in sorted(cnt.items()):print('COVERAGE',''.join(map(str,h)),*v,flush=True)
if __name__=='__main__':main()
