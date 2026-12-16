#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Vec=vector<int>;
int mod(int x){x%=5;return x<0?x+5:x;}
int inv(int x){return x==1?1:x==2?3:x==3?2:4;}
struct Sys{
 int n; vector<Vec> p; int rank=0;
 Sys(int n):n(n),p(n){}
 bool add(Vec v){for(int i=0;i<n;++i)if(v[i]){if(p[i].empty()){int a=inv(v[i]);for(int j=i;j<=n;++j)v[j]=mod(v[j]*a);p[i]=move(v);++rank;return true;}int a=v[i];for(int j=i;j<=n;++j)v[j]=mod(v[j]-a*p[i][j]);}return v[n]==0;}
};
int n=6; vector<array<int,3>> ms; int ix[8][8][8];
int enc(Vec v){int x=0;for(int i=(int)v.size()-1;i>=0;--i)x=x*5+v[i];return x;}
Vec dec(int z,int d){Vec v(d);for(int& x:v){x=z%5;z/=5;}return v;}
int weight(int m){return __builtin_popcount((unsigned)m);}
int bxor(int m){int r=0;for(int j=0;j<12;++j)if(m>>j&1)r^=j+4;return r;}
int dim(const vector<Vec>& rows,int d){Sys s(d);for(auto v:rows){v.push_back(0);assert(s.add(v));}return s.rank;}
Vec scale(Vec v,int a){for(int &x:v)x=mod(a*x);return v;}
Vec sub(Vec u,Vec v,int a=1){for(size_t i=0;i<u.size();++i)u[i]=mod(u[i]-a*v[i]);return u;}
Vec normalize(Vec v){for(int x:v)if(x)return scale(v,inv(x));return v;}
int cube_index(int i,int j,int k){return ix[i][j][k];}
void setup(){ms.clear();for(int i=0;i<n;++i)for(int j=i;j<n;++j)for(int k=j;k<n;++k){array<int,3>a={i,j,k},b=a;int z=ms.size();ms.push_back(a);do{ix[b[0]][b[1]][b[2]]=z;}while(next_permutation(b.begin(),b.end()));}}
Vec ev(const Vec& v,int val){int d=ms.size();Vec row(d+n+1);for(int t=0;t<d;++t){auto a=ms[t];int k=(a[0]==a[2]?1:(a[0]==a[1]||a[1]==a[2]?3:6));row[t]=mod(k*v[a[0]]*v[a[1]]*v[a[2]]);}for(int i=0;i<n;++i)row[d+i]=v[i];row.back()=val;return row;}
vector<Vec> rels(const Vec& r){int d=ms.size();vector<Vec> out;for(int j=0;j<n;++j)for(int k=j;k<n;++k){Vec row(d+n+1);for(int i=0;i<n;++i)row[cube_index(i,j,k)]=r[i];out.push_back(row);}Vec row(d+n+1);for(int i=0;i<n;++i)row[d+i]=r[i];out.push_back(row);return out;}
bool impose(Sys& s,const Vec& r){for(auto v:rels(r))if(!s.add(move(v)))return false;return true;}
vector<Vec> quotient(const Vec& r,const Vec& s){Vec u=r,v=s;int p=-1,q=-1;for(int i=0;i<n;++i)if(u[i]){p=i;break;}assert(p>=0);u=scale(u,inv(u[p]));v=sub(v,u,v[p]);for(int i=0;i<n;++i)if(v[i]){q=i;break;}assert(q>=0);v=scale(v,inv(v[q]));u=sub(u,v,u[q]);vector<Vec> y(n,Vec(n-2));int k=0;for(int i=0;i<n;++i)if(i!=p&&i!=q){y[i][k]=1;y[p][k]=mod(-u[i]);y[q][k]=mod(-v[i]);++k;}return y;}
bool zero(const Vec& v){return all_of(v.begin(),v.end(),[](int x){return x==0;});}
bool labelok(const vector<Vec>& y){for(int i=0;i<n;++i){if(zero(y[i]))return false;for(int j=0;j<i;++j){if(y[i]==scale(y[j],4))return false;if(i/2==j/2&&normalize(y[i])==normalize(y[j]))return false;}}return true;}
Vec basis_normalize(const vector<Vec>& y){int d=y[0].size();vector<Vec> bas;for(auto v:y){auto a=bas;a.push_back(v);if(dim(a,d)>(int)bas.size())bas.push_back(v);if((int)bas.size()==d)break;}assert((int)bas.size()==d);map<int,int> coords;int lim=1;for(int i=0;i<d;++i)lim*=5;for(int z=0;z<lim;++z){Vec c=dec(z,d),v(d);for(int i=0;i<d;++i)for(int j=0;j<d;++j)v[j]=mod(v[j]+c[i]*bas[i][j]);coords[enc(v)]=z;}Vec out;for(auto v:y)out.push_back(coords.at(enc(v)));return out;}
Vec canonical(const vector<Vec>& y){Vec best;array<int,3> p={0,1,2};do{for(int f=0;f<8;++f)if(weight(f)%2==0){vector<Vec> z;for(int r=0;r<3;++r){int b=(f>>r)&1;z.push_back(y[2*p[r]+b]);z.push_back(y[2*p[r]+1-b]);}auto c=basis_normalize(z);if(best.empty()||c<best)best=c;}}while(next_permutation(p.begin(),p.end()));return best;}
int main(){setup();Sys base(ms.size()+n);set<Vec> profiles;for(int m=0;m<4096;++m)if(!bxor(m)){Vec x(n,1);for(int j=0;j<12;++j)if(m>>j&1)x[j/2]=mod(x[j/2]-1);Vec row=ev(x,m==0?1:m==4095?4:0);profiles.insert(row);assert(base.add(row));}cerr<<"base rank "<<base.rank<<" equations "<<profiles.size()<<" vars "<<base.n<<"\n";
 vector<Vec> lines;vector<Sys> systems;int lim=1;for(int i=0;i<n;++i)lim*=5;for(int z=1;z<lim;++z){auto r=dec(z,n);if(r!=normalize(r))continue;Sys s=base;if(impose(s,r)){lines.push_back(r);systems.push_back(move(s));}}
 cerr<<"admissible radical lines "<<lines.size()<<"\n";set<Vec> spaces,canonical_y;int pairs=0,passed=0,valid=0;for(size_t i=0;i<lines.size();++i)for(size_t j=i+1;j<lines.size();++j){++pairs;Sys s=systems[i];if(!impose(s,lines[j]))continue;++passed;auto y=quotient(lines[i],lines[j]);Vec key=basis_normalize(y);if(!spaces.insert(key).second)continue;if(!labelok(y))continue;++valid;canonical_y.insert(canonical(y));}
 cerr<<"pairs "<<pairs<<" consistent "<<passed<<" distinct kernels "<<spaces.size()<<" valid "<<valid<<" canonical "<<canonical_y.size()<<"\n";for(auto y:canonical_y){cout<<"Y";for(auto x:y)cout<<" "<<x<<" "<<x;cout<<"\n";}
}
