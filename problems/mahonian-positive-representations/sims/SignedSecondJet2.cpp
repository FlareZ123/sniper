// Literal signed second Euler-jet coefficients for the 32D mean-zero MAK lattice.
// Output: n, first signed derivative (constant+32 coefficients), second jet
// as C + 4 B*z + 4 z^T Q z, where x=r+2z.  r is a 32-bit residue.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
constexpr int D=32;
const array<int,34> piv={0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30};
using Raw=array<I,34>; using Row=array<I,D>; using Mat=array<Row,D>;
using W=vector<int>;
int typ(int a,int b,int c){int p=(a>b)+(a>c),q=(b>a)+(b>c);return 2*p+q-(q>p);}
Raw raw(const W&w){int n=w.size(),a=w[0],b=w[1],c=w[n-2],d=w[n-1];array<int,50> f{};
 f[typ(a,b,w[2])]++;f[6+typ(w[n-3],c,d)]++;
 for(int i=1;i<n-3;i++)f[12+typ(w[i],w[i+1],w[i+2])]++;
 for(int i=1;i<n-1;i++)f[18+typ(a,w[i],d)]++;
 for(int i=2;i<n;i++)f[24+typ(a,b,w[i])]++;
 for(int i=1;i<n-1;i++)f[30+typ(a,w[i],w[i+1])]++;
 for(int i=0;i<n-2;i++)f[36+typ(w[i],c,d)]++;
 for(int i=0;i<n-2;i++)f[42+typ(w[i],w[i+1],d)]++;
 f[48+(a>d)]++;Raw r{};for(int i=0;i<34;i++)r[i]=f[piv[i]];return r;
}
I mak(const W&w){I s=0;for(int i=0;i+1<(int)w.size();i++)if(w[i]>w[i+1]){s+=w[i+1]+1;for(int j=i+2;j<(int)w.size();j++)s+=(w[i+1]<w[j]&&w[j]<w[i]);}return s;}
Raw sums(int n){W w(n);iota(w.begin(),w.end(),0);Raw s{};do{auto f=raw(w);for(int i=0;i<34;i++)s[i]+=f[i];}while(next_permutation(w.begin(),w.end()));return s;}
struct Embed{Row u{},v{};array<int,D> p{};Embed(){auto A=sums(4),B=sums(5);I det=A[0]*B[8]-A[8]*B[0];assert(det);int j=0;for(int i=0;i<34;i++)if(i!=0&&i!=8){I a=-A[i]*B[8]+A[8]*B[i],b=-A[0]*B[i]+B[0]*A[i];assert(a%det==0&&b%det==0);u[j]=a/det;v[j]=b/det;p[j]=i;j++;}assert(j==D);}
 Row row(const W&w)const{auto f=raw(w);Row a{};for(int j=0;j<D;j++)a[j]=f[p[j]]+f[0]*u[j]+f[8]*v[j];return a;}};
template<class R>void print(const R& r){for(auto x:r)cout<<' '<<x;cout<<'\n';}
int main(int argc,char**argv){assert(argc==3);int hi=atoi(argv[1]);assert(4<=hi&&hi<=10);uint32_t r=stoul(argv[2],nullptr,0);Embed E;cout<<"residue "<<r<<'\n';for(int n=4;n<=hi;n++){W w(n);iota(w.begin(),w.end(),0);I count=0,s0=0,s1=0,s2=0;Row l{},b{},mean{};Mat q{};do{Row a=E.row(w);I f=mak(w);for(int j=0;j<D;j++)if((r>>j)&1)f+=a[j];I e=(f%2)?-1:1;s0+=e;s1+=e*f;s2+=e*f*f;int nz[D],k=0;for(int i=0;i<D;i++){mean[i]+=a[i];if(a[i])nz[k++]=i;}for(int h=0;h<k;h++){int i=nz[h];I t=e*a[i];l[i]+=t;b[i]+=t*f;for(int h2=h;h2<k;h2++){int j=nz[h2];q[i][j]+=t*a[j];}}count++;}while(next_permutation(w.begin(),w.end()));for(auto x:mean)assert(x==0);assert(count==[&]{I f=1;for(int i=2;i<=n;i++)f*=i;return f;}());cout<<"n "<<n<<" count "<<count<<" J0 "<<s0<<" J1 "<<s1<<" J2 "<<s2<<'\n';cout<<"L";print(l);cout<<"B";print(b);for(int i=0;i<D;i++){cout<<"Q";print(q[i]);} }
}
