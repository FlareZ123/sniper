#include <algorithm>
#include <atomic>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <mutex>
#include <vector>
#include <omp.h>
using U=uint64_t;
struct Ent{uint32_t val,pow;};
static Ent tab[100000];
static inline U step(U n){
    n*=2; U out=0,m=1;
    while(n>=100000){auto a=tab[n%100000];out+=a.val*m;m*=a.pow;n/=100000;}
    auto a=tab[n];return out+a.val*m;
}
static void init(){for(int i=0;i<100000;i++){int x=i,v=0,p=1;while(x){int d=x%10;x/=10;if(d){v+=d*p;p*=10;}}tab[i]={(uint32_t)v,(uint32_t)p};}}
static U pow10(int k){U a=1;while(k--)a*=10;return a;}
struct Word{U n;int first,last;};
static void generate(std::vector<Word>&out,int len,bool evenLast,U n=0,int first=0,int last=0){
 if(!len){out.push_back({n,first,last});return;}
 for(int d=1;d<=9;d++){if(n&&last%2==0&&d==1)continue;if(len==1&&evenLast&&d%2)continue;generate(out,len-1,evenLast,n*10+d,n?first:d,d);}
}
int main(int argc,char**argv){
 int L=argc>1?atoi(argv[1]):10, P=argc>2?atoi(argv[2]):4, cutoff=argc>3?atoi(argv[3]):256;
 if(L<2||L>18||P<1||P>=L||cutoff<1||cutoff>1000000)return 2;
 init(); std::vector<Word> pre,suf;generate(pre,P,false);generate(suf,L-P,true);U scale=pow10(L-P), floor=pow10(L-1);
 int lo=argc>4?atoi(argv[4]):0,hi=argc>5?atoi(argv[5]):(int)pre.size();hi=std::min(hi,(int)pre.size());if(lo<0||lo>hi)return 2;
 uint64_t count=0,total_steps=0,escaped=0,slow=0;U maxval=0;int maxsteps=0;std::mutex mu;
 #pragma omp parallel for schedule(dynamic,4) reduction(+:count,total_steps,escaped,slow) reduction(max:maxval,maxsteps)
 for(int pi=lo;pi<hi;++pi){
  auto p=pre[pi];U base=p.n*scale;
  for(auto s:suf){
   if(p.last%2==0&&s.first==1)continue;
   U seed=base+s.n,n=seed,peak=n;int j=0;
   for(;j<cutoff&&n>=floor;++j){if(n>std::numeric_limits<U>::max()/2){++escaped;std::lock_guard<std::mutex> g(mu);std::cout<<"OVERFLOW "<<seed<<" "<<n<<" "<<j<<std::endl;break;}n=step(n);peak=std::max(peak,n);}
   if(j==cutoff&&n>=floor){++slow;std::lock_guard<std::mutex> g(mu);std::cout<<"SLOW "<<seed<<" "<<n<<" "<<j<<std::endl;}
   ++count;total_steps+=j;maxsteps=std::max(maxsteps,j);maxval=std::max(maxval,peak);
  }
 }
 std::cout<<"FINAL L="<<L<<" P="<<P<<" prefix="<<pre.size()<<" suffix="<<suf.size()<<" lo="<<lo<<" hi="<<hi<<" count="<<count<<" total_steps="<<total_steps<<" maxsteps="<<maxsteps<<" maxval="<<maxval<<" escaped="<<escaped<<" slow="<<slow<<std::endl;
 return escaped||slow?1:0;
}
