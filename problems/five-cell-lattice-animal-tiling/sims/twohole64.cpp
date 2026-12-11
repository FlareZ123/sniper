#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
struct G {I x=0,y=0; auto operator<=>(const G&)const=default;};
I ck(W x){constexpr I lim=I(1)<<50;if(x>lim||x<-lim){cerr<<"arithmetic bound exceeded\n";abort();}return (I)x;}
G add(G a,G b){return {ck((W)a.x+b.x),ck((W)a.y+b.y)};}
G sub(G a,G b){return {ck((W)a.x-b.x),ck((W)a.y-b.y)};}
G mul(G a,G b){return {ck((W)a.x*b.x-(W)a.y*b.y),ck((W)a.x*b.y+(W)a.y*b.x)};}
G conj(G a){return {a.x,-a.y};}
W norm(G a){return (W)a.x*a.x+(W)a.y*a.y;}
bool z(G a){return !a.x&&!a.y;}
I rnd(W a,W b){return ck(a>=0?(a+b/2)/b:-((-a+b/2)/b));}
G divround(G a,G b){G c=mul(a,conj(b));W n=norm(b);return {rnd(c.x,n),rnd(c.y,n)};}
G divexact(G a,G b){G q=divround(a,b);assert(mul(q,b)==a);return q;}
G gcd(G a,G b){while(!z(b)){G r=sub(a,mul(divround(a,b),b));assert(norm(r)<norm(b));a=b;b=r;}return a;}
constexpr int N=6;
using V=array<G,N>;using T=array<V,5>;using S=array<V,N>;
const array<G,4> R={G{1,0},G{0,1},G{-1,0},G{0,-1}};
V add(V a,const V&b){for(int i=0;i<N;i++)a[i]=add(a[i],b[i]);return a;}
V sub(V a,const V&b){for(int i=0;i<N;i++)a[i]=sub(a[i],b[i]);return a;}
V scale(V a,G c){for(G&x:a)x=mul(x,c);return a;}
bool z(const V&a){for(auto x:a)if(!z(x))return false;return true;}
bool valid(const S&A){for(int i=0;i<N;i++){if(z(A[i]))return false;for(int j=0;j<i;j++)if(A[i]==A[j])return false;}return true;}
V primitive(V a){G g{};int j=-1;for(int i=0;i<N;i++)if(!z(a[i])){if(j<0)j=i;g=gcd(g,a[i]);}if(j<0)return a;for(auto &x:a)x=divexact(x,g);for(auto u:R){auto x=mul(u,a[j]);if(x.x>0&&x.y>=0)return scale(a,u);}abort();}
bool elim(const S&A,const V&e,S&B){int p=0;while(p<N&&z(e[p]))p++;assert(p<N);B={};for(int j=0;j<N;j++)if(j!=p){V c;for(int i=0;i<N;i++)c[i]=sub(mul(A[i][j],e[p]),mul(A[i][p],e[j]));c=primitive(c);for(int i=0;i<N;i++)B[i][j]=c[i];}return valid(B);}
bool meet(const T&A,const T&B){for(auto &a:A)for(auto &b:B)if(a==b)return true;return false;}
bool contains(const T&A,const V&p){return find(A.begin(),A.end(),p)!=A.end();}
vector<T> placements(const S&A,const V&p,const T&base){vector<T> ans;for(auto r:R)for(int i=0;i<5;i++){T t;for(int j=0;j<5;j++)t[j]=add(p,scale(sub(A[j],A[i]),r));sort(t.begin(),t.end());if(!meet(t,base)&&find(ans.begin(),ans.end(),t)==ans.end())ans.push_back(t);}return ans;}
void eqs(const T&A,const T&B,set<V>&out){for(auto&a:A)for(auto&b:B){V e=sub(a,b);assert(!z(e));out.insert(primitive(e));}}
struct Hash {size_t operator()(const S&A)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto &v:A)for(auto a:v){h^=a.x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);h^=a.y+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}return h;}};
unordered_set<S,Hash> seen;
uint64_t nodes[7]={},dups=0,solution=0;int K=8;
vector<S> children(const S&A,const set<V>&es){vector<S>B;for(auto&e:es){S b;if(elim(A,e,b))B.push_back(b);}sort(B.begin(),B.end());B.erase(unique(B.begin(),B.end()),B.end());return B;}
void search(const S&A,int d){
 if(d>1&&!seen.insert(A).second){dups++;return;}nodes[d]++;if(nodes[d]%100000==0)cerr<<"d "<<d<<" n "<<nodes[d]<<" dups "<<dups<<" cache "<<seen.size()<<'\n';
 T base;copy_n(A.begin(),5,base.begin());V zero{};auto P=placements(A,zero,base),Q=placements(A,A[5],base);
 vector<S> best;bool has=false;int tried=0;
 auto test=[&](const T&t,const T*u){has=true;if(d==1){best.clear();return;}set<V> es;eqs(t,base,es);if(u){eqs(*u,base,es);eqs(t,*u,es);}auto b=children(A,es);if(tried==0||b.size()<best.size())best=move(b);tried++;};
 for(auto&t:P)if(contains(t,A[5])){test(t,nullptr);if(d==1||best.empty())return;}
 for(auto&t:Q)if(contains(t,zero)){test(t,nullptr);if(d==1||best.empty())return;}
 if(!has)for(auto&t:P){for(auto&u:Q)if(!meet(t,u)){test(t,&u);if(d==1||best.empty())return;if(tried>=K)break;}if(tried>=K)break;}
 if(!has){solution++;cerr<<"BAD d="<<d<<" P="<<P.size()<<" Q="<<Q.size()<<'\n';for(auto&v:A){for(auto g:v)cerr<<g.x<<','<<g.y<<' ';cerr<<'\n';}return;}
 for(auto&b:best)search(b,d-1);
}
int main(int argc,char**argv){if(argc>1)K=atoi(argv[1]);assert(K>0);S A{};for(int i=0;i<N;i++)A[i][i]={1,0};
 vector<V> roots={sub(A[1],scale(A[0],{2,0})),sub(sub(A[1],A[0]),A[2]),sub(sub(A[5],A[0]),scale(A[1],{-1,0}))};
 for(auto&e:roots){S b;assert(elim(A,e,b));search(b,5);cerr<<"root done, solutions "<<solution<<'\n';}
 cerr<<"FINAL solutions "<<solution<<" duplicates "<<dups<<" nodes";for(int d=1;d<=6;d++)cerr<<' '<<nodes[d];cerr<<'\n';return solution?1:0;
}
