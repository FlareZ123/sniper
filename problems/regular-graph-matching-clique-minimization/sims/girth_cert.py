from allorder import clique,mul,sub

def add(a,b):return tuple((a[i]if i<len(a)else 0)+(b[i]if i<len(b)else 0)for i in range(max(len(a),len(b))))
def zscale(a,k):return (0,)+tuple(k*x for x in a)
def root(d,g):
 D=d-1;J=1
 while D-(2*J-1)//(g-2)>0:J+=1
 a=b=(1,)
 for j in range(J,0,-1):
  a,b=b,add(b,zscale(a,D))
  m=(d if j==1 else D-(2*(j-1)-1)//(g-2))
  a,b=b,add(b,zscale(a,m))
 diff=sub(mul(clique(d),b),mul(clique(d+1),a))
 return all(x>=0 for x in diff),J,min(diff),diff
if __name__=='__main__':
 for d in range(6,38,2):
  ok,J,_,diff=root(d,d)
  assert ok and any(x>0 for x in diff),d
  print('PASS',d,'girth',d,'depth',2*J,'degree',len(diff)-1,flush=True)
