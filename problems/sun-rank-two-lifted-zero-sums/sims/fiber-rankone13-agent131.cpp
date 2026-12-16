#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <fstream>
#include <cstdint>
using namespace std;
constexpr int P=13,H=P-1,T=P-1;
using R=array<uint8_t,T+1>;
int inv[P];int mod(int x){x%=P;return x<0?x+P:x;}
struct Basis{array<R,T> row{};unsigned mask=0;bool add(R x){for(int i=0;i<T;i++)if(x[i]){int c=x[i];if(mask>>i&1){for(int j=i;j<=T;j++)x[j]=mod(x[j]-c*row[i][j]);}else{int u=inv[c];for(int j=i;j<=T;j++)x[j]=mod(x[j]*u);row[i]=x;mask|=1u<<i;return true;}}return !x[T];}};
int cap=24,maxmult=12;array<int,T> counts{};int occ[T],nocc=0;long long hist[25]{},visits=0;int maxextra[13][25]{},maxtriple[25]{}, maxlen[13]{}, maxlen_at[13][13]{};ofstream out;
bool recRel(int j,int n,int s,R&r,int k,int c,Basis&b){if(n&&mod(s+c*(k+1))==0){r[k]=c;r[T]=mod(-(s+c*(k+1))/P);if(!b.add(r))return false;r[k]=r[T]=0;}
 if(n+c==P)return true;for(int z=j;z<nocc;z++){int i=occ[z];for(int t=1;t<=min(counts[i],P-n-c);t++){r[i]=t;if(!recRel(z+1,n+t,s+t*(i+1),r,k,c,b))return false;}r[i]=0;}return true;}
void dfs(int k,int n,const Basis&b){++visits;++hist[n];int A=0,X=0,Z=0;for(int a:counts){A=max(A,a);X+=max(0,a-2);Z+=a>=3;}maxextra[A][n]=max(maxextra[A][n],X);maxtriple[n]=max(maxtriple[n],Z);maxlen[A]=max(maxlen[A],n);for(int a:counts)maxlen_at[A][a]=max(maxlen_at[A][a],n);if(out){for(int a:counts)out<<a<<',';out<<'\n';}if(n==cap)return;
 for(int i=k;i<T;i++){Basis cur=b;if(nocc==0){R r{};r[i]=1;cur.add(r);}for(int c=1;c<=min(maxmult,cap-n);c++){R r{};if(!recRel(0,0,0,r,i,c,cur))break;counts[i]=c;occ[nocc++]=i;dfs(i+1,n+c,cur);--nocc;counts[i]=0;}}
}
int main(int argc,char**argv){if(argc>1)cap=atoi(argv[1]);if(argc>2)maxmult=atoi(argv[2]);if(cap<0||cap>24||maxmult<1||maxmult>12)return 2;if(argc>3)out.open(argv[3]);for(int i=1;i<P;i++)for(int j=1;j<P;j++)if(i*j%P==1)inv[i]=j;dfs(0,0,Basis{});cout<<"visits "<<visits<<"\n";for(int n=0;n<=cap;n++)cout<<n<<" "<<hist[n]<<" triples "<<maxtriple[n]<<"\n";for(int A=1;A<=maxmult;A++){int z=0,m=0;for(int a=1;a<=A;a++){m=max(m,maxlen[a]);for(int n=0;n<=cap;n++)z=max(z,maxextra[a][n]);}cout<<"A<="<<A<<" max excess beyond2 "<<z<<" max length "<<m<<" exact max length "<<maxlen[A]<<"\n";}}
