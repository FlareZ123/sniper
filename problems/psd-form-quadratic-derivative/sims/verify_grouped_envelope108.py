#!/usr/bin/env python3
"""Exact rational certificate for two-group binary collision envelopes.
No optimization, floating-point arithmetic, or third-party dependency."""
from fractions import Fraction as Q
from itertools import combinations, combinations_with_replacement
from math import comb, prod

# m, ordinary threshold, exceptional threshold, exceptional box s,
# polygon denominator and ordinates, mass denominator and nonzero (j,k,numerator).
ROWS = [
 (0,'1','197/500','473/1000',100000,[83307,90596,95863,100172,103826,107004,109778],723243,[(0,1,232400),(0,2,446000),(0,6,44843)]),
 (1,'49/50','9/25','43/100',10000,[8330,9118,9610,10030,10370,10619,10911],184041,[(0,1,46150),(0,2,46800),(1,0,1980),(1,1,77150),(1,5,11961)]),
 (1,'4/5','19/50','9/20',10000,[8329,9117,9609,10029,10372,10633,10951],7569,[(0,1,1885),(0,2,2320),(1,0,132),(1,1,2735),(1,5,497)]),
 (2,'49/50','3/10','37/100',10000,[7942,8915,9523,10042,10450,10726,11025],183954969,[(0,1,39462850),(0,2,7459650),(1,1,91968100),(2,0,29212425),(2,1,3677650),(2,4,12174294)]),
 (2,'4/5','17/50','39/100',10000,[8727,9329,9706,10027,10276,10441,10610],3130002,[(0,1,720128),(0,2,245922),(1,0,66504),(1,1,1479176),(2,0,412857),(2,4,205415)]),
 (3,'49/50','11/50','37/100',10000,[5946,7846,9033,10046,10899,11594,12617],122636646000,[(0,1,1904550516),(0,2,897487371),(1,0,15713524226),(1,1,69725362113),(2,0,6529213661),(3,0,19220624570),(3,3,8645883543)]),
 (3,'17/20','1/4','7/20',10000,[7155,8499,9338,10055,10625,11024,11484],33266700000,[(0,1,3208690468),(0,2,104327383),(1,0,3367964298),(1,1,15852982149),(2,0,5565053553),(3,0,2966424610),(3,3,2201257539)]),
 (3,'4/5','7/25','7/20',10000,[7944,8917,9525,10044,10446,10707,10975],151875,[(0,1,18931),(0,2,736),(1,0,13791),(1,1,67833),(2,0,30876),(3,0,9745),(3,3,9963)]),
 (3,'7/10','17/50','39/100',10000,[8727,9329,9706,10027,10276,10441,10610],139594225000,[(0,1,17177191884),(0,2,5277764529),(1,0,15465087174),(1,1,62077543587),(2,0,23892619239),(3,0,6474048430),(3,3,9229970157)]),
 (3,'13/20','9/25','41/100',10000,[8726,9328,9705,10026,10279,10452,10639],40093350000,[(0,1,4775683484),(0,2,2301329129),(1,0,5220974774),(1,1,17727987387),(2,0,5768037839),(3,0,1676430430),(3,3,2622906957)]),
 (4,'3/4','1/5','31/100',10000,[6371,8085,9156,10071,10798,11300,11891],84088900000,[(0,1,5807643457),(1,0,7697008724),(1,1,22578608724),(2,0,39072886914),(4,0,2230104362),(4,1,1993747819),(4,2,4708900000)]),
 (4,'13/20','7/25','7/20',10000,[7944,8917,9525,10044,10446,10707,10975],26462700000,[(0,1,2626907448),(0,2,18136569),(1,0,2905456736),(1,1,7537092552),(2,0,11122088034),(4,0,492455230),(4,2,1760563431)]),
 (4,'11/20','19/50','39/100',10000,[9512,9743,9888,10012,10105,10163,10217],928374050000,[(0,1,108762095576),(0,2,13909488053),(1,0,153926539232),(1,1,266027904424),(2,0,322627167258),(4,0,3946293510),(4,2,59174561947)]),
]

def esym(x,k):
 return sum((prod(t) for t in combinations(x,k)),Q(0))

def check(row):
 m,so,rmin,s,hd,hn,wd,wn=row;k=6-m;so,rmin,s=map(Q,(so,rmin,s));p,q=so/(1+so),s/(1+s)
 H=[Q(h,hd) for h in hn];X=[(1-s)*Q(i,6) for i in range(7)]
 assert 0<so<=1 and 0<rmin<=1 and 0<s<=1 and min(H)>0
 assert len(set((a,b) for a,b,w in wn))==len(wn)
 assert all(0<=a<=m and 0<=b<=k and w>=0 for a,b,w in wn)
 M={(a,b):Q(w,wd) for a,b,w in wn};
 def moment(f):return sum((w*f(a,b) for (a,b),w in M.items()),Q(0))
 assert [moment(f) for f in [lambda a,b:1,lambda a,b:a,lambda a,b:a*(a-1),lambda a,b:b,lambda a,b:b*(b-1),lambda a,b:a*b]] == [1,m*p,m*(m-1)*p*p,k*q,k*(k-1)*q*q,m*k*p*q]
 def cap(x,a,b):return (a+s)*(b+s)-(x+s)*(b+s)-(1-x)*(a+s)
 controls=[]
 for i in range(3):
  a,b=cap(X[i],H[i],H[6-i]),cap(X[i+1],H[i+1],H[5-i]);c=cap((X[i]+X[i+1])/2,(H[i]+H[i+1])/2,(H[6-i]+H[5-i])/2)
  controls.extend((a,2*c-(a+b)/2,b))
 assert min(controls)>=0
 assert s*(H[0]+s)/(H[-1]+s)<=rmin
 marginal=[sum(M.get((a,b),0) for a in range(m+1)) for b in range(k+1)]
 gates=[]
 for inds in combinations_with_replacement(range(7),k):
  f,t=[X[i] for i in inds],[H[i] for i in inds]
  gates.append(sum((16*M.get((m,b),0)*esym(f,k-b)-marginal[b]*esym(t,k-b))/comb(k,b) for b in range(k+1)))
 assert min(gates)>0
 rho=min(gates)*((1+s)/(max(H)+s))**k
 assert rho>=Q(1,3000)
 print('PASS',m,so,rmin,'capacity',len(controls),'reserve',len(gates),'rho>=',Q(rho*100000//1,100000))
 return len(controls),len(gates)
if __name__=='__main__':
 results=[check(row) for row in ROWS]
 print('PASS total',len(results),'boxes,',sum(x[0] for x in results),'capacity and',sum(x[1] for x in results),'reserve controls')
