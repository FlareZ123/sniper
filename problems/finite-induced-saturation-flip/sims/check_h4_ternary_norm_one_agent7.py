"""Literal vector replay for the algebraic H_4 induced-saturated host.

The exclusion theorem is the uniform residual-space dimension argument
in the companion manuscript.  No signed-Gram census is required.
"""
from itertools import combinations, product
import json
from math import comb
from pathlib import Path

ROOT=Path(__file__).parent
DATA=ROOT.parent/'im-results' if ROOT.name=='sims' else ROOT

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))%3

def target(i,j):
    if i>j:i,j=j,i
    if not i<8<=j:return False
    a=i+1;b=j-8
    return b<a if a%2==0 else b>=a

def main():
    data=json.loads((DATA/'h4_ternary_norm_one_certificate_agent7.json').read_text())
    expected={'deletion_u6_w5':(5,13),'addition_u2_u7':(1,6)}
    assert {c['target'] for c in data}==set(expected)
    results=[]
    for c in data:
        f=c['ambient_vectors'];assert len(f)==17
        assert all(len(v)==12 and all(a in (0,1,2) for a in v) for v in f)
        assert all(dot(v,v)==1 for v in f)
        assert f[8:]==[[int(i==j) for j in range(12)] for i in range(9)]
        pair=expected[c['target']]
        assert c['toggled_target_pair']==list(pair)
        for i,j in combinations(range(17),2):
            assert f[i]!=f[j] and f[i]!=[(-a)%3 for a in f[j]]
            want=target(i,j)^((i,j)==pair)
            assert bool(dot(f[i],f[j]))==want
        gram=[[dot(v,w) for w in f] for v in f]
        assert gram==c['matrix']
        M=[v[:9] for v in f[:8]];Z=[v[9:] for v in f[:8]]
        assert Z==c['residual_vectors']
        assert [[dot(a,b) for b in Z] for a in Z]==c['residual_gram']
        assert [''.join(map(str,row)) for row in M]==c['biadjacency_sign_rows']
        x=c['full_support_kernel']
        if x:
            assert len(x)==9 and all(a in (1,2) for a in x)
            assert all(dot(row,x)==0 for row in M)
        if c['target']=='deletion_u6_w5':
            v=(2,1,0,0,0,1,1,0,0)
            kernel={z for z in product(range(3),repeat=9)
                    if all(dot(row,z)==0 for row in M)}
            assert kernel=={tuple(a*b%3 for b in v) for a in range(3)}
        results.append({'target':c['target'],'toggled_target_pair':pair,
                        'norm_one_vectors':17,'distinct_projective_lines':17,
                        'literal_target_pairs':136,'status':'PASS'})
    vectors=sum(comb(12,k)*2**k for k in range(13) if k%3==1)
    assert vectors==176904 and vectors//2==88452
    result={'host_dimension':12,'host_metric':'I_12','host_projective_vertices':88452,
            'certificates':results,'exclusion':'uniform dimension at least3r+1 theorem',
            'pair_transport':'Witt extension lemma','status':'PASS'}
    (DATA/'h4_ternary_norm_one_replay_agent7.json').write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))

if __name__=='__main__':main()
