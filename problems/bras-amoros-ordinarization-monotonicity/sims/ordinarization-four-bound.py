from math import comb
def C(n,k): return comb(n,k) if n>=k>=0 else 0
def counts(g,a):
    if 3*a>g:
        n=C(a-1,2)+g-a-g//2
        bad=n if 3*a==g+1 else a-2+(g%2)
    elif 4*a>g:
        n=a-1
        bad=n if 4*a==g+1 else 1
    else:
        n=1
        bad=int(5*a==g+1)
    return n,bad
def lower(g):
    return sum(C(g-a,3)*(C(a-10,3)-C(a-10,2)-6*(a-11)-25)
               for a in range(g//2+1,g-2))
def upper(g):
    s=0
    for a in range(g//5+1,g//2+1):
        n,bad=counts(g,a)
        ug=C(a-1,3)+C(g-3,2)+(g-a-2)*(g-4)
        ub=C(a,4)+(g-1-a)*C(g-3,2)
        s+=(n-bad)*ug+bad*ub
    return s
def diffs(v):
    ds=[]
    while v:
        ds.append(v[0])
        v=[y-x for x,y in zip(v,v[1:])]
    return ds
rows=[diffs([lower(g+60*j)-upper(g+60*j) for j in range(8)])
      for g in range(51,111)]
mins=[min(row[k] for row in rows) for k in range(8)]
assert mins==[693275,9540055385,248794398398,1731307609222,
              5112448715111,7376436950000,5155719000000,1399680000000]
assert all(x>0 for x in mins)
print(mins)
