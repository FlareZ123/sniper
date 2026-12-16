// Exact enumeration of multiplicity vectors for bipartite complements
// with one side of size four; no floating-point predicates.
#include <array>
#include <algorithm>
#include <iostream>
#include <set>
#include <chrono>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int B=4,M=15,MAXA=15,MAXN=MAXA+B;
int c[16],a,n, signs[16], choose[5][5];
struct Dual{array<int,5> q{}; bool full=false;};
Dual dual[1<<15];
uint64_t total,valid,rec;
set<array<int,MAXN+1>> polys;
void go(int i,int rem,int support){
 if(i<15){
  for(int z=0;z<=rem;z++){c[i]=z;go(i+1,rem-z,support|(z?(1<<(i-1)):0));}
  return;
 }
 c[15]=rem;if(rem)support|=1<<14;
 ++total;auto &d=dual[support];if(!d.full)return;
 ++valid;
 int s[16];for(int j=0;j<16;j++)s[j]=c[j];
 for(int bit=1;bit<16;bit<<=1)for(int j=0;j<16;j++)if(!(j&bit))s[j]+=s[j|bit];
 array<int,MAXN+1> p{};p[n]=1;p[0]=1;
 for(int j=1;j<16;j++)p[s[j]]-=signs[j];
 for(int j=0;j<=4;j++)p[j]-=d.q[j];
 if(p[0]!=1)return;
 for(int j=1;j<=n/2;j++)if(p[j]!=p[n-j])return;
 ++rec;polys.insert(p);
}
int main(int argc,char**argv){
 int lim=argc>1?atoi(argv[1]):14;
 if(lim<4||lim>MAXA)return 2;
 for(int i=0;i<5;i++)for(int j=0;j<=i;j++)choose[i][j]=(j==0||j==i)?1:choose[i-1][j-1]+choose[i-1][j];
 for(int j=1;j<16;j++)signs[j]=__builtin_popcount(j)%2?1:-1;
 for(int mask=1;mask<(1<<15);mask++){
  int u=0, down=0;
  for(int j=1;j<16;j++)if(mask>>(j-1)&1){u|=j;for(int k=j;;k=(k-1)&j){down|=1<<k;if(k==0)break;}}
  dual[mask].full=(u==15);
  for(int k=0;k<16;k++)if(down>>k&1){int t=__builtin_popcount(k);for(int j=0;j<=t;j++)dual[mask].q[j]+=choose[t][j]*((t-j)%2?-1:1);}
 }
 for(a=4;a<=lim;a++){
  n=a+B;total=valid=rec=0;polys.clear();auto start=chrono::steady_clock::now();go(1,a,0);
  cerr<<a<<" total "<<total<<" valid "<<valid<<" reciprocal "<<rec<<" distinct "<<polys.size()<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  for(auto &p:polys){cout<<n;for(int j=0;j<=n;j++)cout<<' '<<p[j];cout<<'\n';}
 }
}
