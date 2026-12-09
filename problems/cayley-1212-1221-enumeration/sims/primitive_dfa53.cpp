#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <string>

using namespace std;
using I=int64_t;
vector<I> avoid(int a,int b,int h,int k,int nmax){
    const int L=a+b+h, base=L, pairs=k*(k-1)/2;
    I bound=k;for(int n=1;n<nmax;n++){assert(bound<=INT64_MAX/(k-1));bound*=k-1;}
    vector<uint64_t> pw(pairs+1,1);
    vector<pair<int,int>> pairlist;
    for(int u=0;u<k;u++)for(int v=u+1;v<k;v++)pairlist.push_back({u,v});
    for(int i=1;i<=pairs;i++){
        assert(pw[i-1]<=UINT64_MAX/base);
        pw[i]=pw[i-1]*base;
    }
    assert(pw[pairs]<=UINT64_MAX/(k+1));
    unordered_map<uint64_t,I> dp,next;
    dp[k]=1;
    vector<I> totals(nmax+1);totals[0]=1;
    for(int n=1;n<=nmax;n++){
        next.clear();
        for(const auto &[key,val]:dp){
            uint64_t state=key/(k+1);int last=key%(k+1);
            array<int,32> progress{};auto w=state;
            for(int i=0;i<pairs;i++){progress[i]=w%base;w/=base;}
            for(int letter=0;letter<k;letter++)if(letter!=last){
                uint64_t target=state;bool okay=true;
                for(int i=0;i<pairs;i++){
                    auto [u,v]=pairlist[i];int p=progress[i];
                    int expect=p<a||p>=a+h?u:v;
                    if(letter==expect){if(p==L-1){okay=false;break;}target+=pw[i];}
                }
                if(okay)next[target*(k+1)+letter]+=val;
            }
        }
        dp.swap(next); for(auto &[key,val]:dp)totals[n]+=val;
    }
    cerr<<"a="<<a<<" b="<<b<<" h="<<h<<" k="<<k<<" n="<<nmax<<" states="<<dp.size()<<"\n";
    return totals;
}
I choose3(int k){return k*(k-1)*(k-2)/6;}
I ipow(int a,int n){I r=1;while(n-->0)r*=a;return r;}
I expected(int a,int b,int h,int k){int z=k-1,m=k-2;I coeff=0;if(h>=3)coeff=2*ipow(z,h-3)*(2*z*z-z-1)+4-5*z;else coeff=2-z;return choose3(k)*m*m*coeff*(b-a-1);}
int main(int argc,char **argv){
    int k=argc>1?stoi(argv[1]):4,smax=argc>2?stoi(argv[2]):6,hmax=argc>3?stoi(argv[3]):5;
    int checks=0;
    for(int s=4;s<=smax;s++)for(int h=2;h<=hmax;h++){
        int n0=2*s+2*h+1+(k==3&&h==2);auto prev=avoid(1,s-1,h,k,n0);
        for(int a=2;a<=s/2;a++){
            auto cur=avoid(a,s-a,h,k,n0);
            for(int n=0;n<n0;n++)if(prev[n]!=cur[n]){
                cerr<<"EARLY DIFF n="<<n<<" s="<<s<<" h="<<h<<" k="<<k<<" a="<<a<<" d="<<prev[n]-cur[n]<<endl;return 1;
            }
            I want=k==3&&h==2?I(s-2*a+1):expected(a-1,s-a+1,h,k);
            if(prev[n0]-cur[n0]!=want){cerr<<"BAD COEFF "<<prev[n0]-cur[n0]<<" want "<<want<<endl;return 1;}
            cout<<s<<" "<<h<<" "<<k<<" "<<a-1<<" "<<n0<<" "<<want<<" PASS\n";checks++;prev=move(cur);
        }
    }
    cout<<"PASS "<<checks<<" adjacent-split full-avoidance tests\n";
}
