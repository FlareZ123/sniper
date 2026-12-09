// Exact enumeration of rank-three, codimension-six primitive permanull cores over F5.
// A basis is normalized to the first three coordinate forms; enumerate the other six
// projective forms with repetitions. Test product in the exponent-four truncated ring,
// and every one-factor deletion in the exponent-five ring. No randomized decisions.
#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using V=array<int,3>; using Word=array<int,9>;
vector<V> dirs;
int p5(int a){a%=5;if(a<0)a+=5;return a;}
int inv(int a){for(int i=1;i<5;i++)if(p5(a*i)==1)return i;abort();}
V normalize(V v){for(int a:v)if(a){int k=inv(a);for(int &b:v)b=p5(b*k);return v;}abort();}
int index_of(V v){v=normalize(v);auto it=find(dirs.begin(),dirs.end(),v);if(it==dirs.end())abort();return it-dirs.begin();}
template<int cap> using Poly=array<uint8_t,cap*cap*cap>;
template<int cap> Poly<cap> mul(const Poly<cap>& a,const V& v){Poly<cap> b{};for(int x=0;x<cap;x++)for(int y=0;y<cap;y++)for(int z=0;z<cap;z++){int i=(x*cap+y)*cap+z,c=a[i];if(c){if(x+1<cap)b[i+cap*cap]=(b[i+cap*cap]+c*v[0])%5;if(y+1<cap)b[i+cap]=(b[i+cap]+c*v[1])%5;if(z+1<cap)b[i+1]=(b[i+1]+c*v[2])%5;}}return b;}
template<int cap> bool zero(const Poly<cap>& a){return all_of(a.begin(),a.end(),[](int c){return c==0;});}
Word w;uint64_t leaves=0,vanishing=0,pruned=0;vector<Word> prim;
bool primitive(){for(int skip=0;skip<9;skip++){if(skip>0&&w[skip]==w[skip-1])continue;Poly<5>a{};a[0]=1;for(int j=0;j<9;j++)if(j!=skip)a=mul<5>(a,dirs[w[j]]);if(zero<5>(a))return false;}return true;}
void rec(int depth,int start,const Poly<4>& a){if(depth==9){leaves++;if(!zero<4>(a))return;vanishing++;if(primitive()){Word q=w;sort(q.begin(),q.end());prim.push_back(q);}return;}if(zero<4>(a)){pruned++;return;}for(int i=start;i<(int)dirs.size();i++){w[depth]=i;auto b=mul<4>(a,dirs[i]);rec(depth+1,i,b);}}
using Mat=array<V,3>;
int det(const Mat& m){return p5(m[0][0]*(m[1][1]*m[2][2]-m[1][2]*m[2][1])-m[0][1]*(m[1][0]*m[2][2]-m[1][2]*m[2][0])+m[0][2]*(m[1][0]*m[2][1]-m[1][1]*m[2][0]));}
V matvec(const Mat&m,const V&v){V r{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)r[i]=p5(r[i]+m[i][j]*v[j]);return r;}
// All projective matrices: normalize the first nonzero matrix entry to one.
vector<Mat> pgl(){vector<Mat> g;int limit=1;for(int i=0;i<9;i++)limit*=5;for(int n=1;n<limit;n++){int t=n;Mat m{};bool first=false,ok=true;for(int i=0;i<9;i++){int a=t%5;t/=5;m[i/3][i%3]=a;if(a&&!first){first=true;if(a!=1){ok=false;break;}}}if(ok&&det(m))g.push_back(m);}return g;}
int main(){for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++){V v={a,b,c};if(a==0&&b==0&&c==0)continue;if(normalize(v)==v)dirs.push_back(v);}if(dirs.size()!=31)abort();w[0]=index_of({1,0,0});w[1]=index_of({0,1,0});w[2]=index_of({0,0,1});Poly<4>a{};a[0]=1;rec(3,0,a);sort(prim.begin(),prim.end());prim.erase(unique(prim.begin(),prim.end()),prim.end());cout<<"leaves="<<leaves<<" pruned="<<pruned<<" vanish="<<vanishing<<" primitive_normalized="<<prim.size()<<"\n";
set<Word> rem(prim.begin(),prim.end());auto group=pgl();cout<<"PGL3 size="<<group.size()<<"\n";int orb=0;while(!rem.empty()){Word rep=*rem.begin();set<Word> orbit;for(const auto&m:group){Word z;for(int i=0;i<9;i++)z[i]=index_of(matvec(m,dirs[rep[i]]));sort(z.begin(),z.end());orbit.insert(z);}int nb=0;for(auto&z:orbit)nb+=rem.erase(z);cout<<"orbit "<<++orb<<" projective_multisets="<<orbit.size()<<" stabilizer="<<group.size()/orbit.size()<<" normalized="<<nb<<" rep=";for(int i:rep){auto v=dirs[i];cout<<v[0]<<v[1]<<v[2]<<" ";}cout<<"\n";}
}
