"""Solver-free exact integer checker for the width 7--9 slope certificates.
The manuscript supplies coverage of the listed states and the lower modules.
"""
from itertools import combinations
from fractions import Fraction as Q
from pathlib import Path
import json,math

def verify(rec):
    n,k=rec['n'],rec['k'];G=rec['groups']
    assert sorted(j for g in G for j in g)==list(range(n));assert all(G)
    C=Q(rec['bound']);W={(tuple(r),j):Q(w) for r,j,w in rec['weights']}
    assert len(W)==len(rec['weights']) and all(w>=0 for w in W.values())
    D=math.lcm(C.denominator,*(w.denominator for w in W.values()))
    C=int(C*D);W={a:int(w*D) for a,w in W.items()}
    yes={sum(1<<j for j in t) for t in rec['yes']}
    no={sum(1<<j for j in t) for t in rec['no']};assert not yes&no
    K={sum(1<<j for j in t) for t in combinations(range(k),3)}
    if rec['case']=='root':assert yes==K and not no
    elif rec['case']=='absent':
        assert n-k==2 and no=={1|(1<<k)|(1<<(k+1))} and yes==K
    elif rec['case']=='present':
        assert n-k==2 and not no and yes==K|{(1<<i)|(1<<k)|(1<<(k+1)) for i in range(k)}
    else:raise AssertionError(rec['case'])
    gmask=[sum(1<<j for j in g) for g in G];ci={j:i for i,g in enumerate(G) for j in g}
    col={s:tuple(j for j in range(n) if s>>j&1) for s in range(1,1<<n)}
    rows=[s for s in col if 2<=s.bit_count()<=k and all(s&t!=t for t in no)]
    weights={};rowchecks=0;edgechecks=0
    for s in rows:
        r=tuple((s&g).bit_count() for g in gmask);w={j:W[r,ci[j]] for j in col[s]}
        weights[s]=w
        for b in col[s]:
            assert sum(v for j,v in w.items() if j!=b)<=C;rowchecks+=1
    for s,r in combinations(rows,2):
        I=s&r;common=col.get(I,())
        for j in col[s]:
            for q in col[r]:
                if j==q:
                    if I!=1<<j:continue
                elif (s>>q&1) or (r>>j&1):
                    # Crossed endpoint: both crossed is C2, any additional
                    # common column is C3 using a third copy of the row
                    # containing both endpoints.
                    if (s>>q&1) and (r>>j&1):continue
                    if I!=1<<(q if s>>q&1 else j):continue
                else:
                    if any(((1<<j)|(1<<q)|(1<<l)) in yes for l in common):continue
                assert weights[s][j]+weights[r][q]>=D,(n,k,rec['case'],s,j,r,q)
                edgechecks+=1
    print('verified',n,k,rec['case'],rec['bound'],'rows',rowchecks,'pairs',edgechecks,flush=True)
    return Q(C,D)

def main():
    assert __debug__
    data=json.loads(Path(__file__).with_name('slope-certs-7-9.json').read_text())
    keys={(r['n'],r['k'],r['case']):verify(r) for r in data}
    assert keys=={(7,6,'root'):Q(5,3),(8,6,'absent'):Q(2),(8,6,'present'):Q(15,7),
                  (8,7,'root'):Q(66,35),(9,7,'root'):Q(37,15),(9,8,'root'):Q(35,16)}
    print('All six certificates pass exact row and pair inequalities.')

if __name__=='__main__':
 main()
 data=json.loads(Path(__file__).with_name('slope-certs-10.json').read_text())
 keys={(r['n'],r['k'],r['case']):verify(r) for r in data}
 assert keys=={(10,8,'root'):Q(39,14),(10,9,'root'):Q(152,63)}
 print('Both width-ten certificates pass exact row and pair inequalities.')
