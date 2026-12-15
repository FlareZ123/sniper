"""Exact p=9/p=10 weighted selector frontier census."""
from itertools import combinations
def test():
 n,k=25,8; sets=tuple(combinations(range(n),k)); fam={}
 for p in (9,10):
  w=tuple((25-i)**p for i in range(n)); top24=sum(w[:24]); tau=top24//3+1
  I,J,two=set(),set(),set()
  for e in sets:
   s=sum(w[i] for i in e)
   if 0 in e and s>=tau: I.add(e)
   if s>=tau: J.add(e)
   if 0 in e or 1 in e: two.add(e)
  assert I<=J and 3*tau>top24
  assert all(w[i]>=w[j] for i in range(n) for j in range(i,n))
  if p==9:
   assert (top24,tau,len(I),len(J),len(J-I))==(11558362011624,3852787337209,342792,503549,160757)
   assert (len(J-two),len(two-J))==(15760,103472)
   fam[9]=J
  else:
   min_star=w[0]+sum(j**10 for j in range(1,8))
   assert min_star==95367785456325 and min_star>tau
   assert (top24,tau,len(I),len(J),len(J-I))==(267600699270124,89200233090042,346104,497567,151463)
   assert (len(J-two),len(two-J))==(8111,101805)
   fam[10]=J
 assert (len(fam[9]-fam[10]),len(fam[10]-fam[9]),len(fam[9]&fam[10]))==(9700,3718,493849)
 print("p=9: |I|=342792 |J|=503549")
 print("p=10: |I|=346104 |J|=497567")
 print("J9/J10 differences: 9700, 3718; intersection: 493849")
 print("Exact weighted selector frontier census: PASS")
if __name__=="__main__": test()
