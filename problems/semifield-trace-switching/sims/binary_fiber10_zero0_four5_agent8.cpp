#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U=uint32_t;using W=uint64_t;
constexpr int N=33,F=1024,NT=1<<20;
int kmul(int a,int b){int c=0;while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&F)a^=0x409;}return c;}
int kpow(int a,int b){int c=1;while(b){if(b&1)c=kmul(c,a);a=kmul(a,a);b>>=1;}return c;}
int tr(int a){int r=0;for(int i=0;i<10;i++){r^=a;a=kmul(a,a);}assert(r==0||r==1);return r;}
int E[32],ecode[F],em[32][32],ei[32],et[32],ep[32][31],h[N];int theta=2;
void initfield(){bool seen[F]={};int z=1;for(int i=0;i<F-1;i++){assert(z&&!seen[z]);seen[z]=true;z=kmul(z,2);}assert(z==1);int a=0;for(int x=2;x<F;x++)if(kpow(x,5)==(kpow(x,2)^1)){a=x;break;}assert(a&&kpow(a,32)==a);std::fill(ecode,ecode+F,-1);for(int i=0;i<32;i++){z=0;for(int j=0;j<5;j++)if(i>>j&1)z^=kpow(a,j);assert(ecode[z]<0);E[i]=z;ecode[z]=i;}assert(ecode[theta]<0);for(int i=0;i<32;i++){for(int j=0;j<32;j++){em[i][j]=ecode[kmul(E[i],E[j])];assert(em[i][j]>=0);}ep[i][0]=1;for(int j=1;j<31;j++)ep[i][j]=em[i][ep[i][j-1]];if(i){ei[i]=ep[i][30];assert(em[i][ei[i]]==1);}int r=E[i];for(int j=1;j<5;j++)r^=kpow(E[i],1<<j);assert(r==0||r==1);et[i]=r;}for(int i=0;i<N;i++)h[i]=kpow(2,31*i);assert(h[1]!=1&&kpow(h[1],33)==1);}
using Pos=std::array<int,4>;using Tup=std::array<U,4>;
struct Interp{Pos p;int a[4][4][4]={};int L[N][4][4]={};};int M[4][N][4];
Interp interpolate(Pos p){Interp r;r.p=p;for(int j=0;j<4;j++){int A[4][8]={};for(int i=0;i<4;i++){for(int k=0;k<4;k++)A[i][k]=M[j][p[i]][k];A[i][4+i]=1;}for(int k=0;k<4;k++){int i=k;while(i<4&&!A[i][k])i++;assert(i<4);for(int l=0;l<8;l++)std::swap(A[i][l],A[k][l]);int d=ei[A[k][k]];for(int l=0;l<8;l++)A[k][l]=em[d][A[k][l]];for(int i=0;i<4;i++)if(i!=k){int d=A[i][k];for(int l=0;l<8;l++)A[i][l]^=em[d][A[k][l]];}}for(int i=0;i<4;i++)for(int k=0;k<4;k++){assert(A[i][k]==(i==k));r.a[j][i][k]=A[i][4+k];}for(int i=0;i<N;i++)for(int k=0;k<4;k++){int d=0;for(int l=0;l<4;l++)d^=em[M[j][i][l]][r.a[j][l][k]];r.L[i][j][k]=d;}for(int i=0;i<4;i++)for(int k=0;k<4;k++)assert(r.L[p[i]][j][k]==(i==k));}return r;}
void initouter(){for(int j=0;j<4;j++)for(int i=0;i<N;i++)for(int k=0;k<4;k++){int d=j+1+(k>=2?5:0);int a=kmul((k&1)?theta:1,kpow(h[i],(1<<d)-1));M[j][i][k]=ecode[a^kpow(a,32)];assert(M[j][i][k]>=0);}int n=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++)for(int d=c+1;d<N;d++){interpolate({a,b,c,d});n++;}assert(n==40920);std::cout<<"MDS all 4*"<<n<<" four-row minors PASS\n";}
uint8_t G[NT],wt[NT],cost[NT];std::array<std::vector<U>,16> bywt,reps;
U scaled(U u,int y){U v=0;for(int j=0;j<4;j++)v|=U(em[(u>>(5*j))&31][ep[y][(1<<(j+1))-1]])<<(5*j);return v;}
void initlocal(){U row[20]={};for(int j=0;j<4;j++)for(int b=0;b<5;b++)for(int y=1;y<32;y++)if(et[em[1<<b][ep[y][(1<<(j+1))-1]]])row[5*j+b]|=U(1)<<(y-1);U v=0;for(U i=0;i<NT;i++){if(i)v^=row[__builtin_ctz(i)];U a=i^(i>>1);int g=__builtin_popcount(v);assert(!(g&1));G[a]=g;wt[a]=std::min(g,31-g);bywt[wt[a]].push_back(a);}assert(bywt[0].size()==1&&bywt[0][0]==0);for(int w=1;w<=15;w++)for(U a:bywt[w]){bool is=true;for(int y=2;y<32&&is;y++)if(scaled(a,y)<a)is=false;if(is)reps[w].push_back(a);}for(int w=1;w<=15;w++)assert(bywt[w].size()==31*reps[w].size());assert(bywt[5].size()==217&&bywt[6].size()==837&&bywt[7].size()==2325&&bywt[8].size()==7595);cost[0]=255;for(int a=1;a<NT;a++){assert(wt[a]>=5);cost[a]=wt[a]-5;}std::cout<<"local exact spectrum PASS\n";}
W cword[2048];
void initc(){W row[11]={};row[0]=(W(1)<<33)-1;for(int j=0;j<10;j++)for(int i=0;i<N;i++)if(tr(kmul(1<<j,kpow(h[i],31))))row[j+1]|=W(1)<<i;int mn=33;for(int a=1;a<2048;a++){cword[a]=cword[a&(a-1)]^row[__builtin_ctz(a)];mn=std::min(mn,__builtin_popcountll(cword[a]));}std::vector<W> v(cword,cword+2048);std::sort(v.begin(),v.end());assert(std::adjacent_find(v.begin(),v.end())==v.end());assert(31*mn>240);std::cout<<"parity-only minimum blocks="<<mn<<"\n";}
std::atomic<W> relhits{0},hits{0};std::atomic<int> best{241};int target=240;
U contribution(const Interp&r,int i,int k,U u){U v=0;for(int j=0;j<4;j++)v|=U(em[r.L[i][j][k]][(u>>(5*j))&31])<<(5*j);return v;}
void check(const Interp&r,Tup a,int rwt){int g[N];int sum=0;for(int i=0;i<N;i++){U u=0;for(int k=0;k<4;k++)u^=contribution(r,i,k,a[k]);assert(u);g[i]=G[u];sum+=wt[u];}assert(sum==rwt);for(int c=0;c<2048;c++){int w=0;for(int i=0;i<N;i++){w+=(cword[c]>>i&1)?31-g[i]:g[i];if(w>target)break;}if(w<=target){hits++;int aa[10]={};for(int j=0;j<4;j++){int v[4]={};for(int i=0;i<4;i++)for(int k=0;k<4;k++)v[i]^=em[r.a[j][i][k]][(a[k]>>(5*j))&31];aa[j+1]=E[v[0]]^kmul(theta,E[v[1]]);aa[j+6]=E[v[2]]^kmul(theta,E[v[3]]);}aa[5]=c>>1;int ww=0;for(int x=1;x<F;x++){int z=c&1;for(int d=1;d<10;d++)z^=tr(kmul(aa[d],kpow(x,(1<<d)-1)));ww+=z;}assert(w==ww);int old=best.load();while(w<old&&!best.compare_exchange_weak(old,w)){}
#pragma omp critical
{std::cout<<"HIT weight="<<w<<" relaxed="<<rwt<<" coeff="<<(c&1);for(int d=1;d<10;d++)std::cout<<","<<aa[d];std::cout<<"\n";}}}}
struct Data{std::vector<std::array<U,N>> v;void init(const Interp&r,int k,const std::vector<U>&a){v.resize(a.size());for(int j=0;j<(int)a.size();j++)for(int i=0;i<N;i++)v[j][i]=contribution(r,i,k,a[j]);}};
int mod(int a){a%=33;return a<0?a+33:a;}
bool canonical(Pos p){for(int i=0;i<4;i++)for(int m=1,k=0;k<10;k++,m=m*2%33){Pos a{};for(int j=0;j<4;j++)a[j]=mod((p[j]-p[i])*m);std::sort(a.begin(),a.end());if(a<p)return false;}return true;}
std::vector<Pos> patterns(){std::vector<Pos> ps;for(int a=1;a<N;a++)for(int b=a+1;b<N;b++)for(int c=b+1;c<N;c++){Pos p={0,a,b,c};if(canonical(p))ps.push_back(p);}return ps;}
W pattern(Pos p){Interp r=interpolate(p);const auto&A=reps[5];const auto&B=bywt[5];Data a,b,c,d;a.init(r,0,A);b.init(r,1,B);c.init(r,2,B);d.init(r,3,B);int rem[N],nr=0;for(int i=0;i<N;i++)if(std::find(p.begin(),p.end(),i)==p.end())rem[nr++]=i;assert(nr==29);const int allowed=240-33*5;for(int i=0;i<(int)A.size();i++)for(int j=0;j<(int)B.size();j++){U v[N];for(int l=0;l<nr;l++)v[l]=a.v[i][rem[l]]^b.v[j][rem[l]];for(int k=0;k<(int)B.size();k++){U u[N];for(int l=0;l<nr;l++)u[l]=v[l]^c.v[k][rem[l]];for(int s=0;s<(int)B.size();s++){int x=0;for(int l=0;l<nr;l++){x+=cost[u[l]^d.v[s][rem[l]]];if(x>allowed)break;}if(x<=allowed){relhits++;check(r,{A[i],B[j],B[k],B[s]},165+x);}}}}return W(A.size())*B.size()*B.size()*B.size();}
int main(int argc,char**argv){initfield();initouter();initlocal();initc();auto ps=patterns();assert(ps.size()==136);int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):ps.size();assert(lo>=0&&hi<=int(ps.size())&&lo<hi);std::atomic<W> checks{0};auto t=std::chrono::steady_clock::now();std::cout<<"patterns="<<ps.size()<<" range="<<lo<<":"<<hi<<"\n";std::cout.flush();
#pragma omp parallel for schedule(dynamic,1)
for(int k=lo;k<hi;k++){checks+=pattern(ps[k]);}
assert(checks==W(hi-lo)*reps[5].size()*bywt[5].size()*bywt[5].size()*bywt[5].size());std::cout<<"COMPLETE count="<<checks<<" relaxed="<<relhits<<" hits="<<hits<<" best="<<best<<" sec="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";}
