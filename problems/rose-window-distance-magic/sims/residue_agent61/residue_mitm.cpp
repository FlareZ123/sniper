// Exact enumeration of horizontal signed residue multisets. C++17.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;
struct Col { U key; uint32_t m,b; array<int8_t,32> v; int parity; };
struct Rec { U key, word; };
int q,n,H,K,J; vector<Col> a; vector<Rec> tab; vector<uint32_t> ix; uint64_t cyc=0,mod2=0,hashfalse=0;
int fl(int x,int q){int r=x%q;return (x-(r<0?r+q:r))/q;}
int md(int x,int q){return x-q*fl(x,q);}
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
size_t choose(int n,int k){size_t v=1;for(int j=1;j<=k;j++)v=v*(n-k+j)/j;return v;}
void cols(){int D[]={10,11,13};int p[3][4]={{2,4,6,8},{2,3,8,9},{0,5,8,13}},m[3][4]={{0,1,9,10},{0,4,7,11},{4,6,7,9}};
  for(int t=0;t<3;t++)for(int c=0;c<q;c++){Col z{};z.parity=t==0;int b=-c-D[t]-1;
    for(int sgn:{-1,1})for(int j=0;j<4;j++){int s=sgn==1?p[t][j]:m[t][j], x=c+s,y=b+s, x0=md(x,q),y0=md(y,q);z.v[x0]+=sgn;z.v[y0]-=sgn;z.m^=(1u<<x0)^(1u<<y0);if(fl(x,q)&1)z.b^=1u<<x0;if(fl(y,q)&1)z.b^=1u<<y0;}
    U pow=1;for(int i=0;i<q/2;i++){z.key+=pow*U(int(z.v[i]));pow*=U(4*H+1);}assert(z.v[q/2]==0);for(int i=0;i<q;i++)assert(z.v[i]==-z.v[q-1-i]);a.push_back(z);
  }
}
void gen(int d,int lo,U s,int p,U w){if(!d){tab.push_back({mix(2*s+U(p)),w});return;}for(int i=lo;i<n;i++)gen(d-1,i,s+a[i].key,p^a[i].parity,(w<<7)|i);}
void hit(U w1,U w2){int ids[16];for(int i=K-1;i>=0;i--){ids[i]=w1&127;w1>>=7;}for(int i=H-1;i>=K;i--){ids[i]=w2&127;w2>>=7;}if(ids[K-1]>ids[K])return;
  int v[32]={};int parity=0;uint32_t rhs=0,basis[32]={};for(int i=0;i<H;i++){auto &c=a[ids[i]];parity^=c.parity;for(int j=0;j<q;j++)v[j]+=c.v[j];rhs^=c.b;auto x=c.m;while(x){int k=31-__builtin_clz(x);if(basis[k])x^=basis[k];else{basis[k]=x;break;}}}if(parity!=1||any_of(v,v+q,[](int x){return x!=0;})){hashfalse++;return;}cyc++;while(rhs){int k=31-__builtin_clz(rhs);if(!basis[k])return;rhs^=basis[k];}mod2++;for(int i=0;i<H;i++)cout<<ids[i]<<(i+1==H?'\n':' ');
}
void lookup(U key,U w){U want=mix(1-key);unsigned k=want>>44;auto first=tab.begin()+ix[k],last=tab.begin()+ix[k+1];auto it=lower_bound(first,last,want,[](const Rec&r,U x){return r.key<x;});for(;it!=last&&it->key==want;++it)hit(it->word,w); }
void scan(int d,int lo,U s,int p,U w){if(!d){lookup(2*s+U(p),w);return;}for(int i=lo;i<n;i++)scan(d-1,i,s+a[i].key,p^a[i].parity,(w<<7)|i);}
int main(int argc,char**argv){q=atoi(argv[1]);H=atoi(argv[2]);assert(q>=3&&q<=31&&q%2&&H>=2&&H<=16);n=3*q;K=H/2;J=H-K;cols();tab.reserve(choose(n+K-1,K));gen(K,0,0,0,0);sort(tab.begin(),tab.end(),[](auto&x,auto&y){return x.key<y.key;});size_t m=1<<20;ix.resize(m+1);assert(tab.size()<UINT32_MAX);size_t i=0;for(size_t k=0;k<=m;k++){while(i<tab.size()&&(tab[i].key>>44)<k)i++;ix[k]=i;}cerr<<"q="<<q<<" h="<<H<<" first="<<tab.size()<<" second="<<choose(n+J-1,J)<<endl;scan(J,0,0,0,0);cerr<<"cyclic="<<cyc<<" mod2="<<mod2<<" falsehash="<<hashfalse<<" COMPLETE"<<endl;}
