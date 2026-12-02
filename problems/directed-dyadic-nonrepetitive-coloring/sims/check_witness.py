from collections import deque
WITNESSES = {
 5:'012010304024320313240430234213013',
 6:'01201030401020103010201050103040201240120350301041301521501030501',
}
def verify(n,word):
 m=(1<<n)+1; assert len(word)==m
 out=[[] for _ in range(m)]
 for e in range(n+1):
  step=1<<e
  for i in range(0,m-step,step): out[i].append(i+step)
 explored=0
 for u in range(m):
  for w in out[u]:
   seen={(a,w) for a in range(u+1) if word[a]==word[w]}
   todo=deque(seen)
   while todo:
    x,y=todo.popleft(); explored+=1
    assert x!=u,(n,u,w,x,y)
    for a in out[x]:
     if a>u:continue
     for b in out[y]:
      pair=a,b
      if word[a]==word[b] and pair not in seen:
       seen.add(pair);todo.append(pair)
 return explored
if __name__=='__main__':
 for n,word in WITNESSES.items(): print(n,len(word),len(set(word)),verify(n,word))
