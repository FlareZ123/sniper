// Exact aligned quartet slice test with marked marginal and seven clean forms.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;constexpr int P=17;constexpr U ALL=(1u<<17)-1;
int m(int x){x%=P;return x<0?x+P:x;}
U rot(U u,int a){return ((u<<a)|(u>>(17-a)))&ALL;}
struct Cap{array<U,5> a{};void add(int t){U b=1u<<t;int k=0;while(k<5&&(a[k]&b))k++;assert(k<5);a[k]|=b;}void take(int t){U b=1u<<t;assert(a[0]&b);int k=4;while(!(a[k]&b))k--;a[k]^=b;}};
int comb[18][6];using Arr=array<int,17>;
struct Search{
 array<Arr,7> shift;Arr need;array<int,21> pts;uint64_t nodes=0,leaves=0,withoutLine=0,valid=0;int npts=0;
 U mask;bool stopFirst=true,requireEmpty=false;array<int,4> vx,vy;
 bool leaf(const array<Cap,7>&cap){for(auto c:cap)for(U a:c.a)assert(!a);assert(npts==21);++leaves;
  bool emptyOther=false;for(int d=0;d<18;d++){int cnt[17]={};for(int pt:pts)cnt[d==17?pt/17:m(pt%17-d*(pt/17))]++;if(*max_element(cnt,cnt+17)==17)return false;if(d!=17&&!(mask>>d&1)&&*min_element(cnt,cnt+17)==0)emptyOther=true;}++withoutLine;
  if(requireEmpty&&!emptyOther)return false;++valid;
  cout<<"SLICE mask="<<mask<<" V=";for(int i=0;i<4;i++)cout<<vx[i]<<":"<<vy[i]<<",";cout<<" H=";for(int pt:pts)cout<<pt/17<<":"<<pt%17<<",";cout<<" emptyOther="<<emptyOther<<endl;return stopFirst;
 }
 bool choose(U rows,int x,int k,U mb,array<Cap,7> cap){if(!k)return rec(rows,cap);for(U u=mb;u;u&=u-1){if(__builtin_popcount(u)<k)break;int y=__builtin_ctz(u);auto c=cap;for(int j=0;j<7;j++){int v=y-shift[j][x];if(v<0)v+=17;c[j].take(v);}pts[npts++]=17*x+y;bool ok=choose(rows,x,k-1,u&(u-1),c);--npts;if(ok)return true;}return false;}
 bool rec(U rows,const array<Cap,7>&cap){++nodes;if(!rows)return leaf(cap);int best=1000000,xb=-1;U mb=0;for(U u=rows;u;u&=u-1){int x=__builtin_ctz(u);U c=ALL;for(int j=0;j<7;j++)c&=rot(cap[j].a[0],shift[j][x]);int k=comb[__builtin_popcount(c)][need[x]];if(k<best){best=k;xb=x;mb=c;if(k<=1)break;}}if(!best)return false;return choose(rows^(1u<<xb),xb,need[xb],mb,cap);}
 bool run(U mask0){mask=mask0;assert(__builtin_popcount(mask)==7);array<Cap,7> cap;int j=0;for(int d=0;d<17;d++)if(mask>>d&1){for(int x=0;x<17;x++)shift[j][x]=m(d*x);cap[j].a[0]=ALL;for(int i=0;i<4;i++)cap[j].add(m(vy[i]-d*vx[i]));j++;}assert(j==7);U rows=0;for(int x=0;x<17;x++)if(need[x])rows|=1u<<x;return rec(rows,cap);}
};
int main(int argc,char**argv){
 assert(argc>=3);int first=atoi(argv[1]),last=atoi(argv[2]);bool stopFirst=argc<4||atoi(argv[3]);bool requireEmpty=argc>4&&atoi(argv[4]);
 for(int n=0;n<18;n++)for(int k=0;k<6;k++){int a=1;for(int j=0;j<k;j++)a=a*(n-j)/(j+1);comb[n][k]=(k<=n?a:0);}
 array<int,4> X;Arr h;for(int&i:X)cin>>i;for(int&i:h)cin>>i;assert(cin);int mass=0;for(int v:h){assert(v>=0&&v<=5);mass+=v;}assert(mass==21);assert(X[0]<X[1]&&X[1]<X[2]&&X[2]<X[3]);
 // Normalize first two virtual y coordinates by shear and translation, then scale remaining pair.
 vector<array<int,4>> Ys={{0,0,0,0},{0,0,0,1}};for(int y=0;y<17;y++)Ys.push_back({0,0,1,y});assert(Ys.size()==19);
 for(int k=first;k<last;k++){
   auto Y=Ys[k];uint64_t cases=0;Search s;s.need=h;s.vx=X;s.vy=Y;s.stopFirst=stopFirst;s.requireEmpty=requireEmpty;
   for(U mask=1;mask<=ALL;mask++)if(__builtin_popcount(mask)==7){
     if(k==0){bool canon=true;for(int a=2;a<17;a++){U u=0;for(int d=0;d<17;d++)if(mask>>d&1)u|=1u<<m(a*d);if(u<mask){canon=false;break;}}if(!canon)continue;}
     ++cases;if(s.run(mask)){cout<<"Yclass "<<k<<" cases "<<cases<<" nodes "<<s.nodes<<" leaves "<<s.leaves<<" noline "<<s.withoutLine<<" valid "<<s.valid<<endl;return 1;}
   }
   cout<<"Yclass "<<k<<" cases "<<cases<<" nodes "<<s.nodes<<" leaves "<<s.leaves<<" noline "<<s.withoutLine<<" valid "<<s.valid<<endl;
 }
}
