#!/usr/bin/env python3
"""Generate and independently check the small complete bipartite flow certificates.
No external libraries. Matrix codes are row-major base-q digits, least significant first.
Input vectors are sorted in nondecreasing coordinate order.
"""
from itertools import product, combinations_with_replacement
from functools import reduce
from pathlib import Path

def generate(q,xor):
    add=lambda a,b:a^b if xor else (a+b)%q
    neg=lambda a:a if xor else (-a)%q
    total=lambda a:reduce(add,a,0)
    code=lambda a:sum(x*q**i for i,x in enumerate(a))
    rows_by_sum=[[a for a in product(range(1,q),repeat=4) if total(a)==h] for h in range(q)]
    # For every two row demands, store one witness of each attainable column sum vector.
    two={}
    for i,j in product(range(q),repeat=2):
        d={}
        for a,b in product(rows_by_sum[i],rows_by_sum[j]):
            c=tuple(add(x,y) for x,y in zip(a,b))
            d.setdefault(c,(a,b))
        two[i,j]=d
    sorted_vectors=sorted(combinations_with_replacement(range(q),4),key=code)
    table=[]
    for r in sorted_vectors:
        for c in sorted_vectors:
            if total(r)!=total(c):continue
            for u,ab in two[r[:2]].items():
                v=tuple(add(x,neg(y)) for x,y in zip(c,u))
                if v not in two[r[2:]]:continue
                mat=ab+two[r[2:]][v]
                assert tuple(map(total,mat))==r and tuple(map(total,zip(*mat)))==c
                assert all(x>0 for row in mat for x in row)
                table.append((code(r),code(c),code(sum(mat,()))))
                break
            else:raise AssertionError((q,xor,r,c))
    return table

if __name__=='__main__':
    blocks=[]
    for name,q,xor in [('z3',3,False),('z4',4,False),('v4',4,True)]:
        table=generate(q,xor)
        print(name,len(table),'certified sorted balanced demand pairs')
        lines=['  '+','.join('(%s,%s,%s)'%t for t in table[i:i+5]) for i in range(0,len(table),5)]
        blocks.append('def cert_'+name+' : List (Nat × Nat × Nat) := [\n'+',\n'.join(lines)+']')
    Path('/tmp/FlowCertTables.txt').write_text('\n\n'.join(blocks)+'\n')
