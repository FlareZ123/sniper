
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <functional>
#include <chrono>
#include <cstdint>
using namespace std;
using V=array<int,4>; using T=array<int,20>;
int mod(int x){x%=5;return x<0?x+5:x;}
int inv[5]={0,1,3,2,4};
V zero{},unit[4]={V{1,0,0,0},V{0,1,0,0},V{0,0,1,0},V{0,0,0,1}};
vector<V> vec;
int tid[4][4][4];
V add(V a,V b){for(int i=0;i<4;i++)a[i]=mod(a[i]+b[i]);return a;}
V scale(V a,int c){for(int&i:a)i=mod(i*c);return a;}
int code(V a){return a[0]+5*a[1]+25*a[2]+125*a[3];}
bool prop(V a,V b){for(int s=1;s<5;s++)if(scale(a,s)==b)return true;return false;}
struct Eq {vector<array<int,3>> terms; int rhs;};
vector<Eq> eq;
void put(vector<array<int,3>> x,int c){for(auto&a:x)sort(a.begin(),a.end());sort(x.begin(),x.end());eq.push_back({x,c});}
int low(int d,int i){return i==0||i==d?0:1;}
int rep(int d,int s){for(int i=0;i<4;i++)if(low(d,i)==s)return i;abort();}
void setup(){
 for(int a=0,i=0;a<4;a++)for(int b=a;b<4;b++)for(int c=b;c<4;c++,i++){array<int,3> q{a,b,c};do{tid[q[0]][q[1]][q[2]]=i;}while(next_permutation(q.begin(),q.end()));}
 for(int a=0;a<625;a++){int b=a;V x;for(int &i:x)i=b%5,b/=5;vec.push_back(x);}
 for(int r=0;r<3;r++)for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)for(int k=j+1;k<4;k++)put({{4*r+i,4*r+j,4*r+k}},1);
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)put({{i,4+j,8+(i^j)}},1);
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){vector<array<int,3>> q;for(int s=0;s<4;s++)q.push_back({s,4+(j^s),8+(k^s)});put(q,2);}
 // G4: for each singleton row, other two paired rows, all direction/coset/index choices
 for(int r=0;r<3;r++){
 int a=(r+1)%3,b=(r+2)%3;
 for(int d=1;d<4;d++)for(int s=0;s<2;s++)for(int k=0;k<4;k++){
 int i=rep(d,s),j=rep(d,1^s^low(d,k));
 put({{4*a+i,4*a+(i^d),4*r+k},{4*b+j,4*b+(j^d),4*r+(k^d)}},1);
 }}
 // additional valid consequences of G2/G3 when A,B have common double direction 1:
 // each pair of C labels (2r,2r+1) has sum zero evaluation on each bad A,B combination.
 for(int i=0;i<2;i++)for(int j=0;j<2;j++){int r=1^(i^j);put({{2*i,4+2*j,8+2*r},{2*i,4+2*j,9+2*r}},0);}
 sort(eq.begin(),eq.end(),[](Eq const&a,Eq const&b){return a.terms==b.terms?a.rhs<b.rhs:a.terms<b.terms;});
 eq.erase(unique(eq.begin(),eq.end(),[](Eq const&a,Eq const&b){return a.terms==b.terms&&a.rhs==b.rhs;}),eq.end());
}
template<int N> struct Lin {
 array<array<int,N+1>,N> b{}; array<bool,N> used{}; int rank=0; bool ok=true;
 bool insert(array<int,N+1> x){
 for(int i=0;i<N;i++){int v=mod(x[i]); if(!v)continue;
 if(used[i]){x[i]=0;for(int j=i+1;j<=N;j++)x[j]=mod(x[j]-v*b[i][j]);}
 else{for(int j=i;j<=N;j++)x[j]=mod(x[j]*inv[v]);b[i]=x;used[i]=1;rank++;return true;}}
 if(mod(x[N]))ok=false;return ok;
 }
 template<class Fn>void visit(Fn fn){
 array<int,N> x{};function<void(int)> rec=[&](int i){
 if(i<0){fn(x);return;}
 if(used[i]){int s=b[i][N];for(int j=i+1;j<N;j++)s-=b[i][j]*x[j];x[i]=mod(s);rec(i-1);}
 else for(x[i]=0;x[i]<5;x[i]++)rec(i-1);
 };if(ok)rec(N-1);
 }
};
T co(V const&a,V const&b,V const&c){T t{};for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)if(c[k])t[tid[i][j][k]]+=a[i]*b[j]*c[k];for(int&i:t)i=mod(i);return t;}
int eval(T const&t,V const&a,V const&b,V const&c){int s=0;for(int i=0;i<4;i++)if(a[i])for(int j=0;j<4;j++)if(b[j])for(int k=0;k<4;k++)s+=t[tid[i][j][k]]*a[i]*b[j]*c[k];return mod(s);}
int rnk(vector<V> const&vs){Lin<4> l;for(auto&v:vs)l.insert({v[0],v[1],v[2],v[3],0});return l.rank;}
bool legal(V x, array<V,12> const& y,int upto){
 if(x==zero)return false;
 for(int i=0;i<upto;i++){
 if(x==scale(y[i],4))return false;
 if(i>=8&&x!=y[i]&&prop(x,y[i]))return false;
 }return true;
}
bool check(T const&t,array<V,12>const&y){
 for(auto &e:eq){int s=0;for(auto &z:e.terms)s+=eval(t,y[z[0]],y[z[1]],y[z[2]]);if(mod(s)!=e.rhs)return false;}return true;
}
bool centered(T const&t,array<V,12>const&y, Lin<4>&l){
 V mid{}; for(auto v:y)mid=add(mid,scale(v,3));
 for(int mask=0;mask<4096;mask++){
 int b=0;for(int k=0;k<12;k++)if(mask>>k&1)b^=k+4;
 if(b)continue;
 V v=mid;for(int k=0;k<12;k++)if(mask>>k&1)v=add(v,scale(y[k],4));
 int rhs=mask==0?1:mask==4095?4:0;
 if(!l.insert({v[0],v[1],v[2],v[3],mod(rhs-eval(t,v,v,v))}))return false;
 }return true;
}
