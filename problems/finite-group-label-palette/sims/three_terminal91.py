from itertools import product
from functools import lru_cache
from collections import Counter, defaultdict

@lru_cache(None)
def groups(u,v,w,last=(0,0,0)):
    if u==v==w==0: return ((),)
    if u+v+w<3 or u+v==0: return ()
    out=[]
    for i in range(u+1):
        for j in range(v+1):
            for k in range(min(w,2)+1):
                g=(i,j,k)
                if sum(g)<3 or g<last: continue
                for gs in groups(u-i,v-j,w-k,g): out.append((g,)+gs)
    return tuple(out)

@lru_cache(None)
def group_set(g,p):
    return frozenset((a%4,b%4,c%4) for a,b,c in product(*(range(i+1) for i in g)) if (a+b+c)%2==p)

@lru_cache(None)
def pair_set(i,j,n,neg):
    out=set()
    for a in range(n-neg+1):
        for b in range(neg+1):
            t=[0,0,0]; t[i]=(a+b)%4; t[j]=(a+neg-b)%4
            out.add(tuple(t))
    return frozenset(out)

def convolve(a,b):
    return frozenset(((i+x)%4,(j+y)%4,(k+z)%4) for (i,j,k) in a for (x,y,z) in b)

def census(d):
    shapes=0; profiles=0; bad=Counter(); examples=defaultdict(list)
    for a in range(4):
      for b in range(4-a):
       for c in range(4-a):
        if b+c>d: continue
        for gs in groups(3-a-b,3-a-c,d-b-c):
            cross=(a+b,a+c,b+c)
            if any(cross[i]+sum(min(g[i],sum(g)-g[i]) for g in gs)<3 for i in range(3)): continue
            shapes+=1
            for negs in product(range(a+1),range(b+1),range(c+1)):
                base=frozenset({(0,0,0)})
                for (i,j,n,neg) in ((0,1,a,negs[0]),(0,2,b,negs[1]),(1,2,c,negs[2])):
                    base=convolve(base,pair_set(i,j,n,neg))
                for ps in product(range(2),repeat=len(gs)):
                    if (sum(negs)+sum(ps))%2: continue
                    profiles+=1
                    states=base
                    for g,p in zip(gs,ps): states=convolve(states,group_set(g,p))
                    resp={(i//2^j//2,i//2^k//2) for i,j,k in states if i%2==j%2==k%2==0}
                    assert resp
                    if len(resp)<4:
                        shape=(a,b,c,gs)
                        bad[(shape,len(resp))]+=1
                        examples[shape].append((negs,ps,tuple(sorted(resp))))
    return shapes,profiles,bad,examples

if __name__=='__main__':
 for d in (3,5,7,9,11):
    s,p,b,e=census(d)
    print('d',d,'shapes',s,'profiles',p,'bad',sum(b.values()),'shapes bad',len(b))
    for (shape,n),ct in b.items():
        print('  ',shape,'size',n,'count',ct,'examples',e[shape][:10])
