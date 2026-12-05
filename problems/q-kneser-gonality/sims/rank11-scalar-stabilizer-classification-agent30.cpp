#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <algorithm>
using namespace std;
constexpr int Q=64,L=32;
int M[Q][Q], inv[Q], tr[Q], sq[Q], rt[Q], qu[Q], pw[Q][6], par[L][L];
using A=array<int,5>; using P=array<int,10>;
int mult(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&64)a^=67;}return z;}
int eval(const A &a,int x){int v=0;while(x){int i=std::countr_zero((unsigned)x);v^=a[i];x&=x-1;}return v;}
int evalpoly(const array<int,6>& a,int x){int v=0;for(int j=0;j<6;j++)v^=M[a[j]][pw[x][j]];return v;}
int degree(int t){for(int j=1;j<=6;j++){int z=t;for(int k=0;k<j;k++)z=sq[z];if(z==t)return j;}assert(false);return 0;}
void setup(){for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)M[a][b]=mult(a,b);for(int a=0;a<Q;a++){sq[a]=M[a][a];rt[sq[a]]=a;}for(int a=0;a<Q;a++){for(int b=1;b<Q;b++)if(M[a][b]==1)inv[a]=b;pw[a][0]=a;for(int j=1;j<6;j++)pw[a][j]=sq[pw[a][j-1]];int t=0;for(int j=0;j<6;j++)t^=pw[a][j];tr[a]=t;assert(t<=1);}for(int a=0;a<Q;a++){for(int j=0;j<5;j++)qu[a]|=tr[M[a][1<<j]]<<j;assert(tr[a]==(a>=32));}for(int a=0;a<L;a++)for(int b=0;b<L;b++)par[a][b]=popcount((unsigned)(a&b))%2;}
using Pair=array<int,10>; // C columns, G-star columns
set<Pair> allpairs; map<Pair,int> pairdegrees;
map<int,int> ucounts, pcounts;
int make_pairs(int u,int v){int theta=M[v][inv[u]],d=degree(theta);if(d!=6 && (d!=3 || (degree(u)!=1&&degree(u)!=3)))return 0;
 int a=sq[u], b=M[a][M[theta][theta^1]];
 set<Pair> pairs;
 for(int w=0;w<Q;w++){
   bool ok=true;int alpha=b^w;
   for(int j=d;j<6;j+=d)if(pw[w][j]!=alpha)ok=false;
   if(!ok)continue;
   array<int,6> poly{};
   for(int j=1;j<6;j++)if(j%d){poly[j]=M[pw[w][j]^alpha][inv[pw[theta][j]^theta]];}
   for(int free=0;free<(d==3?Q:1);free++){
     if(d==3)poly[3]=free;
     poly[0]=a;for(int j=1;j<6;j++)poly[0]^=poly[j];
     A c{},g{};
     for(int j=0;j<5;j++){int x=1<<j;c[j]=M[inv[u]][evalpoly(poly,x)^M[a][x]];for(int k=0;k<6;k++){int b0=1<<k;g[j]|=tr[M[x][evalpoly(poly,M[inv[u]][b0])]]<<k;}}
     // Decode the trace-dual coordinate bit-mask into field coordinates.
     for(int j=0;j<5;j++){int z=-1;for(int f=0;f<Q;f++){int m=0;for(int k=0;k<6;k++)m|=tr[M[f][1<<k]]<<k;if(m==g[j]){z=f;break;}}assert(z>=0);g[j]=z;}
     assert(c[0]==0);
     for(int t : {u,v})for(int j=0;j<5;j++){int x=1<<j;for(int k=0;k<5;k++)assert(tr[M[M[t][x]][g[k]]]==tr[M[1<<k][M[t][c[j]]^M[sq[t]][x]]]);}
     Pair p;copy(c.begin(),c.end(),p.begin());copy(g.begin(),g.end(),p.begin()+5);pairs.insert(p);
   }
 }
 assert((int)pairs.size()==(d==6?16:128));
 ucounts[d]++;pcounts[d]+=pairs.size();for(auto p:pairs){assert(allpairs.insert(p).second);pairdegrees[p]=d;}
 return pairs.size();
}
long long esolutions=0;
int main(){setup();for(int u=1;u<Q;u++)for(int v=u+1;v<Q;v++)if((u^v)>v)make_pairs(u,v);cerr<<"U count full "<<ucounts[6]<<" quadratic "<<ucounts[3]<<" pairs "<<allpairs.size()<<"\n";assert(ucounts[6]==567&&ucounts[3]==7&&allpairs.size()==9968);
 map<array<int8_t,961>,P> found;
 int pairid=0,withE=0;map<int,long long> es_by_d, pairs_by_d;map<int,set<array<int8_t,961>>> prof_by_d;
 for(auto p:allpairs){
   A c{},g{};copy(p.begin(),p.begin()+5,c.begin());copy(p.begin()+5,p.end(),g.begin());
   array<uint32_t,L> allowed{};array<uint32_t,L> ks{};
   for(int x=1;x<L;x++){
     int cx=eval(c,x);for(int k=1;k<L;k++){int gk=eval(g,k);if((M[x][gk]^M[k][cx])==rt[M[x][k]])ks[x]|=uint32_t(1)<<k;}
     assert(ks[x]);
     for(int e=1;e<L;e++)for(int k=1;k<L;k++)if((ks[x]>>k&1)&&par[k][e]){allowed[x]|=uint32_t(1)<<e;break;}
   }
   A e{};int ev[L]={0};long long before=esolutions;
   auto recurse=[&](auto&& self,int j)->void{
      if(j==5){esolutions++;es_by_d[pairdegrees[p]]++;array<int8_t,961> s{};for(int x=1;x<L;x++)for(int k=1;k<L;k++)if(ks[x]>>k&1)s[(x-1)*31+k-1]=par[k][ev[x]]?-1:1;
       P seed{};for(int i=0;i<5;i++)seed[0]|=g[i]<<(6*i);for(int i=1;i<5;i++)seed[i]=c[i];for(int i=0;i<5;i++)seed[5+i]=e[i];found.emplace(s,seed);prof_by_d[pairdegrees[p]].insert(s);return;}
      int n=1<<j;uint32_t opts=allowed[n];while(opts){int z=countr_zero(opts);opts&=opts-1;bool ok=true;for(int x=0;x<n;x++){ev[n+x]=z^ev[x];if(!(allowed[n+x]>>(z^ev[x])&1)){ok=false;break;}}if(ok){e[j]=z;self(self,j+1);}}
   };recurse(recurse,0);if(esolutions>before){withE++;pairs_by_d[pairdegrees[p]]++;}if(++pairid%1000==0)cerr<<pairid<<" pairs, E "<<esolutions<<" profiles "<<found.size()<<"\n";
 }
 cerr<<"DONE pairs with E "<<withE<<" E solutions "<<esolutions<<" distinct profiles "<<found.size()<<"\n";
 for(auto [d,k]:pairs_by_d)cerr<<"degree "<<d<<" compatible pairs "<<k<<" E "<<es_by_d[d]<<" distinct profiles "<<prof_by_d[d].size()<<"\n";
 assert(withE==1292&&esolutions==45696&&found.size()==2469);
 assert(pairs_by_d[3]==221&&pairs_by_d[6]==1071&&es_by_d[3]==11808&&es_by_d[6]==33888&&prof_by_d[3].size()==567&&prof_by_d[6].size()==1902);
 // Independent direct defect histogram and stabilizer replay for each representative.
 for(auto &[s,p]:found){A c{},g{},e{};for(int j=0;j<5;j++){g[j]=(p[0]>>(6*j))&63;e[j]=p[5+j];if(j)c[j]=p[j];}int G[Q]={0};for(int b=0;b<Q;b++)for(int j=0;j<5;j++)G[b]|=tr[M[g[j]][b]]<<j;
  int st=0;for(int t=0;t<Q;t++){bool ok=true;for(int j=0;j<5;j++){int x=1<<j;if(G[M[t][x]]!=qu[M[t][c[j]]^M[sq[t]][x]])ok=false;}st+=ok;}assert(st==4);
  int col[L]={0};for(int x=1;x<L;x++){int h[L]={0};int cx=eval(c,x),ex=eval(e,x);for(int b=0;b<Q;b++)h[G[b]^ex^qu[M[M[b][b^cx]][inv[x]]]]++;assert(h[0]==0);for(int z=1;z<L;z++)col[z]+=h[z];for(int k=1;k<L;k++){int sum=0;for(int z=0;z<L;z++)sum+=(par[z][k]?-1:1)*h[z];assert(sum==Q*s[(x-1)*31+k-1]);}}for(int z=1;z<L;z++)assert(col[z]==Q);
 }
 cerr<<"PASS direct histograms and stabilizers on all "<<found.size()<<" distinct profiles\n";
 ofstream o("profiles.bin",ios::binary);int count=found.size();o.write((char*)&count,4);for(auto &[s,p]:found){o.write((char*)p.data(),40);o.write((char*)s.data(),961);}
}
