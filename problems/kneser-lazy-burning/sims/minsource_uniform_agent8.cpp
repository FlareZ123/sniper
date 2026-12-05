// Exact finite profile/three-colour lifting certificate, Agent8 2026-12-05.
// g++ -O3 -std=c++17 minsource_uniform_agent8.cpp -o check && ./check
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Mask = uint8_t;
struct Profile { int m,t,s,e; };
struct Checker {
    int k,T,S,E;
    vector<Profile> P;
    array<vector<int>,256> group;
    vector<int> index;
    vector<Mask> initial;
    array<array<Mask,256>,256> table{};
    int key(int m,int t,int s) const { return (m*(T+1)+t)*(S+1)+s; }
    void flag(vector<Mask>& B,int m,int t,int s,int f) const {
        int i=index.at(key(m,t,s)); assert(i>=0); B[i]|=1u<<f;
    }
    static int merge(int f,int g) {
        int h=0;
        for(int a:{1,2,4}) for(int b:{1,2,4})
            if(a!=b && (a&f) && (b&g)) h|=7^a^b;
        return h;
    }
    explicit Checker(int K):k(K),T(k-2),S(k-4),E(k-2),index(256*(T+1)*(S+1),-1) {
        for(int m=0;m<256;m++) for(int t=0;t<=T;t++) for(int s=0;s<=S;s++) {
            int e=k-__builtin_popcount((unsigned)m)-t-s;
            if(e<0 || e>E) continue;
            int i=P.size(); P.push_back({m,t,s,e}); index[key(m,t,s)]=i; group[m].push_back(i);
        }
        initial.assign(P.size(),0);
        // u,v,a,b,c,p,q,r are bits 0,...,7, respectively.
        for(int m:{1|4|32,8|64,2|16|128}) for(int i:group[m]) initial[i]=1u<<7;
        flag(initial,1|4|8|32,0,S,2); // penultimate S source
        flag(initial,2|128,T,0,1);   // penultimate T source
        flag(initial,1|32,T,0,1);    // penultimate T source
        for(int a=0;a<256;a++) for(int b=0;b<256;b++)
            for(int f=1;f<8;f++) if(a>>f&1) for(int g=1;g<8;g++) if(b>>g&1) {
                int h=merge(f,g); if(h) table[a][b]|=1u<<h;
            }
    }
    vector<Mask> step(const vector<Mask>& B) const {
        vector<Mask> C=B;
        array<vector<int>,256> active;
        for(int i=0;i<(int)P.size();i++) if(B[i]) active[P[i].m].push_back(i);
        for(int m=0;m<256;m++) if(!active[m].empty())
            for(int n=0;n<256;n++) if(n>=m && !(m&n) && !active[n].empty()) {
                int z=255^m^n;
                for(int i:active[m]) for(int j:active[n]) {
                    auto a=P[i],b=P[j];
                    int t=T-a.t-b.t,s=S-a.s-b.s,e=E-a.e-b.e;
                    if(t<0 || s<0 || e<0) continue;
                    int w=index.at(key(z,t,s)); assert(w>=0 && P[w].e==e);
                    C[w]|=table[B[i]][B[j]];
                }
            }
        return C;
    }
    void run() const {
        auto B=initial;
        B=step(B); flag(B,2|16|64|128,0,S,2);
        B=step(B); flag(B,1|16,T,0,1);
        B=step(B); flag(B,2|16,T,0,1);
        for(int i=0;i<3;i++) B=step(B);
        int count=0;
        for(auto f:B) { if(f&(1u<<7)) count++; }
        cout<<"k="<<k<<" profiles="<<P.size()<<" full-flags="<<count<<'\n';
        assert(count==(int)P.size());
    }
};
int main(){for(int k=4;k<=8;k++) Checker(k).run();}
