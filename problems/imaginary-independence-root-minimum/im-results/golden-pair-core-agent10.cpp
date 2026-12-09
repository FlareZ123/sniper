// Search exact two new adjacent core vertices after deleting three vertices of a 27-witness.
#include <array>
#include <algorithm>
#include <vector>
#include <unordered_map>
#include <iostream>
#include <cstdint>
#include <chrono>
#include <cstdlib>
#include <fstream>
using namespace std;
using R=array<int64_t,4>;
const R ONE={1,0,0,0}, ZERO={0,0,0,0};
R add(R a,const R&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R sub(R a,const R&b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R xx(const R&a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R invx(const R&a){return {a[1],a[2]-3*a[0],a[3],-a[0]};}
R neg(R a){for(auto &x:a)x=-x;return a;}
uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
uint64_t hashR(const R&a){return mix(uint64_t(a[0])*0x9e3779b97f4a7c15ULL+uint64_t(a[1])*0xbf58476d1ce4e5b9ULL+uint64_t(a[2])*0x94d049bb133111ebULL+uint64_t(a[3])*0x1d8e4e27c47d124fULL);}
struct Node{R r;int head;};
struct HTable{
 vector<Node> data; vector<int> next; int mask;
 HTable(int n):data(4*n),next(n),mask(4*n-1){}
 void insert(const R&r,int k){int i=hashR(r)&mask;while(data[i].head && data[i].r!=r)i=(i+1)&mask;if(!data[i].head)data[i].r=r;next[k]=data[i].head;data[i].head=k+1;}
 int lookup(const R&r)const{int i=hashR(r)&mask;while(data[i].head && data[i].r!=r)i=(i+1)&mask;return data[i].head;}
};
const vector<uint32_t> orig={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
vector<R> yy(28);
vector<uint32_t> make_graph(const vector<int>&core,const vector<int>&out,int a,int b){vector<int> keep=core;keep.insert(keep.end(),out.begin(),out.end());int n=keep.size();vector<uint32_t> G(n+2);for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(orig[keep[i]]>>keep[j]&1)G[i]|=1u<<j;
for(int i=0;i<n;i++){bool c=(i<(int)core.size());int j=i-core.size();if(c||(a>>j&1)){G[i]|=1u<<n;G[n]|=1u<<i;}if(c||(b>>j&1)){G[i]|=1u<<(n+1);G[n+1]|=1u<<i;}}G[n]|=1u<<(n+1);G[n+1]|=1u<<n;return G;}
R full_residue(const vector<uint32_t>&G,uint32_t S){R r=ONE;while(S){int v=__builtin_ctz(S);S&=S-1;r=add(r,xx(full_residue(G,S&G[v])));}return r;}
uint64_t iters=0;
bool solve(const vector<int>&core,const vector<int>&out){int r=core.size(),m=out.size(),N=1<<m,all=N-1;
 vector<int> adj(m),toCore(m);for(int i=0;i<m;i++){for(int j=0;j<m;j++)if(orig[out[i]]>>out[j]&1)adj[i]|=1<<j;for(int j=0;j<r;j++)if(orig[out[i]]>>core[j]&1)toCore[i]|=1<<j;}
 vector<R> F(N),xF(N);vector<int> cm(N,-1);cm[0]=(1<<r)-1;F[0]=yy[r];
 vector<vector<R>> pp(m+1,vector<R>(r+1));for(int k=0;k<=r;k++){pp[0][k]=yy[k];for(int s=1;s<=m;s++)pp[s][k]=xx(pp[s-1][k]);}
 for(int s=1;s<N;s++){int j=__builtin_ctz(s),p=s&(s-1);if(cm[p]>=0 && (p&~adj[j])==0){cm[s]=cm[p]&toCore[j];F[s]=pp[__builtin_popcount(s)][__builtin_popcount((unsigned)cm[s])];}}
 for(int j=0;j<m;j++)for(int b=0;b<N;b+=2<<j)for(int s=b;s<b+(1<<j);s++)F[s+(1<<j)]=add(F[s+(1<<j)],F[s]);
 HTable hash(N);for(int i=0;i<N;i++){xF[i]=xx(F[i]);hash.insert(F[i],i);}R T=neg(invx(F[all]));
 // Enumerate each M and its possible intersections I with N.
 for(int M=0;M<N;M++){R t=sub(T,F[M]);int I=M;while(true){R need=sub(t,xF[I]);for(int v=hash.lookup(need);v;v=hash.next[v-1]){int K=v-1;if((K&M)==I && M<=K){auto G=make_graph(core,out,M,K);if(full_residue(G,(1u<<G.size())-1)!=ZERO){cerr<<"INTERNAL ERROR\n";exit(2);}cout<<"FOUND r="<<r<<" m="<<m<<" M="<<M<<" N="<<K<<"\ncore";for(int x:core)cout<<" "<<x;cout<<"\nout";for(int x:out)cout<<" "<<x;cout<<"\nmasks";for(auto x:G)cout<<" "<<x;cout<<"\n";return true;}}
 iters++;if(I==0)break;I=(I-1)&M;}}
 return false;
}
int main(int argc,char**argv){yy[0]=ONE;for(int k=1;k<28;k++)yy[k]=add(yy[k-1],xx(yy[k-1]));int shard=argc>1?atoi(argv[1]):0,ns=argc>2?atoi(argv[2]):1,mode=argc>3?atoi(argv[3]):0;int t=0,cases=0;auto start=chrono::steady_clock::now();
 for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)for(int c=b+1;c<27;c++){
 int ncore=(a<14)+(b<14)+(c<14);if(mode==1 && ncore!=3)continue;if(mode==2 && ncore==3)continue;
 if((t++)%ns!=shard)continue;vector<int> core,out;for(int i=0;i<27;i++)if(i!=a&&i!=b&&i!=c)(i<14?core:out).push_back(i);
 if(solve(core,out)){cerr<<"deletions "<<a<<" "<<b<<" "<<c<<"\n";return 0;}cases++;if(cases%50==0)cerr<<"shard "<<shard<<" cases "<<cases<<" iterations "<<iters<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";}
 cout<<"EXACT NO WITNESS shard "<<shard<<" / "<<ns<<" mode="<<mode<<" cases="<<cases<<" iterations="<<iters<<"\n";}
