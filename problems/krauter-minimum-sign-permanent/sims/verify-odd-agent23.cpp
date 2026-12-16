#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using U=uint64_t;using W=__uint128_t;using L=int64_t;
#ifndef ORDER
#define ORDER 43
#endif
#ifndef TRIPLES
#define TRIPLES 6
#endif
#ifndef PAIRS
#define PAIRS 11
#endif
constexpr int N=ORDER,T=TRIPLES,P=PAIRS,M=N-1,G=T+P+2,S=M+1;
static_assert(3*T+2*P+3==N&&N%2==1);
struct Z{U a[4]={};void add(Z x){W t=0;for(int i=0;i<4;i++){t=(W)a[i]+x.a[i]+(t>>64);a[i]=(U)t;}}void sub(Z x){U borrow=0;for(int i=0;i<4;i++){U old=a[i];a[i]-=x.a[i]+borrow;borrow=old<x.a[i]||(borrow&&old==x.a[i]);}}};
Z mul(Z x,U y){W t=0;for(int i=0;i<4;i++){t=(W)x.a[i]*y+(t>>64);x.a[i]=(U)t;}return x;}
Z smul(Z x,L y){if(y>=0)return mul(x,y);Z z;z.sub(mul(x,U(-y)));return z;}
int a[N][N],tmpl[G][N],m[G],d[G],ex[G][2],owner[N],extra[N];
struct F{L c=0,b=0;};F ftab[T][4][S][S];
int main(int argc,char**argv){assert(argc==2);ifstream in(argv[1]);for(int i=0;i<N;i++){string s;assert(in>>s&&s.size()==N);for(int j=0;j<N;j++){assert(s[j]=='+'||s[j]=='-');a[i][j]=s[j]=='+'?1:-1;}}string s;assert(!(in>>s));copy(a[N-3],a[N-3]+N,extra);fill(owner,owner+N,-1);int row=0;U total=1;for(int g=0;g<G;g++){if(g==T+P)row++;m[g]=g<T?3:g<T+P?2:1;for(int j=0;j<N;j++){tmpl[g][j]=a[row][j];bool diff=false;for(int i=1;i<m[g];i++)diff|=a[row+i][j]!=a[row][j];if(diff){assert(d[g]<2&&owner[j]<0);ex[g][d[g]++]=j;owner[j]=g;}}assert(d[g]==m[g]-1);if(g<T){for(int mask=0;mask<8;mask++){int t=__builtin_popcount((unsigned)mask);int delta[2]={};for(int i=0;i<3;i++)for(int j=0;j<2;j++)delta[j]+=(mask>>i&1?-1:1)*(a[row+i][ex[g][j]]-tmpl[g][ex[g][j]])/2;for(int x=-M/2;x<=M/2;x++)for(int y=-M/2;y<=M/2;y++){auto&f=ftab[g][t][x+M/2][y+M/2];f.c+=(L)(x+delta[0])*(y+delta[1]);f.b+=(L)extra[ex[g][0]]*(y+delta[1])+(L)extra[ex[g][1]]*(x+delta[0]);}}}if(g<G-1)total*=m[g]+1;row+=m[g];}assert(row==N);vector<int> singles;for(int j=0;j<N;j++)if(owner[j]<0||owner[j]>=T)singles.push_back(j);assert(singles.size()==N-2*T);
 Z answer;U nonzero=0;auto beg=chrono::steady_clock::now();
 #pragma omp parallel
 {int tid=omp_get_thread_num(),nt=omp_get_num_threads();U lo=total*tid/nt,hi=total*(tid+1)/nt;int t[G]={},q[N]={};U x=lo;int parity=0,p2=1;for(int g=0;g<G-1;g++){t[g]=x%(m[g]+1);x/=m[g]+1;parity^=t[g]&1;p2+=(g>=T&&g<T+P&&t[g]==1);}for(int g=0;g<G;g++)for(int j=0;j<N;j++)q[j]+=(m[g]-2*t[g])*tmpl[g][j];for(int j=0;j<N;j++){assert(q[j]%2==0);q[j]/=2;}Z acc;U count=0;
 for(U st=lo;st<hi;st++){
  F factors[N];int nf=0,zeros=0,zeroidx=-1;
  for(int j:singles){int v=q[j],g=owner[j];if(g>=T&&g<T+P)v-=(1-t[g])*tmpl[g][j];factors[nf]={v,extra[j]};if(!v){zeroidx=nf;zeros++;}nf++;if(zeros>1)break;}
  if(zeros<=1){for(int g=0;g<T;g++){int x=q[ex[g][0]],y=q[ex[g][1]];assert(-M/2<=x&&x<=M/2&&-M/2<=y&&y<=M/2);F f=ftab[g][t[g]][x+M/2][y+M/2];factors[nf]=f;if(!f.c){zeroidx=nf;zeros++;}nf++;if(zeros>1)break;}}
  if(zeros<=1){Z z{{U(1)<<p2,0,0,0}};if(zeros==1){L v=factors[zeroidx].b;if(v){int neg=parity^(v<0);U chunk=v<0?-v:v;int bits=64-__builtin_clzll(chunk);for(int i=0;i<nf;i++)if(i!=zeroidx){L w=factors[i].c;neg^=w<0;U u=w<0?-w:w;int b=64-__builtin_clzll(u);if(bits+b>=63){z=mul(z,chunk);chunk=1;bits=0;}chunk*=u;bits+=b;}z=mul(z,chunk);if(neg)acc.sub(z);else acc.add(z);count++;}}
   else{Z c=z,b;for(int i=0;i<nf;i++){Z v=smul(b,factors[i].c);v.add(smul(c,factors[i].b));b=v;c=smul(c,factors[i].c);}if(parity)acc.sub(b);else acc.add(b);count++;}}
  for(int g=0;g<G-1;g++){int old=t[g],dt=old==m[g]?-m[g]:1;t[g]+=dt;parity^=dt&1;if(g>=T&&g<T+P)p2+=(t[g]==1)-(old==1);for(int j=0;j<N;j++)q[j]-=dt*tmpl[g][j];if(dt==1)break;}
 }
 #pragma omp critical
 {answer.add(acc);nonzero+=count;cerr<<"thread="<<tid<<" interval="<<lo<<":"<<hi<<" contributing="<<count<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-beg).count()<<"\n";}
 }
 int h=0;for(int x=N+1;x>1;x>>=1)h++;U goal=U(1)<<(N-h);cout<<"states="<<total<<" contributing="<<nonzero<<" residue="<<answer.a[3]<<":"<<answer.a[2]<<":"<<answer.a[1]<<":"<<answer.a[0]<<"\n";if(answer.a[3]==0&&answer.a[2]==0&&answer.a[1]==0&&answer.a[0]==goal){cout<<"EXACT permanent +"<<goal<<"\n";return 0;}if(answer.a[3]==~U(0)&&answer.a[2]==~U(0)&&answer.a[1]==~U(0)&&answer.a[0]==U(0)-goal){cout<<"EXACT permanent -"<<goal<<"\n";return 0;}return 2;
}
