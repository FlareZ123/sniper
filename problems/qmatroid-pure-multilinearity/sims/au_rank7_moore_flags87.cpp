#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int deg(int a){return 31-__builtin_clz(a);}
int rem(int a,int b){while(a&&deg(a)>=deg(b))a^=b<<(deg(a)-deg(b));return a;}
int irr(int m){for(int p=(1<<m)|1;p<(2<<m);p+=2){bool ok=true;for(int d=1;d<=m/2;d++)for(int f=(1<<d)|1;f<(2<<d);f+=2)if(!rem(p,f))ok=false;if(ok)return p;}abort();}
struct Field{int m,N,p; vector<vector<int>> mult;vector<int>sq,fr4,inv,tr;Field(int m):m(m),N(1<<m),p(irr(m)),mult(N,vector<int>(N)),sq(N),fr4(N),inv(N),tr(N){for(int a=0;a<N;a++)for(int b=0;b<N;b++){int v=0;for(int j=0;j<m;j++)if(b>>j&1)v^=a<<j;mult[a][b]=rem(v,p);}for(int a=0;a<N;a++){sq[a]=mult[a][a];for(int b=1;b<N;b++)if(mult[a][b]==1)inv[a]=b;}for(int a=0;a<N;a++){fr4[a]=sq[sq[a]];int t=a,s=a;for(int j=1;j<m;j++){t=sq[t];s^=t;}assert(s==0||s==1);tr[a]=s;}}};
struct Plane{int a,b;array<int,16>off;};
vector<Plane> planes(){vector<Plane> ps;for(int a=1;a<64;a++)for(int b=a+1;b<64;b++)if(b<(a^b)){Plane P{a,b,{}};int k=0;for(int h=0;h<64;h++)if(h<(h^a)&&h<(h^b)&&h<(h^a^b))P.off[k++]=h;assert(k==16);ps.push_back(P);}assert(ps.size()==651);return ps;}
vector<int> basis(const vector<int>&xs){vector<int>b,s{0};for(int x:xs){bool found=false;for(int y:s)if(x==y)found=true;if(found)continue;b.push_back(x);int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^x);}return b;}
int main(int argc,char**argv){int m=stoi(argv[1]);assert(m>=7&&m<=9);Field F(m);auto ps=planes();vector<vector<int>>dual; if(m==7)dual.push_back({});if(m==8)dual.push_back({1});if(m==9){set<int>seen;for(int b=2;b<F.N;b++){if(seen.count(b))continue;int i=F.inv[b],j=F.inv[b^1];set<int>orb{b,b^1,i,i^1,j,j^1};assert(orb.size()==6);seen.insert(orb.begin(),orb.end());dual.push_back({1,b});}assert(dual.size()==85);}
long long flags=0,singles=0;int best=10417;vector<long long>hist(10417);for(auto d:dual){vector<int>xs;for(int x=0;x<F.N;x++){bool ok=true;for(int y:d)if(F.tr[F.mult[x][y]])ok=false;if(ok)xs.push_back(x);}assert(xs.size()==128);auto v=basis(xs);assert(v.size()==7);array<int,128> vv{};for(int x=1;x<128;x++)vv[x]=vv[x&(x-1)]^v[__builtin_ctz(x)];for(int l=1;l<128;l++){vector<int> hh;int c=0;for(int x=1;x<128;x++){if(__builtin_parity(x&l))c=vv[x];else hh.push_back(vv[x]);}assert(c);auto h=basis(hh);assert(h.size()==6);array<int,64> H{};for(int x=1;x<64;x++)H[x]=H[x&(x-1)]^h[__builtin_ctz(x)];vector<int>cnt(F.N);for(auto &P:ps){int a=H[P.a],b=H[P.b];int s=F.sq[a]^F.sq[b]^F.mult[a][b],r=F.mult[F.mult[a][b]][a^b];for(int i:P.off){int x=c^H[i];int y=F.fr4[x]^F.mult[s][F.sq[x]]^F.mult[r][x];cnt[y]++;}}int sum=0;for(int y=0;y<F.N;y++){sum+=cnt[y];if(cnt[y]){hist[cnt[y]]++;best=min(best,cnt[y]);}if(cnt[y]==1){singles++;cout<<"SINGLE m="<<m<<" d=";for(int z:d)cout<<z<<",";cout<<" H=";for(int z:h)cout<<z<<",";cout<<" c="<<c<<" delta="<<y<<"\n";}}assert(sum==10416);flags++;}}
cout<<"m="<<m<<" modulus="<<F.p<<" V_orbits="<<dual.size()<<" flags="<<flags<<" singleton_values="<<singles<<" min_positive="<<best<<"\n";cout<<"hist";for(int i=1;i<=10416;i++)if(hist[i])cout<<" "<<i<<":"<<hist[i];cout<<"\n";}
