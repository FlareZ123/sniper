// Exact constant-fiber search, two high labels; group subset-sum domains + socle capacity.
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
vector<int> mon[17];int cap[4];
Mask allowed1[16][N],allowed2[16][N],allowed3[16][N];
vector<Mask> domtable[12];Mask initdom[12];
uint32_t seen[GN];uint32_t stamp=0;
long long nodes[13]{},tried[13]{},caprej[13]{},polyrej[13]{},linrej[13]{},domrej[13]{};
long long covers=0,knownpass=0,solutions=0,bases=0;bool stop=false;
int active=0,missing=0,basisMask=0,basisG[4];
string pat;
void setbit(Mask&x,int i){x[i>>6]|=1ull<<(i&63);}bool getbit(const Mask&x,int i){return (x[i>>6]>>(i&63))&1;}
void clearbit(Mask&x,int i){x[i>>6]&=~(1ull<<(i&63));}
int pop(const Mask&a){int s=0;for(auto u:a)s+=__builtin_popcountll(u);return s;}
bool intersect(Mask&a,const Mask&b){uint64_t any=0;for(int j=0;j<10;j++){a[j]&=b[j];any|=a[j];}return any;}
Mask allmask(){Mask x{};for(int j=1;j<N;j++)setbit(x,j);return x;}
int addg(int a,int b){return ((a/N)^(b/N))*N+ad[a%N][b%N];}
int scaleg(int a,int r){return ((r&1)?a/N:0)*N+mulv[r][a%N];}
int mod(int x){x%=5;return x<0?x+5:x;}
void init(){
 for(int x=0;x<N;x++){int z=x;for(int j=0;j<4;j++){dig[x][j]=z%5;z/=5;}}
 for(int r=0;r<5;r++)for(int x=0;x<N;x++){int z=0;for(int j=0;j<4;j++)z+=((r*dig[x][j])%5)*pw[j];mulv[r][x]=z;}for(int x=0;x<N;x++)negv[x]=mulv[4][x];
 for(int x=0;x<N;x++)for(int y=0;y<N;y++){int z=0;for(int j=0;j<4;j++)z+=((dig[x][j]+dig[y][j])%5)*pw[j];ad[x][y]=z;}
 fill(proj,proj+N,65535);for(int x=1;x<N;x++)if(proj[x]==65535){int k=lines.size();lines.push_back(x);for(int r=1;r<5;r++)proj[mulv[r][x]]=k;}assert(lines.size()==156);
 set<array<int,6>> ss;for(int i=0;i<156;i++)for(int j=i+1;j<156;j++){array<int,6>a; a[0]=i;for(int r=0;r<5;r++)a[r+1]=proj[ad[lines[j]][mulv[r][lines[i]]]];sort(a.begin(),a.end());ss.insert(a);}for(auto a:ss){int k=planes.size();planes.push_back(a);for(int i:a)incP[i].push_back(k);}assert(planes.size()==806);
 for(int i=0;i<156;i++)for(int h=0;h<156;h++){int s=0;for(int j=0;j<4;j++)s+=dig[lines[i]][j]*dig[lines[h]][j];if(s%5==0)incH[i].push_back(h);}for(int i=0;i<156;i++){assert(incP[i].size()==31);assert(incH[i].size()==31);}
 int dw[16]{};for(int w=0;w<16;w++)for(int g=0;g<12;g++)if(__builtin_parity(w&(g+4)))dw[w]|=1<<g;
 for(int s=0;s<4096;s++)if(__builtin_popcount(s)==3){vector<int> cl;for(int w:dw)if(__builtin_popcount(s^w)==3)cl.push_back(s^w);if(s==*min_element(cl.begin(),cl.end())){classes.push_back(cl);if(cl.size()==1)good.push_back(s);}}
 assert(classes.size()==116&&good.size()==28);
 for(int s=0;s<4096;s++)for(int j:good)goodmax[s]=max(goodmax[s],__builtin_popcount(s&j));
}
void setupReq(){for(int s=0;s<4096;s++){weights[s]=0;for(int i=0;i<12;i++)if(s>>i&1)weights[s]+=m[i];req[s]=(weights[s]+goodmax[s]+3)/4;}}
bool capacity(int g,int y){int l=proj[y],bit=1<<g;if(req[lmask[l]|bit]>1)return false;for(int p:incP[l])if(req[pmask[p]|bit]>2)return false;for(int h:incH[l])if(req[hmask[h]|bit]>3)return false;return true;}
bool proportional(int g,int y){for(int h=0;h<12;h++)if(assigned>>h&1){if(ys[h]==negv[y])return false;if((h+4)/4==(g+4)/4&&proj[ys[h]]==proj[y]&&ys[h]!=y)return false;}return true;}
void put(int g,int y){int l=proj[y],bit=1<<g;assert(!(assigned&bit));assigned|=bit;ys[g]=y;lmask[l]|=bit;for(int p:incP[l])pmask[p]|=bit;for(int h:incH[l])hmask[h]|=bit;}
void unput(int g){int y=ys[g],l=proj[y],bit=1<<g;assigned^=bit;ys[g]=0;lmask[l]^=bit;for(int p:incP[l])pmask[p]^=bit;for(int h:incH[l])hmask[h]^=bit;}
void setupPoly(){for(auto&v:mon)v.clear();for(int i=0;i<4;i++)cap[i]=4-m[basisG[i]];for(int x=0;x<N;x++){bool ok=true;int d=0;for(int j=0;j<4;j++){if(dig[x][j]>cap[j])ok=false;d+=dig[x][j];}if(ok)mon[d].push_back(x);}}
Poly multiply(const Poly&A,int d,int y){Poly B{};for(int x:mon[d])if(A[x])for(int j=0;j<4;j++)if(dig[y][j]&&dig[x][j]<cap[j])B[x+pw[j]]=(B[x+pw[j]]+A[x]*dig[y][j])%5;return B;}
bool nonzero(const Poly&A,int d){for(int x:mon[d])if(A[x])return true;return false;}
// Linear relaxation: the remaining active linear factors are replaced by an arbitrary
// homogeneous polynomial R of the correct degree in the residual truncated ring.
// Every complete character class yields tau(A W_K R)=3 (pair factor 2^13=2).
bool linearOK(const Poly&A,int d,int rem,bool force=false){
 int vars=mon[rem].size();if(!vars)return false;
 int available=0;for(auto&cl:classes){bool yes=true;for(int s:cl)if(s&~assigned){yes=false;break;}if(yes)available++;}
 if(!force&&rem>=3&&available<vars/2)return true;
 // monomial index of the residual top element
 int top=0;for(int i=0;i<4;i++)top+=cap[i]*pw[i];
 assert(d+3+rem==cap[0]+cap[1]+cap[2]+cap[3]);
 uint8_t echelon[65][66]{};bool pivot[65]{};int inverses[]={0,1,3,2,4};
 for(auto&cl:classes){bool yes=true;for(int s:cl)if(s&~assigned){yes=false;break;}if(!yes)continue;
  uint8_t row[66]{};row[vars]=3;
  for(int s:cl){Poly P=A;int k=d;for(int j=0;j<12;j++)if(s>>j&1)P=multiply(P,k++,ys[j]);for(int i=0;i<vars;i++)row[i]=(row[i]+P[top-mon[rem][i]])%5;}
  bool inserted=false;for(int i=0;i<vars;i++)if(row[i]){if(!pivot[i]){int z=inverses[row[i]];for(int j=i;j<=vars;j++)echelon[i][j]=(row[j]*z)%5;pivot[i]=true;inserted=true;break;}int a=row[i];for(int j=i;j<=vars;j++)row[j]=(row[j]+5-a*echelon[i][j]%5)%5;}
  if(!inserted&&row[vars])return false;
 }
 return true;
}
void setupDom(){
 bool forbid[GN]{};vector<int> B{0};for(int i=0;i<4;i++){int g=basisG[i],v=(g+4)*N+pw[i],n=2*m[g]+1;vector<int>C;for(int b:B)for(int r=0;r<=n;r++){int z=0;for(int k=0;k<r;k++)z=addg(z,v);C.push_back(addg(b,z));}B.swap(C);}
 for(int b:B){int z=(b/N)*N+negv[b%N];assert(!forbid[z]);forbid[z]=true;}
 // allowed_r[b,z] consists of y such that z+r*y (in binary slice b) is not in -B.
 for(int b=0;b<16;b++)for(int z=0;z<N;z++){Mask a{},c{},d{};for(int y=1;y<N;y++){if(!forbid[b*N+ad[z][y]])setbit(a,y);if(!forbid[b*N+ad[z][mulv[2][y]]])setbit(c,y);if(!forbid[b*N+ad[z][mulv[3][y]]])setbit(d,y);}allowed1[b][z]=a;allowed2[b][z]=c;allowed3[b][z]=d;}
 for(int g=0;g<12;g++)if(!(basisMask>>g&1)){domtable[g].resize(GN);for(int s=0;s<GN;s++){int b=s/N,z=s%N;auto a=allowed1[b^(g+4)][z];if(m[g]==1){for(int k=0;k<10;k++)a[k]&=allowed2[b][z][k]&allowed3[b^(g+4)][z][k];}domtable[g][s]=a;}}
 for(int g=0;g<12;g++){initdom[g]=allmask();if(basisMask>>g&1)continue;for(int y=1;y<N;y++)if((m[g]>0&&g<basisG[2]&&(dig[y][2]||dig[y][3]))||(m[g]>0&&g<basisG[3]&&dig[y][3]))clearbit(initdom[g],y);intersect(initdom[g],domtable[g][0]);}
}
vector<int> extend(const vector<int>&S,int g,int y,vector<int>&newS){
 int v=(g+4)*N+y,n=2*m[g]+1;
 vector<int> out=S;newS.clear();++stamp;if(stamp==0){fill(seen,seen+GN,0);++stamp;}for(int s:S)seen[s]=stamp;
 for(int r=1;r<=n;r++){int z=scaleg(v,r);for(int s:S){int t=addg(s,z);if(seen[t]!=stamp){seen[t]=stamp;newS.push_back(t);out.push_back(t);}}}
 return out;
}
// At the final missing singleton, total odd sum determines its label; the previous
// sequence is zero-sum-free, so the resulting zero-sum sequence is minimal.
void finishMissing(const vector<int>&S,const array<Mask,12>&D,const Poly&P,int d,int todo){
 if(stop)return;
 if(__builtin_popcount(todo)==1){int g=__builtin_ctz(todo),s=0;for(int i=0;i<12;i++)if(assigned>>i&1)s=ad[s][mulv[(2*m[i]+1)%5][ys[i]]];int y=negv[s];if(!y||!capacity(g,y)||!proportional(g,y))return;put(g,y);if(linearOK(P,d,0,true)){solutions++;cout<<"SOLUTION "<<pat;for(int z:ys)cout<<" "<<z;cout<<"\n";cout.flush();stop=true;}unput(g);return;}
 int g=-1,best=626;for(int i=0;i<12;i++)if(todo>>i&1){int n=pop(D[i]);if(n<best){best=n;g=i;}}if(g<0||!best)return;
 int rest=todo^(1<<g);for(int k=0;k<10;k++)for(uint64_t a=D[g][k];a;a&=a-1){int y=64*k+__builtin_ctzll(a);if(!capacity(g,y)||!proportional(g,y))continue;put(g,y);if(!linearOK(P,d,0,true)){unput(g);continue;}
  vector<int> ns;auto S2=extend(S,g,y,ns);auto D2=D;bool ok=true;
  // The final singleton need not avoid a zero sum (its addition gives total zero).
  if(__builtin_popcount(rest)>1)for(int h=0;h<12;h++)if(rest>>h&1){for(int s:ns)if(!intersect(D2[h],domtable[h][s])){ok=false;break;}if(!ok)break;}
  if(ok)finishMissing(S2,D2,P,d,rest);unput(g);if(stop)return;
 }
}
void dfs(const vector<int>&S,const array<Mask,12>&D,const Poly&P,int d,int todo,int depth){
 nodes[depth]++;if(stop)return;
 if(!todo){covers++;if(!linearOK(P,d,0,true))return;knownpass++;finishMissing(S,D,P,d,missing);return;}
 int g=-1,best=626;for(int i=0;i<12;i++)if(todo>>i&1){int n=pop(D[i]);if(n<best){best=n;g=i;}}if(g<0||!best)return;int rest=todo^(1<<g);
 // Reuse domains; process smallest domain first to reject quickly.
 vector<int> order;for(int h=0;h<12;h++)if(rest>>h&1)order.push_back(h);sort(order.begin(),order.end(),[&](int a,int b){return pop(D[a])<pop(D[b]);});
 for(int k=0;k<10;k++)for(uint64_t a=D[g][k];a;a&=a-1){int y=64*k+__builtin_ctzll(a);tried[depth]++;if(!capacity(g,y)||!proportional(g,y)){caprej[depth]++;continue;}auto P2=multiply(P,d,y);if(!nonzero(P2,d+1)){polyrej[depth]++;continue;}put(g,y);
  if(!linearOK(P2,d+1,__builtin_popcount(rest))){linrej[depth]++;unput(g);continue;}
  vector<int> ns;auto S2=extend(S,g,y,ns);auto D2=D;bool ok=true;
  for(int h:order){for(int s:ns)if(!intersect(D2[h],domtable[h][s])){ok=false;break;}if(!ok)break;}
  if(!ok){domrej[depth]++;unput(g);continue;}
  // Missing-singleton domains must be updated too, except when only one remains:
  // that singleton is forced by total and need not be zero-sum-free when added.
  if(__builtin_popcount(missing)>1){int viable=0;for(int h=0;h<12;h++)if(missing>>h&1){for(int s:ns)if(!intersect(D2[h],domtable[h][s]))break;if(pop(D2[h]))viable++;}if(viable<__builtin_popcount(missing)-1){domrej[depth]++;unput(g);continue;}}
  dfs(S2,D2,P2,d+1,rest,depth+1);unput(g);if(stop)return;
 }
}
void runPattern(const string&s){
 pat=s;active=missing=0;vector<int>hi,lo;for(int g=0;g<12;g++){m[g]=s[g]-'0';if(m[g])active|=1<<g;else missing|=1<<g;if(m[g]>=2)hi.push_back(g);else if(m[g]==1)lo.push_back(g);}assert(hi.size()==2);setupReq();
 // Enumerate the earliest third and fourth independent active labels, then normalize
 // the four basis vectors to e1,e2,e3,e4.  All earlier dependent labels are retained.
 for(int g:lo)for(int h:lo)if(g!=h){
  if(h<g)continue; // h independent of span(e1,e2,e3), hence also outside first two: must be later.
  // All earlier low labels must lie in the two-plane; reject impossible count capacity.
  int before=(1<<hi[0])|(1<<hi[1]);for(int i:lo)if(i<g)before|=1<<i;if(req[before]>2)continue;
  int before4=before|(1<<g);for(int i:lo)if(i<h)before4|=1<<i;if(req[before4]>3)continue;
  basisG[0]=hi[0];basisG[1]=hi[1];basisG[2]=g;basisG[3]=h;basisMask=0;assigned=0;fill(ys,ys+12,0);fill(lmask,lmask+156,0);fill(pmask,pmask+806,0);fill(hmask,hmask+156,0);bool ok=true;
  for(int i=0;i<4;i++){if(!capacity(basisG[i],pw[i])){ok=false;break;}put(basisG[i],pw[i]);basisMask|=1<<basisG[i];}if(!ok)continue;
  setupPoly();Poly P{};P[0]=1;int todo=active^basisMask;if(!linearOK(P,0,__builtin_popcount(todo)))continue;
  setupDom();array<Mask,12>D;for(int i=0;i<12;i++)D[i]=initdom[i];vector<int>S{0};long long oldcovers=covers,oldpass=knownpass;bases++;
  cerr<<"START "<<pat<<" "<<g+4<<","<<h+4<<" bases "<<bases<<"\n";
  dfs(S,D,P,0,todo,0);
  cerr<<"DONE "<<pat<<" "<<g+4<<","<<h+4<<" covers "<<covers-oldcovers<<" pass "<<knownpass-oldpass<<" nodes ";for(int i=0;i<=12;i++)cerr<<nodes[i]<<",";cerr<<" tried ";for(int i=0;i<=12;i++)cerr<<tried[i]<<",";cerr<<" cap ";for(int i=0;i<=12;i++)cerr<<caprej[i]<<",";cerr<<" lin ";for(int i=0;i<=12;i++)cerr<<linrej[i]<<",";cerr<<" dom ";for(int i=0;i<=12;i++)cerr<<domrej[i]<<",";cerr<<"\n";
  if(stop)return;
 }
}
int main(int argc,char**argv){init();ifstream in(argv[1]);string s;while(in>>s){runPattern(s);if(stop)break;}cerr<<"TOTAL bases "<<bases<<" covers "<<covers<<" pass "<<knownpass<<" solutions "<<solutions<<"\n";}
