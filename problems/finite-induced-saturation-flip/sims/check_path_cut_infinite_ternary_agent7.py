"""Exact local identities and literal iterations for the infinite ternary lift.

The companion manuscript proves induction for every t>=0. These finite
iterations test its executable recurrence; they are not the induction proof.
"""
from itertools import combinations
import json
from pathlib import Path
ROOT=Path(__file__).parent
DATA=ROOT.parent/'im-results' if ROOT.name=='sims' else ROOT

def dot(x,y):return sum(a*b for a,b in zip(x,y))%3

def target(r,i,j):
    if i>j:i,j=j,i
    if not i<2*r<=j:return False
    a=i+1;b=j-2*r
    return b<a if a%2==0 else b>=a

def verify(r,U,W,v,kind):
    d=3*r;f=U+W
    assert len(U)==2*r and len(W)==2*r+1 and len(v)==d
    assert all(len(x)==d and dot(x,x)==1 for x in f)
    assert dot(v,v)==0
    assert all(dot(v,w)!=0 for w in W)
    assert all((dot(v,u)!=0)==(i%2==0) for i,u in enumerate(U))
    pair=(5,2*r+5) if kind=='deletion_u6_w5' else (1,6)
    for i,j in combinations(range(4*r+1),2):
        assert f[i]!=f[j] and f[i]!=[(-a)%3 for a in f[j]]
        assert bool(dot(f[i],f[j]))==(target(r,i,j)^((i,j)==pair))
    return {'r':r,'dimension':d,'vertices':4*r+1,
            'literal_pairs':(4*r+1)*(4*r)//2,'kind':kind,'status':'PASS'}

def extend(U,W,v,N,Z,g):
    d=len(v);c=[dot(u,v) for u in U]
    newU=[u+[a]*6+[0]*3 for u,a in zip(U,c)]
    newU += [[(row[0]*x)%3 for x in v]+row[1:]+z for row,z in zip(N,Z)]
    newW=[w+[0]*9 for w in W]
    newW += [[0]*d+[int(i==j) for j in range(6)]+[0]*3 for i in range(6)]
    return newU,newW,v+g

def main():
    data=json.loads((DATA/'path_cut_infinite_ternary_certificate_agent7.json').read_text())
    N=data['N'];Z=data['Z'];g=data['g'];P=[row[1:] for row in N]
    assert N==[[int(c) for c in s] for s in ['0111222','1200000','0001122','1122000','0000012','1212120']]
    assert Z==[[int(c) for c in s] for s in ['100','111','111','100','012','110']]
    assert g==[int(c) for c in '121221211']
    assert [sum(p)%3 for p in P]==[(-row[0])%3 for row in N]
    assert [[(dot(P[i],P[j])+dot(Z[i],Z[j]))%3 for j in range(6)]for i in range(6)]==[[int(i==j)for j in range(6)]for i in range(6)]
    assert dot(g,g)==0 and sum(g[:6])%3==0
    assert [(dot(p,g[:6])+dot(z,g[6:]))%3 for p,z in zip(P,Z)]==[1,0,1,0,1,0]
    seeds=json.loads((DATA/'h4_ternary_norm_one_certificate_agent7.json').read_text())
    results=[]
    for c in seeds:
        f=c['ambient_vectors'];U=f[:8];W=f[8:];v=data['seed_connectors'][c['target']]
        for step in range(5):
            results.append(verify(4+3*step,U,W,v,c['target']))
            if step<4:U,W,v=extend(U,W,v,N,Z,g)
    out={'fixed_block':'PASS','seed_connectors':'PASS','literal_iterations':results,
         'unbounded_proof':'explicit invariant induction in companion manuscript',
         'scope':'H_(4+3t) and its complement for every t>=0','status':'PASS'}
    (DATA/'path_cut_infinite_ternary_replay_agent7.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__=='__main__':main()
