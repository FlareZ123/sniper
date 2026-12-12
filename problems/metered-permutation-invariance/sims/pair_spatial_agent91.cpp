#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <omp.h>
#include <boost/multiprecision/cpp_int.hpp>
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
// Both input orientations are kept; output is indexed by the departing order.
void transfer(const Coef& c,const int32_t* f0,const int32_t* f1,int32_t* z0,int32_t* z1){int32_t h[16][16];
 auto F=[&](int a,int b){return (a<b?f0:f1)[c.q[a][b]];};
 for(int a=0;a<k;a++){int32_t base=0;for(int b=0;b<k;b++)if(b!=a)base+=c.gp[a][b]*F(a,b);for(int y=0;y<k;y++)if(y!=a){int p=c.prev[a][y];h[y][a]=base+c.gp[a][y]*((p<0?0:F(a,p))-F(a,y));}}
 for(int y=0;y<k;y++){int32_t base=0;for(int a=0;a<k;a++)if(a!=y)base+=c.gp[y][a]*h[y][a];for(int x=0;x<k;x++)if(x!=y){int p=c.prev[y][x];(x<y?z0:z1)[c.q[x][y]]=base+c.gp[y][x]*((p<0?0:h[y][p])-h[y][x]);}}
}
void literal(int C,const Coef& c,const int32_t* f0,const int32_t* f1,int32_t* z0,int32_t* z1){for(int j=0;j<K;j++)for(int s=0;s<2;s++){int p=c.pp[j],x=s?pb[p]:pa[p],y=s?pa[p]:pb[p],O=(FULL^C)|pairs[p];int32_t z=0;for(int a=0;a<n;a++)if(!(O>>a&1)){int O2=(O|(1<<a))^(1<<x),g1=gap(O,a);for(int b=0;b<n;b++)if(!(O2>>b&1)){assert(b!=y);z+=g1*gap(O2,b)*(a<b?f0:f1)[rankpair(C,idx[a][b])];}}(s?z1:z0)[j]=z;}}
void check_transfer(){for(size_t i=0;i<coef.size();i++){const auto& c=coef[i];int32_t f0[120],f1[120],z0[120],z1[120],q0[120],q1[120];for(int a=0;a<K;a++){f0[a]=(719*a+131*i)%317-158;f1[a]=(317*a+79*i)%401-200;}transfer(c,f0,f1,z0,z1);literal(cmasks[i],c,f0,f1,q0,q1);for(int a=0;a<K;a++){assert(z0[a]==q0[a]&&z1[a]==q1[a]);}}fprintf(stderr,"literal ordered fiber PASS\n");}

#ifndef BYTE
using Score=int16_t;
static constexpr int WIDTH=65520;
#else
using Score=uint8_t;
static constexpr int WIDTH=255;
#endif
vector<Score> v;
bool countmode=false;int initialScale;int L,LOW;u64 S[6][17][17],totalStates;int bias=0;
int pc(int m){return __builtin_popcount((unsigned)m);}
bool keep(int p){return bool(pairs[p]&LOW);}
int bits(int m,int a,int b){return pc(m&((1<<b)-1)&~((1<<a)-1));}
void counts(){LOW=(1<<L)-1;for(int l=0;l<=L;l++)for(int h=0;h<=n-L;h++)S[0][l][h]=1;for(int b=1;b<=B;b++)for(int l=0;l<=L;l++)for(int h=0;h<=n-L;h++){if(l>=2)S[b][l][h]+=2ull*choose2(l)*S[b-1][l-2][h];if(l&&h)S[b][l][h]+=2ull*l*h*S[b-1][l-1][h-1];if(h>=2)S[b][l][h]+=1ull*choose2(h)*S[b-1][l][h-2];}totalStates=S[B][L][n-L];fprintf(stderr,"spatial L=%d states=%llu storage=%llu bytes\n",L,(unsigned long long)totalStates,(unsigned long long)(totalStates*sizeof(Score)));}
u64 offset(int mask,int P,int b){int l=pc(mask&LOW),h=pc(mask&~LOW),a=pa[P],z=pb[P],high=mask&~((1<<a)-1),l2=pc(high&LOW),h2=pc(high&~LOW);int cLL=choose2(l)-choose2(l2),cLH=l*h-l2*h2,cHH=choose2(h)-choose2(h2);if(a<L){cLL+=bits(mask&LOW,a+1,z);cLH+=bits(mask&~LOW,a+1,z);}else cHH+=bits(mask&~LOW,a+1,z);u64 r=0;if(cLL)r+=2ull*cLL*S[b][l-2][h];if(cLH)r+=2ull*cLH*S[b][l-1][h-1];if(cHH)r+=1ull*cHH*S[b][l][h-2];return r;}
u64 weightedRank(const int* p){int mask=FULL,fac=1;u64 z=0;for(int i=0;i<B;i++){z+=fac*offset(mask,p[i],B-1-i);if(keep(p[i]))fac*=2;mask^=pairs[p[i]];}return z;}
void fiber(u64 q,int slot,int* p,const Coef*& c,int& C,u64* ranks,int& r,int& j){int tail[16],used=0;decrank(q,B-1,0,tail);r=j=0;for(int i=0;i<B-1;i++){used|=pairs[tail[i]];p[i+(i>=slot)]=tail[i];if(keep(tail[i])){r++;if(i<slot)j++;}}C=FULL^used;c=&coef[cindex[C]];int fac=1,mask=FULL;u64 base=0;for(int i=0;i<slot;i++){base+=fac*offset(mask,p[i],B-1-i);if(keep(p[i]))fac*=2;mask^=pairs[p[i]];}for(int a=0;a<K;a++){int P=c->pp[a],f=fac*(keep(P)?2:1),m=mask^pairs[P];u64 z=base+fac*offset(mask,P,B-1-slot);for(int i=slot+1;i<B;i++){z+=f*offset(m,p[i],B-1-i);if(keep(p[i]))f*=2;m^=pairs[p[i]];}ranks[a]=z;assert(z+f<=totalStates);}}
int get(u64 a){return (int)v[a]+bias;}
void put(u64 a,int x,int newbias){
#ifndef BYTE
 assert(x-newbias>=-32760&&x-newbias<=32760);
#else
 assert(x-newbias>=0&&x-newbias<=255);
#endif
 v[a]=x-newbias;
}
int fl(int x,int d){return x>=0?x/d:-((-x+d-1)/d);}
void initialize_scores(int& mn,int& mx){mn=1000000000;mx=-mn;int lo=min(-sgn*A,sgn*(D*t-A)),hi=max(-sgn*A,sgn*(D*t-A));int scale=countmode?WIDTH/2:WIDTH/(hi-lo);if(countmode){lo=hi=-1;}initialScale=scale;assert(scale>0);
#ifndef BYTE
 bias=(lo+hi)*scale/2;
#else
 bias=lo*scale;
#endif
 v.resize(totalStates);u64 visited=0;
#pragma omp parallel for reduction(min:mn) reduction(max:mx) reduction(+:visited) schedule(static)
 for(u64 q=0;q<NT;q++){int p[16],C,r,j;const Coef* c;u64 ranks[120];fiber(q,B-1,p,c,C,ranks,r,j);for(int a=0;a<K;a++){int O=(FULL^C)|pairs[c->pp[a]],h=countmode?-scale:sgn*(D*r0(O)-A)*scale,m=1<<(r+keep(c->pp[a]));mn=min(mn,h);mx=max(mx,h);for(int s=0;s<m;s++)put(ranks[a]+s,h,bias);visited+=m;}}assert(visited==totalStates);fprintf(stderr,"initial rank coverage PASS, scale %d, bias %d\n",scale,bias);}
// Compute weights grouped by retained PHYSICAL orientation bits, regardless of
// the current chronological oldest slot. Each hidden pair contributes sum.
void weights(int* p,int oldest,u64* w0,u64* w1,int R0){int Oall=0;for(int i=0;i<B;i++)Oall|=pairs[p[i]];fill(w1,w1+R0,0);for(int x=-1;x<n;x++){if(x>=0&&(Oall>>x&1))continue;int O=x<0?0:1<<x,a[16],b[16];for(int j=0;j<B;j++){int i=(oldest+j)%B,P=p[i];size_t z=(size_t)O*np+P;a[i]=pw0[z];b[i]=pw1[z];O|=pairs[P];}u64 u[32];u[0]=1;int m=1;for(int i=0;i<B;i++)if(keep(p[i])){for(int s=0;s<m;s++){u[s+m]=u[s]*b[i];u[s]*=a[i];}m*=2;}else for(int s=0;s<m;s++)u[s]*=a[i]+b[i];assert(m==R0);if(x<0)copy(u,u+m,w0);else for(int s=0;s<m;s++)w1[s]+=u[s];}}
void pass(int slot,int d,int newbias,bool dot,bool mass,int& mn,int& mx,i128& z0,i128& z1){mn=1000000000;mx=-mn;z0=z1=0;u64 visited=0;
#pragma omp parallel
{int lo=1000000000,hi=-lo;i128 s0=0,s1=0;u64 vv=0;
#pragma omp for schedule(static)
for(u64 q=0;q<NT;q++){int p[16],C,r,j;const Coef* c;u64 ranks[120];fiber(q,slot,p,c,C,ranks,r,j);int32_t f[120][32],out[120][32];int ns[120];bool known[120];for(int a=0;a<K;a++){known[a]=keep(c->pp[a]);ns[a]=1<<(r+known[a]);vv+=ns[a];for(int s=0;s<ns[a];s++)f[a][s]=mass?1:get(ranks[a]+s);if(dot){p[slot]=c->pp[a];u64 w0[32],w1[32];weights(p,(slot+1)%B,w0,w1,ns[a]);for(int s=0;s<ns[a];s++){s0+=(i128)w0[s]*f[a][s];s1+=(i128)w1[s]*f[a][s];}}}
 if(!d)continue;int mask=(1<<j)-1;for(int s=0;s<(1<<r);s++){int i0=(s&mask)|((s&~mask)<<1),i1=i0+(1<<j);int32_t f0[120],f1[120],z0[120],z1[120];for(int a=0;a<K;a++){f0[a]=f[a][known[a]?i0:s];f1[a]=f[a][known[a]?i1:s];}transfer(*c,f0,f1,z0,z1);for(int a=0;a<K;a++)if(known[a]){out[a][i0]=fl(z0[a],d);out[a][i1]=fl(z1[a],d);}else out[a][s]=fl(min(z0[a],z1[a]),d);}
 for(int a=0;a<K;a++)for(int s=0;s<ns[a];s++){int x=out[a][s];put(ranks[a]+s,x,newbias);lo=min(lo,x);hi=max(hi,x);}}
#pragma omp critical
{mn=min(mn,lo);mx=max(mx,hi);z0+=s0;z1+=s1;visited+=vv;}}assert(visited==totalStates);}
int main(int argc,char**argv){if(argc<9)return 1;n=atoi(argv[1]);t=atoi(argv[2]);A=atoi(argv[3]);D=atoi(argv[4]);sgn=atoi(argv[5]);H=atoi(argv[6]);L=atoi(argv[7]);int start=atoi(argv[8]);assert(D>0&&A>=0&&A<D*n&&(sgn==1||sgn==-1)&&H>=0&&L>=0&&L<=n);countmode=(argc>10&&string(argv[10])=="count");initialize();counts();if(argc>9)check_transfer();int mn,mx;initialize_scores(mn,mx);int slot=B-1,lo,hi;i128 z0,z1;pass(slot,0,0,true,true,lo,hi,z0,z1);i128 m0=n+1-t,m1=n-t;for(int i=0;i<t-1;i++)m0*=n+1;for(int i=0;i<t;i++)m1*=n+1;assert(m0==z0&&m1==z1);fprintf(stderr,"classical prefix masses PASS\n");
 boost::multiprecision::cpp_int prod=1,dl=1,nl=1;
 for(int h=0;h<=H;h++){// The exact raw row is between n^2*min(mn,0) and n^2*max(mx,0).
 int low=n*n*min(mn,0),high=n*n*max(mx,0),d=max(1,(high-low+WIDTH-2)/(WIDTH-1));int a=fl(low,d),b=fl(high,d);assert(b-a<=WIDTH);int newbias;
#ifndef BYTE
 newbias=(a+b)/2;assert(a-newbias>=-32760&&b-newbias<=32760);
#else
 newbias=a;
#endif
 bool certified=countmode&&h>0&&(-mn)*prod*dl<=initialScale*nl;bool stop=(h==H||(!countmode&&(mn>0||mx<0))||certified),dot=!countmode&&h>=start;pass(slot,stop?0:d,newbias,dot,false,lo,hi,z0,z1);printf("h=%d m=%d min=%d max=%d dot0=",h,t+2*h,mn,mx);if(dot)print128(z0);else printf("NA");printf(" dot1=");if(dot)print128(z1);else printf("NA");printf(" divisor=%d block_cert=%d\n",d,(int)certified);fflush(stdout);if(stop)break;prod*=d;dl*=D*D;nl*=(D*n-A)*(D*n-A);mn=lo;mx=hi;bias=newbias;slot=(slot+B-1)%B;}}
