#include <array>
#include <vector>
#include <map>
#include <set>
#include <unordered_set>
#include <iostream>
#include <fstream>
#include <string>
#include <algorithm>
#include <chrono>
#include <cassert>
#include <numeric>
#include <cstdint>
using namespace std;
constexpr int N=10; using I=long long; using Vec=array<I,N>; using Matrix=vector<Vec>;
const int S=1445;vector<int>C,CX;array<vector<Vec>,4>B;
set<I> bad;unordered_set<I> factored;
void factors(I n){n=abs(n);if(n<=1||!factored.insert(n).second)return;for(I d=2;d*d<=n;d+=(d==2?1:2))if(n%d==0){if(d>=7)bad.insert(d);while(n%d==0)n/=d;}if(n>=7)bad.insert(n);}
int pivot(const Vec &v){for(int i=0;i<N;i++)if(v[i])return i;return N;}
I gc(const Vec&v){I g=0;for(I a:v)g=gcd(g,a);return abs(g);}
I mul(I a,I b){__int128 c=(__int128)a*b;assert(c>=INT64_MIN&&c<=INT64_MAX);return c;}
Vec prim(Vec v){I g=gc(v);if(!g)return v;factors(g);if(v[pivot(v)]<0)g=-g;for(auto&a:v)a/=g;return v;}
I denom(const Matrix&A){I d=1;for(auto&r:A)d=lcm(d,r[pivot(r)]);factors(d);return d;}
Vec reduce(const Vec&v,const Matrix&A,I d){Vec w;for(int j=0;j<N;j++)w[j]=mul(d,v[j]);for(auto&r:A){int j=pivot(r);I t=mul(v[j],d/r[j]);if(t)for(int k=j;k<N;k++)w[k]-=mul(t,r[k]);}return w;}
Vec diff(Vec a,const Vec&b){for(int j=0;j<N;j++)a[j]-=b[j];return a;}
Matrix add(Matrix A,Vec v){int j=pivot(v);assert(j<N);v=prim(v);factors(v[j]);for(auto&r:A){I t=r[j];if(t){for(int k=0;k<N;k++)r[k]=mul(v[j],r[k])-mul(t,v[k]);r=prim(r);factors(r[pivot(r)]);}}A.insert(lower_bound(A.begin(),A.end(),j,[](const Vec&r,int j){return pivot(r)<j;}),v);return A;}
string key(const Matrix&A){string s;for(auto&r:A)for(I v:r){assert(v>=INT32_MIN&&v<=INT32_MAX);uint32_t t=v;for(int j=0;j<4;j++)s+=char(t>>(8*j));}return s;}
struct Search{
 array<int,4> lim;unordered_set<string> seen;set<string>& sol;long long nodes=0;
 Search(array<int,4> l,set<string>&s):lim(l),sol(s){}
 void rec(Matrix A){if(A.size()>=N)return;string k=key(A);if(!seen.insert(k).second)return;nodes++;
 int chosen=-1;vector<Vec> pts;I d=denom(A);
 for(int l=2;l<=4;l++)for(int j=0;j<4;j++)if(lim[j]==l){vector<Vec> v;for(auto&b:B[j]){Vec q=reduce(b,A,d);if(find(v.begin(),v.end(),q)==v.end()){v.push_back(q);if(v.size()>l)break;}}if(v.size()>l){chosen=j;pts=move(v);goto found;}}
 found: if(chosen<0){sol.insert(k);return;}
 for(size_t i=0;i<pts.size();i++)for(size_t j=0;j<i;j++){Vec w=diff(pts[i],pts[j]);factors(gc(w));rec(add(A,w));}
 }
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):0,hi=argc>2?atoi(argv[2]):22;
 for(int m=0;m<4096;m++){int a=0;for(int i=0;i<12;i++)if(m>>i&1)a^=i+4;if(a==0){C.push_back(m);if(__builtin_popcount(m&S)==2)CX.push_back(m);}}assert(CX.size()==120);
 ifstream in("proj_patterns.txt");array<int,12> y;int n=0;long long totalnodes=0;while(in>>y[0]){for(int i=1;i<12;i++)in>>y[i];if(n<lo||n>=hi){n++;continue;}for(int j=0;j<4;j++)B[j].clear();for(int m:CX){int yy=0;for(int i=0;i<12;i++)yy+=y[i]*((m>>i&1)?-1:1);assert(yy==-6||yy==-2||yy==2||yy==6);int j=(yy+6)/4;Vec v;for(int i=0;i<N;i++)v[i]=(m>>(i+2))&1;B[j].push_back(v);}
 set<array<int,4>> limits;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){array<int,4>l={2,2,2,2};l[i]=3;l[j]=999;limits.insert(l);}for(int i=0;i<4;i++){array<int,4>l={3,3,3,3};l[i]=4;limits.insert(l);}
 set<string> sol;long long nodes=0;auto st=chrono::steady_clock::now();for(auto l:limits){Search s(l,sol);s.rec({});nodes+=s.nodes;}int dims[11]={};for(auto&s:sol)dims[N-s.size()/(4*N)]++;cout<<"Q pattern="<<n<<" nodes="<<nodes<<" solutions="<<sol.size()<<" dims=";for(int i=1;i<=N;i++)if(dims[i])cout<<i<<":"<<dims[i]<<",";cout<<" bad=";for(I a:bad)cout<<a<<",";cout<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;totalnodes+=nodes;
 ofstream out("arr_Q_"+to_string(n)+".txt");for(auto&s:sol){out<<s.size()/(4*N);for(size_t j=0;j<s.size();j+=4){uint32_t t=0;for(int k=0;k<4;k++)t|=uint32_t((unsigned char)s[j+k])<<(8*k);out<<" "<<int32_t(t);}out<<"\n";}n++;}
 cout<<"total nodes "<<totalnodes<<" bad primes:";for(I a:bad)cout<<" "<<a;cout<<endl;
}
