#include <bits/stdc++.h>
using namespace std;using R=array<long long,4>;using I=__int128_t;
R mx(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R mul(const R&a,const R&b){I t[7]={};for(int i=0;i<4;i++)for(int j=0;j<4;j++)t[i+j]+=I(a[i])*b[j];for(int i=6;i>=4;i--){t[i-2]-=3*t[i];t[i-4]-=t[i];}R c;for(int i=0;i<4;i++){assert(t[i]>=LLONG_MIN&&t[i]<=LLONG_MAX);c[i]=t[i];}return c;}
struct P{R a,b;bool operator<(const P&o)const{return tie(a,b)<tie(o.a,o.b);}};
struct Item{int n;P p;};vector<Item> items;set<P> nextlayer;long long forests;
void rec(int rem,int start,R a,R b){if(!rem){forests++;P p{add(a,mx(b)),a};assert(p.a!=R{}&&p.b!=R{});nextlayer.insert(p);return;}for(int i=start;i<(int)items.size()&&items[i].n<=rem;i++){auto &p=items[i];rec(rem-p.n,i,mul(a,p.p.a),mul(b,p.p.b));}}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):17;assert(maxn>=1&&maxn<=19);ofstream out("/tmp/golden-tree-ratios.txt");R one={1,0,0,0};for(int n=1;n<=maxn;n++){nextlayer.clear();forests=0;rec(n-1,0,one,one);cerr<<"n="<<n<<" forests="<<forests<<" rooted residue types="<<nextlayer.size()<<endl;for(auto p:nextlayer){items.push_back({n,p});out<<n<<" ";for(auto a:p.a)out<<a<<" ";for(auto b:p.b)out<<b<<" ";out<<"\n";}out.flush();}}
