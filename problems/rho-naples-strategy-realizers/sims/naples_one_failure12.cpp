// g++ -std=c++17 -O3 naples_one_failure12.cpp -o check && ./check
// Independent literal parking simulator; no prefix-deficit or threshold DP.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using V=vector<int>;

bool parks(const V&a,const V&r){
    int n=a.size(); uint64_t H=(uint64_t(1)<<n)-1;
    for(int j=0;j<n;++j){
        int p=0;
        for(int x=a[j];x>=max(1,a[j]-r[j]);--x)
            if(H>>(x-1)&1){p=x;break;}
        if(!p)for(int x=a[j]+1;x<=n;++x)
            if(H>>(x-1)&1){p=x;break;}
        if(!p)return false;
        H^=uint64_t(1)<<(p-1);
    }
    return true;
}
// t_i=0 means inactive; otherwise f_i=t_i-1 (1<=t_i<=i-1).
V failure(const V&t){V f(t.size());for(int j=0;j<(int)t.size();++j)f[j]=t[j]?t[j]-1:j;return f;}
int last(const V&t){for(int j=t.size()-1;j>=0;--j)if(t[j])return j+1;return 0;}
bool criterion(const V&t){
    int k=last(t);if(!k)return false;
    int low=k;V delta(k+1);
    for(int j=1;j<=k;++j)if(t[j-1]){low=min(low,t[j-1]);++delta[t[j-1]];--delta[j];}
    int c=0;for(int u=0;u<k;++u){c+=delta[u];if(u>=low&&!c)return false;}
    return true;
}
V witness(const V&t){
    int n=t.size(),k=last(t),e=n-k+1;assert(k);
    V a(n);for(int j=1;j<=n;++j)a[j-1]=j>k?j-k:e+(t[j-1]?t[j-1]:j);
    return a;
}
// A permutation written by rank insertion from the inversion sequence e_i.
V permutation(const V&t){
    V p;for(int i=1;i<=(int)t.size();++i){int E=t[i-1]?i-t[i-1]:0;int x=i-E;for(int&y:p)if(y>=x)++y;p.push_back(x);}return p;
}
bool single_nonsingleton_block(const V&p){
    int blocks=0,start=0,m=0;for(int j=0;j<(int)p.size();++j){m=max(m,p[j]);if(m==j+1){if(j+1-start>1)++blocks;start=j+1;}}return blocks==1;
}
bool next_profile(V&t){for(int i=1;i<(int)t.size();++i){if(++t[i]<=i)return true;t[i]=0;}return false;}
bool next_word(V&a){int n=a.size();for(int&i:a){if(++i<=n)return true;i=1;}return false;}
uint64_t fact(int n){uint64_t z=1;for(int j=2;j<=n;++j)z*=j;return z;}
int main(){
    uint64_t words=0, profiles=0, positives=0, witnesses=0, direct_strategy_tests=0;
    V a,t;
    vector<uint64_t> indecomp(10);indecomp[1]=1;
    for(int n=2;n<=9;++n){indecomp[n]=fact(n);for(int j=1;j<n;++j)indecomp[n]-=indecomp[j]*fact(n-j);}
    for(int n=1;n<=9;++n){
        set<V> actual,predicted;
        if(n<=7){
            // Every word is classified without the proposed interval rule:
            // determine singleton-rescue thresholds by literal strategy runs;
            // if their complementary maximal failure is indeed failing, the
            // success up-set has precisely that boundary by monotonicity.
            a.assign(n,1);V r(n),f(n);
            do{
                ++words;if(parks(a,r))continue;
                t.assign(n,0);
                for(int j=1;j<n;++j){int lo=0,hi=j+1;while(hi-lo>1){int m=(lo+hi)/2;r[j]=m;if(parks(a,r))hi=m;else lo=m;r[j]=0;}if(hi<=j)t[j]=hi;}
                if(last(t)&&!parks(a,failure(t)))actual.insert(t);
            }while(next_word(a));
        }
        uint64_t num=0;t.assign(n,0);
        do{
            ++profiles;bool yes=criterion(t);
            assert(yes==single_nonsingleton_block(permutation(t)));
            if(!yes)continue;
            ++num;++positives;V w=witness(t);assert(!parks(w,failure(t)));
            for(int j=1;j<n;++j)if(t[j]){V r(n);r[j]=t[j];assert(parks(w,r));++witnesses;}
            // Exhaust all n! legal strategies for every accepted profile at n<=6.
            if(n<=6){V r(n);do{bool success=false;for(int j=1;j<n;++j)success|=(t[j]&&r[j]>=t[j]);assert(parks(w,r)==success);++direct_strategy_tests;}while(next_profile(r));}
            if(n<=7)predicted.insert(t);
        }while(next_profile(t));
        if(n<=7)assert(actual==predicted);
        uint64_t expected=0;for(int j=2;j<=n;++j)expected+=(n-j+1)*indecomp[j];assert(num==expected);
        cout<<"n="<<n<<" realizable="<<num<<" of "<<fact(n)-1<<" nonempty profiles"<<(n<=7?"; all preference words independently checked":"; explicit witness checks")<<"\n";
    }
    cout<<"PASS "<<words<<" words, "<<profiles<<" profiles, "<<positives<<" positive profiles, "<<witnesses<<" singleton witnesses, "<<direct_strategy_tests<<" direct strategy tests\n";
}
