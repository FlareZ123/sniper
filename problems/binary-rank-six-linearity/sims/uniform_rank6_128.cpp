// Complete normalized search for rank-six binary subspaces of F128^2
// with every positive projective weight equal to two.
// Every test is exact; polynomial basis is F2[t]/(t^7+t+1).
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>

int mul[128][128], inv[128], slope[16384];

int polynomial_mul(int a, int b) {
    int c=0;
    while(b) {
        if(b&1)c^=a;
        b>>=1; a<<=1;
        if(a&128)a^=0x83;
    }
    return c;
}

int scalar(int c,int u) {return mul[c][u&127] | (mul[c][u>>7]<<7);}

std::vector<int> span(const std::vector<int>& basis) {
    std::vector<int> out{0};
    for(int b:basis) {
        auto n=out.size();
        for(std::size_t i=0;i<n;++i)out.push_back(out[i]^b);
    }
    return out;
}

bool insert(std::array<int,14>& rows,int x) {
    for(int i=13;i>=0;--i)if((x>>i)&1) {
        if(rows[i])x^=rows[i];
        else {rows[i]=x;return true;}
    }
    return false;
}

int main() {
    for(int a=0;a<128;++a)for(int b=0;b<128;++b)mul[a][b]=polynomial_mul(a,b);
    for(int a=1;a<128;++a) {
        int count=0;
        for(int b=1;b<128;++b)if(mul[a][b]==1){inv[a]=b;++count;}
        assert(count==1); // The chosen quotient is a field.
    }
    for(int u=1;u<16384;++u)slope[u]=(u&127)?mul[u>>7][inv[u&127]]:128;
    slope[0]=-1;
    std::set<int> representatives;
    for(int a=2;a<128;++a) {
        std::set<int> orbit{a,inv[a],a^1,inv[a^1],mul[a][inv[a^1]],mul[a^1][inv[a]]};
        assert(orbit.size()==6);
        representatives.insert(*orbit.begin());
    }
    assert(representatives.size()==21);
    std::vector<int> reps(representatives.begin(),representatives.end());
    std::uint64_t pairs=0, quotient_lines=0, overweight=0, five_fat=0;
    std::uint64_t extensions=0, coset_tests=0, solutions=0;
    std::array<std::uint64_t,11> fat_hist{};
    for(std::size_t ia=0;ia<reps.size();++ia)for(std::size_t ib=ia;ib<reps.size();++ib) {
        ++pairs;
        const int a=reps[ia],b=reps[ib];
        std::vector<int> core_basis{1,a,128,b<<7};
        const auto core=span(core_basis);
        assert(std::set<int>(core.begin(),core.end()).size()==16);
        std::array<int,14> rows{};
        for(int z:core_basis)assert(insert(rows,z));
        std::vector<int> complement;
        for(int bit=0;bit<14;++bit)if(insert(rows,1<<bit))complement.push_back(1<<bit);
        assert(complement.size()==10);
        const auto quotient=span(complement);
        for(std::size_t qi=1;qi<quotient.size();++qi) {
            ++quotient_lines;
            const int v=quotient[qi];
            std::array<int,129> counts{};
            std::array<int,129> point_vector{};
            for(int u:core)if(u){++counts[slope[u]];point_vector[slope[u]]=u;}
            bool bad=false;
            for(int u:core) {
                const int z=v^u,s=slope[z];
                assert(z!=0);
                if(++counts[s]>3){bad=true;break;}
                point_vector[s]=z;
            }
            if(bad){++overweight;continue;}
            int fat=0, singles=0, first=-1;
            for(int s=0;s<129;++s) {
                assert(counts[s]==0||counts[s]==1||counts[s]==3);
                if(counts[s]==3)++fat;
                if(counts[s]==1){++singles;if(first<0)first=s;}
            }
            assert(fat<=10);
            ++fat_hist[fat];
            if(fat!=5)continue;
            assert(singles==16&&first>=0);
            ++five_fat;
            std::vector<int> w_basis=core_basis;w_basis.push_back(v);
            const auto W=span(w_basis);
            assert(W.size()==32);
            const int w=point_vector[first];
            for(int c=2;c<128;c+=2) {
                ++extensions;
                const int z=scalar(c,w);
                assert(std::find(W.begin(),W.end(),z)==W.end());
                bool okay=true;
                for(int u:W) {
                    ++coset_tests;
                    if(counts[slope[z^u]]!=1){okay=false;break;}
                }
                if(okay) {
                    ++solutions;
                    std::cout<<"SOLUTION a="<<a<<" b="<<b<<" v="<<v<<" c="<<c
                             <<" basis=";
                    for(int t:w_basis)std::cout<<t<<",";
                    std::cout<<z<<"\n";
                }
            }
        }
    }
    std::cout<<"field=F2[t]/(t^7+t+1)\n"
             <<"shape_orbits="<<reps.size()<<" normalized_unordered_pairs="<<pairs<<"\n"
             <<"quotient_lines="<<quotient_lines<<" overweight_rejected="<<overweight<<"\n"
             <<"fat_hist=";
    for(std::size_t i=0;i<fat_hist.size();++i)std::cout<<i<<":"<<fat_hist[i]<<" ";
    std::cout<<"\nfive_fat_hyperplanes="<<five_fat<<" extensions="<<extensions
             <<" coset_tests="<<coset_tests<<" solutions="<<solutions<<"\n";
    return solutions?1:0;
}
