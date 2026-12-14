// Exact bounded search for MO 518397. C++17/OpenMP and Boost multiprecision.
#include <algorithm>
#include <atomic>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
#include <omp.h>
using namespace std;
using boost::multiprecision::cpp_int;
using u32=uint32_t; using u64=uint64_t;
// Exact for p<2^32 (square fits uint64_t); use doubling for base 2.
static inline u32 pow2(u32 e,u32 p){
    if(!e)return 1;
    u64 r=1;
    for(int b=31-__builtin_clz(e);b>=0;--b){r=(r*r)%p;if((e>>b)&1u){r+=r;if(r>=p)r-=p;}}
    return (u32)r;
}
struct Factor{u32 q,power;};
// Return 0 iff ord_p(2)>W, otherwise the exact order. spf covers odd parts of p-1.
static inline u32 bounded_order(u32 p,u32 W,const vector<uint16_t>& spf){
    u32 D=p-1,x=D,known=1;
    Factor fac[16];int nf=0;
    const unsigned e2=__builtin_ctz(x);
    fac[nf++]={2,1u<<e2};x>>=e2;
    while(x>1){u32 q=spf[x>>1];if(!q)q=x;
        u32 pw=1; do{x/=q;pw*=q;}while(x%q==0);
        fac[nf++]={q,pw};}
    for(int j=nf-1;j>=0;--j){u32 q=fac[j].q,pw=fac[j].power;
        if(q>W){u32 d=D/pw;if(pow2(d,p)!=1)return 0;D=d;continue;}
        while(pw>1 && pow2(D/q,p)==1){D/=q;pw/=q;}
        known*=pw; if(known>W)return 0;
    }
    return D<=W?D:0;
}
static cpp_int det_exact(vector<vector<cpp_int>> A){
    const size_t n=A.size(); if(n==0)return 1;
    cpp_int prev=1,sign=1;
    for(size_t k=0;k+1<n;++k){size_t r=k;while(r<n&&A[r][k]==0)++r;
        if(r==n)return 0;if(r!=k){swap(A[r],A[k]);sign=-sign;}
        cpp_int pivot=A[k][k];
        for(size_t i=k+1;i<n;++i){for(size_t j=k+1;j<n;++j){cpp_int z=A[i][j]*pivot-A[i][k]*A[k][j];
                if(z%prev!=0){cerr<<"nonexact Bareiss division\n";abort();}A[i][j]=z/prev;}
            A[i][k]=0;}
        prev=pivot;
    }
    return sign*A.back().back();
}
int main(int argc,char**argv){
    const u64 limit=argc>1?stoull(argv[1]):500000000ULL;
    const int first=argc>2?stoi(argv[2]):3;
    if(limit<5||limit>4294967295ULL||first<3)return 2;
    auto t0=chrono::steady_clock::now();
    const u64 half=limit/2;
    vector<uint16_t> spf((half>>1)+1,0);
    for(u64 q=3;q*q<=half;q+=2)if(!spf[q>>1])
        for(u64 x=q*q;x<=half;x+=2*q)if(!spf[x>>1])spf[x>>1]=(uint16_t)q;
    cerr<<"SPF ready "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" sec\n";
    vector<bool> comp((limit>>1)+1,false);comp[0]=true;
    for(u64 q=3;q*q<=limit;q+=2)if(!comp[q>>1])
        for(u64 x=q*q;x<=limit;x+=2*q)comp[x>>1]=true;
    const u64 skip=(u64)first*(first-1)/2-1;
    vector<u32> primes; if(limit/20>skip)primes.reserve((size_t)(limit/20-skip));
    u64 pi=1; // prime 2 is skipped since first>=3
    for(u64 p=3;p<=limit;p+=2)if(!comp[p>>1]){++pi;if(pi>skip)primes.push_back((u32)p);}
    vector<bool>().swap(comp);
    int last=2;
    while((u64)(last+1)*(last+2)/2-1<=pi)++last;
    cerr<<"Sieve ready: limit="<<limit<<" pi="<<pi<<" last_complete_block="<<last<<" last_prime="<<(primes.empty()?0:primes.back())<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
    if(first>last)return 0;
    atomic<int> done(0),bad(0),equal(0),max_low(0),nontrivial(0);
    atomic<u64> examined(0),low_total(0);
    #pragma omp parallel for schedule(dynamic,8)
    for(int n=first;n<=last;++n){
        u64 start=(u64)n*(n-1)/2-1,end=start+n;
        u32 W=primes[end-1-skip]-primes[start-skip];
        vector<pair<u32,u32>> low;
        for(u64 i=start;i<end;++i){u32 p=primes[i-skip],d=bounded_order(p,W,spf);if(d)low.push_back({p,d});}
        const int k=(int)low.size();low_total+=k;int ml=max_low.load();while(k>ml&&!max_low.compare_exchange_weak(ml,k)){}
        vector<vector<cpp_int>> M(k,vector<cpp_int>(k));
        bool duplicate=false;for(int i=0;i<k;++i)for(int j=0;j<k;++j){M[i][j]=((low[i].first-1)%low[j].second==0);if(i<j&&low[i].second==low[j].second)duplicate=true;}
        cpp_int det=det_exact(move(M));
        if(duplicate)++equal;
        if(det!=1){++bad;
            #pragma omp critical
            {cout<<"COUNTEREXAMPLE n="<<n<<" indices="<<start+1<<".."<<end<<" first="<<primes[start-skip]<<" last="<<primes[end-1-skip]<<" W="<<W<<" det="<<det<<" equal_order="<<duplicate<<" low=";for(auto [p,d]:low)cout<<p<<":"<<d<<",";cout<<"\n"<<flush;}
        }
        if(k>1)++nontrivial;
        examined+=n;int d=++done;if(d%500==0){
            #pragma omp critical
            cerr<<"progress blocks="<<d<<"/"<<last-first+1<<" examined="<<examined<<" bad="<<bad<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
        }
    }
    cout<<"SUMMARY limit="<<limit<<" pi="<<pi<<" blocks="<<first<<".."<<last<<" total_primes="<<examined<<" low_total="<<low_total<<" max_low="<<max_low<<" multi_low="<<nontrivial<<" bad="<<bad<<" duplicate="<<equal<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
}
