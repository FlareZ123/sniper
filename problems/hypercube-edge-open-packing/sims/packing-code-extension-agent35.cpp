// Exact candidate count for extensions of a classified maximum independent code.
// Usage: ./code-extension <min-isolated> < official dataset (header: count,length).
// For length 10 this reports the unique-conflict-target obstruction instead.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
int main(int argc,char**argv){
    assert(argc==2);int mint=stoi(argv[1]),K,d;cin>>K>>d;
    assert(K>0 && (d==9||d==10));
    int global_max=0,max_unique_targets=0,global_upper=0,min_size=100;
    uint64_t unions=0;
    for(int q=0;q<K;q++){
        int k;cin>>k;assert(k>0);vector<int>C(k);vector<bool> in(1<<d);
        for(int&x:C){cin>>x;assert(cin&&x>=0&&x<(1<<d)&&!in[x]);in[x]=true;}
        for(int i=0;i<k;i++)for(int j=0;j<i;j++)assert(pc(C[i]^C[j])>=3);
        min_size=min(min_size,k);
        vector<vector<int>> conflicts;
        for(int x=0;x<(1<<d);x++)if(!in[x]){
            vector<int> v;
            for(int i=0;i<k;i++)if(pc(x^C[i])<=2)v.push_back(i);
            conflicts.push_back(v);
        }
        vector<bool> target(k);
        for(auto&v:conflicts)if(v.size()==1)target[v[0]]=true;
        max_unique_targets=max(max_unique_targets,(int)count(target.begin(),target.end(),true));
        if(d==10)continue;
        assert(k<64&&mint<=k);int a=k-mint;
        unordered_map<U,int> freq;
        for(auto&v:conflicts)if(!v.empty()&&(int)v.size()<=a){
            U m=0;for(int i:v)m|=U(1)<<i;freq[m]++;
        }
        vector<U> masks;for(auto&kv:freq)masks.push_back(kv.first);
        vector<vector<U>> lev(a+1);
        unordered_set<U> seen;seen.insert(0);lev[0].push_back(0);
        int mx=0;
        for(int j=0;j<=a;j++){
            for(U p:lev[j]){
                int ct=0;
                // Count every candidate whose nonempty conflict mask is contained in p.
                if((1ULL<<j)<masks.size()){
                    for(U v=p;v;v=(v-1)&p){auto it=freq.find(v);if(it!=freq.end())ct+=it->second;}
                }else{for(auto&kv:freq)if((kv.first&p)==kv.first)ct+=kv.second;}
                mx=max(mx,ct);
                if(j==a)continue;
                for(U v:masks){U w=p|v;int l=pc(w);
                    if(l>j&&l<=a&&seen.insert(w).second)lev[l].push_back(w);
                }
            }
        }
        unions+=seen.size();global_max=max(global_max,mx);
        // Caro-Wei with the actual maximum code size k:
        // u<=6|S|+4k<=10k+6*mx. (Every added center has a nonempty mask.)
        global_upper=max(global_upper,10*k+6*mx);
        if((q+1)%1000==0)cerr<<"processed "<<q+1<<" of "<<K<<" codes\n";
    }
    int extra;assert(!(cin>>extra));assert(cin.eof());
    cout<<"length="<<d<<" classes="<<K<<" code-size="<<min_size
        <<" unique-conflict-targets-max="<<max_unique_targets;
    if(d==9)cout<<" min-isolated="<<mint<<" union-masks="<<unions
        <<" max-extension-candidates="<<global_max<<" one-sided-upper="<<global_upper;
    cout<<"\n";
}
