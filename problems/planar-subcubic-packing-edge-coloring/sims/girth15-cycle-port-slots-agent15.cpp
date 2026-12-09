// Agent 15, 2026-12-01. Exact finite check of the cycle-block lemma.
// g++ -O3 -std=c++17 girth15-cycle-port-slots-agent15.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
using Matrix = array<unsigned,4>; // Boolean relation; row bitmasks, state 2*r+b.
static Matrix compose(const Matrix& a, const Matrix& b) {
    Matrix c{};
    for (int i=0;i<4;i++) for (int j=0;j<4;j++)
        if ((a[i]>>j)&1u) c[i]|=b[j];
    return c;
}
static Matrix edge(int length) {
    Matrix m{};
    for(int r=0;r<2;r++) for(int b=0;b<2;b++)
        for(int q=0;q<2;q++) {
            int l=1-q;
            if(length==1 && r==l) m[2*r+b]|=1u<<(2*q+(b^(1-r)));
            if(length==2 && r+l<=1) m[2*r+b]|=1u<<(2*q+(b^(r+l)));
        }
    return m;
}
static const Matrix I{1,2,4,8}, A=edge(1), B=edge(2), R{0,0,1,2};
static vector<Matrix> matrices{I};
static vector<string> representative{""};
static map<Matrix,int> index_of{{I,0}};
static void close_under(bool roots) {
    const vector<pair<Matrix,char>> generators = roots
        ? vector<pair<Matrix,char>>{{A,'1'},{B,'2'},{R,'R'}}
        : vector<pair<Matrix,char>>{{A,'1'},{B,'2'}};
    for(size_t i=0;i<matrices.size();i++) for(auto [m,ch]:generators){
        auto z=compose(matrices[i],m);
        if(!index_of.count(z)) {
            index_of[z]=int(matrices.size());
            matrices.push_back(z);
            representative.push_back(representative[i]+ch);
        }
    }
}
static vector<vector<int>> mult;
static vector<array<uint32_t,2>> accepted;
static uint32_t all_tails;
static int tails;
static void initialize() {
    close_under(false); tails=int(matrices.size());
    assert(tails==29 && tails<32);
    all_tails=(uint32_t(1)<<tails)-1;
    close_under(true); assert(matrices.size()==102);
    int N=int(matrices.size());
    mult.assign(N,vector<int>(N)); accepted.assign(N,{});
    for(int i=0;i<N;i++)for(int j=0;j<N;j++)
        mult[i][j]=index_of.at(compose(matrices[i],matrices[j]));
    for(int i=0;i<N;i++)for(int j=0;j<tails;j++) {
        auto z=matrices[mult[i][j]];
        if((z[0]&1u)||(z[2]&4u)) accepted[i][0]|=uint32_t(1)<<j;
        if(z[0]&4u) accepted[i][1]|=uint32_t(1)<<j;
    }
}
static vector<int> prefix;
static int n, budget;
static array<uint32_t,2> needed;
static vector<array<uint32_t,2>> mask_at;
static long long prefixes=0, failures=0, solved[4]{};
// Slots are ordered, disjoint pairs of strictly internal prefix vertices.
// choices lists exactly the bitsets obtained by selecting one per chosen pair.
static void visit(const vector<unsigned>& choices,int last,int depth) {
    auto works=needed;
    for(unsigned m:choices) {
        for(int e=0;e<2;e++) works[e]&=mask_at[m][e];
        if(!(works[0]|works[1])) break;
    }
    for(int e=0;e<2;e++) {
        solved[depth]+=__builtin_popcount(works[e]);
        needed[e]&=~works[e];
    }
    if(depth==budget || !(needed[0]|needed[1])) return;
    for(int a=last+1;a<n-1;a++) for(int b=a+1;b<n;b++) {
        vector<unsigned> next;
        for(unsigned m:choices) {
            next.push_back(m|(1u<<a)); next.push_back(m|(1u<<b));
        }
        visit(next,b,depth+1);
        if(!(needed[0]|needed[1])) return;
    }
}
static void check_prefix() {
    ++prefixes; n=int(prefix.size()); assert(n<=15);
    mask_at.assign(1u<<n,{});
    int one=index_of.at(A),two=index_of.at(B),root=index_of.at(R);
    for(unsigned m=0;m<(1u<<n);m+=2) {
        int z=0;
        for(int i=0;i<n;i++) {
            z=mult[z][prefix[i]==1?one:two];
            if(i+1<n && ((m>>(i+1))&1u)) z=mult[z][root];
        }
        mask_at[m]=accepted[z];
    }
    needed={all_tails,all_tails};
    for(budget=0;budget<=min(3,(n-1)/2);budget++) {
        visit({0},0,0);
        if(!(needed[0]|needed[1])) break;
    }
    if(needed[0]|needed[1]) {
        ++failures;
        for(int w:prefix) cerr<<w;
        for(int e=0;e<2;e++) for(int j=0;j<tails;j++)
            if((needed[e]>>j)&1u) cerr<<" failed incoming="<<e<<" tail="<<representative[j];
        cerr<<'\n';
    }
}
static void enumerate(int weight) {
    if(weight>=15) {check_prefix(); return;}
    for(int w=1;w<=2;w++) {
        prefix.push_back(w); enumerate(weight+w); prefix.pop_back();
    }
}
int main() {
    initialize(); enumerate(0);
    cout<<"root-free monoid "<<tails<<"; with reset "<<matrices.size()<<'\n';
    cout<<"prefixes "<<prefixes<<"; obligations "<<prefixes*tails*2<<"; failing prefixes "<<failures<<'\n';
    long long total=0;
    for(int k=0;k<=3;k++){cout<<k<<" slots: "<<solved[k]<<'\n';total+=solved[k];}
    assert(prefixes==1597 && failures==0 && total==prefixes*tails*2);
    return failures?1:0;
}
