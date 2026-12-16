// Exact certificate: no binary rank-nine symmetric spread contains a
// nonisotropic additive sharp-star low core. C++17; no dependencies.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <unordered_set>
using namespace std; using U=uint64_t; using M=uint16_t;
constexpr M I=0x8421;
uint8_t mv[65536][16],rankm[65536],kern[65536],dmask[65536];
M inv[65536],trans[65536],sym[1024];vector<M> GL,ALT;
inline M prod(M a,M b){const auto*t=mv[a];return t[b&15]|(t[(b>>4)&15]<<4)|(t[(b>>8)&15]<<8)|(t[b>>12]<<12);}
int symencode(M a){int r=0,k=0;for(int i=0;i<4;i++)for(int j=i;j<4;j++)r|=((a>>(4*i+j))&1)<<k++;return r;}
void init(){for(int a=0;a<65536;a++){
 uint32_t seen=0;int t=0,d=0,k=0;for(int x=0;x<16;x++){int y=0;for(int i=0;i<4;i++)if(x>>i&1)y^=(a>>(4*i))&15;mv[a][x]=y;seen|=1u<<y;if(x&&!y)k=x;}
 rankm[a]=__builtin_ctz(__builtin_popcount(seen));kern[a]=k;for(int i=0;i<4;i++){d|=((a>>(5*i))&1)<<i;for(int j=0;j<4;j++)t|=((a>>(4*i+j))&1)<<(4*j+i);}
 trans[a]=t;dmask[a]=d;if(t==a){sym[symencode(a)]=a;if(d==0)ALT.push_back(a);}if(rankm[a]==4){GL.push_back(a);int b=0;for(int x=0;x<16;x++)if(__builtin_popcount(mv[a][x])==1)b|=x<<(4*__builtin_ctz(mv[a][x]));inv[a]=b;assert(prod(a,b)==I);}}
 assert(GL.size()==20160&&ALT.size()==64);
}
using Bas=array<int,5>;
U pack(Bas b){U s=0;for(int i=0;i<5;i++)s|=U(b[i])<<(10*i);return s;}
Bas reduce(Bas b){int B[10]={0};for(int v:b){for(int p=9;p>=0;p--)if(v>>p&1){if(B[p])v^=B[p];else{B[p]=v;break;}}}for(int p=0;p<10;p++)if(B[p])for(int j=p+1;j<10;j++)if(B[j]>>p&1)B[j]^=B[p];int i=0;for(int x:B)if(x)b[i++]=x;assert(i==5);return b;}
vector<Bas> codes;int cb[5],vals[32]={0};
// Unique reduced-echelon basis, increasing highest pivot; reject any
// new nonzero vector of rank <=2 immediately.
void dfs(int depth,int minp,int pivotmask){if(depth==5){Bas a;for(int i=0;i<5;i++)a[i]=cb[i];codes.push_back(a);return;}
 int n=1<<depth;for(int p=minp;p<=10-(5-depth);p++)for(int low=0;low<(1<<p);low++)if(!(low&pivotmask)){int v=low|(1<<p);bool ok=true;for(int i=0;i<n;i++)if(rankm[sym[v^vals[i]]]<3){ok=false;break;}if(!ok)continue;cb[depth]=v;for(int i=0;i<n;i++)vals[n+i]=v^vals[i];dfs(depth+1,p+1,pivotmask|(1<<p));}}
const Bas reps[8]={{20,40,192,257,523},{20,40,192,257,586},{20,40,192,267,517},{20,40,192,325,523},{20,40,192,331,517},{20,40,193,263,515},{20,40,200,329,515},{20,40,201,271,524}};
M eval(Bas b,int a){M v=0;for(int i=0;i<5;i++)if(a>>i&1)v^=sym[b[i]];return v;}
uint32_t sing(Bas b){uint32_t s=0;for(int a=1;a<32;a++){M v=eval(b,a);if(rankm[v]==3)s|=1u<<a;else assert(rankm[v]==4);}assert(__builtin_popcount(s)==15);return s;}
int rankrows(const vector<U>&rows,int n){U p[64]={0};int r=0;for(U x:rows){if(n<64)x&=(1ull<<n)-1;while(x){int i=63-__builtin_clzll(x);if(p[i])x^=p[i];else{p[i]=x;r++;break;}}}return r;}
int liftable(Bas b){vector<U> rows;for(int a=1;a<32;a++){M v=eval(b,a);if(rankm[v]!=3)continue;U r=1ull<<20;for(int i=0;i<5;i++)if(a>>i&1)r|=U(kern[v])<<(4*i);rows.push_back(r);}int r=rankrows(rows,20),s=rankrows(rows,21);printf("lift ranks %d %d\n",r,s);return r==s;}
uint32_t S,T;int zlab[5],pv[32]={0};vector<Bas> labelmaps;
void pairs(int depth,uint32_t used){if(depth==5){Bas b;for(int i=0;i<5;i++)b[i]=zlab[i];labelmaps.push_back(b);return;}int n=1<<depth;for(int v=1;v<32;v++)if(!(used>>v&1)){bool ok=true;uint32_t add=0;for(int a=0;a<n;a++){int x=pv[a]^v;add|=1u<<x;if((S>>(a+n)&1)&&(T>>x&1)){ok=false;break;}}if(!ok)continue;zlab[depth]=v;for(int a=0;a<n;a++)pv[a+n]=pv[a]^v;pairs(depth+1,used|add);}}
const Bas labels[3]={{2,8,21,6,7},{24,1,9,2,21},{27,16,17,14,29}};
const int which[3]={1,1,3};
void classify(){dfs(0,0,0);assert(codes.size()==129024);unordered_set<U> all,seen;for(auto b:codes)all.insert(pack(b));assert(all.size()==codes.size());int ok[8];uint32_t sm[8];for(int i=0;i<8;i++){assert(all.count(pack(reps[i]))&&!seen.count(pack(reps[i])));size_t old=seen.size();for(M P:GL){Bas c;for(int j=0;j<5;j++)c[j]=symencode(prod(trans[P],prod(sym[reps[i][j]],P)));U v=pack(reduce(c));assert(all.count(v));seen.insert(v);}size_t n=seen.size()-old;assert(n==(i<6?20160:4032));printf("orbit %d size %zu singular %08x ",i,n,sm[i]=sing(reps[i]));ok[i]=liftable(reps[i]);assert(ok[i]==(i==1||i==2||i==3||i==6));}assert(seen==all);
 int next=0;for(int i=0;i<8;i++)if(ok[i])for(int j=i;j<8;j++)if(ok[j]){S=sm[i];T=sm[j];labelmaps.clear();pairs(0,1);printf("pair %d %d maps %zu\n",i,j,labelmaps.size());for(auto b:labelmaps){assert(next<3&&i==1&&j==which[next]&&b==labels[next]);next++;}}assert(next==3);
}
// Affine border representatives: verified below to be all solutions
// modulo the eight independent shears e -> e+w+z.
const U b0[3]={292365294296ull,281598565112ull,277324733080ull};
const U bb[3][8]={{131328ull,67108864ull,34359738368ull,17592186044416ull,4324401632ull,10800431600ull,134222081ull,540547844ull},{256ull,67108864ull,34359869440ull,17592186044416ull,15074377792ull,17205084192ull,134352897ull,540678660ull},{256ull,67239936ull,34359869440ull,17592186175488ull,8594268336ull,17213620352ull,134352897ull,540547588ull}};
M A[32],C[32];uint8_t da[32],dc[32];uint16_t base[32],basis[8][32];
int bval(U p,int a){int v=0;for(int i=0;i<5;i++)if(a>>i&1)v^=(p>>(9*i))&511;return v;}
int rank9(array<int,9> cols){int p[9]={0},r=0;for(int x:cols)while(x){int i=31-__builtin_clz(x);if(p[i])x^=p[i];else{p[i]=x;r++;break;}}return r;}
array<int,9> mat9(M a,M c,M B,int border){array<int,9> cols;for(int i=0;i<4;i++){cols[i]=((a>>(4*i))&15)|(((trans[B]>>(4*i))&15)<<4)|(((border>>i)&1)<<8);cols[4+i]=((B>>(4*i))&15)|(((c>>(4*i))&15)<<4)|(((border>>(4+i))&1)<<8);}cols[8]=border;return cols;}
void prepare(int pair){vector<U>eqs,space;for(int a=0;a<32;a++){
 A[a]=eval(reps[1],a);int lab=0;for(int i=0;i<5;i++)if(a>>i&1)lab^=labels[pair][i];C[a]=eval(reps[which[pair]],lab);da[a]=dmask[A[a]];dc[a]=dmask[C[a]];base[a]=bval(b0[pair],a);for(int j=0;j<8;j++)basis[j][a]=bval(bb[pair][j],a);
 if(!a)continue;int m;if(rankm[A[a]]==3){assert(rankm[C[a]]==4);m=kern[A[a]];}else if(rankm[C[a]]==3){assert(rankm[A[a]]==4);m=kern[C[a]]<<4;}else{assert(rankm[A[a]]==4&&rankm[C[a]]==4);m=mv[inv[A[a]]][da[a]]|(mv[inv[C[a]]][dc[a]]<<4)|256;}U row=0;for(int i=0;i<5;i++)if(a>>i&1)row|=U(m)<<(9*i);assert(__builtin_parityll(row&b0[pair]));for(U b:bb[pair])assert(!__builtin_parityll(row&b));eqs.push_back(row);}
 assert(rankrows(eqs,45)==29);for(U b:bb[pair])space.push_back(b);for(int j=0;j<8;j++){U sh=0;for(int i=0;i<5;i++){int a=1<<i,w=j<4?1<<j:0,z=j>=4?1<<(j-4):0;int u=mv[A[a]][w],v=mv[C[a]][z];int b=__builtin_parity(w&da[a])^__builtin_parity(z&dc[a]);sh|=U(u|(v<<4)|(b<<8))<<(9*i);}for(U row:eqs)assert(!__builtin_parityll(row&sh));space.push_back(sh);}assert(rankrows(space,45)==16);
 // The top eight diagonal bits identify each low parameter uniquely.
 uint8_t diag8[32];for(int a=0;a<32;a++)diag8[a]=da[a]|(dc[a]<<4);vector<int>ds(diag8,diag8+32);sort(ds.begin(),ds.end());assert(unique(ds.begin(),ds.end())==ds.end());
 for(int s=0;s<256;s++)for(int a=1;a<32;a++){int b=base[a];for(int j=0;j<8;j++)if(s>>j&1)b^=basis[j][a];assert(rank9(mat9(A[a],C[a],0,b))==9);}
}
M diag(int d){int a=0;for(int i=0;i<4;i++)if(d>>i&1)a|=1<<(5*i);return a;}
M L[64][32],R[64][32];uint64_t tested,passes0,passes,feas,solutions[2][256];
// In each affine border equation, variables 0..7 index the normalized
// low core, 8..15 the extra border, 16 its last diagonal; RHS bit 17.
inline bool ins(uint32_t *p,uint32_t row){while(row&0x1ffffu){int i=31-__builtin_clz(row&0x1ffffu);if(p[i])row^=p[i];else{p[i]=row;return true;}}return !(row>>17);}
void record(uint32_t*p,M B,M U0,M V0,int doffset){feas++;int free[17],nf=0;for(int j=0;j<17;j++)if(!p[j])free[nf++]=j;for(int m=0;m<(1<<nf);m++){uint32_t x=0;for(int j=0;j<nf;j++)if(m>>j&1)x|=1u<<free[j];for(int j=0;j<17;j++)if(p[j]&&(__builtin_parity(p[j]&x)!=(p[j]>>17)))x|=1u<<j;int s=x&255,b=(x>>16)&1;if(doffset==0&&!b)continue;int extra=((x>>8)&255)|(b<<8);for(int a=0;a<32;a++){int border=base[a]^extra;for(int j=0;j<8;j++)if(s>>j&1)border^=basis[j][a];assert(rank9(mat9(A[a]^U0,C[a]^V0,B,border))==9);}solutions[b][s]++;}}
void scan(int pair,int doffset){tested=passes0=passes=feas=0;for(auto &row:solutions)for(auto &v:row)v=0;int dA0=doffset&15,dC0=doffset>>4;if(doffset)for(int a=0;a<32;a++)assert((da[a]|(dc[a]<<4))!=doffset);
 auto start=chrono::steady_clock::now();for(M B:GL){M Binv=inv[B],BTinv=inv[trans[B]];
 for(int u=0;u<64;u++)for(int a=0;a<32;a++)L[u][a]=prod(Binv,A[a]^ALT[u]^diag(dA0));
 for(int v=0;v<64;v++)for(int a=0;a<32;a++)R[v][a]=prod(BTinv,C[a]^ALT[v]^diag(dC0));
 for(int u=0;u<64;u++)for(int v=0;v<64;v++){
  tested++;M S[32];S[0]=I^prod(R[v][0],L[u][0]);if(rankm[S[0]]<(doffset==0?4:3))continue;passes0++;
  bool ok=true;for(int a=1;a<32;a++){S[a]=I^prod(R[v][a],L[u][a]);if(rankm[S[a]]<3){ok=false;break;}}
  if(!ok)continue;passes++;uint32_t p[17]={0};
  for(int a=0;a<32;a++){
   bool det=rankm[S[a]]==4;int x,z;
   if(det){int dA=da[a]^dA0,dC=dc[a]^dC0;int y=mv[BTinv][dC]^mv[R[v][a]][mv[Binv][dA]];x=mv[inv[S[a]]][y];z=mv[Binv][dA]^mv[L[u][a]][x];}
   else{x=kern[S[a]];assert(x);z=mv[L[u][a]][x];}
   int h=x|(z<<4),mask=h|(det<<8);uint32_t row=(h<<8)|(uint32_t(det)<<16)|((1^__builtin_parity(mask&base[a]))<<17);
   for(int j=0;j<8;j++)row|=__builtin_parity(mask&basis[j][a])<<j;
   if(!ins(p,row)){ok=false;break;}
  }
  if(ok)record(p,B,ALT[u]^diag(dA0),ALT[v]^diag(dC0),doffset);
 }}
 assert(tested==82575360);printf("scan pair %d diag %d tested %llu rank0 %llu rankall %llu feasible %llu sec %.3f\n",pair,doffset,(unsigned long long)tested,(unsigned long long)passes0,(unsigned long long)passes,(unsigned long long)feas,chrono::duration<double>(chrono::steady_clock::now()-start).count());
 for(int b=0;b<2;b++){int cnt=0;U n=0;for(int s=0;s<256;s++){cnt+=solutions[b][s]!=0;n+=solutions[b][s];}printf("  diagbit %d compatible cores %d candidates %llu\n",b,cnt,(unsigned long long)n);}
}
int main(){init();classify();for(int pair=0;pair<3;pair++){prepare(pair);scan(pair,0);array<bool,256> good;int count=0;for(int s=0;s<256;s++){good[s]=solutions[1][s]!=0;count+=good[s];}assert(count==(pair==2?2:16));scan(pair,pair==1?2:1);for(int b=0;b<2;b++){count=0;for(int s=0;s<256;s++){good[s]=good[s]&&solutions[b][s]!=0;count+=good[s];}printf("  remaining after diagbit %d: %d\n",b,count);assert(count==(pair<2&&b==0?1:0));}assert(count==0);}puts("PASS: no linear nonisotropic low core extends to a binary rank-nine symmetric spread");}
