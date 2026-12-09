from collections import deque
WITNESSES = {7:"523540531521325340325205241243543012035325124123153201325412453401321251423251053423135120340523415413452051352051021450401531521"}
def verify(n, word):
    m=(1<<n)+1
    assert len(word)==m and len(set(word))==6
    out=[[] for _ in range(m)]
    for e in range(n+1):
        s=1<<e
        for i in range(0,m-s,s): out[i].append(i+s)
    explored=0
    for u in range(m):
        for w in out[u]:
            seen={(a,w) for a in range(u+1) if word[a]==word[w]}
            todo=deque(seen)
            while todo:
                x,y=todo.popleft(); explored+=1
                assert x!=u,(n,u,w,x,y)
                for a in out[x]:
                    if a>u: continue
                    for b in out[y]:
                        if word[a]==word[b] and (a,b) not in seen:
                            seen.add((a,b)); todo.append((a,b))
    return explored
if __name__=="__main__":
    for n,w in WITNESSES.items(): print(n,len(w),len(set(w)),verify(n,w))
