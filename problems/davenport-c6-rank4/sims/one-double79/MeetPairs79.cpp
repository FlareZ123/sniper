// Independent 6+7 meet-in-the-middle certificate. No projective-line cap,
// no suffix reachability, no fixed-cubic constraint: only exact subset sums.
#include <array>
#include <vector>
#include <fstream>
#include <iostream>
#include <cassert>
#include <cstdint>
using namespace std;
using Bits=array<uint64_t,10>;
int ad[625][625],neg[625];
int add(int a,int b){int x=0,k=1;for(int i=0;i<4;i++){x+=((a%5+b%5)%5)*k;a/=5;b/=5;k*=5;}return x;}
void prep(){for(int a=0;a<625;a++){neg[a]=0;for(int k=0;k<4;k++)neg[a]=add(neg[a],a);for(int b=0;b<625;b++)ad[a][b]=add(a,b);}}
void setbit(Bits&b,int x){b[x/64]|=1ull<<(x%64);}bool has(const Bits&b,int x){return (b[x/64]>>(x%64))&1;}
bool inter(const Bits&a,const Bits&b){for(int i=0;i<10;i++)if(a[i]&b[i])return true;return false;}
void join(Bits&a,const Bits&b){for(int i=0;i<10;i++)a[i]|=b[i];}
template<class F> void each(const Bits&b,F&&fn){for(int i=0;i<10;i++){uint64_t x=b[i];while(x){int j=i*64+__builtin_ctzll(x);assert(j<625);fn(j);x&=x-1;}}}
struct Left{int last;Bits bad;};
struct Case{int id,S;Bits forbidden{};vector<int>D;array<Bits,625>bad{};array<vector<Left>,625>left;array<uint64_t,8>lv{},rv{};uint64_t joins=0,terminal=0;
 bool extend(const Bits&b,int a,Bits&out){out=b;bool ok=true;each(b,[&](int x){int y=ad[x][a];if(y==0||y==S||has(forbidden,y))ok=false;setbit(out,y);});return ok;}
 void build(int depth,int lower,int total,const Bits&b){++lv[depth];if(depth==6){Bits ban{};each(b,[&](int x){join(ban,bad[x]);});left[total].push_back({lower,ban});return;}for(int i=lower;i<(int)D.size();i++){Bits next;if(extend(b,D[i],next))build(depth+1,i,ad[total][D[i]],next);}}
 void seek(int depth,int lower,int first,int total,const Bits&b){++rv[depth];if(depth==7){auto&v=left[ad[S][neg[total]]];for(auto&l:v)if(l.last<=first){++joins;if(!inter(l.bad,b)){++terminal;cerr<<"SURVIVOR case "<<id<<"\n";}}return;}for(int i=lower;i<(int)D.size();i++){Bits next;if(extend(b,D[i],next))seek(depth+1,i,depth?first:i,ad[total][D[i]],next);}}
 void run(){assert(S&&!has(forbidden,0)&&!has(forbidden,S));for(int x=0;x<625;x++){each(forbidden,[&](int y){setbit(bad[x],ad[y][neg[x]]);});if(x)setbit(bad[x],neg[x]);}Bits b{};setbit(b,0);build(0,0,0,b);seek(0,0,0,0,b);}
};
int main(int argc,char**argv){assert(argc>=2);prep();ifstream in(argv[1]);assert(in);int lo=argc>2?stoi(argv[2]):0,hi=argc>3?stoi(argv[3]):256;int cases=0;uint64_t joins=0,terminal=0;array<uint64_t,8>lv{},rv{};while(true){Case c{};int n;in>>c.id>>c.S>>n;if(!in)break;for(int j=0;j<n;j++){int x;in>>x;setbit(c.forbidden,x);}in>>n;for(int j=0;j<n;j++){int x,t;in>>x>>t;c.D.push_back(x);}assert(in);if(c.id<lo||c.id>=hi)continue;c.run();++cases;joins+=c.joins;terminal+=c.terminal;for(int j=0;j<8;j++){lv[j]+=c.lv[j];rv[j]+=c.rv[j];}cout<<"case "<<c.id<<" left "<<c.lv[6]<<" right "<<c.rv[7]<<" joins "<<c.joins<<" terminal "<<c.terminal<<"\n";}
 cerr<<"cases "<<cases<<" left visits";for(auto n:lv)cerr<<" "<<n;cerr<<" right visits";for(auto n:rv)cerr<<" "<<n;cerr<<" joins "<<joins<<" terminal "<<terminal<<"\n";return terminal?1:0;}
