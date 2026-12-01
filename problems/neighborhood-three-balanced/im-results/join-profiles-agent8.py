from itertools import product

def triples(n):
    for a in range(n+1):
      for b in range(n-a+1):
        yield a,b,n-a-b

def feasible(x,y):
    # t(v) = total neighbor count per color for v in x.
    z=[x[i]+y[i] for i in range(3)]
    lo=max(y)
    hi=[min(z[j]-(i==j) for j in range(3)) for i in range(3)]
    delta=[x[i]*y[0]-x[0]*y[i] for i in range(3)]
    for i in range(3):
      for j in range(3):
        if delta[i]-delta[j] != x[i]*y[j]-x[j]*y[i]: return []
    low=max(x[i]*lo-delta[i] for i in range(3))
    high=min(x[i]*hi[i]-delta[i] for i in range(3))
    return [tuple(t+delta[i] for i in range(3)) for t in range(low,high+1)
            if all((t+delta[i]-x[i]*y[i])%2==0 for i in range(3))]

def census(maxn):
    for n in range(2,maxn+1):
      all_count=both_unequal=degree_bad=0
      ex=[]
      for m in range(1,n//2+1):
        for x in triples(m):
          if x!=tuple(sorted(x)):continue
          for y in triples(n-m):
            X=feasible(x,y)
            if not X:continue
            Y=feasible(y,x)
            if not Y:continue
            all_count+=1
            if len(set(x))>1 and len(set(y))>1:
              both_unequal+=1
              if m%3 and (n-m)%3:degree_bad+=1
              ex.append((x,y,X,Y))
      print(n,all_count,both_unequal,degree_bad, ex[:3],flush=True)
if __name__=='__main__':census(20)
