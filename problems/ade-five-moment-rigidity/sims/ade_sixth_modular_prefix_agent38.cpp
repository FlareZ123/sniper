#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using I=int64_t;using W=__int128_t;using V=array<I,7>;using VW=array<W,7>;
constexpr int N=149,L=1018710,T=149;
int K,prevK,lim;
int r[T],z[T],ord[T];VW B[T];
I C[150][8],M[150][150],F[150][8][150];V A[150];
struct Part{array<uint8_t,38> ts{};array<uint64_t,3> mask{};int rank=0,len=0;};
vector<vector<Part>> small(L);vector<vector<uint16_t>> D(T+1);
I ns,nv,ncut,ncovered,np,nd,nh,nrange,na,anodes,aprune,leaves,hits;
W readW(){string s;cin>>s;W x=0;bool neg=s[0]=='-';for(size_t i=neg;i<s.size();i++){assert(s[i]>='0'&&s[i]<='9');x=10*x+s[i]-'0';}return neg?-x:x;}
int negz(int x){return x?L-x:0;}
void push(Part&p,int t){p.ts[p.len++]=t;p.rank+=r[t];p.mask[t/64]|=uint64_t(1)<<(t%64);}
void pop(Part&p,int t,uint64_t old){p.mask[t/64]=old;p.rank-=r[t];--p.len;}
void relax(vector<uint16_t>&d,int g,int cost){if(!g||cost>K)return;int n=gcd(L,g),len=L/n;for(int s=0;s<n;s++){int x=s;for(int k=0;k<2*len;k++){int y=x+g;if(y>=L)y-=L;int a=d[x]+cost;if(a<d[y])d[y]=a;x=y;}assert(x==s);}}
void build(){D[T].assign(L,K+1);D[T][0]=0;for(int t=0;t<T;t++)relax(D[T],negz(z[t]),r[t]);for(int i=T-1;i>=0;i--){D[i]=D[i+1];int t=ord[i];relax(D[i],z[t],r[t]);}for(int i=0;i<T;i++){int t=ord[i];for(int x=0;x<L;x++){int y=(x+z[t])%L;assert(D[i][x]<=D[i+1][x]);assert(D[i][y]<=int(D[i][x])+r[t]);}}for(int t=0;t<T;t++)for(int x=0;x<L;x++){int y=(x+negz(z[t]))%L;assert(D[T][y]<=int(D[T][x])+r[t]);}for(int i=0;i<=T;i++)assert(D[i][0]==0);}
I U(int b,int m,int j){return (b/m)*C[m][j]+C[b%m][j];}
void searchA(int m,int p,int n,const V&t){++anodes;assert(t[0]==p-n);for(int j=7;j>=2;j--)if(t[j-1]>U(p,m,j)||t[j-1]<-U(n,m,j)){++aprune;return;}for(int j=7;j>=2;j--){I f=(m-j+1)*t[j-2]-j*t[j-1];if(f>F[m][j][p]||f<-F[m][j][n]){++aprune;return;}}if(m==7){++leaves;V d{};for(int j=6;j>=0;j--){I x=t[j];for(int i=j+1;i<7;i++)x-=C[i+1][j+1]*d[i];d[j]=x;int k=j+1;if(x>p/k||x<-n/k)return;if(x>=0)p-=int(x)*k;else n+=int(x)*k;}++hits;cerr<<"A hit:";for(auto x:d)cerr<<' '<<x;cerr<<'\n';return;}searchA(m-1,p,n,t);for(int s:{1,-1}){V u=t;int q=s>0?p:n;for(int k=1;k*m<=q;k++){for(int j=0;j<7;j++)u[j]-=s*A[m][j];searchA(m-1,p-(s>0?k*m:0),n-(s<0?k*m:0),u);}}}
void genSmall(int i,int q,Part&p){++ns;small[q].push_back(p);for(int j=i;j<T;j++){int t=ord[j];if(p.rank+r[t]>min(N,K/2))break;auto old=p.mask[t/64];push(p,t);genSmall(j,(q+z[t])%L,p);pop(p,t,old);}}
void compare(const Part&a,const Part&b){++np;assert(a.rank+b.rank<=K&&a.rank+b.rank>prevK&&a.rank<=b.rank);for(int j=0;j<3;j++)if(a.mask[j]&b.mask[j])return;if(a.rank==b.rank&&!lexicographical_compare(a.ts.begin(),a.ts.begin()+a.len,b.ts.begin(),b.ts.begin()+b.len))return;++nd;int s=0;for(int j=0;j<3;j++)s+=__builtin_popcountll(a.mask[j]|b.mask[j]);if(s<=6)return;++nh;int p=N-b.rank,n=N-a.rank;V t{};for(int j=6;j>=0;j--){W x=0;for(int i=0;i<a.len;i++)x+=B[a.ts[i]][j];for(int i=0;i<b.len;i++)x-=B[b.ts[i]][j];assert(x%L==0);x/=L;if(j==0)assert(x==p-n);if(x<-C[n][j+1]||x>C[p][j+1]){++nrange;return;}t[j]=I(x);}++na;searchA(max(7,max(p,n)),p,n,t);if(hits){cerr<<"Non-A hit:";for(int i=0;i<a.len;i++)cerr<<' '<<int(a.ts[i]);cerr<<" vs";for(int i=0;i<b.len;i++)cerr<<' '<<int(b.ts[i]);cerr<<'\n';exit(1);}}
void genLarge(int i,int q,Part&p){if(D[i][negz(q)]>K-p.rank){++ncut;ncovered+=M[i][lim-p.rank];return;}++nv;int lo=max(0,prevK+1-p.rank),hi=min(p.rank,K-p.rank);if(lo<=hi){auto&a=small[q];auto it=lower_bound(a.begin(),a.end(),lo,[](const Part&x,int b){return x.rank<b;});for(;it!=a.end()&&it->rank<=hi;it++)compare(*it,p);}for(int j=i;j<T;j++){int t=ord[j];if(p.rank+r[t]>lim)break;auto old=p.mask[t/64];push(p,t);genLarge(j,(q+z[t])%L,p);pop(p,t,old);}}
int main(int argc,char**argv){assert(argc==3);K=stoi(argv[1]);prevK=stoi(argv[2]);assert(0<=prevK&&prevK<K&&K<=2*N);lim=min(N,K);int n,l,t;cin>>n>>l>>t;assert(n==N&&l==L&&t==T);for(int i=0;i<T;i++){cin>>r[i]>>z[i];for(int j=0;j<7;j++)B[i][j]=readW();assert(B[i][0]==W(L)*r[i]);assert((B[i][6]%L+L)%L==z[i]);ord[i]=i;}sort(ord,ord+T,[](int a,int b){return r[a]!=r[b]?r[a]<r[b]:a<b;});C[0][0]=1;for(int i=1;i<=N;i++){C[i][0]=1;for(int j=1;j<=7;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int i=1;i<=N;i++)for(int j=1;j<=7;j++)A[i][j-1]=C[i][j];for(int b=0;b<=N;b++)M[T][b]=1;for(int i=T-1;i>=0;i--)for(int b=0;b<=N;b++){int v=r[ord[i]];M[i][b]=M[i+1][b]+(b>=v?M[i][b-v]:0);}for(int m=7;m<=N;m++)for(int j=2;j<=7;j++)for(int b=1;b<=N;b++)for(int k=1;k<=min(m,b);k++)F[m][j][b]=max(F[m][j][b],F[m][j][b-k]+(m-k)*C[k][j-1]);cerr<<"building distances\n";build();cerr<<"distances ready\n";Part p;genSmall(0,0,p);assert(ns==M[0][min(N,K/2)]);for(auto&v:small)sort(v.begin(),v.end(),[](const Part&a,const Part&b){return a.rank<b.rank;});cerr<<"small "<<ns<<" universe "<<M[0][lim]<<'\n';genLarge(0,0,p);assert(nv+ncovered==M[0][lim]);cout<<"combined "<<prevK+1<<".."<<K<<" small "<<ns<<" universe "<<M[0][lim]<<" visited "<<nv<<" cuts "<<ncut<<" covered "<<ncovered<<" pairs "<<np<<" disjoint "<<nd<<" support_ge7 "<<nh<<" range_reject "<<nrange<<" A_searches "<<na<<" A_nodes "<<anodes<<" A_prune "<<aprune<<" A_leaves "<<leaves<<" hits "<<hits<<'\n';}
