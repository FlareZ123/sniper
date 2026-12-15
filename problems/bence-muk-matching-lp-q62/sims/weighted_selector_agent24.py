from itertools import combinations
def test():
 n,k=25,8; w=tuple(range(25,0,-1)); sets=tuple(combinations(range(n),k)); wi,wj,pi,pj=set(),set(),set(),set()
 for e in sets:
  s=sum(w[i] for i in e); p=sum(i<12 for i in e)
  if s>=141: wi.add(e)
  if s>=109: wj.add(e)
  if 2*p>12: pi.add(e)
  if 3*p>12: pj.add(e)
 assert len(sets)==1081575 and sum(w[:16])==280 and sum(w[:24])==324
 assert 2*141>280 and 3*109>324 and wi<=wj and pi<=pj
 assert all(w[i]>=w[j] for i in range(n) for j in range(i,n))
 assert wi-pi and pi-wi and wj-pj and pj-wj
 assert (len(wi),len(wj))==(16916,431296)
 assert (len(pi),len(pj))==(10791,309375)
 assert (len(wi&pi),len(wj&pj))==(7256,281217)
 print("Weighted selector census PASS:",len(wi),len(wj))
if __name__=="__main__": test()
