#include <array>
#include <vector>
#include <map>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;
using V=array<int,21>;
int mul(int a,int b){int c=0;for(int i=0;i<2;++i){if(b&1)c^=a;b>>=1;a<<=1;if(a&4)a^=7;}return c;}
int par(V const&v){int s=0;for(int i=0;i<21;++i)s|=(v[i]&1)<<i;return s;}
int main(){vector<array<int,3>> pts;for(int a=0;a<4;a++)for(int b=0;b<4;b++)for(int c=0;c<4;c++)if((a?a:b?b:c)==1)pts.push_back({a,b,c});assert(pts.size()==21);vector<V> cols;for(auto g:pts){V v{};for(int i=0;i<21;i++){int d=0;for(int j=0;j<3;j++)d^=mul(g[j],pts[i][j]);v[i]=d!=0;}cols.push_back(v);}
 vector<V> basis,even;array<int,21> piv{};array<V,21> pvec{};
 for(auto v:cols){int k=par(v);for(int i=20;i>=0;i--)if(k>>i&1){if(!piv[i]){piv[i]=k;pvec[i]=v;basis.push_back(v);break;}k^=piv[i];for(int j=0;j<21;j++)v[j]=(v[j]+4-pvec[i][j])%4;}if(!k)even.push_back(v);}
 for(auto v:basis){for(int&x:v)x=(2*x)%4;even.push_back(v);}vector<V> hi;array<int,21> piv2{};for(auto v:even){int k=0;for(int i=0;i<21;i++){assert(v[i]%2==0);k|=(v[i]/2)<<i;}for(int i=20;i>=0;i--)if(k>>i&1){if(!piv2[i]){piv2[i]=k;hi.push_back(v);break;}k^=piv2[i];}}
 cerr<<"ranks "<<basis.size()<<" "<<hi.size()<<endl;assert(basis.size()==9&&hi.size()==11);basis.insert(basis.end(),hi.begin(),hi.end());map<array<int,4>,int> pats;map<array<int,4>,V> wit;
 V w{};int prev=0;for(int i=0;i<(1<<20);i++){int gray=i^(i>>1);if(i){int j=__builtin_ctz(gray^prev),a=(gray>>j&1)?1:3;for(int k=0;k<21;k++)w[k]=(w[k]+a*basis[j][k])%4;}prev=gray;array<int,4> c{};for(int j:w)c[j]++;pats[c]++;wit[c]=w;}
 cerr<<"patterns "<<pats.size()<<endl;for(auto [c,n]:pats){for(int x:c)cout<<x<<" ";cout<<n;for(int x:wit[c])cout<<" "<<x;cout<<"\n";}
}
