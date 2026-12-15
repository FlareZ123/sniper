#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint64_t;using I=__uint128_t;
constexpr int MAXH=29;
I choose[4*MAXH+1][MAXH+1];
U bit(int x){return U(1)<<x;}
I ibit(int x){return I(1)<<x;}
int pop(U x){return __builtin_popcountll(x);}
int ipop(I x){return pop(U(x))+pop(U(x>>64));}
int tz(U x){return __builtin_ctzll(x);}
int itz(I x){return U(x)?tz(U(x)):64+tz(U(x>>64));}
U conv(U a,U b){U s=0;while(a){s|=b<<tz(a);a&=a-1;}return s;}
struct Event { bool cross; I single; std::vector<I> pairs; };
struct Solver {
 int h,m,W,R,ep,j0;std::array<std::array<I,2*MAXH+1>,MAXH+1> count{};
 unsigned long long pref=0,positive=0,nodes=0;
 std::vector<Event> ev;
 std::array<std::array<I,2*MAXH+1>,MAXH+1> local{};
 I variable(int side,int i){assert(i>m&&i<=2*h-1);return ibit(side*W+i-m-1);}
 void make_event(bool cross,int side,int t,U a,U b){
  Event e{cross,0,{}};
  for(int i=0;i<=t;++i){int j=t-i;if(!cross&&i>j)break;
   bool ka=i<=m,kb=j<=m;
   if((ka&&(a&bit(i)))||(kb&&(b&bit(j))))continue;
   if(ka&&kb)return;
   I mask=0;
   if(!ka)mask|=variable(side,i);
   if(!kb)mask|=variable(cross?1-side:side,j);
   assert(mask);
   if(ipop(mask)==1)e.single|=mask;else e.pairs.push_back(mask);
  }
  if(ipop(e.single)+int(e.pairs.size())>R)return;
  assert(e.single);ev.push_back(std::move(e));
 }
 void enumerate(I chosen,I retained,I live,int q,int n,int e){
  ++nodes;
  I active=0, survive=0;int left=R-q;
  std::array<unsigned char,128> weights{};
  while(live){int i=itz(live);I ei=ibit(i);live^=ei;auto &x=ev[i];
   if(x.single&retained)continue;
   I singles=x.single&~chosen, rem=singles;int need=ipop(singles);
   if(need>left)continue;
   bool ok=true;
   for(I b:x.pairs){if(b&chosen)continue;I a=b&~retained;if(!a||++need>left){ok=false;break;}rem|=a;if(ipop(a)==1)singles|=a;}
   if(!ok)continue;
   if(!need){if(x.cross||--e<=0)return;continue;}
   survive|=ei;active|=rem;
   while(rem){int v=itz(rem);I b=ibit(v);rem^=b;unsigned int w=weights[v]+(singles&b?3:1)+(x.cross?1:0);weights[v]=std::min(w,255u);}
  }
  if(!active){for(int z=0;z<=left&&z<=n;++z)local[q+z][e]+=choose[n][z];return;}
  int v=itz(active);unsigned int best=0;
  for(I a=active;a;){int i=itz(a);a^=ibit(i);if(weights[i]>best){best=weights[i];v=i;}}
  I b=ibit(v);
  enumerate(chosen,retained|b,survive,q,n-1,e);
  if(left)enumerate(chosen|b,retained,survive,q+1,n-1,e);
 }
 void process(U a,U b,int j){
  ++pref;U mask=bit(m+1)-1,A=mask^a,B=mask^b;
  int e=pop(conv(A,A)&mask)+pop(conv(B,B)&mask)-2*pop(conv(A,B)&mask);
  if(e<=0)return;
  ++positive;ep=e;j0=j;R=h-j;
  ev.clear();if(R>0){for(int t=m+1;t<=h-1;++t)make_event(true,0,t,a,b);
   for(int t=m+1;t<=2*h-1;++t){make_event(false,0,t,a,a);make_event(false,1,t,b,b);}}
  assert(ev.size()<128);I live=ibit(ev.size())-1;local={};enumerate(0,0,live,0,2*W,ep);
  for(int u=0;u<=R;++u)for(int e=1;e<=ep;++e)count[j+u][e]+=local[u][e];
 }
 void gen(int i,U a,U b,int j){
  if(j+(m-i)>h)return;
  if(i==m){process(a,b,j);return;}
  gen(i+1,a|bit(i),b,j+1);gen(i+1,a,b|bit(m-i),j+1);
  if(j+1+(m-i)<=h)gen(i+1,a|bit(i),b|bit(m-i),j+2);
 }
 void solve(int H){h=H;for(m=6;m<=h-1;++m){W=2*h-1-m;assert(2*W<=128);unsigned long long before=nodes,p0=positive;
  gen(1,bit(m),bit(m),2);std::cerr<<"h="<<h<<" m="<<m<<" positive="<<positive-p0<<" nodes="<<nodes-before<<"\n";}}
};
void print(I x){if(x>=10)print(x/10);std::cout<<char('0'+x%10);}
int main(int argc,char**argv){for(int n=0;n<=4*MAXH;++n){choose[n][0]=1;for(int k=1;k<=std::min(n,MAXH);++k)choose[n][k]=(n?choose[n-1][k-1]+choose[n-1][k]:0);}int lo=argc>1?atoi(argv[1]):7,hi=argc>2?atoi(argv[2]):lo;assert(lo>=7&&hi<=MAXH&&lo<=hi);
 for(int h=lo;h<=hi;++h){auto start=std::chrono::steady_clock::now();Solver s;s.solve(h);for(int j=7;j<=h;++j)for(int e=1;e<=2*h;++e)if(s.count[j][e]){std::cout<<h<<","<<j<<","<<e<<",";print(s.count[j][e]);std::cout<<"\n";}std::cout.flush();std::cerr<<"h="<<h<<" prefixes="<<s.pref<<" positive="<<s.positive<<" nodes="<<s.nodes<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count()<<"\n";}
}
