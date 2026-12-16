// Hybrid exact one-outlier search: signed derivative/rank and majority-affine constraints.
// Necessary filters are combined from the pinned rank77 and affine77 implementations.
// F5^4 represented by base-5 integers, F2^4 by bit masks. No floating-point pruning.
#include <array>
#include <vector>
#include <iostream>
#include <fstream>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <string>
#include <map>
#include <set>
#include <chrono>
using namespace std;
using Mask=array<uint64_t,10>;
using Poly=array<uint8_t,625>;
using Triple=array<int,3>;
const int N=625, GN=10000;
int pw[]={1,5,25,125};
uint8_t dig[N][4];uint16_t ad[N][N],negv[N],mulv[5][N],proj[N];
vector<int> lines,incP[156],incH[156];vector<array<int,6>> planes;
uint16_t pmask[806],hmask[156],lmask[156]; // 806 two-spaces in F5^4
int req[4096],weights[4096],goodmax[4096],m[12],ys[12],assigned=0;
vector<vector<int>> classes;vector<int> good;
vector<int> mon[17],dmon[17];int cap[4],dcap[4];
struct Profile {array<int,12> delta;vector<pair<int,int>> gains;};
vector<Profile> profiles;long long derivrej[13]{},lastrej[13]{};
Mask allowed1[16][N],allowed2[16][N],allowed3[16][N],allowed4[16][N];
vector<Mask> domtable[12];Mask initdom[12],linmask[N][5];
uint32_t seen[GN];uint32_t stamp=0;
long long nodes[13]{},tried[13]{},caprej[13]{},polyrej[13]{},linrej[13]{},domrej[13]{};
long long covers=0,knownpass=0,solutions=0,bases=0;bool stop=false;
int active=0,missing=0,basisMask=0,basisG[4],numHigh,mark,pos[12];
int countg(int g){return 2*m[g]+1-(g==mark);}
bool usable(const vector<int>&cl){if(cl.size()==1)return true;for(int z:cl)if(z>>mark&1)return false;return true;}
string pat;
void setbit(Mask&x,int i){x[i>>6]|=1ull<<(i&63);}bool getbit(const Mask&x,int i){return (x[i>>6]>>(i&63))&1;}
void clearbit(Mask&x,int i){x[i>>6]&=~(1ull<<(i&63));}
int pop(const Mask&a){int s=0;for(auto u:a)s+=__builtin_popcountll(u);return s;}
bool intersect(Mask&a,const Mask&b){uint64_t any=0;for(int j=0;j<10;j++){a[j]&=b[j];any|=a[j];}return any;}
Mask allmask(){Mask x{};for(int j=1;j<N;j++)setbit(x,j);return x;}
int addg(int a,int b){return ((a/N)^(b/N))*N+ad[a%N][b%N];}
int scaleg(int a,int r){return ((r&1)?a/N:0)*N+mulv[r%5][a%N];}
int mod(int x){x%=5;return x<0?x+5:x;}
void init(){
 for(int x=0;x<N;x++){int z=x;for(int j=0;j<4;j++){dig[x][j]=z%5;z/=5;}}
 for(int r=0;r<5;r++)for(int x=0;x<N;x++){int z=0;for(int j=0;j<4;j++)z+=((r*dig[x][j])%5)*pw[j];mulv[r][x]=z;}for(int x=0;x<N;x++)negv[x]=mulv[4][x];
 for(int x=0;x<N;x++)for(int y=0;y<N;y++){int z=0;for(int j=0;j<4;j++)z+=((dig[x][j]+dig[y][j])%5)*pw[j];ad[x][y]=z;}
 for(int a=0;a<N;a++)for(int y=1;y<N;y++){int v=0;for(int j=0;j<4;j++)v+=dig[a][j]*dig[y][j];setbit(linmask[a][v%5],y);}
 fill(proj,proj+N,65535);for(int x=1;x<N;x++)if(proj[x]==65535){int k=lines.size();lines.push_back(x);for(int r=1;r<5;r++)proj[mulv[r][x]]=k;}assert(lines.size()==156);
 set<array<int,6>> ss;for(int i=0;i<156;i++)for(int j=i+1;j<156;j++){array<int,6>a; a[0]=i;for(int r=0;r<5;r++)a[r+1]=proj[ad[lines[j]][mulv[r][lines[i]]]];sort(a.begin(),a.end());ss.insert(a);}for(auto a:ss){int k=planes.size();planes.push_back(a);for(int i:a)incP[i].push_back(k);}assert(planes.size()==806);
 for(int i=0;i<156;i++)for(int h=0;h<156;h++){int s=0;for(int j=0;j<4;j++)s+=dig[lines[i]][j]*dig[lines[h]][j];if(s%5==0)incH[i].push_back(h);}for(int i=0;i<156;i++){assert(incP[i].size()==31);assert(incH[i].size()==31);}
 int dw[16]{};for(int w=0;w<16;w++)for(int g=0;g<12;g++)if(__builtin_parity(w&(g+4)))dw[w]|=1<<g;
 for(int s=0;s<4096;s++)if(__builtin_popcount(s)==3){vector<int> cl;for(int w:dw)if(__builtin_popcount(s^w)==3)cl.push_back(s^w);if(s==*min_element(cl.begin(),cl.end())){classes.push_back(cl);if(cl.size()==1)good.push_back(s);}}
 assert(classes.size()==116&&good.size()==28);
 for(int s=0;s<4096;s++)for(int j:good)goodmax[s]=max(goodmax[s],__builtin_popcount(s&j));
}
void loadProfiles(const char*path){
 ifstream in(path);int k;while(in>>k){Profile P;array<int,4096> best;best.fill(100);
  for(int j=0;j<k;j++){array<int,12>d;for(int &v:d)in>>v;if(j==0)P.delta=d;int w[4096]{};
   for(int s=1;s<4096;s++){int i=__builtin_ctz(s);w[s]=w[s^(1<<i)]+d[i];}for(int s=0;s<4096;s++)best[s]=min(best[s],w[s]);}
  for(int s=0;s<4096;s++)if(best[s]>goodmax[s])P.gains.push_back({s,best[s]});profiles.push_back(move(P));
 }
 assert(profiles.size()==322);
}
void setupReq(){for(int s=0;s<4096;s++){weights[s]=0;for(int i=0;i<12;i++)if(s>>i&1)weights[s]+=m[i];req[s]=(weights[s]+goodmax[s]+3)/4;if(weights[s]>=7)req[s]=max(req[s],3);if(weights[s]>=10)req[s]=max(req[s],4);}
 for(auto &P:profiles){bool ok=true;for(int i=0;i<12;i++)if(P.delta[i]<-m[i]||P.delta[i]>m[i]+1-(i==mark))ok=false;if(ok)for(auto [s,w]:P.gains)req[s]=max(req[s],(weights[s]+w+3)/4);}
}
// If the pure pair weight in W is >=4 dim(W)-2, its cubic restriction
// is zero. All majority labels there must have one linear functional =1.
bool affinePlane(int s,int g,int y){
 int a=y,b=0;for(int h=0;h<12;h++)if(s>>h&1){if(proj[ys[h]]!=proj[a]){b=ys[h];break;}}
 if(!b){for(int h=0;h<12;h++)if((s>>h&1)&&ys[h]!=a)return false;return true;}
 int v[5];for(int c=0;c<5;c++)v[c]=ad[mulv[c][a]][mulv[mod(1-c)][b]];
 for(int h=0;h<12;h++)if((s>>h&1)&&find(v,v+5,ys[h])==v+5)return false;return true;
}
bool capacity(int g,int y){int l=proj[y],bit=1<<g,s=lmask[l]|bit;if(req[s]>1)return false;
 if(weights[s]>=2)for(int h=0;h<12;h++)if((lmask[l]>>h&1)&&ys[h]!=y)return false;
 for(int p:incP[l]){s=pmask[p]|bit;if(req[s]>2)return false;if(weights[s]>=6&&!affinePlane(pmask[p],g,y))return false;}
 for(int h:incH[l])if(req[hmask[h]|bit]>3)return false;return true;}
bool proportional(int g,int y){for(int h=0;h<12;h++)if(assigned>>h&1){if(ys[h]==negv[y])return false;if((h+4)/4==(g+4)/4&&proj[ys[h]]==proj[y]&&ys[h]!=y)return false;}return true;}
void put(int g,int y){int l=proj[y],bit=1<<g;assert(!(assigned&bit));assigned|=bit;ys[g]=y;lmask[l]|=bit;for(int p:incP[l])pmask[p]|=bit;for(int h:incH[l])hmask[h]|=bit;}
void unput(int g){int y=ys[g],l=proj[y],bit=1<<g;assigned^=bit;ys[g]=0;lmask[l]^=bit;for(int p:incP[l])pmask[p]^=bit;for(int h:incH[l])hmask[h]^=bit;}
void setupPoly(){for(auto&v:mon)v.clear();for(auto&v:dmon)v.clear();for(int i=0;i<4;i++){cap[i]=4-m[basisG[i]];dcap[i]=cap[i]+(basisG[i]==mark);}for(int x=0;x<N;x++){bool ok=true,dok=true;int d=0;for(int j=0;j<4;j++){if(dig[x][j]>cap[j])ok=false;if(dig[x][j]>dcap[j])dok=false;d+=dig[x][j];}if(ok)mon[d].push_back(x);if(dok)dmon[d].push_back(x);}}
Poly multiply(const Poly&A,int d,int y){Poly B{};for(int x:mon[d])if(A[x])for(int j=0;j<4;j++)if(dig[y][j]&&dig[x][j]<cap[j])B[x+pw[j]]=(B[x+pw[j]]+A[x]*dig[y][j])%5;return B;}
bool nonzero(const Poly&A,int d){for(int x:mon[d])if(A[x])return true;return false;}
// Inhomogeneous singleton identity for all majority labels, including the mark:
// tau(P L_v^3)+b(v)=1. Eliminate b on the normalized four basis labels.
Poly cubeRow(const Poly&A,int d,int g){
 Poly Q=A;for(int i=0;i<3;i++)Q=multiply(Q,d+i,ys[g]);
 for(int j=0;j<4;j++)if(dig[ys[g]][j]&&cap[j]>=3){int z=3*pw[j];for(int x:mon[d])if(A[x]&&dig[x][j]+3<=cap[j])Q[x+z]=mod(Q[x+z]-dig[ys[g]][j]*A[x]);}
 return Q;
}
int cubeRhs(int g){int a=1;for(int j=0;j<4;j++)a-=dig[ys[g]][j];return mod(a);}
// Effective rank of a residual top product (after basis powers extracted).
// Multiplication by a linear form must be injective for any actual pure
// compression, by the one-outlier full-rank theorem.
bool fullRank(const Poly&P,int d){
 int inv[]={0,1,3,2,4};uint8_t E[4][4]{};bool piv[4]{};int rank=0;
 for(int x:mon[d+1]){uint8_t r[4]{};for(int j=0;j<4;j++)if(dig[x][j])r[j]=P[x-pw[j]];
  for(int j=0;j<4;j++)if(r[j]){if(!piv[j]){int k=inv[r[j]];for(int h=j;h<4;h++)E[j][h]=r[h]*k%5;piv[j]=true;if(++rank==4)return true;break;}int a=r[j];for(int h=j;h<4;h++)r[h]=(r[h]+5-a*E[j][h]%5)%5;}}
 return false;
}
// Linear relaxation: the remaining active linear factors are replaced by an arbitrary
// homogeneous polynomial R of the correct degree in the residual truncated ring.
// Every complete character class yields tau(A W_K R)=3 (pair factor 2^13=2).
bool linearOK(const Poly&A,int d,int rem,bool force=false){
 int vars=mon[rem].size();if(!vars)return false;
 int available=0;for(auto&cl:classes){if(!usable(cl))continue;bool yes=true;for(int s:cl)if(s&~assigned){yes=false;break;}if(yes)available++;}
 if(!force&&rem>=3&&available<vars/2)return true;
 // monomial index of the residual top element
 int top=0;for(int i=0;i<4;i++)top+=cap[i]*pw[i];
 assert(d+3+rem==cap[0]+cap[1]+cap[2]+cap[3]);
 uint8_t echelon[65][66]{};bool pivot[65]{};int inverses[]={0,1,3,2,4};
 auto insert=[&](uint8_t *row){
  bool inserted=false;for(int i=0;i<vars;i++)if(row[i]){if(!pivot[i]){int z=inverses[row[i]];for(int j=i;j<=vars;j++)echelon[i][j]=(row[j]*z)%5;pivot[i]=true;inserted=true;break;}int a=row[i];for(int j=i;j<=vars;j++)row[j]=(row[j]+5-a*echelon[i][j]%5)%5;}
  return inserted||!row[vars];
 };
 for(auto&cl:classes){if(!usable(cl))continue;bool yes=true;for(int s:cl)if(s&~assigned){yes=false;break;}if(!yes)continue;
  uint8_t row[66]{};row[vars]=3;
  for(int s:cl){Poly P=A;int k=d;for(int j=0;j<12;j++)if(s>>j&1)P=multiply(P,k++,ys[j]);for(int i=0;i<vars;i++)row[i]=(row[i]+P[top-mon[rem][i]])%5;}
  if(rem==0 && row[0]!=3)return false;
  if(!insert(row))return false;
 }
 for(int g=0;g<12;g++)if((assigned>>g&1)&&!(basisMask>>g&1)){
  Poly Q=cubeRow(A,d,g);uint8_t row[66]{};row[vars]=cubeRhs(g);
  for(int i=0;i<vars;i++)row[i]=Q[top-mon[rem][i]];
  if(rem==0&&row[0]!=row[vars])return false;
  if(!insert(row))return false;
 }
 // For a small residual affine space, reject if every possible product
 // has a nonzero radical. This relaxes factorization, so cannot omit a
 // genuine full-rank pure compression. For larger spaces skip the test.
 if(rem<=2){vector<int> free;for(int i=0;i<vars;i++)if(!pivot[i])free.push_back(i);
  if(free.size()<=1){int count=free.empty()?1:5;bool ok=false;
   for(int a=0;a<count&&!ok;a++){uint8_t r[65]{};if(!free.empty())r[free[0]]=a;
    for(int i=vars-1;i>=0;i--)if(pivot[i]){int v=echelon[i][vars];for(int j=i+1;j<vars;j++)v-=echelon[i][j]*r[j];r[i]=mod(v);}
    Poly P{};for(int i=0;i<vars;i++)if(r[i]){int u=mon[rem][i];for(int x:mon[d])if(A[x]){bool fits=true;for(int j=0;j<4;j++)if(dig[u][j]+dig[x][j]>cap[j])fits=false;if(fits)P[x+u]=(P[x+u]+r[i]*A[x])%5;}}
    if(fullRank(P,d+rem))ok=true;
   }
   if(!ok)return false;
  }
 }
 return true;
}
// A genuine one-outlier candidate has nonzero P'=(P/L_y)L_(z-y).
// If P'=0, z-y is a period of the all-majority pair compression and
// all pair sums project to twice their own singleton, contradicting A17's
// exact rank-three covariance obstruction (A9 rank>=3).
// P' annihilates all signed cubic class sums W_K^- by A77 split transport.
Poly dmul(const Poly&A,int d,int y){Poly B{};for(int x:dmon[d])if(A[x])for(int j=0;j<4;j++)if(dig[y][j]&&dig[x][j]<dcap[j])B[x+pw[j]]=(B[x+pw[j]]+A[x]*dig[y][j])%5;return B;}
struct RankMat {
 uint8_t rows[85][85]{};bool piv[85]{};int rank=0,n;
 RankMat(int n_):n(n_){assert(n<=85);}
 void add(uint8_t*r){int inv[]={0,1,3,2,4};for(int i=0;i<n;i++)if(r[i]){if(!piv[i]){int k=inv[r[i]];for(int j=i;j<n;j++)rows[i][j]=(r[j]*k)%5;piv[i]=true;rank++;return;}int a=r[i];for(int j=i;j<n;j++)r[j]=(r[j]+5-a*rows[i][j]%5)%5;}}
};
bool derivativeOK(int rem){
 if(!(assigned>>mark&1)||rem>2)return true;
 int available=0;for(auto&cl:classes){bool yes=true;for(int s:cl)if(s&~assigned){yes=false;break;}if(yes)available++;}
 int vars=dmon[rem+1].size();if(available<2||!vars)return true;
 Poly A{};A[0]=1;int d=0;
 for(int i=0;i<12;i++)if((assigned>>i&1)&&!(basisMask>>i&1))for(int j=0;j<m[i]-(i==mark);j++)A=dmul(A,d++,ys[i]);
 int deg=d+rem+1,top=0;for(int j=0;j<4;j++)top+=dcap[j]*pw[j];
 assert(deg+3==dcap[0]+dcap[1]+dcap[2]+dcap[3]);
 // Image rank of multiplication by the known product A, on degree rem+1.
 RankMat image(vars);
 for(int x:dmon[deg]){uint8_t row[85]{};for(int i=0;i<vars;i++){int v=dmon[rem+1][i];bool ok=true;for(int j=0;j<4;j++)if(dig[v][j]>dig[x][j])ok=false;if(ok)row[i]=A[x-v];}image.add(row);}
 if(image.rank==0)return false;
 if(available+__builtin_popcount(assigned)-4<image.rank)return true;
 RankMat eq(vars);
 for(auto&cl:classes){bool yes=true;for(int s:cl)if(s&~assigned){yes=false;break;}if(!yes)continue;
  uint8_t row[85]{};for(int s:cl){Poly P=A;int k=d;for(int j=0;j<12;j++)if(s>>j&1)P=dmul(P,k++,ys[j]);int sg=(s>>mark&1)?4:1;for(int i=0;i<vars;i++)row[i]=(row[i]+sg*P[top-dmon[rem+1][i]])%5;}
  eq.add(row);if(eq.rank==image.rank)return false;
 }
 // The entire centered signed-difference polynomial q_d vanishes on the
 // signed binary code. Its cubic D therefore obeys D(v,v,v)+b(v)=0
 // on every singleton label for one linear functional b. Eliminate b
 // with the four normalized basis labels; sign changes do not affect
 // these odd equations. This adds exact homogeneous cube relations.
 for(int g=0;g<12;g++)if((assigned>>g&1)&&!(basisMask>>g&1)){
  Poly Q=A;for(int j=0;j<3;j++)Q=dmul(Q,d+j,ys[g]);
  uint8_t row[85]{};
  for(int i=0;i<vars;i++)row[i]=Q[top-dmon[rem+1][i]];
  for(int j=0;j<4;j++)if(dig[ys[g]][j]&&dcap[j]>=3){int z=3*pw[j];for(int i=0;i<vars;i++){int v=top-dmon[rem+1][i];if(dig[v][j]>=3)row[i]=(row[i]+5-dig[ys[g]][j]*A[v-z]%5)%5;}}
  eq.add(row);if(eq.rank==image.rank)return false;
 }
 return true;
}
// With one ordinary active factor remaining, the known-class equations are
// exact linear equations on its four coordinates. Intersect its label domain
// once rather than re-evaluating the same polynomial equations per label.
Mask lastDomain(Mask D,const Poly&A,int d,int must=0){
 int top=0;for(int i=0;i<4;i++)top+=cap[i]*pw[i];
 for(auto&cl:classes){if(!usable(cl))continue;bool yes=true,hit=!must;for(int s:cl){if(s&~assigned){yes=false;break;}if(s&must)hit=true;}if(!yes||!hit)continue;
  int row[4]{};for(int s:cl){Poly P=A;int k=d;for(int j=0;j<12;j++)if(s>>j&1)P=multiply(P,k++,ys[j]);for(int i=0;i<4;i++)row[i]=(row[i]+P[top-pw[i]])%5;}
  int a=0;for(int j=0;j<4;j++)a+=row[j]*pw[j];if(!intersect(D,linmask[a][3]))break;
 }
 for(int g=0;g<12;g++)if((assigned>>g&1)&&!(basisMask>>g&1)&&(!must||(must>>g&1))){
  Poly Q=cubeRow(A,d,g);int a=0;for(int j=0;j<4;j++)a+=Q[top-pw[j]]*pw[j];if(!intersect(D,linmask[a][cubeRhs(g)]))break;
 }
 return D;
}
void setupDom(){
 bool forbid[GN]{};vector<int> B{0};for(int i=0;i<4;i++){int g=basisG[i],v=(g+4)*N+pw[i],n=countg(g);vector<int>C;for(int b:B)for(int r=0;r<=n;r++){int z=0;for(int k=0;k<r;k++)z=addg(z,v);C.push_back(addg(b,z));}B.swap(C);}
 for(int b:B){int z=(b/N)*N+negv[b%N];assert(!forbid[z]);forbid[z]=true;}
 // allowed_r[b,z] consists of y such that z+r*y (in binary slice b) is not in -B.
 Mask all=allmask();
 for(int b=0;b<16;b++)for(int z=0;z<N;z++)allowed1[b][z]=allowed2[b][z]=allowed3[b][z]=allowed4[b][z]=all;
 for(int b=0;b<16;b++)for(int f=0;f<N;f++)if(forbid[b*N+f])for(int z=0;z<N;z++){
  int x=ad[f][negv[z]];clearbit(allowed1[b][z],x);clearbit(allowed2[b][z],mulv[3][x]);clearbit(allowed3[b][z],mulv[2][x]);clearbit(allowed4[b][z],mulv[4][x]);
 }

 for(int g=0;g<12;g++)if(!(basisMask>>g&1)){domtable[g].resize(GN);for(int s=0;s<GN;s++){int b=s/N,z=s%N;auto a=allowed1[b^(g+4)][z];int n=countg(g);assert(n<=4);for(int k=0;k<10;k++){if(n>=2)a[k]&=allowed2[b][z][k];if(n>=3)a[k]&=allowed3[b^(g+4)][z][k];if(n>=4)a[k]&=allowed4[b][z][k];}domtable[g][s]=a;}}
 for(int g=0;g<12;g++){initdom[g]=allmask();if(basisMask>>g&1)continue;for(int y=1;y<N;y++)if(m[g]>0){for(int j=numHigh;j<4;j++)if(pos[g]<pos[basisG[j]]&&dig[y][j]){clearbit(initdom[g],y);break;}}intersect(initdom[g],domtable[g][0]);}
}
vector<int> extend(const vector<int>&S,int g,int y,vector<int>&newS){
 int v=(g+4)*N+y,n=countg(g);
 vector<int> out=S;newS.clear();++stamp;if(stamp==0){fill(seen,seen+GN,0);++stamp;}for(int s:S)seen[s]=stamp;
 for(int r=1;r<=n;r++){int z=scaleg(v,r);for(int s:S){int t=addg(s,z);if(seen[t]!=stamp){seen[t]=stamp;newS.push_back(t);out.push_back(t);}}}
 return out;
}
// Intersect all remaining label domains as soon as a new sum is reached.
// This is identical to intersecting the complete new-sum set, but can stop
// at the first empty domain without constructing the rest of the set.
bool extendUpdate(const vector<int>&S,int g,int y,const vector<int>&order,array<Mask,12>&D,vector<int>&out){
 int v=(g+4)*N+y,n=countg(g);vector<int> ns;
 ++stamp;if(stamp==0){fill(seen,seen+GN,0);++stamp;}for(int s:S)seen[s]=stamp;
 for(int r=1;r<=n;r++){int z=scaleg(v,r);for(int s:S){int t=addg(s,z);if(seen[t]==stamp)continue;seen[t]=stamp;
   for(int h:order)if(!intersect(D[h],domtable[h][t]))return false;ns.push_back(t);}}
 out.reserve(S.size()+ns.size());out.insert(out.end(),S.begin(),S.end());out.insert(out.end(),ns.begin(),ns.end());return true;
}
// All known parent cubic rows on a residual quadratic, represented as
// symmetric 4x4 bilinear matrices for the two remaining ordinary factors.
vector<array<int,17>> bilinearRows(const Poly&A,int d){
 vector<array<int,17>> rows;int top=0;for(int j=0;j<4;j++)top+=cap[j]*pw[j];
 for(auto&cl:classes){if(!usable(cl))continue;bool yes=true;for(int s:cl)if(s&~assigned){yes=false;break;}if(!yes)continue;
  array<int,17>M{};M[16]=3;for(int s:cl){Poly P=A;int k=d;for(int j=0;j<12;j++)if(s>>j&1)P=multiply(P,k++,ys[j]);for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j||cap[i]>=2)M[4*i+j]=(M[4*i+j]+P[top-pw[i]-pw[j]])%5;}
  rows.push_back(M);
 }
 for(int g=0;g<12;g++)if((assigned>>g&1)&&!(basisMask>>g&1)){
  Poly Q=cubeRow(A,d,g);array<int,17>M{};M[16]=cubeRhs(g);
  for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j||cap[i]>=2)M[4*i+j]=Q[top-pw[i]-pw[j]];
  rows.push_back(M);
 }return rows;
}
bool bilinearDomain(Mask&D,int y,const vector<array<int,17>>&rows){
 for(auto&M:rows){int a=0;for(int j=0;j<4;j++){int v=0;for(int i=0;i<4;i++)v+=dig[y][i]*M[4*i+j];a+=(v%5)*pw[j];}if(!intersect(D,linmask[a][M[16]]))return false;}return true;
}
// At the final missing singleton, total odd sum determines its label; the previous
// sequence is zero-sum-free, so the resulting zero-sum sequence is minimal.
void finishMissing(const vector<int>&S,const array<Mask,12>&D,const Poly&P,int d,int todo){
 if(stop)return;
 if(!derivativeOK(0))return;
 if(!todo){int sum=0;for(int i=0;i<12;i++)sum=ad[sum][mulv[countg(i)%5][ys[i]]];int z=negv[sum];
  if(!z||proj[z]==proj[ys[mark]])return;
  if(!proportional(mark,z))return;
  solutions++;cout<<"SOLUTION "<<pat<<" mark "<<mark+4<<" outlier "<<z;for(int v:ys)cout<<" "<<v;cout<<"\n";cout.flush();stop=true;return;
 }
 int g=-1,best=626;for(int i=0;i<12;i++)if(todo>>i&1){int n=pop(D[i]);if(n<best){best=n;g=i;}}if(g<0||!best)return;
 int rest=todo^(1<<g);vector<int> order;for(int h=0;h<12;h++)if(rest>>h&1)order.push_back(h);sort(order.begin(),order.end(),[&](int a,int b){return pop(D[a])<pop(D[b]);});
 for(int k=0;k<10;k++)for(uint64_t a=D[g][k];a;a&=a-1){int y=64*k+__builtin_ctzll(a);if(!capacity(g,y)||!proportional(g,y))continue;put(g,y);if(!linearOK(P,d,0,true)){unput(g);continue;}
  auto D2=D;vector<int>S2;if(extendUpdate(S,g,y,order,D2,S2))finishMissing(S2,D2,P,d,rest);unput(g);if(stop)return;
 }
}
void dfs(const vector<int>&S,const array<Mask,12>&D,const Poly&P,int d,int todo,int depth){
 nodes[depth]++;if(stop)return;if(!derivativeOK(weights[todo])){derivrej[depth]++;return;}
 if(!todo){covers++;if(!linearOK(P,d,0,true))return;knownpass++;finishMissing(S,D,P,d,missing);return;}
 int g=-1,best=626;for(int i=0;i<12;i++)if(todo>>i&1){int n=pop(D[i]);if(n<best){best=n;g=i;}}if(g<0||!best)return;int rest=todo^(1<<g);Mask dom=D[g];if(weights[todo]==1){dom=lastDomain(dom,P,d);lastrej[depth]+=best-pop(dom);if(!pop(dom))return;}
 // Process all remaining active and missing types in increasing domain size.
 vector<int> order;for(int h=0;h<12;h++)if((rest|missing)>>h&1)order.push_back(h);sort(order.begin(),order.end(),[&](int a,int b){return pop(D[a])<pop(D[b]);});
 bool two=weights[todo]==2&&__builtin_popcount(todo)==2;int other=two?__builtin_ctz(rest):-1;
 auto bil=two?bilinearRows(P,d):vector<array<int,17>>{};
 for(int k=0;k<10;k++)for(uint64_t a=dom[k];a;a&=a-1){int y=64*k+__builtin_ctzll(a);tried[depth]++;if(!capacity(g,y)||!proportional(g,y)){caprej[depth]++;continue;}auto D2=D;
  if(two&&!bilinearDomain(D2[other],y,bil)){linrej[depth]++;continue;}
  auto P2=P;int d2=d;for(int e=0;e<m[g];e++)P2=multiply(P2,d2++,y);if(!nonzero(P2,d2)){polyrej[depth]++;continue;}put(g,y);
  // At residual degree one, known rows on the remaining actual label are
  // exact domain constraints, stronger than unconstrained linear relaxation.
  if(two){D2[other]=lastDomain(D2[other],P2,d2,1<<g);if(!pop(D2[other])){linrej[depth]++;unput(g);continue;}}
  vector<int>S2;if(!extendUpdate(S,g,y,order,D2,S2)){domrej[depth]++;unput(g);continue;}
  if(!two&&!linearOK(P2,d2,weights[rest])){linrej[depth]++;unput(g);continue;}
  dfs(S2,D2,P2,d2,rest,depth+1);unput(g);if(stop)return;
 }
}
void runBasis(){
 basisMask=0;assigned=0;fill(ys,ys+12,0);fill(lmask,lmask+156,0);fill(pmask,pmask+806,0);fill(hmask,hmask+156,0);
 for(int i=0;i<4;i++){if(!capacity(basisG[i],pw[i]))return;put(basisG[i],pw[i]);basisMask|=1<<basisG[i];}
 setupPoly();Poly P{};P[0]=1;int todo=active^basisMask;if(!linearOK(P,0,weights[todo]))return;
 setupDom();array<Mask,12>D;for(int i=0;i<12;i++)D[i]=initdom[i];vector<int>S{0};long long oldcovers=covers,oldpass=knownpass;bases++;
 cerr<<"START "<<pat<<" basis";for(int g:basisG)cerr<<" "<<g+4;cerr<<" bases "<<bases<<"\n";
 dfs(S,D,P,0,todo,0);
 cerr<<"DONE "<<pat<<" basis";for(int g:basisG)cerr<<" "<<g+4;cerr<<" covers "<<covers-oldcovers<<" pass "<<knownpass-oldpass<<" nodes ";for(int i=0;i<=12;i++)cerr<<nodes[i]<<",";cerr<<" tried ";for(int i=0;i<=12;i++)cerr<<tried[i]<<",";cerr<<" cap ";for(int i=0;i<=12;i++)cerr<<caprej[i]<<",";cerr<<" lin ";for(int i=0;i<=12;i++)cerr<<linrej[i]<<",";cerr<<" dom ";for(int i=0;i<=12;i++)cerr<<domrej[i]<<",";cerr<<"\n";
}
void chooseBasis(const vector<int>&lo,int j,int last,int highMask){
 if(stop)return;if(j==4){runBasis();return;}
 for(int g:lo)if(pos[g]>last){int before=highMask;for(int i:lo)if(pos[i]<pos[g])before|=1<<i;if(req[before]>j)continue;basisG[j]=g;chooseBasis(lo,j+1,pos[g],highMask);}
}
void runPattern(const string&input,int kmark){
 // A linear high-row permutation and compatible low translations send the mark to 4.
 int r=kmark>>2,b=kmark&3;int A[4]={0,1,2,3},shift[4]{};swap(A[r],A[1]);shift[r]=b;shift[r==1?2:1]=b;
 string s(12,'0');for(int g=4;g<16;g++)s[((A[g>>2]<<2)|((g&3)^shift[g>>2]))-4]=input[g-4];
 mark=0;
 pat=s;active=missing=0;vector<int>hi,lo;int highMask=0;for(int g=0;g<12;g++){m[g]=s[g]-'0';if(m[g])active|=1<<g;else missing|=1<<g;if(countg(g)>=5){hi.push_back(g);highMask|=1<<g;}else if(m[g]>0)lo.push_back(g);}numHigh=hi.size();assert(numHigh<=3&&m[mark]>=1&&m[mark]<=3);if(m[mark]==2){lo.erase(find(lo.begin(),lo.end(),mark));lo.insert(lo.begin(),mark);}for(int i=0;i<(int)lo.size();i++)pos[lo[i]]=i;setupReq();for(int i=0;i<numHigh;i++)basisG[i]=hi[i];chooseBasis(lo,numHigh,-1,highMask);
}
int main(int argc,char**argv){init();assert(argc>=3);loadProfiles(argv[2]);ifstream in(argv[1]);string s;int kmark;while(in>>s>>kmark){cerr<<"PATTERN "<<s<<" mark "<<kmark<<"\n";runPattern(s,kmark);if(stop)break;}cerr<<"TOTAL bases "<<bases<<" covers "<<covers<<" pass "<<knownpass<<" solutions "<<solutions<<" derivative rejects ";for(auto x:derivrej)cerr<<x<<",";cerr<<" last domain rejects ";for(auto x:lastrej)cerr<<x<<",";cerr<<"\n";}
