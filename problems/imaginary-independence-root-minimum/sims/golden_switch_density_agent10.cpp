#include <array>
#include <algorithm>
#include <functional>
#include <iostream>
#include <map>
#include <vector>
#include <climits>
using namespace std;
struct Entry {int e10=INT_MAX,e11=INT_MAX,count=0;};
int main(){
    map<array<int,8>,Entry> tab; long long samples=0;
    for(int n=0;n<=7;n++){
        vector<pair<int,int>> pairs;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)pairs.push_back({i,j});
        int limit=1<<pairs.size();
        for(int m=0;m<limit;m++){
            vector<int> succ(n,0);
            for(int e=0;e<(int)pairs.size();e++)if(m>>e&1)succ[pairs[e].first]|=1<<pairs[e].second;
            bool trans=true;
            for(int i=0;i<n && trans;i++)for(int j=i+1;j<n;j++)
                if((succ[i]>>j&1) && (succ[j]&~succ[i])){trans=false;break;}
            if(!trans)continue;
            vector<int> ideals;
            for(int S=0;S<(1<<n);S++){
                bool ok=true;
                for(int i=0;i<n;i++)if((S>>i&1)&&(succ[i]&~S)){ok=false;break;}
                if(ok)ideals.push_back(S);
            }
            vector<int> w(n,1);
            function<void(int,int)> rec=[&](int i,int A){
                if(i==n){
                    array<int,8> g{};
                    for(int S:ideals){int s=0;for(int j=0;j<n;j++)if(S>>j&1)s+=w[j];g[s]++;}
                    int miss=0;
                    for(int v=0;v<n;v++){int z=w[v];for(int j=0;j<n;j++)if(succ[v]>>j&1)z+=w[j];miss+=w[v]*z;}
                    auto &p=tab[g];p.e10=min(p.e10,10*A-miss);p.e11=min(p.e11,11*A-miss);p.count++;samples++;
                    return;
                }
                for(int a=1;A+a+n-i-1<=7;a++){w[i]=a;rec(i+1,A+a);}
            };
            rec(0,0);
        }
    }
    cerr<<"weighted posets "<<samples<<" signatures "<<tab.size()<<"\n";
    for(auto &kv:tab){for(int a:kv.first)cout<<a<<' ';cout<<kv.second.e10<<' '<<kv.second.e11<<' '<<kv.second.count<<'\n';}
}
