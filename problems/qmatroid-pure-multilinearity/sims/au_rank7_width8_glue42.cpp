#include <array>
#include <vector>
#include <set>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <cstdint>
#include <bitset>
#include <functional>
using namespace std;
int M[16][16],iv[16],Tr[16];
int mul(int a,int b){int r=0;while(b){if(b&1)r^=a;b>>=1;a<<=1;if(a&16)a^=19;}return r;}
int rank4(array<int,4> a){int r=0;for(int j=0;j<4;j++){int k=r;while(k<4&&!(a[k]>>j&1))k++;if(k==4)continue;swap(a[r],a[k]);for(int i=0;i<4;i++)if(i!=r&&(a[i]>>j&1))a[i]^=a[r];r++;}return r;}
int plane(int a,int b){assert(a&&b&&a!=b);return (1<<a)|(1<<b)|(1<<(a^b));}
int orbit[65536],orbsize[3];uint64_t kernelPlanes[4096];vector<int> planes;
int F[4096]; // mask of kernel plane orbits, -1 if rank below 2
vector<pair<int,int>> good[16];
int av[16],bv[16];
uint64_t nodes[5],total,passCounts,passHall,passTriples,passFour,passSpread;uint64_t maxFour=0;map<int,uint64_t> fourHist;map<array<int,4>,uint64_t> hist;
array<int,4> matrixRows(int f){return {0,f&15,f>>4&15,f>>8&15};}
int ev(array<int,4> f,int p){int z=0;for(int i=0;i<4;i++)if(p>>i&1)z^=f[i];return z;}
struct Four {bitset<256> set; array<int,3> c{};};
vector<Four> four;
int cls[256];
int spreadN=0;
uint64_t gaugeConfigs=0,gaugeSolutions=0;
map<int,int> gaugeRank,quotientDim;
uint64_t geo=0,linearGeo=0,orbitGeo=0,parityGeo=0,affineGeo=0,specialGeo=0;
map<int,int> affineRank;
int localOrbit=0,localParity=0,localAffine=0,localSpecial=0;
int fvals[256];
uint64_t allSpreads=0,residual=0;
vector<int> chosen;
vector<vector<int>> spreadlist;
int goal[3];
void listFour(vector<int> &span,int piv,int last){
 if(span.size()==16){Four x;for(int z:span)if(z){x.set.set(z);if(cls[z]>=0)x.c[cls[z]]++;}for(int j=0;j<3;j++)if(x.c[j]>goal[j])return;four.push_back(x);return;}
 for(int h=last+1;h<8;h++)for(int v=1<<h;v<1<<(h+1);v++)if(!(v&piv)&&cls[v]!=-2){bool ok=true;for(int z:span)if(cls[v^z]==-2){ok=false;break;}if(!ok)continue;int n=span.size();for(int i=0;i<n;i++)span.push_back(span[i]^v);listFour(span,piv|(1<<h),h);span.resize(n);}
}
using Map=array<int,16>;
Map ident(){Map a;for(int i=0;i<16;i++)a[i]=i;return a;}
Map addmap(Map a,const Map&b){for(int i=0;i<16;i++)a[i]^=b[i];return a;}
Map comp(const Map&a,const Map&b){Map c;for(int i=0;i<16;i++)c[i]=a[b[i]];return c;}
Map inv(const Map&a){Map b{};for(int i=0;i<16;i++)b[a[i]]=i;for(int i=0;i<16;i++)assert(a[b[i]]==i);return b;}
Map spanBasis(const bitset<256>& S){Map a{};int n=1;for(int x=1;x<256;x++)if(S[x]&&find(a.begin(),a.begin()+n,x)==a.begin()+n){for(int i=0;i<n;i++)a[n+i]=a[i]^x;n*=2;}assert(n==16);return a;}
struct Equations {
 array<bitset<145>,144> rows{};
 int rank=0;
 bitset<145> reduce(bitset<145> x) const {for(int i=0;i<144;i++)if(x[i]&&rows[i][i])x^=rows[i];return x;}
 bool add(bitset<145> x){for(int i=0;i<144;i++)if(x[i]){if(rows[i][i])x^=rows[i];else{rows[i]=x;rank++;return true;}}return !x[144];}
};
using Row=bitset<145>;using Clause=pair<Row,Row>;
bool dot(Row x,Row y){return (x&y).count()&1;}
int topval[256][3];
int hval(Row y,int x,int p){int z=0;for(int i=0;i<8;i++)if(x>>i&1)for(int j=1;j<4;j++)if(p>>j&1)for(int b=0;b<4;b++)if(y[i*12+(j-1)*4+b])z^=1<<b;return z;}
int kval(Row y,int p,int q){int z=0;for(int j=1;j<4;j++)if(p>>j&1)for(int i=0;i<4;i++)if(q>>i&1)for(int b=0;b<4;b++)if(y[96+(j-1)*16+i*4+b])z^=1<<b;return z;}
void gauge(Equations sys,const vector<Clause>& special,int pt[16][16],const Map&R,const Map&D,const Map&alpha){
 // Ground changes and output shears act by translations on h,K.
 for(int t=0;t<16;t++)for(int r=0;r<16;r++){int x=pt[t][r];topval[x][0]=alpha[t];topval[x][1]=alpha[R[r]];topval[x][2]=alpha[D[t^r]];}
 vector<Row> gs;
 for(int j=1;j<4;j++)for(int a=0;a<3;a++){Row g;for(int i=0;i<8;i++)for(int b=0;b<4;b++)if(topval[1<<i][a]>>b&1)g.set(i*12+(j-1)*4+b);gs.push_back(g);}
 for(int i=0;i<4;i++)for(int b=0;b<4;b++){Row g;auto S=[&](int q){return (q>>i&1)?1<<b:0;};for(int a=0;a<8;a++)for(int j=1;j<4;j++){int f=(fvals[1<<a]>>(4*(j-1)))&15,z=S(f);for(int c=0;c<4;c++)if(z>>c&1)g.set(a*12+(j-1)*4+c);}for(int j=1;j<4;j++)for(int a=0;a<4;a++){int z=S(M[1<<j][1<<a])^M[1<<j][S(1<<a)];for(int c=0;c<4;c++)if(z>>c&1)g.set(96+(j-1)*16+a*4+c);}gs.push_back(g);}
 Equations G;for(Row g:gs){for(int i=0;i<144;i++)if(sys.rows[i][i])assert(!dot(g,sys.rows[i]));for(auto [a,b]:special)assert(!dot(g,a)&&!dot(g,b));assert(G.add(g));}gaugeRank[G.rank]++;
 for(int i=0;i<144;i++)if(G.rows[i][i]){Row e;e.set(i);assert(sys.add(e));}
 vector<int> free;for(int i=0;i<144;i++)if(!sys.rows[i][i])free.push_back(i);quotientDim[free.size()]++;assert(free.size()<20);
 gaugeConfigs++;
 for(int z=0;z<(1<<free.size());z++){
  Row y;for(int i=0;i<free.size();i++)if(z>>i&1)y.set(free[i]);for(int i=143;i>=0;i--)if(sys.rows[i][i]&&dot(sys.rows[i],y)!=sys.rows[i][144])y.flip(i);
  for(int i=0;i<144;i++)if(sys.rows[i][i])assert(dot(sys.rows[i],y)==sys.rows[i][144]);
  bool ok=true;for(auto [a,b]:special)if(!dot(a,y)&&!dot(b,y)){ok=false;break;}if(!ok)continue;gaugeSolutions++;
  int id=gaugeConfigs*256+z;
  for(int ker=1;ker<8;ker++){
   int a=1;while(a==ker)a++;int b=1;while(b==ker||b==a||b==(a^ker))b++;
   auto eval=[&](int i,int x){int v=0;for(int j=0;j<3;j++)if(x>>j&1)v^=topval[i][j];return v;};
   int tx[16];fill(tx,tx+16,-1);for(int i=0;i<256;i++)if(eval(i,ker)==0){int t=eval(i,a);assert(tx[t]<0);tx[t]=i;}for(int t:tx)assert(t>=0);int lambda=eval(tx[1],b);assert(lambda>1);for(int t=0;t<16;t++)assert(eval(tx[t],b)==M[lambda][t]);
   cout<<"KERNEL "<<id<<" "<<ker<<" "<<lambda;for(int j=1;j<4;j++)for(int q=0;q<4;q++)cout<<" "<<kval(y,1<<j,1<<q);for(int t=1;t<16;t<<=1){int x=tx[t];cout<<" "<<fvals[x];for(int p=2;p<16;p<<=1)cout<<" "<<hval(y,x,p);}cout<<"\n";
  }
 }
}
int kv[4096][35];
bool affine(int pt[16][16],const Map& R,const Map&D,const Map&alpha){
 Equations sys;vector<Clause> special;int eqs=0;
 for(int t=0;t<16;t++)for(int r=0;r<16;r++)if(t||r){int u=alpha[t],v=alpha[R[r]],w=alpha[D[t^r]],x=pt[t][r];int e=0;for(int b=1;b<8;b++){int y=0;if(b&1)y^=u;if(b&2)y^=v;if(b&4)y^=w;if(y)e|=1<<y;}
  if(__builtin_popcount((unsigned)e)!=3)continue;
  int f=fvals[x];uint64_t k=kernelPlanes[f];while(k){int pi=__builtin_ctzll(k);k&=k-1;int P=planes[pi],p=__builtin_ctz((unsigned)P),s=__builtin_ctz((unsigned)(P^(1<<p))),w0=kv[f][pi];assert(w0>=0);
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
 affineRank[sys.rank]++;affineGeo++;localAffine++;auto before=gaugeSolutions;gauge(sys,special,pt,R,D,alpha);if(gaugeSolutions>before){specialGeo++;localSpecial++;return true;}return false;
}
void geometry(){
 assert(chosen.size()==7);auto J=four[chosen[0]].set;
 int omega=6;assert((M[omega][omega]^omega^1)==0); // fixed F4 root
 auto I=ident();
 for(int ui=1;ui<=6;ui++)for(int vi=1;vi<=6;vi++)if(ui!=vi){
  auto U=four[chosen[ui]].set,V=four[chosen[vi]].set;auto ub=spanBasis(U);auto vb=spanBasis(V);Map jb{};
  for(int t=1;t<16;t++){for(int r=1;r<16;r++)if(J[ub[t]^vb[r]]){jb[t]=vb[r];break;}assert(jb[t]);}
  int coord[256],pt[16][16];for(int t=0;t<16;t++)for(int r=0;r<16;r++){pt[t][r]=ub[t]^jb[r];coord[pt[t][r]]=t*16+r;}
  vector<Map> T;vector<int> Ts;for(int i=1;i<=6;i++)if(i!=ui&&i!=vi){Map a{};auto S=four[chosen[i]].set;for(int v=1;v<256;v++)if(S[v]){int t=coord[v]>>4,r=coord[v]&15;assert(t&&r);a[t]=r;}T.push_back(a);Ts.push_back(i);}
  for(int ri=0;ri<4;ri++){
   auto R=inv(T[ri]),R2=comp(R,R);if(addmap(addmap(R2,R),I)!=Map{})continue;
   for(int di=0;di<4;di++)if(di!=ri){
    auto D=inv(addmap(I,T[di]));auto RD=addmap(R,D);if(count(RD.begin(),RD.end(),0)!=1)continue;auto A=comp(inv(RD),D),B=comp(inv(RD),addmap(I,D));bool foundA=false,foundB=false;for(int i=0;i<4;i++)if(i!=ri&&i!=di){foundA|=T[i]==A;foundB|=T[i]==B;}if(!foundA||!foundB)continue;linearGeo++;
    bool ok=true;for(int t=1;t<16;t++)if(D[t]==t||D[t]==R[t]||D[t]==R2[t]){ok=false;break;}if(!ok)continue;geo++;
    int t1=2;while(t1==R[1]||t1==R2[1])t1++;assert(t1<16);
    for(int a=1;a<16;a++)if(a!=1&&a!=omega&&a!=(omega^1)){
     Map alpha{};int cols[4]={1,R[1],t1,R[t1]},out[4]={1,omega,a,M[omega][a]};for(int b=0;b<16;b++){int v=0,w=0;for(int j=0;j<4;j++)if(b>>j&1){v^=cols[j];w^=out[j];}alpha[v]=w;}for(int t=0;t<16;t++)assert(alpha[R[t]]==M[omega][alpha[t]]);
     bool pass=true;uint64_t ker[65536]={};int hits[65536]={};
     for(int t=0;t<16&&pass;t++)for(int r=0;r<16;r++)if(t||r){int u=alpha[t],v=alpha[R[r]],w=alpha[D[t^r]],x=pt[t][r];int e=0;for(int b=1;b<8;b++){int y=0;if(b&1)y^=u;if(b&2)y^=v;if(b&4)y^=w;if(y)e|=1<<y;}
       if(__builtin_popcount((unsigned)e)!=3)continue;
       int j=orbit[e];assert(j>=0);if(cls[x]!=j){pass=false;break;}hits[e]++;
     }
     if(!pass)continue;orbitGeo++;localOrbit++;
     for(int t=0;t<16&&pass;t++)for(int r=0;r<16;r++)if(t||r){int u=alpha[t],v=alpha[R[r]],w=alpha[D[t^r]],x=pt[t][r];int e=0;for(int b=1;b<8;b++){int y=0;if(b&1)y^=u;if(b&2)y^=v;if(b&4)y^=w;if(y)e|=1<<y;}if(__builtin_popcount((unsigned)e)!=3)continue;if(orbit[e]!=2){if(ker[e]&kernelPlanes[fvals[x]]){pass=false;break;}ker[e]|=kernelPlanes[fvals[x]];}}
     if(!pass)continue;parityGeo++;localParity++;affine(pt,R,D,alpha);
    }
   }
  }
 }
}
bool feasible(const vector<int>&cand,int n,array<int,3> c){
 if(!n)return true;if((int)cand.size()<n)return false;
 bitset<256> un;for(int i:cand)un|=four[i].set;if(un.count()<(size_t)(15*n))return false;
 for(int k=0;k<=(int)cand.size()-n;k++){int i=cand[k];auto d=c;bool ok=true;for(int j=0;j<3;j++){d[j]+=four[i].c[j];if(d[j]>goal[j])ok=false;}if(!ok)continue;vector<int> next;for(int t=k+1;t<(int)cand.size();t++)if((four[i].set&four[cand[t]].set).none())next.push_back(cand[t]);if(feasible(next,n-1,d))return true;}return false;
}
bool spread(vector<int> cand, int n,array<int,3> c){
 if(n==0){spreadN++;allSpreads++;geometry();return false;}
 if((int)cand.size()<n)return false;
 // A 15n-point disjoint set must fit in the union of remaining candidate points.
 bitset<256> un;for(int i:cand)un|=four[i].set;if(un.count()<(size_t)(15*n))return false;
 for(int k=0;k<=(int)cand.size()-n;k++){int i=cand[k];array<int,3> d=c;bool ok=true;for(int j=0;j<3;j++){d[j]+=four[i].c[j];if(d[j]>goal[j])ok=false;}if(!ok)continue;vector<int> next;for(int t=k+1;t<(int)cand.size();t++){int l=cand[t];if((four[i].set&four[l].set).none())next.push_back(l);}chosen.push_back(i);spread(move(next),n-1,d);chosen.pop_back();}
 return false;
}
void check(){
 total++;
 // Construct L as orthogonal to E in 12-bit normalized coordinates. For each f, test four trace equations.
 int masks[4];for(int i=0;i<4;i++){int z=1<<i,a=av[z],b=bv[z],c=M[iv[8]][z^M[2][a]^M[4][b]];int m=0;for(int j=0;j<12;j++){int t=1<<(j%4);int v=j<4?a:j<8?b:c;if(Tr[M[t][v]])m|=1<<j;}masks[i]=m;}
 vector<int> L={0}; // enumerate by row elimination for kernel
 int pivot[4],r=0;for(int j=0;j<12;j++){int k=r;while(k<4&&!(masks[k]>>j&1))k++;if(k==4)continue;swap(masks[r],masks[k]);for(int i=0;i<4;i++)if(i!=r&&(masks[i]>>j&1))masks[i]^=masks[r];pivot[r]=j;r++;if(r==4)break;}assert(r==4);
 for(int j=0;j<12;j++){bool p=false;for(int i=0;i<4;i++)p|=pivot[i]==j;if(p)continue;int x=1<<j;for(int i=0;i<4;i++)if(masks[i]>>j&1)x|=1<<pivot[i];int n=L.size();for(int i=0;i<n;i++)L.push_back(L[i]^x);}
 assert(L.size()==256);array<int,4> count{};for(int f:L)if(f){assert(F[f]>=0);if(F[f]==0)count[0]++;else if(!(F[f]&(F[f]-1)))count[__builtin_ctz(F[f])+1]++;}hist[count]++;
 for(int j=0;j<3;j++)if(count[j+1]+count[0]<3*orbsize[j])return;passCounts++;
 int def=0;for(int j=0;j<3;j++)def+=max(0,3*orbsize[j]-count[j+1]);if(def>count[0])return;passHall++;
 // A given E has a 2D subspace of top pairs. Every point in the required disjoint union of such lines must be contained in some line entirely in its good set.
 int elig[3]={};for(int j=0;j<3;j++){vector<int> v;for(int f:L)if(f && (F[f]&~(1<<j))==0)v.push_back(f);for(int f:v){bool ok=false;for(int g:v)if(g!=f&&(F[f^g]&~(1<<j))==0&&(orbsize[j]==5||!(kernelPlanes[f]&kernelPlanes[g]))){if(orbsize[j]!=5)assert(!(kernelPlanes[f]&kernelPlanes[f^g])&&!(kernelPlanes[g]&kernelPlanes[f^g]));ok=true;break;}elig[j]+=ok;}if(elig[j]<3*orbsize[j])return;}
 passTriples++;
 for(int i=1;i<256;i++){int m=F[L[i]];cls[i]=m==0?-1:((m&(m-1))?-2:__builtin_ctz(m));}cls[0]=-1;
 for(int j=0;j<3;j++)goal[j]=3*orbsize[j];four.clear();vector<int> sp={0};listFour(sp,0,-1);fourHist[four.size()]++;maxFour=max(maxFour,(uint64_t)four.size());if(four.size()<7)return;
 bitset<256> un;for(auto &x:four)un|=x.set;if(un.count()<105)return;for(int j=0;j<3;j++){int n=0;for(int i=1;i<256;i++)if(un.test(i)&&(cls[i]==j||cls[i]==-1))n++;if(n<goal[j])return;}passFour++;
 vector<int> cand;for(int i=0;i<(int)four.size();i++)cand.push_back(i);
 bitset<256> spc;for(int i=1;i<256;i++)if(cls[i]==2)spc.set(i);int si=-1;for(int i=0;i<four.size();i++)if(four[i].set==spc)si=i;if(count[0]||count[3]!=15||si<0){if(feasible(cand,7,{})){residual++;cout<<"RESIDUAL "<<count[0]<<","<<count[1]<<","<<count[2]<<","<<count[3]<<" A=";for(int i=0;i<4;i++)cout<<av[1<<i]<<",";cout<<" B=";for(int i=0;i<4;i++)cout<<bv[1<<i]<<",";cout<<"\n";}return;}
 vector<int> rem;for(int i=0;i<four.size();i++)if((four[i].set&spc).none())rem.push_back(i);spreadN=0;localOrbit=localParity=localAffine=localSpecial=0;for(int i=0;i<256;i++)fvals[i]=L[i];spreadlist.clear();chosen={si};spread(move(rem),6,four[si].c);if(!spreadN)return;passSpread++;cout<<"COUNT "<<spreadN<<" ORBIT "<<localOrbit<<" PARITY "<<localParity<<" AFFINE "<<localAffine<<" SPECIAL "<<localSpecial<<" A ";for(int i=0;i<4;i++)cout<<av[1<<i]<<",";cout<<" B ";for(int i=0;i<4;i++)cout<<bv[1<<i]<<",";cout<<"\n";
 if(passSpread<=10){cout<<"SURV "<<count[0]<<","<<count[1]<<","<<count[2]<<","<<count[3]<<" four="<<four.size()<<" A=";for(int i=0;i<4;i++)cout<<av[1<<i]<<",";cout<<" B=";for(int i=0;i<4;i++)cout<<bv[1<<i]<<",";cout<<"\n";}
}
void dfs(int d){nodes[d]++;if(d==4){check();return;}int s=1<<d;for(auto [a,b]:good[s]){bool ok=true;for(int i=1;i<s;i++){int z=s^i,aa=a^av[i],bb=b^bv[i],cc=M[iv[8]][z^M[2][aa]^M[4][bb]];if(rank4({z,aa,bb,cc})!=4){ok=false;break;}}if(!ok)continue;for(int i=0;i<s;i++){av[s+i]=a^av[i];bv[s+i]=b^bv[i];}dfs(d+1);}}
int main(){for(int a=0;a<16;a++)for(int b=0;b<16;b++)M[a][b]=mul(a,b);for(int a=1;a<16;a++)for(int b=1;b<16;b++)if(M[a][b]==1)iv[a]=b;for(int a=0;a<16;a++){int b=M[a][a],c=M[b][b],d=M[c][c];Tr[a]=a^b^c^d;assert(Tr[a]<2);}
 fill(orbit,orbit+65536,-1);int orbs=0;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++){int m=plane(a,b);if(orbit[m]>=0)continue;set<int> o;for(int c=1;c<16;c++)o.insert(plane(M[a][c],M[b][c]));assert(orbs<3);orbsize[orbs]=o.size();for(int p:o)orbit[p]=orbs;orbs++;}assert(orbs==3);for(int m=0;m<65536;m++)if(orbit[m]>=0)planes.push_back(m);assert(planes.size()==35);cout<<"orbits ";for(int s:orbsize)cout<<s<<",";cout<<"\n";
 for(int f=0;f<4096;f++){int m=0;auto a=matrixRows(f);for(int w=0;w<16;w++){int ker=0;for(int p=1;p<16;p++)if(ev(a,p)==M[p][w])ker|=1<<p;int n=__builtin_popcount((unsigned)ker);if(n>=7){m=-1;break;}if(n==3){assert(orbit[ker]>=0);m|=1<<orbit[ker];int pi=find(planes.begin(),planes.end(),ker)-planes.begin();kernelPlanes[f]|=1ull<<pi;kv[f][pi]=w;}}F[f]=m;}
 for(int z=1;z<16;z++)for(int a=0;a<16;a++)for(int b=0;b<16;b++){int c=M[iv[8]][z^M[2][a]^M[4][b]];if(rank4({z,a,b,c})==4)good[z].push_back({a,b});}cout<<"good "<<good[1].size()<<"\n";
 dfs(0);cout<<"RESIDUAL COUNT "<<residual<<"\n";cout<<"GAUGE "<<gaugeConfigs<<" SOL "<<gaugeSolutions<<"\n";for(auto [r,n]:gaugeRank)cout<<"GRA "<<r<<":"<<n<<"\n";for(auto [r,n]:quotientDim)cout<<"QDIM "<<r<<":"<<n<<"\n";cout<<"ALLSPREAD "<<allSpreads<<" LINEAR "<<linearGeo<<" GEO "<<geo<<" ORBIT "<<orbitGeo<<" PARITY "<<parityGeo<<" AFFINE "<<affineGeo<<" SPECIAL "<<specialGeo<<"\n";for(auto [r,n]:affineRank)cout<<"RANK "<<r<<":"<<n<<"\n";cout<<"nodes ";for(auto n:nodes)cout<<n<<",";cout<<" total="<<total<<" count="<<passCounts<<" hall="<<passHall<<" triples="<<passTriples<<" four="<<passFour<<" spread="<<passSpread<<" maxFour="<<maxFour<<" hist="<<hist.size()<<"\n";for(auto &[k,n]:fourHist)cout<<"FOUR "<<k<<":"<<n<<"\n";for(auto &[c,n]:hist){if(n>0)cout<<"H "<<c[0]<<","<<c[1]<<","<<c[2]<<","<<c[3]<<":"<<n<<"\n";}
}
