// Exact independent diagnostics for sharp finite-n deletion sensitivity.
// Enumerates every naturally labelled transitive predecessor-mask poset n<=7.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long; using wide=__int128_t;
struct Result {ll e; vector<ll> rank,forward,backward;};
Result calc(const vector<int>& pre,int mask){
 int n=pre.size(),M=1<<n;vector<ll> f(M),b(M),r(n); f[0]=1;
 for(int s=0;s<M;s++)if(!(s&~mask)&&f[s])for(int j=0;j<n;j++)if((mask>>j&1)&&!(s>>j&1)&&!(pre[j]&mask&~s))f[s|1<<j]+=f[s];
 b[mask]=1;for(int s=mask;;s=(s-1)&mask){if(f[s])for(int j=0;j<n;j++)if((mask>>j&1)&&!(s>>j&1)&&!(pre[j]&mask&~s)){int ss=s|1<<j;b[s]+=b[ss];r[j]+=f[s]*b[ss]*(__builtin_popcount((unsigned)s)+1);}if(!s)break;}
 assert(b[0]==f[mask]); return {f[mask],r,f,b};
}
int n;vector<int> pre;ll count_posets=0,count_cuts=0,count_pairs=0,count_eq=0;
bool upper_structure(int x,int y,const vector<int>& suc){
 int full=(1<<n)-1, I=full&~((1<<x)|pre[x]|suc[x]);
 if(pre[x]||__builtin_popcount((unsigned)I)!=1||(I>>y&1))return false;
 int z=__builtin_ctz((unsigned)I);
 if(pre[z]||suc[z])return false;
 int A=full&~((1<<x)|I|(1<<y));
 return (suc[y]&A)==A;
}
void test(){
 int full=(1<<n)-1,m=n-1;auto P=calc(pre,full);vector<int> suc(n);for(int j=0;j<n;j++)for(int i=0;i<n;i++)if(pre[j]>>i&1)suc[i]|=1<<j;
 ++count_posets;
 for(int x=0;x<n;x++){
  ++count_cuts;int mask=full^(1<<x),D=pre[x],U=suc[x],I=mask&~(D|U);auto Q=calc(pre,mask);ll p=P.e,q=Q.e,l=0,l2=0,u=0,u2=0;
  if(!U){u=m*q;u2=m*m*q;}
  for(int s=mask;;s=(s-1)&mask){if(Q.forward[s])for(int j=0;j<n;j++)if((mask>>j&1)&&!(s>>j&1)&&!(pre[j]&mask&~s)){
    int ss=s|1<<j,r=__builtin_popcount((unsigned)s)+1;ll w=Q.forward[s]*Q.backward[ss];
    if((D>>j&1)&&(ss&D)==D&&(s&D)!=D){l+=r*w;l2+=r*r*w;}
    if((U>>j&1)&&!(s&U)){u+=(r-1)*w;u2+=(r-1)*(r-1)*w;}
   }if(!s)break;}
  ll a=P.rank[x]-p, alpha=a*q-l*p,beta=u*p-a*q;
  assert((p==q)==(I==0));assert(u-l==p-q&&alpha>=0&&beta>=0&&alpha+beta==p*(p-q));
  wide vl=(wide)l2*q-(wide)l*l,vu=(wide)u2*q-(wide)u*u;
  assert(vu-vl==2*(wide)a*q-(wide)p*(u+l));
  assert(vl*p<=(wide)alpha*l); assert(vu*p<=(wide)beta*(m*q-u));
  assert((wide)alpha*(n*q-l+p)<=(wide)p*(n*q-l)*(p-q));
  assert((wide)beta*(u+q+p)<=(wide)p*(u+q)*(p-q));
  assert((wide)n*alpha<=(wide)(n-1)*p*(p-q));assert((wide)n*beta<=(wide)(n-1)*p*(p-q));
  for(int y=0;y<n;y++)if(y!=x){
   ++count_pairs;ll d=P.rank[y]*q-Q.rank[y]*p;wide den=(wide)p*q;
   wide t=(wide)(n-2)*p*(p-q);
   assert((wide)n*d>=-t&&(wide)n*d<=n*den+t);
   if(p>q&&n>=3){bool eq=(wide)n*d==n*den+t;assert(eq==upper_structure(x,y,suc));if(eq)++count_eq;}
   // Dual lower equality is checked on the isomorphic reverse naturally labelled poset elsewhere.
  }
 }
}
void go(int i){if(i==n){test();return;}for(int p=0;p<1<<i;p++){bool ok=true;for(int j=0;j<i;j++)if((p>>j&1)&&(pre[j]&~p)){ok=false;break;}if(ok){pre[i]=p;go(i+1);}}}
int main(){for(n=2;n<=7;n++){pre.assign(n,0);go(0);cout<<"n<="<<n<<" posets="<<count_posets<<" cuts="<<count_cuts<<" pairs="<<count_pairs<<" upper equalities R>1,n>=3="<<count_eq<<endl;}assert(count_posets==101658&&count_pairs==4202362);}
