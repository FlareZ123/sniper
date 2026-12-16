// Independent direct subset-sum search; no quartic constraints, no MITM.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
using Bits=array<uint64_t,10>;
int ad[625][625],neg[625],mul[5][625];
int add(int a,int b){int x=0,k=1;for(int i=0;i<4;i++){x+=((a%5+b%5)%5)*k;a/=5;b/=5;k*=5;}return x;}
void prep(){for(int a=0;a<625;a++){for(int k=1;k<5;k++)mul[k][a]=add(mul[k-1][a],a);neg[a]=mul[4][a];for(int b=0;b<625;b++)ad[a][b]=add(a,b);}}
void setbit(Bits&b,int x){b[x/64]|=1ull<<(x%64);}bool has(const Bits&b,int x){return (b[x/64]>>(x%64))&1;}
void bor(Bits&a,const Bits&b){for(int i=0;i<10;i++)a[i]|=b[i];}
template<class F> void each(const Bits&b,F&&fn){for(int i=0;i<10;i++){uint64_t x=b[i];while(x){int j=i*64+__builtin_ctzll(x);assert(j<625);fn(j);x&=x-1;}}}
struct Case {
 int id,S;Bits forbidden{};vector<int>D;array<uint64_t,14>visits{};uint64_t capprune=0;
 bool extend(const Bits&b,int a,Bits&out){out=b;bool ok=true;each(b,[&](int x){int y=ad[x][a];if(has(forbidden,y))ok=false;setbit(out,y);});return ok;}
 int maxCopies(const Bits&b,int a,int cap){for(int j=1;j<=cap;j++){bool ok=true;each(b,[&](int x){if(has(forbidden,ad[x][mul[j][a]]))ok=false;});if(!ok)return j-1;}return cap;}
 void dfs(int dep,int lower,int countLower,const Bits&b){++visits[dep];if(dep==12)return;
  // Necessary upper bound for reaching a safe length-12 prefix: each
  // remaining value's max possible copies independently of other values.
  int need=12-dep;int capacity=0;vector<int> maxc(D.size());for(int i=lower;i<(int)D.size();i++){int cap=min(need,4-(i==lower?countLower:0));maxc[i]=maxCopies(b,D[i],cap);capacity+=maxc[i];}if(capacity<need){capprune++;return;}
  for(int i=lower;i<(int)D.size();i++)if(maxc[i]){if(capacity<need)break;Bits next;bool ok=extend(b,D[i],next);assert(ok);dfs(dep+1,i,i==lower?countLower+1:1,next);capacity-=maxc[i];}
 }
 void run(){assert(S&&!has(forbidden,0)&&!has(forbidden,S));setbit(forbidden,0);setbit(forbidden,S);Bits b{};setbit(b,0);dfs(0,0,0,b);}
};
int main(int argc,char**argv){assert(argc>=2);prep();ifstream in(argv[1]);assert(in);int lo=argc>2?stoi(argv[2]):0,hi=argc>3?stoi(argv[3]):710;int cases=0;uint64_t capprune=0;array<uint64_t,14>visits{};while(true){Case c{};int n;in>>c.id>>c.S>>n;if(!in)break;for(int j=0;j<n;j++){int x;in>>x;setbit(c.forbidden,x);}in>>n;for(int j=0;j<n;j++){int x,t;in>>x>>t;c.D.push_back(x);}assert(in);if(c.id<lo||c.id>=hi)continue;assert(is_sorted(c.D.begin(),c.D.end()));c.run();cases++;capprune+=c.capprune;for(int j=0;j<14;j++)visits[j]+=c.visits[j];cout<<"case "<<c.id<<" depth12 "<<c.visits[12]<<" capprune "<<c.capprune<<"\n";}cerr<<"cases "<<cases<<" capprune "<<capprune<<" visits";for(auto x:visits)cerr<<" "<<x;cerr<<"\n";return visits[12]?1:0;}
