from itertools import combinations
def test():
 n,k=25,8; w=tuple((25-i)**10 for i in range(n)); sets=tuple(combinations(range(n),k))
 top24=sum(w[:24]); tau=top24//3+1
 I,J,two=set(),set(),set()
 for e in sets:
  s=sum(w[i] for i in e)
  if 0 in e: I.add(e)
  if s>=tau: J.add(e)
  if 0 in e or 1 in e: two.add(e)
 min_star=w[0]+sum(j**10 for j in range(1,8))
 assert len(sets)==1081575 and top24==267600699270124
 assert tau==89200233090042 and 3*tau>top24
 assert min_star==95367785456325 and min_star>tau
 assert I<=J and len(I)==346104 and len(J)==497567
 assert len(J-I)==151463 and len(sets)-len(J)==584008
 assert len(J-two)==8111 and len(two-J)==101805 and len(J&two)==489456
 assert all(w[i]>=w[j] for i in range(n) for j in range(i,n))
 print("Weighted selector |I|, |J|, |J\\I|:",len(I),len(J),len(J-I))
 print("Against two-star: J\\J2, J2\\J, intersection:",len(J-two),len(two-J),len(J&two))
 print("Exact p=10 weighted selector census: PASS")
if __name__=="__main__": test()
