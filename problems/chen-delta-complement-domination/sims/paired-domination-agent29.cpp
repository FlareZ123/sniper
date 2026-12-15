#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using Mask=unsigned;
static constexpr int INF=100;
static int pop(Mask x){return __builtin_popcount(x);}
static int first(Mask x){return __builtin_ctz(x);}
struct Result {int pd, forced, witness; Mask live;};
// For endpoint set S, an edge family with endpoint union exactly S exists
// iff F[S] is isolate-free. Minimum edge count = |S|-maximum matching.
static Result local(const vector<Mask>& a){
 int n=a.size(); Mask all=(1u<<n)-1, live=0;
 for(int i=0;i<n;++i)if(a[i])live|=1u<<i;
 array<unsigned char,128> mm{}, indep{}, isolated{};
 array<Mask,128> covered{};
 array<int,128> opt; opt.fill(INF); indep[0]=1;
 for(Mask s=0;s<=all;++s){
  if(s){int v=first(s);Mask t=s^(1u<<v);mm[s]=mm[t];
   for(Mask z=a[v]&t;z;z&=z-1)mm[s]=max<int>(mm[s],1+mm[t^(z&-z)]);
   indep[s]=indep[t] && !(a[v]&t);
   covered[s]=covered[t]|a[v]|(1u<<v);
   for(Mask z=s;z;z&=z-1)if(!(a[first(z)]&s)){isolated[s]=1;break;}
  }
  if(!isolated[s] && (covered[s]&live)==live)opt[s]=2*(pop(s)-mm[s]);
 }
 for(int i=0;i<n;++i)for(Mask s=0;s<=all;++s)if(!(s&(1u<<i)))opt[s]=min(opt[s],opt[s|(1u<<i)]);
 Result r{opt[0],0,0,live};
 for(Mask s=0;s<=all;++s)if((s&live)==s && indep[s]){
  assert(opt[s]<INF);
  if(opt[s]-pop(s)>r.forced){r.forced=opt[s]-pop(s);r.witness=s;}
 }
 return r;
}
static vector<Mask> graph(int n,Mask e){vector<Mask>a(n);int k=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++k)if((e>>k)&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
static void parts(int n,int i,vector<int>& labels,int k,vector<pair<int,Mask>>&out){
 if(i==n){Mask flip=0;int b=0;for(int x=0;x<n;++x)for(int y=x+1;y<n;++y,++b)if(labels[x]==labels[y])flip|=1u<<b;out.emplace_back(k,flip);return;}
 for(int j=0;j<=k;++j){labels[i]=j;parts(n,i+1,labels,max(k,j+1),out);}
}
static int correction(int n,Mask e,Mask flip){
 auto a=graph(n,e),p=graph(n,flip);Mask seen=0;int c=0;
 for(int i=0;i<n;++i)if(!(seen&(1u<<i))){
  Mask block=p[i]|(1u<<i);seen|=block;
  if(pop(block)==1){c++;continue;}bool problem=false;
  for(Mask z=block;z;z&=z-1){int v=first(z);if(!(a[v]&block)||!((~a[v])&block&~(1u<<v)))problem=true;}
  c+=problem?2:3;
 }
 return c;
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):7;assert(maxn>=1 && maxn<=7);
 for(int n=1;n<=maxn;++n){int bits=n*(n-1)/2;Mask total=1u<<bits,all=(1u<<n)-1;
  vector<Result> cache(total);for(Mask e=0;e<total;++e)cache[e]=local(graph(n,e));
  int worst[2]={-100,-100};Mask ew[2]={0,0};long long count[2]={0,0};
  for(Mask e=0;e<total;++e){auto x=cache[e],y=cache[(total-1)^e];bool ordinary=x.live==all && y.live==all; if(n==1)continue;
   int base=pop(x.live&y.live), excess=x.forced+y.forced-base;
   int t=ordinary?1:0;count[t]++;if(excess>worst[t]){worst[t]=excess;ew[t]=e;}
   if(excess>(ordinary?3:2)){cerr<<"LOCAL FAIL "<<n<<" "<<e<<" "<<excess<<" "<<ordinary<<"\n";return 1;}
  }
  cout<<"local n="<<n<<" cases="<<count[0]<<","<<count[1]<<" max excess="<<worst[0]<<","<<worst[1]<<" graph masks="<<ew[0]<<","<<ew[1]<<endl;
  vector<pair<int,Mask>> partitions;vector<int> labels(n);if(n<=6)parts(n,0,labels,0,partitions);
  long long checks=0;int maxglobal=-100;Mask gw=0,fw=0;int kw=0;
  auto check=[&](Mask e,int k,Mask flip){auto x=cache[e],y=cache[e^flip];if(x.live!=all||y.live!=all)return;int v=x.pd+y.pd-n-3*k;if(v>maxglobal){maxglobal=v;gw=e;fw=flip;kw=k;}if(x.pd+y.pd>n+3*k||x.pd+y.pd>n+correction(n,e,flip)){cerr<<"GLOBAL FAIL "<<n<<" "<<e<<" "<<flip<<"\n";exit(1);}auto a=graph(n,e),b=graph(n,flip);Mask seen=0,c5=0;int odd=0;bool ordinary=true,eq=true;
  for(int i=0;i<n;i++)if(!(seen&(1u<<i))){Mask block=b[i]|(1u<<i);seen|=block;bool cycle=pop(block)==5;
   for(Mask z=block;z;z&=z-1){int u=first(z),d=pop(a[u]&block);if(d!=2)cycle=false;if(d==0||d==pop(block)-1)ordinary=false;if(a[u]&~block)eq=false;}
   if(cycle)c5|=block;else {eq=false;odd+=pop(block)%2;}
  }
  if((x.pd+y.pd==n+3*k)!=eq){cerr<<"EQUALITY FAIL "<<n<<" "<<e<<" "<<flip<<endl;exit(1);}
  if(ordinary){int c0=0;seen=0;for(int i=0;i<n;i++)if(!(seen&(1u<<i))){Mask block=b[i]|(1u<<i);seen|=block;if(!(block&c5))continue;bool ext=false;for(Mask z=block;z;z&=z-1)if(a[first(z)]&c5&~block)ext=true;if(!ext)c0++;}
    if(x.pd+y.pd>n+2*k+c0-odd){cerr<<"ORDINARY REFINEMENT FAIL "<<n<<" "<<e<<" "<<flip<<endl;exit(1);}
  }
  checks++;};
  for(Mask e=0;e<total;++e){if(cache[e].live!=all)continue;if(n<=6){for(auto [k,f]:partitions)check(e,k,f);}else{auto a=graph(n,e);Mask f=0;unsigned degrees=0;for(auto u:a)degrees|=1u<<pop(u);int b=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j,++b)if(pop(a[i])==pop(a[j]))f|=1u<<b;check(e,pop(degrees),f);}}
  cout<<"global n="<<n<<" checks="<<checks<<" max excess over n+3k="<<maxglobal<<" witnesses="<<gw<<","<<fw<<","<<kw<<endl;
 }
 cout<<"PASS paired-domination forced and global sharp partition upper bounds"<<endl;
}
