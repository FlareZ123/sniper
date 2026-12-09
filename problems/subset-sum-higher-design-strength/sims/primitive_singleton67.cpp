/* Exact finite remainder of A67's primitive semiprime singleton theorem.
   g++ -O3 -std=c++17 primitive_singleton67.cpp -o check && ./check
   No third-party dependencies, floating point, or sampled profiles. */
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdint>
#include <vector>
using ll=long long;
bool prime(int x){if(x<2)return false;for(int d=2;d*d<=x;d++)if(x%d==0)return false;return true;}
ll fl(ll x,ll d){ll q=x/d,r=x%d;return q-(r<0);}
ll ce(ll x,ll d){return -fl(-x,d);}
int mod(ll x,int d){int r=x%d;return r<0?r+d:r;}
struct Raw {
 int p,q,n,k;std::vector<int> all,even,odd;
 Raw(int p,int q,int k):p(p),q(q),n(p*q),k(k),all(k+1),even(k+1),odd(k+1){
  for(int t=1;t<=k;t++){int ok=t%p!=0&&t%q!=0;all[t]=all[t-1]+ok;even[t]=even[t-1]+ok*(t%2==0);odd[t]=odd[t-1]+ok*(t%2==1);}
 }
 int pref(int hi,int parity) const{if(hi<=0)return 0;return parity==2?all[hi]:parity?odd[hi]:even[hi];}
 int interval(int lo,int hi,int parity) const{lo=std::max(lo,1);hi=std::min(hi,k);return lo>hi?0:pref(hi,parity)-pref(lo-1,parity);}
 int small(int b,int x,int y) const{
  if(y<0)return small(b,-x,-y);
  int low=-k,high=std::max(1,y)*k;
  ll zlo=ce(low-x,b),zhi=fl(high-x,b);int ans=0;
  for(ll z=zlo;z<=zhi;z++){
   int X=x+z*b,par=mod(X-k,2);
   if(y==0)ans+=interval(1,k-std::abs(X),par);
   else if(y>=2){int lo=ce(X-k,y-1),hi=fl(X+k,y+1);
    if(y%2==0)ans+=interval(lo,hi,par);else if(!par)ans+=interval(lo,hi,2);
   }else assert(false);
  }
  return ans;
 }
 int direct(int b,int x,int y) const{
  // h-j=k-t-2j; j determined mod odd b and ranges 0..k-t.
  int ans=0,iv=(b+1)/2;
  for(int t=1;t<=k;t++)if(t%p&&t%q){int j=mod(1LL*(t*y+k-t-x)*iv,b);if(j<=k-t)ans+=1+(k-t-j)/b;}
  return ans;
 }
 ll total() const{ll z=0;for(int t=1;t<=k;t++)z+=all[t];return z;}
 ll value(int x,int y,ll T) const{return 1LL*n*small(n,x,y)-1LL*p*small(p,x,y)-1LL*q*small(q,x,y)+T;}
};
int main(){ll ord=0,ks=0,xs=0,shortxs=0,after0=0,after2=0,afterm2=0,after3=0,after4=0,final=0,checks=0;int maxn=0,maxk=0,maxq=0;
for(int p=5;p<2000;p+=2)if(prime(p))for(int q=p+2;q<2000;q+=2)if(prime(q)){
 ll n=1LL*p*q,M=1LL*p*p+1LL*q*q,K=(n-3)/2;
 // Analytic exclusion of k>=q when q>5R/8+198 and n/32>7R/16+134.
 // First inequality implies q>198, so the positivity lemma applies.
 if(8*q*n>5*M+1584*n && n*n>14*M+4288*n)continue;
 bool seen=false;
 for(ll k=q;k<=K;k++){
  if(k>=112&&(16*k*n-32*k*k>5*M+1584*n || 8*k*k>7*M+2144*n))continue;
  ll lo=0,hi=(n-1)/2;
  if(k>=112){lo=std::max({0LL,ce(4*n*k-4*k*k-M-120*n,4*n),ce(24*k*k-8*n*k-3*M-1344*n,8*n)});hi=std::min({k-1,fl(4*n*k-4*k*k+M+120*n,4*n),fl(24*k*k-8*n*k+3*M+1344*n,8*n)});}
  if(lo>hi)continue;
  seen=true;ks++;xs+=hi-lo+1;if(k<112)shortxs+=hi-lo+1;maxk=std::max(maxk,(int)k);
  Raw R(p,q,k);ll T=R.total();
  for(int x=lo;x<=hi;x++){
   // Exact row-column correction equals c0+c1 at every complete y.
   ll C=R.value(x,0,T);if(C<-4*k||C>4*k)continue;after0++;
   if(R.value(x,2,T)!=C)continue;after2++;
   if(R.value(x,-2,T)!=C)continue;afterm2++;
   if(R.value(x,3,T)!=C)continue;after3++;
   // y=4 can be a deleted coordinate when p=5; test only if complete.
   if(p>5 && R.value(x,4,T)!=C)continue;after4++;
   // Independent direct exact test of every complete small y.
   bool ok=true;
   for(int y=-12;y<=12;y++)if(mod(y,p)!=1&&mod(y,p)!=p-1&&mod(y,q)!=1&&mod(y,q)!=q-1){
    ll D=n*R.direct(n,x,y)-p*(ll)R.direct(p,x,y)-q*(ll)R.direct(q,x,y)+T;
    if(D!=C){ok=false;break;}
   }
   if(!ok)continue;
   // The sum of deleted spikes is an exact mixed rectangle contrast.
   int a=-1;while(mod(a,q)!=1)a+=p;int b=-a;
   ll actual=R.direct(n,x,-1)+R.direct(n,x,1)-R.direct(n,x,a)-R.direct(n,x,b);
   if(actual!=C)continue;
   // Full matrix additive except two spikes, direct integer test.
   std::vector<int> V(n);for(int y=0;y<n;y++)V[y]=R.direct(n,x,y);
   for(int y=0;y<n;y++){
    if(y==1||y==n-1)continue;
    int a0=y;while(a0%q)a0=(a0+p)%n;
    int b0=mod(y-a0,n);
    if(V[y]!=V[a0]+V[b0]-V[0]){ok=false;break;}
   }
   if(!ok)continue;
   printf("SURVIVOR %d %d %lld %d C=%lld\n",p,q,k,x,C);final++;
  }
  // Deterministic independent interval/direct count comparison per size.
  int x=mod(19*k+7*p+q,n);
  for(int y:{0,2,-2,3,4})for(int b:{p,q,p*q}){assert(R.small(b,x,y)==R.direct(b,x,y));checks++;}
 }
 if(seen){ord++;maxn=std::max(maxn,(int)n);maxq=std::max(maxq,q);}
}
printf("orders %lld k %lld x %lld short %lld maxn %d maxk %d maxq %d\n",ord,ks,xs,shortxs,maxn,maxk,maxq);
printf("after0 %lld after2 %lld afterm2 %lld after3 %lld after4 %lld final %lld direct checks %lld\n",after0,after2,afterm2,after3,after4,final,checks);
return final!=0;
}
