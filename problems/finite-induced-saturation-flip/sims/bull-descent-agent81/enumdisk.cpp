#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <immintrin.h>
#include <numeric>
#include <queue>
#include <unordered_set>
#include <vector>
using U=__uint128_t;
struct Hash { size_t operator()(U x)const { uint64_t z=(uint64_t)x^((uint64_t)(x>>64)*0x9e3779b97f4a7c15ULL); z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL; z=(z^(z>>27))*0x94d049bb133111ebULL; return z^(z>>31); }};
#include <omp.h>
using S=uint16_t;
int edgeidx(int a,int b){if(a>b)std::swap(a,b);return b*(b-1)/2+a;}
U bit(int a,int b){return U(1)<<edgeidx(a,b);}
int pc(S a){return __builtin_popcount((unsigned)a);}
int ct(S a){return __builtin_ctz((unsigned)a);}
struct Part { S cells[13]; int k; };
struct Canon {
 int n; S A[13]; U best;
 unsigned long long nodes=0;
 void init(U g,int m){n=m;for(int i=0;i<n;i++)A[i]=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(g&bit(i,j)){A[i]|=1<<j;A[j]|=1<<i;}}
 void refine(Part &p){
  bool changed=true;
  while(changed){changed=false;
   for(int a=0;a<p.k&&!changed;a++){
    if(pc(p.cells[a])<=1)continue;
    for(int b=0;b<p.k&&!changed;b++){
     S mask=p.cells[a], buckets[14]={};int num=0;
     while(mask){int v=ct(mask);mask&=mask-1;int d=pc(A[v]&p.cells[b]);if(!buckets[d])num++;buckets[d]|=1<<v;}
     if(num<=1)continue;
     for(int c=p.k-1;c>a;c--)p.cells[c+num-1]=p.cells[c];
     int q=a;for(int i=0;i<=n;i++)if(buckets[i])p.cells[q++]=buckets[i];
     p.k+=num-1;changed=true;
    }
   }
  }
 }
 void rec(Part p){nodes++;refine(p);if(p.k==n){
   U g=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(A[ct(p.cells[j])]&p.cells[i])g|=bit(i,j);
   best=std::min(best,g);return;}
  int t=-1,s=100;for(int a=0;a<p.k;a++){int z=pc(p.cells[a]);if(z>1&&z<s){t=a;s=z;}}
  assert(t>=0);
  S todo=p.cells[t], seen=0;
  while(todo){int v=ct(todo);todo&=todo-1;bool dup=false;S q=seen;while(q){int w=ct(q);q&=q-1;if(((A[v]^A[w])&~((1<<v)|(1<<w)))==0){dup=true;break;}}
   if(dup)continue;seen|=1<<v;
   Part r=p;for(int a=p.k-1;a>t;a--)r.cells[a+1]=r.cells[a];r.k++;r.cells[t]=1<<v;r.cells[t+1]=p.cells[t]&~(1<<v);rec(r);
  }
 }
 U operator()(U g,int m){init(g,m);Part p{};p.k=1;p.cells[0]=(1<<n)-1;best=~U(0);rec(p);return best;}
};
struct Test {
 int n; bool bull[1024]={};std::vector<U> all,newv;std::vector<U> by[78];
 Test(int n):n(n){std::array<int,5> p{0,1,2,3,4};do{U x=bit(p[0],p[1])|bit(p[0],p[2])|bit(p[1],p[2])|bit(p[0],p[3])|bit(p[1],p[4]);bull[x]=true;}while(std::next_permutation(p.begin(),p.end()));
  for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++)for(int e=d+1;e<n;e++){
    int v[5]={a,b,c,d,e};U m=0;for(int j=1;j<5;j++)for(int i=0;i<j;i++)m|=bit(v[i],v[j]);all.push_back(m);if(e==n-1)newv.push_back(m);
    for(int j=1;j<5;j++)for(int i=0;i<j;i++)by[edgeidx(v[i],v[j])].push_back(m);
  }
 }
 bool ok(U g,const std::vector<U>& list){for(U m:list)if(bull[_pext_u64((uint64_t)g,(uint64_t)m)|(_pext_u64((uint64_t)(g>>64),(uint64_t)(m>>64))<<__builtin_popcountll((uint64_t)m))])return false;return true;}
};
std::string g6(U g,int n){std::string s(1,char(63+n));int e=n*(n-1)/2;for(int k=0;k<e;k+=6){int x=0;for(int i=0;i<6;i++)x=2*x+(k+i<e?((g>>(k+i))&1):0);s+=char(63+x);}return s;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):10;bool conn=argc>2?atoi(argv[2]):true;int start=argc>3?atoi(argv[3]):1;std::vector<U> par{0};Canon canon;
 if(start>1){std::ifstream f("/tmp/a81flip/bullfree-"+std::to_string(start-1)+".bin",std::ios::binary);U g=0;par.clear();while(f.read((char*)&g,start<=12?8:16))par.push_back(g);assert(!par.empty());}
 for(int n=start;n<=maxn;n++){auto now=std::chrono::steady_clock::now();Test test(n);std::unordered_set<U,Hash> found;unsigned long long valid=0,tries=0;auto before=canon.nodes;
  int nt=omp_get_max_threads();std::vector<std::unordered_set<U,Hash>> local(nt);unsigned long long nodes=0;
  #pragma omp parallel reduction(+:valid,tries,nodes)
  { Canon can;auto &mine=local[omp_get_thread_num()];mine.reserve(par.size()*10/nt);
   #pragma omp for schedule(dynamic,32)
   for(size_t j=0;j<par.size();j++){U g=par[j];for(U m=0;m<(U(1)<<(n-1));m++){tries++;U h=g|(m<<((n-1)*(n-2)/2));if(test.ok(h,test.newv)){valid++;mine.insert(can(h,n));}}} nodes+=can.nodes;
  }
  std::cerr<<"ENUM-raw n="<<n<<" attempts="<<tries<<" valid="<<valid<<" nodes="<<nodes<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-now).count()<<std::endl;
  if(n>=12){
  for(int t=0;t<nt;t++){auto &l=local[t];std::vector<U> v(l.begin(),l.end());l.clear();l.rehash(0);std::sort(v.begin(),v.end());std::ofstream f("/tmp/a81flip/bullrun-"+std::to_string(t)+".bin",std::ios::binary);f.write((char*)v.data(),v.size()*16);std::cerr<<"RUN "<<t<<" size="<<v.size()<<std::endl;}
  std::vector<std::ifstream> fs(nt);std::priority_queue<std::pair<U,int>,std::vector<std::pair<U,int>>,std::greater<std::pair<U,int>>> heap;for(int t=0;t<nt;t++){fs[t].open("/tmp/a81flip/bullrun-"+std::to_string(t)+".bin",std::ios::binary);U g;if(fs[t].read((char*)&g,16))heap.push({g,t});}
  std::ofstream out("/tmp/a81flip/bullfree-"+std::to_string(n)+".bin",std::ios::binary);U prev=~U(0);size_t cnt=0;while(!heap.empty()){auto [g,t]=heap.top();heap.pop();if(g!=prev){out.write((char*)&g,16);prev=g;cnt++;}if(fs[t].read((char*)&g,16))heap.push({g,t});}out.close();std::cerr<<"ENUM n="<<n<<" attempts="<<tries<<" valid="<<valid<<" classes="<<cnt<<" nodes="<<nodes<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-now).count()<<std::endl;return 0;
 }else for(auto &l:local){for(U g:l)found.insert(g);l.clear();l.rehash(0);}canon.nodes+=nodes;
  par.assign(found.begin(),found.end());std::sort(par.begin(),par.end());std::ofstream f("/tmp/a81flip/bullfree-"+std::to_string(n)+".bin",std::ios::binary);for(U g:par)f.write((char*)&g,n<=11?8:16);f.close();
  auto sec=std::chrono::duration<double>(std::chrono::steady_clock::now()-now).count();std::cerr<<"ENUM n="<<n<<" attempts="<<tries<<" valid="<<valid<<" classes="<<par.size()<<" nodes="<<canon.nodes-before<<" seconds="<<sec<<std::endl;
  if(conn){std::unordered_set<U,Hash> seen;seen.reserve(found.size());std::vector<U> q{0};seen.insert(0);auto t0=std::chrono::steady_clock::now();auto b0=canon.nodes;unsigned long long good=0;int e=n*(n-1)/2;
   for(size_t k=0;k<q.size();k++){U g=q[k];for(int i=0;i<e;i++){U h=g^(U(1)<<i);if(!test.ok(h,test.by[i]))continue;good++;U z=canon(h,n);assert(found.count(z));if(seen.insert(z).second)q.push_back(z);}}
   auto dt=std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count();std::cerr<<"CONNECTED n="<<n<<" reached="<<seen.size()<<" of="<<found.size()<<" transitions="<<good<<" nodes="<<canon.nodes-b0<<" seconds="<<dt<<std::endl;
   if(seen.size()!=found.size()){for(U g:par)if(!seen.count(g)){std::cout<<n<<" "<<(uint64_t)(g>>64)<<":"<<(uint64_t)g<<" "<<g6(g,n)<<std::endl;break;}break;}
  }
 }
 return 0;
}
