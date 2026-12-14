// Exact maximum number of defects at each top-clique count under an all-minimum-cover matching cap.
// C++17; q<=8, t=1 or 2 (also t=3 but slower). No floating-point arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
int pc(U x){return __builtin_popcount(x);}
int bit(U x){return __builtin_ctz(x);}
struct Edge{int a,b;};
// Matching number > t, using bitmask augmenting paths.
bool aug(int i,const array<U,8>& row,array<int,8>& mate,U& seen){
    U todo=row[i]&~seen;
    while(todo){int j=bit(todo);todo&=todo-1;if(seen>>j&1)continue;seen|=1u<<j;
        if(mate[j]<0||aug(mate[j],row,mate,seen)){mate[j]=i;return true;}}
    return false;
}
bool bad(int n,int m,U mask,int t){
    if(min(n,m)<=t||pc(mask)<=t)return false;
    array<U,8> row{};U a=(1u<<m)-1;
    if(t==1){U all=0;int nr=0;for(int i=0;i<n;++i){U s=(mask>>(i*m))&a;if(s){all|=s;++nr;}}return nr>=2&&pc(all)>=2;}
    for(int i=0;i<n;++i)row[i]=(mask>>(i*m))&a;
    array<int,8> mate;mate.fill(-1);int c=0;
    for(int i=0;i<n;++i){U seen=0;if(aug(i,row,mate,seen)&&++c>t)return true;}
    return false;
}
struct Cut{U forbid=0,edges=0;vector<int> index;int l=0,r=0;bool prefix=false;};
struct Run{
    int q,t,f;vector<int>w;vector<Edge>es;vector<Cut>cuts;
    vector<vector<pair<int,U>>> use;
    vector<vector<char>> table;
    vector<U> states;vector<int>&best;uint64_t nodes=0,leaves=0,valid=0;
    int base=0;bool all=true;
    Run(int Q,int T,int F,const vector<int>&W,vector<int>&B):q(Q),t(T),f(F),w(W),best(B){
        vector<int> block(q,-1);int at=f;for(int j=0;j<(int)w.size();++j){base+=w[j]*w[j];for(int i=0;i<w[j];++i)block[at++]=j;}
        assert(at==q);
        for(int i=0;i<q;++i)for(int j=f;j<q;++j)if(block[i]<block[j])es.push_back({i,j});
        assert(es.size()<=28);
        // Every admissible maximum clique selects an upset of free SCCs. All suffixes are upsets.
        for(U s=0;s<(1u<<w.size());++s){
            U S=0;for(int i=f;i<q;++i)if(s>>block[i]&1)S|=1u<<i;
            Cut c;c.index.assign(es.size(),-1);c.r=pc(S);c.l=q-c.r;
            U full=(1u<<w.size())-1;U p=full^s;c.prefix=((p&(p+1))==0);
            array<int,8> left{},right{};int a=0,b=0;for(int i=0;i<q;++i){if(S>>i&1)right[i]=b++;else left[i]=a++;}
            for(int j=0;j<(int)es.size();++j){auto e=es[j];bool x=(S>>e.a)&1,y=(S>>e.b)&1;
                if(x&&!y)c.forbid|=1u<<j;
                if(!x&&y){c.edges|=1u<<j;c.index[j]=left[e.a]*c.r+right[e.b];}}
            if(c.prefix)assert(c.forbid==0);
            cuts.push_back(c);
        }
        // Only suffix cuts may be pruned before all edges are chosen: other cuts might cease to be upsets.
        for(int i=0;i<(int)cuts.size();++i){auto&c=cuts[i];if(c.prefix&&min(c.l,c.r)>t){
            vector<char>a(1u<<(c.l*c.r));for(U m=0;m<a.size();++m)a[m]=bad(c.l,c.r,m,t);
            table.push_back(move(a));states.push_back(0);c.prefix=true;
        }else c.prefix=false;}
        use.resize(es.size());int idx=0;for(auto&c:cuts)if(c.prefix){for(int j=0;j<(int)es.size();++j)if(c.index[j]>=0)use[j].push_back({idx,1u<<c.index[j]});++idx;}
        dfs(0,0,0);
    }
    void dfs(int at,U edges,int m){
        ++nodes;
        if(at==(int)es.size()){
            ++leaves;int T=0;
            for(auto&c:cuts){if(edges&c.forbid)continue;++T;
                if(c.prefix||min(c.l,c.r)<=t)continue;
                U e=edges&c.edges;if(pc(e)<=t)continue;U x=0;while(e){int j=bit(e);e&=e-1;x|=1u<<c.index[j];}
                if(bad(c.l,c.r,x,t))return;
            }
            ++valid;best[T]=max(best[T],base+m);return;
        }
        dfs(at+1,edges,m);
        for(auto [i,b]:use[at])if(table[i][states[i]|b])return;
        for(auto [i,b]:use[at])states[i]|=b;
        dfs(at+1,edges|(1u<<at),m+1);
        for(auto [i,b]:use[at])states[i]^=b;
    }
};
void comp(int n,vector<int>&w,vector<vector<int>>&out){if(!n){out.push_back(w);return;}for(int k=1;k<=n;++k){w.push_back(k);comp(n-k,w,out);w.pop_back();}}
int main(int argc,char**argv){
    int q=argc>1?atoi(argv[1]):8,t=argc>2?atoi(argv[2]):1;assert(1<=q&&q<=8&&0<=t&&t<=3);
    for(int f=0;f<=q;++f){vector<int>best((1u<<(q-f))+1,-1);vector<vector<int>>ws;vector<int>w;comp(q-f,w,ws);uint64_t nodes=0,leaves=0,valid=0;
        for(auto&a:ws){Run run(q,t,f,a,best);nodes+=run.nodes;leaves+=run.leaves;valid+=run.valid;}
        cerr<<"q="<<q<<" t="<<t<<" f="<<f<<" compositions="<<ws.size()<<" nodes="<<nodes<<" leaves="<<leaves<<" valid="<<valid<<'\n';
        for(int T=1;T<(int)best.size();++T)if(best[T]>=0)cout<<q<<' '<<t<<' '<<f<<' '<<T<<' '<<best[T]<<'\n';
        cout.flush();
    }
}
