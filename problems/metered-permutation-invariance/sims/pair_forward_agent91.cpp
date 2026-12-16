#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <omp.h>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using i64=int64_t;using i128=__int128_t;
int n,t,B,k,K,FULL,A,D,sgn,H,r,R;u64 N,NT;int pairs[256], pa[256],pb[256],np,idx[24][24];
vector<uint16_t> pr,pw,pw0,pw1;vector<int> cindex;vector<uint16_t> cmasks;

u64 stride[16],stail[16];int choose2(int z){return z*(z-1)/2;}
int gap(int mask,int x){int hi=(FULL^mask)&~((1<<(x+1))-1);return (hi?__builtin_ctz((unsigned)hi):n)-x;}
int rankpair(int mask,int p){return pr[(size_t)mask*np+p];}
int weightpair(int mask,int p){return pw[(size_t)mask*np+p];}
int r0(int mask){return __builtin_ctz((unsigned)(FULL^mask));}
void print128(i128 z){if(z<0){putchar('-');z=-z;}char s[60];int i=0;do{s[i++]='0'+z%10;z/=10;}while(z);while(i)putchar(s[--i]);}
u64 rankstate(const int* p){u64 z=0;int used=0;for(int i=0;i<B;i++){z+=stride[i]*rankpair(FULL^used,p[i]);used|=pairs[p[i]];}return z;}
vector<uint8_t> unrank;
void decrank(u64 z,int ell,int used,int*out){const u64* st=(ell==B?stride:stail);for(int i=0;i<ell;i++){int d=z/st[i];z%=st[i];int mask=FULL^used;int p=unrank[(size_t)mask*np+d];out[i]=p;used|=pairs[p];}}
struct Coef{int g[16];int gp[16][16];int prev[16][16];int q[16][16];int pp[120];int x[16];uint16_t tailweight[17][120];};
vector<Coef> coef;
void initialize(){FULL=(1<<n)-1;B=t/2;k=n-t+2;K=choose2(k);R=1<<B;assert(n<=16&&t>0&&t<n&&t<=10&&t%2==0&&k<=16);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){pa[np]=a;pb[np]=b;pairs[np]=(1<<a)|(1<<b);idx[a][b]=idx[b][a]=np++;}
pr.resize((size_t)(FULL+1)*np,65535);pw.resize((size_t)(FULL+1)*np);pw0.resize(pw.size());pw1.resize(pw.size());unrank.resize((size_t)(FULL+1)*np,255);cindex.resize(FULL+1,-1);
for(int mask=0;mask<=FULL;mask++){int rank=0;for(int p=0;p<np;p++)if((pairs[p]&mask)==pairs[p]){pr[(size_t)mask*np+p]=rank;unrank[(size_t)mask*np+rank]=p;rank++;int O=FULL^mask;size_t z=(size_t)O*np+p;pw0[z]=gap(O,pa[p])*gap(O|(1<<pa[p]),pb[p]);pw1[z]=gap(O,pb[p])*gap(O|(1<<pb[p]),pa[p]);pw[z]=pw0[z]+pw1[z];}if(__builtin_popcount((unsigned)mask)==k){cindex[mask]=cmasks.size();cmasks.push_back(mask);}}
coef.resize(cmasks.size());for(size_t z=0;z<cmasks.size();z++){int C=cmasks[z],j0=0;auto& c=coef[z];int* x=c.x;for(int i=0;i<n;i++)if(C>>i&1)x[j0++]=i;for(int i=0;i<k;i++)c.g[i]=(i+1<k?x[i+1]:n)-x[i];for(int i=0;i<k;i++){for(int j=0;j<k;j++){c.gp[i][j]=(j+1==i? (i+1<k?x[i+1]:n)-x[j]:c.g[j]);c.prev[i][j]=j-1-(j-1==i);if(i!=j)c.q[i][j]=rankpair(C,idx[x[i]][x[j]]);else c.q[i][j]=-1;}}for(int p=0;p<K;p++){int P=c.pp[p]=unrank[(size_t)C*np+p];c.tailweight[0][p]=weightpair(FULL^C,P);for(int i=0;i<k;i++)c.tailweight[i+1][p]=(pairs[P]>>x[i]&1)?0:weightpair((FULL^C)|(1<<x[i]),P);}}
N=1;for(int i=B-1;i>=0;i--){stride[i]=N;N*=choose2(n-2*i);}NT=N/K;for(int i=0;i<B-1;i++)stail[i]=stride[i]/K;assert(N<UINT32_MAX);fprintf(stderr,"n=%d t=%d base=%llu full=%llu fibers=%llu K=%d\n",n,t,(unsigned long long)N,(unsigned long long)(N*R),(unsigned long long)NT,K);
}
void fiber(u64 q,int slot,int* p,const Coef*& c,int& C,u64* ranks){
 int tail[16],used=0;decrank(q,B-1,0,tail);for(int i=0;i<B-1;i++){used|=pairs[tail[i]];p[i+(i>=slot)]=tail[i];}C=FULL^used;c=&coef[cindex[C]];u64 base=0;used=0;
 for(int i=0;i<slot;i++){base+=stride[i]*rankpair(FULL^used,p[i]);used|=pairs[p[i]];}
 for(int a=0;a<K;a++){int P=c->pp[a];int u=used|pairs[P];u64 z=base+stride[slot]*rankpair(FULL^used,P);for(int i=slot+1;i<B;i++){z+=stride[i]*rankpair(FULL^u,p[i]);u|=pairs[p[i]];}ranks[a]=z;}
}

#ifndef BITS
#define BITS 6
#endif
static_assert(BITS>=4&&BITS<=8);
static constexpr int CAP=(1<<30)-1, CODEMAX=(1<<BITS)-1;
// Exact array of all orderings; only the numerical scores are rounded down.
struct Group {int32_t lo;uint32_t step;uint8_t code[4*BITS];};
vector<Group> v;
int32_t read_code(const Group& g,int s){int b=s*BITS,p=b/8,o=b%8;unsigned c=g.code[p];if(o+BITS>8)c|=unsigned(g.code[p+1])<<8;return (int32_t)((int64_t)g.lo+(int64_t)g.step*((c>>o)&CODEMAX));}
void decode(const Group& g,int32_t* f){for(int s=0;s<R;s++)f[s]=read_code(g,s);}
int32_t fl64(i64 x,i64 div){return x>=0?x/div:-((-x+div-1)/div);}
void encode(Group& g,const int32_t* f,int& mn,int& mx,i128& sum){int lo=f[0],hi=f[0];for(int s=1;s<R;s++){lo=min(lo,f[s]);hi=max(hi,f[s]);}uint32_t step=max<int64_t>(1,((int64_t)hi-lo+CODEMAX-1)/CODEMAX);g.lo=lo;g.step=step;memset(g.code,0,(R*BITS+7)/8);int64_t decoded_sum=0;
 for(int s=0;s<R;s++){unsigned q=((int64_t)f[s]-lo)/step;assert(q<=CODEMAX);int b=s*BITS,p=b/8,o=b%8;g.code[p]|=q<<o;if(o+BITS>8)g.code[p+1]|=q>>(8-o);decoded_sum+=(int64_t)lo+(int64_t)step*q;}
 mn=min(mn,lo);mx=max<int64_t>(mx,(int64_t)lo+((int64_t)hi-lo)/step*step);sum+=decoded_sum;
}
// x,y are the two oldest cars; a,b are the two new cars. All four indices
// refer to C, complement of the other occupied positions. x may equal b.
// First transpose the single-vacancy deletion matrix in C\\{y}, then C\\{a}.
void transfer(const Coef& c,const int32_t* f0,const int32_t* f1,i64* z0,i64* z1){i64 h[16][16];
 for(int y=0;y<k;y++){i64 base=0;int32_t in[16];for(int x=0;x<k;x++)if(x!=y){int p=c.q[x][y];base+=in[x]=(x<y?f0[p]:f1[p]);}
  for(int a=0;a<k;a++)if(a!=y){int next=a+1+(a+1==y);h[a][y]=(i64)c.gp[y][a]*(base-in[a])+(next<k?(i64)c.gp[y][next]*in[next]:0);}}
 for(int a=0;a<k;a++){i64 base=0;for(int y=0;y<k;y++)if(y!=a)base+=h[a][y];
  for(int b=0;b<k;b++)if(b!=a){int next=b+1+(b+1==a);i64 z=(i64)c.gp[a][b]*(base-h[a][b])+(next<k?(i64)c.gp[a][next]*h[a][next]:0);(a<b?z0:z1)[c.q[a][b]]=z;}}
}
void literal(int C,const Coef& c,const int32_t* f0,const int32_t* f1,i64* z0,i64* z1){fill(z0,z0+K,0);fill(z1,z1+K,0);for(int j=0;j<K;j++)for(int s=0;s<2;s++){int p=c.pp[j],x=s?pb[p]:pa[p],y=s?pa[p]:pb[p],O=(FULL^C)|pairs[p];i64 w=s?f1[j]:f0[j];for(int a=0;a<n;a++)if(!(O>>a&1)){int O2=(O|(1<<a))^(1<<x),g1=gap(O,a);for(int b=0;b<n;b++)if(!(O2>>b&1)){assert(b!=y);(a<b?z0:z1)[rankpair(C,idx[a][b])]+=w*g1*gap(O2,b);}}}}
int check_transfer(bool check){int d=1;for(size_t i=0;i<coef.size();i++){const auto& c=coef[i];int32_t f0[120],f1[120];i64 z0[120],z1[120],q0[120],q1[120];fill(f0,f0+K,1);fill(f1,f1+K,1);transfer(c,f0,f1,z0,z1);for(int a=0;a<K;a++)d=max<int64_t>(d,max(z0[a],z1[a]));if(check){for(int a=0;a<K;a++){f0[a]=(719*a+131*i)%317-158;f1[a]=(317*a+79*i)%401-200;}transfer(c,f0,f1,z0,z1);literal(cmasks[i],c,f0,f1,q0,q1);for(int a=0;a<K;a++){assert(z0[a]==q0[a]&&z1[a]==q1[a]);}}}fprintf(stderr,"exact max two-step column sum %d; literal %s\\n",d,check?"PASS":"not requested");return d;}
// For each full projected group, compute exact w_t and w_{t+1}. The latter
// is a sum over the single additional first car, which has departed.
void prefix_weights(const int* p,u64* w0,u64* w1){int occ=0;for(int i=0;i<B;i++)occ|=pairs[p[i]];fill(w1,w1+R,0);for(int j=-1;j<n;j++){if(j>=0&&(occ>>j&1))continue;int O=j<0?0:1<<j;u64 u[32];u[0]=1;int m=1;for(int i=0;i<B;i++){size_t z=(size_t)O*np+p[i];int a=pw0[z],b=pw1[z];for(int s=0;s<m;s++){u[s+m]=u[s]*b;u[s]*=a;}m*=2;O|=pairs[p[i]];}if(j<0)copy(u,u+R,w0);else for(int s=0;s<R;s++)w1[s]+=u[s];}}
void init_scores(int& mn,int& mx,i128& total,i128& weighted){mn=CAP;mx=-CAP;total=weighted=0;i128 mass0=0,mass1=0;u64 fac=1;for(int j=2;j<=t;j++)fac*=j;u64 rawbound=(u64)(D*n-A)*fac+(u64)D*(n-t)*fac*(t+1);i64 d=max<u64>(1,(rawbound+CAP-1)/CAP);fprintf(stderr,"initial integer divisor %lld, score storage %llu bytes\\n",(long long)d,(unsigned long long)(N*sizeof(Group)));v.resize(N);
#pragma omp parallel
{int lo=CAP,hi=-CAP;i128 sum=0,ws=0,m0=0,m1=0;
#pragma omp for schedule(static)
for(u64 q=0;q<N;q++){int p[16],O=0;decrank(q,B,0,p);for(int i=0;i<B;i++)O|=pairs[p[i]];u64 w0[32],w1[32];prefix_weights(p,w0,w1);int32_t f[32];for(int s=0;s<R;s++){m0+=w0[s];m1+=w1[s];i64 x=(i64)sgn*((i64)(D*n-A)*w0[s]-(i64)D*w1[s]);f[s]=fl64(x,d);assert(abs(f[s])<=CAP);}i128 subtotal=0;encode(v[q],f,lo,hi,subtotal);sum+=subtotal;ws+=subtotal*(n-r0(O));}
#pragma omp critical
{mn=min(mn,lo);mx=max(mx,hi);total+=sum;weighted+=ws;mass0+=m0;mass1+=m1;}}
i128 m0=n+1-t,m1=n-t;for(int i=0;i<t-1;i++)m0*=n+1;for(int i=0;i<t;i++)m1*=n+1;assert(m0==mass0&&m1==mass1);fprintf(stderr,"exact classical prefix masses PASS\\n");}
void pass(int slot,i64 scale,int div,int& mn,int& mx,i128& total,i128& weighted){mn=CAP;mx=-CAP;total=weighted=0;
#pragma omp parallel
{int lo=CAP,hi=-CAP;i128 sum=0,ws=0;
#pragma omp for schedule(static)
for(u64 q=0;q<NT;q++){int p[16],C;const Coef* c;u64 ranks[120];fiber(q,slot,p,c,C,ranks);int32_t f[120][32],out[120][32];for(int a=0;a<K;a++)decode(v[ranks[a]],f[a]);for(int s=0;s<R/2;s++){int32_t f0[120],f1[120];i64 z0[120],z1[120];for(int a=0;a<K;a++){f0[a]=f[a][2*s];f1[a]=f[a][2*s+1];}transfer(*c,f0,f1,z0,z1);for(int a=0;a<K;a++){out[a][s]=fl64(scale*z0[a],div);out[a][s+R/2]=fl64(scale*z1[a],div);}}
 for(int a=0;a<K;a++){i128 subtotal=0;encode(v[ranks[a]],out[a],lo,hi,subtotal);sum+=subtotal;int O=(FULL^C)|pairs[c->pp[a]];ws+=subtotal*(n-r0(O));}}
#pragma omp critical
{mn=min(mn,lo);mx=max(mx,hi);total+=sum;weighted+=ws;}}
}
int main(int argc,char** argv){if(argc<7)return 1;n=atoi(argv[1]);t=atoi(argv[2]);A=atoi(argv[3]);D=atoi(argv[4]);sgn=atoi(argv[5]);H=atoi(argv[6]);assert(D>0&&D<=100000&&A>=0&&A<D*n&&(sgn==1||sgn==-1)&&H>=0);initialize();int div=check_transfer(argc>7);int mn,mx;i128 total,weighted;init_scores(mn,mx,total,weighted);for(int h=0;h<=H;h++){printf("h=%d m=%d min=%d max=%d sum0=",h,t+2*h,mn,mx);print128(total);printf(" sum1=");print128(weighted);printf("\\n");fflush(stdout);if(h==H||(mn>=0&&total>0)||mx<0)break;i64 E=max(abs(mn),abs(mx)),scale=1;if(E==0)break;while(E*scale*2<=CAP)scale*=2;pass(h%B,scale,div,mn,mx,total,weighted);}}
