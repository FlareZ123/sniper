#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
template<int W> struct Vec{array<U,W> one{},two{};void add(const Vec&b){for(int j=0;j<W;j++){U a=one[j],c=two[j],z=~(a|c),w=~(b.one[j]|b.two[j]);one[j]=(a&w)|(z&b.one[j])|(c&b.two[j]);two[j]=(c&w)|(z&b.two[j])|(a&b.one[j]);}}void neg(){swap(one,two);}int get(int k)const{return (one[k>>6]>>(k&63)&1)?1:(two[k>>6]>>(k&63)&1)?2:0;}void set(int k,int v){if(v==1)one[k>>6]|=1ull<<(k&63);if(v==2)two[k>>6]|=1ull<<(k&63);}int first()const{for(int j=0;j<W;j++)if(one[j]|two[j])return 64*j+__builtin_ctzll(one[j]|two[j]);return -1;}};
struct Pat{string O;vector<int> g,z;};
vector<Pat> read(){vector<Pat> a;string l;while(getline(cin,l)){istringstream ss(l);string O,k;ss>>O>>k;if(k!="z")continue;Pat p;p.O=O;while(ss>>k){auto c=k.find(':');p.g.push_back(stoi(k.substr(0,c)));p.z.push_back(stoi(k.substr(c+1)));}assert(p.g.size()==13);a.push_back(p);}return a;}
// Fourier-character relaxation for q of degree 1+s, after s pairs have been uncompressed.
// Duplicated binary columns allowed. We only use exact character weights, and complement parity.
template<int W> bool test(vector<int>const&g,vector<int>const&z,int d,int*rank=nullptr){int n=g.size(),all=(1<<n)-1;int par=d&1;vector<int> mon;vector<int> R(32);for(int a=0;a<32;a++)for(int i=0;i<n;i++)if(__builtin_parity(unsigned(a&g[i])))R[a]|=1<<i;
 // Generate monomials of degrees d,d-2,... (squarefree centered character basis).
 vector<bool> seen(1<<n);for(int m=0;m<=all;m++){int w=__builtin_popcount(unsigned(m));if(w>d||(w&1)!=par||seen[m])continue;mon.push_back(m);for(int a:R)seen[m^a]=true;}
 int M=mon.size();assert(M+1<=64*W);vector<Vec<W>> basis(M);int r=0;vector<int> b(1<<n),s(1<<n);for(int m=1;m<(1<<(n-1));m++){int i=__builtin_ctz(unsigned(m)),p=m&(m-1);b[m]=b[p]^g[i];s[m]=(s[p]+z[i])%3;}
 for(int m=0;m<(1<<(n-1));m++){if(b[m]||s[m])continue;Vec<W> v;for(int j=0;j<M;j++)v.set(j,__builtin_parity(unsigned(m&mon[j]))?2:1);if(m==0)v.set(M,1);while(true){int i=v.first();if(i<0)break;if(i==M)return false;if(basis[i].first()<0){if(v.get(i)==2)v.neg();basis[i]=v;r++;break;}Vec<W> t=basis[i];if(v.get(i)==1)t.neg();v.add(t);}}
 if(rank)*rank=r;return true;}
int main(){auto p=read();assert(p.size()==12);for(int pi=0;pi<int(p.size());pi++){auto q=p[pi];int h=0,K=1;for(int i=0;i<13;i++)if(q.z[i]==0){h^=q.g[i];int old=K;for(int g=0;g<32;g++)if((uint32_t(old)>>g)&1)K|=1u<<(g^q.g[i]);}uint32_t core=1u<<h;for(int i=0;i<13;i++)if(q.z[i]==0)core|=1u<<q.g[i];assert(__builtin_popcount(unsigned(K))==16&&__builtin_popcount(core)==8);cout<<q.O<<" pattern "<<pi<<endl;for(int s=0;s<2;s++){int count=0;cout<<" zpair "<<s;for(int g=1;g<32;g++){auto gg=q.g,zz=q.z;gg.push_back(g);gg.push_back(g);zz.push_back(s);zz.push_back(s?2:0);bool ok=test<4>(gg,zz,2);bool expected=s?!(uint32_t(K)>>g&1):(core>>g&1);assert(ok==expected);if(ok){cout<<' '<<g;count++;}}assert(count==(s?16:8));cout<<" count "<<count<<endl;}}}
