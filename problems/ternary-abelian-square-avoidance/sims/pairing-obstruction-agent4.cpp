// Exhaustive two-projection obstruction for a six-symbol source.
// C++17; no dependencies, randomization, hashing, or search cutoff.
#include <array>
#include <cstdint>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Counts = array<int,3>;
void census(const string& p,const string& q,bool shared,int N) {
    int n = (int)p.size();
    vector<int> w(N);
    vector<uint64_t> count(N+1);
    auto suffix_good = [&](const string& projection,int m) {
        Counts d{};
        for (int k=1;2*k<=m;++k) {
            d[projection[w[m-k]]-'0']+=2;
            --d[projection[w[m-2*k]]-'0'];
            --d[projection[w[m-2*k+1]]-'0'];
            if (k>=2 && d==Counts{}) return false;
        }
        return true;
    };
    auto dfs = [&](auto&& self,int m)->void {
        ++count[m];
        if (m==N) return;
        for(int x=0;x<n;++x) {
            if(m==0 && (shared ? x>1 : x>0)) continue;
            if(m>0 && x==w[m-1] && !(shared && x==0)) continue;
            w[m]=x;
            if(suffix_good(p,m+1) && suffix_good(q,m+1)) self(self,m+1);
        }
    };
    dfs(dfs,0);
    cout<<p<<' '<<q<<" counts:";
    for(auto c:count) cout<<' '<<c;
    cout<<'\n';
    if(count.back()!=0) throw "obstruction not proved";
}
int main() {
    census("001122","011220",false,64);
    census("01122","01212",true,58);
}
