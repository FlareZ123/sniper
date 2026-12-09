#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
// Search normalized E-linear rank-3 supports for a binary rank-5 representation
// whose canonical support closure has terminal degree 1 instead of 2.
int n=6,Q,N,poly,omega; vector<vector<int>> mult; vector<int> inv,slope;
vector<int> E, basis,vals,coords;
vector<char> inL;
uint64_t nodes[32]={}, leaves=0,matched=0,mixed=0,targets=0;
int mul(int a,int b){int c=0;for(;b;b>>=1){if(b&1)c^=a;a<<=1;if(a&Q)a^=poly;}return c;}
vector<int> binary_span(const vector<int>&bs){vector<int> res{0};for(int v:bs){int z=res.size();for(int i=0;i<z;i++)res.push_back(res[i]^v);}sort(res.begin(),res.end());res.erase(unique(res.begin(),res.end()),res.end());return res;}
int smul(int a,int v){return mult[a][v&(Q-1)]|(mult[a][v>>n]<<n);}
using Words=vector<uint64_t>;
bool get(const Words&b,int x){return (b[x>>6]>>(x&63))&1;}
void setbit(Words&b,int x){b[x>>6]|=1ull<<(x&63);}
int cardinal(const Words&b){int z=0;for(auto w:b)z+=popcount(w);return z;}
// b <- allowed and translate(allowed,v); XOR permutation within words using butterfly bit swaps.
uint64_t xorperm(uint64_t a,unsigned v){
 if(v&1)a=((a&0x5555555555555555ull)<<1)|((a&0xaaaaaaaaaaaaaaaaull)>>1);
 if(v&2)a=((a&0x3333333333333333ull)<<2)|((a&0xccccccccccccccccull)>>2);
 if(v&4)a=((a&0x0f0f0f0f0f0f0f0full)<<4)|((a&0xf0f0f0f0f0f0f0f0ull)>>4);
 if(v&8)a=((a&0x00ff00ff00ff00ffull)<<8)|((a&0xff00ff00ff00ff00ull)>>8);
 if(v&16)a=((a&0x0000ffff0000ffffull)<<16)|((a&0xffff0000ffff0000ull)>>16);
 if(v&32)a=(a<<32)|(a>>32);return a;
}
Words add(const Words&a,int v){Words b(a.size());int hi=v>>6,lo=v&63;for(size_t i=0;i<a.size();i++)b[i]=a[i]&xorperm(a[i^hi],lo);return b;}
void printvec(int v){cout<<"("<<(v&(Q-1))<<","<<(v>>n)<<")";}
void inspect(const Words&a,int a0,int b0){
 ++leaves;vector<char> found(Q+1,0);int num=0;for(int u:vals)if(u){int p=slope[u];assert(inL[p]);if(!found[p]){found[p]=1;++num;}}
 int N_L=count(inL.begin(),inL.end(),1);if(num!=N_L)return;++matched;
 vector<int> eb=basis;for(int v:basis)eb.push_back(smul(omega,v));auto es=binary_span(eb);bool el=true;for(int v:es)if(v&&!inL[slope[v]]){el=false;break;}
 int s=cardinal(a);assert(s==32||s==64||s==256);assert(el==(s>32));
 if(!el){++mixed;cout<<"COUNTEREXAMPLE n="<<n<<" E=";for(int e:E)cout<<e<<",";cout<<" W third=";printvec(a0|(b0<<n));cout<<" L size="<<N_L<<" U basis=";for(int v:basis){printvec(v);cout<<" ";}cout<<" Csize="<<s<<" E-span size="<<es.size()<<"\n";cout<<"L=";for(int i=0;i<=Q;i++)if(inL[i])cout<<i<<",";cout<<"\n";cout.flush();exit(10);}
}
void dfs(const Words&a,int last,int ored,int a0,int b0){
 int k=basis.size();++nodes[k];if(k==5){inspect(a,a0,b0);return;}
 if(cardinal(a)<32)return;
 int pmax=2*n-(5-k);
 for(size_t wi=0;wi<a.size();wi++){
  uint64_t bits=a[wi];while(bits){unsigned t=countr_zero(bits);bits&=bits-1;int v=(wi<<6)|t;if(!v)continue;
   int p=countr_zero((unsigned)v);if(p<=last||p>pmax||(ored&(1<<p)))continue;
   auto aa=add(a,v);if(cardinal(aa)<32)continue;
   basis.push_back(v);int z=vals.size();for(int i=0;i<z;i++)vals.push_back(vals[i]^v);
   dfs(aa,p,ored|v,a0,b0);vals.resize(z);basis.pop_back();
  }
 }
}
int main(int argc,char**argv){n=argc>1?atoi(argv[1]):6;assert(n==6||n==8);Q=1<<n;N=Q*Q;int polys[]={0,3,7,11,19,37,67,131,285};poly=polys[n];mult.assign(Q,vector<int>(Q));inv.assign(Q,0);for(int a=0;a<Q;a++)for(int b=0;b<Q;b++){mult[a][b]=mul(a,b);if(mult[a][b]==1)inv[a]=b;}
 for(int a=0;a<Q;a++)if(mult[mult[a][a]][mult[a][a]]==a){E.push_back(a);if(a>1)omega=a;}
 assert(E.size()==4);slope.resize(N);for(int v=1;v<N;v++){int x=v&(Q-1),y=v>>n;slope[v]=y?mult[x][inv[y]]:Q;}
 set<vector<char>> supports;
 for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){
  int v=x|(y<<n);vector<int> ws=binary_span({1,omega,1<<n,omega<<n,v,smul(omega,v)});if(ws.size()!=64)continue;
  inL.assign(Q+1,0);for(int w:ws)if(w)inL[slope[w]]=1;
  if(!supports.insert(inL).second)continue;++targets;
  int nl=count(inL.begin(),inL.end(),1);assert(nl==17||nl==21);Words cone(N/64,0);setbit(cone,0);for(int u=1;u<N;u++)if(inL[slope[u]])setbit(cone,u);
  uint64_t l0=leaves,m0=matched;auto a=add(cone,1);basis={1};vals={0,1};auto t=chrono::steady_clock::now();dfs(a,0,1,x,y);double dt=chrono::duration<double>(chrono::steady_clock::now()-t).count();
  cout<<"target="<<targets<<" third=";printvec(v);cout<<" size="<<nl<<" leaves="<<leaves-l0<<" exact="<<matched-m0<<" sec="<<dt<<"\n";cout.flush();
 }
 cout<<"PASS targets="<<targets<<" leaves="<<leaves<<" exact="<<matched<<" mixed="<<mixed<<" nodes=";for(int k=1;k<=5;k++)cout<<nodes[k]<<",";cout<<"\n";
}
