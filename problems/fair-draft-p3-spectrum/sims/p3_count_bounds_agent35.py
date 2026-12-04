from math import comb
survivors={}
for m in range(4,357):
    found=[]
    for a in range(1,m-1):
      for c in range(a,m-a):
        b=m-a-c
        if b<1: continue
        good=True
        for x,y in ((a,b),(b,c)):
            p,q=sorted((x,y));d=q-p-1
            if d>=1 and d*m>p*p+2*p*d+d*(d-1)//2:good=False;break
            if 3*(x+y)*(x+y+1)>2*m*(m+1)+6*m:good=False;break
        if not good: continue
        ell=a//3+1
        ok=False
        for x in range(min(a,ell)+1):
          for y in range(min(b,ell-x)+1):
            z=ell-x-y
            if z>c or (x>=2 and y>=2) or (y>=2 and z>=2) or y>=3 or (x>=3 and z>=3):continue
            if x>=3 and (y>0 or (x-2)*(2*ell+x-1)>2*ell+a-2):continue
            if z>=3 and (y>0 or (z-2)*(2*ell+z-1)>2*ell+c-2):continue
            if x>=3 and c*(2*m-2*b-c+1)<(b-1)*(2*m-b+2):continue
            if z>=3 and a*(2*m-2*b-a+1)<(b-1)*(2*m-b+2):continue
            ok=True;break
          if ok:break
        if ok: found.append((a,b,c))
    if found: survivors[m]=found
print('max m',max(survivors)); print([(m,len(v)) for m,v in survivors.items() if m>=20]);print('last',survivors[max(survivors)])
