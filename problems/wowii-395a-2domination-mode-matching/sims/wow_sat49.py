"""Boolean SMT-LIB expression helpers; no external arithmetic approximations."""
def AND(xs):
 xs=list(xs);return 'true' if not xs else xs[0] if len(xs)==1 else '(and '+' '.join(xs)+')'
def OR(xs):
 xs=list(xs);return 'false' if not xs else xs[0] if len(xs)==1 else '(or '+' '.join(xs)+')'
def NOT(x):return '(not '+x+')'
def ATM(xs,k):
 xs=list(xs)
 if k<0:return 'false'
 if k>=len(xs):return 'true'
 if k==0:return AND(map(NOT,xs))
 return '((_ at-most '+str(k)+') '+' '.join(xs)+')'
def ATL(xs,k):
 xs=list(xs);return ATM([NOT(x) for x in xs],len(xs)-k)
def E(i,j):return 'e%d_%d'%tuple(sorted((i,j)))
def var(v,d):return f'd{v}_{d}'
def partitions(n,hi=None):
 if not n:yield ();return
 for x in range(min(n,hi or n),0,-1):
  for rest in partitions(n-x,x):yield (x,)+rest
