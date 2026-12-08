from itertools import permutations, product

# Permutations represented as tuples of values 1,...,7; compose rightmost first.
REPS = ('1456723 1462537 1465327 1465732 1467523 2456731 2463517 2465137 '
        '2465713 2467531 2641537 2645317 2645731 2647513 4561732 4562713 4563721').split()

def mul(p,q): return tuple(p[i-1] for i in q)
def inv(p): return tuple(p.index(i)+1 for i in range(1,len(p)+1))
def trans(n,i,j): return tuple(j if k==i else i if k==j else k for k in range(1,n+1))
H = [a+b+c for a,b,c in product(permutations((1,2,3)),permutations((4,5)),permutations((6,7)))]
ORBS = [{mul(mul(h,tuple(map(int,g))),inv(h)) for h in H} for g in REPS]
W = set().union(*ORBS)
assert len(W)==sum(map(len,ORBS))==396

def jm(v,j,left):
    out=set()
    for i in range(1,j):
        t=trans(7,i,j)
        out.symmetric_difference_update(mul(t,g) if left else mul(g,t) for g in v)
    return out
for j in range(2,8): assert jm(W,j,True)==jm(W,j,False),j
asym=min(g for g in W if inv(g) not in W)
print('witness support',len(W),'asymmetric coefficient',''.join(map(str,asym)),''.join(map(str,inv(asym))))
print('orbit sizes',list(map(len,ORBS)))
# Exact commutator-nullspace dimension by binary row elimination, no external libs.
def centralizer_dim(n):
    ps=list(permutations(range(1,n+1))); ix={p:i for i,p in enumerate(ps)}
    piv={}
    for j in range(2,n+1):
        ts=[trans(n,i,j) for i in range(1,j)]
        for p in ps:
            row=0
            for t in ts: row^=(1<<ix[mul(t,p)])^(1<<ix[mul(p,t)])
            while row:
                k=row.bit_length()-1
                if k in piv: row^=piv[k]
                else: piv[k]=row; break
    return len(ps)-len(piv)
if __name__=='__main__':
    import sys
    for n in range(2,int(sys.argv[1])+1 if len(sys.argv)>1 else 8): print(n,centralizer_dim(n),flush=True)
