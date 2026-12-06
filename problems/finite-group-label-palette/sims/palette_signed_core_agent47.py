from itertools import product

def profiles(d, lam=3, extra=0):
    count=0; mn=100; bad=[]
    for h in range(d+1):
      for cabs in (1,3):
       for lp in range(h+1):
        for ln in range(h-lp+1):
         for hp in range(h-lp-ln+1):
          hn=h-lp-ln-hp
          Hpos=hp+(cabs==3); Hneg=hn
          H=Hpos+Hneg
          if Hpos and Hneg:continue
          if cabs==1 and 2*H==h+1:continue
          if Hpos>ln or Hneg>lp+(cabs==1):continue
          totals=(lp,ln,hp,hn)
          for inc in product(*(range(x+1) for x in totals)):
           l=sum(inc); ih=inc[2]+inc[3]; same=inc[0]+inc[2]; opp=inc[1]+inc[3]
           for c in (0,1):
            P=l+c
            maxz=2*d-2+c
            for f in range(maxz-P+1):
             z=f+P
             if z==0:continue
             C=f-l-2*ih-c*cabs
             E=2*min(same,opp+cabs) if c else 0
             if C+E>=-2:continue
             for fa in range(f+1):
              a=fa+c;b=z-a
              emax=(a-c)*b+c*(l+min(d-h,b-l))+extra*(z>=2)
              D=max(lam,d*z+(2 if d==h==l==3 else 0)-2*emax,h-l if c else l)
              D+=(z-D)%2
              if c:
               t=D//lam
              else:
               t=1+(D-max(lam,l))//lam
              val=C+E+D-2*t
              count+=1;mn=min(mn,val)
              if val<=-4:bad.append((h,cabs,totals,inc,c,f,fa,z,C,E,D,val))
    return count,mn,bad

if __name__=='__main__':
 for d,lam,extra in [(3,3,0),(5,3,0),(7,3,0),(9,3,0),(5,4,1),(7,4,1),(9,4,1)]:
  n,m,b=profiles(d,lam,extra)
  print('d',d,'lambda',lam,'extra',extra,'checks',n,'min',m,'bad',len(b))
  assert not b,b[:15]
