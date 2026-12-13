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
using namespace std;
constexpr int N=10; using Vec=array<int,N>; using Matrix=vector<Vec>;
int p,inv[512],S=1445;vector<int>C,CX;array<vector<Vec>,4>B;array<vector<int>,4> BM;
int md(int x){x%=p;return x<0?x+p:x;}
int pivot(const Vec &v){for(int i=0;i<N;i++)if(v[i])return i;return N;}
Vec reduce(Vec v,const Matrix&A){for(const auto&r:A){int j=pivot(r),t=v[j];if(t)for(int k=j;k<N;k++)v[k]=md(v[k]-t*r[k]);}return v;}
Vec diff(Vec a,const Vec&b){for(int j=0;j<N;j++)a[j]=md(a[j]-b[j]);return a;}
Matrix add(Matrix A,Vec v){v=reduce(v,A);int j=pivot(v);if(j==N)return A;int t=inv[v[j]];for(int k=j;k<N;k++)v[k]=md(v[k]*t);for(auto&r:A){int t=r[j];if(t)for(int k=j;k<N;k++)r[k]=md(r[k]-t*v[k]);}A.insert(lower_bound(A.begin(),A.end(),j,[](const Vec&r,int j){return pivot(r)<j;}),v);return A;}
string key(const Matrix&A){string s;for(auto&r:A)for(int v:r){s+=char(v&255);s+=char(v>>8);}return s;}
struct Search{
 array<int,4> lim;unordered_set<string> seen;set<string>& sol;long long nodes=0;
 Search(array<int,4> l,set<string>&s):lim(l),sol(s){}
 void rec(Matrix A){if(A.size()>=N)return;string k=key(A);if(!seen.insert(k).second)return;nodes++;
 int chosen=-1;vector<Vec> pts;
 for(int l=1;l<=4;l++)for(int j=0;j<4;j++)if(lim[j]==l){vector<Vec> v;for(auto&b:B[j]){Vec q=reduce(b,A);if(find(v.begin(),v.end(),q)==v.end()){v.push_back(q);if(v.size()>l&&l>1)break;}}if(v.size()>l){chosen=j;pts=move(v);goto found;}}
 found: if(chosen<0){sol.insert(k);return;}
 if(lim[chosen]==1){for(size_t i=1;i<pts.size();i++){A=add(move(A),diff(pts[i],pts[0]));if(A.size()>=N)return;}rec(move(A));return;}
 for(size_t i=0;i<pts.size();i++)for(size_t j=0;j<i;j++)rec(add(A,diff(pts[i],pts[j])));
 }
};
int main(int argc,char**argv){p=argc>1?atoi(argv[1]):7;int lo=argc>2?atoi(argv[2]):0,hi=argc>3?atoi(argv[3]):22;assert(p<512);for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(md(i*j)==1){inv[i]=j;break;}}
 for(int m=0;m<4096;m++){int a=0;for(int i=0;i<12;i++)if(m>>i&1)a^=i+4;if(a==0){C.push_back(m);if(__builtin_popcount(m&S)==2)CX.push_back(m);}}assert(CX.size()==120);
 ifstream in("proj_patterns.txt");array<int,12> y;int n=0;long long totalnodes=0;while(in>>y[0]){for(int i=1;i<12;i++)in>>y[i];if(n<lo||n>=hi){n++;continue;}for(int j=0;j<4;j++){B[j].clear();BM[j].clear();}for(int m:CX){int yy=0;for(int i=0;i<12;i++)yy+=y[i]*((m>>i&1)?-1:1);assert(yy==-6||yy==-2||yy==2||yy==6);int j=(yy+6)/4;Vec v;for(int i=0;i<N;i++)v[i]=(m>>(i+2))&1;B[j].push_back(v);BM[j].push_back(m);}
 set<array<int,4>> limits;for(int i=0;i<4;i++)for(int j=0;j<4;j++)if(i!=j){array<int,4>l={2,2,2,2};l[i]=3;l[j]=999;limits.insert(l);}for(int i=0;i<4;i++){array<int,4>l={3,3,3,3};l[i]=4;limits.insert(l);}
 set<string> sol;long long nodes=0;auto st=chrono::steady_clock::now();for(auto l:limits){Search s(l,sol);s.rec({});nodes+=s.nodes;}int dims[11]={};for(auto&s:sol)dims[N-s.size()/(2*N)]++;cout<<"p="<<p<<" pattern="<<n<<" nodes="<<nodes<<" solutions="<<sol.size()<<" dims=";for(int i=1;i<=N;i++)if(dims[i])cout<<i<<":"<<dims[i]<<",";cout<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;totalnodes+=nodes;
 ofstream out("arr_"+to_string(p)+"_"+to_string(n)+".txt");for(auto&s:sol){out<<s.size()/(2*N);for(size_t j=0;j<s.size();j+=2)out<<" "<<(int((unsigned char)s[j])+256*int((unsigned char)s[j+1]));out<<"\n";}n++;}
 cout<<"total nodes "<<totalnodes<<endl;
}
