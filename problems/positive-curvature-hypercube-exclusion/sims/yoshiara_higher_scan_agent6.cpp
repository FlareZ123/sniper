// Exact full-field alternative census of normalized exceptional cube stars.
// Build: g++ -O3 -std=c++17 yoshiara_higher_scan_agent6.cpp -o higher
// Run: ./higher 21 2 8 21 8 11 24 5 13 24 7 11 25 3 8
// Each triple is e,m,h; this implementation is intended for e<=25.
#include <iostream>
#include <vector>
#include <numeric>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <cassert>
#include <map>
#include <set>
using namespace std;
long long eg(long long a,long long b,long long &x,long long &y){if(!b){x=1;y=0;return a;}long long u,v,d=eg(b,a%b,u,v);x=v;y=u-a/b*v;return d;}
int inv(int a,int p){long long x,y;if(eg(a,p,x,y)!=1)abort();return (x%p+p)%p;}
struct Field{
 int e,q,n,pol,m,h,r,k,ki,M;
 vector<int> ex,lg,f;
 Field(int e_,int m_,int h_):e(e_),q(1<<e),n(q-1),m(m_),h(h_),r(gcd(h-m,e)),ex(n),lg(q,-1),f(q){
  assert(e>=2&&e<=25&&m>0&&m<e&&h>0&&h<e&&gcd(m,e)==1&&gcd(h,e)==1);
  pol=0;for(int p=q|1;p<2*q;p+=2){int a=1,i=0;for(;i<n;i++){if(lg[a]>=0)break;lg[a]=i;ex[i]=a;a<<=1;if(a&q)a^=p;}if(i==n&&a==1){pol=p;break;}for(int j=0;j<i;j++)lg[ex[j]]=-1;}if(!pol)abort();
  k=1LL*((1<<h)-1)*inv((1<<m)-1,n)%n;ki=inv(k,n);M=n/((1<<r)-1);for(int i=0,j=0;i<n;i++){f[ex[i]]=ex[j];j+=k;if(j>=n)j-=n;}
 }
 int mul(int a,int b)const{return a&&b?ex[(lg[a]+lg[b])%n]:0;}
 int divi(int a,int b)const{assert(b);return a?ex[(lg[a]-lg[b]+n)%n]:0;}
 int power(int a,int p)const{return a?ex[(int64_t)lg[a]*p%n]:0;}
 int b(int x,int t)const{return mul(power(x,1<<m),t)^mul(power(t,1<<h),x);}
 int fi(int x)const{return power(x,ki);}
 bool ink(int t)const{return !t||lg[t]%M==0;}
 bool closure(int t)const{if(t==0||t==1)return false;int x=f[t],y=f[t^1];return ((int64_t)lg[x^y]-lg[x]-lg[y^1])%M==0;}
};
struct V{int x,y; bool operator==(const V&v)const{return x==v.x&&y==v.y;} bool operator<(const V&v)const{return x<v.x||(x==v.x&&y<v.y);}};
bool cube(const Field&F,const vector<int>&star){
 int d=star.size();if(d>=24)abort();int N=1<<d;vector<V>v(N);set<V> seen[2];v[0]={0,0};seen[0].insert(v[0]);
 for(int i=0;i<d;i++){v[1<<i]={star[i],0};if(!seen[1].insert(v[1<<i]).second)return false;}
 for(int s=1;s<N;s++)if(__builtin_popcount(s)>=2){
  int i=s&-s,j=(s^i)&-(s^i),p=s^i,q=s^j,c=s^i^j;bool point=__builtin_parity(s)==0;
  int delta=v[p].x^v[q].x;if(!delta)return false;
  V z;z.x=v[c].x^(point?F.f[delta]:F.fi(delta));z.y=v[p].y^(point?F.b(z.x,v[p].x):F.b(v[p].x,z.x));
  for(int t=s;t;t&=t-1){int h=s^(t&-t);if((z.y^v[h].y)!=(point?F.b(z.x,v[h].x):F.b(v[h].x,z.x)))return false;}
  if(!seen[!point].insert(z).second)return false;v[s]=z;
 }
 return true;
}
struct Search{
 const Field&F;vector<int>S;vector<vector<unsigned char>>edge;map<int,uint64_t>tested,valid;map<int,vector<int>>example;int genuine=0;
 Search(const Field&F_):F(F_){for(int t=2;t<F.q;t++)if(F.closure(t)&&!F.ink(t))S.push_back(t);genuine=S.size();for(int t=2;t<F.q;t++)if(F.ink(t))S.push_back(t);int N=S.size();edge.assign(N,vector<unsigned char>(N));int oo=0,ok=0,kk=0;
 for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)if(F.closure(F.divi(S[i],S[j]))&&F.closure(F.divi(S[i]^1,S[j]^1))){edge[i][j]=edge[j][i]=1;if(j<genuine)oo++;else if(i<genuine)ok++;else kk++;}
 cout<<"e="<<F.e<<" m="<<F.m<<" h="<<F.h<<" r="<<F.r<<" poly="<<F.pol<<" C="<<N<<" genuine="<<genuine<<" compatible OO="<<oo<<" OK="<<ok<<" KK="<<kk<<endl;
 // Report degree and triangle patterns exactly, not only aggregate counts.
 map<pair<int,int>,int> deg;
 int64_t triangle_incidence=0;
 for(int i=0;i<genuine;i++){int a=0,b=0;vector<int>nb;for(int j=0;j<N;j++)if(edge[i][j]){nb.push_back(j);if(j<genuine)a++;else b++;}deg[{a,b}]++;for(int p=0;p<(int)nb.size();p++)for(int q=p+1;q<(int)nb.size();q++)triangle_incidence+=edge[nb[p]][nb[q]];}
 for(auto [d,n]:deg)cout<<"outside degrees ("<<d.first<<","<<d.second<<"): "<<n<<endl;
 cout<<"outside-triangle incidences="<<triangle_incidence<<endl;
 }
 void dfs(vector<int>&star,const vector<int>&cand){
  int d=star.size();tested[d]++;if(!cube(F,star))return;valid[d]++;if(!example.count(d))example[d]=star;
  for(size_t p=0;p<cand.size();p++){int i=cand[p];vector<int>next;for(size_t q=p+1;q<cand.size();q++)if(edge[i][cand[q]])next.push_back(cand[q]);star.push_back(S[i]);dfs(star,next);star.pop_back();}
 }
 void run(){int N=S.size();for(int i=0;i<genuine;i++){vector<int>star={0,1,S[i]},cand;for(int j=i+1;j<N;j++)if(edge[i][j])cand.push_back(j);dfs(star,cand);}for(auto [d,t]:tested){cout<<"d="<<d<<" tested="<<t<<" valid="<<valid[d]<<" example=";for(int a:example[d])cout<<a<<",";cout<<endl;}}
};
int main(int argc,char**argv){for(int i=1;i+2<argc;i+=3){int e=atoi(argv[i]),m=atoi(argv[i+1]),h=atoi(argv[i+2]);Field F(e,m,h);Search S(F);S.run();}}
