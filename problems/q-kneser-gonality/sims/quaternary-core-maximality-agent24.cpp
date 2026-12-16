// Exhaustive compatible graph search for Agent59's F4 paired core.
// Independent arithmetic: F4 = F2[z]/(z^2+z+1), K=F4[t]/(t^3+z).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <chrono>
#include <fstream>
#include <iomanip>
#ifdef _OPENMP
#include <omp.h>
#endif
using namespace std;
using U64=uint64_t;
constexpr int BETA[6]={52,20,21,26,39,42};
constexpr int A[6][9]={{0,0,0,0,0,0,0,2,0},{0,1,0,0,3,0,0,2,0},{0,0,3,2,0,0,1,1,2},{0,0,3,2,1,1,3,0,3},{2,1,2,2,1,0,2,3,2},{0,1,1,0,2,2,2,0,1}};
int m4[4][4],m64[64][64],tr[64],beta[64],G[64][64],F[64][16],Off[64][64],evP[4096][16],evN[256][16],evD[4096][64];
int mul4(int a,int b){int x=0;for(int i=0;i<2;++i)if(b>>i&1)x^=a<<i;return x>=4?x^7:x;}
int mul64(int a,int b){int x[5]={};for(int i=0;i<3;i++)for(int j=0;j<3;j++)x[i+j]^=m4[(a>>(2*i))&3][(b>>(2*j))&3];for(int i=4;i>=3;--i)x[i-3]^=m4[x[i]][2];return x[0]+4*x[1]+16*x[2];}
int pow64(int a,int n){int r=1;while(n){if(n&1)r=m64[r][a];a=m64[a][a];n>>=1;}return r;}
int scale16(int a,int c){return m4[a&3][c]+4*m4[a>>2][c];}
int evalD(int D,int w){return scale16(D&15,w&3)^scale16((D>>4)&15,(w>>2)&3)^scale16(D>>8,w>>4);}
int poplow(U64 &x){int i=__builtin_ctzll(x);x&=x-1;return i;}
U64 xorshift_mask(U64 b,int shift){U64 out=0;while(b)out|=1ULL<<(poplow(b)^shift);return out;}
vector<int> W; // first basis pair projective line, then third basis vector, then remaining directions
vector<int> Ns,Ds;
void init(){
 for(int a=0;a<4;a++)for(int b=0;b<4;b++)m4[a][b]=mul4(a,b);
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)m64[a][b]=mul64(a,b);
 for(int a=0;a<64;a++){
  tr[a]=a^pow64(a,4)^pow64(a,16);assert(tr[a]<4);
  for(int j=0;j<6;j++)if(a>>j&1)beta[a]^=BETA[j];
 }
 for(int a=0;a<64;a++)for(int w=0;w<64;w++){
  G[a][w]=tr[m64[a][w]]+4*tr[m64[4][m64[a][w]]];
  int x=0;for(int j=0;j<6;j++)if(a>>j&1){for(int i=0;i<3;i++){int v=0;for(int k=0;k<3;k++)v^=m4[A[j][3*i+k]][(w>>(2*k))&3];x^=v<<(2*i);}}Off[a][w]=x;
 }
 for(int a=0;a<64;a++)for(int x=0;x<16;x++)F[a][x]=m64[beta[a]][x];
 for(int P=0;P<4096;P++)for(int y=0;y<16;y++)evP[P][y]=m64[P&63][y&3]^m64[P>>6][y>>2];
 for(int N=0;N<256;N++){
  bool ok=true;for(int y=0;y<16;y++){evN[N][y]=scale16(N&15,y&3)^scale16(N>>4,y>>2);if(y&&(!evN[N][y]||evN[N][y]==y))ok=false;}if(ok)Ns.push_back(N);
 }
 vector<int> gd;for(int a=0;a<64;a++)gd.push_back(G[a][1]+16*G[a][4]+256*G[a][16]);
 sort(gd.begin(),gd.end());assert(unique(gd.begin(),gd.end())==gd.end());
 for(int D=0;D<4096;D++){
  for(int w=0;w<64;w++)evD[D][w]=evalD(D,w);
  bool ok=true;for(int g:gd)if((D^g)<D)ok=false;if(ok)Ds.push_back(D);
 }assert(Ds.size()==64);
 W={1,4,5,9,13,16};for(int &w:W){int x=w;for(int c=2;c<4;c++)x=min(x,m64[w][c]);w=x;}for(int w=1;w<64;w++){
  int w0=w;for(int c=2;c<4;c++)w0=min(w0,m64[w][c]);if(w0==w&&find(W.begin(),W.end(),w)==W.end())W.push_back(w);
 }assert(W.size()==21); // all projective directions once, early 5 are one line
 for(int w:W)for(int c=1;c<4;c++){assert(count(W.begin(),W.end(),m64[w][c])==(c==1));}
 // Check original paired core via all differences (independent of author's script).
 vector<int> be(beta,beta+64);sort(be.begin(),be.end());for(int a=0;a<64;a++)assert(be[a]==a);
 int collapsed=0;
 for(int d=1;d<64;d++){
  int w=m64[4][pow64(d,62)],mu=m64[4][pow64(beta[d],62)];
  int r=tr[m64[mu][Off[d][w]]],s=tr[m64[mu][w]];
  assert(G[d][w]==0&&tr[m64[mu][beta[d]]]==0&&tr[m64[mu][m64[beta[d]][4]]]==0);
  assert(r!=0&&r!=s);collapsed+=(s==0);
 }assert(collapsed==9);
}
struct Stats{U64 tested=0,basis_nonempty=0,line_survive=0,all_nonempty=0,basis_pairs=0,basis_triples=0,compatible=0;};
struct Table{U64 shifted[21][16][64];};
void prepare(Table &T,int N,int D){
 for(int i=0;i<21;i++){
  int w=W[i];U64 mask[16]={};
  for(int a=0;a<64;a++){
   int y=G[a][w]^evD[D][w];
   int v=F[a][evN[N][y]]^Off[a][w];
   mask[y]|=1ULL<<v|1ULL<<(v^w);
  }
  for(int y=0;y<16;y++)for(int p=0;p<64;p++)T.shifted[i][y][p]=xorshift_mask(mask[y],p);
 }
}
U64 allowed(const Table &T,int i,int P){
 U64 blocked=0;const int *e=evP[P];for(int y=0;y<16;y++)blocked|=T.shifted[i][y][e[y]];return ~blocked;
}
int evB(int b0,int b1,int b2,int w){return m64[b0][w&3]^m64[b1][(w>>2)&3]^m64[b2][w>>4];}
bool direct(int N,int D,int P,int b0,int b1,int b2){
 for(int w=1;w<64;w++)for(int a=0;a<64;a++){
  int y=G[a][w]^evD[D][w];
  int v=F[a][evN[N][y]]^Off[a][w]^evP[P][y]^evB(b0,b1,b2,w);
  if(v==0||v==w)return false;
 }return true;
}
struct Witness{int N,D,P,b0,b1,b2;};
Stats search_one(int N,vector<Witness>& out){
 Stats s;Table T;U64 M[21];
 for(int D:Ds){
  prepare(T,N,D);
  for(int P=0;P<4096;P++){
   s.tested++;
   bool ok=true;for(int i=0;i<5;i++){M[i]=allowed(T,i,P);if(!M[i]){ok=false;break;}}
   if(!ok)continue;s.basis_nonempty++;
   vector<pair<int,int>> pairs;
   for(U64 L=M[0];L;){int b0=poplow(L);for(U64 R=M[1];R;){int b1=poplow(R);bool valid=true;for(int i=2;i<5;i++){int v=evB(b0,b1,0,W[i]);if(!(M[i]>>v&1)){valid=false;break;}}if(valid)pairs.emplace_back(b0,b1);}}
   if(pairs.empty())continue;s.line_survive++;s.basis_pairs+=pairs.size();
   for(int i=5;i<21;i++){M[i]=allowed(T,i,P);if(!M[i]){ok=false;break;}}
   if(!ok)continue;s.all_nonempty++;
   for(auto [b0,b1]:pairs)for(U64 S=M[5];S;){int b2=poplow(S);s.basis_triples++;bool valid=true;for(int i=6;i<21;i++){int v=evB(b0,b1,b2,W[i]);if(!(M[i]>>v&1)){valid=false;break;}}if(valid){assert(direct(N,D,P,b0,b1,b2));s.compatible++;out.push_back({N,D,P,b0,b1,b2});}}
  }
 }
 return s;
}
int main(int argc,char**argv){
 init();int l=argc>1?stoi(argv[1]):0,r=argc>2?stoi(argv[2]):(int)Ns.size();assert(l>=0&&l<=r&&r<=(int)Ns.size());
 cerr<<"N="<<Ns.size()<<" D="<<Ds.size()<<" selected="<<l<<".."<<r<<" projective W=";for(int w:W)cerr<<w<<",";cerr<<"\n";
 vector<Stats> results(Ns.size());vector<vector<Witness>> out(Ns.size());
 #pragma omp parallel for schedule(dynamic)
 for(int j=l;j<r;j++){
  results[j]=search_one(Ns[j],out[j]);
  #pragma omp critical
  {auto s=results[j];cerr<<"N["<<j<<"]="<<Ns[j]<<" tested="<<s.tested<<" nonempty-line="<<s.basis_nonempty<<" line-survive="<<s.line_survive<<" all-nonempty="<<s.all_nonempty<<" basis-pairs="<<s.basis_pairs<<" triples="<<s.basis_triples<<" compatible="<<s.compatible<<"\n";}
 }
 Stats total;for(int j=l;j<r;j++){auto s=results[j];total.tested+=s.tested;total.basis_nonempty+=s.basis_nonempty;total.line_survive+=s.line_survive;total.all_nonempty+=s.all_nonempty;total.basis_pairs+=s.basis_pairs;total.basis_triples+=s.basis_triples;total.compatible+=s.compatible;for(auto v:out[j])cout<<"WITNESS "<<v.N<<" "<<v.D<<" "<<v.P<<" "<<v.b0<<" "<<v.b1<<" "<<v.b2<<"\n";}
 cerr<<"TOTAL tested="<<total.tested<<" nonempty-line="<<total.basis_nonempty<<" line-survive="<<total.line_survive<<" all-nonempty="<<total.all_nonempty<<" basis-pairs="<<total.basis_pairs<<" triples="<<total.basis_triples<<" compatible="<<total.compatible<<"\n";
}
