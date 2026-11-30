// Exact independent b_8<=16 exclusion. C++17; no external dependencies.
#include <bits/stdc++.h>
using namespace std;
using U = uint64_t;
const U ALL = (1ULL<<35)-1;
const unsigned PA = (1u<<21)-1;
vector<int> tr;
vector<U> qm;
vector<unsigned> linkmask;
long long ln[9]{}, ext[9]{}, qn[9]{};
int target;
int pc(U x){return __builtin_popcountll(x);}
int bit(U x){return __builtin_ctzll(x);}

// Complete a chosen link by at most slots allowed complementary 4-sets.
bool cover(U rem, U cand, int slots) {
    ++qn[target];
    if(!rem) return true;
    if(!slots || pc(rem)>4*slots) return false;
    U cv=0; int cnt[35]={};
    for(U a=cand;a;a&=a-1) {
        U t=qm[bit(a)]&rem; cv|=t;
        for(;t;t&=t-1) ++cnt[bit(t)];
    }
    if(cv!=rem) return false;
    int p=-1,best=36;
    for(U a=rem;a;a&=a-1) {
        int j=bit(a); if(cnt[j]<best) best=cnt[j],p=j;
    }
    for(U a=cand;a;a&=a-1) {
        int j=bit(a); U b=1ULL<<j;
        if(!(qm[j]&(1ULL<<p))) continue;
        cand^=b; // later branches exclude this earlier pivot-covering choice
        if(cover(rem&~qm[j],cand,slots-1)) return true;
    }
    return false;
}

// Enumerate exactly target distinct link triples covering every pair.
bool links(unsigned rem,U cand,U sel,int slots) {
    ++ln[target];
    if(!slots) {
        if(rem) return false;
        ++ext[target];
        // Index j denotes link triple j and 4-set complement of triple j.
        return cover(ALL&~sel,ALL&~sel,16-target);
    }
    if(pc(rem)>3*slots || pc(cand)<slots) return false;
    if(!rem) {
        for(U a=cand;a;a&=a-1) {
            int j=bit(a); U b=1ULL<<j; cand^=b;
            if(links(0,cand,sel|b,slots-1)) return true;
        }
        return false;
    }
    unsigned cv=0; int cnt[21]={};
    for(U a=cand;a;a&=a-1) {
        unsigned t=linkmask[bit(a)]&rem; cv|=t;
        for(;t;t&=t-1) ++cnt[__builtin_ctz(t)];
    }
    if(cv!=rem) return false;
    int p=-1,best=36;
    for(unsigned a=rem;a;a&=a-1) {
        int j=__builtin_ctz(a); if(cnt[j]<best) best=cnt[j],p=j;
    }
    for(U a=cand;a;a&=a-1) {
        int j=bit(a); U b=1ULL<<j;
        if(!(linkmask[j]&(1u<<p))) continue;
        cand^=b;
        if(links(rem&~linkmask[j],cand,sel|b,slots-1)) return true;
    }
    return false;
}
int main() {
    vector<int> pairs;
    for(int a=0;a<128;a++) {
        int k=__builtin_popcount((unsigned)a);
        if(k==2) pairs.push_back(a);
        if(k==3) tr.push_back(a);
    }
    for(int t:tr) {
        unsigned v=0;
        for(int i=0;i<21;i++) if((t&pairs[i])==pairs[i]) v|=1u<<i;
        linkmask.push_back(v);
        int q=127^t; U w=0;
        for(int i=0;i<35;i++) if((q&tr[i])==tr[i]) w|=1ULL<<i;
        qm.push_back(w);
    }
    for(target=7;target<=8;target++) {
        // Any link contains some triple; relabel it to 012, index 0.
        bool sol=links(PA&~linkmask[0],ALL^1,1,target-1);
        cout<<target<<" solution="<<sol<<" linknodes="<<ln[target]
            <<" links="<<ext[target]<<" covernodes="<<qn[target]<<endl;
        if(sol) return 1;
    }
}
