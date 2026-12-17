#!/usr/bin/env python3
"""Independent state-by-state replay of the one-B terminal-drop injection."""
from collections import Counter
from math import comb

def states(n):
    out=[]
    def visit(prefix,lower,i):
        if i>n:
            out.append(tuple(prefix)); return
        for x in range(lower,i+1):
            visit(prefix+[x],x,i+1)
    visit([],1,1)
    return out

def admissible(h):
    return all(x<=i for i,x in enumerate(h,1)) and all(h[i-1]<=h[i] for i in range(1,len(h)))

def one_b_counts(max_n):
    counts={():0}; rows={}
    for n in range(1,max_n+1):
        row={}
        for h in states(n):
            total=counts[h[:-1]]
            multiplicities=Counter(h); maximum=h[-1]
            for v,c in multiplicities.items():
                if c<2: continue
                remainder=list(h); remainder.remove(v); remainder.remove(v)
                for u in range(maximum,n):
                    parent=tuple(sorted(remainder+[u]))
                    if admissible(parent): total+=c-1
            row[h]=total
        counts.update(row); rows[n]=row
    return rows

def main():
    rows=one_b_counts(10)
    for n,row in rows.items():
        if n<3: continue
        catalan=comb(2*n,n)//(n+1)
        assert len(row)==catalan
        distinct=tuple(range(1,n+1))
        exceptional=(1,1,1,*range(3,n))
        assert row[distinct]==0
        assert all(v>=1 for h,v in row.items() if h!=distinct)
        assert row[exceptional]==5
        total=sum(row.values())
        assert total>=catalan+3
        print(f"n={n}: states={len(row)}, total one-B={total}, H*={row[exceptional]}")
    print("PASS: statewise first-repeat injection and five exceptional histories, n=3..10")

if __name__=="__main__":
    main()
