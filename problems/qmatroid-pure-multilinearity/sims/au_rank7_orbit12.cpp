// Independent scalar-support rigidity by rescaled adjacent witness.
#include <array>
#include <vector>
#include <set>
#include <cassert>
#include <iostream>
#include <cstdint>
#include <algorithm>
using namespace std;using M=__uint128_t;using U=uint32_t;
M bit(int x){return M(1)<<x;}
vector<int> elems(M s){vector<int> a;for(int x=0;x<128;x++)if(s&bit(x))a.push_back(x);return a;}
M ext(M s,int a){M r=s;for(int x:elems(s))r|=bit(x^a);return r;}
int mul[128][128],inv[128];
int times(int a,int b){int r=0;for(;b;b>>=1){if(b&1)r^=a;a<<=1;if(a&128)a^=131;}return r;}
M scale(M s,int a){M r=0;for(int x:elems(s))r|=bit(mul[a][x]);return r;}
int k;
U scl(U w,int a){U r=0;for(int j=0;j<k;j++)r|=U(mul[a][(w>>(7*j))&127])<<(7*j);return r;}
U pick(M s){M h=3;U w=0;for(int j=0;j<k;j++){int a=0;for(int x:elems(s))if(!(h&bit(x))){a=x;break;}assert(a);w|=U(a)<<(7*j);h=ext(h,a);}assert(h==s);return w;}
struct Test {
 M P; vector<uint8_t> index; vector<U> tuples;array<U,128> h{};array<long long,8> nodes{};
 Test(M p):P(p),index(1u<<(7*k)) {
  for(int a:elems(P))if(a)generate(scale(P,inv[a]),3,0,0,a);
  assert(tuples.size()==(k==2?168:20160));
 }
 void generate(M s,M h,int j,U w,int a){if(j==k){assert(h==s&&!index[w]);index[w]=a;tuples.push_back(w);return;}
  for(int x:elems(s))if(!(h&bit(x)))generate(s,ext(h,x),j+1,w|(U(x)<<(7*j)),a);
 }
 int tag(int x,U v){int a=index[scl(v,inv[x])];return a?mul[x][inv[a]]:0;}
 bool dfs(int depth,M used){if(depth==7)return true;int x=1<<depth;
  for(U r:tuples){U v=scl(r,x);if(depth==1&&v==scl(h[1],2))continue;M u=used;bool ok=true;
   for(int y=0;y<x;y++){int a=tag(x^y,v^h[y]);if(!a||(u&bit(a))){ok=false;break;}u|=bit(a);}
   if(ok){nodes[depth+1]++;for(int y=0;y<x;y++)h[x^y]=v^h[y];if(dfs(depth+1,u))return true;}
  }return false;
 }
 void check(){for(int a:elems(P))if(a){h[1]=pick(scale(P,inv[a]));nodes[1]++;assert(!dfs(1,bit(inv[a])));}}
};
int main(int argc,char**argv){k=atoi(argv[1])-1;assert(k==2||k==3);for(int a=0;a<128;a++)for(int b=0;b<128;b++){mul[a][b]=times(a,b);if(mul[a][b]==1)inv[a]=b;}for(int a=1;a<128;a++)assert(inv[a]);
 set<M> spaces{1};for(int d=0;d<k+1;d++){set<M> next;for(M s:spaces)for(int a=1;a<128;a++)if(!(s&bit(a)))next.insert(ext(s,a));spaces.swap(next);}assert(spaces.size()==11811);
 int orbits=0;array<long long,8> nodes{};
 while(!spaces.empty()){
  M p=*spaces.begin(),q=0;for(int a=1;a<128;a++){M s=scale(p,a);assert(spaces.erase(s)==1);if((s&bit(1))&&(!q||s<q))q=s;}assert(q);
  Test t(q);t.check();for(int d=1;d<8;d++)nodes[d]+=t.nodes[d];orbits++;cout<<"orbit "<<orbits<<" nodes ";for(int d=1;d<8;d++)cout<<t.nodes[d]<<",";cout<<"\n"<<flush;
 }
 assert(orbits==93&&nodes[7]==0);cout<<"PASS d="<<k+1<<" orbits="<<orbits<<" nodes=";for(int d=1;d<8;d++)cout<<nodes[d]<<",";cout<<"\n";
}
