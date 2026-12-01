// Enumerate globally admissible high-degree parts of full-support ternary slopes.
#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cassert>
#include <algorithm>
#include <chrono>
#include <fstream>
using namespace std;
constexpr int N=40,D=18,M=11,B=177147,H=2187,L=59049;
int p3[19],lp[M],EI[17][27],LC[M][17],G[D][N*M];
int ad729[729][729],ad243[243][243];
inline int addkey(int a,int b){return ad729[a%729][b%729]+729*ad243[a/729][b/729];}
inline int digit(int a,int j){return a/p3[j]%3;}
int encode(const int*a,int n){int z=0;for(int j=0;j<n;++j)z+=p3[j]*a[j];return z;}
int negkey(int a,int n){int s=0;for(int j=0;j<n;++j)s+=p3[j]*((3-digit(a,j))%3);return s;}
int md(int a){a%=3;return a<0?a+3:a;}
array<int,27> fullrow[27];int nlp[6];
struct Rec{uint32_t key,subset;};
vector<Rec> halves[2][729];
vector<uint32_t> allowed[B];
vector<int> keys;
int synd[27],contrib[27];
void enum_half(int start,int len,int which,int mask,int s,int key){if(len==0){halves[which][s].push_back({uint32_t(key),uint32_t(mask)});return;}enum_half(start+1,len-1,which,mask,s,key);int t=0;for(int j=0;j<6;++j)t+=p3[j]*((digit(s,j)+digit(synd[start],j))%3);enum_half(start+1,len-1,which,mask|(1U<<start),t,addkey(key,contrib[start]));}
array<int,N> lcon[H];
int outs(const int*p,int i){int z[M];for(int j=0;j<M;++j){int s=0;for(int k=0;k<D;++k)s+=p[k]*G[k][i*M+j];z[j]=s%3;}return encode(z,M);}
int main(int argc,char**argv){p3[0]=1;for(int i=1;i<=18;++i)p3[i]=3*p3[i-1];for(int&i:lp)assert(scanf("%d",&i)==1);for(auto&r:EI)for(int&i:r)assert(scanf("%d",&i)==1);for(auto&r:LC)for(int&i:r)assert(scanf("%d",&i)==1);for(auto&r:G)for(int&i:r)assert(scanf("%d",&i)==1);
 for(int a=0;a<729;++a)for(int b=0;b<729;++b){int s=0;for(int j=0;j<6;++j)s+=p3[j]*((digit(a,j)+digit(b,j))%3);ad729[a][b]=s;}for(int a=0;a<243;++a)for(int b=0;b<243;++b){int s=0;for(int j=0;j<5;++j)s+=p3[j]*((digit(a,j)+digit(b,j))%3);ad243[a][b]=s;}
 bool has[17]={};for(int j:lp)has[j]=true;int k=0;for(int i=0;i<17;++i)if(!has[i])nlp[k++]=i;assert(k==6);
 for(int t=0;t<27;++t){int z[M],r[6];for(int j=0;j<M;++j)z[j]=EI[lp[j]][t];for(int j=0;j<6;++j){int s=EI[nlp[j]][t];for(int l=0;l<M;++l)s-=z[l]*LC[l][nlp[j]];r[j]=md(s);}synd[t]=encode(r,6);contrib[t]=encode(z,M);}
 // The all-one sign vector has zero high coefficients. Flipping any of its
 // 27 entries to 2 adds exactly the corresponding transform column.
 enum_half(0,13,0,0,0,0);enum_half(13,14,1,0,0,0);
 uint64_t count=0;for(int s=0;s<729;++s)for(auto&a:halves[0][s])for(auto&b:halves[1][negkey(s,6)]){int key=addkey(a.key,b.key);allowed[key].push_back(a.subset|b.subset);++count;}
 size_t maxlocal=0;for(int i=0;i<B;++i)if(allowed[i].size()){keys.push_back(i);maxlocal=max(maxlocal,allowed[i].size());}printf("local full-support sign vectors=%llu high keys=%zu maxlist=%zu zero-high=%zu\n",(unsigned long long)count,keys.size(),maxlocal,allowed[0].size());fflush(stdout);
 if(argc>1){ofstream f(argv[1]);for(int i:keys){f<<i;for(auto m:allowed[i])f<<" "<<m;f<<"\n";}}
 // RREF on the global high code in the natural order: the first block
 // supplies all 11 coordinates, the next block supplies 7 residual pivots.
 int rank=0,piv[D];for(int j=0;j<N*M&&rank<D;++j){int i=rank;while(i<D&&!G[i][j])++i;if(i==D)continue;for(int c=0;c<N*M;++c)swap(G[i][c],G[rank][c]);int s=G[rank][j];for(int c=0;c<N*M;++c)G[rank][c]=G[rank][c]*s%3;for(int r=0;r<D;++r)if(r!=rank){s=G[r][j];if(s)for(int c=0;c<N*M;++c)G[r][c]=md(G[r][c]-s*G[rank][c]);}piv[rank++]=j;}assert(rank==D);for(int j=0;j<M;++j)assert(piv[j]==j);assert(piv[D-1]<2*M);
 for(int b=0;b<H;++b){int p[D]={};for(int j=0;j<7;++j)p[M+j]=digit(b,j);for(int i=0;i<N;++i)lcon[b][i]=outs(p,i);assert(lcon[b][0]==0);}
 // Symmetry: if global high part nonzero, move a nonzero block to direction 0,
 // then use global sign to normalize first nonzero local pivot to 1.
 uint64_t visits=0,passed=0,nonzero=0;array<uint64_t,N> survived{};auto start=chrono::steady_clock::now();
 for(int a:keys){if(!a)continue;int j=0;while(!digit(a,j))++j;if(digit(a,j)!=1)continue;int p[D]={};for(int j=0;j<M;++j)p[j]=digit(a,j);array<int,N> base{};for(int i=0;i<N;++i)base[i]=outs(p,i);assert(base[0]==a);++nonzero;
 for(int b=0;b<H;++b){++visits;bool good=true;for(int i=1;i<N;++i){int z=addkey(base[i],lcon[b][i]);if(allowed[z].empty()){good=false;break;}++survived[i];}if(!good)continue;++passed;printf("HIGH %llu: a=%d b=%d keys",(unsigned long long)passed,a,b);for(int i=0;i<N;++i)printf(" %d",addkey(base[i],lcon[b][i]));puts("");fflush(stdout);}
 }
 printf("FINAL normalized_first=%llu visits=%llu passed=%llu elapsed=%.3f\n",(unsigned long long)nonzero,(unsigned long long)visits,(unsigned long long)passed,chrono::duration<double>(chrono::steady_clock::now()-start).count());printf("survivors by prefix:");for(int i=1;i<N;++i)printf(" %llu",(unsigned long long)survived[i]);puts("");
}
