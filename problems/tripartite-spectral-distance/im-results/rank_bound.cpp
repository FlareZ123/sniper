// Exact finite check for Jovanovic-Sedlar-Skrekovski Problem 21.
// g++ -std=c++17 -O2 -Wall -Wextra rank_bound.cpp -o rank_bound && ./rank_bound
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using U = std::uint32_t;
using I = std::int64_t;
using Poly = std::array<I,8>;
I power(I a,int b) { I p=1; for(int i=0;i<b;i++) p*=a; return p; }
I choose(int n,int k) { I p=1; for(int i=1;i<=k;i++) p=p*(n-i+1)/i; return p; }
// Positive roots of den^n p(sign*(t+x)/den); all roots are real.
int count_roots(const Poly& p,int n,int t,int sign,int den=10) {
    int prev=0,changes=0;
    for(int k=n;k>=0;k--) {
        I c=0;
        for(int j=k;j<=n;j++)
            c += p[j]*power(den,n-j)*choose(j,k)*power(t,j-k)*power(sign,j);
        int s=(c>0)-(c<0);
        if(s && prev && s!=prev) ++changes;
        if(s) prev=s;
    }
    return changes;
}
void check(int n) {
    int id[7][7]={}; int m=0;
    for(int i=0;i<n;i++) for(int j=i+1;j<n;j++) id[i][j]=id[j][i]=m++;
    // Adjacent transpositions generate the full symmetric group.
    std::vector<std::vector<std::array<int,2>>> swaps(n-1);
    for(int s=0;s<n-1;s++) for(int j=0;j<n;j++) if(j!=s&&j!=s+1)
        swaps[s].push_back({id[s][j],id[s+1][j]});
    auto permute=[&](U mask,int s) {
        U out=mask;
        for(auto pair:swaps[s]) {
            int a=pair[0],b=pair[1];
            if(((mask>>a)^(mask>>b))&1U) out^=(1U<<a)|(1U<<b);
        }
        return out;
    };
    // Leibniz determinant terms: required edges, fixed-point degree, sign.
    struct Term { U edges; int degree; int coefficient; };
    std::vector<Term> terms;
    std::vector<int> p(n); for(int i=0;i<n;i++) p[i]=i;
    do {
        U edges=0; int fixed=0,inv=0;
        for(int i=0;i<n;i++) {
            if(p[i]==i) ++fixed; else edges|=1U<<id[i][p[i]];
            for(int j=i+1;j<n;j++) if(p[i]>p[j]) ++inv;
        }
        terms.push_back({edges,fixed,(inv+n-fixed)%2?-1:1});
    } while(std::next_permutation(p.begin(),p.end()));
    std::vector<unsigned char> seen(1U<<m,0);
    std::vector<U> queue;
    int orbits=0,nonsingular=0,min_sq=std::numeric_limits<int>::max(),min_abs=min_sq;
    U arg_sq=0,arg_abs=0; std::uint64_t covered=0;
    for(U mask=0;mask<(1U<<m);mask++) {
        if(seen[mask]) continue;
        ++orbits;
        queue.clear(); queue.push_back(mask); seen[mask]=1;
        for(std::size_t h=0;h<queue.size();h++) for(int s=0;s<n-1;s++) {
            U b=permute(queue[h],s);
            if(!seen[b]) {seen[b]=1;queue.push_back(b);}
        }
        covered+=queue.size();
        Poly c{};
        for(const auto& term:terms) if((term.edges&mask)==term.edges)
            c[term.degree]+=term.coefficient;
        assert(c[n]==1 && c[n-1]==0);
        if(c[0]==0) continue;
        assert(count_roots(c,n,0,1)>=1 && count_roots(c,n,0,-1)>=2);
        ++nonsingular;
        int lo_sq=0,lo_abs=0;
        int den=n==5?100:10;
        for(int t=1;t<den;t++) {
            int retained=std::max(0,count_roots(c,n,t,1,den)-1)+std::max(0,count_roots(c,n,t,-1,den)-2);
            lo_sq+=(2*t-1)*retained;
            lo_abs+=retained;
        }
        if(lo_sq<min_sq) {min_sq=lo_sq;arg_sq=mask;}
        if(lo_abs<min_abs) {min_abs=lo_abs;arg_abs=mask;}
        bool fail=n==5 ? (lo_sq<=5800 || (count_roots(c,n,11,1,18)<2 && count_roots(c,n,11,-1,18)<3)) : (3*lo_sq<=200 || 9*lo_abs<=110);
        if(fail) {
            std::cerr<<"FAIL "<<n<<" "<<mask<<" "<<lo_sq<<" "<<lo_abs<<"\n";
            std::exit(1);
        }
    }
    assert(covered==(1U<<m));
    std::cout<<"n="<<n<<" labelled="<<covered<<" orbits="<<orbits
             <<" nonsingular="<<nonsingular<<" min_sq/"<<(n==5?10000:100)<<"="<<min_sq
             <<" (mask "<<arg_sq<<") min_abs/"<<(n==5?100:10)<<"="<<min_abs<<" (mask "<<arg_abs<<")\n";
}
int main() { check(5);check(6);check(7); }
