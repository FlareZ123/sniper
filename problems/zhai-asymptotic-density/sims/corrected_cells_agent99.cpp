// Exact rational weight-cell enumeration for the corrected 3-generator metric.
// A projective point v=(a,b,c) represents normalized weights v/sum(v).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <queue>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using ll=long long;using i128=__int128_t;using V=array<ll,3>;
using Poly=vector<V>;
V add(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
V sub(V a,V b){for(int i=0;i<3;i++)a[i]-=b[i];return a;}
V neg(V a){for(auto &x:a)x=-x;return a;}
i128 dot(V a,V b){return (i128)a[0]*b[0]+(i128)a[1]*b[1]+(i128)a[2]*b[2];}
i128 gcd128(i128 a,i128 b){if(a<0)a=-a;if(b<0)b=-b;while(b){i128 c=a%b;a=b;b=c;}return a;}
V primitive128(array<i128,3> a){i128 g=gcd128(a[0],gcd128(a[1],a[2]));if(!g)return {0,0,0};V out{};for(int i=0;i<3;i++){auto x=a[i]/g;assert(x>=numeric_limits<ll>::min()&&x<=numeric_limits<ll>::max());out[i]=(ll)x;}return out;}
V primitive(V a){return primitive128({a[0],a[1],a[2]});}
V cross(V a,V b){return primitive128({(i128)a[1]*b[2]-(i128)a[2]*b[1],(i128)a[2]*b[0]-(i128)a[0]*b[2],(i128)a[0]*b[1]-(i128)a[1]*b[0]});}
ll sum(V a){return a[0]+a[1]+a[2];}
V intersect(V p,V q,V a){V z=cross(cross(p,q),a);assert(sum(z));if(sum(z)<0)z=neg(z);assert(*min_element(z.begin(),z.end())>=0);return z;}
bool nondeg(const Poly&p){if(p.size()<3)return false;V a=cross(p[0],p[1]);for(size_t i=2;i<p.size();i++)if(dot(a,p[i]))return true;return false;}
Poly clip(const Poly&p,V a){Poly out;V prev=p.back();i128 u=dot(a,prev);for(V v:p){i128 w=dot(a,v);if((u<0&&w>0)||(u>0&&w<0))out.push_back(intersect(prev,v,a));if(w<=0)out.push_back(v);prev=v;u=w;}out.erase(unique(out.begin(),out.end()),out.end());if(out.size()>1&&out.front()==out.back())out.pop_back();if(!nondeg(out))out.clear();return out;}
struct Label{ll c;V k;bool operator<(const Label&b)const{return tie(c,k)<tie(b.c,b.k);}bool operator==(const Label&b)const{return c==b.c&&k==b.k;}};
vector<Label> dijkstra(int m,V r,V x){vector<Label>L(m,{numeric_limits<ll>::max(),{0,0,0}});using T=tuple<ll,V,int>;priority_queue<T,vector<T>,greater<T>> heap;L[0]={0,{0,0,0}};heap.emplace(0,V{0,0,0},0);while(!heap.empty()){auto[c,k,g]=heap.top();heap.pop();if(!(L[g]==Label{c,k}))continue;for(int i=0;i<3;i++){int v=(g+r[i])%m;V t=k;t[i]++;assert(c<=numeric_limits<ll>::max()-x[i]);Label z{c+x[i],t};if(z<L[v]){L[v]=z;heap.emplace(z.c,z.k,v);}}}return L;}
struct Ratio{ll p=1,q=1;bool operator<(const Ratio&b)const{return (i128)p*b.q<(i128)b.p*q;}};
struct Result{Ratio best;V witness{};int axis=-1;ll cells=0,verts=0;};
Result optimize(int m,V r){Result res;vector<Poly> todo{{{0,0,1},{1,0,0},{0,1,0}}};while(!todo.empty()){Poly p=move(todo.back());todo.pop_back();V x{};for(V v:p)x=add(x,v);assert(*min_element(x.begin(),x.end())>0);auto L=dijkstra(m,r,x);int G=max_element(L.begin(),L.end())-L.begin();V gmax=L[G].k;set<V> constraints;V total{};for(int g=0;g<m;g++){total=add(total,L[g].k);V a=primitive(sub(L[g].k,gmax));if(sum({abs(a[0]),abs(a[1]),abs(a[2])}))constraints.insert(a);for(int i=0;i<3;i++){V b=sub(L[g].k,L[(g-r[i]+m)%m].k);b[i]--;b=primitive(b);if(b!=V{0,0,0})constraints.insert(b);}}
 for(V a:constraints){bool pos=false,negative=false;for(V v:p){i128 t=dot(a,v);pos|=t>0;negative|=t<0;}if(!pos)continue;assert(negative);Poly other=clip(p,neg(a));if(!other.empty())todo.push_back(move(other));p=clip(p,a);assert(!p.empty());}
 res.cells++;for(V v:p){i128 D=dot(gmax,v),S=dot(total,v);res.verts++;for(int i=0;i<3;i++){if(D+v[i]==0)continue;i128 den=2*m*(D+v[i]),num=den-2*S-m*v[i];assert(num>=0&&den>0&&den<=numeric_limits<ll>::max());ll g=std::gcd((ll)num,(ll)den);Ratio q{(ll)num/g,(ll)den/g};if(q<res.best){res.best=q;res.witness=v;res.axis=i;}}}}
 // Independent exact Bellman check of the selected extremum, including zeros.
 V x=res.witness;vector<ll> w(m,numeric_limits<ll>::max());w[0]=0;for(int n=0;n<m-1;n++){auto z=w;for(int j=0;j<m;j++)if(w[j]!=numeric_limits<ll>::max())for(int i=0;i<3;i++){int t=(j+r[i])%m;z[t]=min(z[t],w[j]+x[i]);}if(z==w)break;w=move(z);}ll D=*max_element(w.begin(),w.end()),S=accumulate(w.begin(),w.end(),0LL),h=x[res.axis];assert((i128)res.best.p*2*m*(D+h)==(i128)res.best.q*(2*m*(D+h)-2*S-m*h));return res;}
bool canonical(int m,V r){for(int a=2;a<m;a++)if(gcd(a,m)==1){V s{};for(int i=0;i<3;i++)s[i]=a*r[i]%m;sort(s.begin(),s.end());if(s<r)return false;}return true;}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);if(argc==6){V r{atoll(argv[3]),atoll(argv[4]),atoll(argv[5])};auto a=optimize(lo,r);cout<<a.best.p<<'/'<<a.best.q<<" witness "<<a.witness[0]<<' '<<a.witness[1]<<' '<<a.witness[2]<<" axis "<<a.axis<<" cells "<<a.cells<<" verts "<<a.verts<<endl;return 0;}Ratio best;for(int m=lo;m<=hi;m++){Ratio mb;ll cases=0,cells=0,verts=0;for(int i=1;i<m;i++)for(int j=i+1;j<m;j++)for(int k=j+1;k<m;k++){V r{(ll)i,(ll)j,(ll)k};if(gcd(m,gcd(i,gcd(j,k)))!=1||!canonical(m,r))continue;auto a=optimize(m,r);cases++;cells+=a.cells;verts+=a.verts;if(a.best<mb)mb=a.best;if(a.best<best){best=a.best;cout<<"BEST m="<<m<<" r="<<i<<','<<j<<','<<k<<" deficit="<<best.p<<'/'<<best.q<<" x="<<a.witness[0]<<','<<a.witness[1]<<','<<a.witness[2]<<" axis="<<a.axis<<endl;}if((i128)a.best.p*3<a.best.q){cout<<"COUNTEREXAMPLE m="<<m<<" r="<<i<<','<<j<<','<<k<<" deficit="<<a.best.p<<'/'<<a.best.q<<" x="<<a.witness[0]<<','<<a.witness[1]<<','<<a.witness[2]<<" axis="<<a.axis<<endl;return 0;}}cout<<"DONE m="<<m<<" triples="<<cases<<" cells="<<cells<<" vertices="<<verts<<" min="<<mb.p<<'/'<<mb.q<<endl;}}
