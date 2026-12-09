// Exact cograph polynomial-profile enumeration through order 16.
// Compile g++ -O3 -std=c++17 cograph-octic-census-agent6.cpp -o census.
#include <array>
#include <vector>
#include <unordered_map>
#include <set>
#include <iostream>
#include <fstream>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int N=16;using P=array<uint16_t,N+1>;using I=vector<int>;using U=uint64_t;
struct Hash { size_t operator()(const P&p) const { U h=0x9e3779b97f4a7c15ULL;for(auto x:p)h^=U(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h; } };
vector<P> all[N+1];int binom[N+1][N+1]{};set<I> survivors;
int dg(U a){return a?63-__builtin_clzll(a):-1;}
U rem2(U a,U b){while(dg(a)>=dg(b))a^=b<<(dg(a)-dg(b));return a;}
U gcd2(U a,U b){while(b){U c=rem2(a,b);a=b;b=c;}return a;}
U div2(U a,U b){U q=0;while(dg(a)>=dg(b)){int d=dg(a)-dg(b);q|=U(1)<<d;a^=b<<d;}assert(!a);return q;}
U sq2(U a){U t=0;for(int i=0;a;i++,a>>=1)if(a&1)t|=U(1)<<(2*i);return t;}
bool pass2(const I&f){U a=0;for(int i=0;i<(int)f.size();i++)if(f[i]&1)a|=U(1)<<i;U t=2;for(int k=0;k<8;k++)t=rem2(sq2(t),a);t^=2;while(a!=1){U g=gcd2(a,t);if(g==1)return false;a=div2(a,g);}return true;}
void trim(I&a){while(!a.empty()&&!a.back())a.pop_back();}
int inv(int a,int p){for(int i=1;i<p;i++)if(a*i%p==1)return i;assert(false);return 0;}
I rem(I a,const I&b,int p){int d=b.size()-1,iv=inv(b.back(),p);for(int i=(int)a.size()-1;i>=d;i--){int t=a[i]*iv%p;for(int j=0;j<=d;j++)a[i-d+j]=(a[i-d+j]+p-t*b[j]%p)%p;}trim(a);return a;}
I gcd(I a,I b,int p){while(!b.empty()){I c=rem(a,b,p);a=b;b=c;}int iv=inv(a.back(),p);for(int &x:a)x=x*iv%p;return a;}
I mulmod(const I&a,const I&b,const I&f,int p){if(a.empty()||b.empty())return {};I c(a.size()+b.size()-1);for(int i=0;i<(int)a.size();i++)for(int j=0;j<(int)b.size();j++)c[i+j]=(c[i+j]+a[i]*b[j])%p;return rem(c,f,p);}
I powmod(I a,int k,const I&f,int p){I b={1};while(k){if(k&1)b=mulmod(b,a,f,p);a=mulmod(a,a,f,p);k>>=1;}return b;}
I divmod(I a,const I&b,int p){int d=b.size()-1;I q(a.size()-b.size()+1);for(int i=(int)a.size()-1;i>=d;i--){int t=a[i];q[i-d]=t;for(int j=0;j<=d;j++)a[i-d+j]=(a[i-d+j]+p-t*b[j]%p)%p;}for(int x:a)assert(!x);return q;}
bool pass(const I&f,int p){I a=f;for(int&x:a)x=(x%p+p)%p;I t={0,1};for(int k=0;k<8;k++)t=powmod(t,p,a,p);t.resize(max(t.size(),size_t(2)));t[1]=(t[1]+p-1)%p;trim(t);while(a.size()>1){I g=gcd(a,t,p);if(g.size()<2)return false;a=divmod(a,g,p);}return true;}
// Exact division by a monic polynomial. Degree <=16; 128-bit intermediates avoid overflow.
bool divide(I&a,const I&b){int d=b.size()-1,n=a.size()-1;if(n<d)return false;vector<__int128> r(a.begin(),a.end()),q(n-d+1);for(int i=n;i>=d;i--){q[i-d]=r[i];for(int j=0;j<=d;j++)r[i-d+j]-=q[i-d]*b[j];}for(auto x:r)if(x)return false;for(auto x:q)if(x>INT32_MAX||x<INT32_MIN)return false;a.assign(q.begin(),q.end());return true;}
void test(const P&f,int n){I q(f.begin(),f.begin()+n+1);while(q.size()>1&&q[0]==0)q.erase(q.begin());for(int j=2;j<=n;j+=2)while(divide(q,{j,1})){}while(divide(q,{1,3,1})){}if(q.size()<9||!pass2(q))return;for(int p:{3,5,7,11,13,17,19,23,29,31})if(!pass(q,p))return;survivors.insert(q);}
int main(int argc,char**argv){int limit=argc>1?stoi(argv[1]):16;assert(limit<=N);binom[0][0]=1;for(int n=1;n<=N;n++)for(int k=0;k<=n;k++)binom[n][k]=(k?binom[n-1][k-1]:0)+binom[n-1][k];P one{};one[1]=1;all[1]={one};
 for(int n=2;n<=limit;n++){unordered_map<P,bool,Hash> seen;int conn=0;
  for(int a=1;a<=n/2;a++){int b=n-a;for(int i=0;i<(int)all[a].size();i++)for(int j=(a==b?i:0);j<(int)all[b].size();j++){const P&u=all[a][i],&v=all[b][j];P J{},U{};for(int k=1;k<=n;k++)J[k]=binom[n][k]-binom[a][k]-binom[b][k]+u[k]+v[k];auto [it,neww]=seen.try_emplace(J,true);if(neww||!it->second){it->second=true;conn++;test(J,n);}for(int k=0;k<=a;k++)for(int l=0;l<=b;l++)U[k+l]+=int(u[k])*v[l];seen.try_emplace(U,false);}}
  all[n].reserve(seen.size());for(auto&v:seen)all[n].push_back(v.first);cerr<<n<<" profiles "<<all[n].size()<<" connected "<<conn<<" survivors "<<survivors.size()<<'\n';
 }
 for(auto&f:survivors){for(int x:f)cout<<x<<' ';cout<<'\n';}
}
