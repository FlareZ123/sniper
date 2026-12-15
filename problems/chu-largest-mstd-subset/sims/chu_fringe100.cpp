#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <map>
#include <algorithm>
#include <cstdlib>
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
U sum(U a,U b){U s=0;while(a){int i=__builtin_ctzll(a);a&=a-1;s|=b<<i;}return s;}
U pattern(int n,int which){
  U a=which<2 ? ((1ULL<<3)|(1ULL<<4)|(1ULL<<6)) : ((1ULL<<3)|(1ULL<<5)|(1ULL<<6));
  U b=which<2 ? ((1ULL<<1)|(1ULL<<4)|(1ULL<<5)|(1ULL<<6)) : ((1ULL<<2)|(1ULL<<4)|(1ULL<<5)|(1ULL<<6));
  if(which%2)std::swap(a,b);
  U h=a;for(int j=0;j<7;j++)if(b>>j&1)h|=1ULL<<(n-1-j);return h;
}
int excess(U p,int n){U ss=sum(p,p),rev=0;for(int j=0;j<n;j++)if(p>>j&1)rev|=1ULL<<(n-1-j);return pc(ss)-pc(sum(p,rev));}
void short_check(){for(int n=16;n<=27;n++){U mask=(1ULL<<n)-1;int count=0;std::map<int,int> hist;U h=(1<<7)-1;while(h<=mask){U p=mask^h;int e=excess(p,n);if(e>0){count++;hist[e]++;if(n>=19){bool ok=false;for(int j=0;j<4;j++)ok|=h==pattern(n,j);assert(ok&&e==1);}}U c=h&-h,r=h+c;h=(((r^h)>>2)/c)|r;}std::cout<<"n="<<n<<" count="<<count;for(auto [e,c]:hist)std::cout<<" E"<<e<<":"<<c;std::cout<<'\n';assert(count==(n==16?6:n==17?10:n==18?8:4));}}
// Ordered fringe pairs grouped by hole cost; i<j gets reflection multiplicity 2.
void fringes(int h){int w=2*h, m=w-1;U mask=(1ULL<<w)-1, lim=(1ULL<<m);std::vector<std::vector<std::pair<U,int>>> buckets(h+1);for(U q=0;q<lim;q++){int j=pc(q);if(j>h)continue;U p=mask^(q<<1);buckets[j].push_back({p,pc(sum(p,p)&mask)});}std::map<std::pair<int,int>,uint64_t> counts;U crossmask=(1ULL<<h)-1;for(int i=0;i<=h;i++)for(int j=0;j<=h-i;j++){if(i>j)continue;for(auto [a,sa]:buckets[i])for(auto [b,sb]:buckets[j]){int e=sa+sb-2*pc(sum(a&crossmask,b&crossmask)&crossmask)-2*h;if(e>0){counts[{i+j,e}]+=(i==j?1:2);if(i+j==7){U ha=mask^a,hb=mask^b,actual=ha;for(int k=0;k<w;k++)if(hb>>k&1)actual|=1ULL<<(2*w-1-k);bool ok=false;for(int k=0;k<4;k++)ok|=actual==pattern(2*w,k);assert(ok&&e==1);}}}}std::cout<<"h="<<h<<'\n';for(auto [key,n]:counts)std::cout<<" j="<<key.first<<" E="<<key.second<<" count="<<n<<'\n';assert(counts[std::make_pair(7,1)]==4);}
int main(int argc,char**argv){short_check();int maxh=argc>1?atoi(argv[1]):10;assert(maxh>=7&&maxh<=10);for(int h=7;h<=maxh;h++)fringes(h);}
