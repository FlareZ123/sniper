// Exhaustive literal UD subset census, binary words containing b, length <=K.
// Hereditary pruning by exact Sardinas-Patterson reachability. K<=5 due
// 64-bit residual and source masks (57 possible words at K=5).
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using U=uint64_t;
using namespace std;
constexpr int MAXK=5, MAXR=(1<<MAXK)-1;
int K;
vector<string> words,res;
vector<int> len,weight;
map<string,int> rid;
vector<array<U,MAXR>> trans;
vector<vector<U>> start;
struct Record {int n=100;U mask=0;uint64_t count=0;};
map<array<int,MAXK>,Record> records;
uint64_t visits=0, rejects=0;
int max_n;
U reach(U q,const array<U,MAXR>& adj) {
    U seen=0;
    while(q) {
        if(q&1)return 1;
        int i=__builtin_ctzll(q);U bit=U(1)<<i;q^=bit;
        if(seen&bit)continue;
        seen|=bit;q|=adj[i]&~seen;
    }
    return seen;
}
void dfs(int next,U mask,int n,U starts,const array<U,MAXR>& adj,array<int,MAXK>& W) {
    ++visits;
    auto& rec=records[W];++rec.count;
    if(n<rec.n){rec.n=n;rec.mask=mask;}
    if(n==max_n)return;
    for(int i=next;i<(int)words.size();++i){
        U q=starts;
        for(U m=mask;m;m&=m-1)q|=start[i][__builtin_ctzll(m)];
        auto newadj=adj;
        for(int r=1;r<(int)res.size();++r)newadj[r]|=trans[i][r];
        if(reach(q,newadj)&1){++rejects;continue;}
        W[len[i]-1]+=weight[i];
        dfs(i+1,mask|(U(1)<<i),n+1,q,newadj,W);
        W[len[i]-1]-=weight[i];
    }
}
int main(int argc,char**argv){
    K=argc>1?stoi(argv[1]):4;assert(1<=K&&K<=MAXK);
    max_n=argc>2?stoi(argv[2]):64;
    for(int k=0;k<K;++k)for(int m=0;m<(1<<k);++m){
        string s(k,'a');for(int j=0;j<k;++j)if(m>>j&1)s[j]='b';
        rid[s]=res.size();res.push_back(s);
    }
    for(int k=1;k<=K;++k)for(int m=1;m<(1<<k);++m){
        string s(k,'a');for(int j=0;j<k;++j)if(m>>j&1)s[j]='b';
        words.push_back(s);len.push_back(k);weight.push_back(1<<(k-__builtin_popcount(m)));
    }
    int N=words.size();assert(N<=64);
    trans.resize(N);start.assign(N,vector<U>(N,0));
    for(int i=0;i<N;++i) {
        auto w=words[i];
        for(int j=0;j<N;++j)if(i!=j){auto v=words[j];
            if(w.rfind(v,0)==0)start[i][j]|=U(1)<<rid.at(w.substr(v.size()));
            if(v.rfind(w,0)==0)start[i][j]|=U(1)<<rid.at(v.substr(w.size()));
        }
        for(int j=1;j<(int)res.size();++j){auto r=res[j];
            if(w.rfind(r,0)==0)trans[i][j]|=U(1)<<rid.at(w.substr(r.size()));
            if(r.rfind(w,0)==0)trans[i][j]|=U(1)<<rid.at(r.substr(w.size()));
        }
    }
    array<U,MAXR> adj{};array<int,MAXK> W{};
    dfs(0,0,0,0,adj,W);
    cerr<<"K="<<K<<" universe="<<N<<" max_n="<<max_n<<" UD="<<visits<<" rejected="<<rejects<<" profiles="<<records.size()<<"\n";
    for(auto& [p,r]:records){
        for(int k=0;k<K;++k)cout<<p[k]<<" ";cout<<r.n<<" "<<r.count;
        for(int i=0;i<N;++i)if(r.mask>>i&1)cout<<" "<<words[i];cout<<"\n";
    }
}
