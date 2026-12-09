// Exact finite-region certificates for the all-residual-triples theorem.
// C++17; Boost.Multiprecision cpp_int is used for integer arithmetic only.
#include <boost/multiprecision/cpp_int.hpp>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>
using I=boost::multiprecision::cpp_int;
using U=uint64_t;
using T=std::array<int,3>;
const U scale=U(1)<<40;
int sig(int l){return l%2?1:-1;}
bool disjoint(const T&a,const T&b){for(int i:a)for(int j:b)if(i==j)return false;return true;}
U ceilscaled(const I&num,const I&den){
    assert(num>=0 && den>0);
    I q=(num*scale+den-1)/den;
    assert(q<=std::numeric_limits<U>::max()/12);
    return q.convert_to<U>();
}
int main(){
    const int Max=303;
    std::vector<std::vector<I>>C(Max+4);
    std::vector<I>fac(Max+4);fac[0]=1;
    for(int n=0;n<Max+4;n++){
        if(n)fac[n]=fac[n-1]*n;
        C[n].resize(n+1);C[n][0]=C[n][n]=1;
        for(int k=1;k<n;k++)C[n][k]=C[n-1][k-1]+C[n-1][k];
    }
    U count=0;
    for(int N=6;N<=Max;N++){
        // A_h, B_h are scaled by the same positive factor 2^N (N+3)!.
        std::vector<I>A(N+1),B(N+1);
        I tailA=I(1)<<(N+1),tailB=I(1)<<(N+3);tailB-=C[N+3][0];
        for(int h=0;h<=N;h++){
            tailA-=C[N+1][h];tailB-=C[N+3][h+1];
            A[h]=tailA*fac[h]*fac[N-h]*(N+3)*(N+2);
            B[h]=tailB*fac[h+1]*fac[N+1-h];
        }
        std::vector<T>all;
        for(int a=2;3*a<=N;a++)for(int b=a;2*b<=N-a;b++)all.push_back({a,b,N-a-b});
        for(int L=2;L<50&&3*L+4<=N;L++){
            if(N>=6*L+10)continue;
            std::vector<U> r(N+1,0);
            I DL=A[L]*B[L+1]-B[L]*A[L+1];assert(DL>0);
            for(int h=L+2;h<=N-L;h++)
                r[h]=ceilscaled(B[h]*A[L+1]-A[h]*B[L+1],DL);
            int s=sig(L),S=sig(N);
            // Every proper subset of a triple is a singleton or its complement.
            // r[L]=r[L+1]=0, since the leading term is isolated and the next killed.
            auto contribution=[&](const T&t,int side){
                U q=0;
                for(int l:t){
                    if(side*sig(l)==s)q+=r[l];
                    if(side*S*sig(l)==s)q+=r[N-l];
                }
                return q;
            };
            std::vector<std::pair<T,U>> candidates;
            for(const auto&b:all)if(b[0]>L)candidates.push_back({b,contribution(b,-1)});
            for(const auto&a:all){
                if(a[0]!=L)continue;
                int m=1+(a[1]==L)+(a[2]==L);
                U x=contribution(a,1);
                for(const auto& item:candidates){
                    if(!disjoint(a,item.first))continue;
                    count++;
                    if(x+item.second>=U(m)*scale){
                        std::cerr<<"UNRESOLVED N="<<N<<" L="<<L<<"\n";return 2;
                    }
                }
            }
        }
    }
    assert(count==65209052);
    std::cout<<"PASS "<<count<<" exact determinant certificates\n";
}
