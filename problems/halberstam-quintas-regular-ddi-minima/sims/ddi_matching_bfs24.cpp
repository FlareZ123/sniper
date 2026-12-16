// Independent literal bitset BFS verifier for ddi_matching24.py --dump.
// g++ -O3 -march=native -fopenmp ddi_matching_bfs24.cpp -o ddi_bfs24
// ./ddi_bfs24 input.bin [threads]
#include <algorithm>
#include <array>
#include <atomic>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
#include <omp.h>
using U=uint64_t;
int main(int argc,char**argv){
 if(argc<2){std::cerr<<"input required\n";return 2;}
 if(argc>2)omp_set_num_threads(std::atoi(argv[2]));
 std::ifstream f(argv[1],std::ios::binary);
 uint32_t n,d,nb;
 f.read((char*)&n,4);f.read((char*)&d,4);f.read((char*)&nb,4);
 if(!f||!n||nb!=(n+63)/64*8){std::cerr<<"bad header\n";return 2;}
 size_t w=nb/8,sw=(w+63)/64;
 std::vector<U> adj(size_t(n)*w),supp(size_t(n)*sw);
 std::vector<std::array<uint32_t,2>> pred(n),got(n);
 for(size_t i=0;i<n;++i){
  f.read((char*)&adj[i*w],nb);f.read((char*)pred[i].data(),8);
  if(!f){std::cerr<<"short input\n";return 2;}
  size_t degree=0;
  for(size_t j=0;j<w;++j){U x=adj[i*w+j];degree+=std::popcount(x);if(x)supp[i*sw+j/64]|=U(1)<<(j%64);}
  if(degree!=d||((adj[i*w+i/64]>>(i%64))&1)){std::cerr<<"bad degree or loop "<<i<<"\n";return 2;}
  if(n%64 && (adj[i*w+w-1]>>(n%64))){std::cerr<<"padding nonzero\n";return 2;}
 }
 char extra;if(f.read(&extra,1)){std::cerr<<"trailing data\n";return 2;}
 std::atomic<int> bad{0};
 #pragma omp parallel for schedule(dynamic,32)
 for(size_t i=0;i<n;++i){
  for(size_t j=0;j<w;++j){U b=adj[i*w+j];while(b){size_t v=j*64+std::countr_zero(b);b&=b-1;if(!((adj[v*w+i/64]>>(i%64))&1))bad=1;}}
 }
 if(bad){std::cerr<<"asymmetric adjacency\n";return 2;}
 double start=omp_get_wtime();
 #pragma omp parallel
 {
  std::vector<U> frontier(w),next(w),seen(w),fs(sw);
  #pragma omp for schedule(dynamic,16)
  for(size_t i=0;i<n;++i){
   if(bad)continue;
   std::copy_n(&adj[i*w],w,frontier.data());seen=frontier;seen[i/64]|=U(1)<<(i%64);
   std::array<uint32_t,5> cnt{};cnt[1]=d;uint32_t discovered=1+d;
   for(int dist=2;dist<=4 && discovered<n;++dist){
    std::fill(fs.begin(),fs.end(),0);std::fill(next.begin(),next.end(),0);
    for(size_t j=0;j<w;++j)if(frontier[j])fs[j/64]|=U(1)<<(j%64);
    uint32_t layer=0;
    for(size_t j=0;j<w;++j){
     U unseen=~seen[j];if(j+1==w&&n%64)unseen&=(U(1)<<(n%64))-1;
     while(unseen){size_t b=std::countr_zero(unseen);unseen&=unseen-1;size_t v=j*64+b;
      bool hit=false;
      for(size_t s=0;s<sw&&!hit;++s){U overlap=fs[s]&supp[v*sw+s];while(overlap){size_t k=s*64+std::countr_zero(overlap);overlap&=overlap-1;if(frontier[k]&adj[v*w+k]){hit=true;break;}}}
      if(hit){next[j]|=U(1)<<b;++layer;}
     }
    }
    cnt[dist]=layer;discovered+=layer;
    if(!layer){bad=1;break;}
    for(size_t j=0;j<w;++j)seen[j]|=next[j];frontier.swap(next);
   }
   if(discovered!=n){bad=1;continue;}
   got[i]={cnt[2],cnt[4]};
   if(got[i]!=pred[i]){
    #pragma omp critical
    std::cerr<<"profile mismatch "<<i<<" got "<<cnt[2]<<","<<cnt[4]<<" expected "<<pred[i][0]<<","<<pred[i][1]<<"\n";
    bad=1;
   }
  }
 }
 if(bad){std::cerr<<"FAIL\n";return 1;}
 std::set<std::array<uint32_t,2>> unique(got.begin(),got.end());
 size_t longv=0;for(auto a:got)longv+=a[1]>0;
 std::cout<<"PASS n="<<n<<" d="<<d<<" BFS="<<n<<" unique="<<unique.size()<<" ecc4="<<longv<<" time="<<omp_get_wtime()-start<<"s\n";
 return unique.size()==n?0:3;
}
