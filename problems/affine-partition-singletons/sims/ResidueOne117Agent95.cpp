// Exact residue-one certificate, F13 mass117.  g++ -O3 -std=c++17 ResidueOne117Agent95.cpp
#include <algorithm>
#include <cassert>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using V=vector<int>;using VV=vector<V>;
constexpr int p=13;int pw[p][13],iv[p];
int mod(int x){return (x%p+p)%p;}
int inv(int a){assert(a>0&&a<p);return iv[a];}
int ev(const V& c,int x){int y=0;for(auto i=c.rbegin();i!=c.rend();i++)y=mod(y*x+*i);return y;}
void setup(){for(int x=0;x<p;x++){pw[x][0]=1;for(int j=1;j<=12;j++)pw[x][j]=mod(pw[x][j-1]*x);iv[x]=pw[x][11];}}
struct Profile{V c;int var;};using Lists=vector<vector<Profile>>;
int smalldeg[4][9]={};
void smrec(V &c,int d){if((int)c.size()==d+1){if(!c.back())return;int neg=0,M=0;for(int x=0;x<13;x++){int y=ev(c,x);if(y==12){y=-1;neg++;}if(y>9)return;M+=y;}if(neg>1||M<13||M>104||M%13)return;smalldeg[d][M/13]++;return;}for(int x=0;x<13;x++){c.push_back(x);smrec(c,d);c.pop_back();}}
vector<Profile> center[13];map<pair<int,int>,set<int>> types;
long long rawsg=0,rawpos=0;
void prof(V &f,bool neg){int m[12]={};for(int d=1;d<=6;d++){for(int x=0;x<13;x++)m[d]+=f[x]*pw[x][d];m[d]=mod(-m[d]);if(d<=4&&m[d])return;}int variance=0;for(int x:f)variance+=(x-1)*(x-1);if(m[5]){
 if(!neg)assert(variance>=28);
 int shift=mod(-m[6]*inv(mod(7*m[5])));V c;for(int d=5;d>=1;d--){int s=0;for(int x=0;x<13;x++)s+=f[mod(x+shift)]*pw[x][12-d];c.push_back(mod(-s));}
 int check=0;for(int x=0;x<13;x++)check+=f[mod(x+shift)]*pw[x][6];assert(!mod(check));center[m[5]].push_back({c,variance});
 }else if(m[6]){int a=min(m[6],13-m[6]);assert((!neg&&((a==1&&variance==12)||(a==6&&variance==42)))||(neg&&a==3&&variance==30));types[{6,m[6]}].insert(variance);}else{assert(!neg&&f==V(13,1));}}
void rec(V& f,int i,int rem,bool neg){if(i==13){if(!rem){(neg?rawsg:rawpos)++;prof(f,neg);}return;}for(int x=0;x<=min(rem,9);x++){f[i]=x;rec(f,i+1,rem-x,neg);}}
VV reps={{0,1,2,3,4},{0,1,2,3,5},{0,1,2,3,6},{0,1,2,3,7},{0,1,2,3,8},{0,1,2,4,5},{0,1,2,4,7},{0,1,2,4,10},{0,1,2,5,6},{0,1,2,6,9}};
void coverage(){set<int> masks;for(auto r:reps)for(int a=1;a<p;a++)for(int b=0;b<p;b++){int m=0;for(int x:r)m|=1<<mod(a*x+b);masks.insert(m);}int cnt=0;for(int m=0;m<(1<<p);m++)if(__builtin_popcount((unsigned)m)==5){assert(masks.count(m));cnt++;}assert(cnt==1287&&cnt==(int)masks.size());}
V occupied(const V& r){V z;for(int x=0;x<p;x++)if(find(r.begin(),r.end(),x)==r.end())z.push_back(x);return z;}
V weights(const V& z){V w;for(int x:z){int d=1;for(int y:z)if(x!=y)d=mod(d*(x-y));w.push_back(inv(d));}return w;}
V interp(const V& z,int n,const V& y){V v=y;for(int t=n;t<(int)z.size();t++){int r=0;for(int i=0;i<n;i++){int q=1;for(int j=0;j<n;j++)if(i!=j)q=mod(q*mod(z[t]-z[j])*inv(mod(z[i]-z[j])));r+=y[i]*q;}v.push_back(mod(r));}return v;}
vector<V> costs[10];long long stages[5]={};
void coupled(int orbit,const V& z,const V& w,const Lists& L,int depth){if(depth==5){V b;for(auto a:L){int m=1000;for(auto x:a)m=min(m,x.var);if(orbit==9)for(auto x:a)assert(x.var==m);b.push_back(m);}costs[orbit].push_back(b);return;}int n=depth+3;VV vals;for(int i=0;i<8;i++){V v;for(auto x:L[i])v.push_back(mod(x.c[depth]*inv(w[i])));sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());vals.push_back(v);}V y;
 function<void(int)> search=[&](int i){if(i==n){V v=interp(z,n,y);for(int k=n;k<8;k++)if(find(vals[k].begin(),vals[k].end(),v[k])==vals[k].end())return;Lists LL;for(int k=0;k<8;k++){vector<Profile> a;for(auto x:L[k])if(x.c[depth]==mod(w[k]*v[k]))a.push_back(x);LL.push_back(a);}stages[depth]++;coupled(orbit,z,w,LL,depth+1);return;}for(int x:vals[i]){y.push_back(x);search(i+1);y.pop_back();}};search(0);
}
int main(){setup();coverage();V c;for(int d=1;d<=3;d++){smrec(c,d);for(int k=1;k<=8;k++)if(smalldeg[d][k])assert(d!=1&&((d==2&&k>=4)||(d==3&&k>=3)));}
 V f(13);rec(f,0,13,false);f[0]=-1;rec(f,1,14,true);assert(rawpos==5194385&&rawsg==4441020);cout<<"range profiles "<<rawpos<<" "<<rawsg<<"\n";
 for(int a=1;a<13;a++){auto &v=center[a];sort(v.begin(),v.end(),[](auto a,auto b){return tie(a.c,a.var)<tie(b.c,b.var);});v.erase(unique(v.begin(),v.end(),[](auto a,auto b){return a.c==b.c&&a.var==b.var;}),v.end());assert(v.size()==13);}
 // Exact signed mass26 centered sixth-degree heavy profiles, for coefficients 7c with c= +/-1 or +/-7.
 for(int c:{3,7,6,10})for(int d=0;d<13;d++){V v;int ng=0;bool ok=true;for(int x=0;x<13;x++){int y=mod(d+c*pw[x][6]);if(y==12){y=-1;ng++;}if(y>9)ok=false;v.push_back(y);}if(ok&&ng<=1&&accumulate(v.begin(),v.end(),0)==26){int var=0;for(int x:v)var+=(x-2)*(x-2);assert((c==6||c==7)&&d==8&&var==42);}}
 for(int j=0;j<(int)reps.size();j++){V z=occupied(reps[j]),w=weights(z);Lists L;for(int x:w)L.push_back(center[x]);coupled(j,z,w,L,0);sort(costs[j].begin(),costs[j].end());costs[j].erase(unique(costs[j].begin(),costs[j].end()),costs[j].end());cout<<"orbit "<<j<<" costs "<<costs[j].size()<<"\n";
 if(j==4||j==5){assert(costs[j].size()==1&&9*costs[j][0][0]>182);}
 else if(j==9){assert(costs[j]==VV({{16,16,14,14,14,14,16,16}}));for(int n=9;n<=14;n++)assert((182-16*n)%6||(182-14*n)%6);}
 else assert(costs[j].empty());}
 assert(V(stages,stages+5)==V({1264,19,3,3,3}));cout<<"RESIDUE ONE F13 MASS117 PASS\n";
}
