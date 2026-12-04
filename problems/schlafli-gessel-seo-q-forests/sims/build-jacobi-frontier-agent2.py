#!/usr/bin/env python3
"""Replace near-singular finite witness proposals by stable Jacobi proposals."""
from pathlib import Path
import hashlib,sys
assert len(sys.argv)==3
src=Path(sys.argv[1]).read_bytes()
assert hashlib.sha1(b'blob '+str(len(src)).encode()+b'\0'+src).hexdigest()=='f468924ca5311473b9190040f208412cbcaf552f'
s=src.decode()
a=s.index(' DM l(n,vector<double>(n)),a=l;');b=s.index(' auto fc=finiteform<false>(c,v)',a)
s=s[:a]+''' DM a(n,vector<double>(n)),V=a;for(int i=0;i<n;i++){sc[i]=1/sqrt(C[2*i+1]);if(!isfinite(sc[i]))return false;V[i][i]=1;}
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++)a[i][j]=a[j][i]=pow(p,(i-j)*(i-j))*C[i+j+1]*sc[i]*sc[j];
 for(int sweep=0;sweep<20;sweep++){
  double mx=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){
   double z=a[i][j];mx=max(mx,abs(z));if(abs(z)<1e-16)continue;
   double tau=(a[j][j]-a[i][i])/(2*z),t=copysign(1.,tau)/(abs(tau)+hypot(1.,tau)),co=1/sqrt(1+t*t),si=t*co;
   a[i][i]-=t*z;a[j][j]+=t*z;a[i][j]=a[j][i]=0;
   for(int k=0;k<n;k++){if(k!=i&&k!=j){double x=a[k][i],y=a[k][j];a[k][i]=a[i][k]=co*x-si*y;a[k][j]=a[j][k]=si*x+co*y;}double x=V[k][i],y=V[k][j];V[k][i]=co*x-si*y;V[k][j]=si*x+co*y;}
  }if(mx<1e-14)break;
 }
 int k=0;for(int i=1;i<n;i++)if(a[i][i]<a[k][k])k=i;if(!(a[k][k]<0))return false;
 vector<double>v(n);for(int i=0;i<n;i++){v[i]=V[i][k]*sc[i];if(!isfinite(v[i])||abs(v[i])>0x1p40)return false;}
'''+s[b:]
Path(sys.argv[2]).write_text(s)
