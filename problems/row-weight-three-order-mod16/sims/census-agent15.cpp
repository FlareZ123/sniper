#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mat=array<array<int,6>,6>;
int n; vector<int> rows, irreduc;
int mm(int a,int b,int f){int x=0;while(b){if(b&1)x^=a;b>>=1;a<<=1;if(a&(1<<(n-1)))a^=f;}return x;}
int mp(int a,int e,int f){int p=1;while(e){if(e&1)p=mm(p,a,f);a=mm(a,a,f);e>>=1;}return p;}
int D;
bool primitive(int f){if(mp(2,D,f)!=1)return false;for(int e=1;e<D;e++)if(D%e==0&&mp(2,e,f)==1)return false;return true;}
Mat mul(const Mat &a,const Mat &b){Mat c{};for(int i=0;i<n;i++)for(int k=0;k<n;k++)for(int j=0;j<n;j++)c[i][j]=(c[i][j]+a[i][k]*b[k][j])&7;return c;}
Mat ident(){Mat I{};for(int i=0;i<n;i++)I[i][i]=1;return I;}
Mat power(Mat a,int e){Mat p=ident();while(e){if(e&1)p=mul(p,a);a=mul(a,a);e>>=1;}return p;}
int r[6];uint64_t total, good, full;array<uint64_t,64> bypoly{},fullpoly{};
int act(int v){int x=0;while(v){int j=__builtin_ctz((unsigned)v);v&=v-1;x^=r[j];}return x;}
void visit(){++total;int a[6]={3};for(int i=1;i<n;i++)a[i]=act(a[i-1]);int ffound=0;for(int f:irreduc){int x=0;for(int i=0;i<n;i++)if(f>>i&1)x^=a[i];if(!x){assert(!ffound);ffound=f;}}if(!ffound)return;++good;++bypoly[ffound];Mat a8{};for(int i=0;i<n;i++)for(int j=0;j<n;j++)a8[i][j]=(r[i]>>j)&1;bool maximal=power(a8,2*D)!=ident();if(maximal){++full;++fullpoly[ffound];}}
void dfs(int i){if(i==n){visit();return;}for(int x:rows){r[i]=x;dfs(i+1);}}
int main(){for(n=5;n<=6;n++){D=(1<<(n-1))-1;rows.clear();irreduc.clear();for(int x=0;x<(1<<n);x++)if(__builtin_popcount((unsigned)x)==3)rows.push_back(x);for(int f=(1<<(n-1))+1;f<(1<<n);f+=2)if(primitive(f))irreduc.push_back(f);assert(irreduc.size()==(n==5?2:6));cout<<"n="<<n<<" polynomials:";for(int f:irreduc)cout<<" "<<f;cout<<"\n";for(int first:{7,14}){total=good=full=0;bypoly={};fullpoly={};r[0]=first;dfs(1);cout<<"first="<<first<<" total="<<total<<" Singer="<<good<<" maxLift="<<full<<"\n";for(int f:irreduc)cout<<"poly "<<f<<" "<<bypoly[f]<<" "<<fullpoly[f]<<"\n";}}}
