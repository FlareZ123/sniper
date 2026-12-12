"""Exact A-only transfer check for every rooted small pair/triple atom.

No external dependencies. Parent coordinates are canonically ordered; every
child A inequality and every balanced group labeling are enumerated. The
span check is Gaussian elimination over F_2 after parent projection.
"""
import itertools as I
P=list(I.combinations(range(3),2))
shapes=[(1,),(1,2),(1,1,1),(1,1,2),(1,2,1),(1,2,2),(1,2,3)]
# enumerate local profiles for d<=5, allowing multiplicity 2/3 groups, irreducible d>=4

def profiles(d):
    groups=[tuple(g) for k in (2,3) if k<=d for g in I.combinations(range(d),k)]
    out=[]
    def rec(i,left,chosen):
        if i==len(groups):
            if any(x==3 for x in left): return
            if d>=4:
                for k in range(2,d-1):
                    for S in I.combinations(range(d),k):
                        S=set(S)
                        if sum(bool(S.intersection(g)) and not S.issuperset(g) for g in chosen)<=3:return
            # canon fix p=0
            can=min(tuple(sorted(tuple(sorted(p[v] for v in g)) for g in chosen)) for q in I.permutations(range(1,d)) for p in [(0,)+q])
            if tuple(sorted(chosen))!=can:return
            out.append(can);return
        g=groups[i]
        for k in range(min(left[v] for v in g)+1):
            L=list(left)
            for v in g:L[v]-=k
            rec(i+1,L,chosen+[g]*k)
    rec(0,[3]*d,[])
    return sorted(set(out))

def xor(xs):
    r=0
    for x in xs:r^=x
    return r

def rank(vs):
    b={}
    for v in vs:
        while v:
            j=v.bit_length()-1
            if j in b:v^=b[j]
            else:b[j]=v;break
    return len(b)

def run(d,gs):
    ports=[[i for i,g in enumerate(gs) if v in g] for v in range(d)]
    w=list(map(len,ports)); p=ports[0]
    parent_shapes={1:[(1,)],2:[(1,2)],3:[(1,1,2),(1,2,1),(1,2,2),(1,2,3)]}[w[0]]
    reqs=[P if n==3 else [tuple(range(n))] if n==2 else [()] for n in w[1:]]
    # enumerate group-balance assignments and check shape
    assignments=[]
    opts={2:[(a,a) for a in range(1,4)],3:list(I.permutations(range(1,4)))}
    for ass in I.product(*(opts[len(g)] for g in gs)):
        val=[tuple(ass[g][gs[g].index(v)] for g in ports[v]) for v in range(d)]
        if val[0] not in parent_shapes:continue
        rr=[]
        for v in range(1,d):
            if xor(val[v])==0:rr.append(sum(x<<(2*g) for g,x in zip(ports[v],val[v])))
        # require child projection independent modulo parent
        pm=sum(3<<(2*g) for g in p)
        if rank([r&~pm for r in rr])!=len(rr):continue
        assignments.append(val)
    fails=[]
    for req in I.product(*reqs):
        found=set()
        for val in assignments:
            if all(not e or val[v][e[0]]!=val[v][e[1]] for v,e in enumerate(req,1)):
                found.add(val[0])
        okay=(len(found)==1 if w[0]<3 else (1,2,3) in found and len(found)>=3)
        if not okay:fails.append((req,found))
    return w,len(assignments),len(list(I.product(*reqs))),len(fails),fails[:2]
if __name__ == "__main__":
    expected={3:(20,1),4:(4,0),5:(14,0)}
    for d in range(3,6):
        ps=profiles(d); print('degree',d,'profiles',len(ps),flush=True)
        bad=tests=assignments=0
        for gs in ps:
            w,n,t,f,ex=run(d,gs)
            tests+=t; assignments+=n
            if f:
                bad+=1
                assert d==3 and gs==((0,1,2),)*3 and f==6
                print('PURE_EXCEPTION',gs,'width',w,'assignments',n,'fails',f,ex,flush=True)
        assert (len(ps),bad)==expected[d]
        print('bad profiles',bad,'state profiles',tests,'valid projected assignments',assignments,flush=True)
    print('PASS: all nonpure trivalent and irreducible degree-4/5 pair/triple atoms A-close')
