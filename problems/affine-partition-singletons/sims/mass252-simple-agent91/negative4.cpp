#include <array>
#include <algorithm>
#include <vector>
#include <set>
#include <unordered_set>
#include <iostream>
#include <fstream>
#include <cassert>
#include <cstdint>
using namespace std;
using Key=uint64_t;using P=array<int,4>;constexpr int q=17;
int inv[17],tr[289][289];
int mod(int x){x%=17;return x<0?x+17:x;}
Key enc(P P0){sort(P0.begin(),P0.end());Key k=0;for(int z:P0)k=k*289+z;return k;}
P dec(Key k){P a;for(int i=3;i>=0;--i){a[i]=k%289;k/=289;}return a;}
Key canon(P a){Key best=UINT64_MAX;for(int i=0;i<4;++i){P b;for(int j=0;j<4;++j)b[j]=tr[a[i]][a[j]];for(int z:b)if(z){int s=inv[z/17?z/17:z%17];P c;for(int j=0;j<4;++j)c[j]=17*(s*(b[j]/17)%17)+s*(b[j]%17)%17;best=min(best,enc(c));}}return best==UINT64_MAX?0:best;}
int main(){for(int a=1;a<17;++a)for(int b=1;b<17;++b)if(a*b%17==1)inv[a]=b;
for(int a=0;a<289;++a)for(int b=0;b<289;++b)tr[a][b]=17*mod(b/17-a/17)+mod(b%17-a%17);
unordered_set<Key> base{0};for(int d=0;d<=17;++d)for(int a=0;a<289;++a)for(int b=a;b<289;++b)base.insert(canon({0,d<17?17+d:1,a,b}));cerr<<"base="<<base.size()<<'\n';vector<Key> keys(base.begin(),base.end());sort(keys.begin(),keys.end());
int nm;cin>>nm;for(int m=0;m<nm;++m){string name;int ns;cin>>name>>ns;vector<array<int,4>> G(ns);for(auto &M:G)for(int&x:M)cin>>x;auto U=base;int n=0;ofstream f("neg4_"+name+".in");for(Key k:keys)if(U.contains(k)){P a=dec(k);++n;for(int z:a)f<<z/17<<' '<<z%17<<' ';f<<'\n';for(auto M:G){P b;for(int j=0;j<4;++j){int x=a[j]/17,y=a[j]%17;b[j]=17*mod(M[0]*x+M[1]*y)+mod(M[2]*x+M[3]*y);}U.erase(canon(b));}}assert(U.empty());cerr<<name<<" stab="<<ns<<" reps="<<n<<'\n';}}
