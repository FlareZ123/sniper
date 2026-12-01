// Exact finite inductive certificate for 3s(G)<=|V(G)|+2im(G) for partial 2-trees.
// See ../im-results/treewidth2-saturation-agent46.md. Compile without -DNDEBUG.
#include <array>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <cassert>
#include <fstream>
using namespace std;
constexpr int INF=99;
struct Sig {array<int,9>s,i; bool edge;};
uint64_t key(const Sig& a){
    uint64_t r=a.edge;
    for(int x:a.s)r=(r<<2)|(x==INF?3:x);
    for(int x:a.i)r=(r<<3)|(x==-INF?5:x+2);
    return r;
}
struct Result {Sig a;int d;};
Result norm(array<int,9>s,array<int,9>i,bool e,int vn){
    int bs=s[4],bi=i[0];
    assert(bs<INF&&bi>-INF);
    for(int k=0;k<9;k++){
        if(s[k]<INF)s[k]-=bs;
        assert(s[k]>=0&&(s[k]<=2||s[k]==INF));
        int ne=(k/3==1)+(k%3==1);
        if(i[k]>-INF&&i[k]>=bi-ne)i[k]-=bi;
        else i[k]=-INF;
        assert(i[k]<=2&&(i[k]>=-2||i[k]==-INF));
    }
    return {{s,i,e},vn+2*bi-3*bs};
}
Result base(bool edge){
    array<int,9>s,i;
    for(int k=0;k<9;k++){
        int a=k/3,b=k%3;s[k]=INF;
        if(a<2&&b<2&&(!edge||a==1||b==1))s[k]=0;
        if(edge)s[k]=min(s[k],1);
        i[k]=(edge&&a==1&&b==1)?-INF:int(edge&&a==2&&b==2);
    }
    return norm(s,i,edge,2);
}
using P=array<int,3>;
vector<P> pairs[2][2];
void init(){
    vector<array<int,2>> joins[2][3];
    joins[0][0]={{0,0},{2,1},{1,2}};
    joins[0][1]={{1,1}};
    joins[0][2]={{2,1},{1,2}};
    joins[1][0]={{0,0}};
    joins[1][1]={{1,1}};
    joins[1][2]={{0,0},{2,1},{1,2}};
    for(int op=0;op<2;op++)for(int ind=0;ind<2;ind++)for(int z=0;z<9;z++){
        int e=z/3,f=z%3;
        if(op==0){
            for(auto [a,c]:joins[ind][e])for(auto [b,d]:joins[ind][f])
                pairs[op][ind].push_back({3*a+b,3*c+d,z});
        }else{
            for(auto [b,c]:joins[ind][ind?2:0])
                pairs[op][ind].push_back({3*e+b,3*c+f,z});
        }
    }
}
Result combine(const Sig&A,const Sig&B,int op){
    assert(op||!(A.edge&&B.edge));
    array<int,9>s,i;s.fill(INF);i.fill(-INF);
    for(auto [x,y,z]:pairs[op][0])
        if(A.s[x]!=INF&&B.s[y]!=INF)s[z]=min(s[z],A.s[x]+B.s[y]);
    for(auto [x,y,z]:pairs[op][1])
        if(A.i[x]!=-INF&&B.i[y]!=-INF)i[z]=max(i[z],A.i[x]+B.i[y]);
    return norm(s,i,op==0&&(A.edge||B.edge),op?-1:-2);
}
Sig swap(const Sig&A){
    Sig B;B.edge=A.edge;
    for(int k=0;k<9;k++){B.s[k]=A.s[k%3*3+k/3];B.i[k]=A.i[k%3*3+k/3];}
    return B;
}
int fin(const Sig&A){return 2*A.i[8]-3*A.s[0];}
int main(){
    init();
    vector<Sig> sigs;vector<int> w;unordered_map<uint64_t,int> ids;vector<int>front;
    auto ins=[&](Sig s,int v,vector<int>&dest){
        auto k=key(s);auto it=ids.find(k);
        if(it==ids.end()){
            ids[k]=sigs.size();dest.push_back(sigs.size());sigs.push_back(s);w.push_back(v);return;
        }
        int j=it->second;
        if(v<w[j]){w[j]=v;dest.push_back(j);}
    };
    for(bool e:{false,true}){auto[a,d]=base(e);ins(a,d,front);}
    for(int step=0;!front.empty();step++){
        sort(front.begin(),front.end());
        front.erase(unique(front.begin(),front.end()),front.end());
        int N=sigs.size();vector<int> oldw=w,next;int mf=999;
        for(int i=0;i<N;i++)mf=min(mf,oldw[i]+fin(sigs[i]));
        cerr<<"round "<<step<<" states "<<N<<" changed "<<front.size()<<" min-final "<<mf<<"\n";
        if(mf<0)return 1;
        for(int x:front){
            Sig A=sigs[x];ins(swap(A),oldw[x],next);
            for(int y=0;y<N;y++){
                Sig B=sigs[y];int v=oldw[x]+oldw[y];
                if(!(A.edge&&B.edge)){auto[C,d]=combine(A,B,0);ins(C,v+d,next);}
                for(int dir=0;dir<2;dir++){
                    auto[C,d]=dir?combine(B,A,1):combine(A,B,1);ins(C,v+d,next);
                }
            }
        }
        front=move(next);
    }
    cerr<<"Closure stable: "<<sigs.size()<<" signatures\n";
    // Independent final pass: only the following inequalities are needed
    // for the inductive proof, not correctness of the table-generation heuristic.
    long long np=0,ns=0;
    for(bool e:{false,true}){
        auto[A,d]=base(e);assert(ids.count(key(A))&&w[ids.at(key(A))]<=d);
    }
    for(int x=0;x<(int)sigs.size();x++){
        const Sig&A=sigs[x];
        assert(A.i[8]!=-INF&&A.s[0]!=INF);
        assert(w[x]+fin(A)>=0);
        assert(ids.count(key(swap(A)))&&w[ids.at(key(swap(A)))]<=w[x]);
        for(int y=0;y<(int)sigs.size();y++){
            const Sig&B=sigs[y];int v=w[x]+w[y];
            if(!(A.edge&&B.edge)){
                auto[C,d]=combine(A,B,0);assert(ids.count(key(C))&&w[ids.at(key(C))]<=v+d);np++;
            }
            auto[C,d]=combine(A,B,1);assert(ids.count(key(C))&&w[ids.at(key(C))]<=v+d);ns++;
        }
    }
    cerr<<"Verified "<<np<<" parallel, "<<ns<<" series, "<<sigs.size()<<" swap and final inequalities\n";
    vector<pair<uint64_t,int>> cert;
    for(int j=0;j<(int)sigs.size();j++)cert.push_back({key(sigs[j]),w[j]});
    sort(cert.begin(),cert.end());
    for(auto[k,v]:cert)cout<<k<<" "<<v<<"\n";
}
