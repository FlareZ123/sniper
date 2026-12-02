// Extension to arbitrary label permutations and nonlinear final borders.
// Compile in the same directory as binary-nine-linear-symmetric-core-agent16.cpp.
#define main unused_linear_core_main
#include "binary-nine-linear-symmetric-core-agent16.cpp"
#undef main
namespace nonlinear {
using U128=__uint128_t;
int msb(U128 x){assert(x);U h=x>>64;return h?127-__builtin_clzll(h):63-__builtin_clzll(U(x));}
int rank128(const vector<U128>&rows,int n){U128 p[128]={0};int r=0;U128 mask=(U128(1)<<n)-1;for(auto x:rows){x&=mask;while(x){int i=msb(x);if(p[i])x^=p[i];else{p[i]=x;r++;break;}}}return r;}
void lift_classification(){for(int i=0;i<8;i++){vector<U128> rows;for(int t=1;t<32;t++){M v=eval(reps[i],t);if(rankm[v]!=3)continue;int k=kern[v];for(int a=0;a<32;a++){int b=a^t;if(a>=b)continue;U128 row=U128(1)<<124;if(a)row^=U128(k)<<(4*(a-1));if(b)row^=U128(k)<<(4*(b-1));rows.push_back(row);}}int r=rank128(rows,124),s=rank128(rows,125);int rr=(i==2||i==6)?119:118,ss=(i==1||i==3)?118:119;assert(r==rr&&s==ss);printf("arbitrary lift %d rank %d augmented %d\n",i,r,s);}}
uint32_t adjA[32],adjC[32],nonA[32],nonC[32],usedA,usedC;int P[32],E[32];U nodes,sol,linear;vector<Bas> maps;
uint32_t dom(int u){uint32_t d=~usedC,maybe=0;for(uint32_t M=usedA;M;M&=M-1){int v=__builtin_ctz(M),p=P[v];if(adjA[u]>>v&1)d&=nonC[p];else if(E[v]>=0)d&=adjC[p];else{uint32_t ex=nonC[p];d&=~(maybe&ex);maybe|=ex;}if(!d)return 0;}return d;}
void permute(){nodes++;if(usedA==0xffffffffu){sol++;Bas b;for(int i=0;i<5;i++)b[i]=P[1<<i];for(int a=0;a<32;a++){int p=0;for(int i=0;i<5;i++)if(a>>i&1)p^=b[i];assert(p==P[a]&&E[a]>=0);}linear++;maps.push_back(b);return;}
 int u=-1,best=33;uint32_t d=0;for(uint32_t M=~usedA;M;M&=M-1){int v=__builtin_ctz(M);uint32_t q=dom(v);int n=__builtin_popcount(q);if(!n)return;if(n<best){best=n;u=v;d=q;if(n==1)break;}}
 assert(u>=0);for(uint32_t M=d;M;M&=M-1){int p=__builtin_ctz(M);P[u]=p;int ex=-1;for(uint32_t X=usedA&nonA[u];X;X&=X-1){int v=__builtin_ctz(X);if(nonC[p]>>P[v]&1){assert(ex<0&&E[v]<0);ex=v;}}E[u]=ex;if(ex>=0)E[ex]=u;usedA|=1u<<u;usedC|=1u<<p;permute();usedA^=1u<<u;usedC^=1u<<p;if(ex>=0)E[ex]=-1;E[u]=-1;P[u]=-1;}}
void label_classification(){int k=0;for(int i:{1,2,3,6})for(int j:{1,2,3,6})if(i<=j){uint32_t aS=sing(reps[i]),cS=sing(reps[j]);for(int a=0;a<32;a++){adjA[a]=adjC[a]=0;for(int b=0;b<32;b++){if(aS>>(a^b)&1)adjA[a]|=1u<<b;if(cS>>(a^b)&1)adjC[a]|=1u<<b;}nonA[a]=~(adjA[a]|(1u<<a));nonC[a]=~(adjC[a]|(1u<<a));P[a]=E[a]=-1;}P[0]=0;usedA=usedC=1;nodes=sol=linear=0;maps.clear();permute();printf("arbitrary pair %d %d nodes %llu maps %llu\n",i,j,(unsigned long long)nodes,(unsigned long long)sol);assert(sol==linear);for(auto b:maps){assert(i==1&&k<3&&j==which[k]);assert(b==labels[k]||(k<2&&b==labels[1-k]));k++;}}assert(k==3);}
constexpr int NCORE=1<<19,NV=28;constexpr uint32_t VM=(1u<<NV)-1,RHS=1u<<NV;
M L[64][32],R[64][32];uint64_t tested,passes0,passes,feas,visits[2];vector<uint8_t> good[2];
int cid[32],T0;uint16_t uvbasis[4][32];
U uvproj(U p){U q=0;for(int i=0;i<5;i++)q|=((p>>(9*i))&255)<<(8*i);return q;}
void prep_nonlin(int pair){prepare(pair);vector<U> uv;int n=0;for(int j=0;j<8;j++){auto v=uv;v.push_back(uvproj(bb[pair][j]));if(rankrows(v,40)>n){assert(n<4);uv=v;for(int a=0;a<32;a++)uvbasis[n][a]=basis[j][a];n++;}}assert(n==4);
 for(int j=0;j<8;j++){U sh=0;for(int i=0;i<5;i++){int a=1<<i,w=j<4?1<<j:0,z=j>=4?1<<(j-4):0;sh|=U(mv[A[a]][w]|(mv[C[a]][z]<<4))<<(8*i);}uv.push_back(sh);}assert(rankrows(uv,40)==12);
 T0=0;for(int a=1;a<32;a++)if(rankm[A[a]]==4&&rankm[C[a]]==4){assert(!T0);T0=a;}assert(T0);fill(cid,cid+32,-1);int c=0;for(int a=0;a<32;a++)if(cid[a]<0){cid[a]=cid[a^T0]=c++;}assert(c==16&&cid[0]==0&&cid[T0]==0);printf("pair %d exceptional %d\n",pair,T0);
}
inline bool ins(uint32_t *p,uint32_t row){while(row&VM){int i=31-__builtin_clz(row&VM);if(p[i])row^=p[i];else{p[i]=row;return true;}}return !(row&RHS);}
// Check one full 9x9 witness for each feasible top block and diagonal.
void record(const uint32_t*p0,M B,M U0,M V0,int doffset){feas++;for(int b=doffset==0?1:0;b<2;b++){
 uint32_t p[NV];copy(p0,p0+NV,p);if(!ins(p,(1u<<27)|(b?RHS:0)))continue;
 int free[19],nf=0;for(int j=0;j<19;j++)if(!p[j])free[nf++]=j;
 
 for(int m=0;m<(1<<nf);m++){
  uint32_t x=0;for(int j=0;j<nf;j++)if(m>>j&1)x|=1u<<free[j];for(int j=0;j<19;j++)if(p[j]&&(__builtin_parity(p[j]&x)!=bool(p[j]&RHS)))x|=1u<<j;
  assert(x<NCORE);good[b][x]=1;visits[b]++;
  {uint32_t z=x;for(int j=19;j<NV;j++)if(p[j]&&(__builtin_parity(p[j]&z)!=bool(p[j]&RHS)))z|=1u<<j;assert((z>>27)==unsigned(b));int extra=z>>19;for(int a=0;a<32;a++){int border=base[a]^extra;for(int j=0;j<4;j++)if(x>>j&1)border^=uvbasis[j][a];if(cid[a]&&(x>>(3+cid[a])&1))border^=256;assert(rank9(mat9(A[a]^U0,C[a]^V0,B,border))==9);}}
 }
}}
void scan_nonlin(int pair,int doffset){tested=passes0=passes=feas=0;for(int b=0;b<2;b++){good[b].assign(NCORE,0);visits[b]=0;}int dA0=doffset&15,dC0=doffset>>4;if(doffset)for(int a=0;a<32;a++)assert((da[a]|(dc[a]<<4))!=doffset);
 auto start=chrono::steady_clock::now();for(M B:GL){M Binv=inv[B],BTinv=inv[trans[B]];
 for(int u=0;u<64;u++)for(int a=0;a<32;a++)L[u][a]=prod(Binv,A[a]^ALT[u]^diag(dA0));
 for(int v=0;v<64;v++)for(int a=0;a<32;a++)R[v][a]=prod(BTinv,C[a]^ALT[v]^diag(dC0));
 for(int u=0;u<64;u++)for(int v=0;v<64;v++){
  tested++;M S[32];S[0]=I^prod(R[v][0],L[u][0]);if(rankm[S[0]]<(doffset==0?4:3))continue;passes0++;
  bool ok=true;for(int a=1;a<32;a++){S[a]=I^prod(R[v][a],L[u][a]);if(rankm[S[a]]<3){ok=false;break;}}
  if(!ok)continue;passes++;uint32_t p[NV]={0};
  for(int a=0;a<32;a++){
   bool det=rankm[S[a]]==4;int x,z;
   if(det){int dA=da[a]^dA0,dC=dc[a]^dC0;int y=mv[BTinv][dC]^mv[R[v][a]][mv[Binv][dA]];x=mv[inv[S[a]]][y];z=mv[Binv][dA]^mv[L[u][a]][x];}
   else{x=kern[S[a]];assert(x);z=mv[L[u][a]][x];}
   int h=x|(z<<4),mask=h|(det<<8);uint32_t row=(h<<19)|(uint32_t(det)<<27)|((1^__builtin_parity(mask&base[a]))<<NV);
   for(int j=0;j<4;j++)row|=__builtin_parity(mask&uvbasis[j][a])<<j;
   if(det&&cid[a])row|=1u<<(3+cid[a]);
   if(!ins(p,row)){ok=false;break;}
  }
  if(ok)record(p,B,ALT[u]^diag(dA0),ALT[v]^diag(dC0),doffset);
 }}
 assert(tested==82575360);printf("scan pair %d diag %d tested %llu rank0 %llu rankall %llu feasible %llu sec %.3f\n",pair,doffset,(unsigned long long)tested,(unsigned long long)passes0,(unsigned long long)passes,(unsigned long long)feas,chrono::duration<double>(chrono::steady_clock::now()-start).count());
 for(int b=0;b<2;b++){int cnt=count(good[b].begin(),good[b].end(),1);printf("  diagbit %d compatible cores %d visits %llu\n",b,cnt,(unsigned long long)visits[b]);}fflush(stdout);
}
void run(){init();classify();lift_classification();label_classification();const int ds[3][3]={{0,1,4},{0,2,4},{0,1,2}};const int expect[3][5]={{22514,985,46,2,0},{22514,1041,60,2,0},{23442,1008,54,3,0}};for(int pair=0;pair<3;pair++){prep_nonlin(pair);vector<uint8_t> rem(NCORE,1);int cnt=NCORE,k=0;for(int d:ds[pair]){scan_nonlin(pair,d);for(int b=d==0?1:0;b<2;b++){cnt=0;for(int s=0;s<NCORE;s++){rem[s]&=good[b][s];cnt+=rem[s];}printf("  remaining after diag %d bit %d: %d\n",d,b,cnt);assert(cnt==expect[pair][k++]);}fflush(stdout);}assert(k==5&&cnt==0);}puts("PASS: no binary rank-nine symmetric spread with both projected low pencils additive");}
} // namespace nonlinear
int main(){nonlinear::run();return 0;}
