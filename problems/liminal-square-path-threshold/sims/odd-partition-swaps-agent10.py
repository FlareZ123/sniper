from random import Random

def partition(r, L):
    q=len(L)
    assert r>=20*q and sum(L)==r*r and min(L)>=6*r
    groups=[[] for _ in L]; F=set(); odd=[i for i,l in enumerate(L) if l%2]
    if r%2:
        i=odd.pop(); c=r//2; groups[i].append(c); F.add(c)
    for j in range(len(odd)//2):
        a,b=j,r-1-j
        groups[odd[2*j]].append(a); groups[odd[2*j+1]].append(b)
        F.update((a,b))
    rem=[l-sum(2*j+1 for j in G) for l,G in zip(L,groups)]
    p=[l//(2*r) for l in rem]
    a=(r-len(F))//2-sum(p)
    assert 0<=a<q
    order=sorted(range(q),key=lambda i:rem[i]%(2*r),reverse=True)
    for i in order[:a]: p[i]+=1
    z=[(l-2*r*pi)//2 for l,pi in zip(rem,p)]
    assert sum(z)==0 and max(z)-min(z)<=r and min(p)>=2
    P,N=max(z),-min(z); s=0; pos=[i for i in range(q) if z[i]>0]; neg=[i for i in range(q) if z[i]<0]; zero=[i for i in range(q) if z[i]==0]
    path=[]
    while pos or neg:
        choosepos=(2*s<=N-P and bool(pos)) or not neg
        i=(pos if choosepos else neg).pop(); path.append(i); s+=z[i]
        assert 2*abs(s)<=P+N
    assert s==0
    path+=zero; s=0; allocated=[0]*q; swaps=[]
    for i,j in zip(path,path[1:]):
        s+=z[i]; h=abs(s)
        if not h: continue
        for x in range(r-h):
            y=x+h
            if x not in F and y not in F and x+y!=r-1:
                break
        else: raise AssertionError('No fresh pairs')
        if s<0: x,y=y,x
        groups[i].extend((x,r-1-x));groups[j].extend((y,r-1-y)); allocated[i]+=1;allocated[j]+=1
        F.update((x,r-1-x,y,r-1-y));swaps.append((i,j,x,y))
    unused=[(j,r-1-j) for j in range(r//2) if j not in F]
    for i in range(q):
        for _ in range(p[i]-allocated[i]): groups[i].extend(unused.pop())
    assert not unused
    for i,j,x,y in swaps:
        groups[i].remove(x);groups[i].append(y);groups[j].remove(y);groups[j].append(x)
    assert sorted(x for G in groups for x in G)==list(range(r))
    assert [sum(2*j+1 for j in G) for G in groups]==L
    return groups

if __name__=='__main__':
    rng=Random(10); cases=0
    for q in list(range(1,31))+[50,100,200]:
        for r in (20*q,20*q+1,21*q,30*q+1,100*q):
            for i in range(10):
                extra=r*r-6*r*q
                cuts=sorted([0,extra]+[rng.randint(0,extra) for _ in range(q-1)])
                L=[6*r+b-a for a,b in zip(cuts,cuts[1:])]
                partition(r,L);cases+=1
    print('exact partition checks:',cases)
