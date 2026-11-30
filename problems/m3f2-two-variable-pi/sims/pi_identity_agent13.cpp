// Exhaustive identity test over M_n(F2), 2<=n<=5.
// g++ -O3 -std=c++17 -march=native -fopenmp pi_identity_agent13.cpp -o pi_identity
// python3 pi5_words_agent13.py | OMP_NUM_THREADS=4 ./pi_identity 5
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <set>
#include <vector>
#ifdef _OPENMP
#include <omp.h>
#endif
using Mat=uint32_t;
static void table(Mat b,int n,Mat* t){t[0]=0;for(int s=1;s<(1<<n);++s){int k=__builtin_ctz((unsigned)s);t[s]=t[s&(s-1)]^((b>>(n*k))&((1u<<n)-1));}}
static Mat mul(Mat a,int n,const Mat* t){Mat z=0,mask=(1u<<n)-1;for(int i=0;i<n;++i)z|=t[(a>>(n*i))&mask]<<(n*i);return z;}
static int deg(unsigned p){return 31-__builtin_clz(p);}
static bool divides(unsigned p,unsigned q){int d=deg(p);while(q&&deg(q)>=d)q^=p<<(deg(q)-d);return q==0;}
// Column-oriented companion block: multiplication by t on F2[t]/f.
static Mat add_block(Mat a,int n,int offset,unsigned f){int d=deg(f);for(int j=0;j+1<d;++j)a|=1u<<((offset+j+1)*n+offset+j);for(int i=0;i<d;++i)if((f>>i)&1)a|=1u<<((offset+i)*n+offset+d-1);return a;}
static std::vector<Mat> reps(int n){std::vector<Mat> r;std::function<void(int,unsigned,Mat)> gen=[&](int offset,unsigned prev,Mat a){if(offset==n){r.push_back(a);return;}for(int d=deg(prev);d<=n-offset;++d)for(unsigned f=1u<<d;f<(1u<<(d+1));++f)if(divides(prev,f))gen(offset+d,f,add_block(a,n,offset,f));};for(int d=1;d<=n;++d)for(unsigned f=1u<<d;f<(1u<<(d+1));++f)gen(d,f,add_block(0,n,0,f));return r;}
static std::vector<Mat> grid(int m,int r){std::vector<Mat> b{0};for(int k=1;k<=std::min(m,r);++k){uint32_t v=(1u<<k)-1,lim=1u<<m;while(v<lim){b.push_back(v);uint32_t c=v&-v,u=v+c;v=u+(((u^v)/c)>>2);}}return b;}
struct Step{int parent;int y;int xpower;};
int main(int argc,char**argv){assert(argc==2);int n=std::atoi(argv[1]);assert(n>=2&&n<=5);std::set<unsigned> support;unsigned w;while(std::cin>>w){assert(w>0);if(!support.insert(w).second)support.erase(w);}assert(!support.empty());int maxdeg=0,maxy=0;for(auto a:support){maxdeg=std::max(maxdeg,deg(a));maxy=std::max(maxy,__builtin_popcount(a)-1);}auto as=reps(n);auto bs=grid(n*n,maxy);std::printf("n=%d degree=%d Y-degree=%d terms=%zu A-representatives=%zu B-grid=%zu total=%zu\n",n,maxdeg,maxy,support.size(),as.size(),bs.size(),as.size()*bs.size());std::fflush(stdout);
    std::set<unsigned> needed{1};for(auto a:support){needed.insert(a);while(a>1){if(a&1)a>>=1;else while(a>1&&!(a&1))a>>=1;needed.insert(a);}}
    std::vector<unsigned> ids(needed.begin(),needed.end());std::vector<Step> steps(ids.size());std::vector<int> terms;for(size_t i=1;i<ids.size();++i){unsigned a=ids[i];int xp=0,y=a&1;if(y)a>>=1;else while(a>1&&!(a&1)){a>>=1;++xp;}int parent=std::lower_bound(ids.begin(),ids.end(),a)-ids.begin();assert(ids[parent]==a);steps[i]={parent,y,xp};}for(auto a:support){int i=std::lower_bound(ids.begin(),ids.end(),a)-ids.begin();assert(ids[i]==a);terms.push_back(i);}std::printf("compressed trie nodes=%zu\n",ids.size());std::fflush(stdout);
    Mat id=0;for(int i=0;i<n;++i)id|=1u<<(i*n+i);auto start=std::chrono::steady_clock::now();
    for(size_t ia=0;ia<as.size();++ia){Mat a=as[ia];std::vector<std::array<Mat,32>> at(maxdeg+1);table(id,n,at[0].data());Mat ap=id,ta[32];table(a,n,ta);for(int i=1;i<=maxdeg;++i){ap=mul(ap,n,ta);table(ap,n,at[i].data());}uint64_t bad=0;Mat witness=0;
        #pragma omp parallel
        {std::vector<Mat> v(ids.size());v[0]=id;Mat bt[32];uint64_t local=0;Mat wb=0;
        #pragma omp for schedule(static)
        for(size_t ib=0;ib<bs.size();++ib){Mat b=bs[ib];table(b,n,bt);for(size_t i=1;i<ids.size();++i){const auto& s=steps[i];v[i]=mul(v[s.parent],n,s.y?bt:at[s.xpower].data());}Mat z=0;for(auto t:terms)z^=v[t];if(z){++local;wb=b;}}
        #pragma omp critical
        {bad+=local;if(local)witness=wb;}}
        if(bad){std::printf("FAIL A=%u B=%u nonzero=%llu\n",a,witness,(unsigned long long)bad);return 1;}
        if((ia+1)%5==0||ia+1==as.size()){std::printf("verified %zu/%zu A-reps, %.2fs\n",ia+1,as.size(),std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());std::fflush(stdout);}}
    std::puts("PASS all canonical A and Boolean B grid");return 0;
}
