// Agent 13: exact two-variable evaluation rank, independent implementation.
// g++ -O3 -std=c++17 -march=native -fopenmp pi_rank_agent13.cpp -o pi_rank
// OMP_NUM_THREADS=4 ./pi_rank 5 15 3500 8
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <vector>
#include <array>
#include <cstring>
#ifdef _OPENMP
#include <omp.h>
#endif
using U = uint64_t;
using Mat = uint32_t;
static constexpr U GOLD=0x9e3779b97f4a7c15ULL;
static constexpr U SEED=0x1a2b3c4d5e6f7809ULL;
static U splitmix(U z) {
    z=(z^(z>>30))*0xbf58476d1ce4e5b9ULL;
    z=(z^(z>>27))*0x94d049bb133111ebULL;
    return z^(z>>31);
}
// Entry (i,j) is bit n*i+j.
static void row_table(Mat b,int n,Mat* t){
    t[0]=0;
    for(int s=1;s<(1<<n);++s){
        int k=__builtin_ctz((unsigned)s);
        t[s]=t[s&(s-1)]^((b>>(n*k))&((1u<<n)-1));
    }
}
static Mat multiply(Mat a,int n,const Mat* t){
    Mat z=0, mask=(1u<<n)-1;
    for(int i=0;i<n;++i)z|=t[(a>>(n*i))&mask]<<(n*i);
    return z;
}
static Mat direct(Mat a,Mat b,int n){
    Mat z=0;
    for(int i=0;i<n;++i)for(int j=0;j<n;++j){
        unsigned x=0;
        for(int k=0;k<n;++k)x^=((a>>(n*i+k))&(b>>(n*k+j))&1);
        z|=x<<(n*i+j);
    }
    return z;
}
// Butterfly maps input bit (r,c) to output bit (63-c,63-r).
static void transpose(U* a){
    U m=0x00000000ffffffffULL;
    for(int j=32;j;j>>=1,m^=m<<j){
        for(int k=0;k<64;k=(k+j+1)&~j){
            U t=(a[k]^(a[k+j]>>j))&m;
            a[k]^=t; a[k+j]^=t<<j;
        }
    }
}
static void fill_pair(U* out,int n,int d,int W,Mat a,Mat b){
    const int C=(1<<(d+1))-1;
    std::vector<Mat> v(C+2,0);
    Mat ta[32],tb[32]; row_table(a,n,ta);row_table(b,n,tb);
    for(int i=0;i<n;++i)v[1]|=1u<<(i*n+i);
    for(int w=2;w<=C;++w)v[w]=multiply(v[w/2],n,w&1?tb:ta);
    for(int j=0;j<W;++j){
        U s[64];
        for(int k=0;k<64;++k){int w=64*j+k+1;s[63-k]=w<=C?v[w]:0;}
        transpose(s);
        for(int k=0;k<n*n;++k)out[size_t(k)*W+j]=s[63-k];
    }
}
static void xor_suffix(U* __restrict a,const U* __restrict b,int j,int W){
    for(int k=j;k<W;++k)a[k]^=b[k];
}
static int exact_rank(std::vector<U*>& rows,int C,int W,int block){
    int R=int(rows.size()), rank=0;
    std::vector<U> table(size_t(1<<block)*W);
    auto start=std::chrono::steady_clock::now();
    for(int c0=0;c0<C;){
        int wi=c0/64,off=c0%64,width=std::min({block,C-c0,64-off});
        std::array<U*,16> piv{};
        for(int c=0;c<width;++c){
            int bit=off+c, found=-1;
            for(int r=rank;r<R;++r){
                U* row=rows[r];
                for(int j=0;j<c;++j)if(piv[j]&&((row[wi]>>(off+j))&1))xor_suffix(row,piv[j],wi,W);
                if((row[wi]>>bit)&1){found=r;break;}
            }
            if(found<0)continue;
            std::swap(rows[rank],rows[found]);
            U* p=rows[rank++];
            for(int j=0;j<c;++j)if(piv[j]&&((piv[j][wi]>>bit)&1))xor_suffix(piv[j],p,wi,W);
            piv[c]=p;
        }
        int len=W-wi,limit=1<<width;
        std::fill_n(table.data(),len,U(0));
        for(int s=1;s<limit;++s){
            int j=__builtin_ctz((unsigned)s);
            const U* prev=table.data()+size_t(s&(s-1))*len;
            U* dest=table.data()+size_t(s)*len;
            if(piv[j]){const U* src=piv[j]+wi;for(int k=0;k<len;++k)dest[k]=prev[k]^src[k];}
            else std::memcpy(dest,prev,size_t(len)*sizeof(U));
        }
        #pragma omp parallel for schedule(static)
        for(int r=rank;r<R;++r){
            U* row=rows[r];
            unsigned s=(row[wi]>>off)&(limit-1);
            if(s){const U* p=table.data()+size_t(s)*len;for(int k=0;k<len;++k)row[wi+k]^=p[k];}
        }
        c0+=width;
        if(c0%4096==0||c0==C){
            double secs=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
            std::printf("columns %d/%d rank %d elapsed %.2f s\n",c0,C,rank,secs);std::fflush(stdout);
        }
    }
    int prev=-1;
    for(int r=0;r<R;++r){
        int first=-1;
        for(int k=0;k<W;++k)if(rows[r][k]){first=64*k+__builtin_ctzll(rows[r][k]);break;}
        if(r<rank){assert(first>prev&&first<C);prev=first;}
        else assert(first==-1);
    }
    std::vector<int> leading(rank),ispivot(C,0);
    for(int r=0;r<rank;++r)for(int k=0;k<W;++k)if(rows[r][k]){leading[r]=64*k+__builtin_ctzll(rows[r][k]);ispivot[leading[r]]=1;break;}
    for(int f=0;f<C;++f)if(!ispivot[f]){
        std::vector<U> x(W); x[f/64]|=1ull<<(f%64);
        for(int r=rank-1;r>=0;--r){int c=leading[r];unsigned v=0;for(int k=c/64;k<W;++k)v^=__builtin_parityll(x[k]&rows[r][k]);if(v)x[c/64]|=1ull<<(c%64);}
        std::printf("KERNEL free=%d:",f+1);for(int c=0;c<C;++c)if((x[c/64]>>(c%64))&1)std::printf(" %d",c+1);std::printf("\n");
    }
    return rank;
}
int main(int argc,char** argv){
    if(argc<4){std::fprintf(stderr,"usage: %s n degree pairs [block=8]\n",argv[0]);return 2;}
    int n=std::atoi(argv[1]),d=std::atoi(argv[2]),P=std::atoi(argv[3]),block=argc>4?std::atoi(argv[4]):8;
    assert(n>=2&&n<=5&&d>=1&&d<=15&&P>0&&block>=1&&block<=12);
    int C=(1<<(d+1))-1,W=(C+63)/64,R=P*n*n;
    Mat mask=(1u<<(n*n))-1;
    for(int i=0;i<64;++i)for(int j=0;j<64;++j){U t[64]={};t[63-i]=1ull<<j;transpose(t);assert(t[63-j]==(1ull<<i));}
    for(int i=0;i<10000;++i){Mat a=splitmix(SEED+GOLD*(2*i+1))&mask,b=splitmix(SEED+GOLD*(2*i+2))&mask,t[32];row_table(b,n,t);assert(multiply(a,n,t)==direct(a,b,n));}
    {int dd=std::min(d,6),cc=(1<<(dd+1))-1,ww=(cc+63)/64;Mat a=splitmix(SEED)&mask,b=splitmix(SEED+GOLD)&mask;std::vector<U> p(size_t(n*n)*ww);fill_pair(p.data(),n,dd,ww,a,b);Mat id=0;for(int i=0;i<n;++i)id|=1u<<(n*i+i);for(int w=1;w<=cc;++w){Mat x=id;for(int k=31-__builtin_clz((unsigned)w)-1;k>=0;--k)x=direct(x,((w>>k)&1)?b:a,n);for(int j=0;j<n*n;++j)assert(((p[size_t(j)*ww+(w-1)/64]>>((w-1)%64))&1)==((x>>j)&1));}}
    std::printf("n=%d degree=%d pairs=%d columns=%d rows=%d block=%d bytes=%zu\n",n,d,P,C,R,block,size_t(R)*W*sizeof(U));std::fflush(stdout);
    auto start=std::chrono::steady_clock::now();
    std::unique_ptr<U[]> storage(new U[size_t(R)*W]);
    std::vector<U*> rows(R);
    #pragma omp parallel for schedule(static)
    for(int p=0;p<P;++p){
        Mat a=splitmix(SEED+GOLD*(2ull*p+1))&mask,b=splitmix(SEED+GOLD*(2ull*p+2))&mask;
        U* out=storage.get()+size_t(p*n*n)*W;
        fill_pair(out,n,d,W,a,b);
        for(int j=0;j<n*n;++j)rows[p*n*n+j]=out+size_t(j)*W;
    }
    std::printf("generation %.2f s\n",std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count());std::fflush(stdout);
    int rank=exact_rank(rows,C,W,block);
    std::printf("FINAL rank %d / %d; nullity of sample %d\n",rank,C,C-rank);std::fflush(stdout);
    return rank==C?0:1;
}
