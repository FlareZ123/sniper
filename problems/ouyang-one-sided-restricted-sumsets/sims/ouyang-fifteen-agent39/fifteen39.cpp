#include <bits/stdc++.h>
using namespace std;
constexpr int N=15,T=105,H=11;
// p=1009 is merely a representative of the p>256 scalar regime.
int p=1009,m,r,x,c,LA,LX,KA,KX,loA,loX;
int za[32],zx[32],wp[32],up[32],vp[32],w[32];
long long total,pass1,pass2,pass3,pass4,pass5,pass6,pass7,nodes;
int minw;
int cost(int w){int z=0;for(int t=1;t<=w;t++)z=max(z,w+2-t-2*w/t);return z;}
int b2(int a){return a*(a-1)/2;}
int minb2(int s,int k){return k*b2(s/k)+(s%k)*(s/k);}
bool env(int t,int l,int cap,int *out){int half=p/2,ss=min(t,p-t),base=t-ss,pre=0,prev=0;l=max(l,base);if(b2(t)<r*l+(half-r)*base)return false;for(int i=1;i<=r;i++){pre+=base+max(0,ss-i);int u=min(pre,b2(t)-(r-i)*l-(half-r)*base);if(cap)u=min(u,i*cap);if(u<prev)return false;out[i]=u-prev;prev=u;}return true;}
int dot(int *a,int*b){int z=0;for(int i=1;i<=r;i++)z+=a[i]*b[i];return z;}
int pref[32],lo[32],hi[32],tv[32],suf[32];
int maxweighted(const int *weight,int k,int budget,int val,int last,const int *L){ // upper bound via prefix and compulsory tails, no need to attain
 int z=0, pre=val;
 for(int i=k;i<=r;i++){
  int t=min({pref[i],budget-suf[i+1],val+(i-k+1)*last});
  z+=weight[i]*(t-pre);pre=t;
 }
 return z;
}
int reqE,reqP,ww[32],deg[32];
bool dfsT(int i,int last,int pre,int E,int P){++nodes;
 if(i>r)return E>=reqE&&P>=reqP;
 if(i>deg[1]){
  // Every remaining cross-dependency has a chosen endpoint. For each tail
  // coordinate compute its compulsory lower bound; all are nonincreasing.
  int low[32]={}, tail[32]={};
  for(int j=r;j>=i;j--){low[j]=lo[j];if(deg[j])low[j]=max(low[j],2*H-tv[deg[j]]);tail[j]=tail[j+1]+low[j];}
  if(low[i]>last||pre+tail[i]>KA+KX)return false;
  int val=pre;for(int j=i;j<=r;j++){val+=low[j];if(val>pref[j])return false;}
  int upper[32]={};int cap=KA+KX-tail[r+1];
  for(int j=r;j>=i;j--){cap=min(cap,pref[j]);upper[j]=min(cap,pre+(j-i+1)*last);cap-=low[j];}
  int pe=pre;for(int j=i;j<=r;j++){E+=w[j]*(upper[j]-pe);P+=ww[j]*(upper[j]-pe);pe=upper[j];}
  // Passing is only a conservative relaxation, not an actual feasible t.
  return E>=reqE&&P>=reqP;
 }
 int mx=min({last,hi[i],pref[i]-pre,KA+KX-pre-suf[i+1]});
 int mn=lo[i];
 // already chosen order-statistic dependencies whose other endpoint is i or later
 for(int j=1;j<i;j++)if(deg[j]>=i)mn=max(mn,2*H-tv[j]);
 if(deg[i]>0&&deg[i]<i)mn=max(mn,2*H-tv[deg[i]]);
 if(deg[i]==i)mn=max(mn,H);
 if(mx<mn)return false;
 if(E+maxweighted(w,i,KA+KX,pre,mx,lo)<reqE)return false;
 if(P+maxweighted(ww,i,KA+KX,pre,mx,lo)<reqP)return false;
 for(int q=mx;q>=mn;q--){tv[i]=q;if(dfsT(i+1,q,pre+q,E+w[i]*q,P+ww[i]*q))return true;}
 return false;
}
bool slackT(){
 int K=KA+KX;
 // Every maximum step has one triplet and six pairs, hence its two 8-point
 // translate copies overlap in exactly one point. No edge belongs to both.
 // c_dd=1 and c_dh<=floor(w_h/2) for h!=d. At least 27 off-diagonal
 // edge pairs must be supported.
 int need=27, dmax=1;bool skipped=false;
 if(r<=19){
 for(int j=1;j<=r&&need>0;j++){if(!skipped&&w[j]==8){skipped=true;continue;}need-=w[j]/2;dmax++;}
 if(need>0)return false;
 for(int i=1;i<=r;i++)deg[i]=w[i]==8?dmax:w[i]-1;
 }else for(int i=1;i<=r;i++)deg[i]=w[i]-1+(r==20&&w[i]==w[1]);
 reqE=loA+loX-(LA+LX)*T;reqP=0;
 for(int i=1;i<=r;i++){pref[i]=up[i]+vp[i];lo[i]=max(2*cost(w[i]),2*w[i]>N?H:0);hi[i]=pref[i]/i;ww[i]=b2(w[i]);reqP+=H*ww[i];}
 bool ch=true;
 while(ch){ch=false;suf[r+1]=0;for(int i=r;i>=1;i--)suf[i]=suf[i+1]+lo[i];if(suf[1]>K)return false;
  for(int i=1;i<=r;i++)hi[i]=min(hi[i],(K-suf[i+1])/i);
  for(int i=1;i<=r;i++)if(w[i]>1){int l=2*H-hi[deg[i]];if(l>lo[i])lo[i]=l,ch=true;}
  for(int i=r-1;i>=1;i--)if(lo[i]<lo[i+1])lo[i]=lo[i+1],ch=true;
  for(int i=1;i<=r;i++)if(lo[i]>hi[i])return false;
 }
 int pr=0;for(int i=1;i<=r;i++){pr+=lo[i];if(pr>pref[i])return false;}
 if(maxweighted(w,1,K,0,hi[1],lo)<reqE||maxweighted(ww,1,K,0,hi[1],lo)<reqP)return false;
 ++pass5;
 return dfsT(1,hi[1],0,0,0);
}
void leaf(){++total;
 if(dot(w,za)<loA||dot(w,zx)<loX)return;++pass1;
 int sum=0,sump=0;
 for(int i=1;i<=r;i++){int q=b2(w[i]);sum+=q;sump+=q*(za[i]+zx[i]);}
 if(sump<(2*m-4)*sum)return;++pass2;
 int ma=0,mx=0,aa[32],xx[32];
 for(int i=1;i<=r;i++){int d=w[i]-1;aa[i]=max(cost(w[i]),d?max(0,N-4-vp[d]/d):0);xx[i]=cost(w[i]);if(d)xx[i]=max(xx[i],N-4-up[d]/d);ma+=aa[i];mx+=xx[i];}
 if(ma>KA||mx>KX)return;
 int E=0,F=0,ba=KA-ma,bx=KX-mx;for(int i=1;i<=r;i++){E+=w[i]*aa[i];F+=w[i]*xx[i];int u=min(ba,za[1]-LA-aa[i]),v=min(bx,zx[1]-LX-xx[i]);if(u<0||v<0)return;ba-=u;bx-=v;E+=u*w[i];F+=v*w[i];}
 if(E<loA-LA*T||F<loX-LX*T)return;++pass3;
 int s=(KA+KX)/(N-4);bool ok=false;
 for(int i=0;2*i<=s&&i<=r&&!ok;i++)for(int a=0;2*i+a<=s&&i+a<=r&&!ok;a++)for(int b=0;2*i+a+b<=s&&i+a+b<=r&&!ok;b++){
  int a1=max(a,b),b1=min(a,b);bool good=true;
  for(int j=i+1;j<=r;j++){int cap=j<=i+a1?i+a1+1:j<=i+a+b?i+b1+1:i+1;if(w[j]>cap){good=false;break;}}
  ok=good;
 }
 if(!ok)return;++pass4;
 if(!slackT())return;++pass6;minw=min(minw,w[1]);
 if(pass6<=3){cerr<<"SURV "<<p<<' '<<r<<' '<<m<<" W=";for(int i=1;i<=r;i++)cerr<<w[i]<<',';cerr<<" t=";for(int i=1;i<=r;i++)cerr<<tv[i]<<',';cerr<<'\n';}
}
void rec(int i,int rem,int last,int pre){if(i>r){if(!rem&&w[1]>=8&&(r<20||w[1]>=9))leaf();return;}int k=r-i+1;for(int q=min({last,rem-(k-1),wp[i]-pre});q>=max(1,(rem+k-1)/k);q--){w[i]=q;rec(i+1,rem-q,q,pre+q);}}
int main(int argc,char**argv){int r0=argc>1?atoi(argv[1]):18,r1=argc>2?atoi(argv[2]):21;assert(18<=r0&&r0<=r1&&r1<=21);for(r=r0;r<=r1;r++)for(m=N;m<=(r==21?19:21);m++){x=m+N-4;c=p-x;
 LA=m-N+2;LX=m-2;KA=b2(m)-r*LA;KX=b2(x)-r*LX;if(KA<0||KX<0)continue;
 loA=minb2(N*(m-1),x);loX=minb2(N*(m-1),m);
 if(!env(m,LA,N-1,za)||!env(x,LX,2*N-5,zx))continue;
 int pre=0;up[0]=vp[0]=0;for(int i=1;i<=r;i++){pre+=max(0,N-i);wp[i]=min(pre,T-(r-i));up[i]=up[i-1]+za[i]-LA;vp[i]=vp[i-1]+zx[i]-LX;}
 total=pass1=pass2=pass3=pass4=pass5=pass6=nodes=0;minw=N;rec(1,T,r<=19?8:9,0);cout<<p<<','<<r<<','<<m<<','<<total<<','<<pass1<<','<<pass2<<','<<pass3<<','<<pass4<<','<<pass5<<','<<pass6<<','<<nodes<<','<<minw<<'\n'<<flush;assert(pass6==0);
 }}
