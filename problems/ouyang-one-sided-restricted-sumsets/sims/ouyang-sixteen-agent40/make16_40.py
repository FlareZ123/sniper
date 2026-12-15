#!/usr/bin/env python3
"""Generate the size-16 large-prime histogram certificate from pinned A97/A24 sources."""
from pathlib import Path
import hashlib
def blob(s):
    b=s.encode()
    return hashlib.sha1(("blob "+str(len(b))+"\0").encode()+b).hexdigest()
def patch(s,a,b):
    assert s.count(a)==1, a
    return s.replace(a,b)
base=Path("../ouyang-fourteen")
s=(base/"histdual.cpp").read_text()
t=(base/"threshold24.hpp").read_text()
assert blob(s)=="3ced0d39059fa4d52144526dcf0883d7322b91d5"
assert blob(t)=="b2226982f47b6b0708e9c656980fbb67c8ceb925"
t=patch(t,"int reqA,reqX,reqS;","int reqA,reqX,reqS;\n#include \"capacity40.hpp\"")
t=patch(t,"if(end<r&&w[end+1]>min(ca[i],N/2))continue;","if(end<r&&w[end+1]>ca0[i])continue;")
t=patch(t,"if(Spre[i]+Spre[end]<Spre[r])continue;\n  if(Spre[k]+Spre[l]<Spre[r])continue;","""if(Spre[i]-diag40[i]+Spre[end]<Spre[r])continue;
  if(Spre[r]-Spre[k]>Spre[l]-(diag40[l]-diag40[l-i]))continue;
  if(Spre[r]-Spre[l]>Spre[k]-(diag40[k]-diag40[k-i]))continue;""")
t=patch(t,"""for(int i=0;i<=r;i++){
  ca[i]=1;while(ca[i]<N-1&&ca[i]<=i&&b2(ca[i]+1)<=Wpre[i]-i)ca[i]++;
 }""","if(!prepare40())return false;")
t=patch(t,"reqA=loA-LA*T;reqX=loX-LX*T;reqS=H*Spre[r];","""reqA=loA-LA*T;reqX=loX-LX*T;reqS=H*Spre[r];
 for(int i=1;i<=r;i++){
  int d=need40[w[i]];
  aa40[i]=max(aa[i],d?max(0,H-vp[d]/d):0);
  xx40[i]=max(xx[i],d?max(0,H-up[d]/d):0);
 }""")
t=patch(t,"max(aa[i],max(0,2*m-p)-LA)","max(aa40[i],max(0,2*m-p)-LA)")
t=patch(t,"max(xx[i],max(0,2*x-p)-LX)","max(xx40[i],max(0,2*x-p)-LX)")
Path("threshold40.hpp").write_text(t)
s=patch(s,"void leaf(){++total;","#include \"threshold40.hpp\"\nlong long bymax[32];\nvoid leaf(){++total;")
s=patch(s,"if(!ok)return;++pass4;minw=min(minw,w[1]);","""if(!ok)return;++pass4;
 if(!threshold24(aa,xx))return;
 if(!thresholdT40())return;
 ++bymax[w[1]];minw=min(minw,w[1]);""")
a=s.index("void rec(");b=s.index("int main(",a)
s=s[:a]+"""int pza[32],pzx[32];long long prefixReject;
int suffixUpper(int i,int rem,int last,const int *z,const int *prefix){
 int k=r-i+1,extra=rem-k,cap=last-1;if(!cap)return prefix[r]-prefix[i-1];
 int q=extra/cap,e=extra%cap;return prefix[r]-prefix[i-1]+cap*(prefix[i+q-1]-prefix[i-1])+(e?e*z[i+q]:0);
}
void rec(int i,int rem,int last,int pre,int pa=0,int px=0){
 if(i>r){if(!rem)leaf();return;}int k=r-i+1;
 if(rem<k||rem>k*last||pa+suffixUpper(i,rem,last,za,pza)<loA||px+suffixUpper(i,rem,last,zx,pzx)<loX){prefixReject++;return;}
 for(int q=min({last,rem-(k-1),wp[i]-pre});q>=max(1,(rem+k-1)/k);q--) {w[i]=q;rec(i+1,rem-q,q,pre+q,pa+q*za[i],px+q*zx[i]);}
}
"""+s[b:]
s=patch(s,"assert(argc>=3);int p0=atoi(argv[1]),p1=atoi(argv[2]);","assert(argc>=3);int p0=1009,p1=1009;assert(18<=atoi(argv[1])&&atoi(argv[1])<=atoi(argv[2])&&atoi(argv[2])<=22);")
s=patch(s,"for(r=N-1;r<=min(p/2,2*N-6);r++)","for(r=atoi(argv[1]);r<=atoi(argv[2]);r++)")
s=patch(s,"for(m=N;m<=2*N-4;m++)","for(m=argc>=4?atoi(argv[3]):N;m<=(argc>=5?atoi(argv[4]):24);m++)")
s=patch(s,"total=pass1=pass2=pass3=pass4=0;minw=N;","""pza[0]=pzx[0]=0;for(int i=1;i<=r;i++){
 if(i>1){assert(za[i]<=za[i-1]);assert(zx[i]<=zx[i-1]);}
 pza[i]=pza[i-1]+za[i];pzx[i]=pzx[i-1]+zx[i];}
 total=pass1=pass2=pass3=pass4=pass5=pass6=pass7=pass8=pass9=pass10=pass11=prefixReject=0;
 fill(bymax,bymax+32,0);minw=N;""")
s=patch(s,"<<pass4<<','<<minw<<'\\n'<<flush;","""<<pass4<<','<<pass9<<','<<pass5<<','<<pass6<<','<<pass7<<','<<pass8<<','<<pass10<<','<<pass11<<','<<minw<<','<<prefixReject;
 for(int j=1;j<N;j++)cout<<','<<bymax[j];cout<<'\\n'<<flush;""")
Path("hist16_40.cpp").write_text(s)
