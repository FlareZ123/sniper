#!/usr/bin/env python3
"""Independent exact proof replay for all cyclic orders of {0,1,3,9}.

No shortest-path algorithm, reduced-cost potential, or generator is imported.
The checker enumerates every local occupancy pattern, counts both literal
degrees, and checks all 2,264,382 triangle inequalities using integers. It then
checks a positive-surplus witness in every residue class by direct cyclic
edge enumeration. The written proof explains the universal clean-gap bridge.
"""
import argparse,base64,hashlib,json,struct,time,zlib
from pathlib import Path

S=(0,1,3,9)
PAIR={n:[(a,d) for a in range(n) for d in range(n) if a-d in S] for n in (9,10)}

def legal(w):
    n=len(w);dl=[0]*n;dr=[0]*n
    for a,d in PAIR[n]:
        if w[a]&1 and w[d]&2:
            dl[a]+=1;dr[d]+=1
            if dl[a]>1 or dr[d]>1:return False
    return True

def encode(w):return sum(c<<(2*i) for i,c in enumerate(w))
def decode(u,n=9):return tuple((u>>(2*i))&3 for i in range(n))

def cyclic_check(word):
    n=len(word);A={i for i,c in enumerate(word) if c&1};D={i for i,c in enumerate(word) if c&2}
    edges=[(a,d,(a-d)%n) for a in A for d in D if (a-d)%n in S]
    assert all(sum(x==a for x,d,s in edges)<=1 for a in A)
    assert all(sum(y==d for a,y,s in edges)<=1 for d in D)
    return {'n':n,'delta':len(A)+len(D)-n,'A':sorted(A),'D':sorted(D),
            'representation_counts':[sum(s==t for a,d,s in edges) for t in S]}

def verify(path):
    tick=time.monotonic();raw=path.read_bytes();obj=json.loads(raw)
    assert obj['version']==1 and obj['offsets']==list(S) and obj['width']==9 and obj['phase_mod']==27
    root=tuple(obj['root_word']);B=encode(root);assert B==obj['root_encoding']
    packed=zlib.decompress(base64.b85decode(obj['potential_b85']))
    assert len(packed)==2*obj['state_count']*27
    values=struct.unpack('<'+'H'*(len(packed)//2),packed)
    states=[];words=[]
    for u in range(4**9):
        w=decode(u)
        if legal(w):states.append(u);words.append(w)
    assert len(states)==obj['state_count']==30933
    index={u:i for i,u in enumerate(states)}
    phi={u:values[i*27:(i+1)*27] for i,u in enumerate(states)}
    assert phi[B][0]==0 and list(phi[B])==obj['penalties']
    edges=checks=0
    for u,w in zip(states,words):
        for c in range(4):
            if not legal(w+(c,)):continue
            v=encode(w[1:]+(c,));assert v in index
            edge_cost=1-27*((c&1)+(c>>1)-1)
            p=phi[u];q=phi[v]
            for r in range(27):
                assert q[(r+1)%27]<=p[r]+edge_cost,(w,c,r)
                checks+=1
            edges+=1
    assert edges==obj['edge_count']==83866
    # Canonical zero-penalty loop through the common clean-gap end state.
    def canonical(x):
        if x==0:return 3
        while x%3==0:x//=3
        return 2 if x%3==1 else 1
    zero=tuple(canonical(x) for x in range(1,27))+(3,)
    assert zero[-9:]==root and cyclic_check(zero)['delta']==1
    witnesses=[]
    for r,rec in enumerate(obj['minimizing_walks']):
        assert rec['residue']==r and rec['penalty']==obj['penalties'][r]
        word=tuple(map(int,rec['word']));state=root
        for c in word:
            assert legal(state+(c,));state=state[1:]+(c,)
        assert state==root and len(word)==rec['length'] and len(word)%27==r
        surplus=sum((c&1)+(c>>1)-1 for c in word)
        assert surplus==rec['surplus'] and surplus<=1
        assert len(word)-27*surplus==rec['penalty']
        positive=word+zero*(1-surplus)
        report=cyclic_check(positive)
        assert report['delta']==1 and report['n']==27+rec['penalty']
        report['residue']=r;report['word']=''.join(map(str,positive));witnesses.append(report)
    report={'status':'PASS','certificate_sha256':hashlib.sha256(raw).hexdigest(),
            'legal_states':len(states),'legal_edges':edges,'integer_inequalities':checks,
            'positive_witnesses':len(witnesses),'penalties':obj['penalties'],
            'seconds':round(time.monotonic()-tick,3)}
    return report,witnesses

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--certificate',type=Path,
        default=Path(__file__).with_name('chain_residue113_certificate.json'));args=ap.parse_args()
    report,witnesses=verify(args.certificate)
    Path(__file__).with_name('chain_residue113_checks.json').write_text(json.dumps(report,indent=2)+'\n')
    Path(__file__).with_name('chain_residue113_witnesses.json').write_text(json.dumps(witnesses,indent=2)+'\n')
    print(json.dumps(report,indent=2))
