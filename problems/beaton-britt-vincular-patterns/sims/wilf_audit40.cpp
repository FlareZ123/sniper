// Literal occurrence test and exact insertion-tree audit, independent of A47 DP.
// g++ -O3 -std=c++17 wilf_audit40.cpp -o wilf_audit40 && ./wilf_audit40 9
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using V=std::vector<int>;using L=std::pair<int,int>;
bool avA(const V& p){int n=p.size();for(int i=0;i+3<n;i++)for(int j=i+2;j+1<n;j++)if(p[i]<p[j]&&p[j]<p[i+1])for(int k=j+1;k<n;k++)if(p[j]<p[k]&&p[k]<p[i+1])return false;return true;}
bool avB(const V& p){int n=p.size();for(int j=1;j+2<n;j++)for(int i=0;i<j;i++)if(p[j]<p[i]&&p[i]<p[j+1])for(int k=j+2;k<n;k++)if(p[i]<p[k]&&p[k]<p[j+1])return false;return true;}
V insmin(V p,int q){for(int& x:p)x++;p.insert(p.begin()+q,0);return p;}
V append(V p,int q){for(int& x:p)if(x>=q)x++;p.push_back(q);return p;}
V active(const V& p){V a;int n=p.size();for(int i=0;i<n;i++){bool ok=true;for(int j=i+1;j<n;j++)for(int k=j+1;k<n;k++)if(p[j]<p[k]&&p[k]<p[i])ok=false;if(ok)a.push_back(p[i]);}return a;}
V comp(const V& p){V a=active(p),c;while(!a.empty()){auto it=std::min_element(a.begin(),a.end());int m=it-a.begin()+1;for(int i=0;i<m;i++)for(int j=m;j<(int)a.size();j++)assert(a[i]<a[j]);c.push_back(m);a.erase(a.begin(),it+1);}return c;}
L lab(const V& p){int h=0,k=0;for(int q=0;q<=(int)p.size();q++)if(avB(append(p,q))){if(q<=p.back())h++;else k++;}assert(h>0&&k>0);return {k,h};}
std::map<V,int> ck(const V& c){std::map<V,int> r;int p=0;for(int i=0;i<(int)c.size();i++){for(int t=1;t<=c[i];t++){V z={p+1,t};z.insert(z.end(),c.begin()+i+1,c.end());r[z]++;}p+=c[i];}r[V{p+1}]++;return r;}
std::map<L,int> sk(L hk){auto [h,k]=hk;std::map<L,int> r;for(int i=1;i<=h;i++)r[{i,k+1}]++;for(int j=1;j<=k;j++)r[{h+j,k+1-j}]++;return r;}
int main(int argc,char**argv){int N=argc>1?std::stoi(argv[1]):9;uint64_t ca=0,cb=0,checks=0;for(int n=1;n<=N;n++){V p(n);std::iota(p.begin(),p.end(),0);uint64_t a=0,b=0;std::map<int,int> histA,histB;do{if(avA(p)){a++;V c=comp(p);int mass=std::accumulate(c.begin(),c.end(),0);histA[mass+1]++;std::map<V,int> got;for(int q=0;q<=n;q++){V z=insmin(p,q);if(avA(z))got[comp(z)]++;checks++;}assert(got==ck(c));}if(avB(p)){b++;L h=lab(p);histB[h.first+h.second]++;std::map<L,int> got;for(int q=0;q<=n;q++){V z=append(p,q);if(avB(z))got[lab(z)]++;checks++;}assert(got==sk(h));}}while(std::next_permutation(p.begin(),p.end()));assert(a==b&&histA==histB);ca+=a;cb+=b;std::cout<<n<<" "<<a<<" "<<b<<" active-hist PASS"<<std::endl;}std::cout<<"TOTAL literal parents "<<ca+cb<<" insertions "<<checks<<" PASS\n";}
