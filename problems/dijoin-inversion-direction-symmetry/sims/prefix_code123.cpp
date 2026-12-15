#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
using U = uint64_t;
using Vec = std::vector<U>;

// Ignore the additional characteristic bit: zero survivors is a valid
// obstruction before imposing invertibility or nonalternation.
bool sumfree(const Vec& C, U lead) {
    const int n = int(C.size());
    const U full = (U(1)<<n)-1;
    if (!lead || lead==full) return false;
    const int pivot = __builtin_ctzll(lead);
    const auto reduce = [&](U x) { return ((x>>pivot)&1) ? x^lead : x; };
    const U target = reduce(full);
    U q[40]; int count=0;
    for (int i=0;i<n;++i) for(int b=0;b<2;++b) {
        U v=reduce(C[i]^(U(b)<<i));
        if (v==target) return false;
        // Every reduced e_j is a sum of the two j-prefix columns.
        for(int j=0;j<n;++j) if((v^target)==reduce(U(1)<<j)) return false;
        q[count++]=v;
    }
    for(int i=0;i<count;++i) for(int j=0;j<i;++j) {
        U x=q[i]^q[j]^target;
        for(int k=0;k<count;++k) if(x==q[k]) return false;
    }
    return true;
}
uint64_t census(int n) {
    std::vector<std::pair<int,int>> pairs;
    for(int j=0;j<n-1;++j) for(int i=0;i<j;++i) pairs.emplace_back(i,j);
    const U total=U(1)<<pairs.size(); U survivors=0;
    for(int k=0;k<n;++k) {
        Vec C(n,0);
        for(auto [i,j]:pairs) C[j]^=U(1)<<i;
        for(int i=0;i<n-1;++i) {
            if(i<k) C[n-1]^=U(1)<<i;
            else C[i]^=U(1)<<(n-1);
        }
        U pass=0;
        for(U a=0;a<total;++a) {
            // Gray code a^(a>>1): one tournament edge changes per step.
            if(a) { auto [i,j]=pairs[__builtin_ctzll(a)]; C[i]^=U(1)<<j; C[j]^=U(1)<<i; }
            for(int b=0;b<2;++b) if(sumfree(C,C[n-1]^(U(b)<<(n-1)))) ++pass;
        }
        std::cout << "n="<<n<<" k="<<k<<" states="<<2*total<<" survivors="<<pass<<"\n";
        survivors+=pass;
    }
    std::cout << "TOTAL n="<<n<<" states="<<2*total*n<<" survivors="<<survivors<<"\n";
    return survivors;
}
int rank(Vec rows,int n) {
    int r=0;
    for(int i=0;i<n;++i){int j=r;while(j<int(rows.size())&&!(rows[j]>>i&1))++j;
        if(j==int(rows.size())) continue;
        std::swap(rows[j],rows[r]);
        for(j=r+1;j<int(rows.size());++j)if(rows[j]>>i&1)rows[j]^=rows[r];
        ++r;
    }return r;
}
Vec inverse(Vec A,int n) {
    for(int i=0;i<n;++i)A[i]|=U(1)<<(n+i);
    for(int i=0;i<n;++i){int j=i;while(j<n&&!(A[j]>>i&1))++j;if(j==n)return {};
        std::swap(A[j],A[i]);for(j=0;j<n;++j)if(j!=i&&(A[j]>>i&1))A[j]^=A[i];}
    for(U& row:A)row>>=n;
    return A;
}
Vec base(const Vec& A,const Vec& Ai) {
    int n=int(A.size());Vec M(2*n,0);
    for(int i=0;i<n;++i){M[i]=A[i];for(int j=0;j<=i;++j){M[i]|=U(1)<<(n+j);M[n+j]|=U(1)<<i;}}
    for(int i=0;i<n;++i)for(int j=0;j<n;++j){int b=0;for(int k=i;k<n;++k)for(int l=j;l<n;++l)b^=(Ai[k]>>l)&1;M[n+i]|=U(b)<<(n+j);}
    return M;
}
// Independent literal permutation comparisons and elimination.
int literal_min(const Vec& A,const Vec& Ai) {
    int n=int(A.size()),N=2*n;Vec M=base(A,Ai);int best=N;
    std::vector<int> original;for(int i=0;i<n;++i){original.push_back(n+i);original.push_back(i);}
    std::vector<int> pos0(N);for(int i=0;i<N;++i)pos0[original[i]]=i;
    for(int k=0;k<N;++k){auto rot=original;std::rotate(rot.begin(),rot.begin()+k,rot.end());
        for(int a=0;a<N;++a)for(int b=a;b<=N;++b){auto order=rot;std::reverse(order.begin()+a,order.begin()+b);
            U diag=0;for(int i=a;i<b;++i)diag^=U(1)<<rot[i];
            for(int eps=0;eps<2;++eps){std::vector<int> pos(N);for(int i=0;i<N;++i)pos[order[i]]=i;
                Vec X=M;for(int i=0;i<N;++i){if(((diag>>i)&1)^eps) X[i]^=U(1)<<i;
                    for(int j=i+1;j<N;++j){bool x=(i<n)!=(j<n);x^=(pos0[i]<pos0[j])!=(pos[i]<pos[j]);x^=eps;
                        if(x){X[i]^=U(1)<<j;X[j]^=U(1)<<i;}}}
                best=std::min(best,rank(X,N));if(best<=n+1)return best;
            }
        }
    }return best;
}
// Exact augmented test, not just necessary sum-free condition.
bool projected(const Vec& A) {
    int n=int(A.size());U full=(U(1)<<n)-1, lead=full^A[n-1],z=U(1)<<n;
    if(!lead||lead==full)return false;
    int pivot=__builtin_ctzll(lead);U aux=lead|(((A[n-1]>>(n-1))&1)*z);
    auto reduce=[&](U x){return ((x>>pivot)&1)?x^aux:x;};
    U target=reduce(full)&full;Vec q={0};
    for(int i=0;i<n;++i){U c=A[i]^((U(1)<<i)-1),bit=((A[i]>>i)&1)*z;
        q.push_back(reduce(c|bit));if(i<n-1)q.push_back(reduce((c^(U(1)<<i))|bit));}
    for(U x:q)if((x&full)==target)return false;
    for(int i=0;i<int(q.size());++i)for(int j=0;j<i;++j){U x=q[i]^q[j];if(x==z)return false;
        for(U y:q)if(((x^y)&full)==target)return false;}
    return true;
}
void diagnostics() {
    std::mt19937_64 gen(123);int checks=0;
    for(int n=1;n<=10;++n)for(int a=0;a<100;++a){Vec A(n,0);for(int i=0;i<n;++i)for(int j=i;j<n;++j)if(gen()&1){A[i]^=U(1)<<j;if(i!=j)A[j]^=U(1)<<i;}
        auto Ai=inverse(A,n);if(Ai.empty())continue;
        bool pass=projected(A);int exact=literal_min(A,Ai);if(pass!=(exact>n+1))throw std::runtime_error("projection mismatch");++checks;}
    Vec A={0x164,0xa8,0x6d,0xd6,0x48,0x167,0x17d,0x18a,0x1e1};
    auto Ai=inverse(A,9);if(Ai.empty()||!projected(A)||literal_min(A,Ai)<=10)throw std::runtime_error("order-nine survivor mismatch");
    std::cout<<"literal checks="<<checks<<"; n=9 survivor passes full rotation/interval family (not all orders)\n";
}
int main(int argc,char** argv){
    if(argc>1&&std::string(argv[1])=="diagnostics"){diagnostics();return 0;}
    int n=argc>1?std::atoi(argv[1]):8;if(n<1||n>8)return 2;
    if(census(n)!=0)throw std::runtime_error("unexpected survivor");
    return 0;
}
