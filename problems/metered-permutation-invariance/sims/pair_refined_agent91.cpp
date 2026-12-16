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
vector<int16_t> v;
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
void initialize(){FULL=(1<<n)-1;B=t/2;k=n-t+2;K=choose2(k);R=1<<r;assert(n<=16&&t%2==0&&r<B&&k<=16);for(int a=0;a<n;a++)for(int b=a+1;b<n;b++){pa[np]=a;pb[np]=b;pairs[np]=(1<<a)|(1<<b);idx[a][b]=idx[b][a]=np++;}
pr.resize((size_t)(FULL+1)*np,65535);pw.resize((size_t)(FULL+1)*np);pw0.resize(pw.size());pw1.resize(pw.size());unrank.resize((size_t)(FULL+1)*np,255);cindex.resize(FULL+1,-1);
for(int mask=0;mask<=FULL;mask++){int rank=0;for(int p=0;p<np;p++)if((pairs[p]&mask)==pairs[p]){pr[(size_t)mask*np+p]=rank;unrank[(size_t)mask*np+rank]=p;rank++;int O=FULL^mask;size_t z=(size_t)O*np+p;pw0[z]=gap(O,pa[p])*gap(O|(1<<pa[p]),pb[p]);pw1[z]=gap(O,pb[p])*gap(O|(1<<pb[p]),pa[p]);pw[z]=pw0[z]+pw1[z];}if(__builtin_popcount((unsigned)mask)==k){cindex[mask]=cmasks.size();cmasks.push_back(mask);}}
coef.resize(cmasks.size());for(size_t z=0;z<cmasks.size();z++){int C=cmasks[z],j0=0;auto& c=coef[z];int* x=c.x;for(int i=0;i<n;i++)if(C>>i&1)x[j0++]=i;for(int i=0;i<k;i++)c.g[i]=(i+1<k?x[i+1]:n)-x[i];for(int i=0;i<k;i++){for(int j=0;j<k;j++){c.gp[i][j]=(j+1==i? (i+1<k?x[i+1]:n)-x[j]:c.g[j]);c.prev[i][j]=j-1-(j-1==i);if(i!=j)c.q[i][j]=rankpair(C,idx[x[i]][x[j]]);else c.q[i][j]=-1;}}for(int p=0;p<K;p++){int P=c.pp[p]=unrank[(size_t)C*np+p];c.tailweight[0][p]=weightpair(FULL^C,P);for(int i=0;i<k;i++)c.tailweight[i+1][p]=(pairs[P]>>x[i]&1)?0:weightpair((FULL^C)|(1<<x[i]),P);}}
N=1;for(int i=B-1;i>=0;i--){stride[i]=N;N*=choose2(n-2*i);}NT=N/K;for(int i=0;i<B-1;i++)stail[i]=stride[i]/K;assert(N<UINT32_MAX);fprintf(stderr,"n=%d t=%d r=%d base=%llu states=%llu fibers=%llu K=%d\n",n,t,r,(unsigned long long)N,(unsigned long long)(N*R),(unsigned long long)NT,K);
v.resize(N*R);
#pragma omp parallel for schedule(static)
for(u64 q=0;q<NT;q++){int p[16],used=0;decrank(q,B-1,0,p);for(int i=0;i<B-1;i++)used|=pairs[p[i]];int C=FULL^used;const auto& c=coef[cindex[C]];for(int a=0;a<K;a++){int h=r0(used|pairs[c.pp[a]]);for(int s=0;s<R;s++)v[(q*K+a)*R+s]=sgn*(D*h-A);}}
fprintf(stderr,"initial scores prepared\n");}
// exact ordered two-arrival fiber for fixed successor orientation
void transfer(const Coef& c,const int32_t* f,int32_t* out){int32_t h[16][16];for(int a=0;a<k;a++){int32_t base=0;for(int b=0;b<k;b++)if(b!=a)base+=c.gp[a][b]*f[c.q[a][b]];for(int y=0;y<k;y++)if(y!=a){int p=c.prev[a][y];h[y][a]=base+c.gp[a][y]*((p<0?0:f[c.q[a][p]])-f[c.q[a][y]]);}}
for(int y=0;y<k;y++){int32_t base=0;for(int a=0;a<k;a++)if(a!=y)base+=c.gp[y][a]*h[y][a];for(int x=0;x<k;x++)if(x!=y){int p=c.prev[y][x];int32_t z=base+c.gp[y][x]*((p<0?0:h[y][p])-h[y][x]);int q=c.q[x][y];out[2*q+(x>y)]=z;}}}
void literal(int C,const Coef& c,const int32_t* f,int32_t* out){for(int z=0;z<K;z++){int p=c.pp[z];int x=pa[p],y=pb[p];auto row=[&](int a,int b){int m=FULL^C;int O=m|(1<<a)|(1<<b);int32_t s=0;for(int i=0;i<n;i++)if(!(O>>i&1)){int g1=gap(O,i), O2=(O|(1<<i))^(1<<a);for(int j=0;j<n;j++)if(!(O2>>j&1)){int g2=gap(O2,j);s+=g1*g2*f[rankpair(C,idx[i][j])];}}return s;};out[2*z]=row(x,y);out[2*z+1]=row(y,x);}}
int32_t fl(int32_t x,int32_t div){return x>=0?x/div:-((-x+div-1)/div);}
// Fix all physical slots except the slot to be replaced. The resulting fiber is disjoint.
// The successor has oldest=(slot+1)%B; the predecessor has oldest=slot.
void fiber(u64 q,int slot,int* p,const Coef*& c,int& C,u64* ranks){
 int tail[16],used=0;decrank(q,B-1,0,tail);for(int i=0;i<B-1;i++){used|=pairs[tail[i]];p[i+(i>=slot)]=tail[i];}C=FULL^used;c=&coef[cindex[C]];u64 base=0;used=0;
 for(int i=0;i<slot;i++){base+=stride[i]*rankpair(FULL^used,p[i]);used|=pairs[p[i]];}
 for(int a=0;a<K;a++){int P=c->pp[a];int u=used|pairs[P];u64 z=base+stride[slot]*rankpair(FULL^used,P);for(int i=slot+1;i<B;i++){z+=stride[i]*rankpair(FULL^u,p[i]);u|=pairs[p[i]];}ranks[a]=z*R;}
}
void dotfiber(const Coef& c,const int* p,int slot,const int32_t f[16][120],i128& z0,i128& z1){
 int hist[16];for(int i=0;i<B-1;i++)hist[i]=p[(slot+1+i)%B];
 for(int j=0;j<=k;j++){int O=j?(1<<c.x[j-1]):0;u32 u[16];u[0]=1;int m=1;for(int i=0;i<B-1;i++){size_t z=(size_t)O*np+hist[i];int a=pw0[z],b=pw1[z];if(i<r){for(int s=0;s<m;s++){u[s+m]=u[s]*b;u[s]*=a;}m*=2;}else for(int s=0;s<m;s++)u[s]*=a+b;O|=pairs[hist[i]];}
 for(int s=0;s<R;s++){i64 zz=0;for(int a=0;a<K;a++)zz+=(i64)f[s][a]*c.tailweight[j][a];if(j==0)z0+=(i128)u[s]*zz;else z1+=(i128)u[s]*zz;}}
}
void pass(int slot,int div,bool dot,bool mass,int& mn,int& mx,i128& z0,i128& z1){mn=32767;mx=-32768;z0=z1=0;
#pragma omp parallel
{int lo=32767,hi=-32768;i128 s0=0,s1=0;
#pragma omp for schedule(static)
for(u64 q=0;q<NT;q++){int p[16],C;const Coef* c;u64 ranks[120];fiber(q,slot,p,c,C,ranks);int32_t f[16][120],z[16][240];for(int a=0;a<K;a++)for(int s=0;s<R;s++)f[s][a]=mass?1:v[ranks[a]+s];if(dot)dotfiber(*c,p,slot,f,s0,s1);if(!div)continue;
 for(int s=0;s<R;s++)transfer(*c,f[s],z[s]);for(int a=0;a<K;a++)for(int s=0;s<R;s++){int y=fl(min(z[s>>1][2*a+(s&1)],z[(s>>1)+(R>>1)][2*a+(s&1)]),div);assert(abs(y)<=32760);v[ranks[a]+s]=y;lo=min(lo,y);hi=max(hi,y);}}
#pragma omp critical
{mn=min(mn,lo);mx=max(mx,hi);z0+=s0;z1+=s1;}}}
int main(int argc,char**argv){if(argc<8)return 1;n=atoi(argv[1]);t=atoi(argv[2]);A=atoi(argv[3]);D=atoi(argv[4]);sgn=atoi(argv[5]);H=atoi(argv[6]);r=atoi(argv[7]);assert(r>=1&&r<=4);initialize();int cap=32760;int scale=cap/(max(abs(A),abs(D*t-A)));for(auto& x:v)x*=scale;const bool check=(argc>8);if(check){for(size_t z=0;z<coef.size();z++){int32_t f[120],a[240],b[240];for(int i=0;i<K;i++)f[i]=(i*719+z*131)%317-158;transfer(coef[z],f,a);literal(cmasks[z],coef[z],f,b);for(int i=0;i<2*K;i++)assert(a[i]==b[i]);}fprintf(stderr,"literal ordered fibers PASS\n");}
int mn=min(sgn*(-A),sgn*(D*t-A))*scale,mx=max(sgn*(-A),sgn*(D*t-A))*scale,slot=B-1;
i128 W0,W1;int tmp0,tmp1;pass(slot,0,true,true,tmp0,tmp1,W0,W1);i128 expected0=n+1-t,expected1=n-t;for(int i=0;i<t-1;i++)expected0*=n+1;for(int i=0;i<t;i++)expected1*=n+1;assert(W0==expected0&&W1==expected1);fprintf(stderr,"prefix masses PASS\n");
for(int h=0;h<=H;h++){int ma=max(abs(mn),abs(mx));int div=max(1,(n*n*ma+cap-1)/cap);bool stop=(mn>0||h==H||mx<0);bool dot=(h>=max(0,(21-t)/2)||check);i128 z0=0,z1=0;int lo,hi;pass(slot,stop?0:div,dot,false,lo,hi,z0,z1);
printf("h=%d m=%d min=%d max=%d dot0=",h,t+2*h,mn,mx);if(dot)print128(z0);else printf("NA");printf(" dot1=");if(dot)print128(z1);else printf("NA");printf("\n");fflush(stdout);if(stop)break;mn=lo;mx=hi;slot=(slot+B-1)%B;}
}
