#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using U=uint32_t;
struct Field{
 U n,N,poly=0;std::vector<U>ex,lg,sq,iv;std::vector<int>as;
 Field(U n):n(n),N(1u<<n),ex(2*(N-1)),lg(N),sq(N),iv(N),as(N,-1){
  for(U p=N|1;p<2*N;p+=2){U a=1,j=0;do{ex[j++]=a;a<<=1;if(a&N)a^=p;}while(a!=1&&j<N-1);if(j==N-1&&a==1){poly=p;break;}}
  assert(poly);for(U j=0;j<N-1;++j){lg[ex[j]]=j;ex[j+N-1]=ex[j];}
  for(U x=0;x<N;++x){sq[x]=mul(x,x);iv[x]=x?ex[N-1-lg[x]]:0;as[sq[x]^x]=x;}
 }
 U mul(U a,U b)const{return a&&b?ex[lg[a]+lg[b]]:0;}
};
struct DSU{std::vector<U>p,s;DSU(U n):p(n),s(n,1){std::iota(p.begin(),p.end(),0);}U f(U x){while(x!=p[x]){p[x]=p[p[x]];x=p[x];}return x;}void u(U a,U b){a=f(a);b=f(b);if(a==b)return;if(s[a]<s[b])std::swap(a,b);p[b]=a;s[a]+=s[b];}};
int main(int argc,char**argv){U start=argc>1?std::atoi(argv[1]):1,end=argc>2?std::atoi(argv[2]):11;for(U m=start;m<=end;++m){Field F(2*m);U r=F.ex[(F.N-1)/3];assert(r!=1&&F.sq[r]==(r^1));DSU G(F.N);G.u(0,1);std::vector<uint8_t>active(F.N);active[0]=1;
 for(U x=1;x<F.N;++x){G.u(x,F.mul(x,r));int z=F.as[1^F.sq[F.iv[x]]];if(z>=0){for(U t:{U(z),U(z)^1}){U y=F.mul(x,t);assert((F.sq[x]^F.mul(x,y)^F.sq[y])==1);if(y!=x){active[x]=1;G.u(x,y);}}}}
 std::vector<U>na(F.N);for(U x=0;x<F.N;++x)if(active[x])++na[G.f(x)];std::map<U,U>counts;U main=G.f(0),star=0;for(U x=0;x<F.N;++x)if(G.f(x)==x&&x!=main){assert(G.s[x]%3==0&&na[x]%3==0);if(G.s[x]<21)assert(G.s[x]==9);if(G.s[x]==21){assert(na[x]==9);++star;}++counts[G.s[x]];}
 std::cout<<m<<" star="<<star<<" main="<<G.s[main]<<" sizes:";for(auto [k,v]:counts)if(k<1000)std::cout<<" "<<k<<":"<<v;std::cout<<"\n"<<std::flush;
 }}
