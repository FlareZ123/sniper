#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using I=__int128_t; using M=array<array<int64_t,14>,14>;
struct Cert {vector<int64_t> c;array<int64_t,5> upper;};
vector<int> adj[14]; int n;
void parse(string s){assert(s[0]-63==n);for(int i=0;i<n;i++)adj[i].clear();int t=0;for(int i=0;i<n;i++)for(int j=0;j<i;j++,t++)if((s[1+t/6]-63)>>(5-t%6)&1){adj[i].push_back(j);adj[j].push_back(i);}for(int i=0;i<n;i++)assert(adj[i].size()==4);}
int64_t tr(const M&a){int64_t t=0;for(int i=0;i<n;i++)t+=a[i][i];return t;}
vector<int64_t> traces(int deg){M a{},b{},c{};for(int i=0;i<n;i++){a[i][i]=1;for(int j:adj[i])b[i][j]=1;}vector<int64_t> v{n,tr(b)};for(int k=2;k<=deg;k++){for(int i=0;i<n;i++)for(int j=0;j<n;j++){int64_t x=-16*a[i][j];for(int h:adj[i])x+=2*b[h][j];c[i][j]=x;}v.push_back(tr(c));a=b;b=c;}return v;}
I numerator(const vector<int64_t>&t,const vector<int64_t>&c){I v=0,q=1;for(int k=(int)c.size()-1;k>=0;k--,q*=4)v+=I(c[k])*t[k]*q;return v;}
int main(int argc,char**argv){assert(argc==3);ifstream f(argv[1]);assert(f);int k;f>>k;assert(k==8);vector<Cert> cert(k);for(auto &a:cert){int len;f>>len;assert(2<=len&&len<=21);a.c.resize(len);for(auto &z:a.c)f>>z;for(auto &z:a.upper)f>>z;}assert(f);string prefix=argv[2];array<int,15> expect{0,0,0,0,0,1,1,2,6,16,59,265,1544,10778,88168};for(n=11;n<=14;n++){ifstream g(prefix+to_string(n)+".g6");assert(g);string s;int cnt=0;array<long double,8> margin; margin.fill(1e9);while(g>>s){parse(s);auto t=traces(20);for(int i=0;i<k;i++){auto &a=cert[i];I den=I(1)<<2*(a.c.size()-1);I diff=numerator(t,a.c)-I(a.upper[n%5])*1000*den;if(diff<=0){cerr<<"FAIL "<<n<<" "<<i<<" "<<s<<" "<<(long double)diff/den/1e9<<"\n";return 1;}margin[i]=min(margin[i],(long double)diff/den/1e9);}cnt++;}assert(cnt==expect[n]);cout<<"PASS small "<<n<<" "<<cnt<<" approximate positive margins ";for(auto x:margin)cout<<x<<" ";cout<<"\n";}}
