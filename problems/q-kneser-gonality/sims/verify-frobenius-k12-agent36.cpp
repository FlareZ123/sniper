// Exact certificates for q=3,4,5, k=12, n=84.
// g++ -O3 -std=c++17 -fopenmp verify_frob12.cpp -o verify
// ./verify q [shard=0] [shards=1] [cache-directory=.]
// Tables are regenerated with ./verify q -1 1 directory.
// A fresh run builds and checks the full primitive cycle and all pattern orbits.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
#include <omp.h>
#include <fcntl.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <unistd.h>
using namespace std;
using E=uint32_t;
constexpr int N=14,S=7;
struct Field {
    int q,p,d;E Q=1,L,f;const E* z=nullptr;vector<E> table;
    int lowBase=1; int correction[5][625]{};
    Field(int q0):q(q0){
        if(q==3){p=3;d=12;f=215;}else if(q==4){p=2;d=24;f=27;}else{assert(q==5);p=5;d=12;f=138;}
        for(int i=0;i<d;++i)Q*=p;L=Q-1;
        if(p!=2){int width=p==3?5:4;for(int i=0;i<width;++i)lowBase*=p;
            for(int c=0;c<p;++c)for(int a=0;a<lowBase;++a){int x=a,t=f,m=1,b=0;for(int j=0;j<width;++j){b+=((x%p-c*(t%p)%p+p)%p)*m;m*=p;x/=p;t/=p;}correction[c][a]=b;}}
    }
    E step(E a)const{if(p==2){a<<=1;if(a&Q)a^=Q|f;return a;}int c=a/(Q/p);a=a%(Q/p)*p;return a-a%lowBase+correction[c][a%lowBase];}
    void build(const string& path){
        vector<E> log(Q); E a=1;
        for(E i=0;i<L;++i){assert(a>0&&a<Q&&log[a]==0);log[a]=i+1;a=step(a);}assert(a==1);
        table.resize(L);a=1;
        for(E i=0;i<L;++i){E b=a%p?a-1:a+p-1;table[i]=b?log[b]-1:L;a=step(a);}
        assert(table[0]==L);z=table.data();
        ofstream out(path+".tmp",ios::binary);out.write(reinterpret_cast<const char*>(z),size_t(L)*sizeof(E));out.close();assert(out.good());assert(rename((path+".tmp").c_str(),path.c_str())==0);
        cerr<<"Field q="<<q<<": full primitive cycle length "<<L<<" verified\n";
    }
    void load(const string& path){int fd=open(path.c_str(),O_RDONLY);assert(fd>=0);struct stat st{};assert(fstat(fd,&st)==0&&st.st_size==off_t(L)*sizeof(E));z=static_cast<const E*>(mmap(nullptr,size_t(L)*sizeof(E),PROT_READ,MAP_SHARED,fd,0));assert(z!=MAP_FAILED&&z[0]==L);close(fd);}
    E minus(E a)const{if(a==L||p==2)return a;E x=a+L/2;return x>=L?x-L:x;}
    E prod(E a,E b)const{if(a==L||b==L)return L;E x=a+b;return x>=L?x-L:x;}
    E quo(E a,E b)const{assert(b!=L);if(a==L)return L;return a>=b?a-b:a+L-b;}
    E diff(E a,E b)const{if(b==L)return a;if(a==L)return minus(b);if(a==b)return L;E x=quo(a,b);return prod(z[x],b);}
    E frob(E a)const{return a==L?L:uint64_t(a)*q%L;}
};
using Row=array<E,N>;using Square=array<Row,N>;using Gmat=array<array<E,N>,S>;
// Reverse elimination on the full square matrix. E=L represents zero.
bool full_rank(Square a,int n,const Field&F){for(int j=n-1;j>=0;--j){int k=j;while(k>=0&&a[k][j]==F.L)--k;if(k<0)return false;swap(a[k],a[j]);for(int i=0;i<j;++i)if(a[i][j]!=F.L){E c=F.quo(a[i][j],a[j][j]);for(int h=0;h<j;++h)if(a[j][h]!=F.L)a[i][h]=F.diff(a[i][h],F.prod(c,a[j][h]));}}return true;}
Gmat generator(const Field&F){array<E,S> a;if(F.q==3)a={355866,58556,396668,493703,157208,47369,166717};else if(F.q==4)a={5156913,10834967,9953852,1014223,453565,8185012,15425212};else a={90290481,197357074,64044374,26774825,7240301,31399746,141557366};Gmat G;for(auto&r:G)r.fill(F.L);for(int j=0;j<S;++j){assert(a[j]<F.L);G[j][0]=a[j];for(int i=1;i<12;++i)G[j][i]=F.frob(G[j][i-1]);assert(F.frob(G[j][11])==G[j][0]);}G[0][12]=0;G[1][13]=0;return G;}
void check_minors(const Gmat&G,const Field&F){int tests=0;for(unsigned mask=0;mask<(1u<<N);++mask)if(__builtin_popcount(mask)==S){Square M{};int r=0;for(int i=0;i<N;++i)if(mask>>i&1){for(int j=0;j<S;++j)M[r][j]=G[j][i];++r;}assert(full_rank(M,S,F));++tests;}assert(tests==3432);cerr<<"All "<<tests<<" MDS minors PASS\n";}
void systematic(Gmat&G,const Field&F){for(int j=0;j<S;++j){int k=j;while(k<S&&G[k][j]==F.L)++k;assert(k<S);swap(G[k],G[j]);E c=G[j][j];for(int h=0;h<N;++h)G[j][h]=F.quo(G[j][h],c);for(int i=0;i<S;++i)if(i!=j&&G[i][j]!=F.L){E b=G[i][j];for(int h=0;h<N;++h)G[i][h]=F.diff(G[i][h],F.prod(b,G[j][h]));}}for(int j=0;j<S;++j)for(int i=0;i<S;++i)assert(G[i][j]==(i==j?0:F.L));}
// An independent canonicalisation: compare restricted-growth words directly,
// after rotating the 12 conjugate columns and relabeling classes by first use.
struct Pattern{array<uint8_t,N> c;uint8_t classes;};
bool canonical(const array<uint8_t,N>& c){for(int r=1;r<12;++r){int lab[6];fill(lab,lab+6,-1);int next=0;for(int i=0;i<N;++i){int u=c[i<12?(i+r)%12:i];if(lab[u]<0)lab[u]=next++;int v=lab[u];if(v<c[i])return false;if(v>c[i])break;}}return true;}
vector<Pattern> patterns(int q,const string&path){vector<Pattern> out;array<uint8_t,N> c{};int counts[6]={};uint64_t total=0;
    auto walk=[&](auto&&self,int i,int classes)->void{if(i==N){assert(classes>=3);++total;if(canonical(c))out.push_back({c,uint8_t(classes)});return;}for(int a=0;a<min(q+1,classes+1);++a)if(counts[a]<6){++counts[a];c[i]=a;self(self,i+1,max(classes,a+1));--counts[a];}};walk(walk,0,0);
    uint64_t expected[6]={0,0,0,9473464,48131083,111039929};uint64_t reps[6]={0,0,0,789882,4012163,9255658};assert(total==expected[q]&&out.size()==reps[q]);cerr<<"Partitions="<<total<<" Frobenius orbits="<<out.size()<<"\n";
    ofstream f(path+".tmp",ios::binary);uint64_t n=out.size();f.write(reinterpret_cast<char*>(&n),sizeof(n));f.write(reinterpret_cast<char*>(out.data()),n*sizeof(Pattern));f.close();assert(f.good());assert(rename((path+".tmp").c_str(),path.c_str())==0);return out;
}
vector<Pattern> read_patterns(const string& path,int q){ifstream f(path,ios::binary);assert(f.good());uint64_t n;f.read(reinterpret_cast<char*>(&n),sizeof(n));uint64_t expected[6]={0,0,0,789882,4012163,9255658};assert(n==expected[q]);vector<Pattern> v(n);f.read(reinterpret_cast<char*>(v.data()),n*sizeof(Pattern));assert(f.good());return v;}
// PGL(2,q) is sharply triply transitive. Fix the first three class labels,
// then injectively assign all remaining classes to the q-2 unused directions.
vector<array<uint8_t,6>> assignments(int q,int m){assert(3<=q&&q<=5&&3<=m&&m<=q+1);vector<array<uint8_t,6>> out;array<uint8_t,6> v{0,1,2,0,0,0};auto walk=[&](auto&&self,int j,unsigned used)->void{if(j==m){out.push_back(v);return;}assert(j<6);for(int c=3;c<=q;++c)if(!(used>>c&1)){v[j]=c;self(self,j+1,used|(1u<<c));}};walk(walk,3,7);return out;}
int main(int argc,char**argv){assert(argc>=2);int q=stoi(argv[1]);int shard=argc>2?stoi(argv[2]):0,shards=argc>3?stoi(argv[3]):1;assert(shards>0&&shard<shards);string dir=argc>4?argv[4]:".";filesystem::create_directories(dir);string zpath=dir+"/exact-zech-"+to_string(q)+".bin",ppath=dir+"/exact-patterns-"+to_string(q)+".bin";Field F(q);
    if(shard<0||!filesystem::exists(zpath))F.build(zpath);else F.load(zpath);
    auto G=generator(F);check_minors(G,F);systematic(G,F);
    auto P=shard<0||!filesystem::exists(ppath)?patterns(q,ppath):read_patterns(ppath,q);
    vector<array<uint8_t,6>> maps[7];for(int m=3;m<=q+1;++m)maps[m]=assignments(q,m);
    uint64_t all=0;for(const auto&v:P)all+=maps[v.classes].size();uint64_t expected[6]={0,0,0,789882,7987478,53090606};assert(all==expected[q]);if(shard<0){cout<<"PREP q="<<q<<" all="<<all<<"\n";return 0;}
    // Each row is the actual full 14-variable linear relation, not the
    // reduced 7-variable determinant used for discovery.
    vector<array<E,2>> H{{0,F.L},{F.L,0},{0,0}};for(int i=1;i<q-1;++i)H.push_back({0,E(i*(F.L/(q-1)))});
    array<array<Row,6>,N> rows;for(int i=0;i<N;++i)for(int c=0;c<=q;++c)for(int j=0;j<S;++j){rows[i][c][j]=F.prod(G[j][i],H[c][0]);rows[i][c][j+S]=F.prod(G[j][i],H[c][1]);}
    uint64_t tests=0;size_t lo=P.size()*shard/shards,hi=P.size()*(shard+1)/shards;
    #pragma omp parallel for reduction(+:tests) schedule(dynamic,256)
    for(size_t n=lo;n<hi;++n){const auto&v=P[n];for(const auto&map:maps[v.classes]){Square M;for(int i=0;i<N;++i)M[i]=rows[i][map[v.c[i]]];assert(full_rank(M,N,F));++tests;}}
    cout<<"q="<<q<<" shard="<<shard<<"/"<<shards<<" representatives="<<hi-lo<<" colour systems="<<tests<<" PASS; full orbit count="<<all<<"\n";
}
