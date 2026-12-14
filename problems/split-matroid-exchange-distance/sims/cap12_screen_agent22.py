# Exact aggregate necessary-condition screen for cap12 minimum counterexamples.
# t=#triple groups, d=#OC-mutual double groups, c=#coincident OO pair blocks,
# u1=#n1 missing, V=#n1 eligible, n20/21/22=#n2 groups by missing count.
from math import floor
from collections import Counter
survivors=[]
for k in range(22,43):
 stats=Counter();first=None;budget=420-10*k
 for c in range(budget//100+1):
  for n20 in range((budget-100*c)//124+1):
   for n22 in range((budget-100*c-124*n20)//152+1):
    for V in range((budget-100*c-124*n20-152*n22)//22+1):
     for L in range((budget-100*c-124*n20-152*n22-22*V)//54+1):
      B=budget-100*c-124*n20-152*n22-22*V-54*L
      for t in range(L,2*k//3+1):
       for H in range(max(0,t-B//96),t+1):
        for E in range(max(0,H-(B-96*(t-H))//208),H+1):
         for n21 in range(E-2*n22+1):
          u2=n21+2*n22
          for a in range(min(V+2*n20+n21,E-u2)+1):
           u1=E-a-u2
           if 2*u1>B-96*(t-H)-208*(H-E):continue
           if (t-a)%2:continue
           m=k+(a-t)//2
           n1=u1+V;n2=n20+n21+n22
           G0num=2*k-a-2*(n1+n2+2*c)-3*t
           if G0num<0 or G0num%2:continue
           G0=G0num//2
           # Mutual OC doubles need reverse hosts; each triple host is a cycle.
           for d in range(min(G0,t-L+u1+n22)+1):
            G=G0-d
            if a+n1+2*n2>2*E:continue
            # U not needed by route; U>=0, no extra constraint.
            pmax=2*d+V-u2-(H-E)
            if pmax<0:continue
            pmax=min(pmax,G+u1)
            smax=3*(t-L)+V+min(0,2*u1+2*n22-2*d)
            if smax<0:continue
            psmax=min(pmax+smax,2*a+4*d+2*V-2*u2-2*(H-E))
            if psmax<0:continue
            M=max(0,(G-u2-psmax+2)//3)
            pot=a+4*G+4*u1-12*V-10*n20+8*n21+6*n22-14*d-13*t+2*L-8*c-14*M
            if pot < -28:continue
            stats['route']+=1
            Q=4*k+a+2*G+n1+2*n2+4*c+H
            if Q>6*m:continue
            Sbudget=12*m-2*Q
            if Sbudget<0:continue
            # all shared lines have <=5 paired rows; double-involved correction <=7 with >=4 singleton costs;
            # singleton-singleton correction <=8 with >=2 costs; at most a/2 such pairs.
            extra=(7*Sbudget+9*a)//4
            prod=m*m//4
            if max(4*Q-12*k,2*Q-3*k-(H-E))>prod+extra:continue
            stats['cross']+=1
            # refine using exact shared matching gain over aggregate possible singleton/double budgets
            # Number of low-q doubles <= d+G+u1+V+n2; actual cap12 shared triple/coincident excluded.
            # optimize shared correction over s11 and s_other with singleton costs.
            emax=0
            for s11 in range(min(a//2,Sbudget//2)+1):
             rem=Sbudget-2*s11
             so=min(rem//4,(m-2*s11)//2)
             emax=max(emax,8*s11+7*so)
            if max(4*Q-12*k,2*Q-3*k-(H-E))>prod+emax:continue
            stats['refined']+=1
            row=(k,a,d,G,u1,V,n20,n21,n22,c,t,L,E,H,m,Q,Sbudget,pmax,smax,psmax,M,pot,prod,emax)
            if first is None:first=row
            survivors.append(row)
 print(k,dict(stats),first,flush=True)
print('survivors',len(survivors))
for x in survivors[:30]:print(x)
