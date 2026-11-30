#include <boost/multiprecision/cpp_int.hpp>
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
#include <omp.h>
using namespace std;
using I=boost::multiprecision::int256_t;using L=int64_t;using U=uint64_t;
constexpr int MAXN=64,MAXD=9,MAXG=32;
struct Group {int m,d,startrow,startcol,full;vector<int>a;vector<vector<int>>h;vector<vector<L>>moment;};
struct Fac {int d,col[MAXD];L full,del[MAXD],del2[MAXD][MAXD];};
int N,M,G,Q;vector<Group> groups;vector<vector<int>> A;U states;
int hexp(int n){int h=0;for(int t=n+1;t>1;t>>=1)h++;return n-h;}
int pairid(int i,int j){if(i>j)swap(i,j);return i*(2*N-i-1)/2+j-i-1;}
vector<vector<int>> paley(int q){vector<int> sq(q);for(int x=1;x<q;x++)sq[x*x%q]=1;vector<vector<int>> H(q+1,vector<int>(q+1,1));for(int i=1;i<=q;i++){H[i][0]=-1;for(int j=1;j<=q;j++)H[i][j]=i==j?1:(sq[(j-i+q)%q]?1:-1);}return H;}
vector<vector<int>> hadamard(int n){if(n<=40){auto h=paley(19);vector<vector<int>> H(40,vector<int>(40));for(int i=0;i<40;i++)for(int j=0;j<40;j++)H[i][j]=h[i%20][j%20]*((i>=20&&j>=20)?-1:1);return H;}return paley(43);}
void init(int n,vector<int> sizes,int diff,U seed,int mode){N=n;M=N-2;G=sizes.size();assert(accumulate(sizes.begin(),sizes.end(),0)==M);assert(N<=41&&G<=MAXG);A.assign(M,vector<int>(N));mt19937_64 rng(seed);int r=0,c=0;states=1;vector<vector<int>> H;vector<int> hr,hc;if(mode>=3){H=hadamard(n);hr.resize(H.size());hc.resize(H.size());iota(hr.begin(),hr.end(),0);iota(hc.begin(),hc.end(),0);if(mode>=4){shuffle(hr.begin(),hr.end(),rng);shuffle(hc.begin(),hc.end(),rng);}for(int i=0;i<(int)H.size();i++)for(int j=0;j<(int)H.size();j++){int dot=0;for(int k=0;k<(int)H.size();k++)dot+=H[i][k]*H[j][k];assert(dot==(i==j?(int)H.size():0));}}
 for(int m:sizes){Group g;g.m=m;g.d=max(0,m-diff);g.startrow=r;g.startcol=c;g.full=(1<<g.d)-1;assert(g.d<=MAXD&&m<=10);g.a.resize(N);g.h.assign(m,vector<int>(g.d));
  for(int j=0;j<N;j++)g.a[j]=(rng()&1)?1:-1;
  if(mode==2){ // rows of a Sylvester character table
    int row=(int)groups.size()+1;
    for(int j=0;j<N;j++)g.a[j]=(__builtin_popcount((unsigned)(row & j))&1)?-1:1;
  }
  if(mode>=3){for(int j=0;j<N;j++)g.a[j]=H[hr[groups.size()]][hc[j]];}
  if(mode>=1 && (1<<g.d)>=m){vector<int> pat(1<<g.d);iota(pat.begin(),pat.end(),0);shuffle(pat.begin(),pat.end(),rng);for(int i=0;i<m;i++)for(int j=0;j<g.d;j++)g.h[i][j]=(pat[i]>>j&1)?1:-1;}
  else for(int i=0;i<m;i++)for(int j=0;j<g.d;j++)g.h[i][j]=(rng()&1)?1:-1;
  for(int i=0;i<m;i++)for(int j=0;j<N;j++)A[r+i][j]=(j>=c&&j<c+g.d)?g.h[i][j-c]:g.a[j];
  g.moment.assign(m+1,vector<L>(1<<g.d));for(int mask=0;mask<(1<<m);mask++){int t=__builtin_popcount((unsigned)mask);int q[MAXD]={};for(int i=0;i<m;i++)if(mask>>i&1)for(int j=0;j<g.d;j++)q[j]+=g.h[i][j];L p[1<<MAXD];p[0]=1;for(int z=1;z<=g.full;z++){int j=__builtin_ctz((unsigned)z);p[z]=p[z^(1<<j)]*q[j];}for(int z=0;z<=g.full;z++)g.moment[t][z]+=p[z];}
  states*=m+1;groups.push_back(move(g));r+=m;c+=groups.back().d;
 }
 Q=c;assert(Q<=N);
}
vector<I> compute(U lo,U hi){int P=N*(N-1)/2;vector<I> ret(P);auto start=chrono::steady_clock::now();
 #pragma omp parallel
 {vector<I> acc(P);int nt=omp_get_num_threads(),tid=omp_get_thread_num();U begin=lo+(hi-lo)*tid/nt,end=lo+(hi-lo)*(tid+1)/nt;
 int t[MAXG]={};int B[MAXN]={};U x=begin;int selected=0;for(int i=0;i<G;i++){auto&g=groups[i];t[i]=x%(g.m+1);x/=g.m+1;selected+=t[i];for(int j=0;j<N;j++)B[j]+=t[i]*g.a[j];}
 Fac F[MAXG];int nf=0;int fg[MAXG];for(int i=0;i<G;i++){auto&g=groups[i];if(!g.d){fg[i]=-1;continue;}fg[i]=nf;assert(nf<MAXG);F[nf].d=g.d;for(int j=0;j<g.d;j++)F[nf].col[j]=g.startcol+j;nf++;}for(int j=Q;j<N;j++){assert(nf<MAXG);F[nf].d=1;F[nf].col[0]=j;nf++;}I pre[MAXG+1],suf[MAXG+1];
 for(U state=begin;state<end;state++){
   L weight=((M-selected)&1)?-1:1;
   for(int i=0;i<G;i++){auto&g=groups[i];if(!g.d){weight*=g.moment[t[i]][0];continue;}auto&f=F[fg[i]];L p[1<<MAXD];copy(g.moment[t[i]].begin(),g.moment[t[i]].end(),p);for(int j=0;j<g.d;j++){int b=B[g.startcol+j]-t[i]*g.a[g.startcol+j],step=1<<j;for(int z=0;z<=g.full;z+=2*step)for(int k=0;k<step;k++)p[z+step+k]+=b*p[z+k];}
    f.full=p[g.full];for(int j=0;j<g.d;j++){f.del[j]=p[g.full^(1<<j)];for(int k=j+1;k<g.d;k++)f.del2[j][k]=p[g.full^(1<<j)^(1<<k)];}
   }
   for(int i=nf-(N-Q),j=Q;j<N;j++,i++){F[i].full=B[j];F[i].del[0]=1;}
   int zc=0;for(int i=0;i<nf;i++)zc+=F[i].full==0;
   if(zc<=2){pre[0]=weight;for(int i=0;i<nf;i++)pre[i+1]=pre[i]*F[i].full;suf[nf]=1;for(int i=nf-1;i>=0;i--)suf[i]=suf[i+1]*F[i].full;
    for(int i=0;i<nf;i++){auto&f=F[i];I mid=pre[i];if(mid==0)continue;I one=mid*suf[i+1];if(one!=0)for(int j=0;j<f.d;j++)for(int k=j+1;k<f.d;k++)acc[pairid(f.col[j],f.col[k])]+=one*f.del2[j][k];
     for(int h=i+1;h<nf;h++){auto&g=F[h];if(mid==0)break;I base=mid*suf[h+1];if(base!=0){for(int j=0;j<f.d;j++){if(!f.del[j])continue;I v=base*f.del[j];for(int k=0;k<g.d;k++)if(g.del[k])acc[pairid(f.col[j],g.col[k])]+=v*g.del[k];}}mid*=g.full;}
    }
   }
   for(int i=0;i<G;i++){auto&g=groups[i];int dt;if(t[i]==g.m){dt=-g.m;t[i]=0;}else{dt=1;t[i]++;}selected+=dt;for(int j=0;j<N;j++)B[j]+=dt*g.a[j];if(dt==1)break;}
 }
 #pragma omp critical
 {for(int i=0;i<P;i++)ret[i]+=acc[i];}
 }
 cerr<<"states="<<(hi-lo)<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return ret;
}
int main(int argc,char**argv){if(argc<6){cerr<<"usage n seed diff mode out sizes...\n";return 1;}int n=stoi(argv[1]);U seed=stoull(argv[2]);int diff=stoi(argv[3]),mode=stoi(argv[4]);string out=argv[5];vector<int> sizes;for(int i=6;i<argc;i++)sizes.push_back(stoi(argv[i]));init(n,sizes,diff,seed,mode);cerr<<"n="<<N<<" groups="<<G<<" states="<<states<<" exception columns="<<Q<<"\n";auto c=compute(0,states);I d=I(1)<<hexp(M);int bits=0,odd=0;I norm=0;ofstream f(out);for(auto v:c){assert(v%d==0);I w=v/d;f<<w<<"\n";I a=w<0?-w:w;if(a){bits=max(bits,(int)boost::multiprecision::msb(a)+1);norm=max(norm,a);}odd+=(w&1)!=0;}cerr<<"maxbits="<<bits<<" odd="<<odd<<" max="<<norm<<"\n";ofstream mat(out+".base");for(auto&r:A){for(int x:r)mat<<(x==1?'+':'-');mat<<"\n";}}
