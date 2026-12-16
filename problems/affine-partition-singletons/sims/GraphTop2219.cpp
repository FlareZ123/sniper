// Exact common-graph leading-degree obstruction at mass221 over F17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
int p=17,pw[17][33],inv[17];int md(int x){x%=17;return x<0?x+17:x;}
vector<vector<int>> orbits(){set<unsigned>seen;vector<vector<int>>out;for(unsigned mask=0;mask<1u<<17;++mask)if(__builtin_popcount(mask)==4&&!seen.count(mask)){vector<int>z;for(int x=0;x<17;++x)if(mask>>x&1)z.push_back(x);out.push_back(z);for(int a=1;a<17;++a)for(int b=0;b<17;++b){unsigned m=0;for(int x:z)m|=1u<<md(a*x+b);seen.insert(m);}}return out;}
int deg(const array<int,17>&v){for(int d=16;d>=1;--d){int s=0;for(int x=0;x<17;++x)s+=v[x]*pw[x][16-d];if(md(s))return d;}return 0;}
bool check(const array<int,17>&a,int d){array<int,17>v{};for(int b=1;b*d<=16;++b){for(int z=0;z<17;++z)v[z]=pw[a[z]][b];if(deg(v)>16-b*d+b)return false;}return true;}
int main(){for(int x=0;x<17;++x){pw[x][0]=1;for(int i=1;i<=32;++i)pw[x][i]=pw[x][i-1]*x%17;}
 auto sets=orbits();assert(sets.size()==11);for(int d=2;d<=8;++d){int b=16/d,j=16-b*d+b;long long polys=0,power=0,roots=0,surv=0; if(j<4){cout<<d<<" impossible top power degree "<<j<<'\n';continue;}
 vector<int>rt[17];for(int x=0;x<17;++x)rt[pw[x][b]].push_back(x);
 for(auto missing:sets){array<int,17>A{};for(int z=0;z<17;++z){A[z]=1;for(int x:missing)A[z]=md(A[z]*(z-x));}vector<int>co(j-3);array<int,17>v{},a{};
 function<void(int)>rec=[&](int i){if(i<(int)co.size()){for(int c=0;c<17;++c){co[i]=c;rec(i+1);}return;}++polys;bool nonzero=false;for(int z=0;z<17;++z){int c=0;for(int h=co.size()-1;h>=0;--h)c=md(c*z+co[h]);v[z]=md(A[z]*c);if(rt[v[z]].empty())return;nonzero|=v[z]!=0;}if(!nonzero)return;++power;
  function<void(int)>r=[&](int z){if(z<17){for(int x:rt[v[z]]){a[z]=x;r(z+1);}return;}++roots;if(check(a,d)){++surv;if(surv<=5){cout<<"SURV d "<<d<<" missing";for(int x:missing)cout<<' '<<x;cout<<" a";for(int x:a)cout<<' '<<x;cout<<'\n';}}};r(0);
 };rec(0);
 }
 cout<<"d "<<d<<" b "<<b<<" j "<<j<<" polys "<<polys<<" power "<<power<<" roots "<<roots<<" survivors "<<surv<<'\n'<<flush;assert(surv==0);
 }
}
