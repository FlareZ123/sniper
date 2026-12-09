"""Exact all-degree shared-reservoir star certificate (Agent 109)."""
def compositions(n):
    for a in range(n+1):
        for b in range(n-a+1):
            for c in range(n-a-b+1):
                yield (a,b,c,n-a-b-c)

def local(k,t,g,counts,B):
    assert (k+t)%2 and g in (0,1) and sum(counts)==k-g
    bw=((k+t-1)//2)%2
    masks=[]
    for a in (0,1):
        mask=0
        for b in (0,1):
            if g and (a^b)==(B^bw):
                continue
            for j in range(min(3,k-counts[2*a+b])+1):
                if ((k+t-1)//2-k+j+2*b)%4<=t:
                    mask|=1<<j
        masks.append(mask)
    return (k%8,*masks,min(3,k))

def sumset(a,b):
    return sum(1<<r for r in range(4)
               if any((a>>i)&1 and (b>>((r-i)%4))&1 for i in range(4)))

def multiply(s,t):
    return ((s[0]+t[0])%8,sumset(s[1],t[1]),sumset(s[2],t[2]),
            min(3,s[3]+t[3]))

def terminal_ok(s,B):
    d,a,b,h=s
    if h<3 or d%2==0 or d//2%2!=B:
        return True
    j=((d+1)//2)%4
    return bool((a>>j)&1 or (b>>((j+2)%4))&1)

def run(B):
    types={local(k,t,g,c,B) for k in range(1,14) for t in range(2,7)
           if (k+t)%2 for g in (0,1) for c in compositions(k-g)}
    assert len(types)==72
    assert (1,3,3,1) in types
    queue=[(0,1,1,0)]
    seen=set(queue)
    for s in queue:
        for t in types:
            u=multiply(s,t)
            if u not in seen:
                seen.add(u)
                queue.append(u)
    assert len(seen)==283
    assert all(terminal_ok(s,B) for s in seen)
    assert all(multiply(s,t) in seen for s in seen for t in types)
    print("B",B,"types",len(types),"states",len(seen),"all terminals PASS")

if __name__=="__main__":
    for B in (0,1):
        run(B)
    s=multiply(local(1,2,0,(0,0,0,1),1),local(2,1,1,(0,0,0,1),1))
    assert s==(3,3,14,3) and not terminal_ok(s,1)
    print("t=1 fixed-center boundary PASS",s)
