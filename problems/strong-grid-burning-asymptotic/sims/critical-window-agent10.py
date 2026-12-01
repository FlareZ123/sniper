from itertools import product

def rankmap(k,d):
    pairs=k//2
    bits=lambda v:sum(i%2 for i in v if i<2*pairs)
    even=[];odd=[]
    for v in product(range(k),repeat=d): (even if bits(v)%2==0 else odd).append(v)
    even.sort(key=bits); odd.sort(key=bits)
    M=k**d
    rank={v:i for i,v in enumerate(even)}
    rank.update({v:M-1-i for i,v in enumerate(odd)})
    E=0
    for v in even:
        for i,j in enumerate(v):
            if j<2*pairs:
                w=v[:i]+(j^1,)+v[i+1:]
                E=max(E,rank[v]+rank[w]-(M-1))
    return rank,E,len(even)

def check(n,k,d):
    rank,E,ne=rankmap(k,d); M=k**d; q=k//2
    T=M
    while True:
        R=T-ne
        W=min(4*R+1, 2*(2*T-M-1-E)+1)
        H=2*(T-M)+1
        if q*W+(k%2)*H>=n:break
        T+=1
    if n<k or W<2: return False
    lengths=[2]*q+([1] if k%2 else [])
    for j in range(len(lengths)):
        cap=W if j<q else H
        add=min(cap-lengths[j],n-sum(lengths));lengths[j]+=add
    assert sum(lengths)==n
    starts=[];s=0
    for l in lengths:starts.append(s);s+=l
    def hit(x,v):
        r=T-1-rank[v]
        for j,z in enumerate(v):
            i=z//2; a=starts[i]; b=a+lengths[i]-1
            if z>=2*q: c=min(a+r,b)
            elif z%2==0:c=min(a+r,b)
            else:c=max(a,b-r)
            if abs(x[j]-c)>r:return False
        return True
    for x in product(range(n),repeat=d):
        v=[]
        for z in x:
            i=next(i for i,a in enumerate(starts) if a<=z<a+lengths[i])
            a=starts[i];b=a+lengths[i]-1
            v.append(2*i+int(i<q and z-a>b-z))
        v=tuple(v)
        if hit(x,v):continue
        assert any(hit(x,v[:i]+(z^1,)+v[i+1:]) for i,z in enumerate(v) if z<2*q)
    return True

if __name__=="__main__":
    count=0
    for k in range(2,7):
        for d in range(1,5):
            for n in range(k,min(21,k**d+4)):
                count+=check(n,k,d)
    print("checked finite parity covers:",count)
