#include <array>
#include <bitset>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
int M[16][16],iv[16],pow2[16],pow8[16];int orbit[65536],rep[3],idx[65536];uint64_t kp[256];int cls[256];vector<int> planes;
int mul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&16)a^=19;}return c;}
int plane(int a,int b){return (1<<a)|(1<<b)|(1<<(a^b));}
using Four=array<int,16>;vector<Four> fs[3];set<Four> fsset[3];
void listFour(vector<int>&s,int piv,int last,int j){if(s.size()==16){Four a;copy(s.begin(),s.end(),a.begin());sort(a.begin(),a.end());fs[j].push_back(a);fsset[j].insert(a);return;}
 for(int h=last+1;h<8;h++)for(int v=1<<h;v<1<<(h+1);v++)if(!(v&piv)){bool ok=true;for(int z:s)if(cls[v^z]!=-1&&cls[v^z]!=j){ok=false;break;}if(!ok)continue;int n=s.size();for(int i=0;i<n;i++)s.push_back(s[i]^v);listFour(s,piv|(1<<h),h,j);s.resize(n);}}
int fvals[256];int geos=0;uint64_t tested=0,parity=0;map<int,uint64_t> scalars;int pt[16][16],topval[256][3];

uint64_t gaugeConfigs=0,gaugeSolutions=0,affineGeo=0,specialGeo=0;map<int,int> gaugeRank,quotientDim,affineRank;int localAffine=0,localSpecial=0;
struct Equations {
 array<bitset<145>,144> rows{};
 int rank=0;
 bitset<145> reduce(bitset<145> x) const {for(int i=0;i<144;i++)if(x[i]&&rows[i][i])x^=rows[i];return x;}
 bool add(bitset<145> x){for(int i=0;i<144;i++)if(x[i]){if(rows[i][i])x^=rows[i];else{rows[i]=x;rank++;return true;}}return !x[144];}
};
using Row=bitset<145>;using Clause=pair<Row,Row>;
bool dot(Row x,Row y){return (x&y).count()&1;}

int hval(Row y,int x,int p){int z=0;for(int i=0;i<8;i++)if(x>>i&1)for(int j=1;j<4;j++)if(p>>j&1)for(int b=0;b<4;b++)if(y[i*12+(j-1)*4+b])z^=1<<b;return z;}
int kval(Row y,int p,int q){int z=0;for(int j=1;j<4;j++)if(p>>j&1)for(int i=0;i<4;i++)if(q>>i&1)for(int b=0;b<4;b++)if(y[96+(j-1)*16+i*4+b])z^=1<<b;return z;}
void gauge(Equations sys,const vector<Clause>& special){
 // Ground changes and output shears act by translations on h,K.
 vector<Row> gs;
 for(int j=1;j<4;j++)for(int a=0;a<3;a++){Row g;for(int i=0;i<8;i++)for(int b=0;b<4;b++)if(topval[1<<i][a]>>b&1)g.set(i*12+(j-1)*4+b);gs.push_back(g);}
 for(int i=0;i<4;i++)for(int b=0;b<4;b++){Row g;auto S=[&](int q){return (q>>i&1)?1<<b:0;};for(int a=0;a<8;a++)for(int j=1;j<4;j++){int f=(fvals[1<<a]>>(4*(j-1)))&15,z=S(f);for(int c=0;c<4;c++)if(z>>c&1)g.set(a*12+(j-1)*4+c);}for(int j=1;j<4;j++)for(int a=0;a<4;a++){int z=S(M[1<<j][1<<a])^M[1<<j][S(1<<a)];for(int c=0;c<4;c++)if(z>>c&1)g.set(96+(j-1)*16+a*4+c);}gs.push_back(g);}
 Equations G;for(Row g:gs){for(int i=0;i<144;i++)if(sys.rows[i][i])assert(!dot(g,sys.rows[i]));for(auto [a,b]:special)assert(!dot(g,a)&&!dot(g,b));assert(G.add(g));}gaugeRank[G.rank]++;
 for(int i=0;i<144;i++)if(G.rows[i][i]){Row e;e.set(i);assert(sys.add(e));}
 vector<int> free;for(int i=0;i<144;i++)if(!sys.rows[i][i])free.push_back(i);quotientDim[free.size()]++;cout<<"GAUGECASE "<<sys.rank<<" free="<<free.size()<<"\n";if(free.size()>=20){cout<<"SKIP large free space\n";return;}
 gaugeConfigs++;
 for(int z=0;z<(1<<free.size());z++){
  Row y;for(int i=0;i<free.size();i++)if(z>>i&1)y.set(free[i]);for(int i=143;i>=0;i--)if(sys.rows[i][i]&&dot(sys.rows[i],y)!=sys.rows[i][144])y.flip(i);
  for(int i=0;i<144;i++)if(sys.rows[i][i])assert(dot(sys.rows[i],y)==sys.rows[i][144]);
  bool ok=true;for(auto [a,b]:special)if(!dot(a,y)&&!dot(b,y)){ok=false;break;}if(!ok)continue;gaugeSolutions++;
  int id=gaugeConfigs*(1<<20)+z;
  for(int ker=1;ker<8;ker++){
   int a=1;while(a==ker)a++;int b=1;while(b==ker||b==a||b==(a^ker))b++;
   auto eval=[&](int i,int x){int v=0;for(int j=0;j<3;j++)if(x>>j&1)v^=topval[i][j];return v;};
   int tx[16];fill(tx,tx+16,-1);for(int i=0;i<256;i++)if(eval(i,ker)==0){int t=eval(i,a);assert(tx[t]<0);tx[t]=i;}for(int t:tx)assert(t>=0);int lambda=eval(tx[1],b);assert(lambda>1);for(int t=0;t<16;t++)assert(eval(tx[t],b)==M[lambda][t]);
   cout<<"KERNEL "<<id<<" "<<ker<<" "<<lambda;for(int j=1;j<4;j++)for(int q=0;q<4;q++)cout<<" "<<kval(y,1<<j,1<<q);for(int t=1;t<16;t<<=1){int x=tx[t];cout<<" "<<fvals[x];for(int p=2;p<16;p<<=1)cout<<" "<<hval(y,x,p);}cout<<"\n";
  }
 }
}
int kv[4096][35];
bool affine(){
 Equations sys;vector<Clause> special;int eqs=0;
 for(int x=1;x<256;x++){int u=topval[x][0],v=topval[x][1],w=topval[x][2];int e=0;for(int b=1;b<8;b++){int y=0;if(b&1)y^=u;if(b&2)y^=v;if(b&4)y^=w;if(y)e|=1<<y;}
  if(__builtin_popcount((unsigned)e)!=3)continue;
  int f=fvals[x];uint64_t k=kp[x];while(k){int pi=__builtin_ctzll(k);k&=k-1;int P=planes[pi],p=__builtin_ctz((unsigned)P),s=__builtin_ctz((unsigned)(P^(1<<p))),w0=kv[x][pi];assert(w0>=0);
   int shift=0;for(int a=0;a<16;a++)if((e|1)>>a&1)for(int b=0;b<16;b++)if((e|1)>>b&1)shift|=1<<(M[s][a]^M[p][b]);assert(__builtin_popcount((unsigned)shift)==(orbit[e]==2?4:8));
   vector<int> ells;for(int a=1;a<16;a++){bool good=true;for(int b=0;b<16;b++)if((shift>>b&1)&&__builtin_parity((unsigned)(a&b))){good=false;break;}if(good)ells.push_back(a);}assert(ells.size()==(orbit[e]==2?3:1));
   vector<Row> rs;for(int ell:ells){Row row;
    for(int j=1;j<4;j++)for(int b=0;b<4;b++){
     int h=(p>>j&1?M[s][1<<b]:0)^(s>>j&1?M[p][1<<b]:0);if(!__builtin_parity((unsigned)(ell&h)))continue;
     for(int i=0;i<8;i++)if(x>>i&1)row.flip(i*12+(j-1)*4+b);
     for(int i=0;i<4;i++)if(w0>>i&1)row.flip(96+(j-1)*16+i*4+b);
    }rs.push_back(row);
   }
   if(orbit[e]==2){special.push_back({rs[0],rs[1]});}else{eqs++;rs[0][144]=1;if(!sys.add(rs[0]))return false;}
  }
 }
 affineRank[sys.rank]++;affineGeo++;localAffine++;auto before=gaugeSolutions;gauge(sys,special);if(gaugeSolutions>before){specialGeo++;localSpecial++;return true;}return false;
}

void check(){tested++;uint64_t seen[35]={};for(int u=0;u<16;u++)for(int v=0;v<16;v++)if(u||v){int w=M[2][u]^M[4][v];int e=0;for(int z:{u,v,w,u^v,u^w,v^w,u^v^w})if(z)e|=1<<z;if(__builtin_popcount((unsigned)e)!=3)continue;int x=pt[u][v],j=orbit[e];assert(j>=0);if(cls[x]!=-1&&cls[x]!=j)return;if(j!=2){if(seen[idx[e]]&kp[x])return;seen[idx[e]]|=kp[x];}}
 parity++;int n=0;for(int ker=1;ker<8;ker++){int a=1;while(a==ker)a++;int x1=0,x2=0;int t1[16]={};for(int u=0;u<16;u++)for(int v=0;v<16;v++){int w=M[2][u]^M[4][v];int rows[3]={u,v,w};int z=0,t=0;for(int k=0;k<3;k++){if(ker>>k&1)z^=rows[k];if(a>>k&1)t^=rows[k];}if(!z)t1[t]=pt[u][v];}x1=t1[1]&15;x2=t1[1]>>4;bool sc=true;for(int t=1;t<16;t++)if(t1[t]!=(M[x1][t]|(M[x2][t]<<4))){sc=false;break;}n+=sc;}scalars[n]++;for(int u=0;u<16;u++)for(int v=0;v<16;v++){int x=pt[u][v];topval[x][0]=u;topval[x][1]=v;topval[x][2]=M[2][u]^M[4][v];}affine();if(parity<=10){cout<<"EXAMPLE scalarKernels="<<n<<" g=";for(int t:{1,2,4,8})cout<<pt[t][0]<<",";cout<<" h=";for(int t:{1,2,4,8})cout<<pt[0][t]<<",";cout<<"\n";} }
int g[16],h[16],match[256];const Four*gu;void rec(int d){if(d==4){for(int u=0;u<16;u++)for(int v=0;v<16;v++)pt[u][v]=g[u]^match[g[v]];check();return;}int a=1<<d;for(int x:*gu)if(x&&find(g,g+a,x)==g+a){for(int i=0;i<a;i++)g[a+i]=g[i]^x;rec(d+1);}}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(M[a][b]==1)iv[a]=b;for(int a=0;a<16;a++)pow2[a]=M[a][a];for(int a=0;a<16;a++)pow8[a]=pow2[pow2[pow2[a]]];
 fill(orbit,orbit+65536,-1);int orbs=0;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++){int m=plane(a,b);if(orbit[m]>=0)continue;rep[orbs]=m;for(int c=1;c<16;c++)orbit[plane(M[a][c],M[b][c])]=orbs;orbs++;}for(int m=0;m<65536;m++)if(orbit[m]>=0){idx[m]=planes.size();planes.push_back(m);}assert(orbs==3&&planes.size()==35);
 for(int x=1;x<256;x++){int a=x&15,b=x>>4;int mm=0;for(int w=0;w<16;w++){int ker=0;for(int p=1;p<16;p++)if((M[a][pow2[p]^p]^M[b][pow8[p]^p])==M[p][w])ker|=1<<p;int n=__builtin_popcount((unsigned)ker);assert(n<=3);if(n==3){mm|=1<<orbit[ker];for(int i=0;i<35;i++)if(planes[i]==ker){kp[x]|=1ull<<i;kv[x][i]=w;}}}assert(__builtin_popcount((unsigned)mm)<=1);cls[x]=mm?__builtin_ctz(mm):-1;for(int j=1;j<4;j++){int p=1<<j;fvals[x]|=(M[a][pow2[p]^p]^M[b][pow8[p]^p])<<(4*(j-1));}}
 for(int j=0;j<3;j++){vector<int>s={0};listFour(s,0,-1,j);cout<<"FOUR "<<j<<":"<<fs[j].size()<<"\n";assert(fs[j].size()==12);}
 int U=orbit[plane(1,2)],V=orbit[plane(1,4)],D=orbit[plane(1,2^4)];cout<<"UVD "<<U<<","<<V<<","<<D<<"\n";
 for(auto&u:fs[U])for(auto&v:fs[V]){bool ok=true;for(int x:u)if(x&&binary_search(v.begin(),v.end(),x)){ok=false;break;}if(!ok)continue;for(auto&d:fs[D]){fill(match,match+256,0);for(int x:u)if(x){for(int y:v)if(y&&binary_search(d.begin(),d.end(),x^y)){match[x]=y;break;}if(!match[x]){ok=false;break;}}if(!ok){ok=true;continue;}geos++;gu=&u;g[0]=0;g[1]=u[1];rec(1);}}
 cout<<"geos="<<geos<<" count="<<tested<<" parity="<<parity<<"\n";for(auto [k,n]:scalars)cout<<"SCALAR "<<k<<":"<<n<<"\n";cout<<"AFFINE "<<affineGeo<<" SPECIAL "<<specialGeo<<" GAUGE "<<gaugeConfigs<<" SOL "<<gaugeSolutions<<"\n";for(auto [k,n]:affineRank)cout<<"RANK "<<k<<":"<<n<<"\n";for(auto [k,n]:quotientDim)cout<<"FREE "<<k<<":"<<n<<"\n";
}
