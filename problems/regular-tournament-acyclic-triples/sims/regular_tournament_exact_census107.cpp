// Exact regular-tournament census, fixing the out-neighborhood of vertex 0.
// No random sampling or external dependencies. C++20.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;

using Mask=unsigned;
struct Tournament {
    int n,m; Mask all;
    array<Mask,9> out{};
    array<int,9> degree{};
    uint64_t count=0,bad=0,modular_bad=0,modular_good=0;
    explicit Tournament(int n_):n(n_),m((n-1)/2),all((1u<<n)-1){}
    bool transitive(Mask s) const {
        for(Mask z=s;z;z&=z-1) {
            int v=countr_zero(z);
            if(popcount(out[v]&s)==2) return true;
        }
        return false;
    }
    vector<Mask> states() const {
        vector<Mask> v;
        for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) for(int k=j+1;k<n;++k) {
            Mask s=(1u<<i)|(1u<<j)|(1u<<k);
            if(transitive(s)) v.push_back(s);
        }
        return v;
    }
    bool reaches_all(const vector<Mask>& st, const array<Mask,9>& dirs) const {
        array<bool,512> valid{},seen{};
        for(auto s:st) valid[s]=true;
        array<Mask,84> q{};
        size_t a=0,b=1; q[0]=st[0]; seen[st[0]]=true;
        while(a<b) {
            Mask s=q[a++];
            for(Mask z=s;z;z&=z-1) {
                int i=countr_zero(z);
                for(Mask w=dirs[i]&~s;w;w&=w-1) {
                    int j=countr_zero(w);
                    Mask t=(s^(1u<<i))|(1u<<j);
                    if(valid[t]&&!seen[t]) {seen[t]=true;q[b++]=t;}
                }
            }
        }
        return b==st.size();
    }
    bool strong() const {
        auto st=states(); assert(!st.empty());
        assert(st.size()==size_t(n*m*(m-1)/2));
        if(!reaches_all(st,out)) return false;
        array<Mask,9> in{};
        for(int i=0;i<n;++i) in[i]=all^out[i]^(1u<<i);
        return reaches_all(st,in);
    }
    bool cyclic_module(Mask s) const {
        if(popcount(s)!=3 || transitive(s)) return false;
        for(Mask z=all^s;z;z&=z-1) {
            int i=countr_zero(z);
            Mask x=out[i]&s;
            if(x && x!=s) return false;
        }
        return true;
    }
    bool c3_of_c3() const {
        if(n!=9) return false;
        for(Mask a=1;a<=all;++a) {
            if(!(a&1)||!cyclic_module(a)) continue;
            Mask rem=all^a;
            for(Mask b=rem;b;b=(b-1)&rem) {
                if(!(b&(rem&-rem))||!cyclic_module(b)) continue;
                Mask c=rem^b;
                if(!cyclic_module(c)) continue;
                bool ab=(out[countr_zero(a)]&b)==b;
                bool bc=(out[countr_zero(b)]&c)==c;
                bool ca=(out[countr_zero(c)]&a)==a;
                if(ab==bc && bc==ca) return true;
            }
        }
        return false;
    }
    void evaluate() {
        for(int i=0;i<n;++i) assert(degree[i]==m && popcount(out[i])==m);
        ++count;
        bool s=strong(), c=c3_of_c3();
        if(!s){++bad;if(c)++modular_bad;else if(bad-modular_bad<=3){
            cout<<"nonmodular obstruction ";
            for(int i=0;i<n;++i) cout<<out[i]<<' ';
            cout<<'\n';
        }}
        else if(c) ++modular_good;
    }
    // Orient all not-yet-fixed edges of vertex v in one step.
    void dfs(int v) {
        if(v==n){evaluate();return;}
        Mask later=all&~((1u<<(v+1))-1);
        int need=m-degree[v], k=popcount(later);
        if(need<0||need>k) return;
        for(Mask take=later;;take=(take-1)&later) {
            if(popcount(take)==need) {
                bool ok=true;
                for(Mask z=later;z;z&=z-1) {
                    int w=countr_zero(z);
                    int d=degree[w]+((take&(1u<<w))?0:1);
                    // Each later vertex has k-1 remaining undetermined incidences.
                    if(d>m || d+k-1<m){ok=false;break;}
                }
                if(ok) {
                    out[v]|=take; degree[v]+=need;
                    Mask lose=later^take;
                    for(Mask z=lose;z;z&=z-1){int w=countr_zero(z);out[w]|=1u<<v;++degree[w];}
                    dfs(v+1);
                    for(Mask z=lose;z;z&=z-1){int w=countr_zero(z);out[w]^=1u<<v;--degree[w];}
                    out[v]^=take;degree[v]-=need;
                }
            }
            if(take==0) break;
        }
    }
    void run(){
        for(int w=1;w<n;++w) if(w<=m){out[0]|=1u<<w;++degree[0];}
        else {out[w]|=1;++degree[w];}
        dfs(1);
    }
};
uint64_t choose(int n,int k){uint64_t z=1;for(int i=1;i<=k;++i)z=z*(n-i+1)/i;return z;}

int main(){
    for(int n:{5,7,9}){
        Tournament t(n);t.run();
        auto factor=choose(n-1,(n-1)/2);
        cout<<"n="<<n<<" fixed="<<t.count<<" labeled="<<t.count*factor
            <<" bad_fixed="<<t.bad<<" bad_labeled="<<t.bad*factor
            <<" c3_of_c3_bad_fixed="<<t.modular_bad
            <<" c3_of_c3_good_fixed="<<t.modular_good<<endl;
        if(n==5){assert(t.count*factor==24);assert(t.bad==0);}
        if(n==7){assert(t.count*factor==2640);assert(t.bad==0);}
        if(n==9){assert(t.count*factor==3230080);assert(t.modular_bad==64);assert(t.modular_good==0);}
    }
    cout<<"PASS exact census and minimality; all bad cases classified by printed counts\n";
}
