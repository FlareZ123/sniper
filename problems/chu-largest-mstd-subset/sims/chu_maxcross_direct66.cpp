// Independent direct completion census, using the same proven max-cross partition.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;using I=__uint128_t;
constexpr int MAXH=19;
U choose[4*MAXH+1][MAXH+1];
U bit(int x){return U(1)<<x;}
int pop(U x){return __builtin_popcountll(x);}
int tz(U x){return __builtin_ctzll(x);}
U conv(U a,U b){U s=0;while(a){s|=b<<tz(a);a&=a-1;}return s;}
struct Event { bool cross; U single; std::vector<U> pairs; };
struct Solver {
 int h,m,W,R,ep;std::array<std::array<I,2*MAXH+1>,MAXH+1> count{};
 unsigned long long pref=0,positive=0,nodes=0;
 std::vector<Event> ev;
 std::array<std::array<U,2*MAXH+1>,MAXH+1> local{};
 int inert;
 U variable(int side,int i){assert(i>m&&i<=2*h-1);return bit(side*W+i-m-1);}
 void make_event(bool cross,int side,int t,U a,U b,U &active){
  Event e{cross,0,{}};
  for(int i=0;i<=t;++i){int j=t-i;if(!cross&&i>j)break;
   bool ka=i<=m,kb=j<=m;
   if((ka&&(a&bit(i)))||(kb&&(b&bit(j))))continue;
   if(ka&&kb)return;
   U mask=0;
   if(!ka)mask|=variable(side,i);
   if(!kb)mask|=variable(cross?1-side:side,j);
   assert(mask);
   if(pop(mask)==1)e.single|=mask;else e.pairs.push_back(mask);
  }
  if(pop(e.single)+int(e.pairs.size())>R)return;
  assert(e.single);
  active|=e.single;for(U b:e.pairs)active|=b;ev.push_back(std::move(e));
 }
 void enumerate(U chosen,U left,int q){
  ++nodes;int e=ep;
  for(auto &x:ev){
   if((chosen&x.single)!=x.single)continue;
   bool all=true;for(U b:x.pairs)if(!(chosen&b)){all=false;break;}
   if(!all)continue;
   if(x.cross||--e<=0)return;
  }
  ++local[q][e];
  if(q==R)return;
  while(left){U b=left&-left;left^=b;enumerate(chosen|b,left,q+1);}
 }
 void process(U a,U b,int j){
  ++pref;U mask=bit(m+1)-1,A=mask^a,B=mask^b;
  int e=pop(conv(A,A)&mask)+pop(conv(B,B)&mask)-2*pop(conv(A,B)&mask);
  if(e<=0)return;
  ++positive;ep=e;R=h-j;ev.clear();U active=0;
  if(R>0){for(int t=m+1;t<=h-1;++t)make_event(true,0,t,a,b,active);
   for(int t=m+1;t<=2*h-1;++t){make_event(false,0,t,a,a,active);make_event(false,1,t,b,b,active);}}
  inert=2*W-pop(active);local={};enumerate(0,active,0);
  for(int u=0;u<=R;++u)for(int e=1;e<=ep;++e)if(local[u][e])for(int z=0;z<=R-u&&z<=inert;++z)count[j+u+z][e]+=I(local[u][e])*choose[inert][z];
 }
 void gen(int i,U a,U b,int j){
  if(j+(m-i)>h)return;
  if(i==m){process(a,b,j);return;}
  gen(i+1,a|bit(i),b,j+1);gen(i+1,a,b|bit(m-i),j+1);
  if(j+1+(m-i)<=h)gen(i+1,a|bit(i),b|bit(m-i),j+2);
 }
 void solve(int H){h=H;for(m=6;m<=h-1;++m){W=2*h-1-m;assert(2*W<=64);gen(1,bit(m),bit(m),2);}}
};
void print(I x){if(x>=10)print(x/10);std::cout<<char('0'+x%10);}
int main(int argc,char**argv){for(int n=0;n<=4*MAXH;++n){choose[n][0]=1;for(int k=1;k<=std::min(n,MAXH);++k)choose[n][k]=(n?choose[n-1][k-1]+choose[n-1][k]:0);}int lo=argc>1?atoi(argv[1]):7,hi=argc>2?atoi(argv[2]):lo;assert(lo>=7&&hi<=MAXH&&lo<=hi);
 for(int h=lo;h<=hi;++h){auto start=std::chrono::steady_clock::now();Solver s;s.solve(h);for(int j=7;j<=h;++j)for(int e=1;e<=2*h;++e)if(s.count[j][e]){std::cout<<h<<","<<j<<","<<e<<",";print(s.count[j][e]);std::cout<<"\n";}std::cout.flush();std::cerr<<"direct h="<<h<<" prefixes="<<s.pref<<" positive="<<s.positive<<" nodes="<<s.nodes<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";}
}
