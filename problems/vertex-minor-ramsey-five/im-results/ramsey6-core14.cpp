// Standalone integer certificate for the fourteen-core obstruction.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
constexpr int n=14,N=1<<n,L=N/64;
using U=uint16_t; using Bits=array<uint64_t,L>; using Basis=array<U,n>;
vector<Bits> bad(N); set<Basis> spaces;
uint64_t leaves=0;
array<U,n>A{};
int insert(Basis &b,U x){
    while(x){
        int i=31-__builtin_clz((unsigned)x);
        if(b[i])x^=b[i];
        else{b[i]=x;return 1;}
    }
    return 0;
}
Basis canonical(Basis b){
    for(int i=0;i<n;i++)if(b[i])
        for(int j=i+1;j<n;j++)if((b[j]>>i)&1)b[j]^=b[i];
    return b;
}
void dfs(int i,int rank,Basis b){
    if(rank>10)return;
    if(i==n){++leaves;assert(rank==10);spaces.insert(canonical(b));return;}
    for(U x:{U(1<<i),A[i],U(A[i]^(1<<i))}){
        Basis c=b;int inc=insert(c,x);dfs(i+1,rank+inc,c);
    }
}
void parse(string g){
    A.fill(0);assert(g[0]-63==n && g.size()==17);
    int bit=0;
    for(int j=1;j<n;j++)for(int i=0;i<j;i++,bit++)
        if(((g[1+bit/6]-63)>>(5-bit%6))&1){A[i]|=1<<j;A[j]|=1<<i;}
}
inline bool allowed(int a,int b){return !(bad[a][b/64]>>(b%64)&1);}
uint64_t nodes,cliques,coverage_pass;
int target;
vector<pair<U,int>> low;
void expand(vector<int> cand, vector<int>&cur){
    ++nodes;
    vector<int> order,colors;int color=0;
    // Partition candidates into independent sets in the pair compatibility graph.
    while(!cand.empty()){
        ++color;vector<int> rest,cls;
        for(int v:cand){
            bool ok=true;
            for(int w:cls)if(allowed(v,w)){ok=false;break;}
            if(ok){cls.push_back(v);order.push_back(v);colors.push_back(color);}
            else rest.push_back(v);
        }
        cand.swap(rest);
    }
    for(int i=(int)order.size()-1;i>=0;i--){
        if(cur.size()+colors[i]<target)return;
        int v=order[i];bool ok=true;
        // Three chosen masks must not agree on any dimension-four kernel.
        for(size_t a=0;a<cur.size();++a)for(size_t b=a+1;b<cur.size();++b)
            if(!allowed(cur[a]^cur[b],cur[a]^v))ok=false;
        if(!ok)continue;
        cur.push_back(v);
        if(cur.size()==target){
            ++cliques;
            for(auto [x,w]:low){
                int c=0;for(int a:cur)c+=__builtin_parity(a&x);
                if(c<target+1-w||c>w){ok=false;break;}
            }
            if(ok){
                ++coverage_pass;
                cout<<" candidate ";for(auto a:cur)cout<<a<<",";cout<<endl;
            }
        }else{
            vector<int> next;
            for(int j=0;j<i;j++)if(allowed(v,order[j]))next.push_back(order[j]);
            if(!next.empty())expand(move(next),cur);
        }
        cur.pop_back();
    }
}
int main(){
    vector<string> graphs={
        "M_Chb}}~w?O@OMoN_","MAgrCnM?B_saRuu~?","MAgrCnM?B_gqzScm?",
        "MKCiSK?oHp\\tN^u}?","MKCiSK?oHTEs}[t]_","MGaPqw?gIHZM{zJ~?","M@UeF{?KITKsc~b|_"
    };
    const array<int,7> expected_rank4={10125,1863,2156,2103,2184,1974,1911};
    const array<int,7> expected6={0,70,0,0,0,98,0};
    const array<int,7> expected7={0,10,0,0,0,14,0};
    for(int id=0;id<(int)graphs.size();++id){
        string g=graphs[id];parse(g);
        spaces.clear();leaves=0;for(auto &x:bad)x.fill(0);dfs(0,0,{});
        assert(leaves==expected_rank4[id]);
        for(auto &b:spaces){
            vector<U> s{0};
            for(U x:b)if(x){int l=s.size();for(int i=0;i<l;i++)s.push_back(s[i]^x);}
            assert(s.size()==1024);
            Bits mask{};for(int x:s)mask[x/64]|=1ULL<<(x%64);
            for(int x:s)for(int j=0;j<L;j++)bad[x][j]|=mask[j];
        }
        int maxdeg=0,empty=0;long long edge=0;vector<pair<int,int>> ds;
        for(int v=0;v<N;v++){
            int deg=0;
            for(int j=0;j<L;j++)deg+=64-__builtin_popcountll(bad[v][j]);
            if(allowed(v,v)){--deg;++empty;}
            ds.push_back({deg,v});maxdeg=max(maxdeg,deg);edge+=deg;
            bad[v][v/64]|=1ULL<<(v%64);
        }
        assert(empty==0);
        sort(ds.begin(),ds.end(),greater<>());
        cout<<g<<" shifts="<<leaves<<" spaces="<<spaces.size()<<" maxdeg="<<maxdeg<<" edges="<<edge/2<<endl;
        for(int k:{6,7,8,9}){target=k;
            low.clear();
            for(U x=1;x<N;x++){
                U ax=0;for(int i=0;i<n;i++)if(x>>i&1)ax^=A[i];
                int w=__builtin_popcount(x|ax);
                if(w<target+1)low.push_back({x,w});
            }
            vector<int> cand,cur;for(auto [d,v]:ds)cand.push_back(v);
            nodes=cliques=coverage_pass=0;expand(move(cand),cur);
            cout<<" target="<<target<<" cliques="<<cliques<<" coverage_pass="<<coverage_pass<<" nodes="<<nodes<<endl;
            assert(cliques==(target==6?expected6[id]:target==7?expected7[id]:0));
            assert(coverage_pass==0);
        }
    }
}
