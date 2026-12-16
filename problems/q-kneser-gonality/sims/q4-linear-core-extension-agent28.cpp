#include <array>
#include <string>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <algorithm>
#include <random>
#include <chrono>
#include <cassert>
#include <cstring>
#if defined(__AVX512F__) || defined(__AVX2__)
#include <immintrin.h>
#endif
using namespace std;
using u64=uint64_t;
int m[64][64], iv[64], tr[64], pack[64], unp[64], sm[4][1024], cf[4]={0,1,58,59};
int U[3], E[2]={3,5}, basis[3]={1,2,4};
int B[3][3], ua[64], coords[64][3];
int mul(int a,int b){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&64)a^=67;}return x;}
void init(){
 for(int a=0;a<64;a++)for(int b=0;b<64;b++)m[a][b]=mul(a,b);
 for(int a=1;a<64;a++)for(int b=1;b<64;b++)if(m[a][b]==1)iv[a]=b;
 for(int a=0;a<64;a++){int a2=m[a][a],a4=m[a2][a2],a8=m[a4][a4],a16=m[a8][a8];tr[a]=a^a4^a16;}
 for(int i=0;i<64;i++){int a=cf[i&3]^m[2][cf[i>>2&3]]^m[4][cf[i>>4&3]];unp[i]=a;pack[a]=i;for(int j=0;j<3;j++)coords[a][j]=cf[i>>(2*j)&3];}
 for(int c=0;c<4;c++)for(int v=0;v<1024;v++){int z=0;for(int j=0;j<5;j++)z|=pack[m[cf[c]][cf[v>>(2*j)&3]]]<<2*j;sm[c][v]=z;}
 for(int a=0;a<64;a++)for(int j=0;j<3;j++)ua[a]^=m[coords[a][j]][U[j]];
}
int bil(int a,int w){int z=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)z^=m[B[i][j]][m[coords[a][i]][coords[w][j]]];return z;}
bool core_ok(){for(int a=1;a<64;a++)if(tr[m[bil(a,iv[ua[a]])][iv[a]]]==0)return false;return true;}
struct alignas(64) Mask {
 u64 b[16];
 inline void fill(){for(auto &x:b)x=~u64(0);}
 inline void intersect(const Mask&t){for(int i=0;i<16;i++)b[i]&=t.b[i];}
 inline bool any()const{u64 z=0;for(auto x:b)z|=x;return z!=0;}
};
struct MaskAnd {
#if defined(__AVX512F__)
 __m512i lo,hi;
 MaskAnd():lo(_mm512_set1_epi64(-1)),hi(lo){}
 inline void add(const Mask&t){lo=_mm512_and_si512(lo,_mm512_load_si512(t.b));hi=_mm512_and_si512(hi,_mm512_load_si512(t.b+8));}
 inline bool any()const{return _mm512_test_epi64_mask(lo,lo)||_mm512_test_epi64_mask(hi,hi);}
 inline void store(Mask&t)const{_mm512_store_si512(t.b,lo);_mm512_store_si512(t.b+8,hi);}
#elif defined(__AVX2__)
 __m256i lo,mid0,mid1,hi;
 MaskAnd():lo(_mm256_set1_epi64x(-1)),mid0(lo),mid1(lo),hi(lo){}
 inline void add(const Mask&t){lo=_mm256_and_si256(lo,_mm256_load_si256((const __m256i*)t.b));mid0=_mm256_and_si256(mid0,_mm256_load_si256((const __m256i*)(t.b+4)));mid1=_mm256_and_si256(mid1,_mm256_load_si256((const __m256i*)(t.b+8)));hi=_mm256_and_si256(hi,_mm256_load_si256((const __m256i*)(t.b+12)));}
 inline bool any()const{__m256i t=_mm256_or_si256(_mm256_or_si256(lo,mid0),_mm256_or_si256(mid1,hi));return !_mm256_testz_si256(t,t);}
 inline void store(Mask&t)const{_mm256_store_si256((__m256i*)t.b,lo);_mm256_store_si256((__m256i*)(t.b+4),mid0);_mm256_store_si256((__m256i*)(t.b+8),mid1);_mm256_store_si256((__m256i*)(t.b+12),hi);}
#else
 Mask t;MaskAnd(){t.fill();}inline void add(const Mask&v){t.intersect(v);}inline bool any()const{return t.any();}inline void store(Mask&v)const{v=t;}
#endif
};
struct Eval {uint8_t q[1024];Mask masks[16];};
Eval ev[1024];
int R[64][5];
void prepare(){
 for(int a=0;a<64;a++){
  R[a][0]=pack[m[a][E[0]]];R[a][1]=pack[m[a][E[1]]];
  for(int j=0;j<3;j++)R[a][2+j]=pack[bil(a,basis[j])]|((pack[m[ua[a]][basis[j]]]>>2)<<6);
 }
 for(int k=0;k<5;k++)for(int x=0;x<(1<<(2*k));x++){
   int v=x|(1<<(2*k)), subs[64];auto &e=ev[v];
   for(int a=0;a<64;a++){int z=R[a][k];for(int j=0;j<k;j++)z^=sm[(x>>(2*j))&3][R[a][j]];subs[a]=z;}
   memset(e.q,255,sizeof(e.q));int cls=0;
   for(int z=0;z<1024;z++)if(e.q[z]==255){
     assert(cls<16); for(auto &b:e.masks[cls].b)b=~u64(0);
     for(int s:subs){assert(e.q[z^s]==255);e.q[z^s]=cls;e.masks[cls].b[(z^s)>>6]&=~(1ULL<<((z^s)&63));}
     cls++;
   }
   assert(cls==16);
 }
}
// Independent hyperplane formulation of the last-column filter.
int dot[64][64], cross_id[64][64], cov[21], ncov, dot4[16][16];
Mask hyper[1024][4];
uint8_t topcomb[64][16], projR[64][3], firstproj[64];
const Mask *lastptr[64][21];
int aorder[64];
void init_hyper(){
 for(int x=0;x<64;x++)for(int y=0;y<64;y++)for(int j=0;j<3;j++)dot[x][y]^=pack[m[cf[x>>(2*j)&3]][cf[y>>(2*j)&3]]];
 for(int x=0;x<16;x++)for(int y=0;y<16;y++)dot4[x][y]=dot[x][y];
 for(int u=1;u<64;u++){int v=u;while((v&3)==0)v>>=2;if((v&3)==1)cov[ncov++]=u;}assert(ncov==21);
 memset(cross_id,255,sizeof(cross_id));
 for(int a=1;a<64;a++)for(int b=1;b<64;b++)if(b!=a&&b!=sm[2][a]&&b!=sm[3][a]){
  int count=0;for(int u=0;u<21;u++)if(dot[cov[u]][a]==0&&dot[cov[u]][b]==0){cross_id[a][b]=u;count++;}assert(count==1);
 }
 for(int n=0;n<21;n++)for(int bot=0;bot<16;bot++){
  int u=cov[n]|(bot<<6);for(int c=0;c<4;c++)for(auto &b:hyper[u][c].b)b=~u64(0);
  for(int y=0;y<1024;y++){int z=dot[u&63][y&63]^dot4[u>>6][y>>6];hyper[u][z].b[y>>6]&=~(1ULL<<(y&63));}
 }
 // deterministic spread order, avoiding testing nearby affine labels first
 for(int i=0;i<64;i++)aorder[i]=i;
 mt19937 gen(2917);shuffle(aorder,aorder+64,gen);
}
void prepare_seed(int c0,int c1){
 int comb[16];for(int i=0;i<4;i++)for(int j=0;j<4;j++)comb[(sm[i][c0]^sm[j][c1])>>6]=i|(j<<2);
 for(int a=0;a<64;a++){
  int t0=(c0^R[a][0])&63,t1=(c1^R[a][1])&63;
  for(int y=0;y<16;y++)topcomb[a][y]=sm[comb[y]&3][t0]^sm[comb[y]>>2][t1];
  for(int j=0;j<3;j++)projR[a][j]=(R[a][j+2]&63)^topcomb[a][R[a][j+2]>>6];
  for(int n=0;n<21;n++){
   int nu=cov[n];int lambda=nu|(dot[nu][topcomb[a][1]]<<6)|(dot[nu][topcomb[a][4]]<<8);
   lastptr[a][n]=&hyper[lambda][dot[nu][projR[a][2]]];
  }
 }
}
inline void prepare_third(int c){for(int a=0;a<64;a++)firstproj[a]=(c&63)^topcomb[a][c>>6]^projR[a][0];}
inline bool last_intersection(Mask&out,int c){
 MaskAnd mask;
 for(int j=0;j<64;j++){
  int a=aorder[j],p=(c&63)^topcomb[a][c>>6]^projR[a][1],n=cross_id[firstproj[a]][p];
  // p and firstproj independent by preceding exact filter.
  assert(n>=0&&n<21);
  const Mask&t=*lastptr[a][n];mask.add(t);
  if((j&3)==3 && !mask.any())return false;
 }
 mask.store(out);return mask.any();
}
int col[5], evals[5][256];u64 nodes[5], solutions;int stop_mode=0;bool found=false;int one[5];
vector<array<int,5>> candidates;
inline bool intersection(Mask &out,int k,const int* e){
 int n=1<<(2*k); const Eval* p=ev+n;
 MaskAnd mask;
 for(int i=0;i<n;i++){
  const Mask &t=p[i].masks[p[i].q[e[i]]];
  mask.add(t);
  if((i&7)==7 && !mask.any())return false;
 }
 mask.store(out);return mask.any();
}
inline void next_eval(int k,int c){int n=1<<(2*k);for(int j=0;j<4;j++){int z=sm[j][c];for(int i=0;i<n;i++)evals[k+1][j*n+i]=evals[k][i]^z;}}
void dfs(int k){
 ++nodes[k];Mask mask;if(k==4){if(!last_intersection(mask,col[3]))return;}else if(!intersection(mask,k,evals[k]))return;
 for(int s=0;s<16;s++)for(u64 b=mask.b[s];b;b&=b-1){int c=64*s+countr_zero(b);col[k]=c;
  if(k==4){solutions++;found=true;copy(col,col+5,one);if(!stop_mode)candidates.push_back({col[0],col[1],col[2],col[3],col[4]});if(stop_mode)return;}
  else{if(k==2)prepare_third(c);if(k<3)next_eval(k,c);dfs(k+1);if(found&&stop_mode)return;}
 }
}
void search(int f1){
 found=false;col[0]=f1<<6;for(int j=0;j<4;j++)evals[1][j]=sm[j][col[0]];
 for(int f2=1;f2<16;f2++)if(f2!=f1&&f2!=sm[2][f1]&&f2!=sm[3][f1]){
  for(int p2=0;p2<64;p2++){
   col[1]=(f2<<6)|p2;prepare_seed(col[0],col[1]);next_eval(1,col[1]);dfs(2);if(found&&stop_mode)return;
  }
 }
}
bool complete_compatible(const array<int,5>&A,const array<int,5>&D){
 for(int k=0;k<5;k++)for(int x=0;x<(1<<(2*k));x++){
  int z=A[k]^D[k];for(int j=0;j<k;j++)z^=sm[x>>(2*j)&3][A[j]^D[j]];
  if(ev[(1<<(2*k))+x].q[z]==0)return false;
 }
 return true;
}

struct OrbitCover {
 vector<array<int,5>> A;
 vector<array<uint8_t,341>> Q;
 vector<vector<int>> inc;
 vector<int> chosen;
 u64 visits=0;
 int deepest=0;
 explicit OrbitCover(const vector<array<int,5>>&cand):inc(341*16){
  for(const auto&N:cand)for(int c=1;c<4;c++){auto T=N;for(int &x:T)x=sm[c][x];A.push_back(T);}
  for(int j=0;j<(int)A.size();j++){
   auto&N=A[j];array<uint8_t,341> q{};int i=0;
   for(int k=0;k<5;k++)for(int x=0;x<(1<<(2*k));x++){
    int z=N[k];for(int l=0;l<k;l++)z^=sm[x>>(2*l)&3][N[l]];
    int v=ev[(1<<(2*k))+x].q[z];assert(v!=0);q[i]=v;inc[16*i+v].push_back(j);i++;
   }
   assert(i==341);Q.push_back(q);
  }
 }
 bool dfs(vector<int> alive,array<uint16_t,341> used){
  visits++;int depth=chosen.size();deepest=max(depth,deepest);
  if(depth==15)return true;
  if((int)alive.size()<15-depth)return false;
  int count[341*16]={};
  for(int j:alive)for(int i=0;i<341;i++)count[16*i+Q[j][i]]++;
  int best=-1,n=INT32_MAX;
  for(int i=0;i<341;i++)for(int c=1;c<16;c++)if(!(used[i]&(1<<c))&&count[16*i+c]<n){best=16*i+c;n=count[best];if(n==0)return false;}
  assert(best>=0);
  for(int j:alive)if(Q[j][best/16]==best%16){
    vector<int> next;for(int l:alive){bool ok=true;for(int i=0;i<341;i++)if(Q[j][i]==Q[l][i]){ok=false;break;}if(ok)next.push_back(l);}
    auto u=used;for(int i=0;i<341;i++)u[i]|=1<<Q[j][i];chosen.push_back(j);if(dfs(move(next),u))return true;chosen.pop_back();
  }
  return false;
 }
 int augmented_rank2(){
  int n=A.size()+1,W=(n+63)/64;vector<vector<u64>> piv(n);int rank=0;
  for(int i=0;i<341;i++)for(int c=1;c<16;c++){
   vector<u64> row(W);for(int j:inc[16*i+c])row[j/64]|=1ULL<<(j%64);row[(n-1)/64]|=1ULL<<((n-1)%64);
   for(int w=0;w<W;w++)while(row[w]){int k=w*64+countr_zero(row[w]);if(piv[k].empty()){piv[k]=move(row);rank++;goto next;}for(int l=w;l<W;l++)row[l]^=piv[k][l];}
   next:;
   if(rank==n)return rank;
  }
  return rank;
 }
 bool run(){vector<int> a(A.size());for(int j=0;j<(int)a.size();j++)a[j]=j;array<uint16_t,341> used{};used.fill(1);return dfs(move(a),used);}
};
// Exact linear-extension test: two fixed first-column bottom vectors suffice.
// A 5-dimensional linear spread containing the 3-dimensional core has a
// 2-dimensional quotient; evaluation on the first input modulo core values
// is an isomorphism of this quotient to F4^2.
int P4(int a,int j){for(int i=0;i<j;i++)a=m[m[a][a]][m[a][a]];return a;}
void coeff_to_B(const array<int,5>&t){for(int i=0;i<3;i++)for(int j=0;j<3;j++){
 int a=basis[i],w=basis[j];B[i][j]=m[t[0]][m[a][w]]^m[t[1]][m[P4(a,1)][w]]^m[t[2]][m[P4(a,2)][w]]^m[t[3]][m[P4(a,1)][P4(w,2)]]^m[t[4]][m[P4(a,2)][P4(w,1)]];
}}
int check_linear(const array<int,5>&t,int id){
 coeff_to_B(t);assert(core_ok());prepare();memset(nodes,0,sizeof(nodes));solutions=0;candidates.clear();stop_mode=0;
 search(1);int n=candidates.size();search(4);int nn=candidates.size();
 int paircount=0;array<int,5> zero{};for(const auto &N:candidates)assert(complete_compatible(N,zero));
 for(int i=0;i<n;i++)for(int j=n;j<nn;j++){
   auto N=candidates[i],M=candidates[j];bool ok=true;
   for(int c=1;c<4;c++){auto T=N;for(int &x:T)x=sm[c][x];if(!complete_compatible(T,M)){ok=false;break;}if(c==1)paircount++;}
   if(ok){printf("WITNESS id=%d t=",id);for(int x:t)printf("%d,",x);printf(" N=");for(int x:N)printf("%d,",x);printf(" M=");for(int x:M)printf("%d,",x);puts("");fflush(stdout);return 1;}
 }
 printf("CASE %d %d %d %d %d %d n1=%d n4=%d compatible_pairs=%d linear=0\n",id,t[0],t[1],t[2],t[3],t[4],n,nn-n,paircount);fflush(stdout);return 0;
}
int main(int argc,char**argv){
 if(argc==4&&string(argv[1])=="commuting"){U[0]=1;U[1]=2;U[2]=4;init();init_hyper();int lo=atoi(argv[2]),hi=atoi(argv[3]),id=0;array<int,5> t;int n=0,positive=0;while(scanf("%d%d%d%d%d",&t[0],&t[1],&t[2],&t[3],&t[4])==5){if(id>=lo&&id<hi){positive+=check_linear(t,id);n++;}id++;}printf("SUMMARY lo=%d hi=%d total=%d checked=%d positive=%d\n",lo,hi,id,n,positive);return 0;}
 if(argc<6){fprintf(stderr,"usage U0 U1 U2 seed count [full=0] [nine coeffs]\n");return 2;}
 for(int j=0;j<3;j++)U[j]=atoi(argv[j+1]);int seed=atoi(argv[4]), count=atoi(argv[5]);stop_mode=argc<7||atoi(argv[6])==0;init();init_hyper();mt19937 rng(seed);bool explicitB=argc==16;
 int fchoices[5]={1,4,5,9,13};
 for(int run=0;run<count;run++){
   int tries=0;if(explicitB){for(int i=0;i<9;i++)B[i/3][i%3]=atoi(argv[7+i]);assert(core_ok());}else do{tries++;for(auto &row:B)for(int &x:row)x=rng()%64;}while(!core_ok());
   prepare();memset(nodes,0,sizeof(nodes));solutions=0;candidates.clear();bool all=true;
   printf("U=%d,%d,%d B=",U[0],U[1],U[2]);for(auto&row:B)for(int x:row)printf("%d,",x);printf(" tries=%d\n",tries);fflush(stdout);
   for(int f:fchoices){auto start=chrono::steady_clock::now();auto old=solutions;search(f);printf(" f=%d count=%llu found=%d t=%.3f nodes=%llu,%llu,%llu\n",f,(unsigned long long)(solutions-old),found,chrono::duration<double>(chrono::steady_clock::now()-start).count(),(unsigned long long)nodes[2],(unsigned long long)nodes[3],(unsigned long long)nodes[4]);fflush(stdout);if(!found){all=false;if(stop_mode)break;}else{printf("  example ");for(int x:one)printf("%d,",x);puts("");}}
   printf(" all_fibers=%d\n",all);fflush(stdout);
   if(all&&!stop_mode){
     int cov=0,zeros=0;for(int k=0;k<5;k++)for(int x=0;x<(1<<(2*k));x++){
       int v=(1<<(2*k))+x,mask=1;
       for(const auto&A:candidates){int z=A[k];for(int j=0;j<k;j++)z^=sm[x>>(2*j)&3][A[j]];for(int s=1;s<4;s++)mask|=1<<ev[v].q[sm[s][z]];}
       if(mask!=65535){zeros+=16-popcount((unsigned)mask);if(!cov)printf(" first hole input %d coset %d\n",v,countr_zero((~(unsigned)mask)&65535));cov++;}
     }
     printf(" missing_cosets=%d inputs=%d candidates=%zu\n",zeros,cov,candidates.size());fflush(stdout);
     if(zeros==0){OrbitCover solver(candidates);int rank=solver.augmented_rank2();printf(" orbit_eq_rank_mod2=%d cols=%zu (full augmented means no real solution)\n",rank,solver.A.size());bool result=solver.run();printf(" orbit_completion=%d visits=%llu depth=%d\n",result,(unsigned long long)solver.visits,solver.deepest);if(result)for(int j:solver.chosen){printf(" ORBIT ");for(int x:solver.A[j])printf("%d,",x);puts("");}fflush(stdout);}

   }
 }
}
