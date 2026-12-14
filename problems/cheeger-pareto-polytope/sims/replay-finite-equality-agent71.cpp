// Independent exact-profile replay for the all-t Cheeger-Pareto equality family.
// Reimplemented by Agent 71; no external libraries or floating-point arithmetic.
#include <array>
#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <set>
#include <utility>
#include <vector>
using namespace std;
using Map = array<int,4>;
static constexpr int NPROFILES = 14348907; // 3^15

int main() {
    set<Map> remaining;
    for (int a=0;a<4;++a) for (int b=0;b<4;++b)
    for (int c=0;c<4;++c) for (int d=0;d<4;++d) {
        Map f{a,b,c,d};
        if (f[0]!=0 && f[1]!=1 && f[2]!=2 && f[3]!=3) remaining.insert(f);
    }
    if (remaining.size()!=81) return 2;
    long long checked=0;
    int orbit_count=0;
    while (!remaining.empty()) {
        const Map f=*remaining.begin();
        array<int,4> perm{0,1,2,3};
        set<Map> orbit;
        do {
            Map g{};
            for (int i=0;i<4;++i) g[perm[i]]=perm[f[i]];
            orbit.insert(g);
        } while (next_permutation(perm.begin(),perm.end()));
        for (const auto& g:orbit) if (remaining.erase(g)!=1) return 3;
        vector<pair<int,int>> matchings;
        int qtype=8;
        for (int i=0;i<4;++i) for (int j=i+1;j<4;++j,++qtype) {
            int bi=2*i+(f[i]==j), bj=2*j+(f[j]==i);
            matchings.emplace_back(bi,qtype);
            matchings.emplace_back(bj,qtype);
            matchings.emplace_back(qtype,14);
        }
        if (matchings.size()!=18) return 4;
        long long profiles=0;
        for (int code=0;code<NPROFILES;++code) {
            int z=code, ones=0, plateau=0, state[15], numer[15];
            for (int i=0;i<15;++i) {
                state[i]=z%3; z/=3;
                ones += (state[i]==2);
                plateau += (state[i]==1);
            }
            if (plateau==0) {
                if (ones>7) continue;
            } else if (2*ones>=15 || 2*(ones+plateau)<=15) continue;
            const int den=plateau ? 2*plateau : 1;
            const int alpha_num=plateau ? 15-2*ones : 0;
            for (int i=0;i<15;++i)
                numer[i]=state[i]==2 ? den : state[i]==1 ? alpha_num : 0;
            long long cut_scaled=0, size_num=0;
            for (int i=0;i<4;++i) {
                int s=numer[2*i]+numer[2*i+1];
                cut_scaled += 2LL*s*(2*den-s);
                size_num += s;
            }
            for (int i=8;i<15;++i) {
                cut_scaled += 2LL*numer[i]*(den-numer[i]);
                size_num += numer[i];
            }
            for (auto [a,b]:matchings)
                cut_scaled += 1LL*den*abs(numer[a]-numer[b]);
            const long long expansion_gap=cut_scaled-1LL*den*size_num;
            const long long hub_gap=cut_scaled-6LL*den*numer[14];
            if (expansion_gap<0 || hub_gap<0) {
                cerr<<"counterexample map="<<f[0]<<f[1]<<f[2]<<f[3]
                    <<" profile="<<code<<" exp="<<expansion_gap
                    <<" hub="<<hub_gap<<'\n';
                return 1;
            }
            ++profiles;
        }
        if (profiles!=11833237LL) return 5;
        checked+=profiles;
        ++orbit_count;
        cout<<"orbit "<<orbit_count<<" size "<<orbit.size()
            <<" profiles "<<profiles<<" verified\n";
    }
    if (orbit_count!=6 || checked!=70999422LL) return 6;
    cout<<"INDEPENDENT PASS: "<<orbit_count<<" orbits, "<<checked
        <<" exact rational extreme profiles, both inequalities.\n";
}
