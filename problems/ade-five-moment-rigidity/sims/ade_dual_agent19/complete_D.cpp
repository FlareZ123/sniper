// Exact signed D completion for reduced A/E residue pairs. C++17.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <algorithm>
using namespace std;
using I=int64_t;using V=array<I,7>;
constexpr int N=149;
I C[150][8],F[150][8][150];V A[150];int d[150];
I nodes,prunes,leaves,hits;
// A formal D1 is forbidden; allowed D2,D3 encode A1 pairs and A3.
I U(int b,int m,int j){return (b/m)*C[m][j]+C[b%m][j];}
void searchD(int m,int p,int n,const V&t){
 ++nodes;assert(t[0]==p-n);
 for(int j=7;j>=2;--j)if(t[j-1]>U(p,m,j)||t[j-1]<-U(n,m,j)){++prunes;return;}
 for(int j=7;j>=2;--j){I f=(m-j+1)*t[j-2]-j*t[j-1];if(f>F[m][j][p]||f<-F[m][j][n]){++prunes;return;}}
 if(m==7){++leaves;V a{};for(int j=6;j>=0;--j){I x=t[j];for(int i=j+1;i<7;++i)x-=C[i+1][j+1]*a[i];a[j]=x;int k=j+1;if(k==1&&x!=0)return;if(x>p/k||x<-n/k)return;if(x>=0)p-=int(x)*k;else n+=int(x)*k;}
 ++hits;cout<<"D hit:";for(int j=1;j<=7;++j)if(a[j-1])cout<<' '<<j<<':'<<a[j-1];for(int j=8;j<=N;++j)if(d[j])cout<<' '<<j<<':'<<d[j];cout<<'\n';return;}
 d[m]=0;searchD(m-1,p,n,t);for(int s:{1,-1}){V u=t;int q=s>0?p:n;for(int k=1;k*m<=q;++k){d[m]=s*k;for(int j=0;j<7;++j)u[j]-=s*A[m][j];searchD(m-1,p-(s>0?k*m:0),n-(s<0?k*m:0),u);}}d[m]=0;
}
int main(){C[0][0]=1;for(int i=1;i<=N;++i){C[i][0]=1;for(int j=1;j<=7;++j)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int i=1;i<=N;++i)for(int j=1;j<=7;++j)A[i][j-1]=C[i][j];
 // F[m][j][b] maximizes sum (m-k)*binom(k,j-1) over partitions of rank <= b, allowed 1..m. Allowing rank 1 is only a relaxation.
 for(int m=7;m<=N;++m)for(int j=2;j<=7;++j)for(int b=1;b<=N;++b)for(int k=1;k<=min(m,b);++k)F[m][j][b]=max(F[m][j][b],F[m][j][b-k]+(m-k)*C[k][j-1]);
 int cases;assert(bool(cin>>cases));for(int i=0;i<cases;++i){int p,n;V t{};assert(bool(cin>>p>>n)&&p>=0&&p<=N&&n>=0&&n<=N);for(auto& x:t)assert(bool(cin>>x));assert(t[0]==p-n);nodes=prunes=leaves=hits=0;searchD(max(7,max(p,n)),p,n,t);cout<<"case="<<i<<" p="<<p<<" n="<<n<<" nodes="<<nodes<<" prunes="<<prunes<<" leaves="<<leaves<<" hits="<<hits<<'\n';}
}
