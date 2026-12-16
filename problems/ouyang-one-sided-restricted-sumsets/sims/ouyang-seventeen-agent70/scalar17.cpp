#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
constexpr int N=17, H=N-4, PAIRS=N*(N-1)/2, MAXR=29;
int ch(int x){return x*(x-1)/2;}
int M(int a,int k){return k*ch(a/k)+(a%k)*(a/k);}
int f(int w){static constexpr int a[]={0,0,0,0,1,1,1,2,2,3,3,4,5,5,6,6,7};return a[w];}
using V=array<int,MAXR+1>;
struct Row {int m,L,U,req; V P,Q; long long base=0,degree=0,cover=0,dp=0; int minw=99,maxw=0;};
vector<Row> rows;int r, minW, maxW; V w,ww,lo,deg,sp,wp;
long long leaves=0;
V prefix(int s,int L,int cap){V P{};for(int k=0;k<=r;k++)P[k]=min({k<=s?k*s-ch(k+1):ch(s),ch(s)-(r-k)*L,k*cap})-k*L;return P;}
int weighted(const V &v,const V &P){int z=0;for(int j=0;j<r;j++)z+=v[j]*(P[j+1]-P[j]);return z;}
int bound(const V&v, V lower, V P){/* lower is nonincreasing: f and support degree increase with w, P(k)/k and Q(k)/k decrease with k. */int z=0;for(int j=0;j<r;j++){z+=lower[j];if(z>P[j+1])return -1000000;}for(int j=r-1;j>=0;j--)P[j]=min(P[j],P[j+1]-lower[j]);return weighted(v,P);}
int degree(int i){int need=ww[i],s=0,k=0;while(s<need&&k<r)s+=min(w[i]-1,w[k++]-1);return s<need?r+1:max(k,w[i]-1);}
// Count bounds for a single slack coordinate: for t=1..U, the number
// of entries at least t must fit all prefixes and all mandatory order statistics.
struct Limits{V l{},h{}; bool ok=true;};
Limits lim(const V& low,const V&P,int U){Limits out;if(low[0]>U){out.ok=false;return out;}V pref{},suffix{};for(int i=0;i<r;i++){pref[i+1]=pref[i]+low[i];if(pref[i+1]>P[i+1]){out.ok=false;return out;}}suffix[r]=P[r]-pref[r];for(int i=r-1;i>=0;i--)suffix[i]=min(P[i]-pref[i],suffix[i+1]);for(int t=1;t<=U;t++){int l=0;while(l<r&&low[l]>=t)l++;out.l[t]=out.h[t]=l;for(int k=l+1;k<=r;k++){int add=(k-l)*t-(pref[k]-pref[l]);if(add>suffix[k])break;out.h[t]=k;}}return out;}
bool allowed(int a,int b){return (a==r||deg[a]<=b)&&(b==r||deg[b]<=a)&&sp[a]+sp[b]>=sp[r];}
// New paired U/V thresholds. Independent level relaxations, with separate
// budget prices and weights, retain directional asymmetry lost by summing u+v.
bool split(const Row& R,const V&la,const V&lx){auto A=lim(la,R.P,R.U),X=lim(lx,R.Q,R.U);if(!A.ok||!X.ok)return false;
 V mb{};int j=r;for(int a=0;a<=r;a++){while(j>0&&allowed(a,j-1))--j;mb[a]=allowed(a,j)?j:r+1;}
 struct Level{int al,ah,bl,bh;};vector<Level> levels;int au=0,bv=0;const int K=R.P[r],L=R.Q[r];
 for(int t=1;t<=H;t++){int s=H+1-t;int al=t<=R.U?A.l[t]:0,ah=t<=R.U?A.h[t]:0,bl=s<=R.U?X.l[s]:0,bh=s<=R.U?X.h[s]:0;
  if(mb[ah]>bh)return false;while(mb[al]>bh)al++;au+=al;bv+=max(bl,mb[ah]);levels.push_back({al,ah,bl,bh});}
 // U<=14. Levels above H have no cross constraint.
 if(R.U>H){au+=A.l[H+1];bv+=X.l[H+1];}
 if(au>K||bv>L)return false;
 auto eval=[&](int mode,int pa,int pb){int z=pa*K+pb*L;int peak=0;while(peak<r&&(mode>0?ww[peak]:0)>=pb)peak++;
  auto val=[&](int a,int b){return (mode>=0&&mode!=1?wp[a]:0)+(mode>0?sp[a]+sp[b]:0)-pa*a-pb*b;};
  for(auto q:levels){int best=-1000000;for(int a=q.al;a<=q.ah;a++){int bl=max(q.bl,mb[a]);if(bl>q.bh)continue;int b=clamp(peak,bl,q.bh);best=max(best,val(a,b));}z+=best;}
  if(R.U>H){int best=-1000000;for(int a=A.l[H+1];a<=A.h[H+1];a++)best=max(best,val(a,0));z+=best;best=-1000000;for(int b=X.l[H+1];b<=X.h[H+1];b++)best=max(best,val(0,b));z+=best;}return z;};
 for(int pa=0;pa<=2;pa++)for(int pb=0;pb<=2;pb++)if((pa||pb)&&eval(-1,pa,pb)<0)return false;
 static constexpr int prices[]={0,1,2,4,6,8,12,16,24,32,48,64,96,120};
 for(int mode=0;mode<3;mode++){int req=(mode!=1?R.req:0)+(mode!=0?H*sp[r]:0);
  for(int pa:prices)for(int pb:prices){if(pa>w[0]+(mode!=0?ww[0]:0)||pb>(mode!=0?ww[0]:w[0]))continue;if(eval(mode,pa,pb)<req)return false;}}
 return true;
}
bool subadd(){V c{};for(int i=0;i<r;i++)c[w[i]]++;for(int i=N-1;i>=1;i--)c[i]+=c[i+1];for(int a=2;a<N;a++)for(int b=max(a,N+1-a);b<N;b++)if(c[a]+c[b]>c[a+b-N])return false;return true;}
long long subpass=0;
void test(){++leaves;if(!subadd())return;++subpass;sp[0]=wp[0]=0;for(int i=0;i<r;i++){ww[i]=ch(w[i]);lo[i]=f(w[i]);sp[i+1]=sp[i]+ww[i];wp[i+1]=wp[i]+w[i];}
 bool initialized=false;for(auto &R:rows){if(weighted(w,R.P)<R.req)continue;int ma=bound(w,lo,R.P);if(ma<R.req)continue;int mx=bound(w,lo,R.Q);if(mx<0)continue;int a=bound(ww,lo,R.P),b=bound(ww,lo,R.Q);if(a+b<H*sp[r])continue;++R.base;
 if(!initialized){for(int i=0;i<r;i++)deg[i]=degree(i);initialized=true;}if(deg[0]>r)continue;
 V la{},lx{};bool ok=true;for(int i=0;i<r;i++){int k=deg[i];la[i]=max(lo[i],k?H-R.Q[k]/k:0);lx[i]=max(lo[i],k?H-R.P[k]/k:0);if(la[i]>R.U||lx[i]>R.U){ok=false;break;}}
 if(!ok||bound(w,la,R.P)<R.req||bound(w,lx,R.Q)<0||bound(ww,la,R.P)+bound(ww,lx,R.Q)<H*sp[r])continue;
 V both{},T{};for(int i=0;i<r;i++)both[i]=max(la[i]+lx[i],w[i]>N/2?H:0);for(int i=0;i<=r;i++)T[i]=R.P[i]+R.Q[i];if(bound(ww,both,T)<H*sp[r]||bound(w,both,T)<R.req)continue;
 ++R.degree;
 if(!split(R,la,lx))continue;
 ++R.cover;R.minw=min(R.minw,w[0]);R.maxw=max(R.maxw,w[0]);
 }
}
void enumerate(int i,int rem,int top){int left=r-i;if(!left){if(!rem)test();return;}int low=(rem+left-1)/left;if(i==0)low=max(low,minW);int j=i+1;int cap=j<=N?j*N-ch(j+1):PAIRS;int hi=min({top,rem-left+1,cap-(PAIRS-rem)});for(int x=hi;x>=low;x--){w[i]=x;enumerate(i+1,rem-x,x);}}
int main(int argc,char**argv){r=argc>1?atoi(argv[1]):29;minW=argc>2?atoi(argv[2]):1;maxW=argc>3?atoi(argv[3]):N-1;assert(16<=r&&r<=29&&1<=minW&&minW<=maxW&&maxW<=16);for(int m=N;m<=24;m++){int x=m+H,L=m-N+2,U=2*N-3-m;Row R{};R.m=m;R.L=L;R.U=U;R.P=prefix(m,L,N-1);R.Q=prefix(x,m-2,2*N-5);R.req=M(N*(m-1),x)-PAIRS*L;if(*min_element(R.P.begin(),R.P.begin()+r+1)<0||*min_element(R.Q.begin(),R.Q.begin()+r+1)<0)continue;rows.push_back(R);}enumerate(0,PAIRS,maxW);cout<<"r="<<r<<" W="<<minW<<".."<<maxW<<" leaves="<<leaves<<" subpass="<<subpass<<"\n";for(auto R:rows)cout<<R.m<<","<<R.base<<","<<R.degree<<","<<R.cover<<","<<R.minw<<","<<R.maxw<<"\n";}
