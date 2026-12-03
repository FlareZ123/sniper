// Exact certificates for weak enumerative chromatic-choosability of
// all 2-chromatic graphs of order <=5 and 3-chromatic graphs of order <=7.
// g++ -O3 -std=c++17 -Wall -Wextra nearohba-refinement-agent21.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask = uint64_t;
struct Flow {
    struct Edge { int to, residual, reverse; };
    struct Orig { int u, pos, cap; };
    vector<vector<Edge>> g; vector<Orig> original; vector<int> level,next;
    explicit Flow(int n):g(n),level(n),next(n){}
    void add(int u,int v,int c){
        original.push_back({u,int(g[u].size()),c});
        g[u].push_back({v,c,int(g[v].size())});
        g[v].push_back({u,0,int(g[u].size())-1});
    }
    bool bfs(int s,int t){
        fill(level.begin(),level.end(),-1);queue<int>q;q.push(s);level[s]=0;
        while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.residual&&level[e.to]<0){level[e.to]=level[u]+1;q.push(e.to);}}
        return level[t]>=0;
    }
    int dfs(int u,int t,int f){
        if(u==t)return f;
        for(int&i=next[u];i<int(g[u].size());i++){
            auto&e=g[u][i];if(e.residual&&level[e.to]==level[u]+1){int z=dfs(e.to,t,min(f,e.residual));if(z){e.residual-=z;g[e.to][e.reverse].residual+=z;return z;}}
        }return 0;
    }
    int solve(int s,int t){int z=0;while(bfs(s,t)){fill(next.begin(),next.end(),0);while(int x=dfs(s,t,100000000))z+=x;}return z;}
    // Independently check the resulting integer flow, not just its reported value.
    void verify(int s,int t,int wanted)const{
        vector<int>bal(g.size());for(auto a:original){auto e=g[a.u][a.pos];int f=a.cap-e.residual;assert(0<=f&&f<=a.cap);assert(g[e.to][e.reverse].residual==f);bal[a.u]-=f;bal[e.to]+=f;}
        for(int u=0;u<int(g.size());u++)assert(bal[u]==(u==s?-wanted:u==t?wanted:0));
    }
};
template<int N,int K>struct Check {
    using Arr=array<int,N>;
    struct Part{Arr a;int blocks;};
    vector<Part>parts;unordered_map<int,int>id;
    vector<pair<int,int>>arcs;vector<int>demand;
    int p,factorial=1,total_choices=1; vector<int>lists;vector<Mask>pairs;
    Mask full;Arr choice;long long passed=0;
    int code(const Arr&a)const{int r=0;for(int x:a)r=r*(N+1)+x;return r;}
    void partitions(Arr&a,int i,int b){
        if(i==N){id.emplace(code(a),int(parts.size()));parts.push_back({a,b});return;}
        for(int x=0;x<=b;x++){a[i]=x;partitions(a,i+1,max(b,x+1));}
    }
    void prepare(){
        Arr a{};partitions(a,0,0);
        for(int i=1;i<=K;i++){factorial*=i;}for(int i=0;i<N;i++)total_choices*=K;
        for(int u=0;u<int(parts.size());u++){
            const auto&P=parts[u];if(P.blocks==K)demand.push_back(u);
            if(P.blocks>K)for(int i=0;i<P.blocks;i++)for(int j=i+1;j<P.blocks;j++){
                Arr b{},ren{};ren.fill(-1);int c=0;
                for(int v=0;v<N;v++){int x=P.a[v];if(x==j)x=i;if(ren[x]<0)ren[x]=c++;b[v]=ren[x];}
                arcs.emplace_back(u,id.at(code(b)));
            }
        }
        cout<<"N="<<N<<" K="<<K<<" partitions="<<parts.size()<<" demand partitions="<<demand.size()<<" arcs="<<arcs.size()<<'\n';
    }
    void list_colorings(int i,array<int,16>&names,int nb,Arr&a,vector<int>&cnt){
        if(i==N){++cnt[id.at(code(a))];return;}
        unsigned mask=lists[choice[i]];
        while(mask){int c=__builtin_ctz(mask);mask&=mask-1;int old=names[c];if(old<0)names[c]=nb;a[i]=names[c];list_colorings(i+1,names,nb+(old<0),a,cnt);names[c]=old;}
    }
    void certificate(){
        vector<int>cnt(parts.size());array<int,16>names;names.fill(-1);Arr a{};
        list_colorings(0,names,0,a,cnt);assert(accumulate(cnt.begin(),cnt.end(),0)==total_choices);
        int s=parts.size(),t=s+1,wanted=factorial*int(demand.size());Flow f(t+1);
        for(int u=0;u<s;u++)if(parts[u].blocks>=K&&cnt[u])f.add(s,u,cnt[u]);
        for(auto [u,v]:arcs)f.add(u,v,total_choices);
        for(int u:demand)f.add(u,t,factorial);
        assert(f.solve(s,t)==wanted);f.verify(s,t,wanted);passed++;
    }
    void enumerate(int i,int low,Mask covered){
        // Each remaining K-list covers at most binom(K,2) new pairs.
        if(__builtin_popcountll(full&~covered)>(N-i)*K*(K-1)/2)return;
        if(i==N){if(covered==full)certificate();return;}
        // Vertex relabeling lets us take a multiset of lists.
        for(int j=low;j<int(lists.size());j++){choice[i]=j;enumerate(i+1,j,covered|pairs[j]);}
    }
    void run(){
        prepare();for(p=K;p*(p-1)<=N*K*(K-1);p++){
            lists.clear();pairs.clear();assert(p<=16&&p*(p-1)/2<64);
            for(int x=0;x<(1<<p);x++)if(__builtin_popcount(unsigned(x))==K){
                Mask m=0;int q=0;
                for(int i=0;i<p;i++)for(int j=0;j<i;j++,q++)if((x>>i&1)&&(x>>j&1))m|=Mask(1)<<q;
                lists.push_back(x);pairs.push_back(m);
            }
            full=(Mask(1)<<(p*(p-1)/2))-1;passed=0;enumerate(0,0,0);
            cout<<"palette="<<p<<" verified covering multisets="<<passed<<'\n';
        }
    }
};
int main(){Check<5,2>{}.run();Check<7,3>{}.run();cout<<"PASS all certificates\n";}
