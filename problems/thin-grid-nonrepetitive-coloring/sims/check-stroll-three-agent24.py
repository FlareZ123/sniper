# Independent direct paired-state traversal of explicit witnesses.
def verify(s):
    N=len(s); assert N%3==0
    adj=[set() for _ in s]
    for i in range(N):
        for j in (i-3,i+3,*([i-1] if i%3 else []),*([i+1] if i%3<2 else [])):
            if 0<=j<N: adj[i].add(j)
    assert all(s[i]!=s[j] for i in range(N) for j in adj[i])
    S={(i,j) for i in range(N) for j in range(N) if i!=j and s[i]==s[j]}
    count=len(S); comp=0; largest=0
    while S:
        Q=[S.pop()]; L=set(); R=set(); A=set(); comp+=1
        for i,j in Q:
            L.add(i); R.add(j); A.update(adj[i]); assert not A&R
            for x in adj[i]:
                for y in adj[j]:
                    if (x,y) in S: S.remove((x,y)); Q.append((x,y))
        largest=max(largest,len(Q))
    return count,comp,largest
assert verify('010203041324430102214132421302234310402230124201312041103024341104213142021432240413032243120231012241430013204341424')==(2646,434,230)
print('39-column witness PASS:',verify('010203041324430102214132421302234310402230124201312041103024341104213142021432240413032243120231012241430013204341424'))
for s in ('010','010203','010232101'): print('small witness PASS:',s,verify(s))
