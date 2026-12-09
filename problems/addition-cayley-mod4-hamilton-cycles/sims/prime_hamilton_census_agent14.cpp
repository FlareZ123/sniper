// Exact arithmetic and one-switch certificates for Beisegel 4.24, Agent14.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using i64=long long;
int mod(i64 a,int p){int b=a%p;return b<0?b+p:b;}
int fold(i64 a,int p){int b=mod(a,p);return min(b,p-b);}
// Agent37: compressed parity factor is Hamilton iff recurrence reaches (1,1).
bool plain(int r,int s,int k){
 if(r>s)swap(r,s);
 while(r<s){int d=s-r;if(k>=d)return false;int a=k+1,b=d-k-1;k=(r-1)%d;r=min(a,b);s=max(a,b);}
 return r==1;
}
vector<int> inverses(int p){vector<int>I(p);I[1]=1;for(int a=2;a<p;a++)I[a]=(int)(p-(i64)(p/a)*I[p%a]%p);return I;}
array<int,6> orbit(int p,int b,const vector<int>&I){return {b,p+1-b,I[b],p+1-I[b],I[p+1-b],p+1-I[p+1-b]};}
// Agent14: eight aligned gcd formulas, exact minimum forward/reverse cut lengths.
bool aligned(int r,int s,int m){
 if(r>s)swap(r,s); if(s<2*r||gcd(r,s)!=1)return false;
 int D=r+s,d=s-r;
 int nf=D+1,nr=2*D-r;
 for(int k=1;min(nf,nr)+D<=m+1;k++){
  int X=(m+k*r)%D;
  if(nf+D<=m+1){
   if(k%2==0){if(X==0&&gcd(d,r+1)==2)return true;if(X==d&&gcd(d,3*r-1)==2)return true;}
   else {if(X==r&&gcd(d,3*r+1)==2)return true;if(X==s&&gcd(d,r-1)==2)return true;}
  }
  if(nr+D<=m+1){
   if(k%2==0){if(X==r-1&&gcd(d,3*r-1)==2)return true;if(X==s-1&&gcd(d,r+1)==2)return true;}
   else {if(X==D-1&&gcd(d,r-1)==2)return true;if(X==d-1&&gcd(d,3*r+1)==2)return true;}
  }
  nf+=k%2?2*D-2*r:D;
  nr+=k%2?D:2*D-2*r;
 }
 return false;
}
struct DSU{
 vector<int> p,sz; vector<array<int,3>> history; int c;
 DSU(int n):p(n),sz(n,1),c(n){iota(p.begin(),p.end(),0);}
 int root(int x){while(p[x]!=x)x=p[x];return x;}
 void join(int x,int y){x=root(x);y=root(y);if(x==y)return;if(sz[x]<sz[y])swap(x,y);history.push_back({x,y,sz[x]});p[y]=x;sz[x]+=sz[y];c--;}
 void rollback(size_t z){while(history.size()>z){auto a=history.back();history.pop_back();p[a[1]]=a[1];sz[a[0]]=a[2];c++;}}
};
// Direct tagged folded edge generation for any odd-order triple.
vector<pair<int,int>> folded_edges(int p,int a,int b){
 int m=(p-1)/2;vector<pair<int,int>> E;
 for(int d:{fold(a,p),fold(b,p),fold(b-a,p)}){
  assert(d>0);
  for(int x=0;x+d<=m;x++)E.emplace_back(x,x+d);
  for(int h:{d,p-d})for(int x=max(1,h-m);2*x<h;x++)E.emplace_back(x,h-x);
 }
 assert((int)E.size()==3*m);return E;
}
// All t=0,...,m+1; active monochromatic edge intervals under parity XOR [i>=t].
int find_switch(int p,int a,int b){
 int m=(p-1)/2,L=m+2;auto E=folded_edges(p,a,b);
 int z=1;while(z<L)z*=2;
 vector<vector<pair<int,int>>> seg(2*z);vector<int> delta(L+1);
 auto add=[&](int l,int r,pair<int,int> e){ // half-open
  if(l>=r)return;delta[l]++;delta[r]--;
  for(l+=z,r+=z;l<r;l/=2,r/=2){if(l%2)seg[l++].push_back(e);if(r%2)seg[--r].push_back(e);}
 };
 for(auto e:E){auto [u,v]=e;assert(u<v);if((u-v)%2==0){add(0,u+1,e);add(v+1,L,e);}else add(u+1,v+1,e);}
 for(int t=1;t<L;t++)delta[t]+=delta[t-1];
 DSU d(m+1);
 auto dfs=[&](auto&&self,int node)->int{
  size_t mark=d.history.size();for(auto [x,y]:seg[node])d.join(x,y);
  int ans=-1;
  if(node>=z){int t=node-z;if(t<L&&delta[t]==m-1&&d.c==2)ans=t;}
  else {ans=self(self,2*node);if(ans<0)ans=self(self,2*node+1);}
  d.rollback(mark);return ans;
 };
 return dfs(dfs,1);
}
// Independent primal certificate: reconstruct actual edges by oriented face walks.
bool verify_switch(int p,int a,int b,int t){
 int c=mod((i64)(b-a)*((p+1)/2),p);vector<int> deg(p,0);DSU d(p);
 auto color=[&](int u){return (u+(u>=t))%2;};
 for(int j=0;j<3;j++)for(int v=0;v<p;v++){
  int sum=j==0?0:j==1?a:b,w=mod(sum-v,p);if(v>=w)continue;
  auto face=[&](int x){return fold(j==0?x-c:j==1?-x-c:x-a-c,p);};
  int x=face(v),y=face(w);assert(x!=y);
  if(color(x)!=color(y)){deg[v]++;deg[w]++;d.join(v,w);}
 }
 return d.c==1&&all_of(deg.begin(),deg.end(),[](int x){return x==2;});
}
// Enumerate all additive representatives with r<=s odd, r+s<=m.
template<class F> bool search_odd(int p,int b,const vector<int>&I,F pred){
 int m=(p-1)/2;auto O=orbit(p,b,I);sort(O.begin(),O.end());
 for(int k=0;k<6;k++){if(k&&O[k]==O[k-1])continue;int z=O[k]-1;
  for(int r=1;2*r<=m;r+=2){int s=mod((i64)r*z,p);if(s>=r&&s%2&&r+s<=m&&pred(r,s))return true;}
 }return false;
}
int main(int argc,char**argv){
 int maxp=argc>1?atoi(argv[1]):10000,minp=argc>2?atoi(argv[2]):5;
 vector<bool> prime(maxp+1,true);prime[0]=prime[1]=false;
 for(int i=2;i<=maxp/i;i++)if(prime[i])for(int j=i*i;j<=maxp;j+=i)prime[j]=false;
 i64 total=0,pcount=0,par=0,al=0,fixed=0,sw=0,fail=0,shortpar=0,extended=0;
 for(int p=5;p<=maxp;p+=4)if(p>=minp&&prime[p]){
  pcount++;auto I=inverses(p);int m=(p-1)/2;vector<int>rep(p),solved(p);
  for(int b=2;b<p;b++){auto O=orbit(p,b,I);rep[b]=*min_element(O.begin(),O.end());}
  // Fast first pass: short primitive pairs, then exhaustive per-orbit search.
  int B=min(m,(int)(4*sqrt((double)p)));
  for(int D=2;D<=B;D+=2)for(int r=1;2*r<=D;r+=2){int s=D-r,b=rep[1+mod((i64)s*I[r],p)];
   if(!solved[b]&&plain(r,s,(p-1)%D)){solved[b]=1;shortpar++;}
  }
  for(int b=2;b<p;b++)if(rep[b]==b){
   total++;
   if(solved[b]||search_odd(p,b,I,[&](int r,int s){return plain(r,s,(p-1)%(r+s));})){par++;continue;}
   if(search_odd(p,b,I,[&](int r,int s){return aligned(r,s,m);})){al++;continue;}
   // Agent5 exact constructive fixed-ratio bounds; optional accelerate (not needed for one-switch algorithm).
   bool ok=false;auto O=orbit(p,b,I);for(int z:O){if(z>=4&&((z%2==0&&p>=2LL*z*z+5)||(z%2&&p>=4LL*z*z-4LL*z+5))){ok=true;break;}}
   if(ok){fixed++;continue;}
   // Try normalized ratios first, then all nonzero scalings up to sign.
   int t=-1,A=0,C=0;
   for(int z:O){t=find_switch(p,1,z);if(t>=0){A=1;C=z;break;}}
   if(t<0)for(int a=1;a<=m;a++){int z=mod((i64)a*b,p);t=find_switch(p,a,z);if(t>=0){A=a;C=z;extended++;break;}}
   if(t>=0){assert(verify_switch(p,A,C,t));sw++;if(p<1000)cout<<"switch "<<p<<' '<<b<<" witness "<<A<<' '<<C<<' '<<t<<'\n';continue;}
   fail++;cout<<"FAIL "<<p<<' '<<b<<'\n';
  }
 }
 cout<<"range "<<minp<<".."<<maxp<<" primes="<<pcount<<" orbits="<<total<<" short-parity="<<shortpar<<" total-parity="<<par<<" aligned-only="<<al<<" fixed-bound="<<fixed<<" one-switch="<<sw<<" scaled-switch="<<extended<<" failures="<<fail<<'\n';
 return fail?1:0;
}
