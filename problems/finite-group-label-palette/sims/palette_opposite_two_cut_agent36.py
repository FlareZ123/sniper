"""Exact finite integer profile certificate for the opposite-port two-cut theorem."""
def proper(d,a,k):
    n=0; minimum=None
    for cx,cy in [(0,0),(1,0),(0,1)]:
      c=cx+cy
      for hx in range(k+1):
       for hy in range(k-hx+1):
        for lx in range(d-k+1):
         for ly in range(d-k-lx+1):
          cp=a*(cx-cy)+3*(hx-hy)-(lx-ly)
          P=hx+hy+lx+ly
          budget=-4-cp
          if budget<0: continue
          E0=cx*(hy+ly)+cy*(hx+lx)
          for fx in range(budget//3+1):
           for fy in range(budget-3*fx+1):
            C=cp+3*fx+fy
            z=c+P+fx+fy
            for fxa in range(fx+1):
             for fya in range(fy+1):
              za=c+fxa+fya; zb=z-za
              bfree=fx-fxa+fy-fya
              can3=bfree>0 or ((d%4==3 and hx+hy>0) or (d%4==1 and lx+ly>0) if a==1 else (d%4==1 and hx+hy>0) or (d%4==3 and lx+ly>0))
              db=min(d,3 if can3 else 5) if zb else d
              extra=(2*(hx+hy) if k==1 else 4 if k==0 and P==3 else 0) if d==3 and a==-3 else 0
              for da in ([d]+list(range(3,d,2)) if za>c else [d]):
               dz=d*z-(d-da)-(d-db)+extra
               virt=int(za>c and zb>0)
               M=(za-c)*zb+c*P+virt-(max(0,zb-(da-1)) if da<d else 0)
               Delta=max(3,dz-2*M,d-P if c else P)
               Delta+=(z-Delta)%2
               Same=fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)+virt
               B0=dz-2*Same
               b=max(Delta,B0-2*E0)
               assert (b-z)%2==0
               t=b//3 if c else min(b//3,1+(b-max(3,P))//3)
               q=C+max(B0,b+2*E0)-2*t
               assert q>-4,(d,a,k,cx,cy,hx,hy,lx,ly,fx,fy,fxa,fya,da,q)
               n+=1; minimum=q if minimum is None else min(q,minimum)
    return n,minimum

def full(d,a,k):
    n=0; minimum=None
    for cx,cy in [(1,0),(0,1)]:
      for hx in range(k+1):
        hy=k-hx
        for lx in range(d-k+1):
          ly=d-k-lx
          cp=a*(cx-cy)+3*(hx-hy)-(lx-ly)
          budget=-4-cp
          if budget<0: continue
          E0=cx*(hy+ly)+cy*(hx+lx)
          for fx in range(budget//3+1):
           for fy in range(budget-3*fx+1):
            C=cp+3*fx+fy
            z=1+d+fx+fy
            if z<2*d+2 or z%2: continue
            for fxa in range(fx+1):
             for fya in range(fy+1):
              za=1+fxa+fya; zb=z-za
              if min(za,zb)<d: continue
              dz=d*z-2*(d-3)
              Same=fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)+1
              B0=dz-2*Same
              nx=cx+hx+lx+fx; ny=cy+hy+ly+fy
              q=C+max(B0,2*E0,4 if nx and ny else 0)
              assert q>-4,(d,a,k,cx,cy,hx,hy,lx,ly,fx,fy,fxa,fya,q)
              n+=1; minimum=q if minimum is None else min(q,minimum)
    return n,minimum

if __name__=='__main__':
    total=0
    for d in (3,5,7,9):
     for m in range(d+1):
      a,k=(1,m) if m<=d//2 else (-3,d-m)
      if d==7 and m==3: a,k=-3,4
      p,f=proper(d,a,k),full(d,a,k)
      total+=p[0]+f[0]
      print(d,m,a,k,p,f)
    print("PASS",total,"profiles")
