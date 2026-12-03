#include <array>
#include <vector>
#include <string>
#include <fstream>
#include <iostream>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <omp.h>
using namespace std;using U=__uint128_t;using I=__int128_t;using Q=uint64_t;
constexpr int MAX=64,Z=65,OFF=32,LIM=5000,MOD=112;
struct D{int f=0,w=0;};struct Local{D a,d[2],dd;};struct F{int m=0,d=0,first=0,c[2]={},a[MAX]={},extra=0;};struct Inv{U u;int v;};Inv invs[2*LIM+1];
vector<string>A;vector<int>sizes;vector<F>fs;vector<vector<Local>>table;int n,N,G,NF;Q states;
string str(I x){if(!x)return "0";bool neg=x<0;U a=neg?U(0)-U(x):U(x);string s;while(a){s+=char('0'+a%10);a/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
int idx(int t,int x,int y){assert(abs(x)<=OFF&&abs(y)<=OFF);return (t*Z+x+OFF)*Z+y+OFF;}
void prep(){int row=0;bool used[MAX]={};for(int m:sizes){F f;f.m=m;f.first=row;f.extra=A[row][n+1]=='+'?1:-1;for(int k=1;k<m;k++)assert(A[row+k][n+1]==A[row][n+1]);for(int j=0;j<n;j++){f.a[j]=A[row][j]=='+'?1:-1;bool diff=false;for(int k=1;k<m;k++)diff|=A[row+k][j]!=A[row][j];if(diff){assert(f.d<2&&!used[j]);used[j]=true;f.c[f.d++]=j;}}assert(m<=3);fs.push_back(f);row+=m;}assert(row==n&&sizes.back()==1);G=fs.size();for(int j=0;j<n;j++)if(!used[j]){F f;f.d=1;f.c[0]=j;fs.push_back(f);}NF=fs.size();states=1;for(int g=0;g<G-1;g++)states*=sizes[g]+1;table.resize(G);for(int g=0;g<G;g++){auto&f=fs[g];auto&T=table[g];T.resize((f.m+1)*Z*Z);for(int t=0;t<=f.m;t++)for(int x=-OFF;x<=OFF;x++)for(int y=-OFF;y<=OFF;y++){auto&v=T[idx(t,x,y)];for(int mask=0;mask<(1<<f.m);mask++)if(__builtin_popcount((unsigned)mask)==t){int q[2]={x,y},b=0;for(int k=0;k<f.m;k++){int ep=mask>>k&1?-1:1;b+=ep*(A[f.first+k][n]=='+'?1:-1);for(int j=0;j<f.d;j++){int actual=A[f.first+k][f.c[j]]=='+'?1:-1;q[j]+=ep*(actual-f.a[f.c[j]])/2;}}int f0=f.d==0?1:f.d==1?q[0]:q[0]*q[1];v.a.f+=f0;v.a.w+=b*f0;for(int j=0;j<f.d;j++){int d=f.d==1?1:q[1-j];v.d[j].f+=d;v.d[j].w+=b*d;}v.dd.f++;v.dd.w+=b;}}}for(int a=-LIM;a<=LIM;a++)if(a){int v=__builtin_ctz((unsigned)abs(a));U o=I(a/(1<<v)),iv=1;for(int k=0;k<7;k++)iv*=2-o*iv;invs[a+LIM]={iv,v};}}
struct Pair{U f,w;};
void compute(const string&out,Q hi){vector<U>total(N*N);auto start=chrono::steady_clock::now();
#pragma omp parallel
{int tid=omp_get_thread_num(),nt=omp_get_num_threads();Q beg=hi*tid/nt,end=hi*(tid+1)/nt;U accum[MAX][MAX]={};int ts[MAX]={},q[MAX]={};Q k=beg;int sign=1,extra=0;for(int g=0;g<G;g++){ts[g]=g==G-1?0:k%(sizes[g]+1);if(g<G-1)k/=sizes[g]+1;sign*=ts[g]%2?-1:1;extra+=(sizes[g]-2*ts[g])*fs[g].extra;for(int j=0;j<n;j++)q[j]+=(sizes[g]-2*ts[g])*fs[g].a[j];}for(int j=0;j<n;j++){assert(q[j]%2==0);q[j]/=2;}assert(extra%2==0);extra/=2;Local a[MAX];int zeros[MAX],vv[MAX];U iv[MAX],hh[MAX];Q live=0,report=(end-beg)/10+1;
for(Q state=beg;state<end;state++){
 int zc=0;for(int h=G;h<NF;h++){int j=fs[h].c[0];a[h].a={q[j],0};a[h].d[0]={1,0};if(!q[j])zeros[zc++]=h;}
 if(zc<=2){for(int g=0;g<G;g++){auto&f=fs[g];int x=f.d?q[f.c[0]]:0,y=f.d==2?q[f.c[1]]:0;a[g]=table[g][idx(ts[g],x,y)];if(!a[g].a.f)zeros[zc++]=g;}
 if(zc<=3){live++;U odd=sign==1?1:U(-1);int V=0,K=0;for(int h=0;h<NF;h++)if(a[h].a.f){int f=a[h].a.f;assert(abs(f)<=LIM);auto t=invs[f+LIM];vv[h]=t.v;iv[h]=t.u;odd*=I(f/(1<<t.v));V+=t.v;K=max(K,t.v);}else{vv[h]=0;iv[h]=1;}assert(K<=128-MOD);U S=0;for(int h=0;h<NF;h++){hh[h]=a[h].a.f?((iv[h]*I(a[h].a.w))<<(K-vv[h])):0;S+=hh[h];}
 auto eval=[&](int f,int h)->Pair{int zr=zc-(f>=0&&!a[f].a.f)-(h>=0&&!a[h].a.f);if(zr>=2)return {0,0};U op=odd,ss=S;int v=V;if(f>=0){op*=iv[f];ss-=hh[f];v-=vv[f];}if(h>=0){op*=iv[h];ss-=hh[h];v-=vv[h];}U p=v<128?op<<v:0;if(zr==1){int z=-1;for(int t=0;t<zc;t++)if(zeros[t]!=f&&zeros[t]!=h){z=zeros[t];break;}assert(z>=0);return {0,p*I(a[z].a.w)};}U w=op*ss;int shift=v-K;if(shift>=0)w=shift<128?w<<shift:0;else w>>=-shift;return {p,w};};
 if(zc<=1){auto P=eval(-1,-1);accum[n][n+1]+=P.f*2;}
 for(int f=0;f<NF;f++)if(fs[f].d){auto&F=fs[f];int z=zc-(!a[f].a.f);if(z<=1){Pair P=eval(f,-1);for(int i=0;i<F.d;i++){auto D=a[f].d[i];int c=F.c[i];accum[c][n]+=P.f*I(2*extra*D.f);accum[c][n+1]+=P.w*I(D.f)+P.f*I(D.w);}if(F.d==2&&extra){auto D=a[f].dd;accum[F.c[0]][F.c[1]]+=I(extra)*(P.w*I(D.f)+P.f*I(D.w));}}
 if(extra&&z<=2){for(int h=f+1;h<NF;h++)if(fs[h].d&&z-(!a[h].a.f)<=1){Pair P=eval(f,h);if(!P.f&&!P.w)continue;auto&H=fs[h];for(int i=0;i<F.d;i++){auto D=a[f].d[i];for(int j=0;j<H.d;j++){auto E=a[h].d[j];int u=F.c[i],v=H.c[j];if(u>v)swap(u,v);accum[u][v]+=I(extra)*(P.w*I(D.f*E.f)+P.f*I(D.w*E.f+D.f*E.w));}}}}
 }
 }}
 for(int g=0;g<G-1;g++){auto&f=fs[g];if(ts[g]<sizes[g]){ts[g]++;sign=-sign;extra-=f.extra;for(int j=0;j<n;j++)q[j]-=f.a[j];break;}else{ts[g]=0;if(sizes[g]%2)sign=-sign;extra+=sizes[g]*f.extra;for(int j=0;j<n;j++)q[j]+=sizes[g]*f.a[j];}}
 if((state-beg)%report==0&&tid==0)cerr<<"progress "<<state-beg<<"/"<<end-beg<<" live="<<live<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
}
#pragma omp critical
{for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)total[i*N+j]+=accum[i][j];cerr<<"thread "<<tid<<" live="<<live<<" interval="<<beg<<":"<<end<<"\n";}}
 int h=0;for(int x=n+1;x>1;x>>=1)h++;int exp=n-h;U mask=(U(1)<<exp)-1;ofstream f(out);for(int i=0;i<N;i++){for(int j=0;j<N;j++){int u=min(i,j),v=max(i,j);U a=total[u*N+v]&((U(1)<<MOD)-1);if(hi==states)assert((a&mask)==0);I x=I(a<<(128-MOD))>>(128-MOD+exp);f<<str(x)<<(j==N-1?'\n':' ');}}
 cerr<<"done seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<" states="<<hi<<" exp="<<exp<<" normalized modulus 2^"<<MOD-exp<<"\n";
}
int main(int argc,char**argv){assert(argc>=4);ifstream f(argv[1]);string s;while(f>>s)A.push_back(s);n=A.size();N=n+2;assert(n%2==0&&N<MAX);for(auto&s:A)assert(s.size()==N);if(n==44){sizes.insert(sizes.end(),8,3);sizes.insert(sizes.end(),9,2);sizes.insert(sizes.end(),2,1);}else{for(int i=0;i<n;i++)sizes.push_back(1);}prep();Q lim=stoull(argv[3]);if(!lim)lim=states;cerr<<"n="<<n<<" G="<<G<<" NF="<<NF<<" states="<<states<<" running="<<lim<<"\n";compute(argv[2],lim);}
