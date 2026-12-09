"""Direct integer certificate for two different unit-tree probability mixtures.
No shape generator or shuffle recurrence is needed: 16 explicit four-vertex
cores, 12 leaves each, all 15 edges length one. DP over labelled subsets.
"""
from collections import Counter
from math import factorial
from core_path_profiles_agent25 import hull_data

REL=[
 (-1,'S',(4,2,2,4)), (1,'S',(4,2,3,3)),
 (1,'P',(2,4,4,2)), (-3,'P',(2,4,3,3)),
 (1,'P',(2,4,2,4)), (-1,'P',(2,3,4,3)),
 (1,'P',(3,2,4,3)), (2,'S',(3,2,3,4)),
 (1,'P',(2,3,3,4)), (-1,'P',(3,2,3,4)),
 (-1,'S',(2,2,4,4)), (1,'S',(2,3,3,4)),
 (-3,'P',(3,3,2,4)), (1,'P',(4,2,2,4)),
 (-2,'S',(3,3,3,3)), (3,'P',(3,3,3,3)),
]

def law(kind,marks):
    edges=[(0,1),(1,2),(2,3)] if kind=='P' else [(0,1),(0,2),(0,3)]
    d=hull_data(edges,marks);n=d['n'];h=d['h'];X=d['X']
    # Append a length coordinate whenever a label is added to a prefix.
    D=[Counter() for _ in range(1<<n)];D[0][()]=1
    for S in range(1,1<<n):
        k=S.bit_count();b=S
        W=0 if k==1 else k+h[S]
        while b:
            l=b&-b;b^=l;T=S^l
            if k==1:
                D[S][()]+=1
            else:
                for w,c in D[T].items():D[S][w+(W,)]+=c
    assert sum(D[X].values())==factorial(n)
    return D[X]

def main():
    assert all(sum(m)==12 for _,_,m in REL)
    assert len({(kind,min(m,m[::-1]) if kind=='P' else (m[0],*sorted(m[1:]))) for _,kind,m in REL})==16
    assert all(m[0]>=2 and m[-1]>=2 if k=='P' else min(m[1:])>=2 for _,k,m in REL)
    pos=Counter();neg=Counter();p=n=0
    for c,k,m in REL:
        C=law(k,m)
        if c>0:
            p+=c
            for w,x in C.items():pos[w]+=c*x
        else:
            n-=c
            for w,x in C.items():neg[w]-=c*x
    assert p==n==12
    assert pos==neg
    assert sum(pos.values())==12*factorial(12)
    print('16 distinct explicit reduced unit trees; 12+12 mixture masses;')
    print(f'{len(pos)} complete trajectories; {sum(pos.values())} labelled permutation counts on each side; EXACT EQUALITY PASS')

if __name__=='__main__':main()
