#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std; using U=uint32_t;using V=array<int,3>;
const U minimal[]={3379209u,1290409u,3278693u,22285529u,28378025u,50755075u};
V rep(int i){int a=i%4,b=(i/4)%4,c=i/16;return {a,b,(a+b+2*c)%4};}
int par(int x){return __builtin_parity(x);}
struct R{int lo,hi;};
void test(int n,vector<pair<int,int>>edges){vector<R>rs[8];for(int x=0;x<8;x++)for(int y=0;y<(1<<(int)edges.size());y++){vector<int>d(n);for(int i=0;i<3;i++)d[i]=(x>>i)&1;for(int j=0;j<(int)edges.size();j++)if((y>>j)&1){d[edges[j].first]++;d[edges[j].second]++;}int lo=0,hi=0;for(int i=0;i<n;i++){lo|=(d[i]&1)<<i;hi|=((d[i]>>1)&1)<<i;}rs[x].push_back({lo,hi});}
 int firstbad=0;long long nbad[6]={},nt=0;int tbad=0;
 for(int p=0;p<1<<n;p++)for(int g0=0;g0<1<<n;g0++)for(int g1=0;g1<1<<n;g1++){
   unsigned good[8]={};for(int x=0;x<8;x++)for(auto [l,h]:rs[x]){int f=l^p,q=h^(g0&~f)^(g1&f);bool safe=true;for(auto [a,b]:edges)if(((f>>a)^(f>>b))&((q>>a)^(q>>b))&1){safe=false;break;}if(!safe)continue;for(int z=0;z<8;z++)if(!(f&(q^z)&7))good[x]|=1u<<z;}
   for(int pb=0;pb<8;pb++)if(par(pb)^par(p))for(int gb=0;gb<8;gb++){
     U allowed=0;for(int j=0;j<32;j++){auto r=rep(j);int x=pb;for(int i=0;i<3;i++)x^=(r[i]&1)<<i;int q=gb;for(int i=0;i<3;i++)q^=(((r[i]+((x>>i)&1))>>1)&1)<<i;if(good[x]&(1u<<q))allowed|=1u<<j;}
     bool ok=true;for(int k=0;k<6;k++)if(!(allowed&minimal[k])){nbad[k]++;ok=false;}
     if(!ok){tbad++;if(firstbad++<8)cout<<"bad type "<<n<<" "<<p<<","<<g0<<","<<g1<<" ; "<<pb<<","<<gb<<" allow "<<allowed<<"\n";}
     nt++;
   }
 }
 cout<<"n="<<n<<" types="<<nt<<" bad types="<<tbad<<" failures per minimal:";for(auto v:nbad)cout<<" "<<v;cout<<"\n";assert(tbad==0);
}
int main(){test(3,{{0,1},{0,2},{1,2}});test(5,{{0,3},{0,4},{1,3},{1,4},{2,3},{2,4}});}
