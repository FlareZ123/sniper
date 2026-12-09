// Exact fixed-point interval pruning for possible imaginary roots with tau=4.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;using boost::multiprecision::cpp_int;using I=int64_t;using W=__int128_t;
constexpr I L=1LL<<40;constexpr int D=40,A=4*D,N=2048;
struct Z{I x,y;};Z mul(Z a,Z b){return{I((W(a.x)*b.x-W(a.y)*b.y)/L),I((W(a.x)*b.y+W(a.y)*b.x)/L)};}
struct R{I x,y,e;};
I mag[5][A+1],der[5][A+1];
cpp_int ipow(int a,int k){cpp_int p=1;while(k--)p*=a;return p;}
void prep(){for(int a=0;a<=A;++a)for(int s=0;s<=min(4,a);++s){if(!s||s==a){mag[s][a]=L;continue;}cpp_int den=ipow(a,a),num=ipow(s,s)*ipow(a-s,a-s)*L*L;I lo=0,hi=L;while(lo<hi){I m=(lo+hi)/2;if(cpp_int(m)*m*den>=num)hi=m;else lo=m+1;}mag[s][a]=lo;}
for(int a=1;a<=A;++a)for(int s=1;s<=min(4,a);++s)der[s][a]=s*mag[s-1][a-1]+(a>s?(a-s)*mag[s][a-1]:0);
// D=41 large-degree exclusion from exact squared amplitude bounds.
I total=mag[1][41]+3*mag[2][41]+3*mag[3][41]+mag[4][41];assert(6*total<L);cerr<<"D=41 omitted term bound scaled "<<total<<" / "<<L<<endl;
}
constexpr int K=16;
const array<array<int,2>,K> dirs={{{1,0},{-1,0},{0,1},{0,-1},{1,1},{1,-1},{-1,1},{-1,-1},{2,1},{2,-1},{-2,1},{-2,-1},{1,2},{1,-2},{-1,2},{-1,-2}}};
struct Cell{R t[5][A+1]{};I low[5][A+1][K]{};I gl[5][A+2]{};I cost[4][D+1]{};I suf[5][D+2]{};};
Cell makecell(int side,int j){Cell c;I p=2*j+1,q=2*N;I den=p*p+q*q;
 Z z=side?Z{I(W(L)*p*p/den),I(-W(L)*p*q/den)}:Z{I(W(L)*q*q/den),I(-W(L)*p*q/den)};Z w{L-z.x,-z.y};Z ws{L,0};
 for(int s=1;s<=4;++s){ws=mul(ws,w);Z v=ws;for(int a=s;a<=A;++a){I e=8*a+(der[s][a]+2*N-1)/(2*N);c.t[s][a]={v.x,v.y,e};for(int d=0;d<K;++d){int x=dirs[d][0],y=dirs[d][1];c.low[s][a][d]=x*v.x+y*v.y-I(abs(x)+abs(y))*e;}v=mul(v,z);}}
 for(int s=1;s<=4;++s){c.gl[s][A+1]=0;for(int a=A;a>=s;--a)c.gl[s][a]=min(c.gl[s][a+1],c.low[s][a][0]);}
 const int B[4][4]={{1,0,0,0},{1,1,0,0},{1,2,1,0},{1,3,3,1}};
 for(int i=0;i<4;++i)for(int d=1;d<=D;++d){I v=c.low[1][d][0];for(int s=2;s<=i+1;++s)v+=B[i][s-1]*c.gl[s][max(d,s)];c.cost[i][d]=v;}
 for(int d=1;d<=D+1;++d)c.suf[4][d]=0;
 for(int i=3;i>=0;--i){c.suf[i][D+1]=100*L;for(int d=D;d>=1;--d)c.suf[i][d]=min(c.suf[i][d+1],c.cost[i][d]+c.suf[i+1][d]);}
 return c;
}
vector<int> cl[64];int pc[16];void graphs(){int id[4][4];int k=0;for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)id[i][j]=k++;for(int s=1;s<16;++s)pc[s]=__builtin_popcount(s);for(int g=0;g<64;++g)for(int s=1;s<16;++s){bool ok=true;for(int i=0;i<4;++i)if(s>>i&1)for(int j=i+1;j<4;++j)if((s>>j&1)&&!(g>>id[i][j]&1))ok=false;if(ok)cl[g].push_back(s);}}
using Key=array<int,5>;map<Key,vector<int>> pending;long long tuples=0,poss=0;
void checktuple(const Cell&c,const array<int,4>&deg,int cell){++tuples;
 I lower[16][K]{};for(int s=1;s<16;++s){int k=pc[s],lo=k,hi=0;for(int i=0;i<4;++i)if(s>>i&1){lo=max(lo,deg[i]);hi+=deg[i];}for(int d=0;d<K;++d){I v=100*L;for(int a=lo;a<=hi;++a)v=min(v,c.low[k][a][d]);lower[s][d]=v;}}
 for(int g=0;g<64;++g){bool ok=true;for(int d=0;d<K;++d){I b=I(dirs[d][0])*L;for(int s:cl[g])b+=lower[s][d];if(b>0){ok=false;break;}}if(ok){++poss;Key k{deg[0],deg[1],deg[2],deg[3],g};pending[k].push_back(cell);}}
}
// Appended to cover4.cpp, uses its exact intervals and candidate map.
struct Box{
 int l,h,left=-1,right=-1,maxa;vector<I> lower;
 I get(int s,int a,int d)const{return lower[(s*(maxa+1)+a)*K+d];}
 I& at(int s,int a,int d){return lower[(s*(maxa+1)+a)*K+d];}
};
vector<Box> boxes;vector<int> masks;array<int,4> deg;int amax;
long long nodes=0,leaves=0,pass=0,modpass=0,exactpass=0;
// Tree over the actual surviving cells, not their convex hull; a node is a
// union of cells. Each lower bound is the minimum over both children.
int build(const vector<int>& cs,int l,int h){int i=boxes.size();boxes.push_back({l,h,-1,-1,amax,vector<I>(5*(amax+1)*K)});if(l==h){Cell c=makecell(cs[l]/N,cs[l]%N);for(int s=1;s<=4;++s)for(int a=s;a<=amax;++a)for(int d=0;d<K;++d)boxes[i].at(s,a,d)=c.low[s][a][d];return i;}
 int mid=(l+h)/2,j=build(cs,l,mid),k=build(cs,mid+1,h);boxes[i].left=j;boxes[i].right=k;for(int s=1;s<=4;++s)for(int a=s;a<=amax;++a)for(int d=0;d<K;++d)boxes[i].at(s,a,d)=min(boxes[j].get(s,a,d),boxes[k].get(s,a,d));return i;}
// Check full incidence against intervals. Each direction is tested exactly;
// if a leaf survives, the graph is a candidate for algebraic gcd screening.
bool rootpossible(const array<int,16>& a,int i=0){const Box& b=boxes[i];for(int d=0;d<K;++d){I v=I(dirs[d][0])*L;for(int s=1;s<16;++s)v+=b.get(pc[s],a[s],d);if(v>0)return false;}
 if(b.left<0)return true;return rootpossible(a,b.left)||rootpossible(a,b.right);}
// Mod 1009 polynomial gcd. Q has integer coefficient l1 <= 3^4=81;
// its leading coefficient and that of any primitive factor cannot vanish
// modulo this prime. Q(z)=0 at z=1/(1+it) implies Q(z/(2z-1))=0.
constexpr int P=1009;int inv[P];int mod(int x){x%=P;return x<0?x+P:x;}
void trim(vector<int>&a){while(!a.empty()&&!a.back())a.pop_back();}
int gcdmod(vector<int>a,vector<int>b){for(int&x:a)x=mod(x);for(int&x:b)x=mod(x);trim(a);trim(b);while(!b.empty()){int z=inv[b.back()];while(a.size()>=b.size()){int k=a.size()-b.size(),q=a.back()*z%P;for(int j=0;j<(int)b.size();++j)a[k+j]=mod(a[k+j]-q*b[j]);trim(a);}swap(a,b);}return int(a.size())-1;}
int Csmall(int n,int k){if(k<0||k>n)return 0;int x=1;for(int j=1;j<=k;++j)x=x*(n-j+1)/j;return x;}
vector<int> polynomialQ(const array<int,16>&a){vector<int> q(amax+1);q[0]=1;for(int m=1;m<16;++m){int s=pc[m];for(int j=0;j<=s;++j)q[a[m]-s+j]+=(j%2?-1:1)*Csmall(s,j);}trim(q);return q;}
vector<int> transform(const vector<int>&q){int d=q.size()-1;vector<int> t(d+1),den{1};for(int k=d;k>=0;--k){for(int j=0;j<(int)den.size();++j)t[k+j]=mod(t[k+j]+mod(q[k])*den[j]);vector<int>b(den.size()+1);for(int j=0;j<(int)den.size();++j){b[j]=mod(b[j]-den[j]);b[j+1]=mod(b[j+1]+2*den[j]);}den.swap(b);}return t;}
using Big=cpp_int;Big bgcd(Big a,Big b){if(a<0)a=-a;if(b<0)b=-b;while(b!=0){Big c=a%b;a=b;b=c;}return a;}
using Poly=vector<Big>;void prim(Poly&a){while(!a.empty()&&a.back()==0)a.pop_back();Big g=0;for(auto&x:a)g=bgcd(g,x);if(g>1)for(auto&x:a)x/=g;}
Poly gcdexact(Poly a,Poly b){prim(a);prim(b);while(!b.empty()){while(a.size()>=b.size()){int k=a.size()-b.size();Big x=a.back(),y=b.back();for(auto&z:a)z*=y;for(int j=0;j<(int)b.size();++j)a[k+j]-=x*b[j];prim(a);}swap(a,b);}return a;}
Big binomBig(int n,int k){if(k<0||k>n)return 0;Big x=1;for(int j=1;j<=k;++j){x*=n-j+1;x/=j;}return x;}
void algebra(const array<int,16>&a){auto q=polynomialQ(a);if(gcdmod(q,transform(q))<=0)return;++modpass;
 // r=a[15], since isolated vertices were deleted. Compute exact P parity gcd.
 int r=a[15];Poly p(r+1);for(int k=0;k<=r;++k)p[k]=binomBig(r,k);for(int m=1;m<16;++m){int s=pc[m];for(int j=0;j<=r-a[m];++j)p[s+j]+=binomBig(r-a[m],j);}
 Poly E,O;for(int k=0;k<=r;++k)(k%2?O:E).push_back(p[k]);auto g=gcdexact(E,O);if(g.size()<=1)return;++exactpass;cerr<<"EXACT COMMON FACTOR degs ";for(int d:deg)cerr<<d<<",";cerr<<" union ";for(int m=1;m<16;++m)cerr<<a[m]<<",";cerr<<" gcd ";for(auto x:g)cerr<<x<<",";cerr<<endl;
}
array<int,16> U{};array<int,4> rem{};array<int,16> overlap{};
void dfs(int i){++nodes;if(i==(int)masks.size()){++leaves;array<int,16>a;for(int s=1;s<16;++s){a[s]=U[s]-overlap[s];if(a[s]<pc[s])return;}if(!rootpossible(a))return;++pass;algebra(a);return;}
 int m=masks[i],maxc=1000;for(int j=0;j<4;++j)if(m>>j&1)maxc=min(maxc,rem[j]);for(int k=0;k<=maxc;++k){dfs(i+1);for(int j=0;j<4;++j)if(m>>j&1)--rem[j];for(int s=1;s<16;++s)overlap[s]+=max(0,pc[s&m]-1);}
 for(int j=0;j<4;++j)if(m>>j&1)rem[j]+=maxc+1;for(int s=1;s<16;++s)overlap[s]-=(maxc+1)*max(0,pc[s&m]-1);
}
void incidence(){for(int i=1;i<P;++i)for(int j=1;j<P;++j)if(i*j%P==1){inv[i]=j;break;}for(int i=1;i<P;++i)assert(inv[i]);for(int m=1;m<16;++m)if(pc[m]>=2)masks.push_back(m);sort(masks.begin(),masks.end(),[](int a,int b){return pc[a]>pc[b];});for(auto &[key,cs]:pending){assert(key[4]==63);for(int i=0;i<4;++i)rem[i]=deg[i]=key[i];amax=accumulate(deg.begin(),deg.end(),0);U.fill(0);overlap.fill(0);for(int s=1;s<16;++s)for(int j=0;j<4;++j)if(s>>j&1)U[s]+=deg[j];boxes.clear();build(cs,0,cs.size()-1);auto l=leaves,p=pass,mp=modpass,ep=exactpass;dfs(0);cerr<<"degrees ";for(int d:deg)cerr<<d<<",";cerr<<" profiles "<<leaves-l<<" interval survivors "<<pass-p<<" modular "<<modpass-mp<<" exact "<<exactpass-ep<<endl;}
 cerr<<"TOTAL nodes "<<nodes<<" leaves "<<leaves<<" interval survivors "<<pass<<" modular "<<modpass<<" exact "<<exactpass<<endl;
}

int main(){prep();graphs();for(int side=0;side<2;++side)for(int j=0;j<N;++j){Cell c=makecell(side,j);if(L+c.suf[0][1]>0)continue;array<int,4> deg{};function<void(int,int,I)> rec=[&](int i,int d,I v){if(i==4){checktuple(c,deg,side*N+j);return;}for(int k=d;k<=D;++k){I b=v+c.cost[i][k];if(b+c.suf[i+1][k]>0)continue;deg[i]=k;rec(i+1,k,b);}};rec(0,1,L);}
 cerr<<"real tuple-cell candidates "<<tuples<<" graph candidates "<<poss<<" distinct keys "<<pending.size()<<endl;for(auto &[k,c]:pending){for(int x:k)cout<<x<<' ';cout<<c.size();for(int j:c)cout<<' '<<j;cout<<'\n';}
 assert(pending.size()==51);incidence();
 assert(leaves==90775251 && pass==103252 && modpass==64 && exactpass==0);
 cerr<<"CERTIFICATE PASSED: no imaginary root at vertex-cover number four"<<endl;
}
