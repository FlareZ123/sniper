// C++20 standalone exact replay of Paley saturation certificates.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using namespace std;
struct Bits {
    array<uint64_t,4> a{};
    void set(int i){ a[i/64]|=1ull<<(i%64); }
    int count() const { int n=0; for(auto x:a)n+=popcount(x); return n; }
    Bits operator&(const Bits& b) const { Bits r; for(int i=0;i<4;i++)r.a[i]=a[i]&b.a[i]; return r; }
    template<class F> void each(F f) const {
        for(int j=0;j<4;j++)for(uint64_t t=a[j];t;t&=t-1)
            f(64*j+countr_zero(t));
    }
};
uint64_t nodes;
bool contains(const vector<Bits>& A, Bits S, int k, int n) {
    ++nodes;
    if(k==0)return true;
    if(n<k)return false;
    if(k<=2)return true; // every 1- or 2-subset of a tournament is transitive
    bool found=false;
    S.each([&](int v){
        if(found)return;
        Bits T=S&A[v]; int m=T.count();
        if(m>=k-1&&contains(A,T,k-1,m))found=true;
    });
    return found;
}
void check(int q,int h,const vector<int>& w) {
    assert(q%4==3);
    for(int d=2;d*d<=q;d++)assert(q%d!=0);
    vector<bool> r(q);
    for(int d=1;d<q;d++)r[(int64_t)d*d%q]=true;
    auto edge=[&](int u,int v){return r[(v-u+q)%q];};
    assert(!r[0]&&r[1]);
    for(int d=1;d<q;d++)assert(r[d]!=r[q-d]);
    // First two vertices of any transitive set normalize to (0,1).
    vector<int> v;
    for(int x=2;x<q;x++)if(edge(0,x)&&edge(1,x))v.push_back(x);
    assert(v.size()<=256);
    vector<Bits> A(v.size());Bits S;
    for(int i=0;i<(int)v.size();i++){
        S.set(i);
        for(int j=0;j<(int)v.size();j++)if(edge(v[i],v[j]))A[i].set(j);
    }
    nodes=0;
    assert(!contains(A,S,h-2,v.size()));
    assert((int)w.size()==h);
    vector<bool> used(q);
    for(int x:w){assert(x>=0&&x<q&&!used[x]);used[x]=true;}
    assert(used[0]&&used[1]);
    for(int i=0;i<h;i++)for(int j=i+1;j<h;j++){
        bool flip=(w[i]==0&&w[j]==1)||(w[i]==1&&w[j]==0);
        assert(edge(w[i],w[j])!=flip);
    }
    cout<<"T"<<h<<" q="<<q<<" common-out="<<v.size()
        <<" absence-nodes="<<nodes<<" root-witness PASS"<<endl;
}
int main(){
    check(607,18,{191,547,34,599,125,232,319,1,516,296,42,326,481,83,566,136,113,0});
    check(907,19,{293,562,1,836,112,777,618,188,434,0,14,183,297,15,505,877,487,457,55});
}
