"""Exact universal Lovasz profiles for same-shore two-cut closures.
Run python3 palette_same_cut_agent36.py; no external dependencies.
Finite proof only for d=3,5,7,9; unbounded argument in the manuscript.
"""
from itertools import product

def profiles(d,a,k, *, extra3=False, portshore=0, adj=0):
    assert portshore==1 or adj==0
    for cx,cy in [(0,0),(1,0),(0,1)]:
      c=cx+cy
      for hx in range(k+1):
       for hy in range(k-hx+1):
        for lx in range(d-k+1):
         for ly in range(d-k-lx+1):
          H=hx+hy;L=lx+ly;P=H+L
          Cpin=a*(cx-cy)+3*(hx-hy)-(lx-ly)
          budget=-4-Cpin
          for fx in range(budget//3+1):
           for fy in range(budget-3*fx+1):
            C=Cpin+3*fx+fy;z=c+P+fx+fy
            for fxa in range(fx+1):
             for fya in range(fy+1):
              za=c+fxa+fya;zb=z-za
              E0=cx*(hy+ly)+cy*(hx+lx)
              same0=fxa*(fx-fxa+hx+lx)+fya*(fy-fya+hy+ly)+cx*(hx+lx)+cy*(hy+ly)
              realM=(za-c)*zb+c*P
              extra=(2*H if d==3 and a==-3 and k==1 else 4 if extra3 and d==3 and a==-3 and k==0 and P==3 else 0)
              for ph in range(min(adj,H)+1):
               for pl in range(min(adj-ph,L)+1):
                pp=ph+pl
                if adj-pp>d-P:continue
                for ell in range(min(2-adj, (za-c if portshore==0 else fx+fy-fxa-fya))+1):
                 virt=int(ell+pp==2)
                 for ds in product(range(3,d+1,2),repeat=ell+pp):
                  dh=ds[:ph];dl=ds[ph:pp];df=ds[pp:]
                  if any(di<d and ((di-d)%4==0)!=(a==1) for di in dh):continue
                  if any(di<d and ((di-d)%4==0)!=(a==-3) for di in dl):continue
                  Dz=d*z-sum(d-di for di in ds)+extra
                  M=realM+virt-sum(max(0,(zb if portshore==0 else za-c)-di+1) for di in df if di<d)-sum(max(0,za-di+1) for di in ds[:pp] if di<d)
                  B0=Dz-2*(same0+virt)
                  Delta=max(3,Dz-2*M,d-P if c else P)
                  Delta+=(z-Delta)%2
                  b=max(Delta,B0-2*E0)
                  b+=(z-b)%2
                  tau=b//3 if c else min(b//3,1+(b-max(3,P))//3)
                  q=C+max(B0,b+2*E0)-2*tau
                  yield q,('proper',d,a,k,cx,cy,hx,hy,lx,ly,fx,fy,fxa,fya,ell,ds,extra,Delta,B0,E0,C,b,tau,ph,pl)
              if c and P==d and z>=2*d+2 and z%2==0 and za>=d and zb>=d and (za-c if portshore==0 else zb-P)>=2-adj:
               Dz=d*z-2*(d-3)+extra
               B0=Dz-2*(same0+1)
               q=C+max(B0,2*E0,4 if cx+hx+lx+fx and cy+hy+ly+fy else 0)
               yield q,('full',d,a,k,cx,cy,hx,hy,lx,ly,fx,fy,fxa,fya,B0,E0,C)

def check():
    placements=[(0,0),(1,0),(1,1)]
    expected={3:548,5:20861,7:494349,9:3059654}
    for d,count in expected.items():
        n=0;mn=999
        for ps,adj in placements:
          for a in [1,-3]:
            ks=list(range(d//2+1))
            if d==7 and a==1:ks.remove(3)
            if d==7 and a==-3:ks.append(4)
            for k in ks:
              for q,p in profiles(d,a,k,extra3=True,portshore=ps,adj=adj):
                n+=1;mn=min(mn,q)
                assert q>-4,(q,p)
        assert n==count and mn==-2,(d,n,mn)
        print(d,n,mn,flush=True)
    for ps,adj in placements:
        bad=[(q,p) for q,p in profiles(3,-3,0,extra3=False,portshore=ps,adj=adj) if q<=-4]
        assert len(bad)==1
        q,p=bad[0]
        assert q==-4 and p[0]=='proper' and p[4:14]==(1,0,0,0,3,0,0,0,0,0)
        assert p[17:23]==(6,6,0,-6,6,2)
        print("cubic residual profile",ps,adj,bad,flush=True)
    print("PASS",sum(expected.values()),"finite profiles")

if __name__=='__main__':check()
