"""Six-column exact rational upper certificates, m>=15.
Run with Python assertions enabled and SciPy 1.17.0.
The shared model and certificate checker are in five_lp_cert.py.
"""
from five_lp_cert import *
from pathlib import Path
from collections import Counter

def verify_witness(w):
    m=w['m'];B=w['base'];E=w['edges']
    assert len(B)==m and sum(b.bit_count() for b in B)==m+15
    assert all(1<=b<64 and 1<=b.bit_count()<=2 for b in B)
    assert all((a&b).bit_count()<=1 for a,b in it.combinations(B,2))
    occ=B.copy();seen=set()
    for a,b in E:
        i,j=divmod(a,6);p,q=divmod(b,6)
        assert 0<=a<6*m and 0<=b<6*m and i!=p and j!=q
        for x in [a,b]:
            r,s=divmod(x,6)
            assert x not in seen and not (B[r]>>s&1)
            seen.add(x);occ[r]|=1<<s
    for a,b in E:
        i,j=divmod(a,6);p,q=divmod(b,6)
        assert not (occ[i]>>q&1 and occ[p]>>j&1)
        for l in range(6):
            if l in (j,q) or not (occ[i]>>l&1 and occ[p]>>l&1):continue
            t=(1<<j)|(1<<q)|(1<<l)
            assert all(k in (i,p) or S&t!=t for k,S in enumerate(occ))
    assert len(E)==(3*m-15)//2-int(m in (15,17,19))
    return occ

def extend(w):
    # Add two rows of each of AB, AC, BC, one singleton in each block.
    blocks=[(0,5),(1,4),(2,3)];B=w['base'].copy();E=w['edges'].copy()
    occ=verify_witness(w);types=[51,45,30]
    assert all(any(S&T==S for T in types) for S in occ)
    assert all(occ.count(T)>=2 for T in types)
    pools={}
    for i,j in it.combinations(range(3),2):
        for p in (i,j):
            k=len(B);b=1<<blocks[p][0];B.append(b)
            for q in (i,j):
                pools.setdefault((i,j,q),[]).extend(6*k+x for x in blocks[q] if not (b>>x&1))
    for X,Y in [((0,1,1),(0,2,2)),((0,1,0),(1,2,2)),((0,2,0),(1,2,1))]:
        assert len(pools[X])==len(pools[Y])==3
        E.extend([a,b] for a,b in zip(pools[X],pools[Y]))
    out=dict(m=w['m']+6,base=B,edges=E);verify_witness(out)
    return out

def main():
    assert __debug__
    T,binary=orbits(6,2);assert len(binary)==2136
    relaxed=[];refined=[];candidates=[];split_count=0
    for r in binary:
        s=tuple(2 if v else 3 for v in r)
        b,cert,_,_=solve(6,T,s,(3,2));assert b is not None
        relaxed.append([s,str(b),cert])
        if b<-15:continue
        if b==-15:
            # A tie would require further refinement for the small exceptions.
            # None occurs in the executed certificate.
            raise ValueError('unexpected relaxed equality')
        split_count+=1
        rest=[i for i,v in enumerate(s) if v==3]
        for vals in it.product((0,1),repeat=len(rest)):
            st=list(s)
            for i,v in zip(rest,vals):st[i]=v
            st=tuple(st);bd,ce,_,_=solve(6,T,st,(3,2))
            assert bd is not None and bd<=-15
            refined.append([st,str(bd),ce])
            if bd>=-15:candidates.append(st)
    assert split_count==4 and len(refined)==512 and len(candidates)==16
    print('2136 relaxed orbit bounds, 512 refinements, all exact: 2F <= 3m-15',flush=True)
    idx={t:i for i,t in enumerate(T)}
    ps=[tuple(idx[sum(1<<p[i] for i in range(6) if t>>i&1)] for t in T) for p in it.permutations(range(6))]
    reps=[];seen=set()
    for s in candidates:
        q=min(tuple(s[i] for i in p) for p in ps)
        if q not in seen:seen.add(q);reps.append(s)
    assert len(reps)==6
    trees=[]
    for m in (15,17,19):
        k=(3*m-15)//2
        for s in reps:trees.append([m,k,s,branch_proof(6,T,s,m,k)])
        print('excluded equality',m,flush=True)
    ws=json.loads(Path(__file__).with_name('six_witnesses.json').read_text())
    assert sorted(w['m'] for w in ws)==list(range(15,26))
    for w in ws:
        verify_witness(w)
        if w['m']>=20:
            for _ in range(4):w=extend(w)
    print('11 finite witnesses and periodic extension validated',flush=True)
    if len(sys.argv)>1:Path(sys.argv[1]).write_text(json.dumps({'relaxed':relaxed,'refined':refined,'branches':trees},separators=(',',':')))
if __name__=='__main__':main()
