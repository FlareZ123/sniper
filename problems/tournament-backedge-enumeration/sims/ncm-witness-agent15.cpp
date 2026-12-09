#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
int bit(int n,int i,int j){return i*(2*n-i-1)/2+j-i-1;}
bool arc(int n,U m,int i,int j){return i<j ? !(m>>bit(n,i,j)&1) : (m>>bit(n,j,i)&1);}
U reordered(int n,U m,const vector<int>& p){U v=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(arc(n,m,p[j],p[i]))v|=U(1)<<bit(n,i,j);return v;}
vector<pair<int,int>> edges(int n,U m){vector<pair<int,int>> a;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(m>>bit(n,i,j)&1)a.emplace_back(i,j);return a;}
bool ncm(int n,U m){auto a=edges(n,m);vector<int>d(n);for(auto [i,j]:a){if(++d[i]>1||++d[j]>1)return false;for(auto [k,l]:a)if(i<k&&k<j&&j<l)return false;}return true;}
bool normalized(int n,U m){for(int i=0;i+1<n;++i)if(m>>bit(n,i,i+1)&1)return false;return true;}
vector<U> patterns(int n,int l,int r){if(l>=r)return {0};vector<U> a=patterns(n,l+1,r);for(int j=l+1;j<r;++j){auto b=patterns(n,l+1,j),c=patterns(n,j+1,r);for(U x:b)for(U y:c)a.push_back(x|y|(U(1)<<bit(n,l,j)));}return a;}
int tri(int n,U m){auto a=edges(n,m);int c=0;for(auto [i,j]:a)if(j==i+2)++c;return c;}
long long factor(int n,U m){vector<bool> used(n);for(auto [i,j]:edges(n,m))used[i]=used[j]=true;long long p=1,a=0,b=1;for(int i=0;i<n;++i){if(used[i]){p*=b;a=0;b=1;}else{long long t=a+b;a=b;b=t;}}return p*b;}
int pow3(int x){int a=1;while(x--)a*=3;return a;}
int main(){for(int n=1;n<=8;++n){auto pat=patterns(n,0,n);set<U> remaining(pat.begin(),pat.end());map<int,int> histogram;long long norders=0,nlabel=0;while(!remaining.empty()){U m=*remaining.begin();vector<int> p(n);iota(p.begin(),p.end(),0);int autom=0,all=0,norm=0,c=-1;long long pred=-1;set<U> normalPatterns;do{U v=reordered(n,m,p);if(v==m)++autom;if(!remaining.count(v)&&!ncm(n,v))continue;if(!ncm(n,v))continue;++all;remaining.erase(v);if(normalized(n,v)){++norm;normalPatterns.insert(v);int t=tri(n,v);long long f=factor(n,v);if(c<0){c=t;pred=f;}else assert(c==t&&pred==f);}}while(next_permutation(p.begin(),p.end()));assert(c>=0&&normalPatterns.size()==1);assert(autom==pow3(c)&&norm==autom&&all==autom*pred);++histogram[c];norders+=all/autom;long long f=1;for(int i=2;i<=n;++i)f*=i;assert(f%autom==0);nlabel+=f/autom;}
assert(norders==(long long)pat.size());cout<<"n="<<n<<" Motzkin="<<pat.size()<<" labelled="<<nlabel<<" histogram=";for(auto [c,k]:histogram)cout<<c<<":"<<k<<",";cout<<"\n";}
// All cross-arcs on two or three directed-triangle blocks.
for(int n:{6,9}){U m=0;for(int i=0;i<n;i+=3)m|=U(1)<<bit(n,i,i+2);int tested=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)if(i/3!=j/3){U v=m^(U(1)<<bit(n,i,j));vector<int> p(n);iota(p.begin(),p.end(),0);do{assert(!ncm(n,reordered(n,v,p)));}while(next_permutation(p.begin(),p.end()));++tested;}cout<<"sensitive n="<<n<<" cross-arcs="<<tested<<"\n";}}
