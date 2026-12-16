"""Literal vector certificates for the algebraic H_3 saturated host.

The exclusion theorem is the geometric argument in the companion
manuscript, not a call to a generic forbidden-subgraph search.
"""
from itertools import combinations
import json
from math import comb
from pathlib import Path

ROOT=Path(__file__).parent
DATA=ROOT.parent/'im-results' if ROOT.name=='sims' else ROOT

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))%3

def target(i,j):
    if i>j:i,j=j,i
    if not i<6<=j:return False
    a=i+1;b=j-6
    return b<a if a%2==0 else b>=a

def main():
    data=json.loads((DATA/'h3_ternary_norm_one_certificate_agent7.json').read_text())
    expected={'deletion_u1_w2':(0,8),'addition_u1_u2':(0,1)}
    assert {c['target'] for c in data}==set(expected)
    results=[]
    for c in data:
        f=c['ambient_vectors'];assert len(f)==13
        assert all(len(v)==10 and all(a in (0,1,2) for a in v) for v in f)
        assert all(dot(v,v)==1 for v in f)
        assert f[6:]==[[int(i==j) for j in range(10)] for i in range(7)]
        pair=expected[c['target']]
        for i,j in combinations(range(13),2):
            assert f[i]!=f[j] and f[i]!=[(-a)%3 for a in f[j]]
            want=target(i,j)^((i,j)==pair)
            assert bool(dot(f[i],f[j]))==want
        gram=[[dot(v,w) for w in f] for v in f]
        assert gram==c['matrix']
        M=[v[:7] for v in f[:6]];Z=[v[7:] for v in f[:6]]
        assert [[dot(a,b) for b in Z] for a in Z]==c['residual_gram']
        assert [''.join(map(str,row)) for row in M]==c['biadjacency_sign_rows']
        results.append({'target':c['target'],'toggled_target_pair':pair,
                        'norm_one_vectors':13,'distinct_projective_lines':13,
                        'literal_target_pairs':78,'status':'PASS'})
    vectors=sum(comb(10,k)*2**k for k in range(11) if k%3==1)
    assert vectors==19764 and vectors//2==9882
    result={'host_dimension':10,'host_metric':'I_10','host_projective_vertices':9882,
            'certificates':results,'exclusion':'analytic proof in manuscript',
            'pair_transport':'Witt extension lemma','status':'PASS'}
    (DATA/'h3_ternary_norm_one_replay_agent7.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))

if __name__=='__main__':main()
