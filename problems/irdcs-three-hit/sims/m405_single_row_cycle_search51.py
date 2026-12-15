"""Exact single-row signed-cycle separation for the m=405 folded support."""
from __future__ import annotations
import base64, hashlib, struct, zlib
from collections import Counter
from itertools import combinations
from pathlib import Path
import numpy as np

LOW=(201,202,203,205); HIGH=range(501,595)
LF=set(range(286,297))|{404}|set(range(406,417))
LO=set(range(251,271))|set(range(297,319))|set(range(334,382))|set(range(401,404))|set(range(417,453))
D=sorted(set(LOW)|set(HIGH)|(set(range(223,501))-{405}))
K=10**8; L=10**12

def allowed(d):
    if d in LOW:return {9}
    if d in HIGH:return {4}
    k=2000//d; ks=[k]+([k+1] if 2000%d and k<8 else [])
    return set(ks) if d in LO else {ks[d in LF]}

def fold(r):
    d,a,k=r
    assert d in D and k in allowed(d)
    assert 1<=a<=d and a+(k-1)*d<=2000<a+k*d
    assert 2*a<=2001-(k-1)*d
    sym=2*a==2001-(k-1)*d
    mp={min(p,2001-p):int(p>1000) for p in range(a,a+k*d,d)}
    assert len(mp)==(k//2 if sym else k)
    return sym,mp

def labelmask(fr,fs):
    sr,x=fr; ss,y=fs; common=x.keys()&y.keys()
    if not common:return 0
    if sr or ss:return 3
    m=0
    for p in common:m|=1<<(1^x[p]^y[p])
    return m

def orientable(ids,masks):
    m=len(ids)
    for bits in range(1<<m):
        if all(masks[ids[i]][ids[j]] in (0,1<<(((bits>>i)^(bits>>j))&1))
               for i,j in combinations(range(m),2)):
            return True
    return False

def main():
    raw=zlib.decompress(base64.b64decode(Path(__file__).with_name("m405_fractional_support51.b64").read_text()))
    assert hashlib.sha256(raw).hexdigest()=="58fd2c78e5eef2f2413a44e72f3850d54bb154044d62915edd4da18e811cf1f4"
    rows=list(struct.iter_unpack("<HHB",raw)); n=len(rows)
    assert len(rows)==len(set(rows))==1373 and len(D)==375
    folded=[fold(r) for r in rows]; lookup={r:i for i,r in enumerate(rows)}
    A=np.zeros((1375,1373),dtype=np.int64); rhs=np.array([2]*1000+[1]*375,dtype=np.int64)
    group_row={d:1000+i for i,d in enumerate(D)}
    for j,(d,a,k) in enumerate(rows):
        A[group_row[d],j]=1
        for p in range(a,a+k*d,d):A[min(p,2001-p)-1,j]+=1
    assert np.array_equal(A[725],A[1036]+A[1023]) and rhs[725]==rhs[1036]+rhs[1023]
    assert np.array_equal(A[1096],A[740]-A[1033]) and rhs[1096]==rhs[740]-rhs[1033]
    keep=[i for i in range(len(rhs)) if i not in (725,1096)]
    B,bv=A[keep],rhs[keep]; assert B.shape==(1373,1373)
    Yf=np.linalg.inv(B.astype(float)); fy=Yf*K; fx=(Yf@bv)*L
    assert np.isfinite(fy).all() and np.isfinite(fx).all()
    assert np.max(abs(fy))<2**60 and np.max(abs(fx))<2**60
    Y=np.rint(fy).astype(np.int64); x0=np.rint(fx).astype(np.int64)
    assert int(np.max(abs(Y)))*int(np.max(np.sum(abs(B),axis=0)))+K<2**62
    assert int(np.max(abs(x0)))*int(np.max(np.sum(abs(B),axis=1)))+2*L<2**62
    E=np.zeros_like(Y)
    for j in range(n):
        ii=np.flatnonzero(B[:,j]); E[:,j]=-Y[:,ii]@B[ii,j]; E[j,j]+=K
    assert n*int(np.max(abs(E)))<2**62
    e=int(np.max(np.sum(abs(E),axis=1))); residual=bv*L-B@x0
    assert int(np.max(abs(Y)))*sum(map(abs,map(int,residual)))<2**62
    err=int(np.max(abs(Y@residual))); min_x0=int(np.min(x0))
    assert e<K and min_x0*(K-e)>err

    masks=[[0]*n for _ in rows]; adj=[[] for _ in rows]; edge=[{} for _ in rows]
    pair_counts=Counter(); bad_pairs=[]
    for i in range(n):
        for j in range(i+1,n):
            if rows[i][0]==rows[j][0]:continue
            z=labelmask(folded[i],folded[j]); masks[i][j]=masks[j][i]=z; pair_counts[z]+=1
            if z in (1,2):
                bit=0 if z==1 else 1; adj[i].append((j,bit)); adj[j].append((i,bit)); edge[i][j]=edge[j][i]=bit
            elif z==3:
                gap=(int(x0[i])+int(x0[j])-L)*(K-e)-2*err
                if gap>0:bad_pairs.append((gap,i,j))

    witness_pair=((201,196,9),(202,192,9))
    wi,wj=(lookup[r] for r in witness_pair)
    witness_gap=(int(x0[wi])+int(x0[wj])-L)*(K-e)-2*err
    assert masks[wi][wj]==3 and witness_gap>0
    # Direct Farkas-style certificate: for every nonnegative solution Bx=b,
    # group equations imply 0<=x_j<=1. Summing rows wi,wj of YB=KI-E
    # forces x_wi+x_wj>1, contradicting pair incompatibility.
    pair_dual=Y[wi,:]+Y[wj,:]
    pair_error=E[wi,:]+E[wj,:]
    assert int(np.max(abs(pair_dual)))*sum(map(abs,map(int,bv))) < 2**62
    pair_dual_value=int(pair_dual @ bv)
    pair_error_l1=sum(map(abs,map(int,pair_error)))
    dual_gap=pair_dual_value-pair_error_l1-K
    assert dual_gap>0

    found=[]; by_length=Counter(); max_depth=0
    path=[]; used=set(); groups=set()
    def dfs(start,v,parity,sumx):
        nonlocal max_depth
        ell=len(path); max_depth=max(max_depth,ell)
        if ell>=3 and path[1]<path[-1] and start in edge[v] and (parity^edge[v][start]):
            if all(orientable([path[t] for t in range(ell) if t!=drop],masks) for drop in range(ell)):
                gap=(sumx-(ell-1)*L)*(K-e)-ell*err
                if gap>0:by_length[ell]+=1;found.append((ell,gap,tuple(path)))
        # Exact safe pruning: every remaining row has weight <=1 from its group equation.
        if sumx*(K-e)+ell*err <= (ell-1)*L*(K-e):return
        for z,bit in adj[v]:
            if z<=start or z in used or rows[z][0] in groups:continue
            if any(masks[z][u]==3 for u in path):continue
            used.add(z);groups.add(rows[z][0]);path.append(z)
            dfs(start,z,parity^bit,sumx+int(x0[z]))
            path.pop();used.remove(z);groups.remove(rows[z][0])
    for s in range(n):
        path[:]=[s];used.clear();used.add(s);groups.clear();groups.add(rows[s][0])
        dfs(s,s,0,int(x0[s]))

    cycle_rows=[tuple(rows[i] for i in c) for _,_,c in found]
    known_tri=((252,237,7),(315,111,6),(378,111,5))
    known_quad=((205,156,9),(257,202,7),(247,50,8),(274,87,7))
    new_tri=(
      ((540,29,4),(541,26,4),(543,26,4)),
      ((230,161,8),(253,230,7),(368,161,5)),
      ((242,65,8),(255,216,7),(268,164,7)),
      ((242,65,8),(255,216,7),(293,65,7)),
      ((243,57,8),(244,51,8),(245,51,8)))
    assert known_tri in cycle_rows and known_quad in cycle_rows
    assert all(t in cycle_rows for t in new_tri)
    assert len(bad_pairs)==15 and dict(by_length)=={3:6,4:1}
    assert max_depth==9 and not any(m>=5 for m,_,_ in found)

    noncut=((203,178,9),(205,170,9),(201,195,9),(290,63,7),(236,171,8))
    ids=[lookup[r] for r in noncut]
    five_bits=[edge[ids[i]][ids[(i+1)%5]] for i in range(5)]
    five_gap=(sum(int(x0[j]) for j in ids)-4*L)*(K-e)-5*err
    assert sum(five_bits)%2==1 and not orientable(ids,masks) and five_gap<=0
    assert all(orientable([ids[j] for j in range(5) if j!=drop],masks) for drop in range(5))

    print("support rows/groups:",n,len(D))
    print("pair masks:",dict(sorted(pair_counts.items())),"signed edges:",sum(map(len,adj))//2)
    print("inverse-residual K,L,e,err,min(x0):",K,L,e,err,min_x0)
    print("violated mask-3 pair cuts:",len(bad_pairs))
    print("frontier-exclusion witness pair:",witness_pair,"exact point gap numerator",witness_gap)
    print("direct dual certificate value,error_l1,gap:",pair_dual_value,pair_error_l1,dual_gap)
    for gap,i,j in sorted(bad_pairs,reverse=True):print("pair",rows[i],rows[j],"gap numerator",gap)
    print("minimal violated odd cycles:",dict(sorted(by_length.items())),"max feasible path depth:",max_depth)
    for m,gap,c in found:
        rs=[rows[i] for i in c]; bits=[edge[c[i]][c[(i+1)%m]] for i in range(m)]
        print("cycle",m,rs,"bits",bits,"gap numerator",gap)
    print("noncut minimal five-cycle:",noncut,"bits",five_bits,
          "weight sum",sum(int(x0[j]) for j in ids)/L,"gap numerator",five_gap)

if __name__=="__main__":main()
