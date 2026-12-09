// Exact n=10 binary trace quotient restricted frontier via GF(32) block interpolation.
// g++ -std=c++17 -O3 -march=native -fopenmp fiber10_sparse.cpp -o fiber10_sparse
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <omp.h>
using U=uint32_t;using W=uint64_t;
constexpr int N=33,Q=32,F=1024,NT=1<<20;
int kmul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&F)a^=0x409;}return c;}
int kpow(int a,int b){int c=1;while(b){if(b&1)c=kmul(c,a);a=kmul(a,a);b>>=1;}return c;}
int tr(int a){int r=0;for(int i=0;i<10;i++){r^=a;a=kmul(a,a);}assert(r==0||r==1);return r;}
int R(int a){return a^kpow(a,32);}
int E[32],ecode[F],em[32][32],ei[32],et[32],ep[32][31],h[N];int theta=2;
void initfield(){bool seen[F]={};int z=1;for(int i=0;i<F-1;i++){assert(z&&!seen[z]);seen[z]=true;z=kmul(z,2);}assert(z==1);int a=0;for(int x=2;x<F;x++)if(kpow(x,5)==(kpow(x,2)^1)){a=x;break;}assert(a&&kpow(a,32)==a);std::fill(ecode,ecode+F,-1);for(int i=0;i<32;i++){z=0;for(int j=0;j<5;j++)if(i>>j&1)z^=kpow(a,j);assert(ecode[z]<0);E[i]=z;ecode[z]=i;}assert(ecode[theta]<0);for(int i=0;i<32;i++){for(int j=0;j<32;j++){em[i][j]=ecode[kmul(E[i],E[j])];assert(em[i][j]>=0);}ep[i][0]=1;for(int j=1;j<31;j++)ep[i][j]=em[i][ep[i][j-1]];if(i){ei[i]=ep[i][30];assert(em[i][ei[i]]==1);}int r=E[i];for(int j=1;j<5;j++)r^=kpow(E[i],1<<j);assert(r==0||r==1);et[i]=r;}for(int i=0;i<N;i++)h[i]=kpow(2,31*i);assert(h[1]!=1&&kpow(h[1],33)==1);}
int M[4][N][4];
using Pos=std::array<int,4>;using Tup=std::array<U,4>;
struct Interp{Pos p;int a[4][4][4]={};int L[N][4][4]={};};
// a[residue][coefficient][anchor] maps anchor values to the four E coefficients.
Interp interpolate(Pos p){Interp r;r.p=p;for(int j=0;j<4;j++){int A[4][8]={};for(int i=0;i<4;i++){for(int k=0;k<4;k++)A[i][k]=M[j][p[i]][k];A[i][4+i]=1;}for(int k=0;k<4;k++){int i=k;while(i<4&&!A[i][k])i++;assert(i<4);for(int l=0;l<8;l++)std::swap(A[i][l],A[k][l]);int d=ei[A[k][k]];for(int l=0;l<8;l++)A[k][l]=em[d][A[k][l]];for(int i=0;i<4;i++)if(i!=k){int d=A[i][k];for(int l=0;l<8;l++)A[i][l]^=em[d][A[k][l]];}}for(int i=0;i<4;i++)for(int k=0;k<4;k++){assert(A[i][k]==(i==k));r.a[j][i][k]=A[i][4+k];}for(int i=0;i<N;i++)for(int k=0;k<4;k++){int d=0;for(int l=0;l<4;l++)d^=em[M[j][i][l]][r.a[j][l][k]];r.L[i][j][k]=d;}for(int i=0;i<4;i++)for(int k=0;k<4;k++)assert(r.L[p[i]][j][k]==(i==k));}return r;}
void initouter(){for(int j=0;j<4;j++)for(int i=0;i<N;i++)for(int k=0;k<4;k++){int d=j+1+(k>=2?5:0);M[j][i][k]=ecode[R(kmul((k&1)?theta:1,kpow(h[i],(1<<d)-1)))];assert(M[j][i][k]>=0);}int n=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){interpolate({a,b,c,d});n++;}assert(n==40920);std::cout<<"MDS all 4*"<<n<<" four-row minors PASS\n";}
uint8_t G[NT],wt[NT];std::array<std::vector<U>,16> bywt,reps;
U scaled(U u,int y){U v=0;for(int j=0;j<4;j++)v|=U(em[(u>>(5*j))&31][ep[y][(1<<(j+1))-1]])<<(5*j);return v;}
int support(U a){int s=0;for(int j=0;j<4;j++)if((a>>(5*j))&31)s|=1<<j;return s;}
void initlocal(){U row[20]={};for(int j=0;j<4;j++)for(int b=0;b<5;b++)for(int y=1;y<32;y++)if(et[em[1<<b][ep[y][(1<<(j+1))-1]]])row[5*j+b]|=U(1)<<(y-1);U v=0;int sm[16];std::fill(sm,sm+16,31);for(U i=0;i<NT;i++){if(i)v^=row[__builtin_ctz(i)];U a=i^(i>>1);int g=__builtin_popcount(v);assert(!(g&1));G[a]=g;wt[a]=std::min(g,31-g);bywt[wt[a]].push_back(a);sm[support(a)]=std::min(sm[support(a)],int(wt[a]));}assert(bywt[0].size()==1&&bywt[0][0]==0);for(int w=1;w<=15;w++)for(U a:bywt[w]){bool is=true;for(int y=2;y<32&&is;y++)if(scaled(a,y)<a)is=false;if(is)reps[w].push_back(a);}for(int w=1;w<=15;w++)assert(bywt[w].size()==31*reps[w].size());assert(bywt[5].size()==217&&bywt[6].size()==837&&bywt[7].size()==2325&&bywt[8].size()==7595);for(int s=1;s<16;s++)if(__builtin_popcount((unsigned)s)<=2)assert(sm[s]>=10);for(int s=1;s<16;s++)if((s&2)==0|| (s&8)==0){for(int w=1;w<=7;w++)for(U a:bywt[w])if(support(a)==s){if((s&2)==0){assert(w==6&&s==13);int y=ei[a&31];assert(scaled(a,y)==(1u|(1u<<10)|(1u<<15)));}if((s&8)==0){assert(w==5&&s==7);int y=ei[a&31];assert(scaled(a,y)==(1u|(1u<<5)|(1u<<10)));}}}std::cout<<"local exact spectrum, missing-residue minima and scale orbits PASS\n";}
W cword[2048];
void initc(){W row[11]={};row[0]=(W(1)<<33)-1;for(int j=0;j<10;j++)for(int i=0;i<N;i++)if(tr(kmul(1<<j,kpow(h[i],31))))row[j+1]|=W(1)<<i;int mn=33;for(int a=1;a<2048;a++){cword[a]=cword[a&(a-1)]^row[__builtin_ctz(a)];mn=std::min(mn,__builtin_popcountll(cword[a]));}std::vector<W> v(cword,cword+2048);std::sort(v.begin(),v.end());assert(std::adjacent_find(v.begin(),v.end())==v.end());assert(31*mn>240);std::cout<<"parity-only minimum blocks="<<mn<<"\n";}
std::atomic<W> pairs{0},relhits{0},hits{0};std::atomic<int> best{241};int target=240;
U contribution(const Interp&r,int i,int k,U u){U v=0;for(int j=0;j<4;j++)v|=U(em[r.L[i][j][k]][(u>>(5*j))&31])<<(5*j);return v;}
void check(const Interp&r,Tup a,int rwt){int g[N];int sum=0;for(int i=0;i<N;i++){U u=0;for(int k=0;k<4;k++)u^=contribution(r,i,k,a[k]);g[i]=G[u];sum+=wt[u];}assert(sum==rwt);int mb=target+1,cb=0;for(int c=0;c<2048;c++){int w=0;for(int i=0;i<N;i++){w+=(cword[c]>>i&1)?31-g[i]:g[i];if(w>target)break;}if(w<=target){hits++;if(w<mb){mb=w;cb=c;}}}if(mb<=target){int aa[10]={};for(int j=0;j<4;j++){int v[4]={};for(int i=0;i<4;i++)for(int k=0;k<4;k++)v[i]^=em[r.a[j][i][k]][(a[k]>>(5*j))&31];aa[j+1]=E[v[0]]^kmul(theta,E[v[1]]);aa[j+6]=E[v[2]]^kmul(theta,E[v[3]]);}aa[5]=cb>>1;int w=0;for(int x=1;x<F;x++){int z=cb&1;for(int d=1;d<10;d++)z^=tr(kmul(aa[d],kpow(x,(1<<d)-1)));w+=z;}assert(w==mb);int old=best.load();while(w<old&&!best.compare_exchange_weak(old,w)){}
#pragma omp critical
{std::cout<<"HIT weight="<<w<<" relaxed="<<rwt<<" coeff="<<(cb&1);for(int d=1;d<10;d++)std::cout<<","<<aa[d];std::cout<<" anchors=";for(int k=0;k<4;k++)std::cout<<r.p[k]<<":"<<a[k]<<",";std::cout<<"\n";std::cout.flush();}}}
struct Data{std::vector<std::array<U,N>> v;const std::vector<U>*list;void init(const Interp&r,int k,const std::vector<U>&a){list=&a;v.resize(a.size());for(int j=0;j<(int)a.size();j++)for(int i=0;i<N;i++)v[j][i]=contribution(r,i,k,a[j]);}};
// Exact evaluation for two nonzero/free anchors; used in all large cases.
W pairpattern(Pos p,const std::vector<U>&A,const std::vector<U>&B){Interp r=interpolate(p);Data a,b;a.init(r,0,A);b.init(r,1,B);W n=0;for(int i=0;i<(int)A.size();i++){const auto&u=a.v[i];for(int j=0;j<(int)B.size();j++){const auto&v=b.v[j];int w=0;for(int k=0;k<N;k++){w+=wt[u[k]^v[k]];if(w>target)break;}n++;if(w<=target){relhits++;check(r,{A[i],B[j],0,0},w);}}}return n;}
W onepattern(Pos p,const std::vector<U>&A){Interp r=interpolate(p);Data a;a.init(r,0,A);W n=0;for(int i=0;i<(int)A.size();i++){int w=0;for(U u:a.v[i]){w+=wt[u];if(w>target)break;}n++;if(w<=target){relhits++;check(r,{A[i],0,0,0},w);}}return n;}
W multpattern(Pos p,const std::vector<U>&A,const std::vector<U>&B,const std::vector<U>&C,const std::vector<U>&D){Interp r=interpolate(p);Data a,b,c,d;a.init(r,0,A);b.init(r,1,B);c.init(r,2,C);d.init(r,3,D);W n=0;for(int i=0;i<(int)A.size();i++)for(int j=0;j<(int)B.size();j++){std::array<U,N> v;for(int h=0;h<N;h++)v[h]=a.v[i][h]^b.v[j][h];for(int k=0;k<(int)C.size();k++){std::array<U,N> u;for(int h=0;h<N;h++)u[h]=v[h]^c.v[k][h];for(int l=0;l<(int)D.size();l++){int w=0;for(int h=0;h<N;h++){w+=wt[u[h]^d.v[l][h]];if(w>target)break;}n++;if(w<=target){relhits++;check(r,{A[i],B[j],C[k],D[l]},w);}}}}return n;}
int mod(int a){a%=33;return a<0?a+33:a;}
// p[0..l-1] interchangeable low anchors, p[l..3] zero anchors (sorted).
// When free=1, last slot is a disposable fourth interpolation position.
bool canonical(Pos p,int l,int free=0){int end=4-free;Pos base=p;if(free)base[3]=0;for(int i=0;i<l;i++)for(int m=1,k=0;k<10;k++,m=m*2%33){Pos a{};for(int j=0;j<end;j++)a[j]=mod((p[j]-p[i])*m);std::sort(a.begin(),a.begin()+l);std::sort(a.begin()+l,a.begin()+end);if(a<base)return false;}return true;}
std::vector<Pos> patterns(int l,int free=0){std::vector<Pos> ps;if(l==1&&free){for(int a=1;a<N;a++)for(int b=a+1;b<N;b++){Pos p={0,a,b,0};if(canonical(p,l,free)){int c=1;while(c==a||c==b)c++;p={0,c,a,b};ps.push_back(p);}}}else if(l==1){for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){Pos p={0,a,b,c};if(canonical(p,l))ps.push_back(p);}}else if(l==2){for(int a=1;a<N;a++)for(int b=1;b<N;b++)if(b!=a)for(int c=b+1;c<N;c++)if(c!=a){Pos p={0,a,b,c};if(canonical(p,l))ps.push_back(p);}}else if(l==3){for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)for(int c=1;c<N;c++)if(c!=a&&c!=b){Pos p={0,a,b,c};if(canonical(p,l))ps.push_back(p);}}else{for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){Pos p={0,a,b,c};if(canonical(p,l))ps.push_back(p);}}return ps;}
std::vector<U> concat(const std::array<std::vector<U>,16>&a,int maxw){std::vector<U> r;for(int w=1;w<=maxw;w++)r.insert(r.end(),a[w].begin(),a[w].end());return r;}
void run(int mode){std::vector<Pos> p;std::vector<U>A,B,C,D;int nz=0;
if(mode==1){p=patterns(1);A=concat(reps,8);nz=1;} // >=3 common zero residue blocks, all supports
if(mode==2){p=patterns(2);A=concat(reps,7);B=concat(bywt,7);nz=2;} // >=2 zero blocks and at least two low blocks
if(mode==3||mode==4){p=patterns(1,1);U a=mode==3?(1u|(1u<<10)|(1u<<15)):(1u|(1u<<5)|(1u<<10));A={a};for(U b=0;b<NT;b++)if(!(b&(31u<<(mode==3?5:15))))B.push_back(b);assert(B.size()==32768);nz=2;} // missing inner/outer, min anchor, two zeros
if(mode==5||mode==6){p=patterns(mode==5?3:4);U a=1u|(1u<<5)|(1u<<10);A={a};for(int y=1;y<32;y++)B.push_back(scaled(a,y));C=B;D=mode==5?std::vector<U>{0}:B;nz=4;} // missing outer, >=3 or >=4 min anchors, one or no zeros
assert(nz);W expected=W(p.size())*A.size()*(nz>=2?B.size():1)*(nz==4?C.size()*D.size():1);pairs=0;relhits=0;hits=0;best=target+1;auto t0=std::chrono::steady_clock::now();std::cout<<"mode="<<mode<<" patterns="<<p.size()<<" lists="<<A.size()<<","<<B.size()<<","<<C.size()<<","<<D.size()<<" expected="<<expected<<"\n";std::cout.flush();
#pragma omp parallel for schedule(dynamic,1)
for(int k=0;k<(int)p.size();k++){W n=nz==1?onepattern(p[k],A):nz==2?pairpattern(p[k],A,B):multpattern(p[k],A,B,C,D);pairs+=n;}
assert(pairs==expected);std::cout<<"COMPLETE mode="<<mode<<" pairs="<<pairs<<" relaxed="<<relhits<<" hits="<<hits<<" best="<<best<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<"\n";}
int main(int argc,char**argv){initfield();initouter();initlocal();initc();int mode=argc>1?atoi(argv[1]):0;target=argc>2?atoi(argv[2]):240;assert(target==240);if(mode)run(mode);else for(int i=1;i<=6;i++)run(i);}
