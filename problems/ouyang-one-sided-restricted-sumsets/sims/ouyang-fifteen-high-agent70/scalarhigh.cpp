#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using V=vector<int>;
int ch(int x){return x*(x-1)/2;}
int M(int a,int k){return k*ch(a/k)+(a%k)*(a/k);}
int f(int w){int z=0;for(int t=1;t<=w;t++)z=max(z,w+2-t-2*w/t);return z;}
V prefix(int s,int r,int L,int cap){V P(r+1);for(int k=0;k<=r;k++)P[k]=min({k<=s?k*s-ch(k+1):ch(s),ch(s)-(r-k)*L,k*cap})-k*L;return P;}
int weighted(const V&w,const V&P){int v=0;for(int j=0;j<(int)w.size();j++)v+=w[j]*(P[j+1]-P[j]);return v;}
int bound(const V&w,V lo,V P){sort(lo.rbegin(),lo.rend());int v=0;for(int j=0;j<(int)w.size();j++){v+=lo[j];if(v>P[j+1])return -1;}for(int j=(int)w.size()-1;j>=0;j--)P[j]=min(P[j],P[j+1]-lo[j]);return weighted(w,P);}
struct Stats{long long hist=0,basic=0,degree=0,cover=0,sorted=0;int minW=99;};
int r,m,p,capA,capX;V P,Q,loA,loX;int reqA,reqX;Stats S;
int supportDegree(int i,const V&w){int need=ch(w[i]),s=0,k=0;while(s<need&&k<r)s+=min(w[i]-1,w[k++]-1);return s<need?r+1:max(k,w[i]-1);}
// A distinct combined-slack threshold relaxation using sorted t=u+v.
// Each t edge sum is >=22; low rows can send mass only to sufficiently high rows.
bool combined(const V&w,const V&ww,const V&deg,const V&la,const V&lx){
 V R(r+1),W(r+1),S(r+1),ell(r);for(int i=0;i<r;i++){R[i+1]=P[i+1]+Q[i+1];W[i+1]=W[i]+w[i];S[i+1]=S[i]+ww[i];ell[i]=max(la[i]+lx[i],w[i]>7?11:0);}sort(ell.rbegin(),ell.rend());
 int K=R[r],base=0;V pref(r+1);for(int i=0;i<r;i++){pref[i+1]=pref[i]+ell[i];if(pref[i+1]>R[i+1])return false;}
 int U=capA-(m-13)+capX-(m-2);if(ell[0]>U)return false;
 V l(25),h(25);for(int t=1;t<=24;t++){for(int x:ell)l[t]+=x>=t;h[t]=l[t];if(t>U){if(l[t])return false;continue;}for(int k=l[t]+1;k<=r;k++){bool ok=true;int add=0;for(int j=0;j<r;j++){if(j<k)add+=max(0,t-ell[j]);if(pref[j+1]+add>R[j+1]){ok=false;break;}}if(!ok)break;h[t]=k;}}
 auto cover=[&](int a,int b){return (a==r||deg[a]<=b)&&(b==r||deg[b]<=a)&&S[r]-S[a]<=S[b];};
 // Pair thresholds t and 23-t. Upward-closed cover; propagate with the count caps.
 for(int t=1;t<=11;t++){int q=23-t;while(l[t]<=h[t]&&!cover(l[t],h[q]))++l[t];while(l[q]<=h[q]&&!cover(h[t],l[q]))++l[q];if(l[t]>h[t]||l[q]>h[q])return false;}
 for(int t=23;t<=24;t++)base+=l[t];
 vector<vector<pair<int,int>>> pairs(11);int cost=base;for(int t=1;t<=11;t++){int q=23-t,least=1000000;for(int a=l[t];a<=h[t];a++)for(int b=l[q];b<=min(a,h[q]);b++)if(cover(a,b)){pairs[t-1].push_back({a,b});least=min(least,a+b);}if(least==1000000)return false;cost+=least;}if(cost>K)return false;
 // Weighted threshold sum is additive. Lagrange penalties yield exact integer upper bounds.
 for(int mode=0;mode<3;mode++){V Vp(r+1);for(int i=0;i<=r;i++)Vp[i]=(mode!=1?W[i]:0)+(mode!=0?S[i]:0);int req=(mode!=1?reqA+reqX:0)+(mode!=0?11*S[r]:0);
  for(int pen=0;pen<=Vp[1];pen+=(pen<10?1:3)){int v=pen*K;for(int t=23;t<=24;t++){int best=-1000000;for(int a=l[t];a<=h[t];a++)best=max(best,Vp[a]-pen*a);v+=best;}for(auto &ps:pairs){int best=-1000000;for(auto [a,b]:ps)best=max(best,Vp[a]+Vp[b]-pen*(a+b));v+=best;}if(v<req)return false;}}
 return true;
}
void test(const V&w){++S.hist;int v=0;V ww(r);for(int i=0;i<r;i++){ww[i]=ch(w[i]);v+=w[i];if(v>min(105-(r-i-1),(i+1<=15?(i+1)*15-ch(i+2):105)))return;}
 V lo(r);for(int i=0;i<r;i++)lo[i]=f(w[i]);
 if(bound(w,lo,P)<reqA||bound(w,lo,Q)<reqX||bound(ww,lo,P)+bound(ww,lo,Q)<11*accumulate(ww.begin(),ww.end(),0))return;++S.basic;
 V la(r),lx(r),deg(r);for(int i=0;i<r;i++){int k=supportDegree(i,w);if(k>r)return;deg[i]=k;la[i]=max(lo[i],k?11-Q[k]/k:0);lx[i]=max(lo[i],k?11-P[k]/k:0);if(la[i]>capA-(m-13)||lx[i]>capX-(m-2))return;}
 if(bound(w,la,P)<reqA||bound(w,lx,Q)<reqX||bound(ww,la,P)+bound(ww,lx,Q)<11*accumulate(ww.begin(),ww.end(),0))return;++S.degree;if(!combined(w,ww,deg,la,lx))return;++S.cover;S.minW=min(S.minW,w[0]);
}
void enumerate(V&w,int rem,int top){int left=r-w.size();if(!left){if(!rem)test(w);return;}int low=(rem+left-1)/left,i=w.size()+1;int hi=min({top,rem-left+1,(i<=15?i*15-ch(i+1):105)-(105-rem)});for(int x=hi;x>=low;x--){w.push_back(x);enumerate(w,rem-x,x);w.pop_back();}}
int main(int argc,char**argv){int a=argc>1?atoi(argv[1]):21,b=argc>2?atoi(argv[2]):25,top=argc>3?atoi(argv[3]):14,firstm=argc>4?atoi(argv[4]):15,lastm=argc>5?atoi(argv[5]):23;for(r=a;r<=b;r++)for(m=firstm;m<=lastm;m++){for(int type=0;type<=((m==16)?1:0);type++){p=type?125:251;int x=m+11,c=p-x;capA=type?m-1:14;capX=type?x-1:25;P=prefix(m,r,m-13,capA);Q=prefix(x,r,m-2,capX);if(*min_element(P.begin(),P.end())<0||*min_element(Q.begin(),Q.end())<0)continue;reqA=M(15*(m-1),x)-105*(m-13);reqX=M(15*(m-1),m)+M(15*12,p-m)-105*(m-2);if(reqA>weighted(V(r,14),P)||reqX>weighted(V(r,14),Q))continue;S=Stats{};V w;enumerate(w,105,top);cout<<r<<","<<m<<","<<type<<","<<S.hist<<","<<S.basic<<","<<S.degree<<","<<S.cover<<","<<S.minW<<endl;}}}
