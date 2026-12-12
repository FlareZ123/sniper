import sys
R=[line.split() for line in open(sys.argv[1]) if line.strip()]
assert len(R)==727
assert [tuple(map(int,x[:3])) for x in R]==[tuple(map(int,l.split())) for l in open("cyclobino-cases.txt")]
assert sum(int(x[9]) for x in R)==76162594
assert sum(int(x[10]) for x in R)==1626726238
expected=[(11,1,10,5),(13,1,12,5),(17,1,16,4),(17,2,8,9),(19,1,18,4),(19,2,9,9),(23,1,22,4),(23,2,11,7),(29,1,28,4),(29,2,14,7),(29,4,7,17),(31,1,30,4),(31,2,15,7),(31,3,10,10),(37,1,36,4),(37,2,18,6),(37,4,9,12),(41,2,20,6),(41,4,10,10),(41,5,8,14),(43,2,21,6),(43,6,7,19),(71,10,7,25),(73,8,9,23),(109,12,9,27),(113,16,7,39),(127,14,9,32),(127,18,7,44),(181,20,9,45),(239,34,7,70)]
got=[]
for row in R:
 p,g,m,k,a,b,c,n,v,count,t=map(int,row[:11])
 assert count==g*(p-1)
 if k>=2*g+2:
  assert row[11:]==["LOW"];got.append((p,g,m,k))
  rr=[(a*pow(x,2*g,p)+b*pow(x,g,p)+c)%p for x in range(p)]
  assert sum(rr)==p*n and sum((z-n)**2 for z in rr)==p*v and n*(p-n)//v==k
 else:assert len(row)==11
assert got==expected
print("Complete:",len(R),"triples,",76162594,"pairs,",1626726238,"intervals;",len(got),"survivors")
