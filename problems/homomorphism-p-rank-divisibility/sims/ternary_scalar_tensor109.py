"""Bounded independent arithmetic and tensor checks for the all-e theorem."""
import itertools,json,math
import numpy as np
from ternary_redundant_actor109 import rref,rank

def M(v):
    s=(math.isqrt(8*v+1)-1)//2
    r=v-s*(s+1)//2
    return s*(s+1)*(s+2)//6+r*(r+1)//2
def gain(v):return (0,0,1,2,3)[v] if v<=4 else M(v)

def scalar_checks(limit=200):
    high=low=0
    for k in range(2,limit+1):
        for h in range(2,k+1):
            q=k-h
            for v in range(3,2*q+4):
                e=2*q+3-v
                bound=h*h+gain(v)+h*e+(e//2)**2
                assert bound<k*k+4,(k,h,v,e,bound)
                high+=1
        for h in range(1,k+1):
            q=k-h
            for e in range(1,2*q+2):
                bound=h*h+1+h*(e-1)+((e-1)//2)**2
                assert bound<=k*k+1,(k,h,e,bound)
                low+=1
    for r in range(2,100001):
        assert M(2*r+3)<r*r+2*r+4
    return {"orders_k_through":limit,"v_ge_3_maximal_actor_bounds":high,
            "class_four_v2_actor_bounds":low,"Macaulay_odd_bounds":99999}

def tensor_checks():
    # Enumerate ALL zero-diagonal symmetric trilinear tensors on F3^3.
    triples=list(itertools.combinations_with_replacement(range(3),3))
    free=[t for t in triples if len(set(t))>1]
    pairs=list(itertools.combinations_with_replacement(range(3),2))
    groups={}; byrank={}; total=0
    for coeff in itertools.product(range(3),repeat=len(free)):
        if not any(coeff):continue
        d={t:0 for t in triples};d.update(zip(free,coeff))
        matrix=np.array([[d[tuple(sorted((i,)+pair))] for pair in pairs] for i in range(3)],dtype=np.int64)
        rr,piv=rref(matrix);r=len(piv);byrank[r]=byrank.get(r,0)+1
        assert r>=2
        if r==2:
            key=tuple(tuple(int(x) for x in row) for row in rr[:r])
            groups[key]=groups.get(key,0)+1
        total+=1
    assert all(n==2 for n in groups.values()),groups
    return {"all_nonzero_cubefree_ternary_three_variable_tensors":total,
            "contraction_rank_counts":byrank,"rank_two_images":len(groups),
            "nonzero_tensors_per_rank_two_image":sorted(set(groups.values()))}

if __name__=='__main__':
    print(json.dumps({"status":"PASS","scalar":scalar_checks(),"tensor":tensor_checks()}))
