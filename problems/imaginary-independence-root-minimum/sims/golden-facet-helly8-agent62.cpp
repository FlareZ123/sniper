#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using U=uint64_t;
struct B {
    array<U,4> w{};
    void set(int x){w[x>>6]|=1ull<<(x&63);}
    B operator|(const B&b)const {B t;for(int i=0;i<4;i++)t.w[i]=w[i]|b.w[i];return t;}
    int andcount(const B&b)const {int n=0;for(int i=0;i<4;i++)n+=__builtin_popcountll(w[i]&b.w[i]);return n;}
};
constexpr int M=8,L=1<<M;
B down[L],rankB[M+1];
vector<int> F,C;
struct Mask {
    U a=0,b=0;
    bool any()const{return a||b;}
    void set(int i){if(i<64)a|=1ull<<i;else b|=1ull<<(i-64);}
    void reset(int i){if(i<64)a&=~(1ull<<i);else b&=~(1ull<<(i-64));}
    int pop(){if(a){int i=__builtin_ctzll(a);a&=a-1;return i;}int i=__builtin_ctzll(b)+64;b&=b-1;return i;}
    Mask operator&(const Mask&o)const{return {a&o.a,b&o.b};}
};
vector<Mask> adj;
long long total=0;
set<array<int,M>> prof;
int aSize,bSize,A,Bb;
bool bad(int inter,Mask candidates){
    if(!inter)return true;
    while(candidates.any()){
        int i=candidates.pop(),z=inter&F[i];
        if(z==inter)continue;
        if(bad(z,candidates&adj[i]))return true;
    }
    return false;
}
void rec(int start,B face){
    ++total;
    array<int,M>f{};
    for(int k=1;k<=M;k++)f[k-1]=face.andcount(rankB[k]);
    prof.insert(f);
    for(int j=start;j<(int)C.size();j++){
        int s=C[j]; bool ok=true;Mask ns;
        for(int i=0;i<(int)F.size();i++){
            int t=F[i],z=s&t;
            if(z==s||z==t){ok=false;break;}
            if(!z){if(max(__builtin_popcount(s),__builtin_popcount(t))>aSize){ok=false;break;}}
            else ns.set(i);
        }
        if(!ok||bad(s,ns))continue;
        int i=F.size();assert(i<128);
        for(int k=0;k<i;k++)if(s&F[k])adj[k].set(i);
        adj.push_back(ns);F.push_back(s);
        rec(j+1,face|down[s]);
        F.pop_back();adj.pop_back();
        for(int k=0;k<i;k++)adj[k].reset(i);
    }
}
int main(int argc,char**argv){
    assert(argc==3);
    aSize=atoi(argv[1]);bSize=atoi(argv[2]);
    assert(aSize>=bSize && bSize>=2 && aSize+bSize<=M);
    A=(1<<aSize)-1;Bb=((1<<bSize)-1)<<aSize;
    for(int s=1;s<L;s++){
        rankB[__builtin_popcount(s)].set(s);
        for(int t=s;t;t=(t-1)&s)down[s].set(t);
    }
    for(int s=1;s<L;s++){
        if(__builtin_popcount(s)<2||s==A||s==Bb)continue;
        if((s&A)==s||(s&A)==A||(s&Bb)==s||(s&Bb)==Bb)continue;
        if(__builtin_popcount(s)>aSize&&(!(s&A)||!(s&Bb)))continue;
        C.push_back(s);
    }
    sort(C.begin(),C.end(),[](int a,int b){int x=__builtin_popcount(a),y=__builtin_popcount(b);return x==y?a<b:x>y;});
    F={A,Bb};adj.resize(2);
    rec(0,down[A]|down[Bb]);
    cout<<"COUNT "<<total<<" "<<prof.size()<<'\n';
    for(auto f:prof){cout<<"P";for(int x:f)cout<<" "<<x;cout<<'\n';}
}
