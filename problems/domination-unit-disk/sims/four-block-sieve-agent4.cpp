// Exact enumeration with prime-power, logarithmic moment, and Newton filters.
// C++17; g++ -O3 -fopenmp four-block-sieve.cpp -o sieve
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using I=long long; using Q=__int128_t; using A=array<int,4>; using W=array<int,5>;
struct Hash { size_t operator()(const A&a)const {size_t h=0; for(int x:a) h=h*1000003+x;return h;} };
int N;
vector<vector<pair<int,int>>> fac;
I mod(I a,I q){a%=q;return a<0?a+q:a;}
I powmod(I a,I n,I q){I b=1;while(n){if(n&1)b=b*a%q;a=a*a%q;n/=2;}return b;}
int ipow(int p,int e){int a=1;while(e--)a*=p;return a;}
struct Irreg {
 int q,k; vector<I> c,inv; vector<vector<I>> pows;
 Irreg(int qq,int kk):q(qq),k(kk),c(kk+1),inv(2*kk+2),pows(N+1,vector<I>(kk+1)){
  vector<I> fact(2*k+2,1), B(2*k+1);B[0]=1;
  for(int j=1;j<=2*k+1;j++){fact[j]=fact[j-1]*j%q;inv[j]=powmod(j,q-2,q);}
  for(int m=1;m<=2*k;m++){
   I s=0;for(int j=0;j<m;j++) s=(s+fact[m+1]*powmod(fact[j]*fact[m+1-j]%q,q-2,q)%q*B[j])%q;
   B[m]=mod(-s*inv[m+1],q);
  }
  for(int j=1;j<=k;j++) c[j]=B[2*j]*inv[2*j]%q*powmod(fact[2*j],q-2,q)%q;
  assert(c[k]==0);
  for(int x=0;x<=N;x++){pows[x][0]=1;for(int j=1;j<=k;j++)pows[x][j]=pows[x][j-1]*((I)x*x%q)%q;}
 }
 bool pass(int b,int T,const A&p,I v)const{
  I R=mod(v,q)*inv[12]%q; if(!R)return true;
  I C[16]={},a[16]={1},f[16]={1},L[16]={};
  for(int j=1;j<k;j++){I s=-pows[b][j]-pows[T][j];for(int x:p)s+=pows[x][j];C[j]=mod(s,q)*c[j]%q;}
  for(int j=1;j<k;j++){I s=0;for(int h=1;h<=j;h++)s=(s+h*C[h]*a[j-h])%q;a[j]=s*inv[j]%q;}
  for(int j=1;j<=k;j++)f[j]=R*a[j-1]%q;
  for(int j=1;j<=k;j++){I s=0;for(int h=1;h<j;h++)s=(s+h*L[h]*f[j-h])%q;L[j]=mod(f[j]-s*inv[j],q);}
  return L[k]==0;
 }
};
vector<Irreg> irregular;
bool family(int b,A p){
 int m=accumulate(p.begin(),p.end(),0);
 auto eq=[&](A a){sort(a.begin(),a.end());return a==p;};
 // A m=3u+4v, B m=3u+4v, C m=5u+3v, D m=5u+4v
 if(m>3*b&&(m-3*b)%4==0){int v=(m-3*b)/4;if(eq({b,v,b+v,b+2*v}))return true;}
 if(b%2==0){int v=b/2;if(m>4*v&&(m-4*v)%3==0){int u=(m-4*v)/3;if(eq({u,v,u+v,u+2*v}))return true;}}
 if(m>5*b&&(m-5*b)%3==0){int v=(m-5*b)/3;if(eq({2*b,v,b+v,2*b+v}))return true;}
 if(m>5*b&&(m-5*b)%4==0){int v=(m-5*b)/4;if(eq({b,v,b+v,3*b+2*v}))return true;}
 return false;
}
bool newton(int b,int T,const A&p){
 int n=b+T;vector<int>a(n+1);a[0]=a[n]=1;
 // cancellation at b,T; nonempty proper subsets only.
 for(int mask=1;mask<15;mask++){int e=b;for(int j=0;j<4;j++)if(mask>>j&1)e+=p[j];a[e]+=(__builtin_popcount((unsigned)mask)&1)?-1:1;}
 vector<pair<int,int>> terms;for(int j=1;j<=n;j++)if(a[j])terms.emplace_back(j,a[j]);
 vector<int>s(3*n+1);
 for(int j=1;j<=3*n;j++){
  I z=0;for(auto [e,c]:terms){if(e>=j){if(e==j)z-=I(j)*c;break;}z-=I(c)*s[j-e];}
  if(z>n||z< -n)return false;s[j]=int(z);
 }
 return true;
}
struct Counts { I tuples=0,primitive=0,distinct=0,nonfamily=0,mom=0,irr=0,pass=0; Counts& operator+=(const Counts&z){tuples+=z.tuples;primitive+=z.primitive;distinct+=z.distinct;nonfamily+=z.nonfamily;mom+=z.mom;irr+=z.irr;pass+=z.pass;return *this;} };
bool moments(int b,int T,const A&p,I v){
 I c1=mod(-I(b)*b-I(T)*T,72),c2=mod(-powmod(b,4,72)-powmod(T,4,72),72),c3=mod(-powmod(b,6,72)-powmod(T,6,72),72);
 for(int x:p){c1=(c1+I(x)*x)%72;c2=(c2+powmod(x,4,72))%72;c3=(c3+powmod(x,6,72))%72;}
 I u=v%72;
 if(mod(7*u*(15*c1*c1-60*c1*u-6*c2+40*u*u),8))return false;
 if(mod(5*u*(-35*c1*c1*c1+420*c1*c1*u+42*c1*c2-840*c1*u*u-84*c2*u-16*c3+420*u*u*u),18))return false;
 return true;
}
// All allocation tuples satisfy moduli product = bT/gcd(bT,12).
// For primes >=5 put max valuation on one coordinate, min on a distinct one.
// For 2,3 enumerate weak compositions of remaining valuation.
vector<A> allocations(int b,int T){
 int m=T-b;map<int,pair<int,int>> g;
 for(auto [p,e]:fac[b])g[p].first=e;for(auto [p,e]:fac[T])g[p].second=e;
 vector<pair<int,vector<A>>> opts;
 for(auto [p,uv]:g){auto [u,v]=uv;if(u<v)swap(u,v);vector<A> o;
  if(p>=5){A a={1,1,ipow(p,v),ipow(p,u)};do{o.push_back(a);}while(next_permutation(a.begin(),a.end()));}
  else{int e=max(0,u+v-(p==2?2:1));if(!e)continue;
   for(int a=0;a<=e;a++)for(int c=0;c<=e-a;c++)for(int d=0;d<=e-a-c;d++)o.push_back({ipow(p,a),ipow(p,c),ipow(p,d),ipow(p,e-a-c-d)});
  }
  opts.emplace_back(ipow(p,u),move(o));
 }
 sort(opts.begin(),opts.end(),[](auto&a,auto&b){return a.first>b.first;});
 vector<A> s={{1,1,1,1}};
 for(auto &[p,o]:opts){vector<A> t;
  for(auto a:s)for(auto x:o){A z;I sum=0;bool ok=true;for(int j=0;j<4;j++){I w=I(a[j])*x[j];if(w>m){ok=false;break;}z[j]=int(w);sum+=w;}if(!ok||sum>m)continue;sort(z.begin(),z.end());t.push_back(z);}
  sort(t.begin(),t.end());t.erase(unique(t.begin(),t.end()),t.end());s=move(t);if(s.empty())break;
 }
 return s;
}
I egcd(I a,I b,I &x,I&y){if(!b){x=1;y=0;return a;}I u,v,g=egcd(b,a%b,u,v);x=v;y=u-(a/b)*v;return g;}
void handle(int b,int T,Counts&cnt,vector<W>&out){
 int m=T-b;auto mods=allocations(b,T);if(mods.empty())return;
 unordered_set<A,Hash> seen;
 auto test=[&](A p){cnt.tuples++;if(gcd(b,gcd(gcd(p[0],p[1]),gcd(p[2],p[3])))!=1)return;cnt.primitive++;sort(p.begin(),p.end());if(!seen.insert(p).second)return;cnt.distinct++;if(family(b,p))return;cnt.nonfamily++;
  Q num=12;for(int x:p)num*=x;I den=I(b)*T;assert(num%den==0);I v=I(num/den);
  if(!moments(b,T,p,v))return;cnt.mom++;
  for(auto&f:irregular)if(!f.pass(b,T,p,v))return;cnt.irr++;
  if(!newton(b,T,p))return;cnt.pass++;out.push_back({b,p[0],p[1],p[2],p[3]});
 };
 for(auto a:mods){auto [d1,d2,d3,d4]=a;I x,y;I g=egcd(d2,d1,x,y),period=d1/g,inv=mod(x,period);
  for(int z4=d4;z4<=m-d1-d2-d3;z4+=d4){
   int hi3=m-d1-d2-z4;if(d3==d4)hi3=min(hi3,z4);
   for(int z3=d3;z3<=hi3;z3+=d3){
    int R=m-z4-z3;if(R%g)continue;
    int lo=1,hi=(R-d1)/d2;if(d2==d3)hi=min(hi,z3/d2);if(d1==d2)lo=max(lo,(R+2*d2-1)/(2*d2));
    I k0=mod(I(R/g)*inv,period);I k=lo+mod(k0-lo,period);
    for(;k<=hi;k+=period){int z2=int(k*d2);test({R-z2,z2,z3,z4});}
   }
  }
 }
}
int main(int argc,char**argv){
 N=argc>1?stoi(argv[1]):200;int blo=argc>2?stoi(argv[2]):1,bhi=argc>3?stoi(argv[3]):(N-4)/2;
 fac.resize(N+1);for(int p=2;p<=N;p++)if(fac[p].empty())for(int x=p;x<=N;x+=p){int e=0,t=x;while(t%p==0){e++;t/=p;}fac[x].push_back({p,e});}
 irregular.emplace_back(691,6);irregular.emplace_back(3617,8);irregular.emplace_back(43867,9);irregular.emplace_back(283,10);irregular.emplace_back(617,10);
 Counts total;vector<W> all;
 #pragma omp parallel
 {
 Counts local;vector<W> out;
 #pragma omp for schedule(dynamic,1)
 for(int b=blo;b<=bhi;b++)for(int T=b+4;T<=N-b;T++)handle(b,T,local,out);
 #pragma omp critical
 {total+=local;all.insert(all.end(),out.begin(),out.end());}
 }
 sort(all.begin(),all.end());
 for(auto w:all){for(int i=0;i<5;i++)cout<<w[i]<<(i==4?'\n':' ');}
 cerr<<"N="<<N<<" b="<<blo<<".."<<bhi<<" allocated="<<total.tuples<<" primitive="<<total.primitive<<" unique="<<total.distinct<<" nonfamily="<<total.nonfamily<<" moments="<<total.mom<<" irregular="<<total.irr<<" newton="<<total.pass<<"\n";
}
